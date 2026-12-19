#!/usr/bin/env python3
"""Conservative static MC68HC11 decoder. No firmware modifications."""
from pathlib import Path
from collections import deque, Counter
import sys, hashlib, re
T={}
def add(o,n,m='inh',p=0): T[p,o]=(n,m)
for o,n in enumerate('TEST NOP IDIV FDIV LSRD ASLD TAP TPA INX DEX CLV SEV CLC SEC CLI SEI SBA CBA'.split()): add(o,n)
for o,n in {0x16:'TAB',0x17:'TBA',0x19:'DAA',0x1b:'ABA',0x8f:'XGDX',0xcf:'STOP'}.items():add(o,n)
for o,n in enumerate('BRA BRN BHI BLS BCC BCS BNE BEQ BVC BVS BPL BMI BGE BLT BGT BLE'.split(),0x20):add(o,n,'rel')
for o,n in enumerate('TSX INS PULA PULB DES TXS PSHA PSHB PULX RTS ABX RTI PSHX MUL WAI SWI'.split(),0x30):add(o,n)
for k,n in {0:'NEG',3:'COM',4:'LSR',6:'ROR',7:'ASR',8:'ASL',9:'ROL',10:'DEC',12:'INC',13:'TST',15:'CLR'}.items():
 for h,s,m in [(4,'A','inh'),(5,'B','inh'),(6,'','ix'),(7,'','ext')]: add(h*16+k,n+s,m)
add(0x6e,'JMP','ix');add(0x7e,'JMP','ext')
for o,n,m in [(0x12,'BRSET','dirbitrel'),(0x13,'BRCLR','dirbitrel'),(0x14,'BSET','dirbit'),(0x15,'BCLR','dirbit'),(0x1c,'BSET','ixbit'),(0x1d,'BCLR','ixbit'),(0x1e,'BRSET','ixbitrel'),(0x1f,'BRCLR','ixbitrel')]:add(o,n,m)
for h,ns in [(8,'SUBA CMPA SBCA SUBD ANDA BITA LDAA STAA EORA ADCA ORAA ADDA CPX JSR LDS STS'),(12,'SUBB CMPB SBCB ADDD ANDB BITB LDAB STAB EORB ADCB ORAB ADDB LDD STD LDX STX')]:
 for i,n in enumerate(ns.split()):
  for j,m in enumerate(['imm16' if n in ('SUBD','ADDD','CPX','LDS','LDD','LDX') else 'imm8','dir','ix','ext']):
   if j==0 and (n.startswith('ST') or n=='JSR'):continue
   add((h+j)*16+i,n,m)
add(0x8d,'BSR','rel')
# Page 2: Y register substitution, excluding CPX/LDX/STX indexed forms
for (p,o),(n,m) in list(T.items()):
 if m.startswith('ix') and n not in ('CPX','LDX','STX'):
  add(o,n,m.replace('ix','iy'),0x18)
for o,n in {0x08:'INY',0x09:'DEY',0x30:'TSY',0x35:'TYS',0x38:'PULY',0x3a:'ABY',0x3c:'PSHY',0x8f:'XGDY'}.items():add(o,n,'inh',0x18)
for (p,o),(n,m) in list(T.items()):
 if p==0 and n in ('CPX','LDX','STX'):
  add(o,n.replace('X','Y'),m.replace('ix','iy'),0x18)
  if m=='ix':
   add(o,n.replace('X','Y'),'ix',0x1a)
   add(o,n,'iy',0xcd)
for o,m in [(0x83,'imm16'),(0x93,'dir'),(0xa3,'ix'),(0xb3,'ext')]:add(o,'CPD',m,0x1a)
add(0xa3,'CPD','iy',0xcd)
L={'inh':0,'imm8':1,'imm16':2,'dir':1,'ext':2,'ix':1,'iy':1,'rel':1,'dirbit':2,'ixbit':2,'iybit':2,'dirbitrel':3,'ixbitrel':3,'iybitrel':3}
VECTORS='SCI SPI PA_EDGE PA_OVERFLOW TIMER_OVERFLOW IC4_OC5 OC4 OC3 OC2 OC1 IC3 IC2 IC1 RTI IRQ XIRQ SWI ILLEGAL_OPCODE COP CLOCK_MONITOR RESET'.split()
assert len(VECTORS)==21
b=Path(sys.argv[1]).read_bytes(); assert len(b)==65536
word=lambda a:int.from_bytes(b[a:a+2],'big')
hex8=lambda x:f'${x:02X}'
hex16=lambda x:f'${x:04X}'
label=lambda x:f'L_{x:04X}'
def decode(a):
 p=b[a] if b[a] in (0x18,0x1a,0xcd) else 0
 h=2 if p else 1
 if a+h>0xffc0:return
 key=(p,b[a+h-1]);spec=T.get(key)
 if not spec:return
 n,m=spec;s=h+L[m];end=a+s
 if end>0xffc0:return
 v=b[a+h:end];dest=None
 if m=='inh':op=''
 elif m.startswith('imm'):op='#'+(hex8(v[0]) if len(v)==1 else hex16(int.from_bytes(v,'big')))
 elif m=='rel':
  dest=(end+int.from_bytes(v,'big',signed=True))&0xffff;op=hex16(dest)
 elif m=='ext':
  val=int.from_bytes(v,'big');op=hex16(val)
  if val<256:op='>'+op
  if n in ('JMP','JSR'):dest=val
 elif m=='dir':
  op=hex8(v[0]);
  if n=='JSR':dest=v[0]
 elif m in ('ix','iy'):op=hex8(v[0])+','+m[-1].upper()
 else:
  op=hex8(v[0])+(','+m[1].upper() if m.startswith('i') else '')+','+hex8(v[1])
  if m.endswith('rel'):
   dest=(end+int.from_bytes(v[-1:],'big',signed=True))&0xffff;op+=','+hex16(dest)
 return n,m,s,op,dest
vectors=[(a,word(a),n) for a,n in zip(range(0xffd6,0x10000,2),VECTORS)]
# Prioritize direct vector/branch/call destinations over long speculative linear runs.
q=deque((d,a,'vector '+n) for a,d,n in reversed(vectors))
# Verified exact sequence: LDAB $02; ANDB #$0F; LDX #$A473;
# ASLB; ABX; LDX 0,X; JSR 0,X. All 16 indices are statically possible.
assert b[0xa42c:0xa439].hex()=='d602c40fcea473583aee00ad00'
tables={a:word(a) for a in range(0xa473,0xa493,2)}
ins={};occupied={};issues=set();edges=set();targets={d for a,d,n in vectors};callers=set(); roots=set(targets)
for a,d in tables.items():
 q.append((d,0xa437,f'dispatch table ${a:04X}'));targets.add(d);callers.add(d);edges.add((0xa437,d,'JSR_TABLE'))
while q:
 a,src,kind=q.popleft()
 if not 0x4000<=a<0xffc0:
  issues.add((a,src,kind,'target outside ROM code range'));continue
 if 0xa473<=a<0xa493:
  issues.add((a,src,kind,'enters verified dispatch table'));continue
 if a in ins:continue
 if a in occupied:
  issues.add((a,src,kind,f'enters instruction at ${occupied[a]:04X}'));continue
 if b[a:a+8]==b'\xff'*8 or b[a:a+8]==b'\x00'*8:
  issues.add((a,src,kind,'stopped at repeated fill-like bytes'));continue
 d=decode(a)
 if not d or d[0]=='TEST':
  issues.add((a,src,kind,'invalid opcode or TEST; left as data'));continue
 n,m,s,op,dest=d
 if any(x in occupied for x in range(a,a+s)):
  issues.add((a,src,kind,'overlapping instruction; left undecoded'));continue
 ins[a]=d
 for x in range(a,a+s):occupied[x]=a
 end=a+s
 if dest is not None:
  edges.add((a,dest,n));targets.add(dest)
  if n!='BRN':q.appendleft((dest,a,n))
  if n in ('JSR','BSR'):callers.add(dest)
 if n in ('JMP','JSR') and dest is None and a!=0xa437:issues.add((a,a,n,'indexed control transfer not resolved'))
 if n in ('JMP','BRA','RTS','RTI'):continue
 if n=='STOP':issues.add((a,a,n,'STOP fall-through included; depends on CCR S bit and wakeup'))
 q.append((end,a,'fallthrough'))
# Print every image byte exactly once; unknown bytes remain data.
header=[f'; MC68HC11F1 / D8_7427-v6_r4 (1).bin',f'; SHA-256: {hashlib.sha256(b).hexdigest()}', '; File offsets equal CPU addresses in ROM region, per project map.', '; $0000-$3FFF is image padding, not a CPU RAM initialization.', '; STATIC CANDIDATE DISASSEMBLY: vector-seeded direct control-flow traversal.', '; Resolved 16-entry indexed JSR dispatch table at $A473-$A492.', '; FCB = unclassified bytes (may include code, tables, constants, padding).', '; Mnemonics are not proof of execution; indirect flow and inline data unresolved.', '; Motorola-style syntax; > forces extended mode where address < $0100.', '; Raw bytes in each comment verified to reconstruct original image.', '; External assembler round-trip NOT performed. Do not flash from this listing.', '; Reference: NXP MC68HC11F1 Technical Data, sections 3 and 5.', '']
lines=header[:];records=[]
def emit(a,s,body,tag=''):
 raw=b[a:a+s];records.append((a,raw));lines.append(f'        {body:<48} ; {a:04X}: {raw.hex(" ").upper()}'+(' | '+tag if tag else ''))
labels={x for x in targets if x in ins}
sections={0:'IMAGE PADDING (not mapped ROM)',0x4000:'ADDITIONAL ROM',0x8000:'D8 REGION',0xffc0:'RESERVED VECTOR WORDS',0xffd6:'MC68HC11F1 INTERRUPT AND RESET VECTORS'}
a=0
while a<len(b):
 if a in sections:lines+=['',f'; ===== {sections[a]} =====',f'        ORG     ${a:04X}']
 if a in labels:lines.append(f'{label(a)}:')
 if a>=0xffc0:
  vec=next((n for x,d,n in vectors if x==a),None);d=word(a)
  if vec:lines.append(f'VEC_{vec}:')
  emit(a,2,'FDB     '+(label(d) if d in labels and vec else hex16(d)),vec or 'reserved vector address');a+=2;continue
 if a in tables:
  if a==0xa473:lines.append('DISPATCH_A473:')
  d=tables[a];emit(a,2,'FDB     '+(label(d) if d in labels else hex16(d)),'dispatch index '+str((a-0xa473)//2));a+=2;continue
 if a in ins:
  n,m,s,op,dest=ins[a]
  if dest in labels and n!='BRN':op=op.replace(hex16(dest),label(dest))
  emit(a,s,f'{n:<8}{op}',m);a+=s;continue
 e=a+1
 while e<min(a+16,len(b)) and e not in ins and e not in sections and e not in tables:e+=1
 raw=b[a:e];emit(a,e-a,'FCB     '+','.join(map(hex8,raw)),'image padding' if a<0x4000 else 'unclassified');a=e
lines.append('        END')
out=Path(sys.argv[2]);out.write_text('\n'.join(lines)+'\n')
# Verify coverage, no duplicate or skipped bytes, and reparse emitted raw-byte columns.
assert all(a==sum(len(r) for _,r in records[:i]) for i,(a,_) in enumerate(records))
recovered=bytearray()
for line in out.read_text().splitlines():
 match=re.search(r'; ([0-9A-F]{4}): ([0-9A-F ]+?)(?: \||$)',line)
 if match:
  assert int(match[1],16)==len(recovered);recovered.extend(bytes.fromhex(match[2]))
assert bytes(recovered)==b
report=out.with_suffix('.txt')
r=[f'Image: {Path(sys.argv[1]).name}',f'Size: {len(b)} bytes',f'SHA-256: {hashlib.sha256(b).hexdigest()}',f'Opcode entries: {len(T)}',f'Candidate instructions: {len(ins)}; instruction bytes: {len(occupied)}',f'Raw byte reconstruction: PASS ({len(recovered)} bytes, SHA-256 matches)',f'Direct call destinations: {len(callers)}', 'No external assembler or emulator run; no comparison to donor or factory reference.', '', 'Coverage by region:']
for start,end in [(0,0x4000),(0x4000,0x8000),(0x8000,0xffc0)]:
 c=sum(start<=a<end for a in occupied);r.append(f'${start:04X}-${end-1:04X}: {c} candidate instruction bytes; {end-start-c} other bytes')
r+=['','Vector assignments (F1 datasheet table 5-4):']+[f'${a:04X} -> ${d:04X} {n}' for a,d,n in vectors]
r+=['','Indexed JSR dispatch at $A437: $A473 + 2 * ($02 & $0F)']+[f'${a:04X} -> ${d:04X}' for a,d in tables.items()]
r+=['','Unresolved control flow / decode stops:']+[f'${a:04X} from ${s:04X} {k}: {i}' for a,s,k,i in sorted(issues)]
r+=['','Direct control-flow edges:']+[f'${a:04X} {n} ${d:04X}' for a,d,n in sorted(edges)]
report.write_text('\n'.join(r)+'\n')
print('\n'.join(r[:14]));print('Issues',len(issues),Counter(x[3] for x in issues));print('Output',out,report)
