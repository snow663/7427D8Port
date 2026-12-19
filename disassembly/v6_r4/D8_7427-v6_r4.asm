; MC68HC11F1 / D8_7427-v6_r4 (1).bin
; SHA-256: c3f29be0f9ef1764c0efa7c4b624a2d3a876ff0277ca7e584c3c19c06760fe15
; File offsets equal CPU addresses in ROM region, per project map.
; $0000-$3FFF is image padding, not a CPU RAM initialization.
; STATIC CANDIDATE DISASSEMBLY: vector-seeded direct control-flow traversal.
; Resolved 16-entry indexed JSR dispatch table at $A473-$A492.
; FCB = unclassified bytes (may include code, tables, constants, padding).
; Mnemonics are not proof of execution; indirect flow and inline data unresolved.
; Motorola-style syntax; > forces extended mode where address < $0100.
; Raw bytes in each comment verified to reconstruct original image.
; External assembler round-trip NOT performed. Do not flash from this listing.
; Reference: NXP MC68HC11F1 Technical Data, sections 3 and 5.


; ===== IMAGE PADDING (not mapped ROM) =====
        ORG     $0000
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0000: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0010: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 00F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 01F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 02F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 03F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 04F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 05F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 06F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 07F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 08F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 09F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 0FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1000: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1010: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 10F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 11F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 12F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 13F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 14F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 15F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 16F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 17F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 18F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 19F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 1FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2000: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2010: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 20F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 21F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 22F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 23F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 24F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 25F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 26F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 27F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 28F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 29F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 2FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3000: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3010: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 30F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 31F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 32F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 33F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 34F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 35F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 36F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 37F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 38F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 39F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 3FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | image padding

; ===== ADDITIONAL ROM =====
        ORG     $4000
L_4000:
        SEI                                              ; 4000: 0F | inh
        LDS     #$03FF                                   ; 4001: 8E 03 FF | imm16
        LDX     #$1000                                   ; 4004: CE 10 00 | imm16
        LDAA    #$03                                     ; 4007: 86 03 | imm8
        STAA    $3D,X                                    ; 4009: A7 3D | ix
        LDX     #$3000                                   ; 400B: CE 30 00 | imm16
        LDAA    #$B8                                     ; 400E: 86 B8 | imm8
        STAA    $39,X                                    ; 4010: A7 39 | ix
        LDAA    #$1B                                     ; 4012: 86 1B | imm8
        STAA    $35,X                                    ; 4014: A7 35 | ix
        LDAA    #$03                                     ; 4016: 86 03 | imm8
        STAA    $24,X                                    ; 4018: A7 24 | ix
        BCLR    $38,X,$20                                ; 401A: 1D 38 20 | ixbit
        JSR     L_4043                                   ; 401D: BD 40 43 | ext
        LDX     #$0800                                   ; 4020: CE 08 00 | imm16
L_4023:
        CLR     $00,X                                    ; 4023: 6F 00 | ix
        INX                                              ; 4025: 08 | inh
        CPX     #$0900                                   ; 4026: 8C 09 00 | imm16
        BNE     L_4023                                   ; 4029: 26 F8 | rel
        LDAA    #$04                                     ; 402B: 86 04 | imm8
        STAA    $0810                                    ; 402D: B7 08 10 | ext
        LDAA    #$B8                                     ; 4030: 86 B8 | imm8
        STAA    $0870                                    ; 4032: B7 08 70 | ext
        LDX     #$3000                                   ; 4035: CE 30 00 | imm16
        CLRA                                             ; 4038: 4F | inh
        STAA    $00,X                                    ; 4039: A7 00 | ix
        STAA    $08,X                                    ; 403B: A7 08 | ix
        JSR     L_421B                                   ; 403D: BD 42 1B | ext
        JMP     L_A020                                   ; 4040: 7E A0 20 | ext
L_4043:
        LDX     #$3000                                   ; 4043: CE 30 00 | imm16
        CLRA                                             ; 4046: 4F | inh
        STAA    $0C,X                                    ; 4047: A7 0C | ix
        STAA    $0D,X                                    ; 4049: A7 0D | ix
        STAA    $2C,X                                    ; 404B: A7 2C | ix
        STAA    $0B,X                                    ; 404D: A7 0B | ix
        STAA    $28,X                                    ; 404F: A7 28 | ix
        STAA    $3E,X                                    ; 4051: A7 3E | ix
        STAA    $5C,X                                    ; 4053: A7 5C | ix
        STAA    $03,X                                    ; 4055: A7 03 | ix
        STAA    $20,X                                    ; 4057: A7 20 | ix
        LDAA    #$26                                     ; 4059: 86 26 | imm8
        STAA    $21,X                                    ; 405B: A7 21 | ix
        LDAA    #$40                                     ; 405D: 86 40 | imm8
        STAA    $26,X                                    ; 405F: A7 26 | ix
        LDAA    #$38                                     ; 4061: 86 38 | imm8
        STAA    $01,X                                    ; 4063: A7 01 | ix
        STAA    $09,X                                    ; 4065: A7 09 | ix
        LDAA    #$04                                     ; 4067: 86 04 | imm8
        STAA    $2B,X                                    ; 4069: A7 2B | ix
        LDAA    #$15                                     ; 406B: 86 15 | imm8
        STAA    $3C,X                                    ; 406D: A7 3C | ix
        LDAA    #$AC                                     ; 406F: 86 AC | imm8
        STAA    $5D,X                                    ; 4071: A7 5D | ix
        LDAA    #$CB                                     ; 4073: 86 CB | imm8
        STAA    $5F,X                                    ; 4075: A7 5F | ix
        CLRA                                             ; 4077: 4F | inh
        STAA    $5E,X                                    ; 4078: A7 5E | ix
        LDAA    #$90                                     ; 407A: 86 90 | imm8
        STAA    $3061                                    ; 407C: B7 30 61 | ext
        LDAA    #$FF                                     ; 407F: 86 FF | imm8
        STAA    $3063                                    ; 4081: B7 30 63 | ext
        CLRA                                             ; 4084: 4F | inh
        STAA    $3065                                    ; 4085: B7 30 65 | ext
        STAA    $3060                                    ; 4088: B7 30 60 | ext
        STAA    $3062                                    ; 408B: B7 30 62 | ext
        STAA    $3067                                    ; 408E: B7 30 67 | ext
        LDAA    #$7F                                     ; 4091: 86 7F | imm8
        STAA    $306E                                    ; 4093: B7 30 6E | ext
        CLRA                                             ; 4096: 4F | inh
        STAA    $306F                                    ; 4097: B7 30 6F | ext
        RTS                                              ; 409A: 39 | inh
L_409B:
        LDX     #$3000                                   ; 409B: CE 30 00 | imm16
        CLRA                                             ; 409E: 4F | inh
        RTS                                              ; 409F: 39 | inh
L_40A0:
        PSHA                                             ; 40A0: 36 | inh
        TPA                                              ; 40A1: 07 | inh
        PSHA                                             ; 40A2: 36 | inh
        LDAA    $0810                                    ; 40A3: B6 08 10 | ext
        ORAA    #$04                                     ; 40A6: 8A 04 | imm8
        STAA    $0810                                    ; 40A8: B7 08 10 | ext
        JSR     L_421B                                   ; 40AB: BD 42 1B | ext
        PULA                                             ; 40AE: 32 | inh
        TAP                                              ; 40AF: 06 | inh
        PULA                                             ; 40B0: 32 | inh
        RTS                                              ; 40B1: 39 | inh
L_40B2:
        PSHA                                             ; 40B2: 36 | inh
        TPA                                              ; 40B3: 07 | inh
        PSHA                                             ; 40B4: 36 | inh
        LDAA    $0810                                    ; 40B5: B6 08 10 | ext
        ANDA    #$FB                                     ; 40B8: 84 FB | imm8
        STAA    $0810                                    ; 40BA: B7 08 10 | ext
        JSR     L_421B                                   ; 40BD: BD 42 1B | ext
        PULA                                             ; 40C0: 32 | inh
        TAP                                              ; 40C1: 06 | inh
        PULA                                             ; 40C2: 32 | inh
        RTS                                              ; 40C3: 39 | inh
L_40C4:
        PSHA                                             ; 40C4: 36 | inh
        TPA                                              ; 40C5: 07 | inh
        PSHA                                             ; 40C6: 36 | inh
        LDAA    $0830                                    ; 40C7: B6 08 30 | ext
        ORAA    #$80                                     ; 40CA: 8A 80 | imm8
        STAA    $0830                                    ; 40CC: B7 08 30 | ext
        PULA                                             ; 40CF: 32 | inh
        TAP                                              ; 40D0: 06 | inh
        PULA                                             ; 40D1: 32 | inh
        RTS                                              ; 40D2: 39 | inh
L_40D3:
        PSHA                                             ; 40D3: 36 | inh
        TPA                                              ; 40D4: 07 | inh
        PSHA                                             ; 40D5: 36 | inh
        LDAA    $0830                                    ; 40D6: B6 08 30 | ext
        ANDA    #$BF                                     ; 40D9: 84 BF | imm8
        STAA    $0830                                    ; 40DB: B7 08 30 | ext
        PULA                                             ; 40DE: 32 | inh
        TAP                                              ; 40DF: 06 | inh
        PULA                                             ; 40E0: 32 | inh
        RTS                                              ; 40E1: 39 | inh
L_40E2:
        ASLA                                             ; 40E2: 48 | inh
        ASLA                                             ; 40E3: 48 | inh
        ASLA                                             ; 40E4: 48 | inh
        ANDA    #$38                                     ; 40E5: 84 38 | imm8
        PSHB                                             ; 40E7: 37 | inh
        LDAB    $3008                                    ; 40E8: F6 30 08 | ext
        ANDB    #$C7                                     ; 40EB: C4 C7 | imm8
        ABA                                              ; 40ED: 1B | inh
        STAA    $3008                                    ; 40EE: B7 30 08 | ext
        PULB                                             ; 40F1: 33 | inh
        RTS                                              ; 40F2: 39 | inh
L_40F3:
        STAA    $3030                                    ; 40F3: B7 30 30 | ext
        LDAB    #$0C                                     ; 40F6: C6 0C | imm8
L_40F8:
        BRSET   $30,X,$80,L_4104                         ; 40F8: 1E 30 80 08 | ixbitrel
        DECB                                             ; 40FC: 5A | inh
        BNE     L_40F8                                   ; 40FD: 26 F9 | rel
        LDAA    #$01                                     ; 40FF: 86 01 | imm8
        STAA    $0811                                    ; 4101: B7 08 11 | ext
L_4104:
        RTS                                              ; 4104: 39 | inh
L_4105:
        LDX     #$3000                                   ; 4105: CE 30 00 | imm16
        CLR     $0811                                    ; 4108: 7F 08 11 | ext
        JSR     L_5C00                                   ; 410B: BD 5C 00 | ext
        NOP                                              ; 410E: 01 | inh
        NOP                                              ; 410F: 01 | inh
        LDAA    #$01                                     ; 4110: 86 01 | imm8
        JSR     L_40F3                                   ; 4112: BD 40 F3 | ext
        LDAA    $3034                                    ; 4115: B6 30 34 | ext
        STAA    $0199                                    ; 4118: B7 01 99 | ext
        LDAA    #$01                                     ; 411B: 86 01 | imm8
        JSR     L_40E2                                   ; 411D: BD 40 E2 | ext
        LDAA    #$11                                     ; 4120: 86 11 | imm8
        JSR     L_40F3                                   ; 4122: BD 40 F3 | ext
        LDAA    $3032                                    ; 4125: B6 30 32 | ext
        STAA    $019C                                    ; 4128: B7 01 9C | ext
        LDAA    $3033                                    ; 412B: B6 30 33 | ext
        STAA    $019B                                    ; 412E: B7 01 9B | ext
        LDAA    $3034                                    ; 4131: B6 30 34 | ext
        STAA    $019E                                    ; 4134: B7 01 9E | ext
        LDAA    #$14                                     ; 4137: 86 14 | imm8
        JSR     L_40F3                                   ; 4139: BD 40 F3 | ext
        LDAA    $3031                                    ; 413C: B6 30 31 | ext
        STAA    $019D                                    ; 413F: B7 01 9D | ext
        LDAA    $3032                                    ; 4142: B6 30 32 | ext
        STAA    $019A                                    ; 4145: B7 01 9A | ext
        LDAA    $3033                                    ; 4148: B6 30 33 | ext
        STAA    $019F                                    ; 414B: B7 01 9F | ext
        INC     $0871                                    ; 414E: 7C 08 71 | ext
        RTS                                              ; 4151: 39 | inh
L_4152:
        PSHA                                             ; 4152: 36 | inh
        TPA                                              ; 4153: 07 | inh
        PSHA                                             ; 4154: 36 | inh
        PSHB                                             ; 4155: 37 | inh
        PSHX                                             ; 4156: 3C | inh
        SEI                                              ; 4157: 0F | inh
        LDAA    $3060                                    ; 4158: B6 30 60 | ext
        ANDA    #$0F                                     ; 415B: 84 0F | imm8
        LDAB    $0800                                    ; 415D: F6 08 00 | ext
        ANDB    #$F0                                     ; 4160: C4 F0 | imm8
        ABA                                              ; 4162: 1B | inh
        STAA    $0800                                    ; 4163: B7 08 00 | ext
        LDAA    $3064                                    ; 4166: B6 30 64 | ext
        STAA    $0804                                    ; 4169: B7 08 04 | ext
        JSR     L_4183                                   ; 416C: BD 41 83 | ext
        JSR     L_421B                                   ; 416F: BD 42 1B | ext
        LDAA    $0807                                    ; 4172: B6 08 07 | ext
        ANDA    #$01                                     ; 4175: 84 01 | imm8
        STAA    $3067                                    ; 4177: B7 30 67 | ext
        INC     $0872                                    ; 417A: 7C 08 72 | ext
        PULX                                             ; 417D: 38 | inh
        PULB                                             ; 417E: 33 | inh
        PULA                                             ; 417F: 32 | inh
        TAP                                              ; 4180: 06 | inh
        PULA                                             ; 4181: 32 | inh
        RTS                                              ; 4182: 39 | inh
L_4183:
        JMP     L_43D0                                   ; 4183: 7E 43 D0 | ext
        FCB     $C4,$FB,$36,$B6,$08,$00,$85,$80,$27,$02,$CA,$04,$32,$BD,$42,$8B ; 4186: C4 FB 36 B6 08 00 85 80 27 02 CA 04 32 BD 42 8B | unclassified
        FCB     $39                                      ; 4196: 39 | unclassified
L_4197:
        PSHA                                             ; 4197: 36 | inh
        TPA                                              ; 4198: 07 | inh
        PSHA                                             ; 4199: 36 | inh
        PSHB                                             ; 419A: 37 | inh
        SEI                                              ; 419B: 0F | inh
        LDAA    $0800                                    ; 419C: B6 08 00 | ext
        ORAA    #$80                                     ; 419F: 8A 80 | imm8
        STAA    $0800                                    ; 41A1: B7 08 00 | ext
        JSR     L_4183                                   ; 41A4: BD 41 83 | ext
        PULB                                             ; 41A7: 33 | inh
        PULA                                             ; 41A8: 32 | inh
        TAP                                              ; 41A9: 06 | inh
        PULA                                             ; 41AA: 32 | inh
        RTS                                              ; 41AB: 39 | inh
L_41AC:
        PSHA                                             ; 41AC: 36 | inh
        TPA                                              ; 41AD: 07 | inh
        PSHA                                             ; 41AE: 36 | inh
        PSHB                                             ; 41AF: 37 | inh
        SEI                                              ; 41B0: 0F | inh
        LDAA    $0800                                    ; 41B1: B6 08 00 | ext
        ANDA    #$7F                                     ; 41B4: 84 7F | imm8
        STAA    $0800                                    ; 41B6: B7 08 00 | ext
        JSR     L_4183                                   ; 41B9: BD 41 83 | ext
        PULB                                             ; 41BC: 33 | inh
        PULA                                             ; 41BD: 32 | inh
        TAP                                              ; 41BE: 06 | inh
        PULA                                             ; 41BF: 32 | inh
        RTS                                              ; 41C0: 39 | inh
L_41C1:
        STAA    $0800                                    ; 41C1: B7 08 00 | ext
        PSHA                                             ; 41C4: 36 | inh
        TPA                                              ; 41C5: 07 | inh
        PSHA                                             ; 41C6: 36 | inh
        PSHB                                             ; 41C7: 37 | inh
        SEI                                              ; 41C8: 0F | inh
        JSR     L_4183                                   ; 41C9: BD 41 83 | ext
        JSR     L_421B                                   ; 41CC: BD 42 1B | ext
        PULB                                             ; 41CF: 33 | inh
        PULA                                             ; 41D0: 32 | inh
        TAP                                              ; 41D1: 06 | inh
        PULA                                             ; 41D2: 32 | inh
        RTS                                              ; 41D3: 39 | inh
L_41D4:
        STAB    $0800                                    ; 41D4: F7 08 00 | ext
        PSHA                                             ; 41D7: 36 | inh
        TPA                                              ; 41D8: 07 | inh
        PSHA                                             ; 41D9: 36 | inh
        PSHB                                             ; 41DA: 37 | inh
        SEI                                              ; 41DB: 0F | inh
        JSR     L_4183                                   ; 41DC: BD 41 83 | ext
        JSR     L_421B                                   ; 41DF: BD 42 1B | ext
        PULB                                             ; 41E2: 33 | inh
        PULA                                             ; 41E3: 32 | inh
        TAP                                              ; 41E4: 06 | inh
        PULA                                             ; 41E5: 32 | inh
        RTS                                              ; 41E6: 39 | inh
L_41E7:
        STAA    $0810                                    ; 41E7: B7 08 10 | ext
        PSHA                                             ; 41EA: 36 | inh
        TPA                                              ; 41EB: 07 | inh
        PSHA                                             ; 41EC: 36 | inh
        PSHB                                             ; 41ED: 37 | inh
        ANDA    #$38                                     ; 41EE: 84 38 | imm8
        LDAB    $3008                                    ; 41F0: F6 30 08 | ext
        ANDB    #$C7                                     ; 41F3: C4 C7 | imm8
        ABA                                              ; 41F5: 1B | inh
        STAA    $3008                                    ; 41F6: B7 30 08 | ext
        JSR     L_421B                                   ; 41F9: BD 42 1B | ext
        PULB                                             ; 41FC: 33 | inh
        PULA                                             ; 41FD: 32 | inh
        TAP                                              ; 41FE: 06 | inh
        PULA                                             ; 41FF: 32 | inh
        RTS                                              ; 4200: 39 | inh
L_4201:
        STAA    $0802                                    ; 4201: B7 08 02 | ext
        PSHA                                             ; 4204: 36 | inh
        TPA                                              ; 4205: 07 | inh
        PSHA                                             ; 4206: 36 | inh
        JSR     L_421B                                   ; 4207: BD 42 1B | ext
        PULA                                             ; 420A: 32 | inh
        TAP                                              ; 420B: 06 | inh
        PULA                                             ; 420C: 32 | inh
        RTS                                              ; 420D: 39 | inh
L_420E:
        STAB    $0802                                    ; 420E: F7 08 02 | ext
        PSHA                                             ; 4211: 36 | inh
        TPA                                              ; 4212: 07 | inh
        PSHA                                             ; 4213: 36 | inh
        JSR     L_421B                                   ; 4214: BD 42 1B | ext
        PULA                                             ; 4217: 32 | inh
        TAP                                              ; 4218: 06 | inh
        PULA                                             ; 4219: 32 | inh
        RTS                                              ; 421A: 39 | inh
L_421B:
        JMP     L_43F0                                   ; 421B: 7E 43 F0 | ext
        FCB     $F0,$B7,$08,$74,$85,$01,$26,$32,$B6,$08,$00,$84,$10,$B7,$30,$60 ; 421E: F0 B7 08 74 85 01 26 32 B6 08 00 84 10 B7 30 60 | unclassified
        FCB     $B7,$08,$76,$B6,$08,$02,$84,$1C,$B7,$30,$62,$B7,$08,$77,$B6,$08 ; 422E: B7 08 76 B6 08 02 84 1C B7 30 62 B7 08 77 B6 08 | unclassified
        FCB     $10,$85,$04,$27,$0C,$86,$FF,$B7,$30,$6F,$86,$01,$B7,$08,$75,$20 ; 423E: 10 85 04 27 0C 86 FF B7 30 6F 86 01 B7 08 75 20 | unclassified
        FCB     $3A,$4F,$B7,$30,$6F,$B7,$08,$75,$20,$31,$4F,$B7,$30,$60,$B7,$30 ; 424E: 3A 4F B7 30 6F B7 08 75 20 31 4F B7 30 60 B7 30 | unclassified
        FCB     $62,$B7,$30,$6F,$B7,$08,$75,$B7,$08,$76,$B7,$08,$77,$5F,$FD,$3F ; 425E: 62 B7 30 6F B7 08 75 B7 08 76 B7 08 77 5F FD 3F | unclassified
        FCB     $CE,$FD,$3F,$F2,$FD,$3F,$DC,$FD,$3F,$E4,$FD,$3F,$E6,$FD,$3F,$E8 ; 426E: CE FD 3F F2 FD 3F DC FD 3F E4 FD 3F E6 FD 3F E8 | unclassified
        FCB     $FD,$3F,$F6,$FC,$3F,$FC,$84,$FB,$FD,$3F,$FC,$33,$39 ; 427E: FD 3F F6 FC 3F FC 84 FB FD 3F FC 33 39 | unclassified
L_428B:
        JMP     L_45E0                                   ; 428B: 7E 45 E0 | ext
        FCB     $F0,$1F,$00,$01,$02,$84,$FB,$FD,$3F,$FC,$38,$39 ; 428E: F0 1F 00 01 02 84 FB FD 3F FC 38 39 | unclassified
L_429A:
        JSR     L_4152                                   ; 429A: BD 41 52 | ext
        JMP     L_EAC3                                   ; 429D: 7E EA C3 | ext
        FCB     $36,$86,$01,$B7,$30,$23,$32,$3B,$39      ; 42A0: 36 86 01 B7 30 23 32 3B 39 | unclassified
L_42A9:
        STX     $0840                                    ; 42A9: FF 08 40 | ext
        PSHA                                             ; 42AC: 36 | inh
        TPA                                              ; 42AD: 07 | inh
        PSHA                                             ; 42AE: 36 | inh
        PSHB                                             ; 42AF: 37 | inh
        PSHX                                             ; 42B0: 3C | inh
        SEI                                              ; 42B1: 0F | inh
        TSX                                              ; 42B2: 30 | inh
        LDD     $00,X                                    ; 42B3: EC 00 | ix
        JSR     L_428B                                   ; 42B5: BD 42 8B | ext
        PULX                                             ; 42B8: 38 | inh
        PULB                                             ; 42B9: 33 | inh
        PULA                                             ; 42BA: 32 | inh
        TAP                                              ; 42BB: 06 | inh
        PULA                                             ; 42BC: 32 | inh
        RTS                                              ; 42BD: 39 | inh
L_42BE:
        STD     $0820                                    ; 42BE: FD 08 20 | ext
        PSHX                                             ; 42C1: 3C | inh
        PSHA                                             ; 42C2: 36 | inh
        TPA                                              ; 42C3: 07 | inh
        PSHA                                             ; 42C4: 36 | inh
        SEI                                              ; 42C5: 0F | inh
        LDX     #$4FF0                                   ; 42C6: CE 4F F0 | imm16
        BRSET   $00,X,$01,L_42D3                         ; 42C9: 1E 00 01 06 | ixbitrel
        TSX                                              ; 42CD: 30 | inh
        LDAA    $01,X                                    ; 42CE: A6 01 | ix
        STD     $3FCE                                    ; 42D0: FD 3F CE | ext
L_42D3:
        PULA                                             ; 42D3: 32 | inh
        TAP                                              ; 42D4: 06 | inh
        PULA                                             ; 42D5: 32 | inh
        PULX                                             ; 42D6: 38 | inh
        RTS                                              ; 42D7: 39 | inh
L_42D8:
        STD     $0822                                    ; 42D8: FD 08 22 | ext
        PSHX                                             ; 42DB: 3C | inh
        PSHA                                             ; 42DC: 36 | inh
        TPA                                              ; 42DD: 07 | inh
        PSHA                                             ; 42DE: 36 | inh
        SEI                                              ; 42DF: 0F | inh
        LDX     #$4FF0                                   ; 42E0: CE 4F F0 | imm16
        BRSET   $00,X,$01,L_42ED                         ; 42E3: 1E 00 01 06 | ixbitrel
        TSX                                              ; 42E7: 30 | inh
        LDAA    $01,X                                    ; 42E8: A6 01 | ix
        STD     $3FF2                                    ; 42EA: FD 3F F2 | ext
L_42ED:
        PULA                                             ; 42ED: 32 | inh
        TAP                                              ; 42EE: 06 | inh
        PULA                                             ; 42EF: 32 | inh
        PULX                                             ; 42F0: 38 | inh
        RTS                                              ; 42F1: 39 | inh
L_42F2:
        STD     $0840                                    ; 42F2: FD 08 40 | ext
        PSHX                                             ; 42F5: 3C | inh
        PSHA                                             ; 42F6: 36 | inh
        TPA                                              ; 42F7: 07 | inh
        PSHA                                             ; 42F8: 36 | inh
        SEI                                              ; 42F9: 0F | inh
        TSX                                              ; 42FA: 30 | inh
        LDAA    $01,X                                    ; 42FB: A6 01 | ix
        JSR     L_428B                                   ; 42FD: BD 42 8B | ext
        PULA                                             ; 4300: 32 | inh
        TAP                                              ; 4301: 06 | inh
        PULA                                             ; 4302: 32 | inh
        PULX                                             ; 4303: 38 | inh
        RTS                                              ; 4304: 39 | inh
L_4305:
        PSHX                                             ; 4305: 3C | inh
        PSHA                                             ; 4306: 36 | inh
        TPA                                              ; 4307: 07 | inh
        PSHA                                             ; 4308: 36 | inh
        LDAA    $4FF0                                    ; 4309: B6 4F F0 | ext
        BITA    #$01                                     ; 430C: 85 01 | imm8
        BNE     L_4315                                   ; 430E: 26 05 | rel
        LDX     #$3FF6                                   ; 4310: CE 3F F6 | imm16
        BRA     L_4318                                   ; 4313: 20 03 | rel
L_4315:
        LDX     #$082C                                   ; 4315: CE 08 2C | imm16
L_4318:
        PULA                                             ; 4318: 32 | inh
        TAP                                              ; 4319: 06 | inh
        PULA                                             ; 431A: 32 | inh
        ADDD    $00,X                                    ; 431B: E3 00 | ix
        PULX                                             ; 431D: 38 | inh
        RTS                                              ; 431E: 39 | inh
L_431F:
        PSHX                                             ; 431F: 3C | inh
        PSHA                                             ; 4320: 36 | inh
        TPA                                              ; 4321: 07 | inh
        PSHA                                             ; 4322: 36 | inh
        LDAA    $4FF0                                    ; 4323: B6 4F F0 | ext
        BITA    #$01                                     ; 4326: 85 01 | imm8
        BNE     L_432F                                   ; 4328: 26 05 | rel
        LDX     #$3FF6                                   ; 432A: CE 3F F6 | imm16
        BRA     L_4332                                   ; 432D: 20 03 | rel
L_432F:
        LDX     #$082C                                   ; 432F: CE 08 2C | imm16
L_4332:
        PULA                                             ; 4332: 32 | inh
        TAP                                              ; 4333: 06 | inh
        PULA                                             ; 4334: 32 | inh
        SUBD    $00,X                                    ; 4335: A3 00 | ix
        PULX                                             ; 4337: 38 | inh
        RTS                                              ; 4338: 39 | inh
L_4339:
        STD     $082A                                    ; 4339: FD 08 2A | ext
        PSHX                                             ; 433C: 3C | inh
        PSHA                                             ; 433D: 36 | inh
        TPA                                              ; 433E: 07 | inh
        PSHA                                             ; 433F: 36 | inh
        SEI                                              ; 4340: 0F | inh
        LDX     #$4FF0                                   ; 4341: CE 4F F0 | imm16
        BRSET   $00,X,$01,L_434E                         ; 4344: 1E 00 01 06 | ixbitrel
        TSX                                              ; 4348: 30 | inh
        LDAA    $01,X                                    ; 4349: A6 01 | ix
        STD     $3FE8                                    ; 434B: FD 3F E8 | ext
L_434E:
        PULA                                             ; 434E: 32 | inh
        TAP                                              ; 434F: 06 | inh
        PULA                                             ; 4350: 32 | inh
        PULX                                             ; 4351: 38 | inh
        RTS                                              ; 4352: 39 | inh
L_4353:
        PSHX                                             ; 4353: 3C | inh
        PSHA                                             ; 4354: 36 | inh
        TPA                                              ; 4355: 07 | inh
        PSHA                                             ; 4356: 36 | inh
        LDAA    $4FF0                                    ; 4357: B6 4F F0 | ext
        BITA    #$01                                     ; 435A: 85 01 | imm8
        BNE     L_4363                                   ; 435C: 26 05 | rel
        LDX     #$3FDC                                   ; 435E: CE 3F DC | imm16
        BRA     L_4366                                   ; 4361: 20 03 | rel
L_4363:
        LDX     #$0824                                   ; 4363: CE 08 24 | imm16
L_4366:
        PULA                                             ; 4366: 32 | inh
        TAP                                              ; 4367: 06 | inh
        PULA                                             ; 4368: 32 | inh
        ADDD    $00,X                                    ; 4369: E3 00 | ix
        PULX                                             ; 436B: 38 | inh
        RTS                                              ; 436C: 39 | inh
L_436D:
        STD     $0828                                    ; 436D: FD 08 28 | ext
        PSHX                                             ; 4370: 3C | inh
        PSHA                                             ; 4371: 36 | inh
        TPA                                              ; 4372: 07 | inh
        PSHA                                             ; 4373: 36 | inh
        SEI                                              ; 4374: 0F | inh
        LDX     #$4FF0                                   ; 4375: CE 4F F0 | imm16
        BRSET   $00,X,$01,L_4382                         ; 4378: 1E 00 01 06 | ixbitrel
        TSX                                              ; 437C: 30 | inh
        LDAA    $01,X                                    ; 437D: A6 01 | ix
        STD     $3FE6                                    ; 437F: FD 3F E6 | ext
L_4382:
        PULA                                             ; 4382: 32 | inh
        TAP                                              ; 4383: 06 | inh
        PULA                                             ; 4384: 32 | inh
        PULX                                             ; 4385: 38 | inh
        RTS                                              ; 4386: 39 | inh
L_4387:
        STX     $0824                                    ; 4387: FF 08 24 | ext
        PSHA                                             ; 438A: 36 | inh
        TPA                                              ; 438B: 07 | inh
        PSHA                                             ; 438C: 36 | inh
        SEI                                              ; 438D: 0F | inh
        LDAA    $4FF0                                    ; 438E: B6 4F F0 | ext
        BITA    #$01                                     ; 4391: 85 01 | imm8
        BNE     L_4398                                   ; 4393: 26 03 | rel
        STX     $3FDC                                    ; 4395: FF 3F DC | ext
L_4398:
        PULA                                             ; 4398: 32 | inh
        TAP                                              ; 4399: 06 | inh
        PULA                                             ; 439A: 32 | inh
        RTS                                              ; 439B: 39 | inh
L_439C:
        STD     $082C                                    ; 439C: FD 08 2C | ext
        PSHX                                             ; 439F: 3C | inh
        PSHA                                             ; 43A0: 36 | inh
        TPA                                              ; 43A1: 07 | inh
        PSHA                                             ; 43A2: 36 | inh
        SEI                                              ; 43A3: 0F | inh
        LDX     #$4FF0                                   ; 43A4: CE 4F F0 | imm16
        BRSET   $00,X,$01,L_43B1                         ; 43A7: 1E 00 01 06 | ixbitrel
        TSX                                              ; 43AB: 30 | inh
        LDAA    $01,X                                    ; 43AC: A6 01 | ix
        STD     $3FF6                                    ; 43AE: FD 3F F6 | ext
L_43B1:
        PULA                                             ; 43B1: 32 | inh
        TAP                                              ; 43B2: 06 | inh
        PULA                                             ; 43B3: 32 | inh
        PULX                                             ; 43B4: 38 | inh
        RTS                                              ; 43B5: 39 | inh
L_43B6:
        STX     $0826                                    ; 43B6: FF 08 26 | ext
        PSHA                                             ; 43B9: 36 | inh
        TPA                                              ; 43BA: 07 | inh
        PSHA                                             ; 43BB: 36 | inh
        SEI                                              ; 43BC: 0F | inh
        LDAA    $4FF0                                    ; 43BD: B6 4F F0 | ext
        BITA    #$01                                     ; 43C0: 85 01 | imm8
        BNE     L_43C7                                   ; 43C2: 26 03 | rel
        STX     $3FE4                                    ; 43C4: FF 3F E4 | ext
L_43C7:
        PULA                                             ; 43C7: 32 | inh
        TAP                                              ; 43C8: 06 | inh
        PULA                                             ; 43C9: 32 | inh
        RTS                                              ; 43CA: 39 | inh
        FCB     $FF,$FF,$FF,$FF,$FF                      ; 43CB: FF FF FF FF FF | unclassified
L_43D0:
        LDD     $3FFC                                    ; 43D0: FC 3F FC | ext
        ANDB    #$F3                                     ; 43D3: C4 F3 | imm8
        PSHA                                             ; 43D5: 36 | inh
        LDAA    $0800                                    ; 43D6: B6 08 00 | ext
        BITA    #$80                                     ; 43D9: 85 80 | imm8
        BEQ     L_43DF                                   ; 43DB: 27 02 | rel
        ORAB    #$04                                     ; 43DD: CA 04 | imm8
L_43DF:
        BITA    #$20                                     ; 43DF: 85 20 | imm8
        BNE     L_43E5                                   ; 43E1: 26 02 | rel
        ORAB    #$08                                     ; 43E3: CA 08 | imm8
L_43E5:
        PULA                                             ; 43E5: 32 | inh
        JSR     L_428B                                   ; 43E6: BD 42 8B | ext
        RTS                                              ; 43E9: 39 | inh
        FCB     $FF,$FF,$FF,$FF,$FF,$FF                  ; 43EA: FF FF FF FF FF FF | unclassified
L_43F0:
        PSHA                                             ; 43F0: 36 | inh
        TPA                                              ; 43F1: 07 | inh
        PSHA                                             ; 43F2: 36 | inh
        PSHB                                             ; 43F3: 37 | inh
        SEI                                              ; 43F4: 0F | inh
        LDAA    $4FF0                                    ; 43F5: B6 4F F0 | ext
        STAA    $0874                                    ; 43F8: B7 08 74 | ext
        BITA    #$01                                     ; 43FB: 85 01 | imm8
        BNE     L_4437                                   ; 43FD: 26 38 | rel
        LDAA    $0800                                    ; 43FF: B6 08 00 | ext
        ANDA    #$10                                     ; 4402: 84 10 | imm8
        STAA    $3060                                    ; 4404: B7 30 60 | ext
        STAA    $0876                                    ; 4407: B7 08 76 | ext
        LDAB    $3062                                    ; 440A: F6 30 62 | ext
        ANDB    #$40                                     ; 440D: C4 40 | imm8
        LDAA    $0802                                    ; 440F: B6 08 02 | ext
        ANDA    #$1C                                     ; 4412: 84 1C | imm8
        STAA    $0877                                    ; 4414: B7 08 77 | ext
        ABA                                              ; 4417: 1B | inh
        STAA    $3062                                    ; 4418: B7 30 62 | ext
        LDAA    $0810                                    ; 441B: B6 08 10 | ext
        BITA    #$04                                     ; 441E: 85 04 | imm8
        BEQ     L_442E                                   ; 4420: 27 0C | rel
        LDAA    #$FF                                     ; 4422: 86 FF | imm8
        STAA    $306F                                    ; 4424: B7 30 6F | ext
        LDAA    #$01                                     ; 4427: 86 01 | imm8
        STAA    $0875                                    ; 4429: B7 08 75 | ext
        BRA     L_446D                                   ; 442C: 20 3F | rel
L_442E:
        CLRA                                             ; 442E: 4F | inh
        STAA    $306F                                    ; 442F: B7 30 6F | ext
        STAA    $0875                                    ; 4432: B7 08 75 | ext
        BRA     L_446D                                   ; 4435: 20 36 | rel
L_4437:
        LDAA    $3062                                    ; 4437: B6 30 62 | ext
        ANDA    #$40                                     ; 443A: 84 40 | imm8
        STAA    $3062                                    ; 443C: B7 30 62 | ext
        CLRA                                             ; 443F: 4F | inh
        STAA    $3060                                    ; 4440: B7 30 60 | ext
        STAA    $306F                                    ; 4443: B7 30 6F | ext
        STAA    $0875                                    ; 4446: B7 08 75 | ext
        STAA    $0876                                    ; 4449: B7 08 76 | ext
        STAA    $0877                                    ; 444C: B7 08 77 | ext
        CLRB                                             ; 444F: 5F | inh
        STD     $3FCE                                    ; 4450: FD 3F CE | ext
        STD     $3FF2                                    ; 4453: FD 3F F2 | ext
        STD     $3FDC                                    ; 4456: FD 3F DC | ext
        STD     $3FE4                                    ; 4459: FD 3F E4 | ext
        STD     $3FE6                                    ; 445C: FD 3F E6 | ext
        STD     $3FE8                                    ; 445F: FD 3F E8 | ext
        STD     $3FF6                                    ; 4462: FD 3F F6 | ext
        LDD     $3FFC                                    ; 4465: FC 3F FC | ext
        ANDA    #$FB                                     ; 4468: 84 FB | imm8
        STD     $3FFC                                    ; 446A: FD 3F FC | ext
L_446D:
        PULB                                             ; 446D: 33 | inh
        PULA                                             ; 446E: 32 | inh
        TAP                                              ; 446F: 06 | inh
        PULA                                             ; 4470: 32 | inh
        RTS                                              ; 4471: 39 | inh
L_4472:
        LDAA    $0896                                    ; 4472: B6 08 96 | ext
        BITA    #$08                                     ; 4475: 85 08 | imm8
        BNE     L_4487                                   ; 4477: 26 0E | rel
        LDD     $3FC8                                    ; 4479: FC 3F C8 | ext
        STD     $0890                                    ; 447C: FD 08 90 | ext
        LDAA    $0896                                    ; 447F: B6 08 96 | ext
        ORAA    #$08                                     ; 4482: 8A 08 | imm8
        STAA    $0896                                    ; 4484: B7 08 96 | ext
L_4487:
        LDAA    $0896                                    ; 4487: B6 08 96 | ext
        BITA    #$01                                     ; 448A: 85 01 | imm8
        BEQ     L_4493                                   ; 448C: 27 05 | rel
        ORAA    #$10                                     ; 448E: 8A 10 | imm8
        STAA    $0896                                    ; 4490: B7 08 96 | ext
L_4493:
        LDD     $300E                                    ; 4493: FC 30 0E | ext
        PSHB                                             ; 4496: 37 | inh
        PSHA                                             ; 4497: 36 | inh
        LDAB    >$00DE                                   ; 4498: F6 00 DE | ext
        LSRB                                             ; 449B: 54 | inh
        ANDB    #$FE                                     ; 449C: C4 FE | imm8
        LDX     #$5200                                   ; 449E: CE 52 00 | imm16
        ABX                                              ; 44A1: 3A | inh
        PULA                                             ; 44A2: 32 | inh
        PULB                                             ; 44A3: 33 | inh
        ADDD    $00,X                                    ; 44A4: E3 00 | ix
        STD     $3016                                    ; 44A6: FD 30 16 | ext
        LDAA    #$80                                     ; 44A9: 86 80 | imm8
        STAA    $3023                                    ; 44AB: B7 30 23 | ext
        LDAA    $3022                                    ; 44AE: B6 30 22 | ext
        ORAA    #$80                                     ; 44B1: 8A 80 | imm8
        STAA    $3022                                    ; 44B3: B7 30 22 | ext
        LDX     #$3062                                   ; 44B6: CE 30 62 | imm16
        BCLR    $00,X,$40                                ; 44B9: 1D 00 40 | ixbit
        BSET    $00,X,$40                                ; 44BC: 1C 00 40 | ixbit
        LDAA    $0896                                    ; 44BF: B6 08 96 | ext
        ORAA    #$01                                     ; 44C2: 8A 01 | imm8
        STAA    $0896                                    ; 44C4: B7 08 96 | ext
        INC     $0898                                    ; 44C7: 7C 08 98 | ext
        RTI                                              ; 44CA: 3B | inh
L_44CB:
        LDAA    #$80                                     ; 44CB: 86 80 | imm8
        STAA    $3023                                    ; 44CD: B7 30 23 | ext
        LDAA    $3022                                    ; 44D0: B6 30 22 | ext
        ANDA    #$7F                                     ; 44D3: 84 7F | imm8
        STAA    $3022                                    ; 44D5: B7 30 22 | ext
        LDAA    $0896                                    ; 44D8: B6 08 96 | ext
        ANDA    #$FE                                     ; 44DB: 84 FE | imm8
        STAA    $0896                                    ; 44DD: B7 08 96 | ext
        INC     $0897                                    ; 44E0: 7C 08 97 | ext
        LDD     $3FC8                                    ; 44E3: FC 3F C8 | ext
        PSHB                                             ; 44E6: 37 | inh
        PSHA                                             ; 44E7: 36 | inh
        SUBD    $0890                                    ; 44E8: B3 08 90 | ext
        TSTA                                             ; 44EB: 4D | inh
        BEQ     L_44F0                                   ; 44EC: 27 02 | rel
        LDAB    #$FF                                     ; 44EE: C6 FF | imm8
L_44F0:
        PULX                                             ; 44F0: 38 | inh
        STX     $0890                                    ; 44F1: FF 08 90 | ext
        STAB    $0893                                    ; 44F4: F7 08 93 | ext
        LDAA    $0893                                    ; 44F7: B6 08 93 | ext
        LDAB    >$00DE                                   ; 44FA: F6 00 DE | ext
        LSRB                                             ; 44FD: 54 | inh
        LSRB                                             ; 44FE: 54 | inh
        LDX     #$5280                                   ; 44FF: CE 52 80 | imm16
        ABX                                              ; 4502: 3A | inh
        SUBA    $00,X                                    ; 4503: A0 00 | ix
        BLS     L_451F                                   ; 4505: 23 18 | rel
        LDX     #$52C0                                   ; 4507: CE 52 C0 | imm16
        ABX                                              ; 450A: 3A | inh
        ADDA    $00,X                                    ; 450B: AB 00 | ix
        BCC     L_4511                                   ; 450D: 24 02 | rel
        LDAA    #$FF                                     ; 450F: 86 FF | imm8
L_4511:
        STAA    $0894                                    ; 4511: B7 08 94 | ext
        ADDA    $0892                                    ; 4514: BB 08 92 | ext
        BCC     L_451B                                   ; 4517: 24 02 | rel
        LDAA    #$FF                                     ; 4519: 86 FF | imm8
L_451B:
        STAA    $0892                                    ; 451B: B7 08 92 | ext
        RTI                                              ; 451E: 3B | inh
L_451F:
        CLR     $0894                                    ; 451F: 7F 08 94 | ext
        RTI                                              ; 4522: 3B | inh
L_4523:
        TPA                                              ; 4523: 07 | inh
        PSHA                                             ; 4524: 36 | inh
        SEI                                              ; 4525: 0F | inh
        LDAA    $0892                                    ; 4526: B6 08 92 | ext
        STAA    $0899                                    ; 4529: B7 08 99 | ext
        LDD     $089A                                    ; 452C: FC 08 9A | ext
        ADDB    $0892                                    ; 452F: FB 08 92 | ext
        ADCA    #$00                                     ; 4532: 89 00 | imm8
        STD     $089A                                    ; 4534: FD 08 9A | ext
        CLR     $0892                                    ; 4537: 7F 08 92 | ext
        PULA                                             ; 453A: 32 | inh
        TAP                                              ; 453B: 06 | inh
        LDD     $089A                                    ; 453C: FC 08 9A | ext
        RTS                                              ; 453F: 39 | inh
L_4540:
        LDAA    $8577                                    ; 4540: B6 85 77 | ext
        BITA    #$10                                     ; 4543: 85 10 | imm8
        BNE     L_454A                                   ; 4545: 26 03 | rel
        RTS                                              ; 4547: 39 | inh
        FCB     $01,$01                                  ; 4548: 01 01 | unclassified
L_454A:
        LDX     #$3000                                   ; 454A: CE 30 00 | imm16
        CLRA                                             ; 454D: 4F | inh
        JSR     L_40E2                                   ; 454E: BD 40 E2 | ext
        SEI                                              ; 4551: 0F | inh
        LDAA    $0896                                    ; 4552: B6 08 96 | ext
        ANDA    #$FD                                     ; 4555: 84 FD | imm8
        STAA    $0896                                    ; 4557: B7 08 96 | ext
        LDAA    #$01                                     ; 455A: 86 01 | imm8
        JSR     L_40F3                                   ; 455C: BD 40 F3 | ext
        TSTB                                             ; 455F: 5D | inh
        BNE     L_456E                                   ; 4560: 26 0C | rel
        LDAA    $0896                                    ; 4562: B6 08 96 | ext
        ORAA    #$06                                     ; 4565: 8A 06 | imm8
        STAA    $0896                                    ; 4567: B7 08 96 | ext
        CLI                                              ; 456A: 0E | inh
        NOP                                              ; 456B: 01 | inh
        BRA     L_4596                                   ; 456C: 20 28 | rel
L_456E:
        CLI                                              ; 456E: 0E | inh
        LDAA    $34,X                                    ; 456F: A6 34 | ix
        STAA    $0895                                    ; 4571: B7 08 95 | ext
        INC     $089C                                    ; 4574: 7C 08 9C | ext
        CMPA    $85B4                                    ; 4577: B1 85 B4 | ext
        BHI     L_4590                                   ; 457A: 22 14 | rel
        CMPA    $85B5                                    ; 457C: B1 85 B5 | ext
        BCS     L_4590                                   ; 457F: 25 0F | rel
        LDX     #$0896                                   ; 4581: CE 08 96 | imm16
        BCLR    $00,X,$04                                ; 4584: 1D 00 04 | ixbit
        CLR     $0197                                    ; 4587: 7F 01 97 | ext
        BCLR    $E9,$40                                  ; 458A: 15 E9 40 | dirbit
        RTS                                              ; 458D: 39 | inh
        FCB     $01,$01                                  ; 458E: 01 01 | unclassified
L_4590:
        LDX     #$0896                                   ; 4590: CE 08 96 | imm16
        BSET    $00,X,$04                                ; 4593: 1C 00 04 | ixbit
L_4596:
        LDAA    $0197                                    ; 4596: B6 01 97 | ext
        CMPA    $85B3                                    ; 4599: B1 85 B3 | ext
        BHI     L_45A4                                   ; 459C: 22 06 | rel
        INC     $0197                                    ; 459E: 7C 01 97 | ext
        RTS                                              ; 45A1: 39 | inh
        FCB     $01,$01                                  ; 45A2: 01 01 | unclassified
L_45A4:
        BSET    $E9,$40                                  ; 45A4: 14 E9 40 | dirbit
        RTS                                              ; 45A7: 39 | inh
        FCB     $01,$01                                  ; 45A8: 01 01 | unclassified
L_45AA:
        JSR     L_42A9                                   ; 45AA: BD 42 A9 | ext
        JSR     L_45B1                                   ; 45AD: BD 45 B1 | ext
        RTS                                              ; 45B0: 39 | inh
L_45B1:
        PSHA                                             ; 45B1: 36 | inh
        TPA                                              ; 45B2: 07 | inh
        PSHA                                             ; 45B3: 36 | inh
        PSHB                                             ; 45B4: 37 | inh
        SEI                                              ; 45B5: 0F | inh
        LDAA    $0800                                    ; 45B6: B6 08 00 | ext
        ORAA    #$20                                     ; 45B9: 8A 20 | imm8
        STAA    $0800                                    ; 45BB: B7 08 00 | ext
        BSET    $6F,$20                                  ; 45BE: 14 6F 20 | dirbit
        JSR     L_4183                                   ; 45C1: BD 41 83 | ext
        PULB                                             ; 45C4: 33 | inh
        PULA                                             ; 45C5: 32 | inh
        TAP                                              ; 45C6: 06 | inh
        PULA                                             ; 45C7: 32 | inh
        RTS                                              ; 45C8: 39 | inh
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 45C9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF              ; 45D9: FF FF FF FF FF FF FF | unclassified
L_45E0:
        PSHX                                             ; 45E0: 3C | inh
        PSHB                                             ; 45E1: 37 | inh
        PSHA                                             ; 45E2: 36 | inh
        ANDB    #$F3                                     ; 45E3: C4 F3 | imm8
        LDAA    $0800                                    ; 45E5: B6 08 00 | ext
        BITA    #$80                                     ; 45E8: 85 80 | imm8
        BEQ     L_45EE                                   ; 45EA: 27 02 | rel
        ORAB    #$04                                     ; 45EC: CA 04 | imm8
L_45EE:
        BITA    #$20                                     ; 45EE: 85 20 | imm8
        BNE     L_45F4                                   ; 45F0: 26 02 | rel
        ORAB    #$08                                     ; 45F2: CA 08 | imm8
L_45F4:
        PULA                                             ; 45F4: 32 | inh
        LDX     #$4FF0                                   ; 45F5: CE 4F F0 | imm16
        BRCLR   $00,X,$01,L_45FE                         ; 45F8: 1F 00 01 02 | ixbitrel
        ANDA    #$FB                                     ; 45FC: 84 FB | imm8
L_45FE:
        STD     $3FFC                                    ; 45FE: FD 3F FC | ext
        PULB                                             ; 4601: 33 | inh
        PULX                                             ; 4602: 38 | inh
        RTS                                              ; 4603: 39 | inh
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4604: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4614: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4624: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4634: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4644: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4654: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4664: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4674: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4684: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4694: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46A4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46B4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46C4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46D4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46E4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 46F4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4704: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4714: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4724: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4734: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4744: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4754: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4764: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4774: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4784: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4794: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47A4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47B4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47C4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47D4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47E4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 47F4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4804: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4814: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4824: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4834: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4844: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4854: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4864: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4874: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4884: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4894: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48A4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48B4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48C4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48D4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48E4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 48F4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4904: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4914: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4924: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4934: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4944: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4954: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4964: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4974: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4984: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4994: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49A4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49B4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49C4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49D4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49E4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 49F4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4A94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AD4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AE4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4AF4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4B94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BD4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BE4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4BF4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4C94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CD4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CE4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4CF4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4D94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DD4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DE4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4DF4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4E94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4EA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4EB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4EC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4ED4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4EE4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4EF4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F04: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F14: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F24: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F34: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F44: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F54: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F64: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F74: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F84: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4F94: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4FA4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4FB4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4FC4: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$43,$37,$42,$38 ; 4FD4: FF FF FF FF FF FF FF FF FF FF FF FF 43 37 42 38 | unclassified
        FCB     $C7,$B8,$01,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$FF,$FF,$FF ; 4FE4: C7 B8 01 00 FF FF FF FF FF FF FF FF 00 FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 4FF4: FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
L_5000:
        PSHB                                             ; 5000: 37 | inh
        TPA                                              ; 5001: 07 | inh
        PSHA                                             ; 5002: 36 | inh
        SEI                                              ; 5003: 0F | inh
        LDAA    >$0046                                   ; 5004: B6 00 46 | ext
        ANDA    #$FB                                     ; 5007: 84 FB | imm8
        BRSET   $75,$08,L_5011                           ; 5009: 12 75 08 04 | dirbitrel
        BITA    #$18                                     ; 500D: 85 18 | imm8
        BEQ     L_5013                                   ; 500F: 27 02 | rel
L_5011:
        ORAA    #$04                                     ; 5011: 8A 04 | imm8
L_5013:
        STAA    >$0046                                   ; 5013: B7 00 46 | ext
        TAB                                              ; 5016: 16 | inh
        PULA                                             ; 5017: 32 | inh
        TAP                                              ; 5018: 06 | inh
        TBA                                              ; 5019: 17 | inh
        PULB                                             ; 501A: 33 | inh
        JMP     L_A3D5                                   ; 501B: 7E A3 D5 | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 501E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 502E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 503E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 504E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 505E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 506E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 507E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 508E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 509E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50EE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 50FE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 510E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 511E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 512E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 513E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 514E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 515E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 516E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 517E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 518E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 519E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 51AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 51BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 51CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 51DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 51EE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA ; 51FE: FF FF 01 AA 01 AA 01 AA 01 AA 01 AA 01 AA 01 AA | unclassified
        FCB     $01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA ; 520E: 01 AA 01 AA 01 AA 01 AA 01 AA 01 AA 01 AA 01 AA | unclassified
        FCB     $01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$AA,$01,$48,$01,$48,$01,$48 ; 521E: 01 AA 01 AA 01 AA 01 AA 01 AA 01 48 01 48 01 48 | unclassified
        FCB     $01,$48,$01,$48,$01,$48,$01,$48,$01,$48,$01,$48,$01,$48,$01,$48 ; 522E: 01 48 01 48 01 48 01 48 01 48 01 48 01 48 01 48 | unclassified
        FCB     $01,$48,$01,$48,$01,$48,$01,$48,$01,$06,$01,$06,$01,$06,$01,$06 ; 523E: 01 48 01 48 01 48 01 48 01 06 01 06 01 06 01 06 | unclassified
        FCB     $01,$06,$01,$06,$01,$06,$01,$06,$01,$06,$01,$06,$00,$DB,$00,$DB ; 524E: 01 06 01 06 01 06 01 06 01 06 01 06 00 DB 00 DB | unclassified
        FCB     $00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB ; 525E: 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB | unclassified
        FCB     $00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB,$00,$DB ; 526E: 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB 00 DB | unclassified
        FCB     $00,$DB,$30,$30,$30,$30,$30,$30,$30,$30,$10,$10,$10,$10,$10,$10 ; 527E: 00 DB 30 30 30 30 30 30 30 30 10 10 10 10 10 10 | unclassified
        FCB     $10,$10,$10,$19,$1D,$1D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20 ; 528E: 10 10 10 19 1D 1D 20 20 20 20 20 20 20 20 20 20 | unclassified
        FCB     $20,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15 ; 529E: 20 15 15 15 15 15 15 15 15 15 15 15 15 15 15 15 | unclassified
        FCB     $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15 ; 52AE: 15 15 15 15 15 15 15 15 15 15 15 15 15 15 15 15 | unclassified
        FCB     $15,$15,$00,$00,$00,$00,$00,$00,$00,$00,$40,$40,$40,$40,$20,$20 ; 52BE: 15 15 00 00 00 00 00 00 00 00 40 40 40 40 20 20 | unclassified
        FCB     $20,$20,$20,$20,$20,$20,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40 ; 52CE: 20 20 20 20 20 20 40 40 40 40 40 40 40 40 40 40 | unclassified
        FCB     $40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40 ; 52DE: 40 40 40 40 40 40 40 40 40 40 40 40 40 40 40 40 | unclassified
        FCB     $40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40,$40 ; 52EE: 40 40 40 40 40 40 40 40 40 40 40 40 40 40 40 40 | unclassified
        FCB     $40,$40,$00,$06,$10,$10,$12,$12,$15,$12,$12,$12,$12,$12,$12,$12 ; 52FE: 40 40 00 06 10 10 12 12 15 12 12 12 12 12 12 12 | unclassified
        FCB     $12,$12,$12,$DC,$64,$19,$19,$19,$15,$12,$12,$12,$12,$12,$12,$12 ; 530E: 12 12 12 DC 64 19 19 19 15 12 12 12 12 12 12 12 | unclassified
        FCB     $12,$12,$12,$12,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 531E: 12 12 12 12 FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 532E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 533E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 534E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 535E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 536E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$10,$40,$3C,$07,$FF,$FF,$FF,$FF,$E1,$80,$30,$3C,$26,$00 ; 537E: FF FF 10 40 3C 07 FF FF FF FF E1 80 30 3C 26 00 | unclassified
        FCB     $00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 538E: 00 00 00 FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 539E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 53AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 53BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 53CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 53DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 53EE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF                                  ; 53FE: FF FF | unclassified
L_5400:
        PSHX                                             ; 5400: 3C | inh
        PSHY                                             ; 5401: 18 3C | inh
        PSHA                                             ; 5403: 36 | inh
        PSHB                                             ; 5404: 37 | inh
        LDX     #$3000                                   ; 5405: CE 30 00 | imm16
        BCLR    $22,X,$40                                ; 5408: 1D 22 40 | ixbit
        BCLR    $44,$45                                  ; 540B: 15 44 45 | dirbit
        BCLR    $40,$10                                  ; 540E: 15 40 10 | dirbit
        BCLR    $70,$61                                  ; 5411: 15 70 61 | dirbit
        LDX     #$0802                                   ; 5414: CE 08 02 | imm16
        BCLR    $00,X,$61                                ; 5417: 1D 00 61 | ixbit
        CLR     >$00CB                                   ; 541A: 7F 00 CB | ext
        CLR     >$00F0                                   ; 541D: 7F 00 F0 | ext
        CLR     >$00F1                                   ; 5420: 7F 00 F1 | ext
        CLR     >$00F2                                   ; 5423: 7F 00 F2 | ext
        CLR     >$00F3                                   ; 5426: 7F 00 F3 | ext
        LDAA    $08A0                                    ; 5429: B6 08 A0 | ext
        CMPA    #$B6                                     ; 542C: 81 B6 | imm8
        BEQ     L_5468                                   ; 542E: 27 38 | rel
        LDX     #$5388                                   ; 5430: CE 53 88 | imm16
        PSHX                                             ; 5433: 3C | inh
        PULY                                             ; 5434: 18 38 | inh
        LDX     #$0000                                   ; 5436: CE 00 00 | imm16
L_5439:
        LDAA    $19,X                                    ; 5439: A6 19 | ix
        ANDA    $00,Y                                    ; 543B: 18 A4 00 | iy
        STAA    $19,X                                    ; 543E: A7 19 | ix
        LDAA    $22,X                                    ; 5440: A6 22 | ix
        ANDA    $00,Y                                    ; 5442: 18 A4 00 | iy
        STAA    $22,X                                    ; 5445: A7 22 | ix
        LDAA    $47,X                                    ; 5447: A6 47 | ix
        ANDA    $00,Y                                    ; 5449: 18 A4 00 | iy
        STAA    $47,X                                    ; 544C: A7 47 | ix
        LDAA    $BF,X                                    ; 544E: A6 BF | ix
        ANDA    $00,Y                                    ; 5450: 18 A4 00 | iy
        STAA    $BF,X                                    ; 5453: A7 BF | ix
        INX                                              ; 5455: 08 | inh
        INY                                              ; 5456: 18 08 | inh
        CPX     #$0009                                   ; 5458: 8C 00 09 | imm16
        BNE     L_5439                                   ; 545B: 26 DC | rel
        JSR     L_E952                                   ; 545D: BD E9 52 | ext
        STAA    >$003D                                   ; 5460: B7 00 3D | ext
        LDAA    #$B6                                     ; 5463: 86 B6 | imm8
        STAA    $08A0                                    ; 5465: B7 08 A0 | ext
L_5468:
        LDAA    $5383                                    ; 5468: B6 53 83 | ext
        STAA    $08A1                                    ; 546B: B7 08 A1 | ext
        BCLR    $04,$40                                  ; 546E: 15 04 40 | dirbit
        BCLR    $43,$80                                  ; 5471: 15 43 80 | dirbit
        BCLR    $E8,$10                                  ; 5474: 15 E8 10 | dirbit
        JSR     L_5483                                   ; 5477: BD 54 83 | ext
        JSR     L_5493                                   ; 547A: BD 54 93 | ext
        PULB                                             ; 547D: 33 | inh
        PULA                                             ; 547E: 32 | inh
        PULY                                             ; 547F: 18 38 | inh
        PULX                                             ; 5481: 38 | inh
        RTS                                              ; 5482: 39 | inh
L_5483:
        CLR     $015F                                    ; 5483: 7F 01 5F | ext
        CLR     $0160                                    ; 5486: 7F 01 60 | ext
        CLR     $0161                                    ; 5489: 7F 01 61 | ext
        CLR     $0162                                    ; 548C: 7F 01 62 | ext
        CLR     $0163                                    ; 548F: 7F 01 63 | ext
        RTS                                              ; 5492: 39 | inh
L_5493:
        CLR     $01A0                                    ; 5493: 7F 01 A0 | ext
        CLR     $01A1                                    ; 5496: 7F 01 A1 | ext
        CLR     $0184                                    ; 5499: 7F 01 84 | ext
        CLR     $0185                                    ; 549C: 7F 01 85 | ext
        CLR     $01C8                                    ; 549F: 7F 01 C8 | ext
        CLR     $01C9                                    ; 54A2: 7F 01 C9 | ext
        CLR     $01CA                                    ; 54A5: 7F 01 CA | ext
        BCLR    $65,$F0                                  ; 54A8: 15 65 F0 | dirbit
        BCLR    $E9,$1D                                  ; 54AB: 15 E9 1D | dirbit
        RTS                                              ; 54AE: 39 | inh
L_54AF:
        JSR     L_BA85                                   ; 54AF: BD BA 85 | ext
        JSR     L_C0E8                                   ; 54B2: BD C0 E8 | ext
        RTS                                              ; 54B5: 39 | inh
L_54B6:
        LDAA    $82CD                                    ; 54B6: B6 82 CD | ext
        CLRB                                             ; 54B9: 5F | inh
        STD     $0201                                    ; 54BA: FD 02 01 | ext
        PSHA                                             ; 54BD: 36 | inh
        JMP     L_AE16                                   ; 54BE: 7E AE 16 | ext
L_54C1:
        LDX     #$D000                                   ; 54C1: CE D0 00 | imm16
        JMP     L_DBF4                                   ; 54C4: 7E DB F4 | ext
        FCB     $B6,$01,$2D,$BB,$53,$80,$24,$02,$86,$FF,$B1,$00,$DF,$24,$03,$7E ; 54C7: B6 01 2D BB 53 80 24 02 86 FF B1 00 DF 24 03 7E | unclassified
        FCB     $DD,$96,$7E,$DD,$9D                      ; 54D7: DD 96 7E DD 9D | unclassified
L_54DC:
        LDAA    $012D                                    ; 54DC: B6 01 2D | ext
        ADDA    $5380                                    ; 54DF: BB 53 80 | ext
        BCC     L_54E6                                   ; 54E2: 24 02 | rel
        LDAA    #$FF                                     ; 54E4: 86 FF | imm8
L_54E6:
        CMPA    >$00DF                                   ; 54E6: B1 00 DF | ext
        BCC     L_54EE                                   ; 54E9: 24 03 | rel
        CLR     $012A                                    ; 54EB: 7F 01 2A | ext
L_54EE:
        JMP     L_DC4B                                   ; 54EE: 7E DC 4B | ext
L_54F1:
        LDX     #$3000                                   ; 54F1: CE 30 00 | imm16
        BCLR    $22,X,$40                                ; 54F4: 1D 22 40 | ixbit
        LDAA    #$40                                     ; 54F7: 86 40 | imm8
        STAA    $23,X                                    ; 54F9: A7 23 | ix
        RTI                                              ; 54FB: 3B | inh
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 54FC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 550C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 551C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 552C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 553C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 554C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 555C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 556C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 557C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 558C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 559C: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 55AC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 55BC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 55CC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 55DC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 55EC: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF                          ; 55FC: FF FF FF FF | unclassified
L_5600:
        STAA    $07                                      ; 5600: 97 07 | dir
        STAA    $08B0                                    ; 5602: B7 08 B0 | ext
        CLR     $08B2                                    ; 5605: 7F 08 B2 | ext
        ADDA    $85D3                                    ; 5608: BB 85 D3 | ext
        BCC     L_560F                                   ; 560B: 24 02 | rel
        LDAA    #$FF                                     ; 560D: 86 FF | imm8
L_560F:
        STAA    $0120                                    ; 560F: B7 01 20 | ext
        STAA    $08B1                                    ; 5612: B7 08 B1 | ext
        LDAA    #$A1                                     ; 5615: 86 A1 | imm8
        STAA    $08B3                                    ; 5617: B7 08 B3 | ext
        LDAA    $0120                                    ; 561A: B6 01 20 | ext
        JMP     L_B1C1                                   ; 561D: 7E B1 C1 | ext
L_5620:
        PSHA                                             ; 5620: 36 | inh
        PSHB                                             ; 5621: 37 | inh
        LDAA    $08B3                                    ; 5622: B6 08 B3 | ext
        CMPA    #$A1                                     ; 5625: 81 A1 | imm8
        BNE     L_569D                                   ; 5627: 26 74 | rel
        BRCLR   $73,$80,L_569D                           ; 5629: 13 73 80 70 | dirbitrel
        BRSET   $5B,$10,L_569D                           ; 562D: 12 5B 10 6C | dirbitrel
        BRSET   $63,$08,L_569D                           ; 5631: 12 63 08 68 | dirbitrel
        BRSET   $3F,$08,L_569D                           ; 5635: 12 3F 08 64 | dirbitrel
        BRSET   $40,$80,L_569D                           ; 5639: 12 40 80 60 | dirbitrel
        BRSET   $46,$10,L_569D                           ; 563D: 12 46 10 5C | dirbitrel
        LDAA    $016A                                    ; 5641: B6 01 6A | ext
        CMPA    $85D8                                    ; 5644: B1 85 D8 | ext
        BHI     L_569D                                   ; 5647: 22 54 | rel
        LDAA    $012C                                    ; 5649: B6 01 2C | ext
        ORAA    $0121                                    ; 564C: BA 01 21 | ext
        ORAA    $0123                                    ; 564F: BA 01 23 | ext
        ORAA    $0125                                    ; 5652: BA 01 25 | ext
        ORAA    $012B                                    ; 5655: BA 01 2B | ext
        BNE     L_569D                                   ; 5658: 26 43 | rel
        LDAA    $012D                                    ; 565A: B6 01 2D | ext
        BEQ     L_569D                                   ; 565D: 27 3E | rel
        ADDA    $85DF                                    ; 565F: BB 85 DF | ext
        BCC     L_5666                                   ; 5662: 24 02 | rel
        LDAA    #$FF                                     ; 5664: 86 FF | imm8
L_5666:
        CMPA    $DF                                      ; 5666: 91 DF | dir
        BCS     L_569D                                   ; 5668: 25 33 | rel
        LDAA    $012D                                    ; 566A: B6 01 2D | ext
        SUBA    $85DF                                    ; 566D: B0 85 DF | ext
        BCC     L_5673                                   ; 5670: 24 01 | rel
        CLRA                                             ; 5672: 4F | inh
L_5673:
        CMPA    $DF                                      ; 5673: 91 DF | dir
        BHI     L_569D                                   ; 5675: 22 26 | rel
        LDAA    $08B2                                    ; 5677: B6 08 B2 | ext
        CMPA    #$08                                     ; 567A: 81 08 | imm8
        BCC     L_5686                                   ; 567C: 24 08 | rel
        INCA                                             ; 567E: 4C | inh
        STAA    $08B2                                    ; 567F: B7 08 B2 | ext
        CMPA    #$08                                     ; 5682: 81 08 | imm8
        BCS     L_56A0                                   ; 5684: 25 1A | rel
L_5686:
        LDAA    $07                                      ; 5686: 96 07 | dir
        CMPA    $08B0                                    ; 5688: B1 08 B0 | ext
        BHI     L_5690                                   ; 568B: 22 03 | rel
        STAA    $08B0                                    ; 568D: B7 08 B0 | ext
L_5690:
        LDAA    $0120                                    ; 5690: B6 01 20 | ext
        CMPA    $08B1                                    ; 5693: B1 08 B1 | ext
        BHI     L_56A0                                   ; 5696: 22 08 | rel
        STAA    $08B1                                    ; 5698: B7 08 B1 | ext
        BRA     L_56A0                                   ; 569B: 20 03 | rel
L_569D:
        CLR     $08B2                                    ; 569D: 7F 08 B2 | ext
L_56A0:
        PULB                                             ; 56A0: 33 | inh
        PULA                                             ; 56A1: 32 | inh
        JMP     L_54DC                                   ; 56A2: 7E 54 DC | ext
L_56A5:
        LDAA    $08B3                                    ; 56A5: B6 08 B3 | ext
        CMPA    #$A1                                     ; 56A8: 81 A1 | imm8
        BNE     L_56E4                                   ; 56AA: 26 38 | rel
        LDX     #$0007                                   ; 56AC: CE 00 07 | imm16
        LDAA    $08B0                                    ; 56AF: B6 08 B0 | ext
        BRCLR   $40,$08,L_56BC                           ; 56B2: 13 40 08 06 | dirbitrel
        LDX     #$0120                                   ; 56B6: CE 01 20 | imm16
        LDAA    $08B1                                    ; 56B9: B6 08 B1 | ext
L_56BC:
        ADDA    #$02                                     ; 56BC: 8B 02 | imm8
        BCC     L_56C2                                   ; 56BE: 24 02 | rel
        LDAA    #$FF                                     ; 56C0: 86 FF | imm8
L_56C2:
        CMPA    $00,X                                    ; 56C2: A1 00 | ix
        BHI     L_56DC                                   ; 56C4: 22 16 | rel
        LDAA    >$0009                                   ; 56C6: B6 00 09 | ext
        CMPA    $85ED                                    ; 56C9: B1 85 ED | ext
        BCC     L_56D9                                   ; 56CC: 24 0B | rel
        LDAA    $012B                                    ; 56CE: B6 01 2B | ext
        CMPA    #$FF                                     ; 56D1: 81 FF | imm8
        BEQ     L_56D9                                   ; 56D3: 27 04 | rel
        INCA                                             ; 56D5: 4C | inh
        STAA    $012B                                    ; 56D6: B7 01 2B | ext
L_56D9:
        JMP     L_DE43                                   ; 56D9: 7E DE 43 | ext
L_56DC:
        LDAA    $00,X                                    ; 56DC: A6 00 | ix
        INCA                                             ; 56DE: 4C | inh
        STAA    $00,X                                    ; 56DF: A7 00 | ix
        JMP     L_DE43                                   ; 56E1: 7E DE 43 | ext
L_56E4:
        BRCLR   $40,$08,L_56EB                           ; 56E4: 13 40 08 03 | dirbitrel
        JMP     L_DE2D                                   ; 56E8: 7E DE 2D | ext
L_56EB:
        JMP     L_DE36                                   ; 56EB: 7E DE 36 | ext
L_56EE:
        LDAA    $012D                                    ; 56EE: B6 01 2D | ext
        ADDA    $5380                                    ; 56F1: BB 53 80 | ext
        BCC     L_56F8                                   ; 56F4: 24 02 | rel
        LDAA    #$FF                                     ; 56F6: 86 FF | imm8
L_56F8:
        CMPA    $DF                                      ; 56F8: 91 DF | dir
        BCC     L_574B                                   ; 56FA: 24 4F | rel
        LDAA    $08B3                                    ; 56FC: B6 08 B3 | ext
        CMPA    #$A1                                     ; 56FF: 81 A1 | imm8
        BNE     L_5748                                   ; 5701: 26 45 | rel
        BRSET   $46,$10,L_5748                           ; 5703: 12 46 10 41 | dirbitrel
        BRSET   $40,$80,L_5748                           ; 5707: 12 40 80 3D | dirbitrel
        BRSET   $63,$08,L_5748                           ; 570B: 12 63 08 39 | dirbitrel
        BRSET   $3F,$08,L_5748                           ; 570F: 12 3F 08 35 | dirbitrel
        LDAA    $016A                                    ; 5713: B6 01 6A | ext
        CMPA    $85D8                                    ; 5716: B1 85 D8 | ext
        BHI     L_5748                                   ; 5719: 22 2D | rel
        LDAA    $012C                                    ; 571B: B6 01 2C | ext
        ORAA    $0121                                    ; 571E: BA 01 21 | ext
        ORAA    $0123                                    ; 5721: BA 01 23 | ext
        ORAA    $0125                                    ; 5724: BA 01 25 | ext
        ORAA    $012B                                    ; 5727: BA 01 2B | ext
        BNE     L_5748                                   ; 572A: 26 1C | rel
        PSHX                                             ; 572C: 3C | inh
        LDX     #$0007                                   ; 572D: CE 00 07 | imm16
        LDAA    $08B0                                    ; 5730: B6 08 B0 | ext
        BRCLR   $40,$08,L_573D                           ; 5733: 13 40 08 06 | dirbitrel
        LDX     #$0120                                   ; 5737: CE 01 20 | imm16
        LDAA    $08B1                                    ; 573A: B6 08 B1 | ext
L_573D:
        CMPA    $00,X                                    ; 573D: A1 00 | ix
        BCC     L_5747                                   ; 573F: 24 06 | rel
        DEC     $00,X                                    ; 5741: 6A 00 | ix
        PULX                                             ; 5743: 38 | inh
        JMP     L_DE43                                   ; 5744: 7E DE 43 | ext
L_5747:
        PULX                                             ; 5747: 38 | inh
L_5748:
        JMP     L_DD96                                   ; 5748: 7E DD 96 | ext
L_574B:
        JMP     L_DD9D                                   ; 574B: 7E DD 9D | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 574E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 575E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 576E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 577E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 578E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 579E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 57AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 57BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 57CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 57DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$49,$41,$43,$46,$49,$58,$30,$31,$FF,$FF,$FF,$FF,$FF,$FF ; 57EE: FF FF 49 41 43 46 49 58 30 31 FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 57FE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 580E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 581E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 582E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 583E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 584E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 585E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 586E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 587E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 588E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 589E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58EE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 58FE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 590E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 591E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 592E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 593E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 594E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 595E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 596E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 597E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 598E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 599E: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 59AE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 59BE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 59CE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 59DE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 59EE: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF                                  ; 59FE: FF FF | unclassified
L_5A00:
        PSHA                                             ; 5A00: 36 | inh
        TPA                                              ; 5A01: 07 | inh
        PSHA                                             ; 5A02: 36 | inh
        PSHB                                             ; 5A03: 37 | inh
        SEI                                              ; 5A04: 0F | inh
        LDD     $08B4                                    ; 5A05: FC 08 B4 | ext
        ADDD    #$0001                                   ; 5A08: C3 00 01 | imm16
        STD     $08B4                                    ; 5A0B: FD 08 B4 | ext
        LDD     $0822                                    ; 5A0E: FC 08 22 | ext
        STD     $08B6                                    ; 5A11: FD 08 B6 | ext
        ADDD    $08BA                                    ; 5A14: F3 08 BA | ext
        STD     $08BA                                    ; 5A17: FD 08 BA | ext
        LDD     $08B8                                    ; 5A1A: FC 08 B8 | ext
        ADCB    #$00                                     ; 5A1D: C9 00 | imm8
        ADCA    #$00                                     ; 5A1F: 89 00 | imm8
        STD     $08B8                                    ; 5A21: FD 08 B8 | ext
        PULB                                             ; 5A24: 33 | inh
        PULA                                             ; 5A25: 32 | inh
        TAP                                              ; 5A26: 06 | inh
        PULA                                             ; 5A27: 32 | inh
        BSET    $3E,$80                                  ; 5A28: 14 3E 80 | dirbit
        RTS                                              ; 5A2B: 39 | inh
L_5A2C:
        STX     $0282                                    ; 5A2C: FF 02 82 | ext
        PSHA                                             ; 5A2F: 36 | inh
        TPA                                              ; 5A30: 07 | inh
        PSHA                                             ; 5A31: 36 | inh
        PSHB                                             ; 5A32: 37 | inh
        PSHX                                             ; 5A33: 3C | inh
        SEI                                              ; 5A34: 0F | inh
        CPX     #$5C50                                   ; 5A35: 8C 5C 50 | imm16
        BEQ     L_5A40                                   ; 5A38: 27 06 | rel
L_5A3A:
        PULX                                             ; 5A3A: 38 | inh
        PULB                                             ; 5A3B: 33 | inh
        PULA                                             ; 5A3C: 32 | inh
        TAP                                              ; 5A3D: 06 | inh
        PULA                                             ; 5A3E: 32 | inh
        RTS                                              ; 5A3F: 39 | inh
L_5A40:
        LDD     $8000                                    ; 5A40: FC 80 00 | ext
        STD     $08D0                                    ; 5A43: FD 08 D0 | ext
        LDAA    $0203                                    ; 5A46: B6 02 03 | ext
        STAA    $08D2                                    ; 5A49: B7 08 D2 | ext
        LDAA    >$0006                                   ; 5A4C: B6 00 06 | ext
        STAA    $08D3                                    ; 5A4F: B7 08 D3 | ext
        LDAA    >$0008                                   ; 5A52: B6 00 08 | ext
        STAA    $08D4                                    ; 5A55: B7 08 D4 | ext
        LDAA    >$0019                                   ; 5A58: B6 00 19 | ext
        STAA    $08D5                                    ; 5A5B: B7 08 D5 | ext
        LDAA    >$001A                                   ; 5A5E: B6 00 1A | ext
        STAA    $08D6                                    ; 5A61: B7 08 D6 | ext
        LDAA    >$001B                                   ; 5A64: B6 00 1B | ext
        STAA    $08D7                                    ; 5A67: B7 08 D7 | ext
        LDAA    >$001C                                   ; 5A6A: B6 00 1C | ext
        STAA    $08D8                                    ; 5A6D: B7 08 D8 | ext
        LDAA    >$001D                                   ; 5A70: B6 00 1D | ext
        ANDA    #$3F                                     ; 5A73: 84 3F | imm8
        LDAB    >$0020                                   ; 5A75: F6 00 20 | ext
        ANDB    #$80                                     ; 5A78: C4 80 | imm8
        ABA                                              ; 5A7A: 1B | inh
        LDAB    >$001F                                   ; 5A7B: F6 00 1F | ext
        ANDB    #$08                                     ; 5A7E: C4 08 | imm8
        ASLB                                             ; 5A80: 58 | inh
        ASLB                                             ; 5A81: 58 | inh
        ASLB                                             ; 5A82: 58 | inh
        ABA                                              ; 5A83: 1B | inh
        STAA    $08D9                                    ; 5A84: B7 08 D9 | ext
        LDD     $0820                                    ; 5A87: FC 08 20 | ext
        STD     $08DA                                    ; 5A8A: FD 08 DA | ext
        LDD     $08B6                                    ; 5A8D: FC 08 B6 | ext
        STD     $08DC                                    ; 5A90: FD 08 DC | ext
        LDAA    >$0051                                   ; 5A93: B6 00 51 | ext
        STAA    $08DE                                    ; 5A96: B7 08 DE | ext
        LDAA    $019E                                    ; 5A99: B6 01 9E | ext
        STAA    $08DF                                    ; 5A9C: B7 08 DF | ext
        LDAA    $019D                                    ; 5A9F: B6 01 9D | ext
        STAA    $08E0                                    ; 5AA2: B7 08 E0 | ext
        LDAA    $019A                                    ; 5AA5: B6 01 9A | ext
        STAA    $08E1                                    ; 5AA8: B7 08 E1 | ext
        LDAA    $019F                                    ; 5AAB: B6 01 9F | ext
        STAA    $08E2                                    ; 5AAE: B7 08 E2 | ext
        LDD     $08B4                                    ; 5AB1: FC 08 B4 | ext
        STD     $08E3                                    ; 5AB4: FD 08 E3 | ext
        LDAA    >$005B                                   ; 5AB7: B6 00 5B | ext
        STAA    $08E5                                    ; 5ABA: B7 08 E5 | ext
        LDAA    >$0073                                   ; 5ABD: B6 00 73 | ext
        STAA    $08E6                                    ; 5AC0: B7 08 E6 | ext
        LDAA    >$0074                                   ; 5AC3: B6 00 74 | ext
        STAA    $08E7                                    ; 5AC6: B7 08 E7 | ext
        LDAA    >$0071                                   ; 5AC9: B6 00 71 | ext
        STAA    $08E8                                    ; 5ACC: B7 08 E8 | ext
        LDAA    >$0063                                   ; 5ACF: B6 00 63 | ext
        STAA    $08E9                                    ; 5AD2: B7 08 E9 | ext
        LDAA    $015A                                    ; 5AD5: B6 01 5A | ext
        STAA    $08EA                                    ; 5AD8: B7 08 EA | ext
        LDAA    $0210                                    ; 5ADB: B6 02 10 | ext
        STAA    $08EB                                    ; 5ADE: B7 08 EB | ext
        LDAA    >$003F                                   ; 5AE1: B6 00 3F | ext
        STAA    $08EC                                    ; 5AE4: B7 08 EC | ext
        LDAA    $3E                                      ; 5AE7: 96 3E | dir
        ANDA    #$A0                                     ; 5AE9: 84 A0 | imm8
        LDAB    $04                                      ; 5AEB: D6 04 | dir
        ANDB    #$03                                     ; 5AED: C4 03 | imm8
        ABA                                              ; 5AEF: 1B | inh
        BRCLR   $06,$80,L_5AF6                           ; 5AF0: 13 06 80 02 | dirbitrel
        ORAA    #$04                                     ; 5AF4: 8A 04 | imm8
L_5AF6:
        BRCLR   $06,$40,L_5AFC                           ; 5AF6: 13 06 40 02 | dirbitrel
        ORAA    #$08                                     ; 5AFA: 8A 08 | imm8
L_5AFC:
        BRCLR   $40,$08,L_5B02                           ; 5AFC: 13 40 08 02 | dirbitrel
        ORAA    #$10                                     ; 5B00: 8A 10 | imm8
L_5B02:
        LDAB    $4FF0                                    ; 5B02: F6 4F F0 | ext
        BITB    #$01                                     ; 5B05: C5 01 | imm8
        BEQ     L_5B0B                                   ; 5B07: 27 02 | rel
        ORAA    #$40                                     ; 5B09: 8A 40 | imm8
L_5B0B:
        STAA    $08ED                                    ; 5B0B: B7 08 ED | ext
        LDAA    >$0009                                   ; 5B0E: B6 00 09 | ext
        STAA    $08EE                                    ; 5B11: B7 08 EE | ext
        LDAA    $012B                                    ; 5B14: B6 01 2B | ext
        STAA    $08EF                                    ; 5B17: B7 08 EF | ext
        LDAA    >$00B4                                   ; 5B1A: B6 00 B4 | ext
        STAA    $08F0                                    ; 5B1D: B7 08 F0 | ext
        LDAA    >$00DE                                   ; 5B20: B6 00 DE | ext
        STAA    $08F1                                    ; 5B23: B7 08 F1 | ext
        LDD     $0176                                    ; 5B26: FC 01 76 | ext
        STD     $08F2                                    ; 5B29: FD 08 F2 | ext
        LDD     $08B8                                    ; 5B2C: FC 08 B8 | ext
        STD     $08F4                                    ; 5B2F: FD 08 F4 | ext
        LDD     $08BA                                    ; 5B32: FC 08 BA | ext
        STD     $08F6                                    ; 5B35: FD 08 F6 | ext
        LDAA    $012E                                    ; 5B38: B6 01 2E | ext
        STAA    $08F8                                    ; 5B3B: B7 08 F8 | ext
        LDAA    $016A                                    ; 5B3E: B6 01 6A | ext
        STAA    $08F9                                    ; 5B41: B7 08 F9 | ext
        LDD     $0208                                    ; 5B44: FC 02 08 | ext
        STD     $08FA                                    ; 5B47: FD 08 FA | ext
        LDD     $0180                                    ; 5B4A: FC 01 80 | ext
        STD     $08FC                                    ; 5B4D: FD 08 FC | ext
        LDD     $0193                                    ; 5B50: FC 01 93 | ext
        STD     $08FE                                    ; 5B53: FD 08 FE | ext
        LDAA    $01A2                                    ; 5B56: B6 01 A2 | ext
        STAA    $08A2                                    ; 5B59: B7 08 A2 | ext
        LDAA    $0200                                    ; 5B5C: B6 02 00 | ext
        STAA    $08A3                                    ; 5B5F: B7 08 A3 | ext
        LDAA    $08C8                                    ; 5B62: B6 08 C8 | ext
        STAA    $08A4                                    ; 5B65: B7 08 A4 | ext
        LDD     $01F1                                    ; 5B68: FC 01 F1 | ext
        STD     $08A5                                    ; 5B6B: FD 08 A5 | ext
        LDAA    >$0007                                   ; 5B6E: B6 00 07 | ext
        STAA    $08A7                                    ; 5B71: B7 08 A7 | ext
        LDAA    $01FD                                    ; 5B74: B6 01 FD | ext
        STAA    $08A8                                    ; 5B77: B7 08 A8 | ext
        LDAA    $01FE                                    ; 5B7A: B6 01 FE | ext
        STAA    $08A9                                    ; 5B7D: B7 08 A9 | ext
        LDD     $0204                                    ; 5B80: FC 02 04 | ext
        STD     $08AA                                    ; 5B83: FD 08 AA | ext
        LDAA    $0211                                    ; 5B86: B6 02 11 | ext
        STAA    $08AC                                    ; 5B89: B7 08 AC | ext
        JMP     L_5C30                                   ; 5B8C: 7E 5C 30 | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5B8F: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5B9F: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5BAF: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5BBF: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5BCF: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5BDF: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5BEF: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF                                      ; 5BFF: FF | unclassified
L_5C00:
        LDAA    #$03                                     ; 5C00: 86 03 | imm8
        JSR     L_40E2                                   ; 5C02: BD 40 E2 | ext
        LDAA    #$01                                     ; 5C05: 86 01 | imm8
        JSR     L_40F3                                   ; 5C07: BD 40 F3 | ext
        TST     $0811                                    ; 5C0A: 7D 08 11 | ext
        BNE     L_5C15                                   ; 5C0D: 26 06 | rel
        LDAA    $3034                                    ; 5C0F: B6 30 34 | ext
        STAA    $08AD                                    ; 5C12: B7 08 AD | ext
L_5C15:
        CLR     $0811                                    ; 5C15: 7F 08 11 | ext
        LDAA    #$07                                     ; 5C18: 86 07 | imm8
        JMP     L_40E2                                   ; 5C1A: 7E 40 E2 | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5C1D: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF                              ; 5C2D: FF FF FF | unclassified
L_5C30:
        LDAA    $08AD                                    ; 5C30: B6 08 AD | ext
        STAA    $08AE                                    ; 5C33: B7 08 AE | ext
        JMP     L_5A3A                                   ; 5C36: 7E 5A 3A | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5C39: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$F4,$80,$3D,$02,$8C,$02,$8C ; 5C49: FF FF FF FF FF FF FF 00 00 F4 80 3D 02 8C 02 8C | unclassified
        FCB     $08,$D0,$08,$D1,$08,$D2,$08,$D3,$08,$D4,$08,$D5,$08,$D6,$08,$D7 ; 5C59: 08 D0 08 D1 08 D2 08 D3 08 D4 08 D5 08 D6 08 D7 | unclassified
        FCB     $08,$D8,$08,$D9,$08,$DA,$08,$DB,$08,$DC,$08,$DD,$08,$DE,$08,$DF ; 5C69: 08 D8 08 D9 08 DA 08 DB 08 DC 08 DD 08 DE 08 DF | unclassified
        FCB     $08,$E0,$08,$E1,$08,$E2,$08,$E3,$08,$E4,$08,$E5,$08,$E6,$08,$E7 ; 5C79: 08 E0 08 E1 08 E2 08 E3 08 E4 08 E5 08 E6 08 E7 | unclassified
        FCB     $08,$E8,$08,$E9,$08,$EA,$08,$EB,$08,$EC,$08,$ED,$08,$EE,$08,$EF ; 5C89: 08 E8 08 E9 08 EA 08 EB 08 EC 08 ED 08 EE 08 EF | unclassified
        FCB     $08,$F0,$08,$F1,$08,$F2,$08,$F3,$08,$F4,$08,$F5,$08,$F6,$08,$F7 ; 5C99: 08 F0 08 F1 08 F2 08 F3 08 F4 08 F5 08 F6 08 F7 | unclassified
        FCB     $08,$F8,$08,$F9,$08,$FA,$08,$FB,$08,$FC,$08,$FD,$08,$FE,$08,$FF ; 5CA9: 08 F8 08 F9 08 FA 08 FB 08 FC 08 FD 08 FE 08 FF | unclassified
        FCB     $08,$A2,$08,$A3,$08,$A4,$08,$A5,$08,$A6,$08,$A7,$08,$A8,$08,$A9 ; 5CB9: 08 A2 08 A3 08 A4 08 A5 08 A6 08 A7 08 A8 08 A9 | unclassified
        FCB     $08,$AA,$08,$AB,$08,$AC,$08,$AE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5CC9: 08 AA 08 AB 08 AC 08 AE FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5CD9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5CE9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5CF9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D09: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D19: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D29: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D39: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D49: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D59: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D69: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D79: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D89: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5D99: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DA9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DB9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DC9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DD9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DE9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5DF9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E09: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E19: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E29: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E39: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E49: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E59: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E69: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E79: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E89: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5E99: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5EA9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5EB9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5EC9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5ED9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5EE9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5EF9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F09: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F19: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F29: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F39: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F49: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F59: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F69: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F79: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F89: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5F99: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5FA9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5FB9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5FC9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 5FD9: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$50,$57,$4C,$4F,$47,$30,$34,$33,$FF ; 5FE9: FF FF FF FF FF FF FF 50 57 4C 4F 47 30 34 33 FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF              ; 5FF9: FF FF FF FF FF FF FF | unclassified
L_6000:
        JSR     L_E90E                                   ; 6000: BD E9 0E | ext
        LDAA    #$80                                     ; 6003: 86 80 | imm8
        STAA    $01FD                                    ; 6005: B7 01 FD | ext
        STAA    $01A2                                    ; 6008: B7 01 A2 | ext
        LDAA    #$66                                     ; 600B: 86 66 | imm8
        STAA    $0167                                    ; 600D: B7 01 67 | ext
        CLRA                                             ; 6010: 4F | inh
        STAA    $020A                                    ; 6011: B7 02 0A | ext
        STAA    $021E                                    ; 6014: B7 02 1E | ext
        STAA    $0210                                    ; 6017: B7 02 10 | ext
        STAA    $0220                                    ; 601A: B7 02 20 | ext
        LDAA    #$80                                     ; 601D: 86 80 | imm8
        RTS                                              ; 601F: 39 | inh
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 60F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 61F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 62F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 63F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 64F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 65F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 66F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 67F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 68F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 69F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 6FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7000: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7010: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7020: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7030: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7040: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7050: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7060: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7070: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7080: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7090: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 70F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7100: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7110: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7120: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7130: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7140: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7150: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7160: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7170: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7180: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7190: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 71F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7200: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7210: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7220: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7230: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7240: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7250: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7260: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7270: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7280: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7290: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 72F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7300: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7310: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7320: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7330: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7340: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7350: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7360: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7370: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7380: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7390: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 73F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7400: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7410: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7420: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7430: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7440: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7450: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7460: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7470: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7480: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7490: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 74F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7500: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7510: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7520: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7530: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7540: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7550: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7560: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7570: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7580: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7590: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 75F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7600: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7610: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7620: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7630: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7640: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7650: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7660: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7670: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7680: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7690: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 76F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7700: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7710: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7720: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7730: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7740: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7750: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7760: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7770: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7780: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7790: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 77F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7800: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7810: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7820: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7830: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7840: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7850: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7860: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7870: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7880: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7890: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 78F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7900: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7910: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7920: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7930: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7940: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7950: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7960: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7970: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7980: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7990: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79A0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79B0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79C0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79D0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79E0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 79F0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7A90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7AF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7B90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7BF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7C90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7CF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7D90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7DF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7E90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7EA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7EB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7EC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7ED0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7EE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7EF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F00: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F10: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F20: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F30: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F60: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F70: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F80: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7F90: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FA0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FB0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FC0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FD0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FE0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 7FF0: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified

; ===== D8 REGION =====
        ORG     $8000
        FCB     $C7,$B8,$05,$7A,$2A,$33,$2D,$37,$C7,$01,$91,$80,$92,$80,$00,$0B ; 8000: C7 B8 05 7A 2A 33 2D 37 C7 01 91 80 92 80 00 0B | unclassified
        FCB     $09,$9A,$80,$F6,$40,$02,$02,$00,$00,$39,$08,$08,$00,$77,$00,$00 ; 8010: 09 9A 80 F6 40 02 02 00 00 39 08 08 00 77 00 00 | unclassified
        FCB     $0B,$0A,$00,$1C,$F0,$D0,$81,$08,$80,$03,$02,$40,$64,$00,$20,$0F ; 8020: 0B 0A 00 1C F0 D0 81 08 80 03 02 40 64 00 20 0F | unclassified
        FCB     $41,$41,$41,$41,$41,$41,$41,$41,$41,$25,$22,$1F,$1F,$1C,$1C,$39 ; 8030: 41 41 41 41 41 41 41 41 41 25 22 1F 1F 1C 1C 39 | unclassified
        FCB     $39,$39,$39,$39,$39,$33,$30,$2E,$2B,$28,$25,$25,$22,$22,$39,$39 ; 8040: 39 39 39 39 39 33 30 2E 2B 28 25 25 22 22 39 39 | unclassified
        FCB     $39,$39,$39,$39,$33,$30,$2E,$2B,$28,$25,$25,$22,$22,$39,$39,$39 ; 8050: 39 39 39 39 33 30 2E 2B 28 25 25 22 22 39 39 39 | unclassified
        FCB     $39,$39,$39,$39,$39,$30,$30,$2E,$28,$28,$28,$28,$3F,$3F,$3F,$3F ; 8060: 39 39 39 39 39 30 30 2E 28 28 28 28 3F 3F 3F 3F | unclassified
        FCB     $3C,$3C,$3C,$33,$2E,$28,$28,$28,$28,$28,$28,$55,$77,$77,$61,$47 ; 8070: 3C 3C 3C 33 2E 28 28 28 28 28 28 55 77 77 61 47 | unclassified
        FCB     $41,$3F,$3C,$39,$33,$33,$33,$33,$33,$33,$61,$77,$77,$66,$55,$4A ; 8080: 41 3F 3C 39 33 33 33 33 33 33 61 77 77 66 55 4A | unclassified
        FCB     $41,$41,$3F,$39,$36,$36,$36,$36,$36,$69,$77,$77,$6F,$64,$58,$4A ; 8090: 41 41 3F 39 36 36 36 36 36 69 77 77 6F 64 58 4A | unclassified
        FCB     $47,$44,$41,$39,$33,$33,$33,$33,$6F,$77,$77,$6F,$69,$5E,$55,$4D ; 80A0: 47 44 41 39 33 33 33 33 6F 77 77 6F 69 5E 55 4D | unclassified
        FCB     $44,$41,$39,$36,$36,$36,$36,$75,$77,$77,$75,$72,$64,$55,$52,$50 ; 80B0: 44 41 39 36 36 36 36 75 77 77 75 72 64 55 52 50 | unclassified
        FCB     $4A,$41,$33,$33,$33,$33,$7D,$7D,$77,$72,$72,$69,$55,$52,$50,$4A ; 80C0: 4A 41 33 33 33 33 7D 7D 77 72 72 69 55 52 50 4A | unclassified
        FCB     $44,$33,$33,$33,$33,$80,$80,$77,$75,$72,$69,$55,$52,$50,$4A,$47 ; 80D0: 44 33 33 33 33 80 80 77 75 72 69 55 52 50 4A 47 | unclassified
        FCB     $36,$36,$36,$36,$80,$80,$77,$75,$72,$69,$55,$52,$50,$4A,$3F,$36 ; 80E0: 36 36 36 36 80 80 77 75 72 69 55 52 50 4A 3F 36 | unclassified
        FCB     $36,$36,$36,$00,$40,$05,$66,$72,$72,$72,$72,$66,$72,$72,$72,$72 ; 80F0: 36 36 36 00 40 05 66 72 72 72 72 66 72 72 72 72 | unclassified
        FCB     $66,$72,$72,$72,$72,$61,$61,$72,$72,$72,$50,$50,$50,$5E,$66,$47 ; 8100: 66 72 72 72 72 61 61 72 72 72 50 50 50 5E 66 47 | unclassified
        FCB     $47,$55,$4D,$4D,$44,$44,$50,$4A,$4A,$41,$44,$50,$47,$47,$39,$3F ; 8110: 47 55 4D 4D 44 44 50 4A 4A 41 44 50 47 47 39 3F | unclassified
        FCB     $41,$3F,$3F,$39,$39,$39,$39,$39,$39,$39,$39,$39,$39,$39,$2B,$1A ; 8120: 41 3F 3F 39 39 39 39 39 39 39 39 39 39 39 2B 1A | unclassified
        FCB     $20,$2E,$30,$26,$14,$1A,$28,$00,$00,$1E,$1E,$1E,$1E,$1E,$0C,$1E ; 8130: 20 2E 30 26 14 1A 28 00 00 1E 1E 1E 1E 1E 0C 1E | unclassified
        FCB     $1E,$00,$00,$00,$00,$00,$00,$00,$90,$06,$09,$09,$09,$09,$09,$09 ; 8140: 1E 00 00 00 00 00 00 00 90 06 09 09 09 09 09 09 | unclassified
        FCB     $09,$08,$29,$25,$25,$20,$15,$15,$0E,$0E,$0E,$08,$1E,$17,$15,$14 ; 8150: 09 08 29 25 25 20 15 15 0E 0E 0E 08 1E 17 15 14 | unclassified
        FCB     $14,$0F,$05,$05,$05,$08,$FC,$FB,$FA,$F8,$F0,$EC,$E4,$DA,$CD,$A0 ; 8160: 14 0F 05 05 05 08 FC FB FA F8 F0 EC E4 DA CD A0 | unclassified
        FCB     $22,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$22,$2E,$2E,$2E,$1C,$A0,$06 ; 8170: 22 2E 2E 2E 2E 2E 2E 2E 2E 22 2E 2E 2E 1C A0 06 | unclassified
        FCB     $06,$08,$12,$12,$12,$12,$10,$10,$10,$A0,$11,$11,$0A,$0A,$0A,$0A ; 8180: 06 08 12 12 12 12 10 10 10 A0 11 11 0A 0A 0A 0A | unclassified
        FCB     $0D,$0D,$0D,$0D,$C0,$00,$00,$01,$05,$0A,$0A,$0A,$0A,$0A,$0C,$0C ; 8190: 0D 0D 0D 0D C0 00 00 01 05 0A 0A 0A 0A 0A 0C 0C | unclassified
        FCB     $0A,$0A,$04,$FF,$6B,$64,$3C,$30,$99,$28,$30,$05,$08,$30,$36,$A0 ; 81A0: 0A 0A 04 FF 6B 64 3C 30 99 28 30 05 08 30 36 A0 | unclassified
        FCB     $FF,$4D,$F3,$ED,$A7,$00,$20,$00,$09,$00,$00,$00,$00,$00,$00,$00 ; 81B0: FF 4D F3 ED A7 00 20 00 09 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$1F,$1F,$5F,$57,$4F,$40,$40,$00,$00,$4F,$6E,$5F ; 81C0: 00 00 00 00 1F 1F 5F 57 4F 40 40 00 00 4F 6E 5F | unclassified
        FCB     $4F,$4F,$40,$40,$00,$00,$4F,$6E,$80,$A6,$B3,$CF,$CF,$00,$00,$4F ; 81D0: 4F 4F 40 40 00 00 4F 6E 80 A6 B3 CF CF 00 00 4F | unclassified
        FCB     $6E,$8F,$9F,$C0,$CF,$CF,$00,$00,$4F,$80,$9F,$AE,$C0,$CF,$CF,$00 ; 81E0: 6E 8F 9F C0 CF CF 00 00 4F 80 9F AE C0 CF CF 00 | unclassified
        FCB     $00,$4F,$9F,$9F,$AE,$C0,$CF,$CF,$00,$00,$4F,$9F,$9F,$AE,$B3,$CF ; 81F0: 00 4F 9F 9F AE C0 CF CF 00 00 4F 9F 9F AE B3 CF | unclassified
        FCB     $CF,$00,$00,$4E,$9F,$9F,$AE,$B3,$C0,$C0,$B0,$00,$00,$5A,$80,$80 ; 8200: CF 00 00 4E 9F 9F AE B3 C0 C0 B0 00 00 5A 80 80 | unclassified
        FCB     $80,$80,$10,$60,$04,$4D,$70,$80,$80,$4D,$70,$80,$80,$4D,$70,$80 ; 8210: 80 80 10 60 04 4D 70 80 80 4D 70 80 80 4D 70 80 | unclassified
        FCB     $80,$4D,$70,$80,$80,$4D,$70,$80,$80,$4D,$70,$80,$80,$80,$80,$80 ; 8220: 80 4D 70 80 80 4D 70 80 80 4D 70 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$30,$00,$0D,$00,$00,$08,$08,$08,$08,$08,$08 ; 8230: 80 80 80 80 80 30 00 0D 00 00 08 08 08 08 08 08 | unclassified
        FCB     $08,$08,$08,$08,$08,$00,$00,$0A,$0A,$0A,$16,$18,$1C,$1C,$20,$26 ; 8240: 08 08 08 08 08 00 00 0A 0A 0A 16 18 1C 1C 20 26 | unclassified
        FCB     $26,$28,$00,$00,$0A,$0A,$20,$28,$2A,$2D,$30,$40,$46,$50,$4A,$00 ; 8250: 26 28 00 00 0A 0A 20 28 2A 2D 30 40 46 50 4A 00 | unclassified
        FCB     $00,$0A,$0A,$24,$32,$4B,$50,$52,$64,$78,$7A,$7A,$00,$00,$0A,$0A ; 8260: 00 0A 0A 24 32 4B 50 52 64 78 7A 7A 00 00 0A 0A | unclassified
        FCB     $24,$32,$4B,$5A,$66,$8A,$AF,$B6,$C0,$00,$00,$0A,$0A,$24,$32,$64 ; 8270: 24 32 4B 5A 66 8A AF B6 C0 00 00 0A 0A 24 32 64 | unclassified
        FCB     $82,$87,$C8,$CF,$DC,$FA,$00,$00,$0A,$0A,$24,$32,$64,$82,$87,$C8 ; 8280: 82 87 C8 CF DC FA 00 00 0A 0A 24 32 64 82 87 C8 | unclassified
        FCB     $CF,$DC,$FA,$00,$00,$0A,$0A,$24,$32,$64,$82,$87,$C8,$CF,$DC,$FA ; 8290: CF DC FA 00 00 0A 0A 24 32 64 82 87 C8 CF DC FA | unclassified
        FCB     $4D,$53,$80,$80,$5C,$40,$40,$24,$B8,$00,$68,$15,$40,$A6,$05,$03 ; 82A0: 4D 53 80 80 5C 40 40 24 B8 00 68 15 40 A6 05 03 | unclassified
        FCB     $01,$10,$5C,$14,$3C,$FF,$68,$1A,$FF,$A8,$02,$06,$3C,$40,$FF,$00 ; 82B0: 01 10 5C 14 3C FF 68 1A FF A8 02 06 3C 40 FF 00 | unclassified
        FCB     $91,$93,$78,$93,$0C,$24,$58,$80,$14,$70,$C0,$03,$08,$9C,$0A,$28 ; 82C0: 91 93 78 93 0C 24 58 80 14 70 C0 03 08 9C 0A 28 | unclassified
        FCB     $02,$04,$00,$01,$AC,$54,$86,$7A,$9D,$45,$9D,$45,$9A,$45,$9D,$45 ; 82D0: 02 04 00 01 AC 54 86 7A 9D 45 9D 45 9A 45 9D 45 | unclassified
        FCB     $00,$FE,$28,$9E,$A0,$9A,$46,$7F,$C1,$1A,$AE,$00,$04,$FF,$80,$50 ; 82E0: 00 FE 28 9E A0 9A 46 7F C1 1A AE 00 04 FF 80 50 | unclassified
        FCB     $19,$0F,$0F,$00,$7D,$00,$69,$FF,$FF,$FE,$FE,$00,$10,$03,$12,$00 ; 82F0: 19 0F 0F 00 7D 00 69 FF FF FE FE 00 10 03 12 00 | unclassified
        FCB     $42,$03,$08,$80,$43,$30,$0A,$07,$16,$40,$02,$00,$0A,$20,$04,$C8 ; 8300: 42 03 08 80 43 30 0A 07 16 40 02 00 0A 20 04 C8 | unclassified
        FCB     $98,$24,$08,$A0,$81,$6E,$77,$06,$33,$0A,$E8,$33,$30,$19,$32,$B8 ; 8310: 98 24 08 A0 81 6E 77 06 33 0A E8 33 30 19 32 B8 | unclassified
        FCB     $9C,$0F,$14,$00,$0A,$18,$18,$18,$18,$18,$18,$18,$18,$25,$30,$50 ; 8320: 9C 0F 14 00 0A 18 18 18 18 18 18 18 18 25 30 50 | unclassified
        FCB     $50,$50,$04,$03,$0B,$12,$12,$12,$80,$01,$0B,$14,$1D,$26,$2B,$3A ; 8330: 50 50 04 03 0B 12 12 12 80 01 0B 14 1D 26 2B 3A | unclassified
        FCB     $47,$B8,$1E,$1E,$1E,$1E,$1E,$23,$25,$28,$29,$2A,$32,$32,$32,$10 ; 8340: 47 B8 1E 1E 1E 1E 1E 23 25 28 29 2A 32 32 32 10 | unclassified
        FCB     $00,$11,$A2,$A2,$A2,$97,$93,$8F,$8A,$87,$83,$81,$7E,$77,$74,$71 ; 8350: 00 11 A2 A2 A2 97 93 8F 8A 87 83 81 7E 77 74 71 | unclassified
        FCB     $6C,$69,$66,$A2,$A2,$A2,$A2,$99,$97,$94,$93,$8F,$8F,$8C,$8A,$87 ; 8360: 6C 69 66 A2 A2 A2 A2 99 97 94 93 8F 8F 8C 8A 87 | unclassified
        FCB     $86,$83,$81,$7F,$A2,$A0,$A0,$9F,$9F,$9D,$9D,$9D,$9B,$99,$99,$99 ; 8370: 86 83 81 7F A2 A0 A0 9F 9F 9D 9D 9D 9B 99 99 99 | unclassified
        FCB     $98,$97,$97,$97,$94,$A2,$A0,$A0,$A0,$9F,$9F,$9D,$9D,$9D,$9B,$9B ; 8380: 98 97 97 97 94 A2 A0 A0 A0 9F 9F 9D 9D 9D 9B 9B | unclassified
        FCB     $99,$99,$99,$98,$98,$97,$A2,$A0,$A0,$A0,$A0,$9F,$9F,$9D,$9D,$9D ; 8390: 99 99 99 98 98 97 A2 A0 A0 A0 A0 9F 9F 9D 9D 9D | unclassified
        FCB     $9D,$9B,$9B,$99,$99,$99,$99,$00,$00,$0D,$71,$70,$73,$6E,$6B,$89 ; 83A0: 9D 9B 9B 99 99 99 99 00 00 0D 71 70 73 6E 6B 89 | unclassified
        FCB     $89,$89,$7F,$75,$75,$72,$82,$7A,$79,$6D,$76,$8B,$9C,$93,$9B,$97 ; 83B0: 89 89 7F 75 75 72 82 7A 79 6D 76 8B 9C 93 9B 97 | unclassified
        FCB     $91,$7E,$8F,$93,$7F,$7E,$7C,$96,$9A,$AA,$AD,$A7,$A7,$AF,$AB,$95 ; 83C0: 91 7E 8F 93 7F 7E 7C 96 9A AA AD A7 A7 AF AB 95 | unclassified
        FCB     $99,$87,$87,$78,$9D,$A9,$A5,$AB,$A9,$AC,$B6,$B1,$AA,$A2,$8A,$8A ; 83D0: 99 87 87 78 9D A9 A5 AB A9 AC B6 B1 AA A2 8A 8A | unclassified
        FCB     $95,$A2,$AB,$B8,$B6,$B6,$B7,$C0,$C0,$AE,$A6,$95,$95,$9E,$A6,$A8 ; 83E0: 95 A2 AB B8 B6 B6 B7 C0 C0 AE A6 95 95 9E A6 A8 | unclassified
        FCB     $AC,$AF,$BA,$B8,$C1,$C2,$B7,$B3,$9D,$9D,$A7,$B6,$B0,$C1,$C1,$C2 ; 83F0: AC AF BA B8 C1 C2 B7 B3 9D 9D A7 B6 B0 C1 C1 C2 | unclassified
        FCB     $C5,$D1,$CF,$BE,$B9,$AC,$AC,$C2,$D6,$E3,$D9,$DD,$DD,$D9,$E6,$E3 ; 8400: C5 D1 CF BE B9 AC AC C2 D6 E3 D9 DD DD D9 E6 E3 | unclassified
        FCB     $CD,$CD,$B5,$B5,$C8,$E0,$EA,$DE,$E0,$EE,$EB,$E9,$E4,$DC,$DC,$BE ; 8410: CD CD B5 B5 C8 E0 EA DE E0 EE EB E9 E4 DC DC BE | unclassified
        FCB     $BE,$CD,$E5,$ED,$F0,$F4,$F2,$EE,$EC,$E8,$D7,$DB,$C8,$C8,$D5,$E6 ; 8420: BE CD E5 ED F0 F4 F2 EE EC E8 D7 DB C8 C8 D5 E6 | unclassified
        FCB     $F0,$F2,$F7,$F7,$FA,$F4,$DC,$D8,$D9,$D6,$D6,$CD,$DC,$D9,$DF,$E8 ; 8430: F0 F2 F7 F7 FA F4 DC D8 D9 D6 D6 CD DC D9 DF E8 | unclassified
        FCB     $ED,$ED,$DE,$DE,$D7,$DF,$10,$D3,$D0,$C8,$BD,$B3,$A9,$A5,$9E,$98 ; 8440: ED ED DE DE D7 DF 10 D3 D0 C8 BD B3 A9 A5 9E 98 | unclassified
        FCB     $91,$8E,$89,$84,$80,$7F,$7E,$6B,$80,$80,$A0,$A0,$A0,$93,$93,$8D ; 8450: 91 8E 89 84 80 7F 7E 6B 80 80 A0 A0 A0 93 93 8D | unclassified
        FCB     $83,$7F,$7B,$77,$77,$77,$77,$77,$77,$08,$20,$20,$25,$30,$40,$40 ; 8460: 83 7F 7B 77 77 77 77 77 77 08 20 20 25 30 40 40 | unclassified
        FCB     $40,$40,$40,$80,$78,$74,$70,$60,$40,$3C,$34,$2C,$28,$20,$18,$10 ; 8470: 40 40 40 80 78 74 70 60 40 3C 34 2C 28 20 18 10 | unclassified
        FCB     $10,$10,$10,$10,$08,$13,$13,$13,$13,$13,$13,$13,$0A,$00,$20,$1D ; 8480: 10 10 10 10 08 13 13 13 13 13 13 13 0A 00 20 1D | unclassified
        FCB     $19,$17,$12,$09,$09,$09,$09,$05,$00,$00,$00,$00,$00,$00,$00,$F6 ; 8490: 19 17 12 09 09 09 09 05 00 00 00 00 00 00 00 F6 | unclassified
        FCB     $F6,$F6,$F6,$F6,$F6,$F6,$F6,$F6,$F6,$F6,$F3,$F3,$F3,$F3,$F3,$F3 ; 84A0: F6 F6 F6 F6 F6 F6 F6 F6 F6 F6 F3 F3 F3 F3 F3 F3 | unclassified
        FCB     $0F,$12,$17,$1B,$20,$2A,$2F,$39,$47,$50,$50,$50,$50,$50,$50,$50 ; 84B0: 0F 12 17 1B 20 2A 2F 39 47 50 50 50 50 50 50 50 | unclassified
        FCB     $50,$6E,$70,$74,$77,$80,$82,$85,$89,$89,$89,$8E,$8E,$8E,$8E,$8E ; 84C0: 50 6E 70 74 77 80 82 85 89 89 89 8E 8E 8E 8E 8E | unclassified
        FCB     $8E,$8E,$08,$00,$15,$2B,$40,$55,$6B,$80,$95,$AB,$88,$83,$80,$80 ; 84D0: 8E 8E 08 00 15 2B 40 55 6B 80 95 AB 88 83 80 80 | unclassified
        FCB     $A0,$B3,$B3,$B3,$B3,$FA,$FA,$FA,$FA,$FA,$A0,$5A,$5A,$5A,$5A,$73 ; 84E0: A0 B3 B3 B3 B3 FA FA FA FA FA A0 5A 5A 5A 5A 73 | unclassified
        FCB     $73,$73,$73,$73,$A0,$78,$78,$78,$78,$78,$78,$78,$78,$78,$A0,$69 ; 84F0: 73 73 73 73 A0 78 78 78 78 78 78 78 78 78 A0 69 | unclassified
        FCB     $69,$0A,$0A,$0A,$02,$02,$02,$04,$32,$23,$0F,$0A,$08,$07,$06,$06 ; 8500: 69 0A 0A 0A 02 02 02 04 32 23 0F 0A 08 07 06 06 | unclassified
        FCB     $06,$60,$60,$60,$60,$60,$60,$60,$60,$60,$64,$64,$64,$64,$64,$64 ; 8510: 06 60 60 60 60 60 60 60 60 60 64 64 64 64 64 64 | unclassified
        FCB     $64,$64,$64,$5C,$5C,$5C,$5C,$5C,$5C,$5C,$5C,$5C,$08,$0A,$0C,$10 ; 8520: 64 64 64 5C 5C 5C 5C 5C 5C 5C 5C 5C 08 0A 0C 10 | unclassified
        FCB     $13,$16,$19,$1D,$21,$0A,$0A,$0A,$10,$10,$18,$1C,$20,$24,$28,$30 ; 8530: 13 16 19 1D 21 0A 0A 0A 10 10 18 1C 20 24 28 30 | unclassified
        FCB     $40,$40,$01,$01,$03,$05,$08,$0C,$10,$18,$30,$60,$C0,$C0,$C0,$15 ; 8540: 40 40 01 01 03 05 08 0C 10 18 30 60 C0 C0 C0 15 | unclassified
        FCB     $08,$06,$04,$04,$03,$02,$02,$01,$10,$20,$46,$2D,$33,$33,$33,$33 ; 8550: 08 06 04 04 03 02 02 01 10 20 46 2D 33 33 33 33 | unclassified
        FCB     $33,$FF,$FF,$FF,$FF,$A0,$80,$60,$60,$60,$80,$A0,$C0,$C0,$40,$0F ; 8560: 33 FF FF FF FF A0 80 60 60 60 80 A0 C0 C0 40 0F | unclassified
        FCB     $0F,$0F,$0F,$0F,$E1,$80,$30,$3C,$26,$00,$00,$00,$00,$0A,$14,$64 ; 8570: 0F 0F 0F 0F E1 80 30 3C 26 00 00 00 00 0A 14 64 | unclassified
        FCB     $78,$3C,$51,$7F,$17,$3C,$92,$1B,$28,$FB,$28,$8A,$F9,$28,$05,$03 ; 8580: 78 3C 51 7F 17 3C 92 1B 28 FB 28 8A F9 28 05 03 | unclassified
        FCB     $28,$05,$30,$F0,$1E,$60,$C0,$1A,$5A,$8C,$1E,$03,$07,$1E,$07,$40 ; 8590: 28 05 30 F0 1E 60 C0 1A 5A 8C 1E 03 07 1E 07 40 | unclassified
        FCB     $80,$0A,$9C,$32,$0A,$40,$02,$1A,$DA,$80,$40,$70,$55,$33,$23,$04 ; 85A0: 80 0A 9C 32 0A 40 02 1A DA 80 40 70 55 33 23 04 | unclassified
        FCB     $00,$04,$04,$A0,$E6,$14,$00,$0A,$3C,$17,$03,$AA,$C0,$FF,$80,$C3 ; 85B0: 00 04 04 A0 E6 14 00 0A 3C 17 03 AA C0 FF 80 C3 | unclassified
        FCB     $22,$44,$02,$28,$F0,$A1,$3C,$0D,$F0,$05,$14,$14,$14,$20,$FF,$00 ; 85C0: 22 44 02 28 F0 A1 3C 0D F0 05 14 14 14 20 FF 00 | unclassified
        FCB     $49,$00,$FF,$0F,$91,$18,$24,$30,$05,$03,$01,$01,$01,$04,$04,$02 ; 85D0: 49 00 FF 0F 91 18 24 30 05 03 01 01 01 04 04 02 | unclassified
        FCB     $C8,$14,$08,$19,$57,$1E,$00,$05,$1A,$0F,$00,$03,$07,$91,$58,$48 ; 85E0: C8 14 08 19 57 1E 00 05 1A 0F 00 03 07 91 58 48 | unclassified
        FCB     $20,$1A,$10,$02,$05,$08,$E0,$40,$30,$60,$05,$08,$20,$40,$28,$28 ; 85F0: 20 1A 10 02 05 08 E0 40 30 60 05 08 20 40 28 28 | unclassified
        FCB     $10,$4A,$4A,$4A,$4A,$4A,$4A,$48,$38,$1F,$14,$14,$14,$14,$14,$14 ; 8600: 10 4A 4A 4A 4A 4A 4A 48 38 1F 14 14 14 14 14 14 | unclassified
        FCB     $14,$14,$37,$2D,$14,$14,$0A,$0A,$0A,$0A,$48,$48,$48,$48,$48,$48 ; 8610: 14 14 37 2D 14 14 0A 0A 0A 0A 48 48 48 48 48 48 | unclassified
        FCB     $44,$44,$40,$40,$40,$40,$40,$FF,$FF,$00,$FF,$FF,$C0,$BE,$FF,$FF ; 8620: 44 44 40 40 40 40 40 FF FF 00 FF FF C0 BE FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$40,$00,$00,$00,$00 ; 8630: FF FF FF FF FF FF FF FF FF FF FF 40 00 00 00 00 | unclassified
        FCB     $00,$50,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8640: 00 50 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$00,$00,$00 ; 8650: 00 00 08 00 00 00 00 00 00 00 00 00 08 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8660: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8670: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$80,$00,$05,$02,$8C,$00,$00,$00 ; 8680: 00 00 00 00 00 00 00 00 80 00 05 02 8C 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$00,$00,$87,$6A,$F4 ; 8690: 00 00 00 00 00 00 00 00 00 FF FF 00 00 87 6A F4 | unclassified
        FCB     $00,$80,$02,$8C,$02,$8C,$86,$BE,$5C,$50,$87,$46,$87,$4F,$87,$58 ; 86A0: 00 80 02 8C 02 8C 86 BE 5C 50 87 46 87 4F 87 58 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$87,$61,$00,$00,$00,$00 ; 86B0: 00 00 00 00 00 00 00 00 00 00 87 61 00 00 00 00 | unclassified
        FCB     $F4,$00,$01,$02,$8C,$02,$8C,$00,$00,$F4,$80,$3C,$02,$8C,$02,$8C ; 86C0: F4 00 01 02 8C 02 8C 00 00 F4 80 3C 02 8C 02 8C | unclassified
        FCB     $08,$D0,$08,$D1,$08,$D2,$08,$D3,$08,$D4,$08,$D5,$08,$D6,$08,$D7 ; 86D0: 08 D0 08 D1 08 D2 08 D3 08 D4 08 D5 08 D6 08 D7 | unclassified
        FCB     $08,$D8,$08,$D9,$08,$DA,$08,$DB,$08,$DC,$08,$DD,$08,$DE,$08,$DF ; 86E0: 08 D8 08 D9 08 DA 08 DB 08 DC 08 DD 08 DE 08 DF | unclassified
        FCB     $08,$E0,$08,$E1,$08,$E2,$08,$E3,$08,$E4,$08,$E5,$08,$E6,$08,$E7 ; 86F0: 08 E0 08 E1 08 E2 08 E3 08 E4 08 E5 08 E6 08 E7 | unclassified
        FCB     $08,$E8,$08,$E9,$08,$EA,$08,$EB,$08,$EC,$08,$ED,$08,$EE,$08,$EF ; 8700: 08 E8 08 E9 08 EA 08 EB 08 EC 08 ED 08 EE 08 EF | unclassified
        FCB     $08,$F0,$08,$F1,$08,$F2,$08,$F3,$08,$F4,$08,$F5,$08,$F6,$08,$F7 ; 8710: 08 F0 08 F1 08 F2 08 F3 08 F4 08 F5 08 F6 08 F7 | unclassified
        FCB     $08,$F8,$08,$F9,$08,$FA,$08,$FB,$08,$FC,$08,$FD,$08,$FE,$08,$FF ; 8720: 08 F8 08 F9 08 FA 08 FB 08 FC 08 FD 08 FE 08 FF | unclassified
        FCB     $08,$A2,$08,$A3,$08,$A4,$08,$A5,$08,$A6,$08,$A7,$08,$A8,$08,$A9 ; 8730: 08 A2 08 A3 08 A4 08 A5 08 A6 08 A7 08 A8 08 A9 | unclassified
        FCB     $08,$AA,$08,$AB,$08,$AC,$00,$00,$F4,$40,$41,$02,$8C,$02,$8C,$00 ; 8740: 08 AA 08 AB 08 AC 00 00 F4 40 41 02 8C 02 8C 00 | unclassified
        FCB     $00,$F4,$40,$09,$02,$8C,$02,$8C,$00,$00,$F4,$00,$01,$02,$8C,$02 ; 8750: 00 F4 40 09 02 8C 02 8C 00 00 F4 00 01 02 8C 02 | unclassified
        FCB     $8C,$00,$00,$F4,$00,$01,$02,$8C,$02,$8C,$87,$8B,$F5,$00,$80,$02 ; 8760: 8C 00 00 F4 00 01 02 8C 02 8C 87 8B F5 00 80 02 | unclassified
        FCB     $8C,$02,$8C,$87,$8B,$87,$94,$88,$47,$88,$50,$88,$59,$00,$00,$00 ; 8770: 8C 02 8C 87 8B 87 94 88 47 88 50 88 59 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$88,$62,$00,$00,$00,$00,$F5,$00,$01 ; 8780: 00 00 00 00 00 00 00 88 62 00 00 00 00 F5 00 01 | unclassified
        FCB     $02,$8C,$02,$8C,$00,$00,$F5,$80,$56,$02,$8C,$02,$8C,$00,$19,$00 ; 8790: 02 8C 02 8C 00 00 F5 80 56 02 8C 02 8C 00 19 00 | unclassified
        FCB     $22,$00,$1A,$00,$23,$00,$1B,$00,$24,$00,$1C,$00,$25,$00,$1D,$00 ; 87A0: 22 00 1A 00 23 00 1B 00 24 00 1C 00 25 00 1D 00 | unclassified
        FCB     $26,$00,$1E,$00,$27,$00,$1F,$00,$28,$00,$20,$00,$29,$00,$21,$00 ; 87B0: 26 00 1E 00 27 00 1F 00 28 00 20 00 29 00 21 00 | unclassified
        FCB     $2A,$00,$60,$00,$62,$00,$68,$00,$66,$00,$6A,$40,$78,$40,$79,$40 ; 87C0: 2A 00 60 00 62 00 68 00 66 00 6A 40 78 40 79 40 | unclassified
        FCB     $87,$40,$88,$40,$8C,$40,$8D,$40,$9C,$40,$9D,$00,$9E,$00,$E3,$01 ; 87D0: 87 40 88 40 8C 40 8D 40 9C 40 9D 00 9E 00 E3 01 | unclassified
        FCB     $45,$01,$47,$01,$48,$00,$5F,$00,$53,$40,$F2,$40,$F3,$40,$A3,$10 ; 87E0: 45 01 47 01 48 00 5F 00 53 40 F2 40 F3 40 A3 10 | unclassified
        FCB     $44,$40,$A5,$40,$A6,$40,$A7,$40,$A8,$00,$AC,$00,$B6,$00,$B7,$00 ; 87F0: 44 40 A5 40 A6 40 A7 40 A8 00 AC 00 B6 00 B7 00 | unclassified
        FCB     $B8,$00,$B9,$00,$BA,$00,$ED,$00,$EE,$01,$36,$01,$37,$00,$51,$00 ; 8800: B8 00 B9 00 BA 00 ED 00 EE 01 36 01 37 00 51 00 | unclassified
        FCB     $E6,$00,$C8,$00,$C9,$00,$CA,$40,$CF,$40,$D0,$40,$D5,$40,$D6,$01 ; 8810: E6 00 C8 00 C9 00 CA 40 CF 40 D0 40 D5 40 D6 01 | unclassified
        FCB     $30,$01,$31,$01,$32,$41,$49,$41,$4A,$00,$72,$00,$0C,$00,$0D,$00 ; 8820: 30 01 31 01 32 41 49 41 4A 00 72 00 0C 00 0D 00 | unclassified
        FCB     $0E,$00,$0F,$00,$10,$00,$11,$00,$12,$00,$13,$01,$9D,$01,$9B,$80 ; 8830: 0E 00 0F 00 10 00 11 00 12 00 13 01 9D 01 9B 80 | unclassified
        FCB     $00,$80,$01,$00,$5A,$00,$58,$00,$00,$F5,$40,$41,$02,$8C,$02,$8C ; 8840: 00 80 01 00 5A 00 58 00 00 F5 40 41 02 8C 02 8C | unclassified
        FCB     $00,$00,$F5,$40,$09,$02,$8C,$02,$8C,$00,$00,$F5,$00,$01,$02,$8C ; 8850: 00 00 F5 40 09 02 8C 02 8C 00 00 F5 00 01 02 8C | unclassified
        FCB     $02,$8C,$00,$00,$F5,$00,$01,$02,$8C,$02,$8C,$00,$00,$00,$00,$00 ; 8860: 02 8C 00 00 F5 00 01 02 8C 02 8C 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8870: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8880: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8890: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88A0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88B0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88C0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88D0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88E0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 88F0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8900: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8910: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8920: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8930: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8940: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8950: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8960: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8970: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8980: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8990: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89A0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89B0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89C0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89D0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89E0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 89F0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8A90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8AF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8B90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8BF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8C90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8CF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8D90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8DF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8E90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8EA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8EB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8EC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8ED0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8EE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8EF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8F90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 8FF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $13,$ED,$00,$00,$00,$00,$00,$00,$00,$00,$80,$0F,$04,$40,$10,$5A ; 9000: 13 ED 00 00 00 00 00 00 00 00 80 0F 04 40 10 5A | unclassified
        FCB     $F0,$FF,$79,$0D,$B9,$0A,$00,$FC,$0A,$0A,$37,$03,$03,$28,$00,$01 ; 9010: F0 FF 79 0D B9 0A 00 FC 0A 0A 37 03 03 28 00 01 | unclassified
        FCB     $0A,$00,$00,$00,$FC,$02,$42,$22,$FC,$AA,$AB,$FC,$02,$AA,$AB,$FF ; 9020: 0A 00 00 00 FC 02 42 22 FC AA AB FC 02 AA AB FF | unclassified
        FCB     $BA,$00,$FC,$DF,$DC,$05,$70,$02,$30,$28,$14,$00,$00,$01,$00,$4B ; 9030: BA 00 FC DF DC 05 70 02 30 28 14 00 00 01 00 4B | unclassified
        FCB     $46,$00,$FF,$FE,$0A,$08,$14,$12,$42,$70,$A0,$38,$64,$96,$42,$70 ; 9040: 46 00 FF FE 0A 08 14 12 42 70 A0 38 64 96 42 70 | unclassified
        FCB     $A0,$38,$64,$96,$13,$13,$16,$1B,$22,$26,$2A,$2C,$2E,$30,$31,$31 ; 9050: A0 38 64 96 13 13 16 1B 22 26 2A 2C 2E 30 31 31 | unclassified
        FCB     $32,$34,$34,$42,$42,$24,$24,$2F,$38,$3F,$45,$4B,$50,$53,$56,$58 ; 9060: 32 34 34 42 42 24 24 2F 38 3F 45 4B 50 53 56 58 | unclassified
        FCB     $5B,$5D,$60,$60,$70,$70,$40,$40,$48,$50,$58,$61,$69,$6F,$76,$7B ; 9070: 5B 5D 60 60 70 70 40 40 48 50 58 61 69 6F 76 7B | unclassified
        FCB     $7E,$80,$87,$8A,$90,$A0,$A0,$12,$12,$12,$12,$12,$12,$12,$12,$12 ; 9080: 7E 80 87 8A 90 A0 A0 12 12 12 12 12 12 12 12 12 | unclassified
        FCB     $12,$12,$12,$12,$12,$12,$38,$38,$1C,$1C,$1C,$1C,$26,$2E,$39,$41 ; 9090: 12 12 12 12 12 12 38 38 1C 1C 1C 1C 26 2E 39 41 | unclassified
        FCB     $48,$4B,$4D,$52,$53,$54,$54,$64,$64,$38,$38,$38,$38,$3F,$48,$54 ; 90A0: 48 4B 4D 52 53 54 54 64 64 38 38 38 38 3F 48 54 | unclassified
        FCB     $5C,$62,$68,$70,$72,$7A,$84,$8C,$96,$96,$13,$16,$1A,$21,$26,$2B ; 90B0: 5C 62 68 70 72 7A 84 8C 96 96 13 16 1A 21 26 2B | unclassified
        FCB     $30,$34,$39,$3D,$40,$41,$41,$41,$42,$42,$42,$1E,$26,$2F,$39,$43 ; 90C0: 30 34 39 3D 40 41 41 41 42 42 42 1E 26 2F 39 43 | unclassified
        FCB     $4D,$56,$5D,$64,$6B,$70,$71,$72,$73,$74,$74,$74,$38,$42,$4C,$55 ; 90D0: 4D 56 5D 64 6B 70 71 72 73 74 74 74 38 42 4C 55 | unclassified
        FCB     $66,$78,$89,$96,$9F,$A7,$AD,$AE,$AF,$AF,$AF,$AF,$AF,$0F,$12,$16 ; 90E0: 66 78 89 96 9F A7 AD AE AF AF AF AF AF 0F 12 16 | unclassified
        FCB     $19,$1C,$1F,$22,$26,$29,$2C,$2F,$32,$36,$39,$3C,$3C,$3C,$1C,$21 ; 90F0: 19 1C 1F 22 26 29 2C 2F 32 36 39 3C 3C 3C 1C 21 | unclassified
        FCB     $27,$2C,$32,$38,$3D,$43,$48,$4E,$53,$59,$5E,$64,$6A,$6A,$6A,$34 ; 9100: 27 2C 32 38 3D 43 48 4E 53 59 5E 64 6A 6A 6A 34 | unclassified
        FCB     $34,$34,$3C,$43,$4B,$52,$65,$77,$80,$87,$90,$99,$A2,$AA,$AA,$AA ; 9110: 34 34 3C 43 4B 52 65 77 80 87 90 99 A2 AA AA AA | unclassified
        FCB     $04,$00,$14,$00,$14,$00,$14,$98,$F6,$5B,$85,$3E,$B8,$65,$1F,$43 ; 9120: 04 00 14 00 14 00 14 98 F6 5B 85 3E B8 65 1F 43 | unclassified
        FCB     $33,$31,$48,$10,$10,$05,$05,$05,$1E,$00,$02,$02,$02,$40,$3D,$66 ; 9130: 33 31 48 10 10 05 05 05 1E 00 02 02 02 40 3D 66 | unclassified
        FCB     $64,$99,$97,$AD,$CE,$2E,$2E,$2E,$FF,$FF,$2E,$0A,$F8,$08,$50,$03 ; 9140: 64 99 97 AD CE 2E 2E 2E FF FF 2E 0A F8 08 50 03 | unclassified
        FCB     $20,$2E,$40,$66,$99,$50,$50,$50,$50,$50,$50,$0A,$0A,$0A,$F3,$F3 ; 9150: 20 2E 40 66 99 50 50 50 50 50 50 0A 0A 0A F3 F3 | unclassified
        FCB     $F3,$08,$08,$08,$3C,$3C,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9160: F3 08 08 08 3C 3C 3C 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9170: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$28,$28,$37,$5A,$5A,$5A,$5A ; 9180: 00 00 00 00 00 00 00 00 00 28 28 37 5A 5A 5A 5A | unclassified
        FCB     $5A,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$14,$14,$14,$14,$23,$37 ; 9190: 5A 5A 5A 5A 5A 5A 5A 5A 5A 5A 14 14 14 14 23 37 | unclassified
        FCB     $3F,$46,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$5A,$0A,$0A,$0A,$0A,$0A ; 91A0: 3F 46 5A 5A 5A 5A 5A 5A 5A 5A 5A 0A 0A 0A 0A 0A | unclassified
        FCB     $12,$23,$2D,$32,$32,$37,$3C,$41,$46,$4B,$4B,$4B,$20,$00,$11,$19 ; 91B0: 12 23 2D 32 32 37 3C 41 46 4B 4B 4B 20 00 11 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 91C0: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 91D0: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 91E0: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 91F0: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 9200: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 9210: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 9220: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 9230: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$20,$00,$11,$0A,$0A,$0A,$0A,$0A,$0A ; 9240: 19 19 19 19 19 19 19 20 00 11 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$05,$05,$05,$05,$05 ; 9250: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 05 05 05 05 05 | unclassified
        FCB     $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$01,$01,$01,$01 ; 9260: 05 05 05 05 05 05 05 05 05 05 05 05 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 9270: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 9280: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 9290: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 92A0: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 92B0: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01 ; 92C0: 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01 | unclassified
        FCB     $01,$01,$00,$00,$05,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 92D0: 01 01 00 00 05 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 92E0: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 92F0: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9300: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9310: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$00,$00,$0B,$94,$76,$76 ; 9320: 80 80 80 80 80 80 80 80 80 80 00 00 0B 94 76 76 | unclassified
        FCB     $76,$78,$7A,$7D,$80,$81,$82,$8A,$94,$75,$75,$75,$77,$79,$7D,$80 ; 9330: 76 78 7A 7D 80 81 82 8A 94 75 75 75 77 79 7D 80 | unclassified
        FCB     $82,$82,$8A,$94,$75,$75,$75,$77,$79,$7D,$80,$82,$82,$8A,$94,$74 ; 9340: 82 82 8A 94 75 75 75 77 79 7D 80 82 82 8A 94 74 | unclassified
        FCB     $74,$74,$76,$78,$7D,$80,$82,$82,$8A,$00,$00,$0B,$94,$7E,$7E,$7E ; 9350: 74 74 76 78 7D 80 82 82 8A 00 00 0B 94 7E 7E 7E | unclassified
        FCB     $7E,$7F,$7F,$80,$81,$82,$8A,$94,$7E,$7E,$7E,$7E,$7F,$7F,$80,$82 ; 9360: 7E 7F 7F 80 81 82 8A 94 7E 7E 7E 7E 7F 7F 80 82 | unclassified
        FCB     $82,$8A,$94,$7E,$7E,$7E,$7E,$7F,$7F,$80,$82,$82,$8A,$94,$7E,$7E ; 9370: 82 8A 94 7E 7E 7E 7E 7F 7F 80 82 82 8A 94 7E 7E | unclassified
        FCB     $7E,$7E,$7F,$7F,$80,$82,$82,$8A,$00,$00,$0B,$94,$80,$80,$80,$80 ; 9380: 7E 7E 7F 7F 80 82 82 8A 00 00 0B 94 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$8A,$94,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9390: 80 80 80 80 80 8A 94 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $8A,$94,$7E,$7E,$7E,$7E,$7E,$7E,$80,$80,$80,$8A,$94,$7E,$7E,$7E ; 93A0: 8A 94 7E 7E 7E 7E 7E 7E 80 80 80 8A 94 7E 7E 7E | unclassified
        FCB     $7E,$7E,$7E,$80,$80,$80,$8A,$00,$00,$11,$01,$01,$0A,$0A,$0A,$0A ; 93B0: 7E 7E 7E 80 80 80 8A 00 00 11 01 01 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$41,$41,$0A,$0A,$0A ; 93C0: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 41 41 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$5A,$5A,$19,$19 ; 93D0: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 5A 5A 19 19 | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$5A,$5A,$21 ; 93E0: 19 19 19 19 19 19 19 19 19 19 19 19 19 5A 5A 21 | unclassified
        FCB     $21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$5A,$5A ; 93F0: 21 21 21 21 21 21 21 21 21 21 21 21 21 21 5A 5A | unclassified
        FCB     $28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$5A ; 9400: 28 28 28 28 28 28 28 28 28 28 28 28 28 28 28 5A | unclassified
        FCB     $5A,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C ; 9410: 5A 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C | unclassified
        FCB     $5A,$5A,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F ; 9420: 5A 5A 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F | unclassified
        FCB     $2F,$5A,$5A,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32 ; 9430: 2F 5A 5A 32 32 32 32 32 32 32 32 32 32 32 32 32 | unclassified
        FCB     $32,$32,$5A,$5A,$35,$35,$35,$35,$35,$35,$35,$35,$35,$35,$35,$35 ; 9440: 32 32 5A 5A 35 35 35 35 35 35 35 35 35 35 35 35 | unclassified
        FCB     $35,$35,$35,$5A,$5A,$39,$39,$39,$39,$39,$39,$39,$39,$39,$39,$39 ; 9450: 35 35 35 5A 5A 39 39 39 39 39 39 39 39 39 39 39 | unclassified
        FCB     $39,$39,$39,$39,$5A,$5A,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9460: 39 39 39 39 5A 5A 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$5A,$5A,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9470: 3C 3C 3C 3C 3C 5A 5A 3C 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$5A,$5A,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9480: 3C 3C 3C 3C 3C 3C 5A 5A 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$5A,$5A,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9490: 3C 3C 3C 3C 3C 3C 3C 5A 5A 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$5A,$5A,$3A,$3A,$3A,$3A,$3A,$3A ; 94A0: 3C 3C 3C 3C 3C 3C 3C 3C 5A 5A 3A 3A 3A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$5A,$5A,$3A,$3A,$3A,$3A,$3A ; 94B0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 5A 5A 3A 3A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$5A,$5A,$5A,$3A,$3A,$3A ; 94C0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 5A 5A 5A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$00,$00,$11,$0A,$0A ; 94D0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 00 00 11 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 94E0: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 94F0: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19 ; 9500: 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 19 | unclassified
        FCB     $19,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21 ; 9510: 19 21 21 21 21 21 21 21 21 21 21 21 21 21 21 21 | unclassified
        FCB     $21,$21,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28 ; 9520: 21 21 28 28 28 28 28 28 28 28 28 28 28 28 28 28 | unclassified
        FCB     $28,$28,$28,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C ; 9530: 28 28 28 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C | unclassified
        FCB     $2C,$2C,$2C,$2C,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F ; 9540: 2C 2C 2C 2C 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F | unclassified
        FCB     $2F,$2F,$2F,$2F,$2F,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32 ; 9550: 2F 2F 2F 2F 2F 32 32 32 32 32 32 32 32 32 32 32 | unclassified
        FCB     $32,$32,$32,$32,$32,$32,$35,$35,$35,$35,$35,$35,$35,$35,$35,$35 ; 9560: 32 32 32 32 32 32 35 35 35 35 35 35 35 35 35 35 | unclassified
        FCB     $35,$35,$35,$35,$35,$35,$35,$39,$39,$39,$39,$39,$39,$39,$39,$39 ; 9570: 35 35 35 35 35 35 35 39 39 39 39 39 39 39 39 39 | unclassified
        FCB     $39,$39,$39,$39,$39,$39,$39,$39,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9580: 39 39 39 39 39 39 39 39 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 9590: 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 95A0: 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C ; 95B0: 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3A,$3A,$3A,$3A ; 95C0: 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A ; 95D0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A ; 95E0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A | unclassified
        FCB     $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$3A,$00 ; 95F0: 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 3A 00 | unclassified
        FCB     $00,$11,$01,$01,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9600: 00 11 01 01 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$41,$41,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9610: 0A 0A 0A 41 41 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$5A,$5A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9620: 0A 0A 0A 0A 5A 5A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$5A,$5A,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E ; 9630: 0A 0A 0A 0A 0A 5A 5A 0E 0E 0E 0E 0E 0E 0E 0E 0E | unclassified
        FCB     $0E,$0E,$0E,$0E,$0E,$0E,$5A,$5A,$13,$13,$13,$13,$13,$13,$13,$13 ; 9640: 0E 0E 0E 0E 0E 0E 5A 5A 13 13 13 13 13 13 13 13 | unclassified
        FCB     $13,$13,$13,$13,$13,$13,$13,$5A,$5A,$16,$16,$16,$16,$16,$16,$16 ; 9650: 13 13 13 13 13 13 13 5A 5A 16 16 16 16 16 16 16 | unclassified
        FCB     $16,$16,$16,$16,$16,$16,$16,$16,$5A,$5A,$1B,$1B,$1B,$1B,$1B,$1B ; 9660: 16 16 16 16 16 16 16 16 5A 5A 1B 1B 1B 1B 1B 1B | unclassified
        FCB     $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$5A,$5A,$1E,$1E,$1E,$1E,$1E ; 9670: 1B 1B 1B 1B 1B 1B 1B 1B 1B 5A 5A 1E 1E 1E 1E 1E | unclassified
        FCB     $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$5A,$5A,$22,$22,$22,$22 ; 9680: 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 5A 5A 22 22 22 22 | unclassified
        FCB     $22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$5A,$5A,$25,$25,$25 ; 9690: 22 22 22 22 22 22 22 22 22 22 22 5A 5A 25 25 25 | unclassified
        FCB     $25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$5A,$5A,$29,$29 ; 96A0: 25 25 25 25 25 25 25 25 25 25 25 25 5A 5A 29 29 | unclassified
        FCB     $29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$5A,$5A,$2A ; 96B0: 29 29 29 29 29 29 29 29 29 29 29 29 29 5A 5A 2A | unclassified
        FCB     $2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$5A,$5A ; 96C0: 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 5A 5A | unclassified
        FCB     $2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$5A ; 96D0: 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 5A | unclassified
        FCB     $5A,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E ; 96E0: 5A 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E | unclassified
        FCB     $5A,$5A,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F ; 96F0: 5A 5A 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F | unclassified
        FCB     $2F,$5A,$5A,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; 9700: 2F 5A 5A 30 30 30 30 30 30 30 30 30 30 30 30 30 | unclassified
        FCB     $30,$30,$5A,$5A,$5A,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; 9710: 30 30 5A 5A 5A 30 30 30 30 30 30 30 30 30 30 30 | unclassified
        FCB     $30,$30,$2D,$00,$00,$11,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9720: 30 30 2D 00 00 11 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9730: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A ; 9740: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A 0A | unclassified
        FCB     $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0E,$0E,$0E,$0E,$0E,$0E,$0E ; 9750: 0A 0A 0A 0A 0A 0A 0A 0A 0A 0E 0E 0E 0E 0E 0E 0E | unclassified
        FCB     $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$13,$13,$13,$13,$13,$13 ; 9760: 0E 0E 0E 0E 0E 0E 0E 0E 0E 0E 13 13 13 13 13 13 | unclassified
        FCB     $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$16,$16,$16,$16,$16 ; 9770: 13 13 13 13 13 13 13 13 13 13 13 16 16 16 16 16 | unclassified
        FCB     $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$1B,$1B,$1B,$1B ; 9780: 16 16 16 16 16 16 16 16 16 16 16 16 1B 1B 1B 1B | unclassified
        FCB     $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1E,$1E,$1E ; 9790: 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1E 1E 1E | unclassified
        FCB     $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$22,$22 ; 97A0: 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 22 22 | unclassified
        FCB     $22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$22,$25 ; 97B0: 22 22 22 22 22 22 22 22 22 22 22 22 22 22 22 25 | unclassified
        FCB     $25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25,$25 ; 97C0: 25 25 25 25 25 25 25 25 25 25 25 25 25 25 25 25 | unclassified
        FCB     $29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29,$29 ; 97D0: 29 29 29 29 29 29 29 29 29 29 29 29 29 29 29 29 | unclassified
        FCB     $29,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A,$2A ; 97E0: 29 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A 2A | unclassified
        FCB     $2A,$2A,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C,$2C ; 97F0: 2A 2A 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C 2C | unclassified
        FCB     $2C,$2C,$2C,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E ; 9800: 2C 2C 2C 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E 2E | unclassified
        FCB     $2E,$2E,$2E,$2E,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F ; 9810: 2E 2E 2E 2E 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F 2F | unclassified
        FCB     $2F,$2F,$2F,$2F,$2F,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; 9820: 2F 2F 2F 2F 2F 30 30 30 30 30 30 30 30 30 30 30 | unclassified
        FCB     $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30 ; 9830: 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 | unclassified
        FCB     $30,$30,$30,$30,$30,$30,$2D,$7E,$7E,$80,$80,$80,$80,$80,$80,$80 ; 9840: 30 30 30 30 30 30 2D 7E 7E 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$85,$85,$7B,$79,$78,$7B,$7C,$7F ; 9850: 80 80 80 80 80 80 80 80 85 85 7B 79 78 7B 7C 7F | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$82,$82,$82,$85,$85,$7B,$7E,$7C,$7E,$80 ; 9860: 80 80 80 80 80 80 82 82 82 85 85 7B 7E 7C 7E 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$82,$82,$82,$7C,$7C,$7C,$7F,$81,$83 ; 9870: 80 80 80 80 80 80 80 82 82 82 7C 7C 7C 7F 81 83 | unclassified
        FCB     $82,$82,$82,$82,$82,$83,$83,$83,$84,$84,$85,$7E,$7E,$7E,$7D,$7D ; 9880: 82 82 82 82 82 83 83 83 84 84 85 7E 7E 7E 7D 7D | unclassified
        FCB     $7D,$7B,$78,$79,$79,$7A,$7A,$7A,$7A,$7A,$7B,$7B,$84,$84,$84,$86 ; 9890: 7D 7B 78 79 79 7A 7A 7A 7A 7A 7B 7B 84 84 84 86 | unclassified
        FCB     $8A,$89,$87,$85,$86,$87,$88,$89,$88,$88,$89,$89,$8A,$00,$80,$20 ; 98A0: 8A 89 87 85 86 87 88 89 88 88 89 89 8A 00 80 20 | unclassified
        FCB     $80,$80,$80,$7B,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76 ; 98B0: 80 80 80 7B 76 76 76 76 76 76 76 76 76 76 76 76 | unclassified
        FCB     $76,$00,$80,$20,$8F,$8F,$8F,$8F,$8F,$8A,$8A,$80,$80,$80,$80,$80 ; 98C0: 76 00 80 20 8F 8F 8F 8F 8F 8A 8A 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$00,$80,$20,$80,$80,$80,$80,$80,$80,$80,$80 ; 98D0: 80 80 80 80 80 00 80 20 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$0D,$0D,$0D,$0E,$0F,$10,$10 ; 98E0: 80 80 80 80 80 80 80 80 80 0D 0D 0D 0E 0F 10 10 | unclassified
        FCB     $10,$11,$11,$11,$11,$11,$11,$13,$13,$13,$0C,$0C,$0C,$0E,$0F,$0F ; 98F0: 10 11 11 11 11 11 11 13 13 13 0C 0C 0C 0E 0F 0F | unclassified
        FCB     $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10 ; 9900: 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 10 | unclassified
        FCB     $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$01,$01,$01,$01 ; 9910: 10 10 10 10 10 10 10 10 10 10 10 10 01 01 01 01 | unclassified
        FCB     $01,$01,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$01,$01,$01 ; 9920: 01 01 00 00 00 00 00 FF FF FF FF FF FF 01 01 01 | unclassified
        FCB     $01,$01,$01,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$01,$01 ; 9930: 01 01 01 00 00 00 00 00 FF FF FF FF FF FF 01 01 | unclassified
        FCB     $01,$01,$01,$01,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$00 ; 9940: 01 01 01 01 00 00 00 00 00 FF FF FF FF FF FF 00 | unclassified
        FCB     $00,$00,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9950: 00 00 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9960: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9970: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9980: 80 80 80 80 80 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9990: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 99A0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 99B0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 99C0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 99D0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$80,$80,$80 ; 99E0: 00 00 00 00 00 00 00 00 00 00 00 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 99F0: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9A00: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9A10: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9A20: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9A30: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9A40: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9A50: 80 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9A60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9A70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$FF,$50,$4D,$50,$4D,$E5,$DC,$00,$00,$00,$00,$00 ; 9A80: 00 00 00 00 FF 50 4D 50 4D E5 DC 00 00 00 00 00 | unclassified
        FCB     $00,$FE,$70,$01,$90,$FD,$FD,$4C,$48,$02,$04,$05,$07,$00,$1E,$28 ; 9A90: 00 FE 70 01 90 FD FD 4C 48 02 04 05 07 00 1E 28 | unclassified
        FCB     $14,$1F,$FF,$00,$C8,$00,$50,$50,$FF,$FF,$A8,$FA,$FA,$A0,$28,$32 ; 9AA0: 14 1F FF 00 C8 00 50 50 FF FF A8 FA FA A0 28 32 | unclassified
        FCB     $46,$1E,$28,$3C,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA ; 9AB0: 46 1E 28 3C FA FA FA FA FA FA FA FA FA FA FA FA | unclassified
        FCB     $FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA,$FA ; 9AC0: FA FA FA FA FA FA FA FA FA FA FA FA FA FA FA FA | unclassified
        FCB     $FA,$FA,$FA,$FA,$FA,$FA,$40,$40,$48,$50,$58,$61,$69,$6F,$76,$7B ; 9AD0: FA FA FA FA FA FA 40 40 48 50 58 61 69 6F 76 7B | unclassified
        FCB     $7E,$80,$87,$8A,$90,$A0,$A0,$1E,$28,$31,$39,$43,$4D,$56,$5D,$64 ; 9AE0: 7E 80 87 8A 90 A0 A0 1E 28 31 39 43 4D 56 5D 64 | unclassified
        FCB     $68,$70,$71,$72,$73,$74,$74,$74,$34,$3C,$44,$4C,$55,$69,$7A,$8C ; 9AF0: 68 70 71 72 73 74 74 74 34 3C 44 4C 55 69 7A 8C | unclassified
        FCB     $96,$A0,$A7,$AA,$AA,$AA,$AA,$AA,$AA,$1E,$1E,$1E,$1E,$1E,$1E,$1E ; 9B00: 96 A0 A7 AA AA AA AA AA AA 1E 1E 1E 1E 1E 1E 1E | unclassified
        FCB     $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$28,$28,$28,$28,$28,$28 ; 9B10: 1E 1E 1E 1E 1E 1E 1E 1E 1E 1E 28 28 28 28 28 28 | unclassified
        FCB     $28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$3C,$3C,$3C,$3C,$3C ; 9B20: 28 28 28 28 28 28 28 28 28 28 28 3C 3C 3C 3C 3C | unclassified
        FCB     $3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$3C,$FF,$FF,$FF,$FF ; 9B30: 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C 3C FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 9B40: FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$4E,$54 ; 9B50: FF FF FF FF FF FF FF FF FF FF FF FF FF FF 4E 54 | unclassified
        FCB     $5E,$65,$6A,$72,$76,$7E,$84,$88,$8D,$93,$9A,$A1,$A8,$A8,$A8,$2A ; 9B60: 5E 65 6A 72 76 7E 84 88 8D 93 9A A1 A8 A8 A8 2A | unclassified
        FCB     $34,$3C,$45,$4E,$58,$61,$68,$6F,$76,$79,$7A,$7B,$7C,$7D,$7D,$7D ; 9B70: 34 3C 45 4E 58 61 68 6F 76 79 7A 7B 7C 7D 7D 7D | unclassified
        FCB     $37,$41,$4B,$54,$65,$77,$88,$95,$9E,$A6,$AC,$AD,$AE,$AE,$AE,$AE ; 9B80: 37 41 4B 54 65 77 88 95 9E A6 AC AD AE AE AE AE | unclassified
        FCB     $AE,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28 ; 9B90: AE 28 28 28 28 28 28 28 28 28 28 28 28 28 28 28 | unclassified
        FCB     $28,$28,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32,$32 ; 9BA0: 28 28 32 32 32 32 32 32 32 32 32 32 32 32 32 32 | unclassified
        FCB     $32,$32,$32,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46,$46 ; 9BB0: 32 32 32 46 46 46 46 46 46 46 46 46 46 46 46 46 | unclassified
        FCB     $46,$46,$46,$46,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9BC0: 46 46 46 46 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$91,$91,$91,$91,$91,$96,$96,$9B,$9B,$A0,$A0 ; 9BD0: 00 00 00 00 00 91 91 91 91 91 96 96 9B 9B A0 A0 | unclassified
        FCB     $A0,$A0,$A0,$A0,$A0,$A0,$78,$78,$78,$78,$78,$78,$78,$78,$78,$78 ; 9BE0: A0 A0 A0 A0 A0 A0 78 78 78 78 78 78 78 78 78 78 | unclassified
        FCB     $78,$78,$78,$78,$78,$78,$78,$28,$28,$28,$28,$28,$28,$28,$28,$28 ; 9BF0: 78 78 78 78 78 78 78 28 28 28 28 28 28 28 28 28 | unclassified
        FCB     $28,$28,$28,$28,$28,$28,$28,$28,$A6,$A6,$99,$80,$7D,$78,$73,$73 ; 9C00: 28 28 28 28 28 28 28 28 A6 A6 99 80 7D 78 73 73 | unclassified
        FCB     $73,$73,$73,$66,$66,$66,$66,$66,$66,$FC,$FC,$FC,$FC,$FC,$FC,$FC ; 9C10: 73 73 73 66 66 66 66 66 66 FC FC FC FC FC FC FC | unclassified
        FCB     $FC,$F4,$E0,$D1,$C2,$B6,$AB,$A1,$99,$91,$3D,$01,$90,$CC,$CC,$CC ; 9C20: FC F4 E0 D1 C2 B6 AB A1 99 91 3D 01 90 CC CC CC | unclassified
        FCB     $BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$BF,$14,$14 ; 9C30: BF BF BF BF BF BF BF BF BF BF BF BF BF BF 14 14 | unclassified
        FCB     $14,$14,$14,$14,$14,$14,$18,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$80 ; 9C40: 14 14 14 14 14 14 18 1F 1F 1F 1F 1F 1F 1F 1F 80 | unclassified
        FCB     $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80 ; 9C50: 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 80 | unclassified
        FCB     $99,$A6,$B8,$BD,$C7,$CC,$D1,$D6,$DB,$E5,$E5,$E5,$E5,$E5,$E5,$E5 ; 9C60: 99 A6 B8 BD C7 CC D1 D6 DB E5 E5 E5 E5 E5 E5 E5 | unclassified
        FCB     $E5,$28,$00,$00,$F0,$09,$14,$7F,$FF,$61,$A2,$00,$80,$08,$60,$22 ; 9C70: E5 28 00 00 F0 09 14 7F FF 61 A2 00 80 08 60 22 | unclassified
        FCB     $87,$70,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$61,$A2 ; 9C80: 87 70 00 00 00 00 00 00 00 00 00 00 00 00 61 A2 | unclassified
        FCB     $00,$00,$08,$60,$22,$86,$40,$00,$00,$00,$00,$00,$00,$00,$04,$00 ; 9C90: 00 00 08 60 22 86 40 00 00 00 00 00 00 00 04 00 | unclassified
        FCB     $32,$00,$00,$AD,$00,$00,$00,$00,$00,$5A,$00,$00,$00,$06,$40,$5D ; 9CA0: 32 00 00 AD 00 00 00 00 00 5A 00 00 00 06 40 5D | unclassified
        FCB     $C0,$3C,$05,$84,$7B,$9E,$B8,$5F,$5C,$40,$00,$30,$00,$14,$0A,$F9 ; 9CB0: C0 3C 05 84 7B 9E B8 5F 5C 40 00 30 00 14 0A F9 | unclassified
        FCB     $28,$00,$64,$0A,$28,$00,$64,$0A,$28,$07,$0A,$28,$0A,$07,$0A,$02 ; 9CC0: 28 00 64 0A 28 00 64 0A 28 07 0A 28 0A 07 0A 02 | unclassified
        FCB     $08,$50,$0A,$C3,$50,$1B,$28,$F0,$FB,$28,$F0,$06,$40,$50,$0A,$00 ; 9CD0: 08 50 0A C3 50 1B 28 F0 FB 28 F0 06 40 50 0A 00 | unclassified
        FCB     $50,$FF,$D8,$50,$40,$01,$90,$50,$1F,$40,$05,$28,$08,$28,$0A,$01 ; 9CE0: 50 FF D8 50 40 01 90 50 1F 40 05 28 08 28 0A 01 | unclassified
        FCB     $90,$06,$40,$50,$43,$69,$52,$78,$A0,$C8,$C8,$14,$05,$50,$05,$50 ; 9CF0: 90 06 40 50 43 69 52 78 A0 C8 C8 14 05 50 05 50 | unclassified
        FCB     $05,$50,$0A,$50,$0A,$40,$0E,$98,$52,$A8,$52,$5B,$85,$65,$1F,$3C ; 9D00: 05 50 0A 50 0A 40 0E 98 52 A8 52 5B 85 65 1F 3C | unclassified
        FCB     $CD,$43,$33,$3C,$CD,$43,$33,$7E,$14,$8A,$E1,$F0,$0A,$AD,$40,$14 ; 9D10: CD 43 33 3C CD 43 33 7E 14 8A E1 F0 0A AD 40 14 | unclassified
        FCB     $32,$32,$32,$05,$05,$05,$05,$34,$2B,$28,$24,$21,$1F,$1B,$18,$14 ; 9D20: 32 32 32 05 05 05 05 34 2B 28 24 21 1F 1B 18 14 | unclassified
        FCB     $10,$0A,$00,$00,$00,$00,$00,$00,$00,$01,$01,$90,$50,$1A,$00,$00 ; 9D30: 10 0A 00 00 00 00 00 00 00 01 01 90 50 1A 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9D90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9DF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9E90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9EA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9EB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9EC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9ED0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9EE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9EF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F20: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F30: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F40: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9F90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9FA0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9FB0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9FC0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9FD0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; 9FE0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B7 ; 9FF0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 B7 | unclassified
L_A000:
        JMP     L_4000                                   ; A000: 7E 40 00 | ext
        FCB     $CE,$30,$00,$86,$01,$A7,$3D,$86,$B8,$A7,$39,$86,$03,$A7,$24,$BD ; A003: CE 30 00 86 01 A7 3D 86 B8 A7 39 86 03 A7 24 BD | unclassified
        FCB     $DA,$F8,$86,$1D,$A7,$3C,$4F,$A7,$00,$86,$04,$A7,$08 ; A013: DA F8 86 1D A7 3C 4F A7 00 86 04 A7 08 | unclassified
L_A020:
        LDX     #$B93A                                   ; A020: CE B9 3A | imm16
        JSR     L_45AA                                   ; A023: BD 45 AA | ext
        LDX     #$0800                                   ; A026: CE 08 00 | imm16
        BCLR    $00,X,$A0                                ; A029: 1D 00 A0 | ixbit
        BCLR    $6F,$A0                                  ; A02C: 15 6F A0 | dirbit
        LDX     #$3000                                   ; A02F: CE 30 00 | imm16
        LDD     $2E,X                                    ; A032: EC 2E | ix
        LDAB    #$26                                     ; A034: C6 26 | imm8
        STAB    $2D,X                                    ; A036: E7 2D | ix
        LDX     #$3FC0                                   ; A038: CE 3F C0 | imm16
        CLRA                                             ; A03B: 4F | inh
        CLRB                                             ; A03C: 5F | inh
L_A03D:
        STD     $00,X                                    ; A03D: ED 00 | ix
        INX                                              ; A03F: 08 | inh
        INX                                              ; A040: 08 | inh
        CPX     #$3FFA                                   ; A041: 8C 3F FA | imm16
        BNE     L_A03D                                   ; A044: 26 F7 | rel
        LDX     #$003E                                   ; A046: CE 00 3E | imm16
L_A049:
        CLR     $00,X                                    ; A049: 6F 00 | ix
        INX                                              ; A04B: 08 | inh
        CPX     #$0232                                   ; A04C: 8C 02 32 | imm16
        BNE     L_A049                                   ; A04F: 26 F8 | rel
        LDX     #$0280                                   ; A051: CE 02 80 | imm16
L_A054:
        CLR     $00,X                                    ; A054: 6F 00 | ix
        INX                                              ; A056: 08 | inh
        CPX     #$03FF                                   ; A057: 8C 03 FF | imm16
        BNE     L_A054                                   ; A05A: 26 F8 | rel
        JSR     L_E8A5                                   ; A05C: BD E8 A5 | ext
        LDAA    $019C                                    ; A05F: B6 01 9C | ext
        CMPA    #$64                                     ; A062: 81 64 | imm8
        BCC     L_A08B                                   ; A064: 24 25 | rel
        CMPA    #$28                                     ; A066: 81 28 | imm8
        BCS     L_A08B                                   ; A068: 25 21 | rel
        BSET    $74,$08                                  ; A06A: 14 74 08 | dirbit
        LDAA    $019D                                    ; A06D: B6 01 9D | ext
        CMPA    #$FC                                     ; A070: 81 FC | imm8
        BCS     L_A08B                                   ; A072: 25 17 | rel
        LDAA    $0199                                    ; A074: B6 01 99 | ext
        CMPA    #$FC                                     ; A077: 81 FC | imm8
        BCS     L_A08B                                   ; A079: 25 10 | rel
        LDAA    $019B                                    ; A07B: B6 01 9B | ext
        CMPA    #$05                                     ; A07E: 81 05 | imm8
        BHI     L_A08B                                   ; A080: 22 09 | rel
        BSET    $5B,$01                                  ; A082: 14 5B 01 | dirbit
        CLR     >$0001                                   ; A085: 7F 00 01 | ext
        JMP     L_A300                                   ; A088: 7E A3 00 | ext
L_A08B:
        BCLR    $05,$10                                  ; A08B: 15 05 10 | dirbit
        LDAA    $303F                                    ; A08E: B6 30 3F | ext
        CMPA    #$0B                                     ; A091: 81 0B | imm8
        BNE     L_A0AC                                   ; A093: 26 17 | rel
        LDX     #$8008                                   ; A095: CE 80 08 | imm16
        JSR     L_E938                                   ; A098: BD E9 38 | ext
        LDAA    $8008                                    ; A09B: B6 80 08 | ext
        CPY     $8006                                    ; A09E: 18 BC 80 06 | ext
        BNE     L_A0A8                                   ; A0A2: 26 04 | rel
        CMPA    #$C7                                     ; A0A4: 81 C7 | imm8
        BEQ     L_A0C7                                   ; A0A6: 27 1F | rel
L_A0A8:
        CMPA    #$AA                                     ; A0A8: 81 AA | imm8
        BEQ     L_A0C7                                   ; A0AA: 27 1B | rel
L_A0AC:
        BSET    $05,$10                                  ; A0AC: 14 05 10 | dirbit
        LDX     #$0800                                   ; A0AF: CE 08 00 | imm16
        JSR     L_45B1                                   ; A0B2: BD 45 B1 | ext
        BSET    $4B,$20                                  ; A0B5: 14 4B 20 | dirbit
        BSET    $1D,$20                                  ; A0B8: 14 1D 20 | dirbit
        JSR     L_E952                                   ; A0BB: BD E9 52 | ext
        STAA    $3D                                      ; A0BE: 97 3D | dir
        LDAA    $019C                                    ; A0C0: B6 01 9C | ext
L_A0C3:
        CMPA    #$64                                     ; A0C3: 81 64 | imm8
        BCC     L_A0C3                                   ; A0C5: 24 FC | rel
L_A0C7:
        JSR     L_E952                                   ; A0C7: BD E9 52 | ext
        CMPA    $3D                                      ; A0CA: 91 3D | dir
        BEQ     L_A106                                   ; A0CC: 27 38 | rel
        LDX     #$000B                                   ; A0CE: CE 00 0B | imm16
L_A0D1:
        CLR     $00,X                                    ; A0D1: 6F 00 | ix
        DEX                                              ; A0D3: 09 | inh
        BNE     L_A0D1                                   ; A0D4: 26 FB | rel
        CLR     $00,X                                    ; A0D6: 6F 00 | ix
        LDX     #$003D                                   ; A0D8: CE 00 3D | imm16
L_A0DB:
        CLR     $00,X                                    ; A0DB: 6F 00 | ix
        DEX                                              ; A0DD: 09 | inh
        CPX     #$0018                                   ; A0DE: 8C 00 18 | imm16
        BNE     L_A0DB                                   ; A0E1: 26 F8 | rel
        LDX     #$0269                                   ; A0E3: CE 02 69 | imm16
L_A0E6:
        CLR     $00,X                                    ; A0E6: 6F 00 | ix
        DEX                                              ; A0E8: 09 | inh
        CPX     #$0231                                   ; A0E9: 8C 02 31 | imm16
        BNE     L_A0E6                                   ; A0EC: 26 F8 | rel
        LDAA    $900D                                    ; A0EE: B6 90 0D | ext
        STAA    $0A                                      ; A0F1: 97 0A | dir
        LDAA    $85E1                                    ; A0F3: B6 85 E1 | ext
        STAA    $07                                      ; A0F6: 97 07 | dir
        LDAA    $85D4                                    ; A0F8: B6 85 D4 | ext
        STAA    $08                                      ; A0FB: 97 08 | dir
        BCLR    $40,$01                                  ; A0FD: 15 40 01 | dirbit
        JSR     L_E90E                                   ; A100: BD E9 0E | ext
        BSET    $63,$40                                  ; A103: 14 63 40 | dirbit
L_A106:
        LDAA    $07                                      ; A106: 96 07 | dir
        ADDA    $85D3                                    ; A108: BB 85 D3 | ext
        BCC     L_A10F                                   ; A10B: 24 02 | rel
        LDAA    #$FF                                     ; A10D: 86 FF | imm8
L_A10F:
        STAA    $0120                                    ; A10F: B7 01 20 | ext
        BCLR    $06,$D3                                  ; A112: 15 06 D3 | dirbit
        LDAB    $70                                      ; A115: D6 70 | dir
        ANDB    #$F3                                     ; A117: C4 F3 | imm8
        ORAB    $06                                      ; A119: DA 06 | dir
        STAB    $70                                      ; A11B: D7 70 | dir
        LDAB    $0802                                    ; A11D: F6 08 02 | ext
        ANDB    #$F3                                     ; A120: C4 F3 | imm8
        ORAB    $06                                      ; A122: DA 06 | dir
        JSR     L_420E                                   ; A124: BD 42 0E | ext
        BSET    $43,$08                                  ; A127: 14 43 08 | dirbit
        LDX     #$0018                                   ; A12A: CE 00 18 | imm16
        LDAB    #$0D                                     ; A12D: C6 0D | imm8
        CLRA                                             ; A12F: 4F | inh
        PSHB                                             ; A130: 37 | inh
L_A131:
        ADDA    $00,X                                    ; A131: AB 00 | ix
        DEX                                              ; A133: 09 | inh
        DECB                                             ; A134: 5A | inh
        BNE     L_A131                                   ; A135: 26 FA | rel
        PULB                                             ; A137: 33 | inh
        TSTA                                             ; A138: 4D | inh
        BEQ     L_A145                                   ; A139: 27 0A | rel
        CLRA                                             ; A13B: 4F | inh
L_A13C:
        INX                                              ; A13C: 08 | inh
        STAA    $00,X                                    ; A13D: A7 00 | ix
        DECB                                             ; A13F: 5A | inh
        BNE     L_A13C                                   ; A140: 26 FA | rel
        BSET    $41,$40                                  ; A142: 14 41 40 | dirbit
L_A145:
        LDAA    $800F                                    ; A145: B6 80 0F | ext
        CLRB                                             ; A148: 5F | inh
        STD     $0186                                    ; A149: FD 01 86 | ext
        LDAB    $3D                                      ; A14C: D6 3D | dir
        LDAA    $2B                                      ; A14E: 96 2B | dir
        BEQ     L_A15B                                   ; A150: 27 09 | rel
        CMPA    $858E                                    ; A152: B1 85 8E | ext
        BCC     L_A15B                                   ; A155: 24 04 | rel
        DECA                                             ; A157: 4A | inh
        INCB                                             ; A158: 5C | inh
        STAA    $2B                                      ; A159: 97 2B | dir
L_A15B:
        LDAA    $2C                                      ; A15B: 96 2C | dir
        BEQ     L_A168                                   ; A15D: 27 09 | rel
        CMPA    $8591                                    ; A15F: B1 85 91 | ext
        BCC     L_A168                                   ; A162: 24 04 | rel
        DECA                                             ; A164: 4A | inh
        INCB                                             ; A165: 5C | inh
        STAA    $2C                                      ; A166: 97 2C | dir
L_A168:
        LDAA    $2D                                      ; A168: 96 2D | dir
        BEQ     L_A175                                   ; A16A: 27 09 | rel
        CMPA    $9CB2                                    ; A16C: B1 9C B2 | ext
        BCC     L_A175                                   ; A16F: 24 04 | rel
        DECA                                             ; A171: 4A | inh
        INCB                                             ; A172: 5C | inh
        STAA    $2D                                      ; A173: 97 2D | dir
L_A175:
        LDAA    $2E                                      ; A175: 96 2E | dir
        BEQ     L_A182                                   ; A177: 27 09 | rel
        CMPA    $9CBE                                    ; A179: B1 9C BE | ext
        BCC     L_A182                                   ; A17C: 24 04 | rel
        DECA                                             ; A17E: 4A | inh
        INCB                                             ; A17F: 5C | inh
        STAA    $2E                                      ; A180: 97 2E | dir
L_A182:
        LDAA    $2F                                      ; A182: 96 2F | dir
        BEQ     L_A18F                                   ; A184: 27 09 | rel
        CMPA    $9CCA                                    ; A186: B1 9C CA | ext
        BCC     L_A18F                                   ; A189: 24 04 | rel
        DECA                                             ; A18B: 4A | inh
        INCB                                             ; A18C: 5C | inh
        STAA    $2F                                      ; A18D: 97 2F | dir
L_A18F:
        LDAA    $30                                      ; A18F: 96 30 | dir
        BEQ     L_A19C                                   ; A191: 27 09 | rel
        CMPA    $9CCE                                    ; A193: B1 9C CE | ext
        BCC     L_A19C                                   ; A196: 24 04 | rel
        DECA                                             ; A198: 4A | inh
        INCB                                             ; A199: 5C | inh
        STAA    $30                                      ; A19A: 97 30 | dir
L_A19C:
        LDAA    $31                                      ; A19C: 96 31 | dir
        BEQ     L_A1A9                                   ; A19E: 27 09 | rel
        CMPA    $9CD2                                    ; A1A0: B1 9C D2 | ext
        BCC     L_A1A9                                   ; A1A3: 24 04 | rel
        DECA                                             ; A1A5: 4A | inh
        INCB                                             ; A1A6: 5C | inh
        STAA    $31                                      ; A1A7: 97 31 | dir
L_A1A9:
        LDAA    $32                                      ; A1A9: 96 32 | dir
        BEQ     L_A1B6                                   ; A1AB: 27 09 | rel
        CMPA    $9CDE                                    ; A1AD: B1 9C DE | ext
        BCC     L_A1B6                                   ; A1B0: 24 04 | rel
        DECA                                             ; A1B2: 4A | inh
        INCB                                             ; A1B3: 5C | inh
        STAA    $32                                      ; A1B4: 97 32 | dir
L_A1B6:
        LDAA    $33                                      ; A1B6: 96 33 | dir
        BEQ     L_A1C3                                   ; A1B8: 27 09 | rel
        CMPA    $9CEA                                    ; A1BA: B1 9C EA | ext
        BCC     L_A1C3                                   ; A1BD: 24 04 | rel
        DECA                                             ; A1BF: 4A | inh
        INCB                                             ; A1C0: 5C | inh
        STAA    $33                                      ; A1C1: 97 33 | dir
L_A1C3:
        LDAA    $34                                      ; A1C3: 96 34 | dir
        BEQ     L_A1D0                                   ; A1C5: 27 09 | rel
        CMPA    $9CEE                                    ; A1C7: B1 9C EE | ext
        BCC     L_A1D0                                   ; A1CA: 24 04 | rel
        DECA                                             ; A1CC: 4A | inh
        INCB                                             ; A1CD: 5C | inh
        STAA    $34                                      ; A1CE: 97 34 | dir
L_A1D0:
        LDAA    $35                                      ; A1D0: 96 35 | dir
        BEQ     L_A1DD                                   ; A1D2: 27 09 | rel
        CMPA    $9CFC                                    ; A1D4: B1 9C FC | ext
        BCC     L_A1DD                                   ; A1D7: 24 04 | rel
        DECA                                             ; A1D9: 4A | inh
        INCB                                             ; A1DA: 5C | inh
        STAA    $35                                      ; A1DB: 97 35 | dir
L_A1DD:
        LDAA    $36                                      ; A1DD: 96 36 | dir
        BEQ     L_A1EA                                   ; A1DF: 27 09 | rel
        CMPA    $9CFE                                    ; A1E1: B1 9C FE | ext
        BCC     L_A1EA                                   ; A1E4: 24 04 | rel
        DECA                                             ; A1E6: 4A | inh
        INCB                                             ; A1E7: 5C | inh
        STAA    $36                                      ; A1E8: 97 36 | dir
L_A1EA:
        LDAA    $37                                      ; A1EA: 96 37 | dir
        BEQ     L_A1F7                                   ; A1EC: 27 09 | rel
        CMPA    $9D00                                    ; A1EE: B1 9D 00 | ext
        BCC     L_A1F7                                   ; A1F1: 24 04 | rel
        DECA                                             ; A1F3: 4A | inh
        INCB                                             ; A1F4: 5C | inh
        STAA    $37                                      ; A1F5: 97 37 | dir
L_A1F7:
        LDAA    $38                                      ; A1F7: 96 38 | dir
        BEQ     L_A204                                   ; A1F9: 27 09 | rel
        CMPA    $9D02                                    ; A1FB: B1 9D 02 | ext
        BCC     L_A204                                   ; A1FE: 24 04 | rel
        DECA                                             ; A200: 4A | inh
        INCB                                             ; A201: 5C | inh
        STAA    $38                                      ; A202: 97 38 | dir
L_A204:
        LDAA    $39                                      ; A204: 96 39 | dir
        BEQ     L_A211                                   ; A206: 27 09 | rel
        CMPA    $9D04                                    ; A208: B1 9D 04 | ext
        BCC     L_A211                                   ; A20B: 24 04 | rel
        DECA                                             ; A20D: 4A | inh
        INCB                                             ; A20E: 5C | inh
        STAA    $39                                      ; A20F: 97 39 | dir
L_A211:
        LDAA    $3A                                      ; A211: 96 3A | dir
        BEQ     L_A21E                                   ; A213: 27 09 | rel
        CMPA    $9D1C                                    ; A215: B1 9D 1C | ext
        BCC     L_A21E                                   ; A218: 24 04 | rel
        DECA                                             ; A21A: 4A | inh
        INCB                                             ; A21B: 5C | inh
        STAA    $3A                                      ; A21C: 97 3A | dir
L_A21E:
        LDAA    $3B                                      ; A21E: 96 3B | dir
        BEQ     L_A22B                                   ; A220: 27 09 | rel
        CMPA    $9D26                                    ; A222: B1 9D 26 | ext
        BCC     L_A22B                                   ; A225: 24 04 | rel
        DECA                                             ; A227: 4A | inh
        INCB                                             ; A228: 5C | inh
        STAA    $3B                                      ; A229: 97 3B | dir
L_A22B:
        BRCLR   $2A,$04,L_A23F                           ; A22B: 13 2A 04 10 | dirbitrel
        LDAA    $3B                                      ; A22F: 96 3B | dir
        CMPA    $9D26                                    ; A231: B1 9D 26 | ext
        BCC     L_A23F                                   ; A234: 24 09 | rel
        INCA                                             ; A236: 4C | inh
        INCA                                             ; A237: 4C | inh
        STAA    $3B                                      ; A238: 97 3B | dir
        BCLR    $2A,$04                                  ; A23A: 15 2A 04 | dirbit
        ADDB    #$02                                     ; A23D: CB 02 | imm8
L_A23F:
        STAB    $3D                                      ; A23F: D7 3D | dir
        LDAA    $019A                                    ; A241: B6 01 9A | ext
        STAA    $0159                                    ; A244: B7 01 59 | ext
        STAA    $0156                                    ; A247: B7 01 56 | ext
        SUBA    #$1A                                     ; A24A: 80 1A | imm8
        LDAB    #$97                                     ; A24C: C6 97 | imm8
        JSR     L_EAF6                                   ; A24E: BD EA F6 | ext
        STAA    $0153                                    ; A251: B7 01 53 | ext
        STAA    $015B                                    ; A254: B7 01 5B | ext
        JSR     L_EA46                                   ; A257: BD EA 46 | ext
        BSET    $72,$01                                  ; A25A: 14 72 01 | dirbit
        BSET    $55,$80                                  ; A25D: 14 55 80 | dirbit
        LDAA    $0249                                    ; A260: B6 02 49 | ext
        PSHA                                             ; A263: 36 | inh
        JSR     L_C0E8                                   ; A264: BD C0 E8 | ext
        LDAA    $0249                                    ; A267: B6 02 49 | ext
        STAA    $50                                      ; A26A: 97 50 | dir
        PULB                                             ; A26C: 33 | inh
        CMPB    $831F                                    ; A26D: F1 83 1F | ext
        BCS     L_A27A                                   ; A270: 25 08 | rel
        CMPA    $8320                                    ; A272: B1 83 20 | ext
        BCS     L_A27A                                   ; A275: 25 03 | rel
        BSET    $04,$10                                  ; A277: 14 04 10 | dirbit
L_A27A:
        LDAA    $82AA                                    ; A27A: B6 82 AA | ext
        STAA    $019F                                    ; A27D: B7 01 9F | ext
        STAA    $0165                                    ; A280: B7 01 65 | ext
        STAA    $0167                                    ; A283: B7 01 67 | ext
        LDAA    $900A                                    ; A286: B6 90 0A | ext
        BITA    #$80                                     ; A289: 85 80 | imm8
        BNE     L_A29A                                   ; A28B: 26 0D | rel
        BSET    $43,$01                                  ; A28D: 14 43 01 | dirbit
        LDAA    $900A                                    ; A290: B6 90 0A | ext
        BITA    #$10                                     ; A293: 85 10 | imm8
        BEQ     L_A29A                                   ; A295: 27 03 | rel
        BSET    $43,$02                                  ; A297: 14 43 02 | dirbit
L_A29A:
        LDAA    $019D                                    ; A29A: B6 01 9D | ext
        CMPA    $0A                                      ; A29D: 91 0A | dir
        BLS     L_A2B9                                   ; A29F: 23 18 | rel
        LDAB    #$80                                     ; A2A1: C6 80 | imm8
        LDX     $0A                                      ; A2A3: DE 0A | dir
        LDY     #$9010                                   ; A2A5: 18 CE 90 10 | imm16
        JSR     L_EB5F                                   ; A2A9: BD EB 5F | ext
        STD     $0A                                      ; A2AC: DD 0A | dir
        CMPA    $900D                                    ; A2AE: B1 90 0D | ext
        BCS     L_A2B9                                   ; A2B1: 25 06 | rel
        LDAA    $900D                                    ; A2B3: B6 90 0D | ext
        CLRB                                             ; A2B6: 5F | inh
        STD     $0A                                      ; A2B7: DD 0A | dir
L_A2B9:
        LDAA    $82A5                                    ; A2B9: B6 82 A5 | ext
        STAA    $0170                                    ; A2BC: B7 01 70 | ext
        JSR     L_EB03                                   ; A2BF: BD EB 03 | ext
        STAA    $016C                                    ; A2C2: B7 01 6C | ext
        STAA    $016B                                    ; A2C5: B7 01 6B | ext
        STAA    $016E                                    ; A2C8: B7 01 6E | ext
        LDD     $3FCA                                    ; A2CB: FC 3F CA | ext
        STD     $0195                                    ; A2CE: FD 01 95 | ext
        LDAA    $08                                      ; A2D1: 96 08 | dir
        STAA    $09                                      ; A2D3: 97 09 | dir
        LDAA    $82CD                                    ; A2D5: B6 82 CD | ext
        STAA    $0201                                    ; A2D8: B7 02 01 | ext
        LDAA    $82C3                                    ; A2DB: B6 82 C3 | ext
        STAA    $01FE                                    ; A2DE: B7 01 FE | ext
        STAA    $0215                                    ; A2E1: B7 02 15 | ext
        LDAA    #$0E                                     ; A2E4: 86 0E | imm8
        STAA    $02                                      ; A2E6: 97 02 | dir
        LDAA    #$80                                     ; A2E8: 86 80 | imm8
        STAA    $01FD                                    ; A2EA: B7 01 FD | ext
        LDAA    #$14                                     ; A2ED: 86 14 | imm8
        STAA    $6D                                      ; A2EF: 97 6D | dir
        JSR     L_E91C                                   ; A2F1: BD E9 1C | ext
        LDD     #$55AA                                   ; A2F4: CC 55 AA | imm16
        STAA    $303A                                    ; A2F7: B7 30 3A | ext
        STAB    $303A                                    ; A2FA: F7 30 3A | ext
        JSR     L_E9D3                                   ; A2FD: BD E9 D3 | ext
L_A300:
        LDAA    #$FF                                     ; A300: 86 FF | imm8
        STAA    $3023                                    ; A302: B7 30 23 | ext
        LDD     $300E                                    ; A305: FC 30 0E | ext
        ADDD    #$0008                                   ; A308: C3 00 08 | imm16
        STD     $301A                                    ; A30B: FD 30 1A | ext
        LDAA    #$20                                     ; A30E: 86 20 | imm8
        STAA    $3022                                    ; A310: B7 30 22 | ext
        JMP     L_A459                                   ; A313: 7E A4 59 | ext
L_A316:
        LDD     $301A                                    ; A316: FC 30 1A | ext
        ADDD    #$0333                                   ; A319: C3 03 33 | imm16
        STD     $301A                                    ; A31C: FD 30 1A | ext
        LDAA    #$20                                     ; A31F: 86 20 | imm8
        STAA    $3023                                    ; A321: B7 30 23 | ext
        BSET    $00,$01                                  ; A324: 14 00 01 | dirbit
        BRCLR   $5B,$01,L_A331                           ; A327: 13 5B 01 06 | dirbitrel
        INC     >$0002                                   ; A32B: 7C 00 02 | ext
        JMP     L_EFF6                                   ; A32E: 7E EF F6 | ext
L_A331:
        JSR     L_5400                                   ; A331: BD 54 00 | ext
        CLI                                              ; A334: 0E | inh
        BRSET   $41,$20,L_A347                           ; A335: 12 41 20 0E | dirbitrel
        BRCLR   $73,$04,L_A344                           ; A339: 13 73 04 07 | dirbitrel
        LDAA    $02                                      ; A33D: 96 02 | dir
        STAA    $03                                      ; A33F: 97 03 | dir
        BSET    $41,$20                                  ; A341: 14 41 20 | dirbit
L_A344:
        BSET    $73,$04                                  ; A344: 14 73 04 | dirbit
L_A347:
        LDD     $3FFA                                    ; A347: FC 3F FA | ext
        TSX                                              ; A34A: 30 | inh
        CPX     #$03F7                                   ; A34B: 8C 03 F7 | imm16
        BEQ     L_A353                                   ; A34E: 27 03 | rel
        BSET    $41,$08                                  ; A350: 14 41 08 | dirbit
L_A353:
        LDS     #$03FF                                   ; A353: 8E 03 FF | imm16
        BITA    #$08                                     ; A356: 85 08 | imm8
        BEQ     L_A363                                   ; A358: 27 09 | rel
        BSET    $74,$04                                  ; A35A: 14 74 04 | dirbit
        LDX     #$3000                                   ; A35D: CE 30 00 | imm16
        JSR     L_40A0                                   ; A360: BD 40 A0 | ext
L_A363:
        BRCLR   $5B,$10,L_A36A                           ; A363: 13 5B 10 03 | dirbitrel
        BCLR    $74,$04                                  ; A367: 15 74 04 | dirbit
L_A36A:
        BRCLR   $46,$10,L_A382                           ; A36A: 13 46 10 14 | dirbitrel
        LDAB    $02AF                                    ; A36E: F6 02 AF | ext
        BITB    #$04                                     ; A371: C5 04 | imm8
        BEQ     L_A382                                   ; A373: 27 0D | rel
        BCLR    $6F,$20                                  ; A375: 15 6F 20 | dirbit
        LDAB    $02B0                                    ; A378: F6 02 B0 | ext
        BITB    #$04                                     ; A37B: C5 04 | imm8
        BEQ     L_A382                                   ; A37D: 27 03 | rel
        BSET    $6F,$20                                  ; A37F: 14 6F 20 | dirbit
L_A382:
        SEI                                              ; A382: 0F | inh
        JSR     L_E8A5                                   ; A383: BD E8 A5 | ext
        CLI                                              ; A386: 0E | inh
        JSR     L_A576                                   ; A387: BD A5 76 | ext
        JSR     L_429A                                   ; A38A: BD 42 9A | ext
        JSR     L_A60B                                   ; A38D: BD A6 0B | ext
        LDAA    $02                                      ; A390: 96 02 | dir
        INCA                                             ; A392: 4C | inh
        CMPA    #$A0                                     ; A393: 81 A0 | imm8
        BNE     L_A3BC                                   ; A395: 26 25 | rel
        BRSET   $73,$80,L_A3A3                           ; A397: 12 73 80 08 | dirbitrel
        CLR     $01A6                                    ; A39B: 7F 01 A6 | ext
        BCLR    $04,$20                                  ; A39E: 15 04 20 | dirbit
        BRA     L_A3BB                                   ; A3A1: 20 18 | rel
L_A3A3:
        BRCLR   $74,$40,L_A3AA                           ; A3A3: 13 74 40 03 | dirbitrel
        INC     $01A6                                    ; A3A7: 7C 01 A6 | ext
L_A3AA:
        LDX     $0142                                    ; A3AA: FE 01 42 | ext
        INX                                              ; A3AD: 08 | inh
        BEQ     L_A3B3                                   ; A3AE: 27 03 | rel
        STX     $0142                                    ; A3B0: FF 01 42 | ext
L_A3B3:
        CPX     $8323                                    ; A3B3: BC 83 23 | ext
        BCS     L_A3BB                                   ; A3B6: 25 03 | rel
        BCLR    $04,$10                                  ; A3B8: 15 04 10 | dirbit
L_A3BB:
        CLRA                                             ; A3BB: 4F | inh
L_A3BC:
        STAA    $02                                      ; A3BC: 97 02 | dir
        BRCLR   $43,$40,L_A3C5                           ; A3BE: 13 43 40 03 | dirbitrel
        JSR     $581B                                    ; A3C2: BD 58 1B | ext
L_A3C5:
        JMP     L_5000                                   ; A3C5: 7E 50 00 | ext
        FCB     $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; A3C8: FF FF FF FF FF FF FF FF FF FF FF FF FF | unclassified
L_A3D5:
        BCLR    $5B,$02                                  ; A3D5: 15 5B 02 | dirbit
        BRCLR   $EA,$01,L_A3DF                           ; A3D8: 13 EA 01 03 | dirbitrel
        BSET    $5B,$02                                  ; A3DC: 14 5B 02 | dirbit
L_A3DF:
        BRCLR   $4B,$20,L_A3F8                           ; A3DF: 13 4B 20 15 | dirbitrel
        BRSET   $02,$01,L_A42C                           ; A3E3: 12 02 01 45 | dirbitrel
        BSET    $55,$80                                  ; A3E7: 14 55 80 | dirbit
        JSR     L_B80F                                   ; A3EA: BD B8 0F | ext
        LDD     #$AA55                                   ; A3ED: CC AA 55 | imm16
        STAA    $303A                                    ; A3F0: B7 30 3A | ext
        STAB    $303A                                    ; A3F3: F7 30 3A | ext
        BRA     L_A42C                                   ; A3F6: 20 34 | rel
L_A3F8:
        BRSET   $02,$01,L_A413                           ; A3F8: 12 02 01 17 | dirbitrel
        JSR     L_B12E                                   ; A3FC: BD B1 2E | ext
        JSR     L_B30E                                   ; A3FF: BD B3 0E | ext
        JSR     L_ED4F                                   ; A402: BD ED 4F | ext
        BRCLR   $02,$02,L_A40E                           ; A405: 13 02 02 05 | dirbitrel
        NOP                                              ; A409: 01 | inh
        NOP                                              ; A40A: 01 | inh
        NOP                                              ; A40B: 01 | inh
        BRA     L_A42C                                   ; A40C: 20 1E | rel
L_A40E:
        JSR     L_B823                                   ; A40E: BD B8 23 | ext
        BRA     L_A42C                                   ; A411: 20 19 | rel
L_A413:
        JSR     L_A698                                   ; A413: BD A6 98 | ext
        BRCLR   $46,$10,L_A429                           ; A416: 13 46 10 0F | dirbitrel
        LDAA    $02B1                                    ; A41A: B6 02 B1 | ext
        BITA    #$80                                     ; A41D: 85 80 | imm8
        BEQ     L_A429                                   ; A41F: 27 08 | rel
        BSET    $5B,$04                                  ; A421: 14 5B 04 | dirbit
        BSET    $55,$80                                  ; A424: 14 55 80 | dirbit
        BRA     L_A42C                                   ; A427: 20 03 | rel
L_A429:
        JSR     L_E9D3                                   ; A429: BD E9 D3 | ext
L_A42C:
        LDAB    $02                                      ; A42C: D6 02 | dir
        ANDB    #$0F                                     ; A42E: C4 0F | imm8
        LDX     #$A473                                   ; A430: CE A4 73 | imm16
        ASLB                                             ; A433: 58 | inh
        ABX                                              ; A434: 3A | inh
        LDX     $00,X                                    ; A435: EE 00 | ix
        JSR     $00,X                                    ; A437: AD 00 | ix
        BCLR    $73,$04                                  ; A439: 15 73 04 | dirbit
        BRCLR   $43,$40,L_A459                           ; A43C: 13 43 40 19 | dirbitrel
        LDAB    $02                                      ; A440: D6 02 | dir
        ANDB    #$0F                                     ; A442: C4 0F | imm8
        ASLB                                             ; A444: 58 | inh
        LDX     #$024A                                   ; A445: CE 02 4A | imm16
        ABX                                              ; A448: 3A | inh
        LDD     $300E                                    ; A449: FC 30 0E | ext
        SUBD    $301A                                    ; A44C: B3 30 1A | ext
        ADDD    #$0333                                   ; A44F: C3 03 33 | imm16
        CPD     $00,X                                    ; A452: 1A A3 00 | ix
        BLS     L_A459                                   ; A455: 23 02 | rel
        STD     $00,X                                    ; A457: ED 00 | ix
L_A459:
        CLI                                              ; A459: 0E | inh
L_A45A:
        BRN     $A45A                                    ; A45A: 21 FE | rel
        LDX     $0224                                    ; A45C: FE 02 24 | ext
        BEQ     L_A46E                                   ; A45F: 27 0D | rel
L_A461:
        DEX                                              ; A461: 09 | inh
        DEX                                              ; A462: 09 | inh
L_A463:
        SEI                                              ; A463: 0F | inh
        LDD     $00,X                                    ; A464: EC 00 | ix
        STD     $00,X                                    ; A466: ED 00 | ix
        CLI                                              ; A468: 0E | inh
        STX     $0224                                    ; A469: FF 02 24 | ext
        BNE     L_A461                                   ; A46C: 26 F3 | rel
L_A46E:
        LDX     #$02D0                                   ; A46E: CE 02 D0 | imm16
        BRA     L_A463                                   ; A471: 20 F0 | rel
DISPATCH_A473:
        FDB     L_DA89                                   ; A473: DA 89 | dispatch index 0
        FDB     L_E9EC                                   ; A475: E9 EC | dispatch index 1
        FDB     L_A493                                   ; A477: A4 93 | dispatch index 2
        FDB     L_DAA7                                   ; A479: DA A7 | dispatch index 3
        FDB     L_DAC2                                   ; A47B: DA C2 | dispatch index 4
        FDB     L_DB37                                   ; A47D: DB 37 | dispatch index 5
        FDB     L_A493                                   ; A47F: A4 93 | dispatch index 6
        FDB     L_DC39                                   ; A481: DC 39 | dispatch index 7
        FDB     L_DE9D                                   ; A483: DE 9D | dispatch index 8
        FDB     L_DEFC                                   ; A485: DE FC | dispatch index 9
        FDB     L_A493                                   ; A487: A4 93 | dispatch index 10
        FDB     L_E012                                   ; A489: E0 12 | dispatch index 11
        FDB     L_A493                                   ; A48B: A4 93 | dispatch index 12
        FDB     L_E035                                   ; A48D: E0 35 | dispatch index 13
        FDB     L_A493                                   ; A48F: A4 93 | dispatch index 14
        FDB     L_E562                                   ; A491: E5 62 | dispatch index 15
L_A493:
        RTS                                              ; A493: 39 | inh
        FCB     $86,$07,$B7,$30,$30,$B6,$01,$48,$F6,$01,$4D,$3D,$7D,$01,$48,$2A ; A494: 86 07 B7 30 30 B6 01 48 F6 01 4D 3D 7D 01 48 2A | unclassified
        FCB     $03,$B0,$01,$4D,$37,$36,$CE,$30,$00,$1F,$30,$80,$FC,$4F,$F6,$30 ; A4A4: 03 B0 01 4D 37 36 CE 30 00 1F 30 80 FC 4F F6 30 | unclassified
        FCB     $31,$FB,$30,$32,$89,$00,$FB,$30,$33,$89,$00,$FB,$30,$34,$89,$00 ; A4B4: 31 FB 30 32 89 00 FB 30 33 89 00 FB 30 34 89 00 | unclassified
        FCB     $04,$04,$C9,$00,$F7,$01,$47,$B6,$01,$46,$CE,$9C,$8E,$1F,$06,$02 ; A4C4: 04 04 C9 00 F7 01 47 B6 01 46 CE 9C 8E 1F 06 02 | unclassified
        FCB     $04,$12,$28,$02,$0D,$F6,$9C,$9E,$53,$F4,$9C,$95,$D4,$29,$C5,$80 ; A4D4: 04 12 28 02 0D F6 9C 9E 53 F4 9C 95 D4 29 C5 80 | unclassified
        FCB     $27,$01,$4F,$81,$39,$23,$02,$86,$39,$B0,$01,$47,$46,$49,$28,$04 ; A4E4: 27 01 4F 81 39 23 02 86 39 B0 01 47 46 49 28 04 | unclassified
        FCB     $86,$7F,$89,$00,$81,$01,$27,$04,$81,$FF,$26,$01,$4F,$B7,$01,$48 ; A4F4: 86 7F 89 00 81 01 27 04 81 FF 26 01 4F B7 01 48 | unclassified
        FCB     $F6,$01,$4C,$3D,$7D,$01,$48,$2A,$03,$B0,$01,$4C,$30,$A3,$00,$28 ; A504: F6 01 4C 3D 7D 01 48 2A 03 B0 01 4C 30 A3 00 28 | unclassified
        FCB     $06,$47,$56,$8B,$80,$20,$02,$47,$56,$47,$56,$C9,$00,$89,$00,$38 ; A514: 06 47 56 8B 80 20 02 47 56 47 56 C9 00 89 00 38 | unclassified
        FCB     $12,$E4,$80,$2F,$4D,$2B,$21,$F3,$01,$49,$1A,$83,$1C,$00,$23,$26 ; A524: 12 E4 80 2F 4D 2B 21 F3 01 49 1A 83 1C 00 23 26 | unclassified
        FCB     $96,$E5,$4C,$81,$14,$23,$0A,$4F,$12,$5B,$10,$05,$14,$E4,$80,$20 ; A534: 96 E5 4C 81 14 23 0A 4F 12 5B 10 05 14 E4 80 20 | unclassified
        FCB     $12,$97,$E5,$CC,$1C,$00,$20,$11,$F3,$01,$49,$24,$06,$1A,$83,$00 ; A544: 12 97 E5 CC 1C 00 20 11 F3 01 49 24 06 1A 83 00 | unclassified
        FCB     $00,$24,$03,$CC,$00,$00,$7F,$00,$E5,$FD,$01,$49,$CE,$1C,$00,$03 ; A554: 00 24 03 CC 00 00 7F 00 E5 FD 01 49 CE 1C 00 03 | unclassified
        FCB     $8F,$C3,$00,$80,$24,$02,$86,$FF,$16,$86,$0D,$FD,$08,$08,$F7,$01 ; A564: 8F C3 00 80 24 02 86 FF 16 86 0D FD 08 08 F7 01 | unclassified
        FCB     $44,$39                                  ; A574: 44 39 | unclassified
L_A576:
        LDAB    $06                                      ; A576: D6 06 | dir
        LDAA    $019E                                    ; A578: B6 01 9E | ext
        CMPA    #$AB                                     ; A57B: 81 AB | imm8
        BHI     L_A5FB                                   ; A57D: 22 7C | rel
        BRSET   $4B,$20,L_A5F7                           ; A57F: 12 4B 20 74 | dirbitrel
        BRSET   $5B,$10,L_A59F                           ; A583: 12 5B 10 18 | dirbitrel
        BRCLR   $73,$80,L_A59A                           ; A587: 13 73 80 0F | dirbitrel
        CMPA    $85E4                                    ; A58B: B1 85 E4 | ext
        BHI     L_A595                                   ; A58E: 22 05 | rel
        BSET    $3F,$04                                  ; A590: 14 3F 04 | dirbit
        BRA     L_A5F7                                   ; A593: 20 62 | rel
L_A595:
        BCLR    $3F,$04                                  ; A595: 15 3F 04 | dirbit
        BRA     L_A59F                                   ; A598: 20 05 | rel
L_A59A:
        SEC                                              ; A59A: 0D | inh
        BRSET   $74,$10,L_A5B1                           ; A59B: 12 74 10 12 | dirbitrel
L_A59F:
        LDAA    $09                                      ; A59F: 96 09 | dir
        SUBA    $08                                      ; A5A1: 90 08 | dir
        BEQ     L_A5F7                                   ; A5A3: 27 52 | rel
        BRCLR   $40,$02,L_A5B1                           ; A5A5: 13 40 02 08 | dirbitrel
        BRSET   $40,$01,L_A5B1                           ; A5A9: 12 40 01 04 | dirbitrel
        BRSET   $02,$03,L_A5F7                           ; A5AD: 12 02 03 46 | dirbitrel
L_A5B1:
        BITB    #$10                                     ; A5B1: C5 10 | imm8
        BEQ     L_A5F7                                   ; A5B3: 27 42 | rel
        BCC     L_A5C8                                   ; A5B5: 24 11 | rel
        BITB    #$01                                     ; A5B7: C5 01 | imm8
        BNE     L_A5C4                                   ; A5B9: 26 09 | rel
        ANDB    #$7F                                     ; A5BB: C4 7F | imm8
        LDAA    $08                                      ; A5BD: 96 08 | dir
        BEQ     L_A5DA                                   ; A5BF: 27 19 | rel
        DECA                                             ; A5C1: 4A | inh
        BRA     L_A5DA                                   ; A5C2: 20 16 | rel
L_A5C4:
        EORB    #$01                                     ; A5C4: C8 01 | imm8
        BRA     L_A5FF                                   ; A5C6: 20 37 | rel
L_A5C8:
        BITB    #$01                                     ; A5C8: C5 01 | imm8
        BEQ     L_A5C4                                   ; A5CA: 27 F8 | rel
        LDAA    $08                                      ; A5CC: 96 08 | dir
        CMPA    $85ED                                    ; A5CE: B1 85 ED | ext
        BCC     L_A5F7                                   ; A5D1: 24 24 | rel
        INCA                                             ; A5D3: 4C | inh
        BRSET   $40,$40,L_A5DA                           ; A5D4: 12 40 40 02 | dirbitrel
        ORAB    #$80                                     ; A5D8: CA 80 | imm8
L_A5DA:
        STAA    $08                                      ; A5DA: 97 08 | dir
        TBA                                              ; A5DC: 17 | inh
        ANDA    #$0C                                     ; A5DD: 84 0C | imm8
        BEQ     L_A5EB                                   ; A5DF: 27 0A | rel
        CMPA    #$0C                                     ; A5E1: 81 0C | imm8
        BEQ     L_A5EB                                   ; A5E3: 27 06 | rel
        BITB    #$01                                     ; A5E5: C5 01 | imm8
        BNE     L_A5EF                                   ; A5E7: 26 06 | rel
        BRA     L_A5F3                                   ; A5E9: 20 08 | rel
L_A5EB:
        BITB    #$01                                     ; A5EB: C5 01 | imm8
        BNE     L_A5F3                                   ; A5ED: 26 04 | rel
L_A5EF:
        EORB    #$08                                     ; A5EF: C8 08 | imm8
        BRA     L_A5FF                                   ; A5F1: 20 0C | rel
L_A5F3:
        EORB    #$04                                     ; A5F3: C8 04 | imm8
        BRA     L_A5FF                                   ; A5F5: 20 08 | rel
L_A5F7:
        ORAB    #$10                                     ; A5F7: CA 10 | imm8
        BRA     L_A5FD                                   ; A5F9: 20 02 | rel
L_A5FB:
        ANDB    #$EF                                     ; A5FB: C4 EF | imm8
L_A5FD:
        ANDB    #$7F                                     ; A5FD: C4 7F | imm8
L_A5FF:
        STAB    $06                                      ; A5FF: D7 06 | dir
        BCLR    $70,$1C                                  ; A601: 15 70 1C | dirbit
        ANDB    #$1C                                     ; A604: C4 1C | imm8
        ORAB    $70                                      ; A606: DA 70 | dir
        STAB    $70                                      ; A608: D7 70 | dir
        RTS                                              ; A60A: 39 | inh
L_A60B:
        LDX     #$3000                                   ; A60B: CE 30 00 | imm16
        BRSET   $44,$01,L_A629                           ; A60E: 12 44 01 17 | dirbitrel
        SEI                                              ; A612: 0F | inh
        LDD     $0E,X                                    ; A613: EC 0E | ix
        ADDD    #$0003                                   ; A615: C3 00 03 | imm16
        ANDA    #$F0                                     ; A618: 84 F0 | imm8
        ADDA    #$10                                     ; A61A: 8B 10 | imm8
        CLRB                                             ; A61C: 5F | inh
        STD     $18,X                                    ; A61D: ED 18 | ix
        BSET    $22,X,$40                                ; A61F: 1C 22 40 | ixbit
        JSR     L_40C4                                   ; A622: BD 40 C4 | ext
        BSET    $44,$01                                  ; A625: 14 44 01 | dirbit
        CLI                                              ; A628: 0E | inh
L_A629:
        BRCLR   $71,$02,L_A65E                           ; A629: 13 71 02 31 | dirbitrel
        SEI                                              ; A62D: 0F | inh
        LDAA    $00,X                                    ; A62E: A6 00 | ix
        BITA    #$40                                     ; A630: 85 40 | imm8
        BEQ     L_A63D                                   ; A632: 27 09 | rel
        LDD     $18,X                                    ; A634: EC 18 | ix
        TSTB                                             ; A636: 5D | inh
        BNE     L_A649                                   ; A637: 26 10 | rel
        ANDA    #$0F                                     ; A639: 84 0F | imm8
        BNE     L_A649                                   ; A63B: 26 0C | rel
L_A63D:
        LDD     $F0                                      ; A63D: DC F0 | dir
        BEQ     L_A649                                   ; A63F: 27 08 | rel
        BSET    $44,$04                                  ; A641: 14 44 04 | dirbit
        BSET    $20,X,$40                                ; A644: 1C 20 40 | ixbit
        BRA     L_A64F                                   ; A647: 20 06 | rel
L_A649:
        BCLR    $44,$04                                  ; A649: 15 44 04 | dirbit
        BCLR    $20,X,$40                                ; A64C: 1D 20 40 | ixbit
L_A64F:
        LDD     $F0                                      ; A64F: DC F0 | dir
        STD     $01A8                                    ; A651: FD 01 A8 | ext
        CLI                                              ; A654: 0E | inh
        BRSET   $5A,$80,L_A67F                           ; A655: 12 5A 80 26 | dirbitrel
L_A659:
        CLR     $01A7                                    ; A659: 7F 01 A7 | ext
        BRA     L_A697                                   ; A65C: 20 39 | rel
L_A65E:
        CLRA                                             ; A65E: 4F | inh
        CLRB                                             ; A65F: 5F | inh
        STD     $01A8                                    ; A660: FD 01 A8 | ext
        SEI                                              ; A663: 0F | inh
        BCLR    $44,$04                                  ; A664: 15 44 04 | dirbit
        LDD     $0E,X                                    ; A667: EC 0E | ix
        ADDD    #$0003                                   ; A669: C3 00 03 | imm16
        ANDA    #$F0                                     ; A66C: 84 F0 | imm8
        ADDA    #$10                                     ; A66E: 8B 10 | imm8
        CLRB                                             ; A670: 5F | inh
        STD     $18,X                                    ; A671: ED 18 | ix
        BCLR    $20,X,$40                                ; A673: 1D 20 40 | ixbit
        CLI                                              ; A676: 0E | inh
        LDAA    #$40                                     ; A677: 86 40 | imm8
        STAA    $0B,X                                    ; A679: A7 0B | ix
        BRSET   $5A,$80,L_A659                           ; A67B: 12 5A 80 DA | dirbitrel
L_A67F:
        LDAB    $01A7                                    ; A67F: F6 01 A7 | ext
        CMPB    $900C                                    ; A682: F1 90 0C | ext
        BCC     L_A68D                                   ; A685: 24 06 | rel
        INCB                                             ; A687: 5C | inh
        STAB    $01A7                                    ; A688: F7 01 A7 | ext
        BRA     L_A697                                   ; A68B: 20 0A | rel
L_A68D:
        BCLR    $5A,$80                                  ; A68D: 15 5A 80 | dirbit
        BRSET   $71,$02,L_A697                           ; A690: 12 71 02 03 | dirbitrel
        BSET    $5A,$80                                  ; A694: 14 5A 80 | dirbit
L_A697:
        RTS                                              ; A697: 39 | inh
L_A698:
        LDX     $0222                                    ; A698: FE 02 22 | ext
        BRCLR   $5B,$10,L_A6CC                           ; A69B: 13 5B 10 2D | dirbitrel
        CPX     #$0008                                   ; A69F: 8C 00 08 | imm16
        BCS     L_A6EC                                   ; A6A2: 25 48 | rel
        BCLR    $04,$A3                                  ; A6A4: 15 04 A3 | dirbit
        CLRA                                             ; A6A7: 4F | inh
        CLRB                                             ; A6A8: 5F | inh
        STD     $0142                                    ; A6A9: FD 01 42 | ext
        STAA    $DE                                      ; A6AC: 97 DE | dir
        BSET    $75,$08                                  ; A6AE: 14 75 08 | dirbit
        BCLR    $43,$08                                  ; A6B1: 15 43 08 | dirbit
        BCLR    $73,$80                                  ; A6B4: 15 73 80 | dirbit
        BCLR    $5B,$20                                  ; A6B7: 15 5B 20 | dirbit
        CPX     $8009                                    ; A6BA: BC 80 09 | ext
        BCS     L_A6EC                                   ; A6BD: 25 2D | rel
        BCLR    $04,$08                                  ; A6BF: 15 04 08 | dirbit
        LDD     #$5008                                   ; A6C2: CC 50 08 | imm16
        STAB    $3039                                    ; A6C5: F7 30 39 | ext
        TAP                                              ; A6C8: 06 | inh
        STOP                                             ; A6C9: CF | inh
L_A6CA:
        BRA     L_A6CA                                   ; A6CA: 20 FE | rel
L_A6CC:
        BRCLR   $75,$08,L_A6E6                           ; A6CC: 13 75 08 16 | dirbitrel
        BCLR    $75,$08                                  ; A6D0: 15 75 08 | dirbit
        BCLR    $74,$40                                  ; A6D3: 15 74 40 | dirbit
        BCLR    $63,$80                                  ; A6D6: 15 63 80 | dirbit
        BCLR    $5B,$08                                  ; A6D9: 15 5B 08 | dirbit
        BCLR    $3F,$08                                  ; A6DC: 15 3F 08 | dirbit
        CLRA                                             ; A6DF: 4F | inh
        STAA    $01CA                                    ; A6E0: B7 01 CA | ext
        STAA    $0221                                    ; A6E3: B7 02 21 | ext
L_A6E6:
        BSET    $43,$08                                  ; A6E6: 14 43 08 | dirbit
        LDX     #$FFFF                                   ; A6E9: CE FF FF | imm16
L_A6EC:
        INX                                              ; A6EC: 08 | inh
        STX     $0222                                    ; A6ED: FF 02 22 | ext
        LDAA    #$55                                     ; A6F0: 86 55 | imm8
        STAA    $303A                                    ; A6F2: B7 30 3A | ext
        LDAA    $40                                      ; A6F5: 96 40 | dir
        ANDA    #$08                                     ; A6F7: 84 08 | imm8
        JMP     L_A703                                   ; A6F9: 7E A7 03 | ext
        FCB     $01,$01,$01,$01,$01,$01,$01              ; A6FC: 01 01 01 01 01 01 01 | unclassified
L_A703:
        LDAB    $64                                      ; A703: D6 64 | dir
        ANDB    #$FE                                     ; A705: C4 FE | imm8
        CBA                                              ; A707: 11 | inh
        BNE     L_A734                                   ; A708: 26 2A | rel
        LDAB    $016A                                    ; A70A: F6 01 6A | ext
        SUBB    $016B                                    ; A70D: F0 01 6B | ext
        BCC     L_A713                                   ; A710: 24 01 | rel
        NEGB                                             ; A712: 50 | inh
L_A713:
        CMPB    $8015                                    ; A713: F1 80 15 | ext
        BHI     L_A734                                   ; A716: 22 1C | rel
        LDAB    $DF                                      ; A718: D6 DF | dir
        SUBB    $E1                                      ; A71A: D0 E1 | dir
        BCC     L_A71F                                   ; A71C: 24 01 | rel
        NEGB                                             ; A71E: 50 | inh
L_A71F:
        CMPB    $8016                                    ; A71F: F1 80 16 | ext
        BHI     L_A734                                   ; A722: 22 10 | rel
        JMP     L_A72C                                   ; A724: 7E A7 2C | ext
        FCB     $01,$01,$01,$01,$01                      ; A727: 01 01 01 01 01 | unclassified
L_A72C:
        LDAB    $0158                                    ; A72C: F6 01 58 | ext
        BEQ     L_A73B                                   ; A72F: 27 0A | rel
        DECB                                             ; A731: 5A | inh
        BRA     L_A737                                   ; A732: 20 03 | rel
L_A734:
        LDAB    $8014                                    ; A734: F6 80 14 | ext
L_A737:
        STAB    $0158                                    ; A737: F7 01 58 | ext
        INCA                                             ; A73A: 4C | inh
L_A73B:
        STAA    $64                                      ; A73B: 97 64 | dir
        LDAA    $016A                                    ; A73D: B6 01 6A | ext
        STAA    $016B                                    ; A740: B7 01 6B | ext
        JSR     L_EA69                                   ; A743: BD EA 69 | ext
        LDAB    $82A9                                    ; A746: F6 82 A9 | ext
        BRSET   $74,$80,L_A757                           ; A749: 12 74 80 0A | dirbitrel
        LDAA    $021F                                    ; A74D: B6 02 1F | ext
        LDX     #$852C                                   ; A750: CE 85 2C | imm16
        JSR     L_EC08                                   ; A753: BD EC 08 | ext
        TAB                                              ; A756: 16 | inh
L_A757:
        LDAA    $82A7                                    ; A757: B6 82 A7 | ext
        CMPA    $019F                                    ; A75A: B1 01 9F | ext
        BHI     L_A76A                                   ; A75D: 22 0B | rel
        LDAA    $82A8                                    ; A75F: B6 82 A8 | ext
        CMPA    $019F                                    ; A762: B1 01 9F | ext
        BCS     L_A76A                                   ; A765: 25 03 | rel
        LDAA    $019F                                    ; A767: B6 01 9F | ext
L_A76A:
        LDX     $0167                                    ; A76A: FE 01 67 | ext
        JSR     L_EBA8                                   ; A76D: BD EB A8 | ext
        STD     $0167                                    ; A770: FD 01 67 | ext
        JMP     L_A77D                                   ; A773: 7E A7 7D | ext
        FCB     $01,$01,$01,$01,$01,$01,$01              ; A776: 01 01 01 01 01 01 01 | unclassified
L_A77D:
        BRSET   $73,$80,L_A78A                           ; A77D: 12 73 80 09 | dirbitrel
        LDAA    $82A5                                    ; A781: B6 82 A5 | ext
        STAA    $0170                                    ; A784: B7 01 70 | ext
        CLR     $0171                                    ; A787: 7F 01 71 | ext
L_A78A:
        JSR     L_EB03                                   ; A78A: BD EB 03 | ext
        BRSET   $73,$80,L_A7A1                           ; A78D: 12 73 80 10 | dirbitrel
        LDAA    $0153                                    ; A791: B6 01 53 | ext
        STD     $015B                                    ; A794: FD 01 5B | ext
        LDAA    $016A                                    ; A797: B6 01 6A | ext
        CLRB                                             ; A79A: 5F | inh
        STD     $016E                                    ; A79B: FD 01 6E | ext
        JMP     L_A85D                                   ; A79E: 7E A8 5D | ext
L_A7A1:
        CLRB                                             ; A7A1: 5F | inh
        LDAA    $0153                                    ; A7A2: B6 01 53 | ext
        SUBD    $015B                                    ; A7A5: B3 01 5B | ext
        BLS     L_A7DB                                   ; A7A8: 23 31 | rel
        ASLB                                             ; A7AA: 58 | inh
        ADCA    #$00                                     ; A7AB: 89 00 | imm8
        STAA    $015E                                    ; A7AD: B7 01 5E | ext
        LDAB    $82AB                                    ; A7B0: F6 82 AB | ext
        LDAA    $016A                                    ; A7B3: B6 01 6A | ext
        CMPA    $82AC                                    ; A7B6: B1 82 AC | ext
        BHI     L_A7C0                                   ; A7B9: 22 05 | rel
        ASLB                                             ; A7BB: 58 | inh
        BCC     L_A7C0                                   ; A7BC: 24 02 | rel
        LDAB    #$FF                                     ; A7BE: C6 FF | imm8
L_A7C0:
        LDAA    $015E                                    ; A7C0: B6 01 5E | ext
        CBA                                              ; A7C3: 11 | inh
        BLS     L_A7DE                                   ; A7C4: 23 18 | rel
        LDX     #$8332                                   ; A7C6: CE 83 32 | imm16
        JSR     L_EBFD                                   ; A7C9: BD EB FD | ext
        LDAB    $016A                                    ; A7CC: F6 01 6A | ext
        CMPB    $82AD                                    ; A7CF: F1 82 AD | ext
        BLS     L_A7DF                                   ; A7D2: 23 0B | rel
        ASLA                                             ; A7D4: 48 | inh
        BCC     L_A7DF                                   ; A7D5: 24 08 | rel
        LDAA    #$FF                                     ; A7D7: 86 FF | imm8
        BRA     L_A7DF                                   ; A7D9: 20 04 | rel
L_A7DB:
        CLR     $015E                                    ; A7DB: 7F 01 5E | ext
L_A7DE:
        CLRA                                             ; A7DE: 4F | inh
L_A7DF:
        STAA    $01F4                                    ; A7DF: B7 01 F4 | ext
        LDAA    $016A                                    ; A7E2: B6 01 6A | ext
        SUBA    $016C                                    ; A7E5: B0 01 6C | ext
        BLS     L_A80B                                   ; A7E8: 23 21 | rel
        TST     $016D                                    ; A7EA: 7D 01 6D | ext
        BPL     L_A7F2                                   ; A7ED: 2A 03 | rel
        DECA                                             ; A7EF: 4A | inh
        BEQ     L_A80B                                   ; A7F0: 27 19 | rel
L_A7F2:
        BRSET   $06,$40,L_A7FB                           ; A7F2: 12 06 40 05 | dirbitrel
        CMPA    $82AE                                    ; A7F6: B1 82 AE | ext
        BLS     L_A80B                                   ; A7F9: 23 10 | rel
L_A7FB:
        ASLA                                             ; A7FB: 48 | inh
        BCC     L_A800                                   ; A7FC: 24 02 | rel
        LDAA    #$FF                                     ; A7FE: 86 FF | imm8
L_A800:
        LDX     #$8338                                   ; A800: CE 83 38 | imm16
        JSR     L_EBE0                                   ; A803: BD EB E0 | ext
        BSET    $06,$40                                  ; A806: 14 06 40 | dirbit
        BRA     L_A80F                                   ; A809: 20 04 | rel
L_A80B:
        CLRA                                             ; A80B: 4F | inh
        BCLR    $06,$40                                  ; A80C: 15 06 40 | dirbit
L_A80F:
        STAA    $01F5                                    ; A80F: B7 01 F5 | ext
        CLRA                                             ; A812: 4F | inh
        BRCLR   $06,$80,L_A81A                           ; A813: 13 06 80 03 | dirbitrel
        LDAA    $82AF                                    ; A817: B6 82 AF | ext
L_A81A:
        ADDA    $01F5                                    ; A81A: BB 01 F5 | ext
        BCS     L_A824                                   ; A81D: 25 05 | rel
        ADDA    $01F4                                    ; A81F: BB 01 F4 | ext
        BCC     L_A826                                   ; A822: 24 02 | rel
L_A824:
        LDAA    #$FF                                     ; A824: 86 FF | imm8
L_A826:
        BEQ     L_A844                                   ; A826: 27 1C | rel
        LDAB    $01F3                                    ; A828: F6 01 F3 | ext
        MUL                                              ; A82B: 3D | inh
        LSRD                                             ; A82C: 04 | inh
        LSRD                                             ; A82D: 04 | inh
        LSRD                                             ; A82E: 04 | inh
        ADDD    $01F1                                    ; A82F: F3 01 F1 | ext
        STD     $01F1                                    ; A832: FD 01 F1 | ext
        BRSET   $3E,$40,L_A83C                           ; A835: 12 3E 40 03 | dirbitrel
        BSET    $65,$08                                  ; A839: 14 65 08 | dirbit
L_A83C:
        BSET    $3E,$C0                                  ; A83C: 14 3E C0 | dirbit
        BSET    $65,$01                                  ; A83F: 14 65 01 | dirbit
        BRA     L_A847                                   ; A842: 20 03 | rel
L_A844:
        BCLR    $3E,$40                                  ; A844: 15 3E 40 | dirbit
L_A847:
        BRCLR   $02,$02,L_A860                           ; A847: 13 02 02 15 | dirbitrel
        LDAA    $52                                      ; A84B: 96 52 | dir
        LDX     #$8342                                   ; A84D: CE 83 42 | imm16
        JSR     L_EC08                                   ; A850: BD EC 08 | ext
        TAB                                              ; A853: 16 | inh
        LDAA    $016A                                    ; A854: B6 01 6A | ext
        LDX     $016C                                    ; A857: FE 01 6C | ext
        JSR     L_EBA8                                   ; A85A: BD EB A8 | ext
L_A85D:
        STD     $016C                                    ; A85D: FD 01 6C | ext
L_A860:
        LDAA    $0200                                    ; A860: B6 02 00 | ext
        LDAB    $01FE                                    ; A863: F6 01 FE | ext
        CMPB    #$3F                                     ; A866: C1 3F | imm8
        BHI     L_A89E                                   ; A868: 22 34 | rel
        CMPB    #$0F                                     ; A86A: C1 0F | imm8
        BHI     L_A879                                   ; A86C: 22 0B | rel
        CLRB                                             ; A86E: 5F | inh
        STD     $0206                                    ; A86F: FD 02 06 | ext
        LDAB    $01FE                                    ; A872: F6 01 FE | ext
        ASLB                                             ; A875: 58 | inh
        ASLB                                             ; A876: 58 | inh
        BRA     L_A882                                   ; A877: 20 09 | rel
L_A879:
        LDAB    #$40                                     ; A879: C6 40 | imm8
        MUL                                              ; A87B: 3D | inh
        STD     $0206                                    ; A87C: FD 02 06 | ext
        LDAB    $01FE                                    ; A87F: F6 01 FE | ext
L_A882:
        ASLB                                             ; A882: 58 | inh
        ASLB                                             ; A883: 58 | inh
        BRA     L_A8A7                                   ; A884: 20 21 | rel
L_A886:
        PSHA                                             ; A886: 36 | inh
        LDD     $0206                                    ; A887: FC 02 06 | ext
        ASLD                                             ; A88A: 05 | inh
        BCC     L_A890                                   ; A88B: 24 03 | rel
        LDD     #$FFFF                                   ; A88D: CC FF FF | imm16
L_A890:
        STD     $0206                                    ; A890: FD 02 06 | ext
        PULA                                             ; A893: 32 | inh
L_A894:
        LDX     #$0206                                   ; A894: CE 02 06 | imm16
        JSR     L_ECB3                                   ; A897: BD EC B3 | ext
        STD     $0206                                    ; A89A: FD 02 06 | ext
        RTS                                              ; A89D: 39 | inh
L_A89E:
        LDAB    #$10                                     ; A89E: C6 10 | imm8
        MUL                                              ; A8A0: 3D | inh
        STD     $0206                                    ; A8A1: FD 02 06 | ext
        LDAB    $01FE                                    ; A8A4: F6 01 FE | ext
L_A8A7:
        LDX     #$4000                                   ; A8A7: CE 40 00 | imm16
        CLRA                                             ; A8AA: 4F | inh
        XGDX                                             ; A8AB: 8F | inh
        IDIV                                             ; A8AC: 02 | inh
        XGDX                                             ; A8AD: 8F | inh
        TSTA                                             ; A8AE: 4D | inh
        BEQ     L_A8B3                                   ; A8AF: 27 02 | rel
        LDAB    #$FF                                     ; A8B1: C6 FF | imm8
L_A8B3:
        TBA                                              ; A8B3: 17 | inh
        BSR     L_A894                                   ; A8B4: 8D DE | rel
        LDAA    $0153                                    ; A8B6: B6 01 53 | ext
        CMPA    #$60                                     ; A8B9: 81 60 | imm8
        BLS     L_A8C0                                   ; A8BB: 23 03 | rel
        LSRA                                             ; A8BD: 44 | inh
        ADDA    #$30                                     ; A8BE: 8B 30 | imm8
L_A8C0:
        LDAB    $DE                                      ; A8C0: D6 DE | dir
        CMPB    #$C0                                     ; A8C2: C1 C0 | imm8
        BLS     L_A8C8                                   ; A8C4: 23 02 | rel
        LDAB    #$C0                                     ; A8C6: C6 C0 | imm8
L_A8C8:
        LDX     #$83A7                                   ; A8C8: CE 83 A7 | imm16
        JSR     L_EC25                                   ; A8CB: BD EC 25 | ext
        STAA    $08C8                                    ; A8CE: B7 08 C8 | ext
        BSR     L_A894                                   ; A8D1: 8D C1 | rel
        LDAA    $015A                                    ; A8D3: B6 01 5A | ext
        BSR     L_A894                                   ; A8D6: 8D BC | rel
        LDAA    $0203                                    ; A8D8: B6 02 03 | ext
        BSR     L_A894                                   ; A8DB: 8D B7 | rel
        LDAA    $01FD                                    ; A8DD: B6 01 FD | ext
        BMI     L_A8E6                                   ; A8E0: 2B 04 | rel
        BRSET   $3E,$20,L_A8E9                           ; A8E2: 12 3E 20 03 | dirbitrel
L_A8E6:
        JSR     L_A886                                   ; A8E6: BD A8 86 | ext
L_A8E9:
        LDAB    $800D                                    ; A8E9: F6 80 0D | ext
        BITB    #$01                                     ; A8EC: C5 01 | imm8
        BEQ     L_A8F6                                   ; A8EE: 27 06 | rel
        LDAB    $E8                                      ; A8F0: D6 E8 | dir
        BITB    #$34                                     ; A8F2: C5 34 | imm8
        BEQ     L_A911                                   ; A8F4: 27 1B | rel
L_A8F6:
        LDX     #$862C                                   ; A8F6: CE 86 2C | imm16
        BRCLR   $63,$10,L_A8FE                           ; A8F9: 13 63 10 01 | dirbitrel
        INX                                              ; A8FD: 08 | inh
L_A8FE:
        LDAB    $DE                                      ; A8FE: D6 DE | dir
        CMPB    $00,X                                    ; A900: E1 00 | ix
        BHI     L_A90B                                   ; A902: 22 07 | rel
        JMP     L_A911                                   ; A904: 7E A9 11 | ext
        FCB     $01,$01,$01,$01                          ; A907: 01 01 01 01 | unclassified
L_A90B:
        BSET    $63,$10                                  ; A90B: 14 63 10 | dirbit
        JMP     L_A984                                   ; A90E: 7E A9 84 | ext
L_A911:
        BCLR    $63,$10                                  ; A911: 15 63 10 | dirbit
        LDAA    $0249                                    ; A914: B6 02 49 | ext
        CMPA    $8310                                    ; A917: B1 83 10 | ext
        BCC     L_A91F                                   ; A91A: 24 03 | rel
        JMP     L_A9B3                                   ; A91C: 7E A9 B3 | ext
L_A91F:
        NOP                                              ; A91F: 01 | inh
        NOP                                              ; A920: 01 | inh
        NOP                                              ; A921: 01 | inh
        NOP                                              ; A922: 01 | inh
        LDAB    $E8                                      ; A923: D6 E8 | dir
        BITB    #$24                                     ; A925: C5 24 | imm8
        BNE     L_A931                                   ; A927: 26 08 | rel
        LDAA    $016A                                    ; A929: B6 01 6A | ext
        CMPA    $830E                                    ; A92C: B1 83 0E | ext
        BCC     L_A96C                                   ; A92F: 24 3B | rel
L_A931:
        LDAB    $E8                                      ; A931: D6 E8 | dir
        BITB    #$48                                     ; A933: C5 48 | imm8
        BNE     L_A948                                   ; A935: 26 11 | rel
        LDAA    $0153                                    ; A937: B6 01 53 | ext
        CMPA    $8308                                    ; A93A: B1 83 08 | ext
        BCS     L_A948                                   ; A93D: 25 09 | rel
        BRCLR   $63,$08,L_A96F                           ; A93F: 13 63 08 2C | dirbitrel
        CMPA    $8309                                    ; A943: B1 83 09 | ext
        BCC     L_A96F                                   ; A946: 24 27 | rel
L_A948:
        LDX     #$8304                                   ; A948: CE 83 04 | imm16
        BRCLR   $63,$08,L_A950                           ; A94B: 13 63 08 01 | dirbitrel
        INX                                              ; A94F: 08 | inh
L_A950:
        LDAA    $DE                                      ; A950: 96 DE | dir
        CMPA    $00,X                                    ; A952: A1 00 | ix
        BHI     L_A974                                   ; A954: 22 1E | rel
        LDAA    $01FA                                    ; A956: B6 01 FA | ext
        BEQ     L_A96C                                   ; A959: 27 11 | rel
        LDD     $01F1                                    ; A95B: FC 01 F1 | ext
        ADDD    $830A                                    ; A95E: F3 83 0A | ext
        BCC     L_A966                                   ; A961: 24 03 | rel
        LDD     #$7FFF                                   ; A963: CC 7F FF | imm16
L_A966:
        STD     $01F1                                    ; A966: FD 01 F1 | ext
        BSET    $3E,$80                                  ; A969: 14 3E 80 | dirbit
L_A96C:
        CLR     $01FA                                    ; A96C: 7F 01 FA | ext
L_A96F:
        LDAA    $830C                                    ; A96F: B6 83 0C | ext
        BRA     L_A9A8                                   ; A972: 20 34 | rel
L_A974:
        JMP     L_A97F                                   ; A974: 7E A9 7F | ext
        FCB     $01,$01,$01,$01,$01,$01,$01,$01          ; A977: 01 01 01 01 01 01 01 01 | unclassified
L_A97F:
        LDAA    $01FB                                    ; A97F: B6 01 FB | ext
        BNE     L_A9A1                                   ; A982: 26 1D | rel
L_A984:
        BSET    $63,$08                                  ; A984: 14 63 08 | dirbit
        LDAA    $830D                                    ; A987: B6 83 0D | ext
        STAA    $01FA                                    ; A98A: B7 01 FA | ext
        BSET    $3E,$10                                  ; A98D: 14 3E 10 | dirbit
        LDAA    $01F9                                    ; A990: B6 01 F9 | ext
        SUBA    $830F                                    ; A993: B0 83 0F | ext
        BCC     L_A999                                   ; A996: 24 01 | rel
        CLRA                                             ; A998: 4F | inh
L_A999:
        STAA    $01F9                                    ; A999: B7 01 F9 | ext
        JSR     L_A894                                   ; A99C: BD A8 94 | ext
        BRA     L_AA0D                                   ; A99F: 20 6C | rel
L_A9A1:
        LDAB    $02                                      ; A9A1: D6 02 | dir
        ANDB    #$0E                                     ; A9A3: C4 0E | imm8
        BNE     L_A9A8                                   ; A9A5: 26 01 | rel
        DECA                                             ; A9A7: 4A | inh
L_A9A8:
        STAA    $01FB                                    ; A9A8: B7 01 FB | ext
        LDAA    $01FA                                    ; A9AB: B6 01 FA | ext
        BEQ     L_A9B3                                   ; A9AE: 27 03 | rel
        DEC     $01FA                                    ; A9B0: 7A 01 FA | ext
L_A9B3:
        BCLR    $63,$08                                  ; A9B3: 15 63 08 | dirbit
        LDAA    #$FF                                     ; A9B6: 86 FF | imm8
        STAA    $01F9                                    ; A9B8: B7 01 F9 | ext
        LDD     $016E                                    ; A9BB: FC 01 6E | ext
        ASLB                                             ; A9BE: 58 | inh
        ADCA    #$00                                     ; A9BF: 89 00 | imm8
        BCC     L_A9C4                                   ; A9C1: 24 01 | rel
        DECA                                             ; A9C3: 4A | inh
L_A9C4:
        SUBA    $016A                                    ; A9C4: B0 01 6A | ext
        BCS     L_AA0A                                   ; A9C7: 25 41 | rel
        CMPA    $8301                                    ; A9C9: B1 83 01 | ext
        BLS     L_AA0A                                   ; A9CC: 23 3C | rel
        LDD     $015B                                    ; A9CE: FC 01 5B | ext
        ASLB                                             ; A9D1: 58 | inh
        ADCA    #$00                                     ; A9D2: 89 00 | imm8
        BCC     L_A9D7                                   ; A9D4: 24 01 | rel
        DECA                                             ; A9D6: 4A | inh
L_A9D7:
        SUBA    $0153                                    ; A9D7: B0 01 53 | ext
        BCS     L_AA0A                                   ; A9DA: 25 2E | rel
        CMPA    $8302                                    ; A9DC: B1 83 02 | ext
        BLS     L_AA0A                                   ; A9DF: 23 29 | rel
        LDAB    $8303                                    ; A9E1: F6 83 03 | ext
        MUL                                              ; A9E4: 3D | inh
        LDAB    $01F8                                    ; A9E5: F6 01 F8 | ext
        MUL                                              ; A9E8: 3D | inh
        ASLD                                             ; A9E9: 05 | inh
        BCS     L_A9F2                                   ; A9EA: 25 06 | rel
        ASLD                                             ; A9EC: 05 | inh
        BCS     L_A9F2                                   ; A9ED: 25 03 | rel
        ASLD                                             ; A9EF: 05 | inh
        BCC     L_A9F4                                   ; A9F0: 24 02 | rel
L_A9F2:
        LDAA    #$FF                                     ; A9F2: 86 FF | imm8
L_A9F4:
        NEGA                                             ; A9F4: 40 | inh
        BEQ     L_AA0A                                   ; A9F5: 27 13 | rel
        BSET    $3E,$10                                  ; A9F7: 14 3E 10 | dirbit
        PSHA                                             ; A9FA: 36 | inh
        LDX     #$01F1                                   ; A9FB: CE 01 F1 | imm16
        JSR     L_ECB3                                   ; A9FE: BD EC B3 | ext
        STD     $01F1                                    ; AA01: FD 01 F1 | ext
        PULA                                             ; AA04: 32 | inh
        JSR     L_A894                                   ; AA05: BD A8 94 | ext
        BRA     L_AA0D                                   ; AA08: 20 03 | rel
L_AA0A:
        BCLR    $3E,$10                                  ; AA0A: 15 3E 10 | dirbit
L_AA0D:
        LDAA    $0211                                    ; AA0D: B6 02 11 | ext
        JSR     L_A886                                   ; AA10: BD A8 86 | ext
        CLRA                                             ; AA13: 4F | inh
        LDAB    $0210                                    ; AA14: F6 02 10 | ext
        BMI     L_AA23                                   ; AA17: 2B 0A | rel
        ADDD    $0206                                    ; AA19: F3 02 06 | ext
        BCC     L_AA2F                                   ; AA1C: 24 11 | rel
        LDD     #$FFFF                                   ; AA1E: CC FF FF | imm16
        BRA     L_AA2F                                   ; AA21: 20 0C | rel
L_AA23:
        NEGB                                             ; AA23: 50 | inh
        SUBD    $0206                                    ; AA24: B3 02 06 | ext
        BCS     L_AA2B                                   ; AA27: 25 02 | rel
        CLRA                                             ; AA29: 4F | inh
        CLRB                                             ; AA2A: 5F | inh
L_AA2B:
        NEGA                                             ; AA2B: 40 | inh
        NEGB                                             ; AA2C: 50 | inh
        SBCA    #$00                                     ; AA2D: 82 00 | imm8
L_AA2F:
        STD     $0206                                    ; AA2F: FD 02 06 | ext
        ASLD                                             ; AA32: 05 | inh
        BCS     L_AA3A                                   ; AA33: 25 05 | rel
        ASLD                                             ; AA35: 05 | inh
        BCS     L_AA3A                                   ; AA36: 25 02 | rel
        BPL     L_AA3D                                   ; AA38: 2A 03 | rel
L_AA3A:
        LDD     #$7FFF                                   ; AA3A: CC 7F FF | imm16
L_AA3D:
        PSHB                                             ; AA3D: 37 | inh
        PSHA                                             ; AA3E: 36 | inh
        LDAA    $DE                                      ; AA3F: 96 DE | dir
        LDX     #$84D2                                   ; AA41: CE 84 D2 | imm16
        JSR     L_EBFD                                   ; AA44: BD EB FD | ext
        TSX                                              ; AA47: 30 | inh
        JSR     L_ECB3                                   ; AA48: BD EC B3 | ext
        INS                                              ; AA4B: 31 | inh
        INS                                              ; AA4C: 31 | inh
        XGDY                                             ; AA4D: 18 8F | inh
        BRCLR   $5B,$10,L_AA5B                           ; AA4F: 13 5B 10 08 | dirbitrel
        CLRA                                             ; AA53: 4F | inh
        CLRB                                             ; AA54: 5F | inh
        JSR     L_42BE                                   ; AA55: BD 42 BE | ext
        JMP     L_AB05                                   ; AA58: 7E AB 05 | ext
L_AA5B:
        BRCLR   $73,$80,L_AA8C                           ; AA5B: 13 73 80 2D | dirbitrel
        LDX     #$82F3                                   ; AA5F: CE 82 F3 | imm16
        BRSET   $3F,$10,L_AA68                           ; AA62: 12 3F 10 02 | dirbitrel
        INX                                              ; AA66: 08 | inh
        INX                                              ; AA67: 08 | inh
L_AA68:
        BSET    $3F,$10                                  ; AA68: 14 3F 10 | dirbit
        LDD     $04,X                                    ; AA6B: EC 04 | ix
        LDX     $00,X                                    ; AA6D: EE 00 | ix
        CPX     $0206                                    ; AA6F: BC 02 06 | ext
        BCC     L_AA7D                                   ; AA72: 24 09 | rel
        CMPA    $0153                                    ; AA74: B1 01 53 | ext
        BCC     L_AA8C                                   ; AA77: 24 13 | rel
        CMPB    $DE                                      ; AA79: D1 DE | dir
        BCC     L_AA8C                                   ; AA7B: 24 0F | rel
L_AA7D:
        XGDY                                             ; AA7D: 18 8F | inh
        ADDD    $0208                                    ; AA7F: F3 02 08 | ext
        STD     $0208                                    ; AA82: FD 02 08 | ext
        CLRA                                             ; AA85: 4F | inh
        CLRB                                             ; AA86: 5F | inh
        JSR     L_42BE                                   ; AA87: BD 42 BE | ext
        BRA     L_AAA9                                   ; AA8A: 20 1D | rel
L_AA8C:
        BCLR    $3F,$10                                  ; AA8C: 15 3F 10 | dirbit
        LDX     #$0000                                   ; AA8F: CE 00 00 | imm16
        STX     $0208                                    ; AA92: FF 02 08 | ext
        LDD     $82FB                                    ; AA95: FC 82 FB | ext
        ADDD    $0206                                    ; AA98: F3 02 06 | ext
        BCS     L_AA9F                                   ; AA9B: 25 02 | rel
        BPL     L_AAA2                                   ; AA9D: 2A 03 | rel
L_AA9F:
        LDD     #$7FFF                                   ; AA9F: CC 7F FF | imm16
L_AAA2:
        JSR     L_42BE                                   ; AAA2: BD 42 BE | ext
        BRCLR   $3E,$80,L_AB05                           ; AAA5: 13 3E 80 5C | dirbitrel
L_AAA9:
        LDD     $0208                                    ; AAA9: FC 02 08 | ext
        ADDD    $01F1                                    ; AAAC: F3 01 F1 | ext
        CPD     $82FD                                    ; AAAF: 1A B3 82 FD | ext
        BHI     L_AACB                                   ; AAB3: 22 16 | rel
        CPD     $82FF                                    ; AAB5: 1A B3 82 FF | ext
        BLS     L_AB02                                   ; AAB9: 23 47 | rel
        ADDD    $82FB                                    ; AABB: F3 82 FB | ext
        JSR     L_42D8                                   ; AABE: BD 42 D8 | ext
        CLRA                                             ; AAC1: 4F | inh
        CLRB                                             ; AAC2: 5F | inh
        STD     $01F1                                    ; AAC3: FD 01 F1 | ext
        STD     $0208                                    ; AAC6: FD 02 08 | ext
        BRA     L_AAE7                                   ; AAC9: 20 1C | rel
L_AACB:
        LDD     $82FD                                    ; AACB: FC 82 FD | ext
        ADDD    $82FB                                    ; AACE: F3 82 FB | ext
        JSR     L_42D8                                   ; AAD1: BD 42 D8 | ext
        LDD     $0208                                    ; AAD4: FC 02 08 | ext
        SUBD    $82FD                                    ; AAD7: B3 82 FD | ext
        BCC     L_AAE4                                   ; AADA: 24 08 | rel
        ADDD    $01F1                                    ; AADC: F3 01 F1 | ext
        STD     $01F1                                    ; AADF: FD 01 F1 | ext
        CLRA                                             ; AAE2: 4F | inh
        CLRB                                             ; AAE3: 5F | inh
L_AAE4:
        STD     $0208                                    ; AAE4: FD 02 08 | ext
L_AAE7:
        JSR     L_EA68                                   ; AAE7: BD EA 68 | ext
        LDD     $3FFC                                    ; AAEA: FC 3F FC | ext
        ANDA    #$FB                                     ; AAED: 84 FB | imm8
        JSR     L_EA68                                   ; AAEF: BD EA 68 | ext
        JSR     L_42F2                                   ; AAF2: BD 42 F2 | ext
        ORAA    #$04                                     ; AAF5: 8A 04 | imm8
        JSR     L_EA68                                   ; AAF7: BD EA 68 | ext
        JSR     L_42F2                                   ; AAFA: BD 42 F2 | ext
        JSR     L_5A00                                   ; AAFD: BD 5A 00 | ext
        BRA     L_AB05                                   ; AB00: 20 03 | rel
L_AB02:
        BCLR    $3E,$80                                  ; AB02: 15 3E 80 | dirbit
L_AB05:
        LDD     $0206                                    ; AB05: FC 02 06 | ext
        STD     $0204                                    ; AB08: FD 02 04 | ext
        BRSET   $02,$02,L_AB17                           ; AB0B: 12 02 02 08 | dirbitrel
        JSR     L_AE2A                                   ; AB0F: BD AE 2A | ext
        NOP                                              ; AB12: 01 | inh
        NOP                                              ; AB13: 01 | inh
        NOP                                              ; AB14: 01 | inh
        BRA     L_AB24                                   ; AB15: 20 0D | rel
L_AB17:
        JSR     L_AB25                                   ; AB17: BD AB 25 | ext
        BRCLR   $02,$04,L_AB21                           ; AB1A: 13 02 04 03 | dirbitrel
        JSR     L_B05E                                   ; AB1E: BD B0 5E | ext
L_AB21:
        JSR     L_D610                                   ; AB21: BD D6 10 | ext
L_AB24:
        RTS                                              ; AB24: 39 | inh
L_AB25:
        LDAA    $019E                                    ; AB25: B6 01 9E | ext
        CMPA    #$5A                                     ; AB28: 81 5A | imm8
        BCC     L_AB42                                   ; AB2A: 24 16 | rel
        CMPA    #$28                                     ; AB2C: 81 28 | imm8
        BCC     L_AB52                                   ; AB2E: 24 22 | rel
        BRCLR   $06,$02,L_AB3D                           ; AB30: 13 06 02 09 | dirbitrel
        BCLR    $40,$03                                  ; AB34: 15 40 03 | dirbit
        BSET    $5B,$20                                  ; AB37: 14 5B 20 | dirbit
        BCLR    $06,$02                                  ; AB3A: 15 06 02 | dirbit
L_AB3D:
        BSET    $5B,$10                                  ; AB3D: 14 5B 10 | dirbit
        BRA     L_AB52                                   ; AB40: 20 10 | rel
L_AB42:
        BRCLR   $5B,$10,L_AB4C                           ; AB42: 13 5B 10 06 | dirbitrel
        LDX     $3FCA                                    ; AB46: FE 3F CA | ext
        STX     $0195                                    ; AB49: FF 01 95 | ext
L_AB4C:
        BCLR    $5B,$10                                  ; AB4C: 15 5B 10 | dirbit
        BCLR    $5B,$20                                  ; AB4F: 15 5B 20 | dirbit
L_AB52:
        LDAA    $82C3                                    ; AB52: B6 82 C3 | ext
        LDAB    $3F                                      ; AB55: D6 3F | dir
        BITB    #$A0                                     ; AB57: C5 A0 | imm8
        BNE     L_AB8D                                   ; AB59: 26 32 | rel
        LDX     #$8484                                   ; AB5B: CE 84 84 | imm16
        LDAA    $015D                                    ; AB5E: B6 01 5D | ext
        JSR     L_EBFD                                   ; AB61: BD EB FD | ext
        ADDA    $0214                                    ; AB64: BB 02 14 | ext
        BCC     L_AB6B                                   ; AB67: 24 02 | rel
        LDAA    #$FF                                     ; AB69: 86 FF | imm8
L_AB6B:
        SUBA    $0242                                    ; AB6B: B0 02 42 | ext
        BCC     L_AB71                                   ; AB6E: 24 01 | rel
        CLRA                                             ; AB70: 4F | inh
L_AB71:
        BRCLR   $74,$80,L_AB8D                           ; AB71: 13 74 80 18 | dirbitrel
        LDX     #$82C0                                   ; AB75: CE 82 C0 | imm16
        BRSET   $74,$40,L_AB86                           ; AB78: 12 74 40 0A | dirbitrel
        LDAB    $0249                                    ; AB7C: F6 02 49 | ext
        CMPB    $02,X                                    ; AB7F: E1 02 | ix
        BLS     L_AB87                                   ; AB81: 23 04 | rel
        BSET    $74,$40                                  ; AB83: 14 74 40 | dirbit
L_AB86:
        INX                                              ; AB86: 08 | inh
L_AB87:
        CMPA    $00,X                                    ; AB87: A1 00 | ix
        BLS     L_AB8D                                   ; AB89: 23 02 | rel
        LDAA    $00,X                                    ; AB8B: A6 00 | ix
L_AB8D:
        STAA    $01FE                                    ; AB8D: B7 01 FE | ext
        LDAA    $DE                                      ; AB90: 96 DE | dir
        NOP                                              ; AB92: 01 | inh
        CMPA    $5382                                    ; AB93: B1 53 82 | ext
        BHI     L_ABDA                                   ; AB96: 22 42 | rel
        LDAA    $016A                                    ; AB98: B6 01 6A | ext
        CMPA    $82BB                                    ; AB9B: B1 82 BB | ext
        BHI     L_ABDA                                   ; AB9E: 22 3A | rel
        LDAA    $DE                                      ; ABA0: 96 DE | dir
        CMPA    $82BD                                    ; ABA2: B1 82 BD | ext
        BHI     L_ABDD                                   ; ABA5: 22 36 | rel
        BRSET   $74,$80,L_ABB0                           ; ABA7: 12 74 80 05 | dirbitrel
        CMPA    $82BC                                    ; ABAB: B1 82 BC | ext
        BHI     L_ABDD                                   ; ABAE: 22 2D | rel
L_ABB0:
        BSET    $74,$80                                  ; ABB0: 14 74 80 | dirbit
        LDAA    $82C0                                    ; ABB3: B6 82 C0 | ext
        CMPA    $01FE                                    ; ABB6: B1 01 FE | ext
        BHI     L_ABE0                                   ; ABB9: 22 25 | rel
        LDAB    $0213                                    ; ABBB: F6 02 13 | ext
        BRSET   $74,$02,L_ABCC                           ; ABBE: 12 74 02 0A | dirbitrel
        CMPB    $82BE                                    ; ABC2: F1 82 BE | ext
        BLS     L_ABD1                                   ; ABC5: 23 0A | rel
        BSET    $74,$02                                  ; ABC7: 14 74 02 | dirbit
        BRA     L_ABE3                                   ; ABCA: 20 17 | rel
L_ABCC:
        CMPB    $82BF                                    ; ABCC: F1 82 BF | ext
        BHI     L_ABEA                                   ; ABCF: 22 19 | rel
L_ABD1:
        LDAA    $02                                      ; ABD1: 96 02 | dir
        CMPA    #$27                                     ; ABD3: 81 27 | imm8
        BNE     L_ABE4                                   ; ABD5: 26 0D | rel
        INCB                                             ; ABD7: 5C | inh
        BRA     L_ABE4                                   ; ABD8: 20 0A | rel
L_ABDA:
        BSET    $74,$40                                  ; ABDA: 14 74 40 | dirbit
L_ABDD:
        BCLR    $74,$80                                  ; ABDD: 15 74 80 | dirbit
L_ABE0:
        BCLR    $74,$02                                  ; ABE0: 15 74 02 | dirbit
L_ABE3:
        CLRB                                             ; ABE3: 5F | inh
L_ABE4:
        STAB    $0213                                    ; ABE4: F7 02 13 | ext
        LDAA    $01FE                                    ; ABE7: B6 01 FE | ext
L_ABEA:
        BRSET   $73,$80,L_AC12                           ; ABEA: 12 73 80 24 | dirbitrel
        LDAA    $0215                                    ; ABEE: B6 02 15 | ext
        LDAB    $82E5                                    ; ABF1: F6 82 E5 | ext
        CMPB    $016A                                    ; ABF4: F1 01 6A | ext
        BHI     L_AC02                                   ; ABF7: 22 09 | rel
        ADDA    $82E6                                    ; ABF9: BB 82 E6 | ext
        BCC     L_AC00                                   ; ABFC: 24 02 | rel
        LDAA    #$FF                                     ; ABFE: 86 FF | imm8
L_AC00:
        BRA     L_AC0C                                   ; AC00: 20 0A | rel
L_AC02:
        BRCLR   $04,$10,L_AC0C                           ; AC02: 13 04 10 06 | dirbitrel
        SUBA    $8321                                    ; AC06: B0 83 21 | ext
        BCC     L_AC0C                                   ; AC09: 24 01 | rel
        CLRA                                             ; AC0B: 4F | inh
L_AC0C:
        STAA    $01FE                                    ; AC0C: B7 01 FE | ext
        JMP     L_AD03                                   ; AC0F: 7E AD 03 | ext
L_AC12:
        BRSET   $3F,$80,L_AC20                           ; AC12: 12 3F 80 0A | dirbitrel
        BRCLR   $04,$10,L_AC20                           ; AC16: 13 04 10 06 | dirbitrel
        SUBA    $8321                                    ; AC1A: B0 83 21 | ext
        BCC     L_AC20                                   ; AC1D: 24 01 | rel
        CLRA                                             ; AC1F: 4F | inh
L_AC20:
        CMPA    $82E4                                    ; AC20: B1 82 E4 | ext
        BLS     L_AC28                                   ; AC23: 23 03 | rel
        LDAA    $82E4                                    ; AC25: B6 82 E4 | ext
L_AC28:
        STAA    $01FE                                    ; AC28: B7 01 FE | ext
        LDAB    #$20                                     ; AC2B: C6 20 | imm8
        LDX     #$84E0                                   ; AC2D: CE 84 E0 | imm16
        LDAA    $DE                                      ; AC30: 96 DE | dir
        JSR     L_EBE1                                   ; AC32: BD EB E1 | ext
        STAA    $0174                                    ; AC35: B7 01 74 | ext
        LDX     #$84FE                                   ; AC38: CE 84 FE | imm16
        LDAA    $DE                                      ; AC3B: 96 DE | dir
        JSR     L_EBE1                                   ; AC3D: BD EB E1 | ext
        STAA    $0175                                    ; AC40: B7 01 75 | ext
        LDX     #$84EA                                   ; AC43: CE 84 EA | imm16
        LDAA    $DE                                      ; AC46: 96 DE | dir
        JSR     L_EBE1                                   ; AC48: BD EB E1 | ext
        TAB                                              ; AC4B: 16 | inh
        BRCLR   $3E,$20,L_AC56                           ; AC4C: 13 3E 20 06 | dirbitrel
        SUBB    $82E9                                    ; AC50: F0 82 E9 | ext
        BCC     L_AC56                                   ; AC53: 24 01 | rel
        CLRB                                             ; AC55: 5F | inh
L_AC56:
        CMPB    $016A                                    ; AC56: F1 01 6A | ext
        BHI     L_ACCE                                   ; AC59: 22 73 | rel
        LDAB    $0249                                    ; AC5B: F6 02 49 | ext
        CMPB    $82E8                                    ; AC5E: F1 82 E8 | ext
        BHI     L_AC84                                   ; AC61: 22 21 | rel
        CMPB    $82E7                                    ; AC63: F1 82 E7 | ext
        BLS     L_AC84                                   ; AC66: 23 1C | rel
        LDAB    $82EA                                    ; AC68: F6 82 EA | ext
        CMPB    $DE                                      ; AC6B: D1 DE | dir
        BLS     L_AC84                                   ; AC6D: 23 15 | rel
        BRCLR   $3E,$01,L_ACDC                           ; AC6F: 13 3E 01 69 | dirbitrel
        LDAB    $021B                                    ; AC73: F6 02 1B | ext
        CMPB    $82EC                                    ; AC76: F1 82 EC | ext
        INCB                                             ; AC79: 5C | inh
        BCS     L_AC8A                                   ; AC7A: 25 0E | rel
        LDAB    $021C                                    ; AC7C: F6 02 1C | ext
        ADDB    $82ED                                    ; AC7F: FB 82 ED | ext
        BCC     L_AC86                                   ; AC82: 24 02 | rel
L_AC84:
        LDAB    #$FF                                     ; AC84: C6 FF | imm8
L_AC86:
        STAB    $021C                                    ; AC86: F7 02 1C | ext
L_AC89:
        CLRB                                             ; AC89: 5F | inh
L_AC8A:
        STAB    $021B                                    ; AC8A: F7 02 1B | ext
        BSET    $3E,$20                                  ; AC8D: 14 3E 20 | dirbit
        LDX     #$84F4                                   ; AC90: CE 84 F4 | imm16
        LDAA    $DE                                      ; AC93: 96 DE | dir
        LDAB    #$20                                     ; AC95: C6 20 | imm8
        JSR     L_EBE1                                   ; AC97: BD EB E1 | ext
        TAB                                              ; AC9A: 16 | inh
        LDAA    $0249                                    ; AC9B: B6 02 49 | ext
        CMPA    $82EE                                    ; AC9E: B1 82 EE | ext
        BHI     L_ACB8                                   ; ACA1: 22 15 | rel
        LDAA    $DE                                      ; ACA3: 96 DE | dir
        CMPA    $82EF                                    ; ACA5: B1 82 EF | ext
        BCC     L_ACB8                                   ; ACA8: 24 0E | rel
        JMP     L_ACB2                                   ; ACAA: 7E AC B2 | ext
        FCB     $01,$01,$01,$01,$01                      ; ACAD: 01 01 01 01 01 | unclassified
L_ACB2:
        SUBB    $82F1                                    ; ACB2: F0 82 F1 | ext
        BCC     L_ACB8                                   ; ACB5: 24 01 | rel
        CLRB                                             ; ACB7: 5F | inh
L_ACB8:
        LDAA    $01FE                                    ; ACB8: B6 01 FE | ext
        SBA                                              ; ACBB: 10 | inh
        BLS     L_AD03                                   ; ACBC: 23 45 | rel
        LDAB    $021C                                    ; ACBE: F6 02 1C | ext
        MUL                                              ; ACC1: 3D | inh
        ADCA    #$00                                     ; ACC2: 89 00 | imm8
        TAB                                              ; ACC4: 16 | inh
        LDAA    $01FE                                    ; ACC5: B6 01 FE | ext
        SBA                                              ; ACC8: 10 | inh
        STAA    $01FE                                    ; ACC9: B7 01 FE | ext
        BRA     L_AD03                                   ; ACCC: 20 35 | rel
L_ACCE:
        LDAB    $021A                                    ; ACCE: F6 02 1A | ext
        CMPB    $82EB                                    ; ACD1: F1 82 EB | ext
        INCB                                             ; ACD4: 5C | inh
        BCS     L_ACF7                                   ; ACD5: 25 20 | rel
        CLR     $021C                                    ; ACD7: 7F 02 1C | ext
        BRA     L_AD00                                   ; ACDA: 20 24 | rel
L_ACDC:
        LDAB    $021A                                    ; ACDC: F6 02 1A | ext
        BNE     L_ACE6                                   ; ACDF: 26 05 | rel
        BSET    $3E,$01                                  ; ACE1: 14 3E 01 | dirbit
        BRA     L_AC89                                   ; ACE4: 20 A3 | rel
L_ACE6:
        LDAA    $016A                                    ; ACE6: B6 01 6A | ext
        CMPA    $0174                                    ; ACE9: B1 01 74 | ext
        BLS     L_ACF6                                   ; ACEC: 23 08 | rel
        SUBB    $0175                                    ; ACEE: F0 01 75 | ext
        BCC     L_ACF7                                   ; ACF1: 24 04 | rel
        CLRB                                             ; ACF3: 5F | inh
        BRA     L_ACF7                                   ; ACF4: 20 01 | rel
L_ACF6:
        DECB                                             ; ACF6: 5A | inh
L_ACF7:
        LDAA    $02                                      ; ACF7: 96 02 | dir
        CMPA    #$17                                     ; ACF9: 81 17 | imm8
        BNE     L_AD00                                   ; ACFB: 26 03 | rel
        STAB    $021A                                    ; ACFD: F7 02 1A | ext
L_AD00:
        BCLR    $3E,$21                                  ; AD00: 15 3E 21 | dirbit
L_AD03:
        BRCLR   $46,$10,L_AD16                           ; AD03: 13 46 10 0F | dirbitrel
        LDAA    $02B5                                    ; AD07: B6 02 B5 | ext
        BITA    #$04                                     ; AD0A: 85 04 | imm8
        BEQ     L_AD16                                   ; AD0C: 27 08 | rel
        LDAA    $02B7                                    ; AD0E: B6 02 B7 | ext
        STAA    $01FE                                    ; AD11: B7 01 FE | ext
        BRA     L_AD1D                                   ; AD14: 20 07 | rel
L_AD16:
        BRCLR   $43,$40,L_AD1D                           ; AD16: 13 43 40 03 | dirbitrel
        JSR     $5800                                    ; AD1A: BD 58 00 | ext
L_AD1D:
        LDAA    $01FE                                    ; AD1D: B6 01 FE | ext
        STAA    $01FF                                    ; AD20: B7 01 FF | ext
        BCLR    $3E,$04                                  ; AD23: 15 3E 04 | dirbit
        LDAA    $016A                                    ; AD26: B6 01 6A | ext
        CMPA    $82BB                                    ; AD29: B1 82 BB | ext
        BCC     L_AD41                                   ; AD2C: 24 13 | rel
        LDAA    $DE                                      ; AD2E: 96 DE | dir
        NOP                                              ; AD30: 01 | inh
        CMPA    $5382                                    ; AD31: B1 53 82 | ext
        BCC     L_AD41                                   ; AD34: 24 0B | rel
        LDAB    $82D2                                    ; AD36: F6 82 D2 | ext
        CMPB    $01FC                                    ; AD39: F1 01 FC | ext
        BEQ     L_AD96                                   ; AD3C: 27 58 | rel
        JMP     L_ADC5                                   ; AD3E: 7E AD C5 | ext
L_AD41:
        LDAB    $01FC                                    ; AD41: F6 01 FC | ext
        ANDB    #$03                                     ; AD44: C4 03 | imm8
        LDX     #$82C5                                   ; AD46: CE 82 C5 | imm16
        ABX                                              ; AD49: 3A | inh
        DEX                                              ; AD4A: 09 | inh
        TSTB                                             ; AD4B: 5D | inh
        BEQ     L_AD5D                                   ; AD4C: 27 0F | rel
        LDAA    $00,X                                    ; AD4E: A6 00 | ix
        SUBA    $82CB                                    ; AD50: B0 82 CB | ext
        BCS     L_AD59                                   ; AD53: 25 04 | rel
        CMPA    $DE                                      ; AD55: 91 DE | dir
        BHI     L_AD98                                   ; AD57: 22 3F | rel
L_AD59:
        CMPB    #$03                                     ; AD59: C1 03 | imm8
        BEQ     L_AD68                                   ; AD5B: 27 0B | rel
L_AD5D:
        LDAA    $01,X                                    ; AD5D: A6 01 | ix
        ADDA    $82CB                                    ; AD5F: BB 82 CB | ext
        BCS     L_AD68                                   ; AD62: 25 04 | rel
        CMPA    $DE                                      ; AD64: 91 DE | dir
        BCS     L_AD98                                   ; AD66: 25 30 | rel
L_AD68:
        LDAB    $01FC                                    ; AD68: F6 01 FC | ext
        ANDB    #$0C                                     ; AD6B: C4 0C | imm8
        LSRB                                             ; AD6D: 54 | inh
        LSRB                                             ; AD6E: 54 | inh
        LDX     #$82C8                                   ; AD6F: CE 82 C8 | imm16
        ABX                                              ; AD72: 3A | inh
        DEX                                              ; AD73: 09 | inh
        TSTB                                             ; AD74: 5D | inh
        BEQ     L_AD87                                   ; AD75: 27 10 | rel
        LDAA    $00,X                                    ; AD77: A6 00 | ix
        SUBA    $82CC                                    ; AD79: B0 82 CC | ext
        BCS     L_AD83                                   ; AD7C: 25 05 | rel
        CMPA    $0153                                    ; AD7E: B1 01 53 | ext
        BHI     L_AD98                                   ; AD81: 22 15 | rel
L_AD83:
        CMPB    #$03                                     ; AD83: C1 03 | imm8
        BEQ     L_AD93                                   ; AD85: 27 0C | rel
L_AD87:
        LDAA    $01,X                                    ; AD87: A6 01 | ix
        ADDA    $82CC                                    ; AD89: BB 82 CC | ext
        BCS     L_AD93                                   ; AD8C: 25 05 | rel
        CMPA    $0153                                    ; AD8E: B1 01 53 | ext
        BCS     L_AD98                                   ; AD91: 25 05 | rel
L_AD93:
        LDAB    $01FC                                    ; AD93: F6 01 FC | ext
L_AD96:
        BRA     L_ADCB                                   ; AD96: 20 33 | rel
L_AD98:
        CLRB                                             ; AD98: 5F | inh
        LDAA    $DE                                      ; AD99: 96 DE | dir
        CMPA    $82C5                                    ; AD9B: B1 82 C5 | ext
        BCS     L_ADAD                                   ; AD9E: 25 0D | rel
        INCB                                             ; ADA0: 5C | inh
        CMPA    $82C6                                    ; ADA1: B1 82 C6 | ext
        BCS     L_ADAD                                   ; ADA4: 25 07 | rel
        INCB                                             ; ADA6: 5C | inh
        CMPA    $82C7                                    ; ADA7: B1 82 C7 | ext
        BCS     L_ADAD                                   ; ADAA: 25 01 | rel
        INCB                                             ; ADAC: 5C | inh
L_ADAD:
        LDAA    $0153                                    ; ADAD: B6 01 53 | ext
        CMPA    $82C8                                    ; ADB0: B1 82 C8 | ext
        BCS     L_ADC5                                   ; ADB3: 25 10 | rel
        ADDB    #$04                                     ; ADB5: CB 04 | imm8
        CMPA    $82C9                                    ; ADB7: B1 82 C9 | ext
        BCS     L_ADC5                                   ; ADBA: 25 09 | rel
        ADDB    #$04                                     ; ADBC: CB 04 | imm8
        CMPA    $82CA                                    ; ADBE: B1 82 CA | ext
        BCS     L_ADC5                                   ; ADC1: 25 02 | rel
        ADDB    #$04                                     ; ADC3: CB 04 | imm8
L_ADC5:
        BSET    $3E,$0C                                  ; ADC5: 14 3E 0C | dirbit
        BSET    $65,$01                                  ; ADC8: 14 65 01 | dirbit
L_ADCB:
        LDX     #$0232                                   ; ADCB: CE 02 32 | imm16
        ABX                                              ; ADCE: 3A | inh
        LDAA    $00,X                                    ; ADCF: A6 00 | ix
        CMPA    $82D4                                    ; ADD1: B1 82 D4 | ext
        BHI     L_ADDB                                   ; ADD4: 22 05 | rel
        CMPA    $82D5                                    ; ADD6: B1 82 D5 | ext
        BCC     L_ADE1                                   ; ADD9: 24 06 | rel
L_ADDB:
        BSET    $63,$40                                  ; ADDB: 14 63 40 | dirbit
        JSR     L_E90E                                   ; ADDE: BD E9 0E | ext
L_ADE1:
        STAA    $01FD                                    ; ADE1: B7 01 FD | ext
        STAB    $01FC                                    ; ADE4: F7 01 FC | ext
        JMP     L_54B6                                   ; ADE7: 7E 54 B6 | ext
        FCB     $F6,$82,$CF,$13,$65,$80,$18,$B6,$02,$1F,$C6,$CD,$3D,$81,$50,$23 ; ADEA: F6 82 CF 13 65 80 18 B6 02 1F C6 CD 3D 81 50 23 | unclassified
        FCB     $02,$86,$50,$F6,$01,$A1,$CE,$83,$4F,$BD,$EC,$25,$F6,$82,$CE,$FE ; ADFA: 02 86 50 F6 01 A1 CE 83 4F BD EC 25 F6 82 CE FE | unclassified
        FCB     $02,$01,$BD,$EB,$A8,$FD,$02,$01,$58,$89,$00,$36 ; AE0A: 02 01 BD EB A8 FD 02 01 58 89 00 36 | unclassified
L_AE16:
        LDX     #$84DC                                   ; AE16: CE 84 DC | imm16
        JSR     L_EA56                                   ; AE19: BD EA 56 | ext
        JSR     L_EC04                                   ; AE1C: BD EC 04 | ext
        PULB                                             ; AE1F: 33 | inh
        MUL                                              ; AE20: 3D | inh
        ASLD                                             ; AE21: 05 | inh
        BCC     L_AE26                                   ; AE22: 24 02 | rel
        LDAA    #$FF                                     ; AE24: 86 FF | imm8
L_AE26:
        STAA    $0200                                    ; AE26: B7 02 00 | ext
        RTS                                              ; AE29: 39 | inh
L_AE2A:
        BRCLR   $73,$80,L_AE4F                           ; AE2A: 13 73 80 21 | dirbitrel
        LDX     #$82D8                                   ; AE2E: CE 82 D8 | imm16
        BRCLR   $74,$80,L_AE38                           ; AE31: 13 74 80 03 | dirbitrel
        LDX     #$82DC                                   ; AE35: CE 82 DC | imm16
L_AE38:
        BRSET   $3F,$80,L_AE3E                           ; AE38: 12 3F 80 02 | dirbitrel
        INX                                              ; AE3C: 08 | inh
        INX                                              ; AE3D: 08 | inh
L_AE3E:
        LDAA    $019F                                    ; AE3E: B6 01 9F | ext
        CMPA    $00,X                                    ; AE41: A1 00 | ix
        BHI     L_AE49                                   ; AE43: 22 04 | rel
        CMPA    $01,X                                    ; AE45: A1 01 | ix
        BCC     L_AE4F                                   ; AE47: 24 06 | rel
L_AE49:
        CLR     $01F7                                    ; AE49: 7F 01 F7 | ext
        BSET    $04,$01                                  ; AE4C: 14 04 01 | dirbit
L_AE4F:
        LDAA    $015A                                    ; AE4F: B6 01 5A | ext
        LDAB    $8313                                    ; AE52: F6 83 13 | ext
        MUL                                              ; AE55: 3D | inh
        LDAB    $DE                                      ; AE56: D6 DE | dir
        MUL                                              ; AE58: 3D | inh
        ASLD                                             ; AE59: 05 | inh
        BCS     L_AE60                                   ; AE5A: 25 04 | rel
        CMPA    #$80                                     ; AE5C: 81 80 | imm8
        BLS     L_AE62                                   ; AE5E: 23 02 | rel
L_AE60:
        LDAA    #$80                                     ; AE60: 86 80 | imm8
L_AE62:
        STAA    $021F                                    ; AE62: B7 02 1F | ext
        LDAB    #$03                                     ; AE65: C6 03 | imm8
        BRCLR   $74,$80,L_AE78                           ; AE67: 13 74 80 0D | dirbitrel
        LDD     $8314                                    ; AE6B: FC 83 14 | ext
        STD     $020E                                    ; AE6E: FD 02 0E | ext
        LDAA    $8316                                    ; AE71: B6 83 16 | ext
        STAA    $020D                                    ; AE74: B7 02 0D | ext
        CLRB                                             ; AE77: 5F | inh
L_AE78:
        PSHB                                             ; AE78: 37 | inh
        LDAA    #$09                                     ; AE79: 86 09 | imm8
        MUL                                              ; AE7B: 3D | inh
        LDX     #$8508                                   ; AE7C: CE 85 08 | imm16
        ABX                                              ; AE7F: 3A | inh
        LDAA    $021F                                    ; AE80: B6 02 1F | ext
        JSR     L_EC08                                   ; AE83: BD EC 08 | ext
        LDX     #$020C                                   ; AE86: CE 02 0C | imm16
        PULB                                             ; AE89: 33 | inh
        TSTB                                             ; AE8A: 5D | inh
        BEQ     L_AE93                                   ; AE8B: 27 06 | rel
        ABX                                              ; AE8D: 3A | inh
        STAA    $00,X                                    ; AE8E: A7 00 | ix
        DECB                                             ; AE90: 5A | inh
        BRA     L_AE78                                   ; AE91: 20 E5 | rel
L_AE93:
        STAA    $020C                                    ; AE93: B7 02 0C | ext
        LDAB    $3F                                      ; AE96: D6 3F | dir
        LDAA    $020D                                    ; AE98: B6 02 0D | ext
        ADDA    $8311                                    ; AE9B: BB 83 11 | ext
        BCS     L_AEA5                                   ; AE9E: 25 05 | rel
        CMPA    $019F                                    ; AEA0: B1 01 9F | ext
        BCS     L_AEBE                                   ; AEA3: 25 19 | rel
L_AEA5:
        LDAA    $020D                                    ; AEA5: B6 02 0D | ext
        SUBA    $8311                                    ; AEA8: B0 83 11 | ext
        BCS     L_AEB2                                   ; AEAB: 25 05 | rel
        CMPA    $019F                                    ; AEAD: B1 01 9F | ext
        BHI     L_AEBA                                   ; AEB0: 22 08 | rel
L_AEB2:
        LDAA    $019F                                    ; AEB2: B6 01 9F | ext
        CMPA    $0169                                    ; AEB5: B1 01 69 | ext
        BHI     L_AEBE                                   ; AEB8: 22 04 | rel
L_AEBA:
        ANDB    #$BF                                     ; AEBA: C4 BF | imm8
        BRA     L_AEC0                                   ; AEBC: 20 02 | rel
L_AEBE:
        ORAB    #$40                                     ; AEBE: CA 40 | imm8
L_AEC0:
        CMPB    $3F                                      ; AEC0: D1 3F | dir
        BEQ     L_AECD                                   ; AEC2: 27 09 | rel
        INC     $0219                                    ; AEC4: 7C 02 19 | ext
        BSET    $55,$10                                  ; AEC7: 14 55 10 | dirbit
        CLRA                                             ; AECA: 4F | inh
        BRA     L_AED3                                   ; AECB: 20 06 | rel
L_AECD:
        LDAA    $0220                                    ; AECD: B6 02 20 | ext
        INCA                                             ; AED0: 4C | inh
        BEQ     L_AED6                                   ; AED1: 27 03 | rel
L_AED3:
        STAA    $0220                                    ; AED3: B7 02 20 | ext
L_AED6:
        STAB    $3F                                      ; AED6: D7 3F | dir
        BRCLR   $46,$10,L_AEE9                           ; AED8: 13 46 10 0D | dirbitrel
        LDX     #$02B1                                   ; AEDC: CE 02 B1 | imm16
        BRCLR   $00,X,$01,L_AEE9                         ; AEDF: 1F 00 01 06 | ixbitrel
        BRCLR   $01,X,$01,L_AF51                         ; AEE3: 1F 01 01 6A | ixbitrel
        BRA     L_AF3A                                   ; AEE7: 20 51 | rel
L_AEE9:
        BRCLR   $3F,$80,L_AF3D                           ; AEE9: 13 3F 80 50 | dirbitrel
        BRSET   $63,$08,L_AF37                           ; AEED: 12 63 08 46 | dirbitrel
        BRSET   $3E,$20,L_AF37                           ; AEF1: 12 3E 20 42 | dirbitrel
        LDX     #$800C                                   ; AEF5: CE 80 0C | imm16
        BRCLR   $00,X,$20,L_AF05                         ; AEF8: 1F 00 20 09 | ixbitrel
        BRCLR   $65,$08,L_AF05                           ; AEFC: 13 65 08 05 | dirbitrel
        BCLR    $65,$08                                  ; AF00: 15 65 08 | dirbit
        BRA     L_AF3A                                   ; AF03: 20 35 | rel
L_AF05:
        BRCLR   $3E,$10,L_AF14                           ; AF05: 13 3E 10 0B | dirbitrel
        BRSET   $3F,$40,L_AF51                           ; AF09: 12 3F 40 44 | dirbitrel
        LDAA    $01A2                                    ; AF0D: B6 01 A2 | ext
        BPL     L_AF51                                   ; AF10: 2A 3F | rel
        BRA     L_AF3A                                   ; AF12: 20 26 | rel
L_AF14:
        LDX     #$800C                                   ; AF14: CE 80 0C | imm16
        BRCLR   $00,X,$10,L_AF1F                         ; AF17: 1F 00 10 04 | ixbitrel
        BRSET   $3E,$04,L_AF3A                           ; AF1B: 12 3E 04 1B | dirbitrel
L_AF1F:
        LDAB    $0153                                    ; AF1F: F6 01 53 | ext
        CMPB    $82E0                                    ; AF22: F1 82 E0 | ext
        BHI     L_AF51                                   ; AF25: 22 2A | rel
        LDAB    $DE                                      ; AF27: D6 DE | dir
        CMPB    $82E1                                    ; AF29: F1 82 E1 | ext
        BLS     L_AF51                                   ; AF2C: 23 23 | rel
        BRSET   $3F,$40,L_AF51                           ; AF2E: 12 3F 40 1F | dirbitrel
        LDAA    $01A2                                    ; AF32: B6 01 A2 | ext
        BPL     L_AF51                                   ; AF35: 2A 1A | rel
L_AF37:
        BSET    $EA,$04                                  ; AF37: 14 EA 04 | dirbit
L_AF3A:
        BSET    $65,$01                                  ; AF3A: 14 65 01 | dirbit
L_AF3D:
        LDAA    #$80                                     ; AF3D: 86 80 | imm8
        STAA    $01A2                                    ; AF3F: B7 01 A2 | ext
        LDAA    #$66                                     ; AF42: 86 66 | imm8
        STAA    $0167                                    ; AF44: B7 01 67 | ext
        CLRA                                             ; AF47: 4F | inh
        STAA    $020A                                    ; AF48: B7 02 0A | ext
        STAA    $021E                                    ; AF4B: B7 02 1E | ext
        JMP     L_B051                                   ; AF4E: 7E B0 51 | ext
L_AF51:
        LDAA    $0167                                    ; AF51: B6 01 67 | ext
        CMPA    $020E                                    ; AF54: B1 02 0E | ext
        BHI     L_AF67                                   ; AF57: 22 0E | rel
        SUBA    $020F                                    ; AF59: B0 02 0F | ext
        BCS     L_AF61                                   ; AF5C: 25 03 | rel
        CLRA                                             ; AF5E: 4F | inh
        BRA     L_AF7F                                   ; AF5F: 20 1E | rel
L_AF61:
        NEGA                                             ; AF61: 40 | inh
        BCLR    $63,$02                                  ; AF62: 15 63 02 | dirbit
        BRA     L_AF71                                   ; AF65: 20 0A | rel
L_AF67:
        SUBA    $020E                                    ; AF67: B0 02 0E | ext
        LDAB    $831A                                    ; AF6A: F6 83 1A | ext
        MUL                                              ; AF6D: 3D | inh
        BSET    $63,$02                                  ; AF6E: 14 63 02 | dirbit
L_AF71:
        BRCLR   $74,$80,L_AF79                           ; AF71: 13 74 80 04 | dirbitrel
        LDAB    $831B                                    ; AF75: F6 83 1B | ext
        MUL                                              ; AF78: 3D | inh
L_AF79:
        CMPA    #$60                                     ; AF79: 81 60 | imm8
        BLS     L_AF7F                                   ; AF7B: 23 02 | rel
        LDAA    #$60                                     ; AF7D: 86 60 | imm8
L_AF7F:
        STAA    $0230                                    ; AF7F: B7 02 30 | ext
        ASLA                                             ; AF82: 48 | inh
        LDX     #$8535                                   ; AF83: CE 85 35 | imm16
        JSR     L_EC08                                   ; AF86: BD EC 08 | ext
        STAA    $021E                                    ; AF89: B7 02 1E | ext
        BRCLR   $74,$80,L_AF99                           ; AF8C: 13 74 80 09 | dirbitrel
        LDAA    $8317                                    ; AF90: B6 83 17 | ext
        PSHA                                             ; AF93: 36 | inh
        LDAA    $8318                                    ; AF94: B6 83 18 | ext
        BRA     L_AFAC                                   ; AF97: 20 13 | rel
L_AF99:
        LDAA    $021F                                    ; AF99: B6 02 1F | ext
        LDX     #$854F                                   ; AF9C: CE 85 4F | imm16
        JSR     L_EC08                                   ; AF9F: BD EC 08 | ext
        PSHA                                             ; AFA2: 36 | inh
        LDAA    $021F                                    ; AFA3: B6 02 1F | ext
        LDX     #$8558                                   ; AFA6: CE 85 58 | imm16
        JSR     L_EC08                                   ; AFA9: BD EC 08 | ext
L_AFAC:
        LDAB    $021E                                    ; AFAC: F6 02 1E | ext
        MUL                                              ; AFAF: 3D | inh
        ADCA    #$00                                     ; AFB0: 89 00 | imm8
        STAA    $021E                                    ; AFB2: B7 02 1E | ext
        LDAA    $0230                                    ; AFB5: B6 02 30 | ext
        ASLA                                             ; AFB8: 48 | inh
        LDX     #$8542                                   ; AFB9: CE 85 42 | imm16
        JSR     L_EC08                                   ; AFBC: BD EC 08 | ext
        PULB                                             ; AFBF: 33 | inh
        ABA                                              ; AFC0: 1B | inh
        BCC     L_AFC5                                   ; AFC1: 24 02 | rel
        LDAA    #$FF                                     ; AFC3: 86 FF | imm8
L_AFC5:
        PSHA                                             ; AFC5: 36 | inh
        LDAA    $0230                                    ; AFC6: B6 02 30 | ext
        ASLA                                             ; AFC9: 48 | inh
        LDX     #$8561                                   ; AFCA: CE 85 61 | imm16
        JSR     L_EC08                                   ; AFCD: BD EC 08 | ext
        LDAB    $020C                                    ; AFD0: F6 02 0C | ext
        MUL                                              ; AFD3: 3D | inh
        BRCLR   $74,$80,L_AFDF                           ; AFD4: 13 74 80 07 | dirbitrel
        ADDA    $8319                                    ; AFD8: BB 83 19 | ext
        BCC     L_AFDF                                   ; AFDB: 24 02 | rel
        LDAA    #$FF                                     ; AFDD: 86 FF | imm8
L_AFDF:
        STAA    $020C                                    ; AFDF: B7 02 0C | ext
        STAA    $0231                                    ; AFE2: B7 02 31 | ext
        LDAA    $63                                      ; AFE5: 96 63 | dir
        ANDA    #$02                                     ; AFE7: 84 02 | imm8
        LDAB    $3F                                      ; AFE9: D6 3F | dir
        ANDB    #$40                                     ; AFEB: C4 40 | imm8
        ABA                                              ; AFED: 1B | inh
        PULB                                             ; AFEE: 33 | inh
        BEQ     L_AFFF                                   ; AFEF: 27 0E | rel
        CMPA    #$42                                     ; AFF1: 81 42 | imm8
        BEQ     L_AFFF                                   ; AFF3: 27 0A | rel
        LDAA    $021E                                    ; AFF5: B6 02 1E | ext
        BEQ     L_B008                                   ; AFF8: 27 0E | rel
        DEC     $021E                                    ; AFFA: 7A 02 1E | ext
        BRA     L_B008                                   ; AFFD: 20 09 | rel
L_AFFF:
        LDAA    $0230                                    ; AFFF: B6 02 30 | ext
        ASLA                                             ; B002: 48 | inh
        CMPA    $8312                                    ; B003: B1 83 12 | ext
        BHI     L_B016                                   ; B006: 22 0E | rel
L_B008:
        CLR     $020A                                    ; B008: 7F 02 0A | ext
        LDAA    $0220                                    ; B00B: B6 02 20 | ext
        CBA                                              ; B00E: 11 | inh
        BHI     L_B03F                                   ; B00F: 22 2E | rel
        CLR     $021E                                    ; B011: 7F 02 1E | ext
        BRA     L_B03F                                   ; B014: 20 29 | rel
L_B016:
        LDAA    $020A                                    ; B016: B6 02 0A | ext
        CMPA    $020C                                    ; B019: B1 02 0C | ext
        BCS     L_B021                                   ; B01C: 25 03 | rel
        CLRA                                             ; B01E: 4F | inh
        BRA     L_B022                                   ; B01F: 20 01 | rel
L_B021:
        INCA                                             ; B021: 4C | inh
L_B022:
        STAA    $020A                                    ; B022: B7 02 0A | ext
        BNE     L_B03F                                   ; B025: 26 18 | rel
        LDAA    $01A2                                    ; B027: B6 01 A2 | ext
        BRSET   $63,$02,L_B036                           ; B02A: 12 63 02 08 | dirbitrel
        CMPA    $82E3                                    ; B02E: B1 82 E3 | ext
        BEQ     L_B03C                                   ; B031: 27 09 | rel
        INCA                                             ; B033: 4C | inh
        BRA     L_B03C                                   ; B034: 20 06 | rel
L_B036:
        CMPA    $82E2                                    ; B036: B1 82 E2 | ext
        BEQ     L_B03C                                   ; B039: 27 01 | rel
        DECA                                             ; B03B: 4A | inh
L_B03C:
        STAA    $01A2                                    ; B03C: B7 01 A2 | ext
L_B03F:
        LDAA    $021E                                    ; B03F: B6 02 1E | ext
        BRCLR   $3F,$40,L_B051                           ; B042: 13 3F 40 0B | dirbitrel
        LDAA    $01A2                                    ; B046: B6 01 A2 | ext
        SUBA    $021E                                    ; B049: B0 02 1E | ext
        BCC     L_B058                                   ; B04C: 24 0A | rel
        CLRA                                             ; B04E: 4F | inh
        BRA     L_B058                                   ; B04F: 20 07 | rel
L_B051:
        ADDA    $01A2                                    ; B051: BB 01 A2 | ext
        BCC     L_B058                                   ; B054: 24 02 | rel
        LDAA    #$FF                                     ; B056: 86 FF | imm8
L_B058:
        SUBA    #$80                                     ; B058: 80 80 | imm8
        STAA    $0210                                    ; B05A: B7 02 10 | ext
        RTS                                              ; B05D: 39 | inh
L_B05E:
        LDAA    $01F6                                    ; B05E: B6 01 F6 | ext
        BNE     L_B08F                                   ; B061: 26 2C | rel
        LDAA    $82B0                                    ; B063: B6 82 B0 | ext
        STAA    $01F6                                    ; B066: B7 01 F6 | ext
        LDAB    $82B1                                    ; B069: F6 82 B1 | ext
        LDX     $016E                                    ; B06C: FE 01 6E | ext
        LDAA    $016A                                    ; B06F: B6 01 6A | ext
        JSR     L_EBA8                                   ; B072: BD EB A8 | ext
        STD     $016E                                    ; B075: FD 01 6E | ext
        LDX     #$8325                                   ; B078: CE 83 25 | imm16
        LDAA    $52                                      ; B07B: 96 52 | dir
        JSR     L_EC08                                   ; B07D: BD EC 08 | ext
        TAB                                              ; B080: 16 | inh
        LDX     $015B                                    ; B081: FE 01 5B | ext
        LDAA    $0153                                    ; B084: B6 01 53 | ext
        JSR     L_EBA8                                   ; B087: BD EB A8 | ext
        STD     $015B                                    ; B08A: FD 01 5B | ext
        BRA     L_B092                                   ; B08D: 20 03 | rel
L_B08F:
        DEC     $01F6                                    ; B08F: 7A 01 F6 | ext
L_B092:
        BRCLR   $3F,$02,L_B10C                           ; B092: 13 3F 02 76 | dirbitrel
        BRSET   $3E,$08,L_B10C                           ; B096: 12 3E 08 72 | dirbitrel
        LDAA    $01A2                                    ; B09A: B6 01 A2 | ext
        CMPA    #$80                                     ; B09D: 81 80 | imm8
        BEQ     L_B10C                                   ; B09F: 27 6B | rel
        LDAB    $0218                                    ; B0A1: F6 02 18 | ext
        INCB                                             ; B0A4: 5C | inh
        BMI     L_B0B0                                   ; B0A5: 2B 09 | rel
        STAB    $0218                                    ; B0A7: F7 02 18 | ext
        ASLB                                             ; B0AA: 58 | inh
        CMPB    $020C                                    ; B0AB: F1 02 0C | ext
        BCS     L_B113                                   ; B0AE: 25 63 | rel
L_B0B0:
        LDAB    $0217                                    ; B0B0: F6 02 17 | ext
        INCB                                             ; B0B3: 5C | inh
        BEQ     L_B0BE                                   ; B0B4: 27 08 | rel
        STAB    $0217                                    ; B0B6: F7 02 17 | ext
        CMPB    $82C4                                    ; B0B9: F1 82 C4 | ext
        BCS     L_B113                                   ; B0BC: 25 55 | rel
L_B0BE:
        LDX     #$82D0                                   ; B0BE: CE 82 D0 | imm16
        LDAB    $01FC                                    ; B0C1: F6 01 FC | ext
        CMPB    $82D2                                    ; B0C4: F1 82 D2 | ext
        BNE     L_B0CA                                   ; B0C7: 26 01 | rel
        INX                                              ; B0C9: 08 | inh
L_B0CA:
        SUBA    #$80                                     ; B0CA: 80 80 | imm8
        BCS     L_B0D8                                   ; B0CC: 25 0A | rel
        CMPA    $00,X                                    ; B0CE: A1 00 | ix
        BLS     L_B113                                   ; B0D0: 23 41 | rel
        BRSET   $3F,$40,L_B113                           ; B0D2: 12 3F 40 3D | dirbitrel
        BRA     L_B0E1                                   ; B0D6: 20 09 | rel
L_B0D8:
        NEGA                                             ; B0D8: 40 | inh
        CMPA    $00,X                                    ; B0D9: A1 00 | ix
        BLS     L_B113                                   ; B0DB: 23 36 | rel
        BRCLR   $3F,$40,L_B113                           ; B0DD: 13 3F 40 32 | dirbitrel
L_B0E1:
        LDX     #$0232                                   ; B0E1: CE 02 32 | imm16
        ABX                                              ; B0E4: 3A | inh
        LDAA    $00,X                                    ; B0E5: A6 00 | ix
        BRCLR   $3F,$40,L_B0FA                           ; B0E7: 13 3F 40 0F | dirbitrel
        SUBA    $82D3                                    ; B0EB: B0 82 D3 | ext
        BCS     L_B0F5                                   ; B0EE: 25 05 | rel
        CMPA    $82D5                                    ; B0F0: B1 82 D5 | ext
        BCC     L_B107                                   ; B0F3: 24 12 | rel
L_B0F5:
        LDAA    $82D5                                    ; B0F5: B6 82 D5 | ext
        BRA     L_B107                                   ; B0F8: 20 0D | rel
L_B0FA:
        ADDA    $82D3                                    ; B0FA: BB 82 D3 | ext
        BCS     L_B104                                   ; B0FD: 25 05 | rel
        CMPA    $82D4                                    ; B0FF: B1 82 D4 | ext
        BLS     L_B107                                   ; B102: 23 03 | rel
L_B104:
        LDAA    $82D4                                    ; B104: B6 82 D4 | ext
L_B107:
        STAA    $00,X                                    ; B107: A7 00 | ix
        STAA    $01FD                                    ; B109: B7 01 FD | ext
L_B10C:
        CLRB                                             ; B10C: 5F | inh
        STAB    $0218                                    ; B10D: F7 02 18 | ext
        STAB    $0217                                    ; B110: F7 02 17 | ext
L_B113:
        BCLR    $3E,$08                                  ; B113: 15 3E 08 | dirbit
        LDAA    $DF                                      ; B116: 96 DF | dir
        STAA    $E1                                      ; B118: 97 E1 | dir
        BCLR    $7C,$08                                  ; B11A: 15 7C 08 | dirbit
        LDAA    $DE                                      ; B11D: 96 DE | dir
        CMPA    $862B                                    ; B11F: B1 86 2B | ext
        BCS     L_B127                                   ; B122: 25 03 | rel
        BSET    $7C,$08                                  ; B124: 14 7C 08 | dirbit
L_B127:
        LDAA    $019F                                    ; B127: B6 01 9F | ext
        STAA    $0169                                    ; B12A: B7 01 69 | ext
        RTS                                              ; B12D: 39 | inh
L_B12E:
        LDAB    #$AA                                     ; B12E: C6 AA | imm8
        STAB    $303A                                    ; B130: F7 30 3A | ext
        BCLR    $40,$18                                  ; B133: 15 40 18 | dirbit
        JMP     L_B141                                   ; B136: 7E B1 41 | ext
        FCB     $01,$01,$01,$01,$01,$01,$01,$01          ; B139: 01 01 01 01 01 01 01 01 | unclassified
L_B141:
        BRCLR   $71,$01,L_B148                           ; B141: 13 71 01 03 | dirbitrel
        BSET    $40,$08                                  ; B145: 14 40 08 | dirbit
L_B148:
        BRCLR   $46,$10,L_B164                           ; B148: 13 46 10 18 | dirbitrel
        LDAA    $02B1                                    ; B14C: B6 02 B1 | ext
        BITA    #$20                                     ; B14F: 85 20 | imm8
        BNE     L_B158                                   ; B151: 26 05 | rel
        BCLR    $E2,$20                                  ; B153: 15 E2 20 | dirbit
        BRA     L_B164                                   ; B156: 20 0C | rel
L_B158:
        BRSET   $E2,$20,L_B164                           ; B158: 12 E2 20 08 | dirbitrel
        BSET    $E2,$20                                  ; B15C: 14 E2 20 | dirbit
        BCLR    $40,$01                                  ; B15F: 15 40 01 | dirbit
        BRA     L_B170                                   ; B162: 20 0C | rel
L_B164:
        BRSET   $40,$01,L_B183                           ; B164: 12 40 01 1B | dirbitrel
        BRSET   $40,$02,L_B17B                           ; B168: 12 40 02 0F | dirbitrel
        BRCLR   $5B,$20,L_B183                           ; B16C: 13 5B 20 13 | dirbitrel
L_B170:
        BSET    $40,$02                                  ; B170: 14 40 02 | dirbit
        LDAB    $85E0                                    ; B173: F6 85 E0 | ext
        STAB    $08                                      ; B176: D7 08 | dir
        CLRB                                             ; B178: 5F | inh
        STAB    $09                                      ; B179: D7 09 | dir
L_B17B:
        LDAB    $08                                      ; B17B: D6 08 | dir
        BEQ     L_B180                                   ; B17D: 27 01 | rel
        RTS                                              ; B17F: 39 | inh
L_B180:
        BSET    $40,$01                                  ; B180: 14 40 01 | dirbit
L_B183:
        BRSET   $5B,$10,L_B18B                           ; B183: 12 5B 10 04 | dirbitrel
        BRSET   $73,$80,L_B19D                           ; B187: 12 73 80 12 | dirbitrel
L_B18B:
        LDAA    $85D5                                    ; B18B: B6 85 D5 | ext
L_B18E:
        STAA    $012F                                    ; B18E: B7 01 2F | ext
        LDAB    $85D4                                    ; B191: F6 85 D4 | ext
        BRSET   $4B,$20,L_B19A                           ; B194: 12 4B 20 02 | dirbitrel
        STAB    $09                                      ; B198: D7 09 | dir
L_B19A:
        JMP     L_B2F4                                   ; B19A: 7E B2 F4 | ext
L_B19D:
        LDAA    $012F                                    ; B19D: B6 01 2F | ext
        BEQ     L_B1A5                                   ; B1A0: 27 03 | rel
        DECA                                             ; B1A2: 4A | inh
        BRA     L_B18E                                   ; B1A3: 20 E9 | rel
L_B1A5:
        BRSET   $40,$04,L_B1C1                           ; B1A5: 12 40 04 18 | dirbitrel
        BSET    $40,$04                                  ; B1A9: 14 40 04 | dirbit
        LDX     #$8612                                   ; B1AC: CE 86 12 | imm16
        JSR     L_EA56                                   ; B1AF: BD EA 56 | ext
        JSR     L_EC04                                   ; B1B2: BD EC 04 | ext
        JMP     L_5600                                   ; B1B5: 7E 56 00 | ext
        FCB     $01,$01,$01,$01,$01,$01,$01,$01,$01      ; B1B8: 01 01 01 01 01 01 01 01 01 | unclassified
L_B1C1:
        BRCLR   $63,$08,L_B1D6                           ; B1C1: 13 63 08 11 | dirbitrel
        LDX     $85E5                                    ; B1C5: FE 85 E5 | ext
        CPX     $0121                                    ; B1C8: BC 01 21 | ext
        BCS     L_B1D3                                   ; B1CB: 25 06 | rel
        STX     $0121                                    ; B1CD: FF 01 21 | ext
        BSET    $63,$20                                  ; B1D0: 14 63 20 | dirbit
L_B1D3:
        BSET    $40,$40                                  ; B1D3: 14 40 40 | dirbit
L_B1D6:
        LDAB    $85D7                                    ; B1D6: F6 85 D7 | ext
        BRSET   $40,$80,L_B1E0                           ; B1D9: 12 40 80 03 | dirbitrel
        LDAB    $85D6                                    ; B1DD: F6 85 D6 | ext
L_B1E0:
        CMPB    $DF                                      ; B1E0: D1 DF | dir
        BCC     L_B1F0                                   ; B1E2: 24 0C | rel
        BRCLR   $40,$80,L_B209                           ; B1E4: 13 40 80 21 | dirbitrel
        BCLR    $40,$80                                  ; B1E8: 15 40 80 | dirbit
        BSET    $40,$40                                  ; B1EB: 14 40 40 | dirbit
        BRA     L_B209                                   ; B1EE: 20 19 | rel
L_B1F0:
        BSET    $40,$80                                  ; B1F0: 14 40 80 | dirbit
        BCLR    $40,$40                                  ; B1F3: 15 40 40 | dirbit
        LDX     #$8616                                   ; B1F6: CE 86 16 | imm16
        JSR     L_EA56                                   ; B1F9: BD EA 56 | ext
        JSR     L_EC04                                   ; B1FC: BD EC 04 | ext
        LDAB    $0123                                    ; B1FF: F6 01 23 | ext
        CBA                                              ; B202: 11 | inh
        BCS     L_B209                                   ; B203: 25 04 | rel
        CLRB                                             ; B205: 5F | inh
        STD     $0123                                    ; B206: FD 01 23 | ext
L_B209:
        LDAB    $85FD                                    ; B209: F6 85 FD | ext
        BRA     L_B213                                   ; B20C: 20 05 | rel
        FCB     $01,$01,$F6,$85,$FC                      ; B20E: 01 01 F6 85 FC | unclassified
L_B213:
        LDAA    $016A                                    ; B213: B6 01 6A | ext
        SUBA    $85FB                                    ; B216: B0 85 FB | ext
        BCC     L_B21C                                   ; B219: 24 01 | rel
        CLRA                                             ; B21B: 4F | inh
L_B21C:
        MUL                                              ; B21C: 3D | inh
        ASLD                                             ; B21D: 05 | inh
        BCS     L_B226                                   ; B21E: 25 06 | rel
        ASLD                                             ; B220: 05 | inh
        BCS     L_B226                                   ; B221: 25 03 | rel
        ASLD                                             ; B223: 05 | inh
        BCC     L_B228                                   ; B224: 24 02 | rel
L_B226:
        LDAA    #$FF                                     ; B226: 86 FF | imm8
L_B228:
        STAA    $0127                                    ; B228: B7 01 27 | ext
        CMPA    $0125                                    ; B22B: B1 01 25 | ext
        BLS     L_B242                                   ; B22E: 23 12 | rel
        BCLR    $44,$02                                  ; B230: 15 44 02 | dirbit
        CMPA    $85FE                                    ; B233: B1 85 FE | ext
        BCS     L_B23B                                   ; B236: 25 03 | rel
        LDAA    $85FE                                    ; B238: B6 85 FE | ext
L_B23B:
        CLRB                                             ; B23B: 5F | inh
        STD     $0125                                    ; B23C: FD 01 25 | ext
        BSET    $40,$40                                  ; B23F: 14 40 40 | dirbit
L_B242:
        LDX     #$8601                                   ; B242: CE 86 01 | imm16
        LDAA    $0249                                    ; B245: B6 02 49 | ext
        JSR     L_EC08                                   ; B248: BD EC 08 | ext
        BRSET   $04,$20,L_B27C                           ; B24B: 12 04 20 2D | dirbitrel
        LDAB    $01A6                                    ; B24F: F6 01 A6 | ext
        CMPB    $85E7                                    ; B252: F1 85 E7 | ext
        BLS     L_B282                                   ; B255: 23 2B | rel
        LDAB    $85E8                                    ; B257: F6 85 E8 | ext
        CMPB    $0121                                    ; B25A: F1 01 21 | ext
        BCS     L_B265                                   ; B25D: 25 06 | rel
        STAB    $0121                                    ; B25F: F7 01 21 | ext
        CLR     $0122                                    ; B262: 7F 01 22 | ext
L_B265:
        BSET    $04,$20                                  ; B265: 14 04 20 | dirbit
        BRCLR   $04,$10,L_B279                           ; B268: 13 04 10 0D | dirbitrel
        LDAB    $8322                                    ; B26C: F6 83 22 | ext
        ADDB    $0121                                    ; B26F: FB 01 21 | ext
        BCC     L_B276                                   ; B272: 24 02 | rel
        LDAB    #$FF                                     ; B274: C6 FF | imm8
L_B276:
        STAB    $0121                                    ; B276: F7 01 21 | ext
L_B279:
        BSET    $40,$40                                  ; B279: 14 40 40 | dirbit
L_B27C:
        SUBA    $85E8                                    ; B27C: B0 85 E8 | ext
        BCC     L_B282                                   ; B27F: 24 01 | rel
        CLRA                                             ; B281: 4F | inh
L_B282:
        STAA    $012C                                    ; B282: B7 01 2C | ext
        BRCLR   $04,$10,L_B295                           ; B285: 13 04 10 0C | dirbitrel
        LDAA    $8322                                    ; B289: B6 83 22 | ext
        CLRB                                             ; B28C: 5F | inh
        CMPA    $0121                                    ; B28D: B1 01 21 | ext
        BLS     L_B295                                   ; B290: 23 03 | rel
        STD     $0121                                    ; B292: FD 01 21 | ext
L_B295:
        LDAA    $012D                                    ; B295: B6 01 2D | ext
        BRCLR   $40,$80,L_B2A6                           ; B298: 13 40 80 0A | dirbitrel
        LDAA    $85D7                                    ; B29C: B6 85 D7 | ext
        ADDA    $85DF                                    ; B29F: BB 85 DF | ext
        BCC     L_B2A6                                   ; B2A2: 24 02 | rel
        LDAA    #$FF                                     ; B2A4: 86 FF | imm8
L_B2A6:
        CMPA    $DF                                      ; B2A6: 91 DF | dir
        BHI     L_B2AF                                   ; B2A8: 22 05 | rel
        BCLR    $40,$20                                  ; B2AA: 15 40 20 | dirbit
        BRA     L_B2B2                                   ; B2AD: 20 03 | rel
L_B2AF:
        BSET    $40,$20                                  ; B2AF: 14 40 20 | dirbit
L_B2B2:
        LDAA    $07                                      ; B2B2: 96 07 | dir
        BRCLR   $40,$08,L_B2C3                           ; B2B4: 13 40 08 0B | dirbitrel
        CMPA    $0120                                    ; B2B8: B1 01 20 | ext
        BLS     L_B2C0                                   ; B2BB: 23 03 | rel
        STAA    $0120                                    ; B2BD: B7 01 20 | ext
L_B2C0:
        LDAA    $0120                                    ; B2C0: B6 01 20 | ext
L_B2C3:
        ADDA    $012C                                    ; B2C3: BB 01 2C | ext
        BCS     L_B2DC                                   ; B2C6: 25 14 | rel
        ADDA    $0121                                    ; B2C8: BB 01 21 | ext
        BCS     L_B2DC                                   ; B2CB: 25 0F | rel
        ADDA    $0123                                    ; B2CD: BB 01 23 | ext
        BCS     L_B2DC                                   ; B2D0: 25 0A | rel
        ADDA    $0125                                    ; B2D2: BB 01 25 | ext
        BCS     L_B2DC                                   ; B2D5: 25 05 | rel
        ADDA    $012B                                    ; B2D7: BB 01 2B | ext
        BCC     L_B2DE                                   ; B2DA: 24 02 | rel
L_B2DC:
        LDAA    #$FF                                     ; B2DC: 86 FF | imm8
L_B2DE:
        BRA     L_B2E8                                   ; B2DE: 20 08 | rel
        FCB     $01,$01,$B0,$85,$E9,$24,$01,$4F          ; B2E0: 01 01 B0 85 E9 24 01 4F | unclassified
L_B2E8:
        TAB                                              ; B2E8: 16 | inh
        SUBA    $012A                                    ; B2E9: B0 01 2A | ext
        BCC     L_B2F2                                   ; B2EC: 24 04 | rel
        STAB    $012A                                    ; B2EE: F7 01 2A | ext
        CLRA                                             ; B2F1: 4F | inh
L_B2F2:
        STAA    $09                                      ; B2F2: 97 09 | dir
L_B2F4:
        BRCLR   $43,$40,L_B2FB                           ; B2F4: 13 43 40 03 | dirbitrel
        JSR     $5803                                    ; B2F8: BD 58 03 | ext
L_B2FB:
        BRCLR   $46,$10,L_B30D                           ; B2FB: 13 46 10 0E | dirbitrel
        LDAA    $02B5                                    ; B2FF: B6 02 B5 | ext
        ANDA    #$03                                     ; B302: 84 03 | imm8
        CMPA    #$01                                     ; B304: 81 01 | imm8
        BNE     L_B30D                                   ; B306: 26 05 | rel
        LDAA    $02B6                                    ; B308: B6 02 B6 | ext
        STAA    $09                                      ; B30B: 97 09 | dir
L_B30D:
        RTS                                              ; B30D: 39 | inh
L_B30E:
        JSR     L_EA69                                   ; B30E: BD EA 69 | ext
        LDAB    #$97                                     ; B311: C6 97 | imm8
        LDAA    $0247                                    ; B313: B6 02 47 | ext
        SUBA    $0159                                    ; B316: B0 01 59 | ext
        BHI     L_B31D                                   ; B319: 22 02 | rel
        LDAA    #$01                                     ; B31B: 86 01 | imm8
L_B31D:
        JSR     L_EAF6                                   ; B31D: BD EA F6 | ext
        NEGA                                             ; B320: 40 | inh
        STAA    $015D                                    ; B321: B7 01 5D | ext
        LDAB    #$97                                     ; B324: C6 97 | imm8
        LDAA    $0159                                    ; B326: B6 01 59 | ext
        SUBA    #$1A                                     ; B329: 80 1A | imm8
        BCC     L_B330                                   ; B32B: 24 03 | rel
        CLRA                                             ; B32D: 4F | inh
        BRA     L_B333                                   ; B32E: 20 03 | rel
L_B330:
        JSR     L_EAF6                                   ; B330: BD EA F6 | ext
L_B333:
        STAA    $0153                                    ; B333: B7 01 53 | ext
        BCLR    $E8,$08                                  ; B336: 15 E8 08 | dirbit
        BCLR    $24,$10                                  ; B339: 15 24 10 | dirbit
        BRSET   $E8,$04,L_B364                           ; B33C: 12 E8 04 24 | dirbitrel
        LDAA    $019A                                    ; B340: B6 01 9A | ext
        CMPA    $85A4                                    ; B343: B1 85 A4 | ext
        BCC     L_B364                                   ; B346: 24 1C | rel
        LDAA    $01D6                                    ; B348: B6 01 D6 | ext
        CMPA    $85A6                                    ; B34B: B1 85 A6 | ext
        BHI     L_B369                                   ; B34E: 22 19 | rel
        LDAA    $DD                                      ; B350: 96 DD | dir
        CMPA    $85A5                                    ; B352: B1 85 A5 | ext
        BCS     L_B35F                                   ; B355: 25 08 | rel
        LDAA    $016A                                    ; B357: B6 01 6A | ext
        CMPA    $85A7                                    ; B35A: B1 85 A7 | ext
        BLS     L_B364                                   ; B35D: 23 05 | rel
L_B35F:
        INC     $01D6                                    ; B35F: 7C 01 D6 | ext
        BRA     L_B372                                   ; B362: 20 0E | rel
L_B364:
        CLR     $01D6                                    ; B364: 7F 01 D6 | ext
        BRA     L_B372                                   ; B367: 20 09 | rel
L_B369:
        BSET    $49,$10                                  ; B369: 14 49 10 | dirbit
        BSET    $E8,$08                                  ; B36C: 14 E8 08 | dirbit
        BSET    $24,$10                                  ; B36F: 14 24 10 | dirbit
L_B372:
        BRCLR   $74,$04,L_B3E3                           ; B372: 13 74 04 6D | dirbitrel
        BSET    $EB,$04                                  ; B376: 14 EB 04 | dirbit
        CLR     $020B                                    ; B379: 7F 02 0B | ext
        LDD     $017A                                    ; B37C: FC 01 7A | ext
        LSRD                                             ; B37F: 04 | inh
        LSRD                                             ; B380: 04 | inh
        LSRD                                             ; B381: 04 | inh
        COMA                                             ; B382: 43 | inh
        COMB                                             ; B383: 53 | inh
        ADDD    $017A                                    ; B384: F3 01 7A | ext
        BPL     L_B38B                                   ; B387: 2A 02 | rel
        CLRA                                             ; B389: 4F | inh
        CLRB                                             ; B38A: 5F | inh
L_B38B:
        STD     $017A                                    ; B38B: FD 01 7A | ext
        CLR     $0192                                    ; B38E: 7F 01 92 | ext
        BRCLR   $73,$80,L_B3A5                           ; B391: 13 73 80 10 | dirbitrel
        BRCLR   $73,$40,L_B3A3                           ; B395: 13 73 40 0A | dirbitrel
        BRSET   $75,$40,L_B419                           ; B399: 12 75 40 7C | dirbitrel
        LDAB    $8020                                    ; B39D: F6 80 20 | ext
        JSR     L_EB46                                   ; B3A0: BD EB 46 | ext
L_B3A3:
        BRA     L_B419                                   ; B3A3: 20 74 | rel
L_B3A5:
        BRCLR   $5B,$08,L_B40B                           ; B3A5: 13 5B 08 62 | dirbitrel
        LDD     $8010                                    ; B3A9: FC 80 10 | ext
        SUBD    $3FC0                                    ; B3AC: B3 3F C0 | ext
        BLS     L_B3BC                                   ; B3AF: 23 0B | rel
        LDAA    $01A3                                    ; B3B1: B6 01 A3 | ext
        CMPA    $801B                                    ; B3B4: B1 80 1B | ext
        BCC     L_B3C2                                   ; B3B7: 24 09 | rel
        INCA                                             ; B3B9: 4C | inh
        BRA     L_B3BD                                   ; B3BA: 20 01 | rel
L_B3BC:
        CLRA                                             ; B3BC: 4F | inh
L_B3BD:
        STAA    $01A3                                    ; B3BD: B7 01 A3 | ext
        BRA     L_B40E                                   ; B3C0: 20 4C | rel
L_B3C2:
        BSET    $73,$80                                  ; B3C2: 14 73 80 | dirbit
        BSET    $06,$02                                  ; B3C5: 14 06 02 | dirbit
        CLR     $01A3                                    ; B3C8: 7F 01 A3 | ext
        LDAA    $82E5                                    ; B3CB: B6 82 E5 | ext
        CMPA    $016A                                    ; B3CE: B1 01 6A | ext
        BHI     L_B3D6                                   ; B3D1: 22 03 | rel
        BSET    $3F,$01                                  ; B3D3: 14 3F 01 | dirbit
L_B3D6:
        BSET    $04,$08                                  ; B3D6: 14 04 08 | dirbit
        BCLR    $75,$40                                  ; B3D9: 15 75 40 | dirbit
        CLRA                                             ; B3DC: 4F | inh
        CLRB                                             ; B3DD: 5F | inh
        STD     $0182                                    ; B3DE: FD 01 82 | ext
        BRA     L_B419                                   ; B3E1: 20 36 | rel
L_B3E3:
        LDAB    $020B                                    ; B3E3: F6 02 0B | ext
        INCB                                             ; B3E6: 5C | inh
        CMPB    #$A0                                     ; B3E7: C1 A0 | imm8
        BCS     L_B3F3                                   ; B3E9: 25 08 | rel
        LDX     #$3000                                   ; B3EB: CE 30 00 | imm16
        JSR     L_40B2                                   ; B3EE: BD 40 B2 | ext
        BRA     L_B3F6                                   ; B3F1: 20 03 | rel
L_B3F3:
        STAB    $020B                                    ; B3F3: F7 02 0B | ext
L_B3F6:
        LDAA    $0192                                    ; B3F6: B6 01 92 | ext
        CMPA    #$17                                     ; B3F9: 81 17 | imm8
        BCS     L_B411                                   ; B3FB: 25 14 | rel
        LDX     #$0800                                   ; B3FD: CE 08 00 | imm16
        BCLR    $00,X,$10                                ; B400: 1D 00 10 | ixbit
        LDD     #$FFFF                                   ; B403: CC FF FF | imm16
        STD     $DB                                      ; B406: DD DB | dir
L_B408:
        SWI                                              ; B408: 3F | inh
        BRA     L_B408                                   ; B409: 20 FD | rel
L_B40B:
        BSET    $5B,$08                                  ; B40B: 14 5B 08 | dirbit
L_B40E:
        JMP     L_B80F                                   ; B40E: 7E B8 0F | ext
L_B411:
        BRCLR   $73,$80,L_B40E                           ; B411: 13 73 80 F9 | dirbitrel
        INCA                                             ; B415: 4C | inh
        STAA    $0192                                    ; B416: B7 01 92 | ext
L_B419:
        LDD     $3FC0                                    ; B419: FC 3F C0 | ext
        STD     $DB                                      ; B41C: DD DB | dir
        LDX     #$00DB                                   ; B41E: CE 00 DB | imm16
        LDAA    $801A                                    ; B421: B6 80 1A | ext
        LDAB    #$20                                     ; B424: C6 20 | imm8
        MUL                                              ; B426: 3D | inh
        TBA                                              ; B427: 17 | inh
        BEQ     L_B42F                                   ; B428: 27 05 | rel
        JSR     L_ECB3                                   ; B42A: BD EC B3 | ext
        STD     $DB                                      ; B42D: DD DB | dir
L_B42F:
        LDD     $DB                                      ; B42F: DC DB | dir
        ASLD                                             ; B431: 05 | inh
        XGDX                                             ; B432: 8F | inh
        LDD     #$0133                                   ; B433: CC 01 33 | imm16
        FDIV                                             ; B436: 03 | inh
        PSHX                                             ; B437: 3C | inh
        PULA                                             ; B438: 32 | inh
        PULB                                             ; B439: 33 | inh
        CMPA    #$60                                     ; B43A: 81 60 | imm8
        BCS     L_B447                                   ; B43C: 25 09 | rel
        ADDD    #$4080                                   ; B43E: C3 40 80 | imm16
        BCC     L_B44E                                   ; B441: 24 0B | rel
        LDAA    #$FF                                     ; B443: 86 FF | imm8
        BRA     L_B44E                                   ; B445: 20 07 | rel
L_B447:
        ASLD                                             ; B447: 05 | inh
        SUBD    #$1F80                                   ; B448: 83 1F 80 | imm16
        BCC     L_B44E                                   ; B44B: 24 01 | rel
        CLRA                                             ; B44D: 4F | inh
L_B44E:
        STAA    $DD                                      ; B44E: 97 DD | dir
        PSHX                                             ; B450: 3C | inh
        PULA                                             ; B451: 32 | inh
        PULB                                             ; B452: 33 | inh
        ADDD    #$0080                                   ; B453: C3 00 80 | imm16
        SBCA    #$00                                     ; B456: 82 00 | imm8
        STAA    $DE                                      ; B458: 97 DE | dir
        PSHX                                             ; B45A: 3C | inh
        LDX     $01B2                                    ; B45B: FE 01 B2 | ext
        LDAB    $8637                                    ; B45E: F6 86 37 | ext
        JSR     L_EBA8                                   ; B461: BD EB A8 | ext
        STD     $01B2                                    ; B464: FD 01 B2 | ext
        ADDD    #$0080                                   ; B467: C3 00 80 | imm16
        LDAB    $02                                      ; B46A: D6 02 | dir
        ANDB    #$1F                                     ; B46C: C4 1F | imm8
        CMPB    #$04                                     ; B46E: C1 04 | imm8
        BNE     L_B47C                                   ; B470: 26 0A | rel
        TAB                                              ; B472: 16 | inh
        SUBB    $01B0                                    ; B473: F0 01 B0 | ext
        STAB    $01B1                                    ; B476: F7 01 B1 | ext
        STAA    $01B0                                    ; B479: B7 01 B0 | ext
L_B47C:
        PULA                                             ; B47C: 32 | inh
        PULB                                             ; B47D: 33 | inh
        ASLD                                             ; B47E: 05 | inh
        BCS     L_B486                                   ; B47F: 25 05 | rel
        ADDD    #$0080                                   ; B481: C3 00 80 | imm16
        BCC     L_B488                                   ; B484: 24 02 | rel
L_B486:
        LDAA    #$FF                                     ; B486: 86 FF | imm8
L_B488:
        CLRB                                             ; B488: 5F | inh
        LDX     $DF                                      ; B489: DE DF | dir
        BEQ     L_B493                                   ; B48B: 27 06 | rel
        LDAB    $8024                                    ; B48D: F6 80 24 | ext
        JSR     L_EBA8                                   ; B490: BD EB A8 | ext
L_B493:
        STD     $DF                                      ; B493: DD DF | dir
        LDX     $3FC0                                    ; B495: FE 3F C0 | ext
        STX     $0178                                    ; B498: FF 01 78 | ext
        LDAA    #$FF                                     ; B49B: 86 FF | imm8
        LDAB    $0153                                    ; B49D: F6 01 53 | ext
        SUBB    $0155                                    ; B4A0: F0 01 55 | ext
        BCS     L_B4A9                                   ; B4A3: 25 04 | rel
        CMPB    #$20                                     ; B4A5: C1 20 | imm8
        BCC     L_B4B8                                   ; B4A7: 24 0F | rel
L_B4A9:
        LDD     $0176                                    ; B4A9: FC 01 76 | ext
        SUBD    $0178                                    ; B4AC: B3 01 78 | ext
        ASLD                                             ; B4AF: 05 | inh
        SUBD    $017A                                    ; B4B0: B3 01 7A | ext
        BMI     L_B4BB                                   ; B4B3: 2B 06 | rel
        ADDD    $017A                                    ; B4B5: F3 01 7A | ext
L_B4B8:
        STD     $017A                                    ; B4B8: FD 01 7A | ext
L_B4BB:
        LDD     $0178                                    ; B4BB: FC 01 78 | ext
        LSRD                                             ; B4BE: 04 | inh
        LSRD                                             ; B4BF: 04 | inh
        LSRD                                             ; B4C0: 04 | inh
        SUBD    $017A                                    ; B4C1: B3 01 7A | ext
        BCC     L_B4CC                                   ; B4C4: 24 06 | rel
        ADDD    $017A                                    ; B4C6: F3 01 7A | ext
        STD     $017A                                    ; B4C9: FD 01 7A | ext
L_B4CC:
        LDD     $0178                                    ; B4CC: FC 01 78 | ext
        STD     $0176                                    ; B4CF: FD 01 76 | ext
        LSRD                                             ; B4D2: 04 | inh
        SUBD    #$00E5                                   ; B4D3: 83 00 E5 | imm16
        BCC     L_B4DD                                   ; B4D6: 24 05 | rel
        ADDD    #$0134                                   ; B4D8: C3 01 34 | imm16
        BRA     L_B4ED                                   ; B4DB: 20 10 | rel
L_B4DD:
        LSRD                                             ; B4DD: 04 | inh
        SUBD    #$0127                                   ; B4DE: 83 01 27 | imm16
        BCS     L_B4E8                                   ; B4E1: 25 05 | rel
        ADDD    #$017E                                   ; B4E3: C3 01 7E | imm16
        BRA     L_B4ED                                   ; B4E6: 20 05 | rel
L_B4E8:
        ADDD    #$05F7                                   ; B4E8: C3 05 F7 | imm16
        LSRD                                             ; B4EB: 04 | inh
        LSRD                                             ; B4EC: 04 | inh
L_B4ED:
        PSHB                                             ; B4ED: 37 | inh
        PSHA                                             ; B4EE: 36 | inh
        TSX                                              ; B4EF: 30 | inh
        LDAA    #$78                                     ; B4F0: 86 78 | imm8
        SUBA    $019E                                    ; B4F2: B0 01 9E | ext
        BCC     L_B4F8                                   ; B4F5: 24 01 | rel
        CLRA                                             ; B4F7: 4F | inh
L_B4F8:
        LDAB    #$04                                     ; B4F8: C6 04 | imm8
        MUL                                              ; B4FA: 3D | inh
        ADDD    $00,X                                    ; B4FB: E3 00 | ix
        PULX                                             ; B4FD: 38 | inh
        ADDD    $017A                                    ; B4FE: F3 01 7A | ext
        STD     $017C                                    ; B501: FD 01 7C | ext
        LDD     $3FC0                                    ; B504: FC 3F C0 | ext
        SUBD    #$0027                                   ; B507: 83 00 27 | imm16
        SUBD    $017C                                    ; B50A: B3 01 7C | ext
        BCC     L_B515                                   ; B50D: 24 06 | rel
        ADDD    $017C                                    ; B50F: F3 01 7C | ext
        STD     $017C                                    ; B512: FD 01 7C | ext
L_B515:
        LDAB    $0154                                    ; B515: F6 01 54 | ext
        STAB    $0155                                    ; B518: F7 01 55 | ext
        LDAB    $0153                                    ; B51B: F6 01 53 | ext
        STAB    $0154                                    ; B51E: F7 01 54 | ext
        LDX     #$802D                                   ; B521: CE 80 2D | imm16
        LDAB    $0153                                    ; B524: F6 01 53 | ext
        LDAA    $DD                                      ; B527: 96 DD | dir
        CMPA    #$40                                     ; B529: 81 40 | imm8
        BLS     L_B539                                   ; B52B: 23 0C | rel
        LDAA    $DE                                      ; B52D: 96 DE | dir
        ADDA    #$10                                     ; B52F: 8B 10 | imm8
        BCS     L_B537                                   ; B531: 25 04 | rel
        CMPA    #$C0                                     ; B533: 81 C0 | imm8
        BLS     L_B539                                   ; B535: 23 02 | rel
L_B537:
        LDAA    #$C0                                     ; B537: 86 C0 | imm8
L_B539:
        JSR     L_EC25                                   ; B539: BD EC 25 | ext
        STAA    $0188                                    ; B53C: B7 01 88 | ext
        LDAA    $52                                      ; B53F: 96 52 | dir
        LDX     #$80F3                                   ; B541: CE 80 F3 | imm16
        LDAB    $015D                                    ; B544: F6 01 5D | ext
        LSRB                                             ; B547: 54 | inh
        JSR     L_EC25                                   ; B548: BD EC 25 | ext
        STAA    $0189                                    ; B54B: B7 01 89 | ext
        CLRA                                             ; B54E: 4F | inh
        LDAB    $0249                                    ; B54F: F6 02 49 | ext
        CMPB    $802C                                    ; B552: F1 80 2C | ext
        BLS     L_B571                                   ; B555: 23 1A | rel
        LDAB    $E9                                      ; B557: D6 E9 | dir
        BITB    #$60                                     ; B559: C5 60 | imm8
        BNE     L_B571                                   ; B55B: 26 14 | rel
        BRCLR   $3E,$20,L_B571                           ; B55D: 13 3E 20 10 | dirbitrel
        LDAB    #$20                                     ; B561: C6 20 | imm8
        LDX     #$8148                                   ; B563: CE 81 48 | imm16
        LDAA    $DE                                      ; B566: 96 DE | dir
        JSR     L_EBE1                                   ; B568: BD EB E1 | ext
        LDAB    $021C                                    ; B56B: F6 02 1C | ext
        MUL                                              ; B56E: 3D | inh
        ADCA    #$00                                     ; B56F: 89 00 | imm8
L_B571:
        STAA    $018A                                    ; B571: B7 01 8A | ext
        CLRA                                             ; B574: 4F | inh
        CLRB                                             ; B575: 5F | inh
        BRA     L_B58C                                   ; B576: 20 14 | rel
        FCB     $01,$01,$B6,$01,$A1,$CE,$81,$37,$BD,$EC,$08,$F6,$81,$AF,$FE,$01 ; B578: 01 01 B6 01 A1 CE 81 37 BD EC 08 F6 81 AF FE 01 | unclassified
        FCB     $84,$BD,$EB,$A8                          ; B588: 84 BD EB A8 | unclassified
L_B58C:
        STD     $0184                                    ; B58C: FD 01 84 | ext
        ASLB                                             ; B58F: 58 | inh
        ADCA    #$00                                     ; B590: 89 00 | imm8
        TAB                                              ; B592: 16 | inh
        LDX     #$0000                                   ; B593: CE 00 00 | imm16
        ABX                                              ; B596: 3A | inh
        LDAB    $0188                                    ; B597: F6 01 88 | ext
        ABX                                              ; B59A: 3A | inh
        LDAB    $018A                                    ; B59B: F6 01 8A | ext
        ABX                                              ; B59E: 3A | inh
        LDAB    $0189                                    ; B59F: F6 01 89 | ext
        ABX                                              ; B5A2: 3A | inh
        LDAB    $0244                                    ; B5A3: F6 02 44 | ext
        ABX                                              ; B5A6: 3A | inh
        XGDX                                             ; B5A7: 8F | inh
        SUBB    $8018                                    ; B5A8: F0 80 18 | ext
        SBCA    #$00                                     ; B5AB: 82 00 | imm8
        SUBB    $8019                                    ; B5AD: F0 80 19 | ext
        SBCA    #$00                                     ; B5B0: 82 00 | imm8
        STD     $018B                                    ; B5B2: FD 01 8B | ext
        BRCLR   $63,$08,L_B5C3                           ; B5B5: 13 63 08 0A | dirbitrel
        BSET    $75,$20                                  ; B5B9: 14 75 20 | dirbit
        CLRA                                             ; B5BC: 4F | inh
        CLRB                                             ; B5BD: 5F | inh
        STD     $0182                                    ; B5BE: FD 01 82 | ext
        BRA     L_B5D8                                   ; B5C1: 20 15 | rel
L_B5C3:
        BRCLR   $75,$20,L_B5E1                           ; B5C3: 13 75 20 1A | dirbitrel
        LDAB    $8021                                    ; B5C7: F6 80 21 | ext
        JSR     L_EB46                                   ; B5CA: BD EB 46 | ext
        LDD     $8022                                    ; B5CD: FC 80 22 | ext
        LDAA    $0182                                    ; B5D0: B6 01 82 | ext
        MUL                                              ; B5D3: 3D | inh
        ADCA    #$00                                     ; B5D4: 89 00 | imm8
        TAB                                              ; B5D6: 16 | inh
        CLRA                                             ; B5D7: 4F | inh
L_B5D8:
        ADDD    $018B                                    ; B5D8: F3 01 8B | ext
        SUBD    $8022                                    ; B5DB: B3 80 22 | ext
        STD     $018B                                    ; B5DE: FD 01 8B | ext
L_B5E1:
        BRCLR   $43,$40,L_B5E8                           ; B5E1: 13 43 40 03 | dirbitrel
        JSR     $5812                                    ; B5E5: BD 58 12 | ext
L_B5E8:
        SUBB    $800F                                    ; B5E8: F0 80 0F | ext
        SBCA    #$00                                     ; B5EB: 82 00 | imm8
        STD     $017E                                    ; B5ED: FD 01 7E | ext
        LDD     $018B                                    ; B5F0: FC 01 8B | ext
        STD     $018D                                    ; B5F3: FD 01 8D | ext
        LDD     $801C                                    ; B5F6: FC 80 1C | ext
        SUBD    $017E                                    ; B5F9: B3 01 7E | ext
        BGT     L_B604                                   ; B5FC: 2E 06 | rel
        ADDD    $017E                                    ; B5FE: F3 01 7E | ext
        STD     $017E                                    ; B601: FD 01 7E | ext
L_B604:
        JSR     L_4523                                   ; B604: BD 45 23 | ext
        PSHB                                             ; B607: 37 | inh
        PSHA                                             ; B608: 36 | inh
        SUBD    $0193                                    ; B609: B3 01 93 | ext
        TSTA                                             ; B60C: 4D | inh
        BEQ     L_B611                                   ; B60D: 27 02 | rel
        LDAB    #$FF                                     ; B60F: C6 FF | imm8
L_B611:
        JMP     L_B624                                   ; B611: 7E B6 24 | ext
        FCB     $BC,$85,$B6,$23,$08,$F1,$85,$C2,$23,$06,$14,$E9,$80,$7F,$01,$CB ; B614: BC 85 B6 23 08 F1 85 C2 23 06 14 E9 80 7F 01 CB | unclassified
L_B624:
        PULX                                             ; B624: 38 | inh
        STX     $0193                                    ; B625: FF 01 93 | ext
        BRSET   $EA,$08,L_B637                           ; B628: 12 EA 08 0B | dirbitrel
        LDAA    $0249                                    ; B62C: B6 02 49 | ext
        CMPA    $802C                                    ; B62F: B1 80 2C | ext
        BCC     L_B637                                   ; B632: 24 03 | rel
        CLRA                                             ; B634: 4F | inh
        BRA     L_B699                                   ; B635: 20 62 | rel
L_B637:
        JMP     L_B63F                                   ; B637: 7E B6 3F | ext
        FCB     $01,$01,$01,$01,$01                      ; B63A: 01 01 01 01 01 | unclassified
L_B63F:
        LDAA    $DF                                      ; B63F: 96 DF | dir
        CMPA    $802B                                    ; B641: B1 80 2B | ext
        BCS     L_B6AA                                   ; B644: 25 64 | rel
        LDAA    $019E                                    ; B646: B6 01 9E | ext
        CMPA    #$5A                                     ; B649: 81 5A | imm8
        BCS     L_B653                                   ; B64B: 25 06 | rel
        LDAA    $E9                                      ; B64D: 96 E9 | dir
        BITA    #$60                                     ; B64F: 85 60 | imm8
        BEQ     L_B658                                   ; B651: 27 05 | rel
L_B653:
        LDAA    $85B9                                    ; B653: B6 85 B9 | ext
        BRA     L_B699                                   ; B656: 20 41 | rel
L_B658:
        PSHB                                             ; B658: 37 | inh
        LDX     #$5300                                   ; B659: CE 53 00 | imm16
        LDAA    $DE                                      ; B65C: 96 DE | dir
        LDAB    #$10                                     ; B65E: C6 10 | imm8
        JSR     L_EC08                                   ; B660: BD EC 08 | ext
        PULB                                             ; B663: 33 | inh
        MUL                                              ; B664: 3D | inh
        ASLD                                             ; B665: 05 | inh
        BCS     L_B66D                                   ; B666: 25 05 | rel
        ADDA    $0198                                    ; B668: BB 01 98 | ext
        BCC     L_B66F                                   ; B66B: 24 02 | rel
L_B66D:
        LDAA    #$FF                                     ; B66D: 86 FF | imm8
L_B66F:
        PSHA                                             ; B66F: 36 | inh
        BRCLR   $3E,$20,L_B680                           ; B670: 13 3E 20 0C | dirbitrel
        LDAB    #$20                                     ; B674: C6 20 | imm8
        LDX     #$816F                                   ; B676: CE 81 6F | imm16
        LDAA    $DE                                      ; B679: 96 DE | dir
        JSR     L_EBE1                                   ; B67B: BD EB E1 | ext
        BRA     L_B694                                   ; B67E: 20 14 | rel
L_B680:
        LDAA    #$FF                                     ; B680: 86 FF | imm8
        LDAB    $E8                                      ; B682: D6 E8 | dir
        BITB    #$48                                     ; B684: C5 48 | imm8
        BNE     L_B68B                                   ; B686: 26 03 | rel
        LDAA    $015D                                    ; B688: B6 01 5D | ext
L_B68B:
        LSRA                                             ; B68B: 44 | inh
        LDAB    #$40                                     ; B68C: C6 40 | imm8
        LDX     #$8179                                   ; B68E: CE 81 79 | imm16
        JSR     L_EC04                                   ; B691: BD EC 04 | ext
L_B694:
        PULB                                             ; B694: 33 | inh
        CBA                                              ; B695: 11 | inh
        BLS     L_B699                                   ; B696: 23 01 | rel
        TBA                                              ; B698: 17 | inh
L_B699:
        STAA    $0198                                    ; B699: B7 01 98 | ext
        LSRA                                             ; B69C: 44 | inh
        PSHA                                             ; B69D: 36 | inh
        TSX                                              ; B69E: 30 | inh
        LDD     $017E                                    ; B69F: FC 01 7E | ext
        SUBB    $00,X                                    ; B6A2: E0 00 | ix
        SBCA    #$00                                     ; B6A4: 82 00 | imm8
        STD     $017E                                    ; B6A6: FD 01 7E | ext
        INS                                              ; B6A9: 31 | inh
L_B6AA:
        LDD     $801E                                    ; B6AA: FC 80 1E | ext
        SUBD    $017E                                    ; B6AD: B3 01 7E | ext
        BLT     L_B6B8                                   ; B6B0: 2D 06 | rel
        ADDD    $017E                                    ; B6B2: F3 01 7E | ext
        STD     $017E                                    ; B6B5: FD 01 7E | ext
L_B6B8:
        JMP     L_B6D9                                   ; B6B8: 7E B6 D9 | ext
        FCB     $27,$1C,$FE,$01,$7E,$F6,$85,$C0,$13,$E9,$02,$03,$F6,$85,$C1,$3A ; B6BB: 27 1C FE 01 7E F6 85 C0 13 E9 02 03 F6 85 C1 3A | unclassified
        FCB     $BC,$80,$1C,$23,$06,$7F,$01,$CB,$FE,$01,$7E,$FF,$01,$7E ; B6CB: BC 80 1C 23 06 7F 01 CB FE 01 7E FF 01 7E | unclassified
L_B6D9:
        LDD     $017E                                    ; B6D9: FC 01 7E | ext
        BRCLR   $46,$10,L_B6FD                           ; B6DC: 13 46 10 1D | dirbitrel
        LDX     #$02B5                                   ; B6E0: CE 02 B5 | imm16
        BRCLR   $00,X,$08,L_B6FD                         ; B6E3: 1F 00 08 16 | ixbitrel
        BRSET   $00,X,$10,L_B6ED                         ; B6E7: 1E 00 10 02 | ixbitrel
        CLRA                                             ; B6EB: 4F | inh
        CLRB                                             ; B6EC: 5F | inh
L_B6ED:
        BRSET   $00,X,$20,L_B6F8                         ; B6ED: 1E 00 20 07 | ixbitrel
        ADDB    $02B8                                    ; B6F1: FB 02 B8 | ext
        ADCA    #$00                                     ; B6F4: 89 00 | imm8
        BRA     L_B6FD                                   ; B6F6: 20 05 | rel
L_B6F8:
        SUBB    $02B8                                    ; B6F8: F0 02 B8 | ext
        SBCA    #$00                                     ; B6FB: 82 00 | imm8
L_B6FD:
        STD     $017E                                    ; B6FD: FD 01 7E | ext
        STD     $0180                                    ; B700: FD 01 80 | ext
        BCLR    $73,$01                                  ; B703: 15 73 01 | dirbit
        TSTA                                             ; B706: 4D | inh
        BPL     L_B70D                                   ; B707: 2A 04 | rel
        BSET    $73,$01                                  ; B709: 14 73 01 | dirbit
        NEGB                                             ; B70C: 50 | inh
L_B70D:
        TBA                                              ; B70D: 17 | inh
        BRSET   $75,$40,L_B71F                           ; B70E: 12 75 40 0D | dirbitrel
        LDAB    $0182                                    ; B712: F6 01 82 | ext
        LDX     #$0183                                   ; B715: CE 01 83 | imm16
        BRCLR   $00,X,$80,L_B71D                         ; B718: 1F 00 80 01 | ixbitrel
        INCB                                             ; B71C: 5C | inh
L_B71D:
        MUL                                              ; B71D: 3D | inh
        INCA                                             ; B71E: 4C | inh
L_B71F:
        BRCLR   $43,$40,L_B726                           ; B71F: 13 43 40 03 | dirbitrel
        JSR     $580F                                    ; B723: BD 58 0F | ext
L_B726:
        PSHA                                             ; B726: 36 | inh
        LDAA    $DE                                      ; B727: 96 DE | dir
        LDX     #$8194                                   ; B729: CE 81 94 | imm16
        JSR     L_EBE0                                   ; B72C: BD EB E0 | ext
        STAA    $0191                                    ; B72F: B7 01 91 | ext
        PULA                                             ; B732: 32 | inh
        LDX     #$00DB                                   ; B733: CE 00 DB | imm16
        JSR     L_ECB3                                   ; B736: BD EC B3 | ext
        BRSET   $73,$01,L_B741                           ; B739: 12 73 01 04 | dirbitrel
        NEGA                                             ; B73D: 40 | inh
        NEGB                                             ; B73E: 50 | inh
        SBCA    #$00                                     ; B73F: 82 00 | imm8
L_B741:
        SUBB    $0191                                    ; B741: F0 01 91 | ext
        SBCA    #$00                                     ; B744: 82 00 | imm8
        PSHB                                             ; B746: 37 | inh
        PSHA                                             ; B747: 36 | inh
        TSX                                              ; B748: 30 | inh
        CLRA                                             ; B749: 4F | inh
        CLRB                                             ; B74A: 5F | inh
        SUBD    $3FC0                                    ; B74B: B3 3F C0 | ext
        LSRD                                             ; B74E: 04 | inh
        LSRD                                             ; B74F: 04 | inh
        LSRD                                             ; B750: 04 | inh
        LSRD                                             ; B751: 04 | inh
        ORAA    #$F0                                     ; B752: 8A F0 | imm8
        JSR     L_4305                                   ; B754: BD 43 05 | ext
        SUBD    $00,X                                    ; B757: A3 00 | ix
        BMI     L_B75F                                   ; B759: 2B 04 | rel
        ADDD    $00,X                                    ; B75B: E3 00 | ix
        STD     $00,X                                    ; B75D: ED 00 | ix
L_B75F:
        LDD     $00,X                                    ; B75F: EC 00 | ix
        JSR     L_431F                                   ; B761: BD 43 1F | ext
        JSR     L_EA68                                   ; B764: BD EA 68 | ext
        JSR     L_4339                                   ; B767: BD 43 39 | ext
        JSR     L_EA68                                   ; B76A: BD EA 68 | ext
        JSR     L_4353                                   ; B76D: BD 43 53 | ext
        SUBD    $017C                                    ; B770: B3 01 7C | ext
        NOP                                              ; B773: 01 | inh
        LDX     $017C                                    ; B774: FE 01 7C | ext
        JSR     L_436D                                   ; B777: BD 43 6D | ext
        JSR     L_EA68                                   ; B77A: BD EA 68 | ext
        JSR     L_4387                                   ; B77D: BD 43 87 | ext
        JSR     L_EA68                                   ; B780: BD EA 68 | ext
        PULA                                             ; B783: 32 | inh
        PULB                                             ; B784: 33 | inh
        JSR     L_439C                                   ; B785: BD 43 9C | ext
        BRCLR   $5B,$08,L_B7EC                           ; B788: 13 5B 08 60 | dirbitrel
        BRCLR   $74,$04,L_B7CD                           ; B78C: 13 74 04 3D | dirbitrel
        LDD     $3FCA                                    ; B790: FC 3F CA | ext
        PSHB                                             ; B793: 37 | inh
        PSHA                                             ; B794: 36 | inh
        PULX                                             ; B795: 38 | inh
        LDY     #$8577                                   ; B796: 18 CE 85 77 | imm16
        BRCLR   $00,Y,$20,L_B7D7                         ; B79A: 18 1F 00 20 38 | iybitrel
        BRSET   $73,$40,L_B7E0                           ; B79F: 12 73 40 3D | dirbitrel
        BRSET   $5B,$80,L_B7D2                           ; B7A3: 12 5B 80 2B | dirbitrel
        SUBD    $0195                                    ; B7A7: B3 01 95 | ext
        TSTA                                             ; B7AA: 4D | inh
        BNE     L_B7BB                                   ; B7AB: 26 0E | rel
        CMPB    $85B0                                    ; B7AD: F1 85 B0 | ext
        BHI     L_B7BB                                   ; B7B0: 22 09 | rel
        BRSET   $5B,$40,L_B7D7                           ; B7B2: 12 5B 40 21 | dirbitrel
        BSET    $5B,$40                                  ; B7B6: 14 5B 40 | dirbit
        BRA     L_B7CA                                   ; B7B9: 20 0F | rel
L_B7BB:
        LDAB    $01CE                                    ; B7BB: F6 01 CE | ext
        CMPB    $85B1                                    ; B7BE: F1 85 B1 | ext
        BHI     L_B7CF                                   ; B7C1: 22 0C | rel
        INCB                                             ; B7C3: 5C | inh
        STAB    $01CE                                    ; B7C4: F7 01 CE | ext
        BCLR    $5B,$40                                  ; B7C7: 15 5B 40 | dirbit
L_B7CA:
        STX     $0195                                    ; B7CA: FF 01 95 | ext
L_B7CD:
        BRA     L_B81F                                   ; B7CD: 20 50 | rel
L_B7CF:
        BSET    $5B,$80                                  ; B7CF: 14 5B 80 | dirbit
L_B7D2:
        BSET    $4A,$20                                  ; B7D2: 14 4A 20 | dirbit
        BRA     L_B81F                                   ; B7D5: 20 48 | rel
L_B7D7:
        BSET    $73,$40                                  ; B7D7: 14 73 40 | dirbit
        CLR     $01CE                                    ; B7DA: 7F 01 CE | ext
        STX     $0195                                    ; B7DD: FF 01 95 | ext
L_B7E0:
        BCLR    $5B,$08                                  ; B7E0: 15 5B 08 | dirbit
        LDX     $3FEC                                    ; B7E3: FE 3F EC | ext
        JSR     L_EA68                                   ; B7E6: BD EA 68 | ext
        JSR     L_43B6                                   ; B7E9: BD 43 B6 | ext
L_B7EC:
        BSET    $6F,$10                                  ; B7EC: 14 6F 10 | dirbit
        BRCLR   $04,$80,L_B7FC                           ; B7EF: 13 04 80 09 | dirbitrel
        BRSET   $5B,$04,L_B7FC                           ; B7F3: 12 5B 04 05 | dirbitrel
        BSET    $4A,$20                                  ; B7F7: 14 4A 20 | dirbit
        BRA     L_B80A                                   ; B7FA: 20 0E | rel
L_B7FC:
        BRCLR   $46,$10,L_B81F                           ; B7FC: 13 46 10 1F | dirbitrel
        LDAA    $02B1                                    ; B800: B6 02 B1 | ext
        BITA    #$08                                     ; B803: 85 08 | imm8
        BEQ     L_B81F                                   ; B805: 27 18 | rel
        BSET    $5B,$04                                  ; B807: 14 5B 04 | dirbit
L_B80A:
        BCLR    $6F,$10                                  ; B80A: 15 6F 10 | dirbit
        BRA     L_B81F                                   ; B80D: 20 10 | rel
L_B80F:
        LDX     #$FFFF                                   ; B80F: CE FF FF | imm16
        STX     $DB                                      ; B812: DF DB | dir
        BRSET   $04,$08,L_B81C                           ; B814: 12 04 08 04 | dirbitrel
        INX                                              ; B818: 08 | inh
        STX     $0142                                    ; B819: FF 01 42 | ext
L_B81C:
        BCLR    $6F,$10                                  ; B81C: 15 6F 10 | dirbit
L_B81F:
        BCLR    $74,$04                                  ; B81F: 15 74 04 | dirbit
        RTS                                              ; B822: 39 | inh
L_B823:
        JMP     L_54AF                                   ; B823: 7E 54 AF | ext
        FCB     $BD,$B9,$2D,$BD,$BA,$85,$BD,$BC,$EB,$BD,$BC,$F5,$BD,$BD,$4B,$BD ; B826: BD B9 2D BD BA 85 BD BC EB BD BC F5 BD BD 4B BD | unclassified
        FCB     $BF,$F4,$BD,$C0,$E8,$BD,$C2,$0B,$BD,$C2,$47,$BD,$C3,$A1,$39,$18 ; B836: BF F4 BD C0 E8 BD C2 0B BD C2 47 BD C3 A1 39 18 | unclassified
        FCB     $CE,$90,$0B,$F6,$30,$02,$53,$C4,$0F,$D7,$5C,$D6,$71,$C4,$1D,$17 ; B846: CE 90 0B F6 30 02 53 C4 0F D7 5C D6 71 C4 1D 17 | unclassified
        FCB     $98,$57,$DD,$56,$13,$56,$01,$05,$18,$1E,$00,$08,$0A,$15,$5A,$40 ; B856: 98 57 DD 56 13 56 01 05 18 1E 00 08 0A 15 5A 40 | unclassified
        FCB     $C5,$01,$27,$03,$14,$5A,$40,$14,$5A,$01,$15,$5A,$10,$13,$3E,$20 ; B866: C5 01 27 03 14 5A 40 14 5A 01 15 5A 10 13 3E 20 | unclassified
        FCB     $03,$14,$5A,$10,$96,$5E,$4C,$27,$02,$97,$5E,$96,$5F,$97,$5D,$13 ; B876: 03 14 5A 10 96 5E 4C 27 02 97 5E 96 5F 97 5D 13 | unclassified
        FCB     $56,$1C,$05,$18,$1E,$00,$01,$10,$C4,$1C,$54,$54,$CE,$B9,$02,$3A ; B886: 56 1C 05 18 1E 00 01 10 C4 1C 54 54 CE B9 02 3A | unclassified
        FCB     $E6,$00,$11,$27,$03,$4F,$DD,$5E,$CE,$9C,$79,$12,$46,$04,$51,$1F ; B896: E6 00 11 27 03 4F DD 5E CE 9C 79 12 46 04 51 1F | unclassified
        FCB     $01,$02,$46,$B6,$01,$D4,$12,$5F,$80,$1B,$12,$7A,$20,$3B,$13,$23 ; B8A6: 01 02 46 B6 01 D4 12 5F 80 1B 12 7A 20 3B 13 23 | unclassified
        FCB     $02,$37,$D6,$2E,$E1,$45,$24,$31,$5C,$5C,$D7,$2E,$15,$23,$02,$D6 ; B8B6: 02 37 D6 2E E1 45 24 31 5C 5C D7 2E 15 23 02 D6 | unclassified
        FCB     $3D,$CB,$00,$20,$22,$12,$23,$02,$17,$4C,$A1,$44,$25,$1C,$14,$23 ; B8C6: 3D CB 00 20 22 12 23 02 17 4C A1 44 25 1C 14 23 | unclassified
        FCB     $02,$D6,$3D,$C0,$02,$12,$1A,$02,$05,$14,$1A,$02,$C0,$02,$D7,$3D ; B8D6: 02 D6 3D C0 02 12 1A 02 05 14 1A 02 C0 02 D7 3D | unclassified
        FCB     $D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$D4,$14,$7A,$20 ; B8E6: D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 D4 14 7A 20 | unclassified
        FCB     $BD,$B9,$0A,$13,$FA,$04,$04,$86,$88,$97,$5F,$39,$88,$08,$88,$04 ; B8F6: BD B9 0A 13 FA 04 04 86 88 97 5F 39 88 08 88 04 | unclassified
        FCB     $20,$40,$01,$02,$B6,$9C,$98,$43,$B4,$9C,$8F,$94,$23,$84,$02,$26 ; B906: 20 40 01 02 B6 9C 98 43 B4 9C 8F 94 23 84 02 26 | unclassified
        FCB     $0D,$B6,$9C,$9D,$43,$B4,$9C,$94,$94,$28,$84,$20,$27,$05,$14,$FA ; B916: 0D B6 9C 9D 43 B4 9C 94 94 28 84 20 27 05 14 FA | unclassified
        FCB     $04,$20,$03,$15,$FA,$04,$39,$CE,$9C,$79,$13,$46,$04,$03,$7E,$BA ; B926: 04 20 03 15 FA 04 39 CE 9C 79 13 46 04 03 7E BA | unclassified
        FCB     $84,$1F,$07,$04,$6A,$B6,$01,$E6,$12,$7A,$80,$2B,$13,$29,$04,$27 ; B936: 84 1F 07 04 6A B6 01 E6 12 7A 80 2B 13 29 04 27 | unclassified
        FCB     $D6,$5C,$C5,$01,$27,$0E,$F6,$08,$00,$56,$56,$56,$56,$F8,$08,$02 ; B946: D6 5C C5 01 27 0E F6 08 00 56 56 56 56 F8 08 02 | unclassified
        FCB     $C4,$40,$27,$13,$D6,$35,$E1,$83,$24,$0D,$5C,$5C,$D7,$35,$15,$29 ; B956: C4 40 27 13 D6 35 E1 83 24 0D 5C 5C D7 35 15 29 | unclassified
        FCB     $04,$D6,$3D,$CB,$02,$D7,$3D,$12,$29,$04,$2B,$D6,$5C,$C5,$01,$27 ; B966: 04 D6 3D CB 02 D7 3D 12 29 04 2B D6 5C C5 01 27 | unclassified
        FCB     $2E,$F6,$08,$00,$56,$56,$56,$56,$F8,$08,$02,$C4,$40,$26,$20,$4C ; B976: 2E F6 08 00 56 56 56 56 F8 08 02 C4 40 26 20 4C | unclassified
        FCB     $A1,$82,$25,$1C,$14,$29,$04,$D6,$3D,$C0,$04,$12,$20,$04,$05,$14 ; B986: A1 82 25 1C 14 29 04 D6 3D C0 04 12 20 04 05 14 | unclassified
        FCB     $20,$04,$C0,$04,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F ; B996: 20 04 C0 04 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F | unclassified
        FCB     $B7,$01,$E6,$1F,$07,$02,$6A,$B6,$01,$E7,$12,$7A,$80,$2B,$13,$29 ; B9A6: B7 01 E6 1F 07 02 6A B6 01 E7 12 7A 80 2B 13 29 | unclassified
        FCB     $02,$27,$D6,$5C,$C5,$01,$27,$0E,$F6,$08,$00,$56,$56,$56,$56,$F8 ; B9B6: 02 27 D6 5C C5 01 27 0E F6 08 00 56 56 56 56 F8 | unclassified
        FCB     $08,$02,$C4,$20,$27,$13,$D6,$36,$E1,$85,$24,$0D,$5C,$5C,$D7,$36 ; B9C6: 08 02 C4 20 27 13 D6 36 E1 85 24 0D 5C 5C D7 36 | unclassified
        FCB     $15,$29,$02,$D6,$3D,$CB,$00,$D7,$3D,$12,$29,$02,$2B,$D6,$5C,$C5 ; B9D6: 15 29 02 D6 3D CB 00 D7 3D 12 29 02 2B D6 5C C5 | unclassified
        FCB     $01,$27,$2E,$F6,$08,$00,$56,$56,$56,$56,$F8,$08,$02,$C4,$20,$26 ; B9E6: 01 27 2E F6 08 00 56 56 56 56 F8 08 02 C4 20 26 | unclassified
        FCB     $20,$4C,$A1,$84,$25,$1C,$14,$29,$02,$D6,$3D,$C0,$02,$12,$20,$02 ; B9F6: 20 4C A1 84 25 1C 14 29 02 D6 3D C0 02 12 20 02 | unclassified
        FCB     $05,$14,$20,$02,$C0,$02,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7 ; BA06: 05 14 20 02 C0 02 D7 3D D6 3D DB 3C 7F 00 3C D7 | unclassified
        FCB     $3D,$4F,$B7,$01,$E7,$1F,$07,$01,$5E,$B6,$01,$E8,$12,$7A,$80,$1D ; BA16: 3D 4F B7 01 E7 1F 07 01 5E B6 01 E8 12 7A 80 1D | unclassified
        FCB     $13,$29,$01,$19,$D6,$5C,$C5,$01,$26,$13,$D6,$37,$E1,$87,$24,$0D ; BA26: 13 29 01 19 D6 5C C5 01 26 13 D6 37 E1 87 24 0D | unclassified
        FCB     $5C,$5C,$D7,$37,$15,$29,$01,$D6,$3D,$CB,$FF,$D7,$3D,$12,$29,$01 ; BA36: 5C 5C D7 37 15 29 01 D6 3D CB FF D7 3D 12 29 01 | unclassified
        FCB     $2D,$D6,$5C,$C5,$01,$27,$30,$F6,$08,$00,$56,$56,$56,$56,$F8,$08 ; BA46: 2D D6 5C C5 01 27 30 F6 08 00 56 56 56 56 F8 08 | unclassified
        FCB     $02,$C4,$60,$C1,$60,$26,$20,$4C,$A1,$86,$25,$1C,$14,$29,$01,$D6 ; BA56: 02 C4 60 C1 60 26 20 4C A1 86 25 1C 14 29 01 D6 | unclassified
        FCB     $3D,$C0,$01,$12,$20,$01,$05,$14,$20,$01,$C0,$01,$D7,$3D,$D6,$3D ; BA66: 3D C0 01 12 20 01 05 14 20 01 C0 01 D7 3D D6 3D | unclassified
        FCB     $DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$E8,$14,$7A,$80,$39 ; BA76: DB 3C 7F 00 3C D7 3D 4F B7 01 E8 14 7A 80 39 | unclassified
L_BA85:
        LDX     #$8574                                   ; BA85: CE 85 74 | imm16
        BCLR    $E8,$04                                  ; BA88: 15 E8 04 | dirbit
        LDAA    $01D1                                    ; BA8B: B6 01 D1 | ext
        BRSET   $46,$04,L_BAF4                           ; BA8E: 12 46 04 62 | dirbitrel
        BRCLR   $00,X,$01,L_BAF0                         ; BA92: 1F 00 01 5A | ixbitrel
        BRSET   $7A,$04,L_BABD                           ; BA96: 12 7A 04 23 | dirbitrel
        BRCLR   $22,$01,L_BABA                           ; BA9A: 13 22 01 1C | dirbitrel
        LDAB    $019D                                    ; BA9E: F6 01 9D | ext
        CMPB    $858C                                    ; BAA1: F1 85 8C | ext
        BHI     L_BABA                                   ; BAA4: 22 14 | rel
        LDAB    $2B                                      ; BAA6: D6 2B | dir
        CMPB    $858E                                    ; BAA8: F1 85 8E | ext
        BCC     L_BABA                                   ; BAAB: 24 0D | rel
        INCB                                             ; BAAD: 5C | inh
        INCB                                             ; BAAE: 5C | inh
        STAB    $2B                                      ; BAAF: D7 2B | dir
        BCLR    $22,$01                                  ; BAB1: 15 22 01 | dirbit
        LDAB    $3D                                      ; BAB4: D6 3D | dir
        ADDB    #$FF                                     ; BAB6: CB FF | imm8
        STAB    $3D                                      ; BAB8: D7 3D | dir
L_BABA:
        BSET    $7A,$04                                  ; BABA: 14 7A 04 | dirbit
L_BABD:
        BRSET   $22,$01,L_BAE4                           ; BABD: 12 22 01 23 | dirbitrel
        LDAB    $019D                                    ; BAC1: F6 01 9D | ext
        CMPB    $858C                                    ; BAC4: F1 85 8C | ext
        BLS     L_BAF0                                   ; BAC7: 23 27 | rel
        BSET    $E8,$04                                  ; BAC9: 14 E8 04 | dirbit
        INCA                                             ; BACC: 4C | inh
        CMPA    $858D                                    ; BACD: B1 85 8D | ext
        BCS     L_BAF1                                   ; BAD0: 25 1F | rel
        BSET    $22,$01                                  ; BAD2: 14 22 01 | dirbit
        LDAB    $3D                                      ; BAD5: D6 3D | dir
        SUBB    #$01                                     ; BAD7: C0 01 | imm8
        BRSET   $19,$01,L_BAE2                           ; BAD9: 12 19 01 05 | dirbitrel
        BSET    $19,$01                                  ; BADD: 14 19 01 | dirbit
        SUBB    #$01                                     ; BAE0: C0 01 | imm8
L_BAE2:
        STAB    $3D                                      ; BAE2: D7 3D | dir
L_BAE4:
        BSET    $E8,$04                                  ; BAE4: 14 E8 04 | dirbit
        LDAB    $3D                                      ; BAE7: D6 3D | dir
        ADDB    $3C                                      ; BAE9: DB 3C | dir
        CLR     >$003C                                   ; BAEB: 7F 00 3C | ext
        STAB    $3D                                      ; BAEE: D7 3D | dir
L_BAF0:
        CLRA                                             ; BAF0: 4F | inh
L_BAF1:
        STAA    $01D1                                    ; BAF1: B7 01 D1 | ext
L_BAF4:
        BCLR    $E8,$20                                  ; BAF4: 15 E8 20 | dirbit
        LDAA    $01D2                                    ; BAF7: B6 01 D2 | ext
        BRSET   $46,$04,L_BB60                           ; BAFA: 12 46 04 62 | dirbitrel
        BRCLR   $01,X,$80,L_BB5C                         ; BAFE: 1F 01 80 5A | ixbitrel
        BRSET   $7A,$08,L_BB29                           ; BB02: 12 7A 08 23 | dirbitrel
        BRCLR   $23,$80,L_BB26                           ; BB06: 13 23 80 1C | dirbitrel
        LDAB    $019D                                    ; BB0A: F6 01 9D | ext
        CMPB    $858F                                    ; BB0D: F1 85 8F | ext
        BCS     L_BB26                                   ; BB10: 25 14 | rel
        LDAB    $2C                                      ; BB12: D6 2C | dir
        CMPB    $8591                                    ; BB14: F1 85 91 | ext
        BCC     L_BB26                                   ; BB17: 24 0D | rel
        INCB                                             ; BB19: 5C | inh
        INCB                                             ; BB1A: 5C | inh
        STAB    $2C                                      ; BB1B: D7 2C | dir
        BCLR    $23,$80                                  ; BB1D: 15 23 80 | dirbit
        LDAB    $3D                                      ; BB20: D6 3D | dir
        ADDB    #$7E                                     ; BB22: CB 7E | imm8
        STAB    $3D                                      ; BB24: D7 3D | dir
L_BB26:
        BSET    $7A,$08                                  ; BB26: 14 7A 08 | dirbit
L_BB29:
        BRSET   $23,$80,L_BB50                           ; BB29: 12 23 80 23 | dirbitrel
        LDAB    $019D                                    ; BB2D: F6 01 9D | ext
        CMPB    $858F                                    ; BB30: F1 85 8F | ext
        BCC     L_BB5C                                   ; BB33: 24 27 | rel
        BSET    $E8,$20                                  ; BB35: 14 E8 20 | dirbit
        INCA                                             ; BB38: 4C | inh
        CMPA    $8590                                    ; BB39: B1 85 90 | ext
        BCS     L_BB5D                                   ; BB3C: 25 1F | rel
        BSET    $23,$80                                  ; BB3E: 14 23 80 | dirbit
        LDAB    $3D                                      ; BB41: D6 3D | dir
        SUBB    #$80                                     ; BB43: C0 80 | imm8
        BRSET   $1A,$80,L_BB4E                           ; BB45: 12 1A 80 05 | dirbitrel
        BSET    $1A,$80                                  ; BB49: 14 1A 80 | dirbit
        SUBB    #$80                                     ; BB4C: C0 80 | imm8
L_BB4E:
        STAB    $3D                                      ; BB4E: D7 3D | dir
L_BB50:
        BSET    $E8,$20                                  ; BB50: 14 E8 20 | dirbit
        LDAB    $3D                                      ; BB53: D6 3D | dir
        ADDB    $3C                                      ; BB55: DB 3C | dir
        CLR     >$003C                                   ; BB57: 7F 00 3C | ext
        STAB    $3D                                      ; BB5A: D7 3D | dir
L_BB5C:
        CLRA                                             ; BB5C: 4F | inh
L_BB5D:
        STAA    $01D2                                    ; BB5D: B7 01 D2 | ext
L_BB60:
        RTS                                              ; BB60: 39 | inh
        FCB     $01,$01,$CE,$9C,$79,$12,$FA,$01,$1C,$1F,$15,$01,$09,$1E,$1E,$01 ; BB61: 01 01 CE 9C 79 12 FA 01 1C 1F 15 01 09 1E 1E 01 | unclassified
        FCB     $05,$B6,$01,$D1,$26,$53,$1F,$16,$80,$0F,$1E,$1F,$80,$0B,$B6,$01 ; BB71: 05 B6 01 D1 26 53 1F 16 80 0F 1E 1F 80 0B B6 01 | unclassified
        FCB     $D2,$26,$46,$20,$04,$A6,$30,$20,$3E,$B6,$01,$9D,$C6,$80,$FE,$01 ; BB81: D2 26 46 20 04 A6 30 20 3E B6 01 9D C6 80 FE 01 | unclassified
        FCB     $72,$18,$CE,$90,$11,$BD,$EB,$5F,$FD,$01,$72,$91,$0A,$22,$0B,$DE ; BB91: 72 18 CE 90 11 BD EB 5F FD 01 72 91 0A 22 0B DE | unclassified
        FCB     $0A,$18,$CE,$90,$0E,$BD,$EB,$5F,$DD,$0A,$FC,$01,$72,$93,$0A,$24 ; BBA1: 0A 18 CE 90 0E BD EB 5F DD 0A FC 01 72 93 0A 24 | unclassified
        FCB     $02,$4F,$5F,$C3,$00,$80,$82,$00,$F6,$90,$0F,$3D,$C3,$00,$20,$05 ; BBB1: 02 4F 5F C3 00 80 82 00 F6 90 0F 3D C3 00 20 05 | unclassified
        FCB     $25,$03,$05,$24,$02,$86,$FF,$97,$62,$B6,$01,$9E,$C6,$80,$DE,$53 ; BBC1: 25 03 05 24 02 86 FF 97 62 B6 01 9E C6 80 DE 53 | unclassified
        FCB     $18,$CE,$90,$17,$BD,$EB,$5F,$DD,$53,$CE,$9C,$79,$B6,$01,$DA,$12 ; BBD1: 18 CE 90 17 BD EB 5F DD 53 CE 9C 79 B6 01 DA 12 | unclassified
        FCB     $46,$04,$4E,$1F,$04,$08,$46,$12,$7A,$01,$17,$13,$26,$08,$10,$F6 ; BBE1: 46 04 4E 1F 04 08 46 12 7A 01 17 13 26 08 10 F6 | unclassified
        FCB     $01,$9E,$E1,$5A,$22,$09,$15,$26,$08,$D6,$3D,$CB,$08,$D7,$3D,$14 ; BBF1: 01 9E E1 5A 22 09 15 26 08 D6 3D CB 08 D7 3D 14 | unclassified
        FCB     $7A,$01,$12,$26,$08,$1E,$F6,$01,$9E,$E1,$5A,$23,$20,$4C,$A1,$5B ; BC01: 7A 01 12 26 08 1E F6 01 9E E1 5A 23 20 4C A1 5B | unclassified
        FCB     $25,$1C,$14,$26,$08,$D6,$3D,$C0,$08,$12,$1D,$08,$05,$14,$1D,$08 ; BC11: 25 1C 14 26 08 D6 3D C0 08 12 1D 08 05 14 1D 08 | unclassified
        FCB     $C0,$08,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01 ; BC21: C0 08 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 | unclassified
        FCB     $DA,$12,$46,$04,$5F,$1F,$07,$80,$57,$12,$29,$80,$0B,$E6,$7C,$E0 ; BC31: DA 12 46 04 5F 1F 07 80 57 12 29 80 0B E6 7C E0 | unclassified
        FCB     $7B,$96,$6A,$3D,$A9,$7B,$20,$09,$E6,$7E,$E0,$7D,$96,$6A,$3D,$A9 ; BC41: 7B 96 6A 3D A9 7B 20 09 E6 7E E0 7D 96 6A 3D A9 | unclassified
        FCB     $7D,$16,$B6,$01,$E4,$F1,$01,$9E,$22,$12,$13,$29,$80,$32,$4C,$A1 ; BC51: 7D 16 B6 01 E4 F1 01 9E 22 12 13 29 80 32 4C A1 | unclassified
        FCB     $7F,$25,$2E,$15,$29,$80,$D6,$3D,$CB,$80,$20,$22,$12,$29,$80,$17 ; BC61: 7F 25 2E 15 29 80 D6 3D CB 80 20 22 12 29 80 17 | unclassified
        FCB     $4C,$A1,$7F,$25,$1C,$14,$29,$80,$D6,$3D,$C0,$80,$12,$20,$80,$05 ; BC71: 4C A1 7F 25 1C 14 29 80 D6 3D C0 80 12 20 80 05 | unclassified
        FCB     $14,$20,$80,$C0,$80,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D ; BC81: 14 20 80 C0 80 D7 3D D6 3D DB 3C 7F 00 3C D7 3D | unclassified
        FCB     $4F,$B7,$01,$E4,$B6,$02,$46,$F6,$90,$12,$3D,$F3,$90,$13,$DE,$66 ; BC91: 4F B7 01 E4 B6 02 46 F6 90 12 3D F3 90 13 DE 66 | unclassified
        FCB     $18,$CE,$90,$15,$BD,$EB,$5F,$DD,$66,$B6,$9C,$90,$85,$20,$27,$09 ; BCA1: 18 CE 90 15 BD EB 5F DD 66 B6 9C 90 85 20 27 09 | unclassified
        FCB     $13,$24,$20,$05,$FC,$9C,$C1,$20,$0B,$85,$10,$27,$09,$13,$24,$10 ; BCB1: 13 24 20 05 FC 9C C1 20 0B 85 10 27 09 13 24 10 | unclassified
        FCB     $05,$FC,$9C,$C5,$DD,$66,$39,$B6,$9C,$97,$43,$B4,$9C,$8E,$94,$22 ; BCC1: 05 FC 9C C5 DD 66 39 B6 9C 97 43 B4 9C 8E 94 22 | unclassified
        FCB     $84,$01,$26,$0D,$B6,$9C,$98,$43,$B4,$9C,$8F,$94,$23,$84,$80,$27 ; BCD1: 84 01 26 0D B6 9C 98 43 B4 9C 8F 94 23 84 80 27 | unclassified
        FCB     $05,$14,$FA,$01,$20,$03,$15,$FA,$01,$39,$96,$AC,$BD,$E8,$4C,$D6 ; BCE1: 05 14 FA 01 20 03 15 FA 01 39 96 AC BD E8 4C D6 | unclassified
        FCB     $AD,$DD,$AD,$39,$0F,$CE,$30,$00,$F6,$30,$27,$1A,$EE,$10,$F1,$30 ; BCF1: AD DD AD 39 0F CE 30 00 F6 30 27 1A EE 10 F1 30 | unclassified
        FCB     $27,$27,$04,$1A,$EE,$10,$5C,$0E,$CE,$00,$7E,$E7,$02,$1A,$EF,$00 ; BD01: 27 27 04 1A EE 10 5C 0E CE 00 7E E7 02 1A EF 00 | unclassified
        FCB     $CE,$3F,$E0,$18,$CE,$3F,$C2,$12,$43,$02,$07,$CE,$3F,$C6,$18,$CE ; BD11: CE 3F E0 18 CE 3F C2 12 43 02 07 CE 3F C6 18 CE | unclassified
        FCB     $3F,$F8,$EC,$00,$BD,$EA,$68,$18,$3C,$18,$EE,$00,$BD,$EA,$68,$1A ; BD21: 3F F8 EC 00 BD EA 68 18 3C 18 EE 00 BD EA 68 1A | unclassified
        FCB     $A3,$00,$27,$0B,$BD,$EA,$68,$18,$38,$18,$EE,$00,$5C,$20,$02,$31 ; BD31: A3 00 27 0B BD EA 68 18 38 18 EE 00 5C 20 02 31 | unclassified
        FCB     $31,$CE,$00,$91,$E7,$02,$1A,$EF,$00,$39,$CC,$00,$78,$DE,$DB,$03 ; BD41: 31 CE 00 91 E7 02 1A EF 00 39 CC 00 78 DE DB 03 | unclassified
        FCB     $8F,$1A,$83,$00,$78,$22,$02,$4F,$5F,$DD,$76,$DE,$78,$18,$CE,$90 ; BD51: 8F 1A 83 00 78 22 02 4F 5F DD 76 DE 78 18 CE 90 | unclassified
        FCB     $24,$BD,$EB,$5F,$DD,$78,$18,$CE,$00,$7E,$F6,$90,$25,$FE,$90,$26 ; BD61: 24 BD EB 5F DD 78 18 CE 00 7E F6 90 25 FE 90 26 | unclassified
        FCB     $BD,$E8,$62,$DE,$87,$18,$CE,$90,$28,$BD,$EB,$5F,$DD,$87,$DC,$85 ; BD71: BD E8 62 DE 87 18 CE 90 28 BD EB 5F DD 87 DC 85 | unclassified
        FCB     $36,$96,$AD,$81,$03,$32,$25,$06,$04,$FE,$90,$29,$03,$8F,$DD,$8A ; BD81: 36 96 AD 81 03 32 25 06 04 FE 90 29 03 8F DD 8A | unclassified
        FCB     $DE,$8C,$18,$CE,$90,$2B,$BD,$EB,$5F,$DD,$8C,$13,$FA,$02,$1C,$CE ; BD91: DE 8C 18 CE 90 2B BD EB 5F DD 8C 13 FA 02 1C CE | unclassified
        FCB     $9C,$B5,$D6,$AD,$58,$3A,$EE,$00,$13,$5F,$20,$03,$FE,$9C,$B3,$DC ; BDA1: 9C B5 D6 AD 58 3A EE 00 13 5F 20 03 FE 9C B3 DC | unclassified
        FCB     $85,$04,$04,$03,$DF,$98,$DC,$98,$7E,$BE,$50,$18,$CE,$00,$91,$F6 ; BDB1: 85 04 04 03 DF 98 DC 98 7E BE 50 18 CE 00 91 F6 | unclassified
        FCB     $90,$2C,$FE,$90,$2D,$BD,$E8,$62,$CE,$9C,$79,$15,$04,$40,$12,$46 ; BDC1: 90 2C FE 90 2D BD E8 62 CE 9C 79 15 04 40 12 46 | unclassified
        FCB     $04,$60,$1F,$06,$04,$53,$DC,$9A,$93,$98,$2B,$4D,$1A,$A3,$6F,$22 ; BDD1: 04 60 1F 06 04 53 DC 9A 93 98 2B 4D 1A A3 6F 22 | unclassified
        FCB     $1B,$12,$7B,$08,$44,$13,$28,$04,$40,$D6,$33,$E1,$71,$24,$3A,$5C ; BDE1: 1B 12 7B 08 44 13 28 04 40 D6 33 E1 71 24 3A 5C | unclassified
        FCB     $5C,$D7,$33,$15,$28,$04,$D6,$3D,$CB,$02,$20,$2B,$12,$28,$04,$1D ; BDF1: 5C D7 33 15 28 04 D6 3D CB 02 20 2B 12 28 04 1D | unclassified
        FCB     $14,$04,$40,$B6,$01,$E1,$4C,$A1,$72,$25,$1F,$14,$28,$04,$D6,$3D ; BE01: 14 04 40 B6 01 E1 4C A1 72 25 1F 14 28 04 D6 3D | unclassified
        FCB     $C0,$04,$12,$1F,$04,$05,$14,$1F,$04,$C0,$04,$D7,$3D,$D6,$3D,$DB ; BE11: C0 04 12 1F 04 05 14 1F 04 C0 04 D7 3D D6 3D DB | unclassified
        FCB     $3C,$7F,$00,$3C,$14,$04,$40,$D7,$3D,$4F,$B7,$01,$E1,$14,$7B,$08 ; BE21: 3C 7F 00 3C 14 04 40 D7 3D 4F B7 01 E1 14 7B 08 | unclassified
        FCB     $DC,$98,$12,$28,$04,$17,$36,$B6,$01,$D3,$BA,$01,$E1,$32,$26,$0D ; BE31: DC 98 12 28 04 17 36 B6 01 D3 BA 01 E1 32 26 0D | unclassified
        FCB     $DE,$9C,$12,$43,$08,$03,$CE,$00,$00,$DF,$9A,$20,$02,$DC,$9A,$DE ; BE41: DE 9C 12 43 08 03 CE 00 00 DF 9A 20 02 DC 9A DE | unclassified
        FCB     $9C,$18,$CE,$90,$2F,$BD,$EB,$5F,$DD,$9C,$12,$43,$01,$3E,$13,$5F ; BE51: 9C 18 CE 90 2F BD EB 5F DD 9C 12 43 01 3E 13 5F | unclassified
        FCB     $50,$02,$20,$38,$DE,$87,$BC,$90,$35,$23,$1D,$DE,$9C,$BC,$90,$37 ; BE61: 50 02 20 38 DE 87 BC 90 35 23 1D DE 9C BC 90 37 | unclassified
        FCB     $24,$1B,$7F,$01,$64,$96,$7D,$4C,$B1,$90,$39,$23,$20,$96,$43,$88 ; BE71: 24 1B 7F 01 64 96 7D 4C B1 90 39 23 20 96 43 88 | unclassified
        FCB     $02,$97,$43,$14,$EC,$08,$20,$14,$7F,$01,$64,$20,$0F,$B6,$01,$64 ; BE81: 02 97 43 14 EC 08 20 14 7F 01 64 20 0F B6 01 64 | unclassified
        FCB     $4C,$B7,$01,$64,$B1,$90,$3A,$25,$03,$14,$43,$01,$4F,$97,$7D,$CE ; BE91: 4C B7 01 64 B1 90 3A 25 03 14 43 01 4F 97 7D CE | unclassified
        FCB     $9C,$79,$13,$46,$04,$03,$7E,$BF,$D0,$1F,$01,$20,$62,$B6,$01,$D3 ; BEA1: 9C 79 13 46 04 03 7E BF D0 1F 01 20 62 B6 01 D3 | unclassified
        FCB     $12,$7A,$10,$17,$13,$23,$20,$57,$D6,$2D,$E1,$39,$24,$51,$5C,$5C ; BEB1: 12 7A 10 17 13 23 20 57 D6 2D E1 39 24 51 5C 5C | unclassified
        FCB     $D7,$2D,$15,$23,$20,$D6,$3D,$CB,$1E,$20,$42,$18,$DE,$98,$1A,$AC ; BEC1: D7 2D 15 23 20 D6 3D CB 1E 20 42 18 DE 98 1A AC | unclassified
        FCB     $34,$24,$3C,$12,$23,$20,$2C,$12,$28,$01,$34,$18,$DE,$87,$1A,$AC ; BED1: 34 24 3C 12 23 20 2C 12 28 01 34 18 DE 87 1A AC | unclassified
        FCB     $36,$23,$2C,$13,$5F,$50,$02,$20,$26,$14,$04,$40,$4C,$A1,$38,$25 ; BEE1: 36 23 2C 13 5F 50 02 20 26 14 04 40 4C A1 38 25 | unclassified
        FCB     $1F,$14,$23,$20,$D6,$3D,$C0,$20,$12,$1A,$20,$05,$14,$1A,$20,$C0 ; BEF1: 1F 14 23 20 D6 3D C0 20 12 1A 20 05 14 1A 20 C0 | unclassified
        FCB     $20,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$14,$04,$40,$D7,$3D,$4F ; BF01: 20 D7 3D D6 3D DB 3C 7F 00 3C 14 04 40 D7 3D 4F | unclassified
        FCB     $B7,$01,$D3,$BD,$BF,$D1,$1F,$06,$08,$4B,$B6,$01,$E0,$18,$DE,$76 ; BF11: B7 01 D3 BD BF D1 1F 06 08 4B B6 01 E0 18 DE 76 | unclassified
        FCB     $1A,$AC,$6C,$25,$12,$13,$28,$08,$3C,$4C,$A1,$6E,$25,$38,$15,$28 ; BF21: 1A AC 6C 25 12 13 28 08 3C 4C A1 6E 25 38 15 28 | unclassified
        FCB     $08,$D6,$3D,$CB,$08,$20,$2C,$12,$28,$08,$21,$12,$23,$02,$26,$13 ; BF31: 08 D6 3D CB 08 20 2C 12 28 08 21 12 23 02 26 13 | unclassified
        FCB     $5F,$50,$02,$20,$20,$4C,$A1,$6E,$25,$1C,$14,$28,$08,$D6,$3D,$C0 ; BF41: 5F 50 02 20 20 4C A1 6E 25 1C 14 28 08 D6 3D C0 | unclassified
        FCB     $08,$12,$1F,$08,$05,$14,$1F,$08,$C0,$08,$D7,$3D,$D6,$3D,$DB,$3C ; BF51: 08 12 1F 08 05 14 1F 08 C0 08 D7 3D D6 3D DB 3C | unclassified
        FCB     $7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$E0,$1F,$06,$01,$5B,$B6,$01,$E3 ; BF61: 7F 00 3C D7 3D 4F B7 01 E0 1F 06 01 5B B6 01 E3 | unclassified
        FCB     $18,$DE,$85,$1A,$AC,$76,$25,$12,$13,$28,$01,$4C,$4C,$A1,$7A,$25 ; BF71: 18 DE 85 1A AC 76 25 12 13 28 01 4C 4C A1 7A 25 | unclassified
        FCB     $48,$15,$28,$01,$D6,$3D,$CB,$01,$20,$3C,$12,$28,$01,$31,$12,$23 ; BF81: 48 15 28 01 D6 3D CB 01 20 3C 12 28 01 31 12 23 | unclassified
        FCB     $20,$36,$12,$28,$04,$32,$18,$DE,$9C,$1A,$AC,$78,$23,$2A,$12,$23 ; BF91: 20 36 12 28 04 32 18 DE 9C 1A AC 78 23 2A 12 23 | unclassified
        FCB     $02,$26,$13,$5F,$50,$02,$20,$20,$4C,$A1,$7A,$25,$1C,$14,$28,$01 ; BFA1: 02 26 13 5F 50 02 20 20 4C A1 7A 25 1C 14 28 01 | unclassified
        FCB     $D6,$3D,$C0,$01,$12,$1F,$01,$05,$14,$1F,$01,$C0,$01,$D7,$3D,$D6 ; BFB1: D6 3D C0 01 12 1F 01 05 14 1F 01 C0 01 D7 3D D6 | unclassified
        FCB     $3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$E3,$14,$7A,$10,$39 ; BFC1: 3D DB 3C 7F 00 3C D7 3D 4F B7 01 E3 14 7A 10 39 | unclassified
        FCB     $B6,$9C,$98,$43,$B4,$9C,$8F,$94,$23,$84,$20,$26,$0D,$B6,$9C,$9D ; BFD1: B6 9C 98 43 B4 9C 8F 94 23 84 20 26 0D B6 9C 9D | unclassified
        FCB     $43,$B4,$9C,$94,$94,$28,$84,$04,$27,$05,$14,$FA,$02,$20,$03,$15 ; BFE1: 43 B4 9C 94 94 28 84 04 27 05 14 FA 02 20 03 15 | unclassified
        FCB     $FA,$02,$39,$B6,$01,$9B,$CE,$F1,$D6,$12,$55,$80,$09,$12,$72,$02 ; BFF1: FA 02 39 B6 01 9B CE F1 D6 12 55 80 09 12 72 02 | unclassified
        FCB     $05,$CE,$F1,$E7,$20,$06,$8B,$0A,$24,$02,$86,$FF,$BD,$EC,$08,$81 ; C001: 05 CE F1 E7 20 06 8B 0A 24 02 86 FF BD EC 08 81 | unclassified
        FCB     $78,$22,$09,$81,$6A,$22,$08,$14,$72,$02,$20,$03,$15,$72,$02,$36 ; C011: 78 22 09 81 6A 22 08 14 72 02 20 03 15 72 02 36 | unclassified
        FCB     $CE,$9C,$79,$B6,$01,$DC,$12,$46,$04,$47,$1F,$05,$40,$3F,$F6,$01 ; C021: CE 9C 79 B6 01 DC 12 46 04 47 1F 05 40 3F F6 01 | unclassified
        FCB     $9B,$E1,$5C,$24,$06,$12,$27,$40,$2B,$20,$12,$13,$27,$40,$2E,$4C ; C031: 9B E1 5C 24 06 12 27 40 2B 20 12 13 27 40 2E 4C | unclassified
        FCB     $A1,$5D,$25,$2A,$15,$27,$40,$D6,$3D,$CB,$40,$20,$1E,$4C,$A1,$5D ; C041: A1 5D 25 2A 15 27 40 D6 3D CB 40 20 1E 4C A1 5D | unclassified
        FCB     $25,$1C,$14,$27,$40,$D6,$3D,$C0,$40,$12,$1E,$40,$05,$14,$1E,$40 ; C051: 25 1C 14 27 40 D6 3D C0 40 12 1E 40 05 14 1E 40 | unclassified
        FCB     $C0,$40,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01 ; C061: C0 40 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 | unclassified
        FCB     $DC,$B6,$01,$DD,$12,$46,$04,$47,$1F,$05,$20,$3F,$F6,$01,$9B,$E1 ; C071: DC B6 01 DD 12 46 04 47 1F 05 20 3F F6 01 9B E1 | unclassified
        FCB     $5F,$23,$06,$12,$27,$20,$2B,$20,$12,$13,$27,$20,$2E,$4C,$A1,$60 ; C081: 5F 23 06 12 27 20 2B 20 12 13 27 20 2E 4C A1 60 | unclassified
        FCB     $25,$2A,$15,$27,$20,$D6,$3D,$CB,$20,$20,$1E,$4C,$A1,$60,$25,$1C ; C091: 25 2A 15 27 20 D6 3D CB 20 20 1E 4C A1 60 25 1C | unclassified
        FCB     $14,$27,$20,$D6,$3D,$C0,$20,$12,$1E,$20,$05,$14,$1E,$20,$C0,$20 ; C0A1: 14 27 20 D6 3D C0 20 12 1E 20 05 14 1E 20 C0 20 | unclassified
        FCB     $D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$DD,$B6 ; C0B1: D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 DD B6 | unclassified
        FCB     $9C,$93,$D6,$27,$85,$40,$27,$04,$C5,$40,$26,$08,$85,$20,$27,$0B ; C0C1: 9C 93 D6 27 85 40 27 04 C5 40 26 08 85 20 27 0B | unclassified
        FCB     $C5,$20,$27,$07,$31,$B6,$9C,$D7,$5F,$20,$09,$32,$DE,$6A,$F6,$90 ; C0D1: C5 20 27 07 31 B6 9C D7 5F 20 09 32 DE 6A F6 90 | unclassified
        FCB     $18,$BD,$EB,$A8,$DD,$6A,$39              ; C0E1: 18 BD EB A8 DD 6A 39 | unclassified
L_C0E8:
        LDAA    $0199                                    ; C0E8: B6 01 99 | ext
        LDX     #$F1D6                                   ; C0EB: CE F1 D6 | imm16
        BRSET   $55,$80,L_C0FB                           ; C0EE: 12 55 80 09 | dirbitrel
        BRSET   $72,$01,L_C0FB                           ; C0F2: 12 72 01 05 | dirbitrel
        LDX     #$F1E7                                   ; C0F6: CE F1 E7 | imm16
        BRA     L_C101                                   ; C0F9: 20 06 | rel
L_C0FB:
        ADDA    #$0A                                     ; C0FB: 8B 0A | imm8
        BCC     L_C101                                   ; C0FD: 24 02 | rel
        LDAA    #$FF                                     ; C0FF: 86 FF | imm8
L_C101:
        JSR     L_EC08                                   ; C101: BD EC 08 | ext
        STAA    $51                                      ; C104: 97 51 | dir
        LDX     #$8574                                   ; C106: CE 85 74 | imm16
        LDAA    $01CF                                    ; C109: B6 01 CF | ext
        BRSET   $46,$04,L_C15A                           ; C10C: 12 46 04 4A | dirbitrel
        BRCLR   $00,X,$40,L_C156                         ; C110: 1F 00 40 42 | ixbitrel
        LDAB    $0199                                    ; C114: F6 01 99 | ext
        CMPB    $8587                                    ; C117: F1 85 87 | ext
        BCC     L_C122                                   ; C11A: 24 06 | rel
        BRSET   $22,$40,L_C14D                           ; C11C: 12 22 40 2D | dirbitrel
        BRA     L_C135                                   ; C120: 20 13 | rel
L_C122:
        BRCLR   $22,$40,L_C156                           ; C122: 13 22 40 30 | dirbitrel
        INCA                                             ; C126: 4C | inh
        CMPA    $8588                                    ; C127: B1 85 88 | ext
        BCS     L_C157                                   ; C12A: 25 2B | rel
        BCLR    $22,$40                                  ; C12C: 15 22 40 | dirbit
        LDAB    $3D                                      ; C12F: D6 3D | dir
        ADDB    #$40                                     ; C131: CB 40 | imm8
        BRA     L_C154                                   ; C133: 20 1F | rel
L_C135:
        INCA                                             ; C135: 4C | inh
        CMPA    $8588                                    ; C136: B1 85 88 | ext
        BCS     L_C157                                   ; C139: 25 1C | rel
        BSET    $22,$40                                  ; C13B: 14 22 40 | dirbit
        LDAB    $3D                                      ; C13E: D6 3D | dir
        SUBB    #$40                                     ; C140: C0 40 | imm8
        BRSET   $19,$40,L_C14B                           ; C142: 12 19 40 05 | dirbitrel
        BSET    $19,$40                                  ; C146: 14 19 40 | dirbit
        SUBB    #$40                                     ; C149: C0 40 | imm8
L_C14B:
        STAB    $3D                                      ; C14B: D7 3D | dir
L_C14D:
        LDAB    $3D                                      ; C14D: D6 3D | dir
        ADDB    $3C                                      ; C14F: DB 3C | dir
        CLR     >$003C                                   ; C151: 7F 00 3C | ext
L_C154:
        STAB    $3D                                      ; C154: D7 3D | dir
L_C156:
        CLRA                                             ; C156: 4F | inh
L_C157:
        STAA    $01CF                                    ; C157: B7 01 CF | ext
L_C15A:
        LDAA    $01D0                                    ; C15A: B6 01 D0 | ext
        BRSET   $46,$04,L_C1AB                           ; C15D: 12 46 04 4A | dirbitrel
        BRCLR   $00,X,$20,L_C1A7                         ; C161: 1F 00 20 42 | ixbitrel
        LDAB    $0199                                    ; C165: F6 01 99 | ext
        CMPB    $8589                                    ; C168: F1 85 89 | ext
        BLS     L_C173                                   ; C16B: 23 06 | rel
        BRSET   $22,$20,L_C19E                           ; C16D: 12 22 20 2D | dirbitrel
        BRA     L_C186                                   ; C171: 20 13 | rel
L_C173:
        BRCLR   $22,$20,L_C1A7                           ; C173: 13 22 20 30 | dirbitrel
        INCA                                             ; C177: 4C | inh
        CMPA    $858A                                    ; C178: B1 85 8A | ext
        BCS     L_C1A8                                   ; C17B: 25 2B | rel
        BCLR    $22,$20                                  ; C17D: 15 22 20 | dirbit
        LDAB    $3D                                      ; C180: D6 3D | dir
        ADDB    #$20                                     ; C182: CB 20 | imm8
        BRA     L_C1A5                                   ; C184: 20 1F | rel
L_C186:
        INCA                                             ; C186: 4C | inh
        CMPA    $858A                                    ; C187: B1 85 8A | ext
        BCS     L_C1A8                                   ; C18A: 25 1C | rel
        BSET    $22,$20                                  ; C18C: 14 22 20 | dirbit
        LDAB    $3D                                      ; C18F: D6 3D | dir
        SUBB    #$20                                     ; C191: C0 20 | imm8
        BRSET   $19,$20,L_C19C                           ; C193: 12 19 20 05 | dirbitrel
        BSET    $19,$20                                  ; C197: 14 19 20 | dirbit
        SUBB    #$20                                     ; C19A: C0 20 | imm8
L_C19C:
        STAB    $3D                                      ; C19C: D7 3D | dir
L_C19E:
        LDAB    $3D                                      ; C19E: D6 3D | dir
        ADDB    $3C                                      ; C1A0: DB 3C | dir
        CLR     >$003C                                   ; C1A2: 7F 00 3C | ext
L_C1A5:
        STAB    $3D                                      ; C1A5: D7 3D | dir
L_C1A7:
        CLRA                                             ; C1A7: 4F | inh
L_C1A8:
        STAA    $01D0                                    ; C1A8: B7 01 D0 | ext
L_C1AB:
        BCLR    $EA,$08                                  ; C1AB: 15 EA 08 | dirbit
        LDAA    $9C8E                                    ; C1AE: B6 9C 8E | ext
        LDAB    $22                                      ; C1B1: D6 22 | dir
        BITA    #$40                                     ; C1B3: 85 40 | imm8
        BEQ     L_C1BB                                   ; C1B5: 27 04 | rel
        BITB    #$40                                     ; C1B7: C5 40 | imm8
        BNE     L_C1C3                                   ; C1B9: 26 08 | rel
L_C1BB:
        BITA    #$20                                     ; C1BB: 85 20 | imm8
        BEQ     L_C1D4                                   ; C1BD: 27 15 | rel
        BITB    #$20                                     ; C1BF: C5 20 | imm8
        BEQ     L_C1D4                                   ; C1C1: 27 11 | rel
L_C1C3:
        LDAA    $9CA3                                    ; C1C3: B6 9C A3 | ext
        CLRB                                             ; C1C6: 5F | inh
        STD     $60                                      ; C1C7: DD 60 | dir
        LDAA    $858B                                    ; C1C9: B6 85 8B | ext
        STAA    $0249                                    ; C1CC: B7 02 49 | ext
        BSET    $EA,$08                                  ; C1CF: 14 EA 08 | dirbit
        BRA     L_C1E3                                   ; C1D2: 20 0F | rel
L_C1D4:
        LDAA    $51                                      ; C1D4: 96 51 | dir
        STAA    $0249                                    ; C1D6: B7 02 49 | ext
        LDX     $60                                      ; C1D9: DE 60 | dir
        LDAB    $9019                                    ; C1DB: F6 90 19 | ext
        JSR     L_EBA8                                   ; C1DE: BD EB A8 | ext
        STD     $60                                      ; C1E1: DD 60 | dir
L_C1E3:
        LDAA    $51                                      ; C1E3: 96 51 | dir
        CMPA    #$78                                     ; C1E5: 81 78 | imm8
        BHI     L_C1F2                                   ; C1E7: 22 09 | rel
        CMPA    #$6A                                     ; C1E9: 81 6A | imm8
        BHI     L_C1F5                                   ; C1EB: 22 08 | rel
        BSET    $72,$01                                  ; C1ED: 14 72 01 | dirbit
        BRA     L_C1F5                                   ; C1F0: 20 03 | rel
L_C1F2:
        BCLR    $72,$01                                  ; C1F2: 15 72 01 | dirbit
L_C1F5:
        BCLR    $55,$80                                  ; C1F5: 15 55 80 | dirbit
        LDAA    $0249                                    ; C1F8: B6 02 49 | ext
        SUBA    #$10                                     ; C1FB: 80 10 | imm8
        BCC     L_C202                                   ; C1FD: 24 03 | rel
        CLRA                                             ; C1FF: 4F | inh
        BRA     L_C208                                   ; C200: 20 06 | rel
L_C202:
        CMPA    #$C0                                     ; C202: 81 C0 | imm8
        BLS     L_C208                                   ; C204: 23 02 | rel
        LDAA    #$C0                                     ; C206: 86 C0 | imm8
L_C208:
        STAA    $52                                      ; C208: 97 52 | dir
        RTS                                              ; C20A: 39 | inh
        FCB     $96,$6A,$C6,$08,$3D,$83,$00,$01,$2D,$05,$B1,$01,$4B,$2C,$08,$C3 ; C20B: 96 6A C6 08 3D 83 00 01 2D 05 B1 01 4B 2C 08 C3 | unclassified
        FCB     $00,$11,$B1,$01,$4B,$2C,$03,$B7,$01,$4B,$F6,$01,$4B,$CE,$C2,$37 ; C21B: 00 11 B1 01 4B 2C 03 B7 01 4B F6 01 4B CE C2 37 | unclassified
        FCB     $3A,$A6,$00,$B7,$01,$4C,$A6,$08,$B7,$01,$4D,$39,$8C,$80,$78,$74 ; C22B: 3A A6 00 B7 01 4C A6 08 B7 01 4D 39 8C 80 78 74 | unclassified
        FCB     $6C,$68,$68,$68,$53,$47,$3E,$38,$30,$2A,$26,$22,$DC,$78,$DE,$87 ; C23B: 6C 68 68 68 53 47 3E 38 30 2A 26 22 DC 78 DE 87 | unclassified
        FCB     $04,$04,$26,$01,$8F,$03,$DF,$A7,$DC,$87,$DE,$9C,$04,$04,$26,$01 ; C24B: 04 04 26 01 8F 03 DF A7 DC 87 DE 9C 04 04 26 01 | unclassified
        FCB     $8F,$03,$DF,$A5,$15,$EC,$02,$B6,$90,$0A,$84,$01,$26,$0F,$96,$AD ; C25B: 8F 03 DF A5 15 EC 02 B6 90 0A 84 01 26 0F 96 AD | unclassified
        FCB     $81,$03,$25,$09,$DE,$A7,$12,$CB,$40,$03,$14,$EC,$02,$DF,$A3,$DC ; C26B: 81 03 25 09 DE A7 12 CB 40 03 14 EC 02 DF A3 DC | unclassified
        FCB     $76,$93,$8A,$46,$49,$28,$07,$CC,$7F,$FF,$C9,$00,$89,$00,$DE,$CF ; C27B: 76 93 8A 46 49 28 07 CC 7F FF C9 00 89 00 DE CF | unclassified
        FCB     $18,$CE,$90,$1A,$BD,$EB,$82,$DD,$CF,$2A,$04,$40,$50,$82,$00,$DD ; C28B: 18 CE 90 1A BD EB 82 DD CF 2A 04 40 50 82 00 DD | unclassified
        FCB     $D1,$96,$5A,$F6,$90,$33,$85,$20,$27,$03,$F6,$90,$34,$84,$DF,$D1 ; C29B: D1 96 5A F6 90 33 85 20 27 03 F6 90 34 84 DF D1 | unclassified
        FCB     $62,$24,$02,$8A,$20,$97,$5A,$96,$62,$80,$80,$BB,$01,$03,$28,$04 ; C2AB: 62 24 02 8A 20 97 5A 96 62 80 80 BB 01 03 28 04 | unclassified
        FCB     $86,$7F,$89,$00,$8B,$80,$97,$68,$DC,$9C,$FE,$90,$30,$03,$8F,$80 ; C2BB: 86 7F 89 00 8B 80 97 68 DC 9C FE 90 30 03 8F 80 | unclassified
        FCB     $80,$BB,$01,$04,$28,$07,$CC,$7F,$FF,$C9,$00,$89,$00,$8B,$80,$C3 ; C2CB: 80 BB 01 04 28 07 CC 7F FF C9 00 89 00 8B 80 C3 | unclassified
        FCB     $00,$80,$24,$03,$CC,$FF,$FF,$FD,$01,$62,$DE,$9E,$18,$CE,$90,$32 ; C2DB: 00 80 24 03 CC FF FF FD 01 62 DE 9E 18 CE 90 32 | unclassified
        FCB     $BD,$EB,$5F,$DD,$9E,$CE,$90,$16,$BD,$E8,$F7,$97,$A2,$8F,$DC,$9E ; C2EB: BD EB 5F DD 9E CE 90 16 BD E8 F7 97 A2 8F DC 9E | unclassified
        FCB     $83,$00,$80,$04,$03,$8F,$C3,$00,$80,$82,$00,$97,$A0,$96,$A1,$90 ; C2FB: 83 00 80 04 03 8F C3 00 80 82 00 97 A0 96 A1 90 | unclassified
        FCB     $9E,$24,$05,$15,$EC,$04,$20,$27,$12,$EC,$04,$23,$12,$24,$02,$1F ; C30B: 9E 24 05 15 EC 04 20 27 12 EC 04 23 12 24 02 1F | unclassified
        FCB     $12,$24,$01,$1B,$13,$5A,$80,$17,$B1,$90,$20,$23,$16,$96,$0A,$BB ; C31B: 12 24 01 1B 13 5A 80 17 B1 90 20 23 16 96 0A BB | unclassified
        FCB     $90,$1F,$B1,$90,$0D,$23,$03,$B6,$90,$0D,$97,$0A,$14,$EC,$04,$96 ; C32B: 90 1F B1 90 0D 23 03 B6 90 0D 97 0A 14 EC 04 96 | unclassified
        FCB     $9E,$97,$A1,$B6,$9A,$8A,$12,$CB,$04,$03,$B6,$9A,$89,$15,$CB,$04 ; C33B: 9E 97 A1 B6 9A 8A 12 CB 04 03 B6 9A 89 15 CB 04 | unclassified
        FCB     $91,$6A,$24,$03,$14,$CB,$04,$CE,$9C,$79,$B6,$01,$E5,$12,$46,$04 ; C34B: 91 6A 24 03 14 CB 04 CE 9C 79 B6 01 E5 12 46 04 | unclassified
        FCB     $44,$1F,$07,$08,$3C,$13,$CB,$04,$06,$12,$29,$08,$2B,$20,$12,$13 ; C35B: 44 1F 07 08 3C 13 CB 04 06 12 29 08 2B 20 12 13 | unclassified
        FCB     $29,$08,$2E,$4C,$A1,$81,$25,$2A,$15,$29,$08,$D6,$3D,$CB,$08,$20 ; C36B: 29 08 2E 4C A1 81 25 2A 15 29 08 D6 3D CB 08 20 | unclassified
        FCB     $1E,$4C,$A1,$81,$25,$1C,$14,$29,$08,$D6,$3D,$C0,$08,$12,$20,$08 ; C37B: 1E 4C A1 81 25 1C 14 29 08 D6 3D C0 08 12 20 08 | unclassified
        FCB     $05,$14,$20,$08,$C0,$08,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7 ; C38B: 05 14 20 08 C0 08 D7 3D D6 3D DB 3C 7F 00 3C D7 | unclassified
        FCB     $3D,$4F,$B7,$01,$E5,$39,$18,$CE,$9C,$79,$C6,$09,$18,$A6,$26,$18 ; C39B: 3D 4F B7 01 E5 39 18 CE 9C 79 C6 09 18 A6 26 18 | unclassified
        FCB     $A4,$1D,$CE,$00,$21,$3A,$A4,$00,$CE,$C3,$C8,$3A,$A4,$00,$26,$0A ; C3AB: A4 1D CE 00 21 3A A4 00 CE C3 C8 3A A4 00 26 0A | unclassified
        FCB     $18,$09,$5A,$26,$E7,$15,$FA,$08,$20,$03,$14,$FA,$08,$39,$01,$A2 ; C3BB: 18 09 5A 26 E7 15 FA 08 20 03 14 FA 08 39 01 A2 | unclassified
        FCB     $00,$80,$00,$00,$39,$87,$44,$BD,$C3,$DC,$BD,$C4,$02,$BD,$C5,$FC ; C3CB: 00 80 00 00 39 87 44 BD C3 DC BD C4 02 BD C5 FC | unclassified
        FCB     $39,$DC,$78,$26,$1B,$DC,$9C,$26,$17,$DC,$8C,$26,$13,$13,$43,$80 ; C3DB: 39 DC 78 26 1B DC 9C 26 17 DC 8C 26 13 13 43 80 | unclassified
        FCB     $15,$7C,$00,$B3,$B6,$90,$1B,$91,$B3,$24,$0B,$15,$43,$80,$20,$06 ; C3EB: 15 7C 00 B3 B6 90 1B 91 B3 24 0B 15 43 80 20 06 | unclassified
        FCB     $7F,$00,$B3,$14,$43,$80,$39,$4F,$13,$5A,$04,$3B,$12,$5F,$02,$32 ; C3FB: 7F 00 B3 14 43 80 39 4F 13 5A 04 3B 12 5F 02 32 | unclassified
        FCB     $D6,$AC,$12,$5F,$04,$1A,$C1,$03,$26,$0B,$B6,$90,$47,$91,$9E,$24 ; C40B: D6 AC 12 5F 04 1A C1 03 26 0B B6 90 47 91 9E 24 | unclassified
        FCB     $1D,$C6,$03,$20,$1F,$C1,$02,$26,$07,$B6,$90,$46,$91,$9E,$23,$F1 ; C41B: 1D C6 03 20 1F C1 02 26 07 B6 90 46 91 9E 23 F1 | unclassified
        FCB     $B6,$90,$44,$C1,$02,$26,$03,$B6,$90,$45,$91,$9E,$24,$04,$C6,$02 ; C42B: B6 90 44 C1 02 26 03 B6 90 45 91 9E 24 04 C6 02 | unclassified
        FCB     $20,$02,$C6,$01,$7E,$C4,$D2,$D6,$AF,$C1,$03,$24,$42,$CE,$01,$06 ; C43B: 20 02 C6 01 7E C4 D2 D6 AF C1 03 24 42 CE 01 06 | unclassified
        FCB     $3A,$A6,$00,$26,$35,$13,$5A,$20,$0D,$CE,$90,$48,$13,$CB,$04,$03 ; C44B: 3A A6 00 26 35 13 5A 20 0D CE 90 48 13 CB 04 03 | unclassified
        FCB     $CE,$90,$4E,$3A,$A6,$00,$CE,$C5,$E4,$13,$5A,$02,$02,$CB,$03,$58 ; C45B: CE 90 4E 3A A6 00 CE C5 E4 13 5A 02 02 CB 03 58 | unclassified
        FCB     $3A,$EE,$00,$12,$5A,$20,$05,$96,$68,$BD,$EC,$08,$D6,$A2,$3D,$05 ; C46B: 3A EE 00 12 5A 20 05 96 68 BD EC 08 D6 A2 3D 05 | unclassified
        FCB     $24,$02,$86,$FF,$A1,$00,$24,$02,$A6,$00,$5F,$91,$9E,$25,$46,$D6 ; C47B: 24 02 86 FF A1 00 24 02 A6 00 5F 91 9E 25 46 D6 | unclassified
        FCB     $AF,$5A,$2B,$45,$CE,$01,$09,$3A,$A6,$00,$26,$35,$13,$5A,$20,$0D ; C48B: AF 5A 2B 45 CE 01 09 3A A6 00 26 35 13 5A 20 0D | unclassified
        FCB     $CE,$90,$4B,$13,$CB,$04,$03,$CE,$90,$51,$3A,$A6,$00,$CE,$C5,$F0 ; C49B: CE 90 4B 13 CB 04 03 CE 90 51 3A A6 00 CE C5 F0 | unclassified
        FCB     $13,$5A,$02,$02,$CB,$03,$58,$3A,$EE,$00,$12,$5A,$20,$05,$96,$68 ; C4AB: 13 5A 02 02 CB 03 58 3A EE 00 12 5A 20 05 96 68 | unclassified
        FCB     $BD,$EC,$08,$D6,$A2,$3D,$05,$24,$02,$86,$FF,$A1,$00,$24,$02,$A6 ; C4BB: BD EC 08 D6 A2 3D 05 24 02 86 FF A1 00 24 02 A6 | unclassified
        FCB     $00,$C6,$FF,$91,$9E,$D9,$AF,$D7,$AF,$36,$B6,$02,$26,$27,$04,$4A ; C4CB: 00 C6 FF 91 9E D9 AF D7 AF 36 B6 02 26 27 04 4A | unclassified
        FCB     $B7,$02,$26,$CE,$9C,$8E,$4F,$12,$FA,$04,$4E,$13,$5F,$03,$4A,$B6 ; C4DB: B7 02 26 CE 9C 8E 4F 12 FA 04 4E 13 5F 03 4A B6 | unclassified
        FCB     $01,$07,$26,$03,$B6,$90,$42,$C6,$02,$D1,$AC,$22,$08,$B6,$01,$0A ; C4EB: 01 07 26 03 B6 90 42 C6 02 D1 AC 22 08 B6 01 0A | unclassified
        FCB     $26,$03,$B6,$90,$43,$91,$9E,$25,$2E,$D1,$AF,$22,$03,$5A,$D7,$AF ; C4FB: 26 03 B6 90 43 91 9E 25 2E D1 AF 22 03 5A D7 AF | unclassified
        FCB     $4F,$13,$5F,$01,$24,$B6,$01,$06,$26,$03,$B6,$90,$3F,$5F,$D1,$AC ; C50B: 4F 13 5F 01 24 B6 01 06 26 03 B6 90 3F 5F D1 AC | unclassified
        FCB     $27,$08,$B6,$01,$09,$26,$03,$B6,$90,$40,$91,$9E,$C9,$00,$26,$07 ; C51B: 27 08 B6 01 09 26 03 B6 90 40 91 9E C9 00 26 07 | unclassified
        FCB     $B6,$90,$41,$B7,$02,$26,$4F,$D7,$AF,$D6,$AF,$D7,$B0,$13,$CB,$01 ; C52B: B6 90 41 B7 02 26 4F D7 AF D6 AF D7 B0 13 CB 01 | unclassified
        FCB     $08,$C6,$02,$D1,$AF,$24,$02,$D7,$AF,$12,$FA,$08,$20,$1F,$04,$08 ; C53B: 08 C6 02 D1 AF 24 02 D7 AF 12 FA 08 20 1F 04 08 | unclassified
        FCB     $04,$12,$26,$08,$18,$1F,$08,$20,$04,$12,$2A,$20,$10,$1F,$08,$10 ; C54B: 04 12 26 08 18 1F 08 20 04 12 2A 20 10 1F 08 10 | unclassified
        FCB     $04,$12,$2A,$10,$08,$1F,$07,$04,$08,$13,$29,$04,$04,$C6,$01,$D7 ; C55B: 04 12 2A 10 08 1F 07 04 08 13 29 04 04 C6 01 D7 | unclassified
        FCB     $AF,$F6,$01,$05,$27,$0F,$5A,$C1,$03,$23,$06,$C6,$04,$F7,$01,$05 ; C56B: AF F6 01 05 27 0F 5A C1 03 23 06 C6 04 F7 01 05 | unclassified
        FCB     $5A,$D7,$AF,$86,$FF,$33,$11,$24,$01,$17,$D6,$AF,$D1,$AC,$27,$51 ; C57B: 5A D7 AF 86 FF 33 11 24 01 17 D6 AF D1 AC 27 51 | unclassified
        FCB     $25,$2F,$1F,$07,$80,$04,$12,$29,$80,$04,$13,$FA,$02,$0C,$36,$96 ; C58B: 25 2F 1F 07 80 04 12 29 80 04 13 FA 02 0C 36 96 | unclassified
        FCB     $AC,$81,$00,$32,$27,$02,$20,$39,$C6,$01,$1F,$01,$02,$08,$1E,$0A ; C59B: AC 81 00 32 27 02 20 39 C6 01 1F 01 02 08 1E 0A | unclassified
        FCB     $02,$04,$12,$23,$02,$04,$12,$5F,$01,$22,$7D,$02,$26,$26,$22,$20 ; C5AB: 02 04 12 23 02 04 12 5F 01 22 7D 02 26 26 22 20 | unclassified
        FCB     $1B,$1F,$07,$80,$04,$12,$29,$80,$04,$13,$FA,$02,$06,$C1,$00,$26 ; C5BB: 1B 1F 07 80 04 12 29 80 04 13 FA 02 06 C1 00 26 | unclassified
        FCB     $02,$C6,$01,$36,$96,$F8,$B1,$90,$3E,$32,$25,$05,$D7,$B1,$B7,$02 ; C5CB: 02 C6 01 36 96 F8 B1 90 3E 32 25 05 D7 B1 B7 02 | unclassified
        FCB     $27,$96,$B1,$BD,$E8,$4C,$97,$B2,$39,$90,$54,$90,$65,$90,$76,$90 ; C5DB: 27 96 B1 BD E8 4C 97 B2 39 90 54 90 65 90 76 90 | unclassified
        FCB     $BA,$90,$CB,$90,$DC,$90,$87,$90,$98,$90,$A9,$90,$ED,$90,$FE,$91 ; C5EB: BA 90 CB 90 DC 90 87 90 98 90 A9 90 ED 90 FE 91 | unclassified
        FCB     $0F,$D6,$B7,$5C,$27,$02,$D7,$B7,$D6,$B1,$D1,$AC,$27,$31,$15,$E4 ; C5FB: 0F D6 B7 5C 27 02 D7 B7 D6 B1 D1 AC 27 31 15 E4 | unclassified
        FCB     $08,$96,$5E,$26,$03,$14,$E4,$08,$96,$B7,$B7,$02,$28,$4F,$97,$B6 ; C60B: 08 96 5E 26 03 14 E4 08 96 B7 B7 02 28 4F 97 B6 | unclassified
        FCB     $97,$B7,$97,$BE,$97,$E6,$86,$7F,$97,$BC,$97,$BD,$96,$59,$43,$84 ; C61B: 97 B7 97 BE 97 E6 86 7F 97 BC 97 BD 96 59 43 84 | unclassified
        FCB     $01,$97,$E7,$96,$68,$97,$8E,$96,$AC,$97,$A9,$96,$AD,$97,$AA,$96 ; C62B: 01 97 E7 96 68 97 8E 96 AC 97 A9 96 AD 97 AA 96 | unclassified
        FCB     $5A,$97,$59,$D1,$A9,$26,$04,$12,$BE,$FF,$70,$23,$02,$D6,$A9,$96 ; C63B: 5A 97 59 D1 A9 26 04 12 BE FF 70 23 02 D6 A9 96 | unclassified
        FCB     $B7,$90,$B6,$97,$B8,$CE,$91,$27,$3A,$3A,$DC,$A3,$37,$D6,$B1,$D1 ; C64B: B7 90 B6 97 B8 CE 91 27 3A 3A DC A3 37 D6 B1 D1 | unclassified
        FCB     $A9,$33,$23,$30,$13,$EC,$02,$08,$14,$EC,$10,$BD,$CA,$2F,$20,$14 ; C65B: A9 33 23 30 13 EC 02 08 14 EC 10 BD CA 2F 20 14 | unclassified
        FCB     $1A,$A3,$00,$25,$06,$96,$B7,$97,$B6,$20,$04,$A3,$06,$25,$05,$BD ; C66B: 1A A3 00 25 06 96 B7 97 B6 20 04 A3 06 25 05 BD | unclassified
        FCB     $CA,$2F,$20,$37,$BD,$CA,$B2,$BD,$E7,$7B,$D6,$B1,$D7,$A9,$96,$B2 ; C67B: CA 2F 20 37 BD CA B2 BD E7 7B D6 B1 D7 A9 96 B2 | unclassified
        FCB     $97,$AA,$20,$24,$1A,$A3,$06,$24,$06,$96,$B7,$97,$B6,$20,$1C,$A3 ; C68B: 97 AA 20 24 1A A3 06 24 06 96 B7 97 B6 20 1C A3 | unclassified
        FCB     $00,$25,$18,$96,$BE,$26,$14,$18,$CE,$01,$33,$D6,$B1,$18,$3A,$96 ; C69B: 00 25 18 96 BE 26 14 18 CE 01 33 D6 B1 18 3A 96 | unclassified
        FCB     $B7,$90,$B6,$97,$B8,$18,$A7,$00,$14,$BE,$FF,$B6,$01,$16,$27,$03 ; C6AB: B7 90 B6 97 B8 18 A7 00 14 BE FF B6 01 16 27 03 | unclassified
        FCB     $7E,$C9,$AD,$12,$5F,$20,$06,$D6,$9E,$13,$5A,$04,$01,$5F,$58,$25 ; C6BB: 7E C9 AD 12 5F 20 06 D6 9E 13 5A 04 01 5F 58 25 | unclassified
        FCB     $0C,$CE,$93,$B7,$13,$5A,$02,$0F,$CE,$95,$FF,$20,$0A,$CE,$94,$DB ; C6CB: 0C CE 93 B7 13 5A 02 0F CE 95 FF 20 0A CE 94 DB | unclassified
        FCB     $13,$5A,$02,$03,$CE,$97,$23,$96,$68,$BD,$EC,$25,$80,$80,$36,$D6 ; C6DB: 13 5A 02 03 CE 97 23 96 68 BD EC 25 80 80 36 D6 | unclassified
        FCB     $B1,$27,$27,$CE,$01,$1C,$3A,$A6,$00,$26,$16,$13,$5A,$02,$02,$CB ; C6EB: B1 27 27 CE 01 1C 3A A6 00 26 16 13 5A 02 02 CB | unclassified
        FCB     $04,$CE,$C9,$B0,$58,$3A,$EE,$00,$27,$10,$96,$68,$BD,$EC,$08,$80 ; C6FB: 04 CE C9 B0 58 3A EE 00 27 10 96 68 BD EC 08 80 | unclassified
        FCB     $80,$33,$1B,$28,$04,$86,$7F,$89,$00,$36,$BD,$C9,$CE,$33,$1B,$28 ; C70B: 80 33 1B 28 04 86 7F 89 00 36 BD C9 CE 33 1B 28 | unclassified
        FCB     $04,$86,$7F,$89,$00,$36,$CE,$C9,$C6,$D6,$B1,$58,$3A,$EE,$00,$26 ; C71B: 04 86 7F 89 00 36 CE C9 C6 D6 B1 58 3A EE 00 26 | unclassified
        FCB     $04,$32,$7E,$C7,$AF,$3C,$96,$6A,$C6,$A0,$3D,$36,$3C,$3C,$3C,$86 ; C72B: 04 32 7E C7 AF 3C 96 6A C6 A0 3D 36 3C 3C 3C 86 | unclassified
        FCB     $00,$D6,$68,$F1,$91,$51,$23,$5A,$86,$30,$F1,$91,$54,$24,$53,$86 ; C73B: 00 D6 68 F1 91 51 23 5A 86 30 F1 91 54 24 53 86 | unclassified
        FCB     $10,$CE,$91,$52,$E1,$00,$25,$05,$08,$8B,$10,$20,$F7,$18,$30,$18 ; C74B: 10 CE 91 52 E1 00 25 05 08 8B 10 20 F7 18 30 18 | unclassified
        FCB     $E7,$05,$18,$A7,$04,$A6,$00,$09,$E6,$00,$10,$18,$A7,$03,$18,$E6 ; C75B: E7 05 18 A7 04 A6 00 09 E6 00 10 18 A7 03 18 E6 | unclassified
        FCB     $04,$3D,$18,$ED,$01,$18,$E6,$05,$86,$10,$3D,$18,$ED,$04,$A6,$01 ; C76B: 04 3D 18 ED 01 18 E6 05 86 10 3D 18 ED 04 A6 01 | unclassified
        FCB     $C6,$10,$3D,$43,$53,$C3,$00,$01,$18,$E3,$01,$18,$E3,$04,$18,$A7 ; C77B: C6 10 3D 43 53 C3 00 01 18 E3 01 18 E3 04 18 A7 | unclassified
        FCB     $04,$4F,$18,$A7,$02,$CD,$EE,$02,$18,$A6,$04,$02,$CD,$EF,$00,$18 ; C78B: 04 4F 18 A7 02 CD EE 02 18 A6 04 02 CD EF 00 18 | unclassified
        FCB     $A6,$01,$38,$38,$38,$33,$38,$BD,$EC,$25,$80,$80,$33,$1B,$28,$04 ; C79B: A6 01 38 38 38 33 38 BD EC 25 80 80 33 1B 28 04 | unclassified
        FCB     $86,$7F,$89,$00,$36,$BD,$CB,$AA,$33,$1B,$28,$04,$86,$7F,$89,$00 ; C7AB: 86 7F 89 00 36 BD CB AA 33 1B 28 04 86 7F 89 00 | unclassified
        FCB     $8B,$80,$D6,$B2,$36,$96,$90,$27,$01,$4A,$DE,$A3,$D1,$AC,$23,$2F ; C7BB: 8B 80 D6 B2 36 96 90 27 01 4A DE A3 D1 AC 23 2F | unclassified
        FCB     $C1,$02,$26,$0D,$BC,$91,$2D,$23,$26,$B6,$91,$22,$F6,$91,$21,$20 ; C7CB: C1 02 26 0D BC 91 2D 23 26 B6 91 22 F6 91 21 20 | unclassified
        FCB     $1C,$C1,$03,$26,$1A,$BC,$91,$2D,$23,$08,$B6,$91,$24,$F6,$91,$23 ; C7DB: 1C C1 03 26 1A BC 91 2D 23 08 B6 91 24 F6 91 23 | unclassified
        FCB     $20,$0B,$BC,$91,$2F,$23,$08,$B6,$91,$26,$F6,$91,$25,$D7,$8F,$97 ; C7EB: 20 0B BC 91 2F 23 08 B6 91 26 F6 91 25 D7 8F 97 | unclassified
        FCB     $90,$32,$27,$05,$90,$8F,$24,$01,$4F,$80,$80,$D6,$B1,$D1,$A9,$24 ; C7FB: 90 32 27 05 90 8F 24 01 4F 80 80 D6 B1 D1 A9 24 | unclassified
        FCB     $2B,$D6,$B7,$F1,$91,$38,$25,$08,$D6,$B1,$D7,$A9,$D6,$B2,$D7,$AA ; C80B: 2B D6 B7 F1 91 38 25 08 D6 B1 D7 A9 D6 B2 D7 AA | unclassified
        FCB     $D6,$B1,$D1,$AA,$24,$16,$CE,$C9,$C0,$58,$3A,$EE,$00,$16,$96,$9E ; C81B: D6 B1 D1 AA 24 16 CE C9 C0 58 3A EE 00 16 96 9E | unclassified
        FCB     $BD,$EB,$EB,$80,$80,$1B,$28,$04,$86,$7F,$89,$00,$8B,$80,$36,$CE ; C82B: BD EB EB 80 80 1B 28 04 86 7F 89 00 8B 80 36 CE | unclassified
        FCB     $91,$78,$96,$68,$BD,$EC,$08,$36,$30,$BD,$E8,$F7,$31,$C3,$00,$80 ; C83B: 91 78 96 68 BD EC 08 36 30 BD E8 F7 31 C3 00 80 | unclassified
        FCB     $33,$3D,$05,$24,$02,$86,$FF,$12,$5A,$10,$0E,$16,$96,$78,$CE,$91 ; C84B: 33 3D 05 24 02 86 FF 12 5A 10 0E 16 96 78 CE 91 | unclassified
        FCB     $67,$BD,$EC,$08,$10,$23,$01,$4F,$40,$B7,$01,$3F,$D6,$AD,$D1,$AE ; C85B: 67 BD EC 08 10 23 01 4F 40 B7 01 3F D6 AD D1 AE | unclassified
        FCB     $27,$0F,$7F,$00,$CC,$DE,$D3,$BC,$91,$4F,$2D,$0E,$F6,$91,$4E,$D7 ; C86B: 27 0F 7F 00 CC DE D3 BC 91 4F 2D 0E F6 91 4E D7 | unclassified
        FCB     $CC,$D6,$CC,$27,$05,$5A,$D7,$CC,$20,$38,$13,$FA,$04,$05,$CE,$91 ; C87B: CC D6 CC 27 05 5A D7 CC 20 38 13 FA 04 05 CE 91 | unclassified
        FCB     $9A,$20,$22,$D6,$AD,$C1,$03,$27,$29,$13,$5F,$07,$25,$CE,$91,$AB ; C88B: 9A 20 22 D6 AD C1 03 27 29 13 5F 07 25 CE 91 AB | unclassified
        FCB     $C1,$02,$27,$11,$13,$5F,$03,$1A,$CE,$91,$9A,$5D,$26,$07,$13,$5F ; C89B: C1 02 27 11 13 5F 03 1A CE 91 9A 5D 26 07 13 5F | unclassified
        FCB     $01,$10,$CE,$91,$89,$16,$96,$9E,$BD,$EC,$08,$B7,$01,$40,$11,$24 ; C8AB: 01 10 CE 91 89 16 96 9E BD EC 08 B7 01 40 11 24 | unclassified
        FCB     $01,$17,$DE,$CF,$DF,$D3,$D6,$9E,$13,$5F,$50,$13,$F1,$91,$33,$25 ; C8BB: 01 17 DE CF DF D3 D6 9E 13 5F 50 13 F1 91 33 25 | unclassified
        FCB     $03,$7E,$C9,$61,$15,$E4,$02,$CE,$91,$BC,$F6,$91,$35,$20,$2E,$F1 ; C8CB: 03 7E C9 61 15 E4 02 CE 91 BC F6 91 35 20 2E F1 | unclassified
        FCB     $91,$34,$24,$ED,$13,$5F,$0F,$06,$13,$5D,$0F,$0C,$20,$04,$13,$5D ; C8DB: 91 34 24 ED 13 5F 0F 06 13 5D 0F 0C 20 04 13 5D | unclassified
        FCB     $20,$06,$13,$E4,$02,$73,$20,$5E,$14,$E4,$02,$12,$5F,$20,$08,$CE ; C8EB: 20 06 13 E4 02 73 20 5E 14 E4 02 12 5F 20 08 CE | unclassified
        FCB     $91,$BC,$F6,$91,$36,$20,$06,$CE,$92,$47,$F6,$91,$37,$F7,$01,$3E ; C8FB: 91 BC F6 91 36 20 06 CE 92 47 F6 91 37 F7 01 3E | unclassified
        FCB     $36,$DC,$87,$05,$25,$01,$05,$24,$02,$86,$FF,$C3,$00,$80,$82,$00 ; C90B: 36 DC 87 05 25 01 05 24 02 86 FF C3 00 80 82 00 | unclassified
        FCB     $36,$96,$6A,$C6,$C0,$3D,$89,$00,$81,$90,$23,$02,$86,$90,$33,$BD ; C91B: 36 96 6A C6 C0 3D 89 00 81 90 23 02 86 90 33 BD | unclassified
        FCB     $EC,$25,$80,$80,$36,$CE,$92,$D2,$96,$68,$D6,$9E,$C1,$20,$23,$02 ; C92B: EC 25 80 80 36 CE 92 D2 96 68 D6 9E C1 20 23 02 | unclassified
        FCB     $C6,$20,$58,$BD,$EC,$25,$80,$80,$33,$1B,$28,$04,$86,$7F,$89,$00 ; C93B: C6 20 58 BD EC 25 80 80 33 1B 28 04 86 7F 89 00 | unclassified
        FCB     $8B,$80,$B7,$01,$41,$32,$F6,$01,$41,$FB,$01,$3E,$25,$03,$11,$24 ; C94B: 8B 80 B7 01 41 32 F6 01 41 FB 01 3E 25 03 11 24 | unclassified
        FCB     $05,$B6,$01,$41,$20,$03,$15,$E4,$02,$13,$5A,$40,$0B,$CE,$91,$39 ; C95B: 05 B6 01 41 20 03 15 E4 02 13 5A 40 0B CE 91 39 | unclassified
        FCB     $D6,$B1,$3A,$A0,$00,$24,$01,$4F,$16,$86,$FF,$36,$10,$46,$49,$28 ; C96B: D6 B1 3A A0 00 24 01 4F 16 86 FF 36 10 46 49 28 | unclassified
        FCB     $04,$86,$7F,$89,$00,$91,$BD,$2C,$02,$97,$BD,$32,$D1,$BC,$2C,$02 ; C97B: 04 86 7F 89 00 91 BD 2C 02 97 BD 32 D1 BC 2C 02 | unclassified
        FCB     $D7,$BC,$12,$FA,$08,$0F,$37,$36,$BD,$CC,$61,$32,$33,$12,$FA,$20 ; C98B: D7 BC 12 FA 08 0F 37 36 BD CC 61 32 33 12 FA 20 | unclassified
        FCB     $04,$11,$23,$01,$17,$80,$80,$BB,$01,$17,$28,$04,$86,$7F,$89,$00 ; C99B: 04 11 23 01 17 80 80 BB 01 17 28 04 86 7F 89 00 | unclassified
        FCB     $8B,$80,$97,$E3,$39,$00,$00,$98,$47,$98,$58,$98,$69,$00,$00,$98 ; C9AB: 8B 80 97 E3 39 00 00 98 47 98 58 98 69 00 00 98 | unclassified
        FCB     $7A,$98,$8B,$98,$9C,$98,$AD,$98,$C1,$98,$D5,$00,$00,$93,$2A,$93 ; C9BB: 7A 98 8B 98 9C 98 AD 98 C1 98 D5 00 00 93 2A 93 | unclassified
        FCB     $59,$93,$88,$D6,$B1,$D1,$A9,$23,$0A,$D1,$AC,$26,$08,$96,$E7,$26 ; C9CB: 59 93 88 D6 B1 D1 A9 23 0A D1 AC 26 08 96 E7 26 | unclassified
        FCB     $04,$20,$4E,$D6,$A9,$4F,$CE,$CB,$96,$58,$3A,$EE,$00,$26,$04,$97 ; C9DB: 04 20 4E D6 A9 4F CE CB 96 58 3A EE 00 26 04 97 | unclassified
        FCB     $EE,$20,$3C,$3C,$CE,$91,$3E,$18,$CE,$91,$3C,$96,$68,$D6,$EE,$27 ; C9EB: EE 20 3C 3C CE 91 3E 18 CE 91 3C 96 68 D6 EE 27 | unclassified
        FCB     $0C,$58,$18,$3A,$18,$A1,$00,$25,$0A,$C1,$06,$27,$18,$18,$A1,$01 ; C9FB: 0C 58 18 3A 18 A1 00 25 0A C1 06 27 18 18 A1 01 | unclassified
        FCB     $25,$13,$09,$5F,$A1,$00,$25,$0B,$5C,$A1,$02,$25,$06,$5C,$A1,$04 ; CA0B: 25 13 09 5F A1 00 25 0B 5C A1 02 25 06 5C A1 04 | unclassified
        FCB     $25,$01,$5C,$D7,$EE,$38,$D6,$EE,$3A,$A6,$00,$47,$47,$89,$00,$97 ; CA1B: 25 01 5C D7 EE 38 D6 EE 3A A6 00 47 47 89 00 97 | unclassified
        FCB     $ED,$96,$ED,$39,$96,$E7,$CE,$91,$20,$D6,$A9,$3A,$D6,$B6,$E1,$44 ; CA2B: ED 96 ED 39 96 E7 CE 91 20 D6 A9 3A D6 B6 E1 44 | unclassified
        FCB     $23,$02,$8A,$20,$D6,$68,$E1,$25,$25,$04,$E1,$28,$23,$02,$8A,$04 ; CA3B: 23 02 8A 20 D6 68 E1 25 25 04 E1 28 23 02 8A 04 | unclassified
        FCB     $CE,$91,$20,$D0,$8E,$24,$01,$50,$E1,$2B,$25,$02,$8A,$80,$12,$CB ; CA4B: CE 91 20 D0 8E 24 01 50 E1 2B 25 02 8A 80 12 CB | unclassified
        FCB     $04,$04,$12,$5A,$01,$02,$8A,$01,$D6,$6A,$E1,$23,$23,$04,$E1,$24 ; CA5B: 04 04 12 5A 01 02 8A 01 D6 6A E1 23 23 04 E1 24 | unclassified
        FCB     $25,$02,$8A,$04,$13,$5F,$03,$02,$8A,$10,$13,$EC,$02,$04,$8A,$10 ; CA6B: 25 02 8A 04 13 5F 03 02 8A 10 13 EC 02 04 8A 10 | unclassified
        FCB     $20,$0C,$E6,$00,$D1,$B7,$26,$06,$D1,$B6,$23,$02,$8A,$40,$13,$5B ; CA7B: 20 0C E6 00 D1 B7 26 06 D1 B6 23 02 8A 40 13 5B | unclassified
        FCB     $02,$02,$8A,$08,$D6,$B1,$5A,$3A,$F6,$02,$28,$E1,$35,$24,$02,$8A ; CA8B: 02 02 8A 08 D6 B1 5A 3A F6 02 28 E1 35 24 02 8A | unclassified
        FCB     $02,$D6,$5E,$E1,$38,$24,$02,$8A,$02,$D6,$9E,$F0,$02,$27,$E1,$3B ; CA9B: 02 D6 5E E1 38 24 02 8A 02 D6 9E F0 02 27 E1 3B | unclassified
        FCB     $23,$02,$8A,$80,$97,$E7,$39,$18,$CE,$CB,$96,$D6,$B1,$58,$18,$3A ; CAAB: 23 02 8A 80 97 E7 39 18 CE CB 96 D6 B1 58 18 3A | unclassified
        FCB     $B6,$01,$1B,$26,$08,$CD,$EE,$06,$96,$68,$BD,$EC,$08,$CE,$01,$30 ; CABB: B6 01 1B 26 08 CD EE 06 96 68 BD EC 08 CE 01 30 | unclassified
        FCB     $D6,$A9,$3A,$D6,$B7,$D0,$B6,$D7,$B8,$E7,$00,$10,$46,$49,$28,$04 ; CACB: D6 A9 3A D6 B7 D0 B6 D7 B8 E7 00 10 46 49 28 04 | unclassified
        FCB     $86,$7F,$89,$00,$97,$B9,$A7,$06,$CD,$EE,$00,$27,$15,$CE,$91,$5E ; CADB: 86 7F 89 00 97 B9 A7 06 CD EE 00 27 15 CE 91 5E | unclassified
        FCB     $D6,$A9,$3A,$96,$E7,$26,$0B,$F6,$91,$20,$D1,$B7,$25,$07,$8A,$40 ; CAEB: D6 A9 3A 96 E7 26 0B F6 91 20 D1 B7 25 07 8A 40 | unclassified
        FCB     $97,$E7,$7E,$CB,$95,$43,$97,$E6,$96,$B9,$A1,$00,$2C,$04,$A6,$03 ; CAFB: 97 E7 7E CB 95 43 97 E6 96 B9 A1 00 2C 04 A6 03 | unclassified
        FCB     $20,$14,$96,$B9,$8B,$08,$2C,$01,$4F,$81,$10,$23,$02,$86,$10,$CD ; CB0B: 20 14 96 B9 8B 08 2C 01 4F 81 10 23 02 86 10 CD | unclassified
        FCB     $EE,$0C,$16,$3A,$A6,$00,$97,$BA,$CD,$EE,$00,$D6,$EE,$3A,$E6,$00 ; CB1B: EE 0C 16 3A A6 00 97 BA CD EE 00 D6 EE 3A E6 00 | unclassified
        FCB     $C8,$05,$C4,$03,$D7,$BB,$4D,$2A,$18,$D6,$BC,$2E,$03,$4F,$20,$0F ; CB2B: C8 05 C4 03 D7 BB 4D 2A 18 D6 BC 2E 03 4F 20 0F | unclassified
        FCB     $50,$58,$58,$24,$0A,$DB,$BB,$C0,$03,$25,$04,$11,$24,$01,$17,$20 ; CB3B: 50 58 58 24 0A DB BB C0 03 25 04 11 24 01 17 20 | unclassified
        FCB     $11,$D6,$BD,$2E,$03,$4F,$20,$0A,$58,$58,$25,$06,$DB,$BB,$11,$23 ; CB4B: 11 D6 BD 2E 03 4F 20 0A 58 58 25 06 DB BB 11 23 | unclassified
        FCB     $01,$17,$AB,$00,$28,$04,$86,$7F,$89,$00,$B1,$91,$4C,$2C,$03,$B6 ; CB5B: 01 17 AB 00 28 04 86 7F 89 00 B1 91 4C 2C 03 B6 | unclassified
        FCB     $91,$4C,$B1,$91,$4D,$2F,$03,$B6,$91,$4D,$7D,$01,$1A,$26,$1B,$3C ; CB6B: 91 4C B1 91 4D 2F 03 B6 91 4D 7D 01 1A 26 1B 3C | unclassified
        FCB     $36,$BD,$CC,$93,$32,$38,$12,$FA,$10,$10,$13,$43,$08,$0C,$16,$50 ; CB7B: 36 BD CC 93 32 38 12 FA 10 10 13 43 08 0C 16 50 | unclassified
        FCB     $EB,$00,$DB,$18,$0F,$A7,$00,$D7,$18,$0E,$39,$00,$00,$00,$0C,$00 ; CB8B: EB 00 DB 18 0F A7 00 D7 18 0E 39 00 00 00 0C 00 | unclassified
        FCB     $10,$00,$14,$98,$E9,$98,$FA,$99,$0B,$99,$1C,$99,$2D,$99,$3E,$D6 ; CB9B: 10 00 14 98 E9 98 FA 99 0B 99 1C 99 2D 99 3E D6 | unclassified
        FCB     $B1,$D1,$AC,$22,$05,$27,$0F,$7E,$CC,$43,$14,$E4,$01,$CC,$00,$00 ; CBAB: B1 D1 AC 22 05 27 0F 7E CC 43 14 E4 01 CC 00 00 | unclassified
        FCB     $B7,$01,$3B,$7E,$CC,$5D,$13,$E4,$01,$7E,$5A,$CE,$99,$4F,$3A,$96 ; CBBB: B7 01 3B 7E CC 5D 13 E4 01 7E 5A CE 99 4F 3A 96 | unclassified
        FCB     $B7,$A1,$00,$24,$73,$86,$11,$3D,$CE,$99,$85,$3A,$96,$68,$BD,$EC ; CBCB: B7 A1 00 24 73 86 11 3D CE 99 85 3A 96 68 BD EC | unclassified
        FCB     $08,$91,$B7,$23,$05,$CC,$00,$00,$20,$78,$12,$E7,$10,$5A,$CE,$99 ; CBDB: 08 91 B7 23 05 CC 00 00 20 78 12 E7 10 5A CE 99 | unclassified
        FCB     $B8,$3A,$96,$68,$BD,$EC,$08,$91,$A3,$22,$05,$CE,$99,$EB,$20,$2C ; CBEB: B8 3A 96 68 BD EC 08 91 A3 22 05 CE 99 EB 20 2C | unclassified
        FCB     $37,$D6,$B1,$5A,$58,$CE,$91,$2D,$3A,$33,$EE,$00,$9C,$A3,$22,$08 ; CBFB: 37 D6 B1 5A 58 CE 91 2D 3A 33 EE 00 9C A3 22 08 | unclassified
        FCB     $7F,$01,$3B,$CE,$9A,$1E,$20,$14,$CE,$9A,$51,$3A,$96,$68,$BD,$EC ; CC0B: 7F 01 3B CE 9A 1E 20 14 CE 9A 51 3A 96 68 BD EC | unclassified
        FCB     $08,$B1,$01,$3B,$23,$22,$7C,$01,$3B,$CE,$9A,$1E,$3A,$96,$68,$BD ; CC1B: 08 B1 01 3B 23 22 7C 01 3B CE 9A 1E 3A 96 68 BD | unclassified
        FCB     $EC,$08,$16,$4F,$C0,$80,$82,$00,$05,$05,$F3,$01,$3C,$28,$07,$CC ; CC2B: EC 08 16 4F C0 80 82 00 05 05 F3 01 3C 28 07 CC | unclassified
        FCB     $7F,$FF,$C9,$00,$89,$00,$20,$1A,$15,$E4,$01,$D6,$B1,$26,$03,$4F ; CC3B: 7F FF C9 00 89 00 20 1A 15 E4 01 D6 B1 26 03 4F | unclassified
        FCB     $20,$10,$5A,$86,$11,$3D,$CE,$99,$52,$3A,$96,$68,$BD,$EC,$08,$80 ; CC4B: 20 10 5A 86 11 3D CE 99 52 3A 96 68 BD EC 08 80 | unclassified
        FCB     $80,$5F,$FD,$01,$3C,$39,$18,$CE,$9C,$79,$C6,$09,$18,$A6,$26,$43 ; CC5B: 80 5F FD 01 3C 39 18 CE 9C 79 C6 09 18 A6 26 43 | unclassified
        FCB     $18,$A4,$1D,$CE,$00,$21,$3A,$A4,$00,$CE,$CC,$89,$3A,$A4,$00,$26 ; CC6B: 18 A4 1D CE 00 21 3A A4 00 CE CC 89 3A A4 00 26 | unclassified
        FCB     $0A,$18,$09,$5A,$26,$E6,$15,$FA,$20,$20,$03,$14,$FA,$20,$39,$01 ; CC7B: 0A 18 09 5A 26 E6 15 FA 20 20 03 14 FA 20 39 01 | unclassified
        FCB     $A0,$00,$00,$00,$00,$04,$00,$74,$18,$CE,$9C,$79,$C6,$09,$18,$A6 ; CC8B: A0 00 00 00 00 04 00 74 18 CE 9C 79 C6 09 18 A6 | unclassified
        FCB     $26,$43,$18,$A4,$1D,$CE,$00,$21,$3A,$A4,$00,$CE,$CC,$BB,$3A,$A4 ; CC9B: 26 43 18 A4 1D CE 00 21 3A A4 00 CE CC BB 3A A4 | unclassified
        FCB     $00,$26,$0A,$18,$09,$5A,$26,$E6,$15,$FA,$10,$20,$03,$14,$FA,$10 ; CCAB: 00 26 0A 18 09 5A 26 E6 15 FA 10 20 03 14 FA 10 | unclassified
        FCB     $39,$01,$A2,$30,$00,$08,$60,$37,$8E,$74,$BD,$CC,$CF,$BD,$CD,$76 ; CCBB: 39 01 A2 30 00 08 60 37 8E 74 BD CC CF BD CD 76 | unclassified
        FCB     $BD,$D1,$E6,$39,$12,$43,$80,$04,$4F,$7E,$CD,$72,$CE,$9D,$27,$96 ; CCCB: BD D1 E6 39 12 43 80 04 4F 7E CD 72 CE 9D 27 96 | unclassified
        FCB     $E3,$48,$24,$02,$86,$FF,$BD,$EC,$08,$B7,$01,$45,$F6,$9D,$39,$27 ; CCDB: E3 48 24 02 86 FF BD EC 08 B7 01 45 F6 9D 39 27 | unclassified
        FCB     $7A,$FE,$9D,$3A,$27,$75,$12,$EC,$10,$0A,$D6,$B2,$D1,$AA,$27,$19 ; CCEB: 7A FE 9D 3A 27 75 12 EC 10 0A D6 B2 D1 AA 27 19 | unclassified
        FCB     $C1,$03,$26,$67,$12,$CB,$20,$63,$B6,$01,$52,$B1,$9D,$3C,$24,$06 ; CCFB: C1 03 26 67 12 CB 20 63 B6 01 52 B1 9D 3C 24 06 | unclassified
        FCB     $4C,$B7,$01,$52,$20,$5B,$15,$EC,$10,$F6,$9D,$38,$C5,$80,$27,$06 ; CD0B: 4C B7 01 52 20 5B 15 EC 10 F6 9D 38 C5 80 27 06 | unclassified
        FCB     $D6,$44,$C5,$40,$26,$45,$12,$43,$04,$30,$FE,$01,$50,$BC,$9D,$3A ; CD1B: D6 44 C5 40 26 45 12 43 04 30 FE 01 50 BC 9D 3A | unclassified
        FCB     $24,$09,$08,$FF,$01,$50,$B6,$01,$45,$20,$3C,$4F,$C6,$01,$F7,$01 ; CD2B: 24 09 08 FF 01 50 B6 01 45 20 3C 4F C6 01 F7 01 | unclassified
        FCB     $4F,$FD,$01,$50,$14,$43,$04,$F6,$01,$45,$27,$09,$86,$38,$F1,$9D ; CD3B: 4F FD 01 50 14 43 04 F6 01 45 27 09 86 38 F1 9D | unclassified
        FCB     $3D,$25,$02,$86,$05,$B7,$01,$4E,$20,$1D,$F6,$01,$4F,$F1,$9D,$39 ; CD4B: 3D 25 02 86 05 B7 01 4E 20 1D F6 01 4F F1 9D 39 | unclassified
        FCB     $24,$0F,$5C,$F7,$01,$4F,$B6,$01,$4E,$20,$0C,$7F,$01,$52,$15,$EC ; CD5B: 24 0F 5C F7 01 4F B6 01 4E 20 0C 7F 01 52 15 EC | unclassified
        FCB     $10,$15,$43,$04,$B6,$01,$45,$B7,$01,$46,$39,$CE,$9A,$84,$18,$CE ; CD6B: 10 15 43 04 B6 01 45 B7 01 46 39 CE 9A 84 18 CE | unclassified
        FCB     $30,$00,$DC,$F2,$26,$03,$15,$CB,$60,$D6,$EF,$5C,$27,$02,$D7,$EF ; CD7B: 30 00 DC F2 26 03 15 CB 60 D6 EF 5C 27 02 D7 EF | unclassified
        FCB     $B6,$02,$29,$27,$01,$4A,$D6,$AD,$D1,$AE,$25,$04,$D1,$AF,$23,$02 ; CD8B: B6 02 29 27 01 4A D6 AD D1 AE 25 04 D1 AF 23 02 | unclassified
        FCB     $A6,$1D,$B7,$02,$29,$DC,$68,$97,$69,$10,$24,$11,$F6,$02,$2B,$27 ; CD9B: A6 1D B7 02 29 DC 68 97 69 10 24 11 F6 02 2B 27 | unclassified
        FCB     $04,$5A,$F7,$02,$2B,$A1,$19,$22,$13,$A6,$1C,$20,$15,$F6,$02,$2B ; CDAB: 04 5A F7 02 2B A1 19 22 13 A6 1C 20 15 F6 02 2B | unclassified
        FCB     $27,$01,$5A,$A1,$1A,$25,$02,$E6,$1B,$F7,$02,$2B,$B6,$02,$2A,$27 ; CDBB: 27 01 5A A1 1A 25 02 E6 1B F7 02 2B B6 02 2A 27 | unclassified
        FCB     $04,$4A,$B7,$02,$2A,$DC,$CF,$1A,$A3,$0D,$2C,$05,$14,$CB,$80,$20 ; CDCB: 04 4A B7 02 2A DC CF 1A A3 0D 2C 05 14 CB 80 20 | unclassified
        FCB     $07,$A3,$0F,$2F,$03,$15,$CB,$80,$B6,$01,$0C,$27,$16,$81,$C8,$23 ; CDDB: 07 A3 0F 2F 03 15 CB 80 B6 01 0C 27 16 81 C8 23 | unclassified
        FCB     $03,$7E,$CF,$8D,$81,$64,$23,$03,$7E,$D0,$20,$C6,$A3,$3D,$05,$05 ; CDEB: 03 7E CF 8D 81 64 23 03 7E D0 20 C6 A3 3D 05 05 | unclassified
        FCB     $7E,$D1,$4E,$96,$FA,$84,$05,$26,$34,$CE,$9C,$79,$A6,$1C,$94,$29 ; CDFB: 7E D1 4E 96 FA 84 05 26 34 CE 9C 79 A6 1C 94 29 | unclassified
        FCB     $85,$80,$26,$29,$A6,$17,$94,$24,$85,$03,$26,$21,$A6,$21,$43,$A4 ; CE0B: 85 80 26 29 A6 17 94 24 85 03 26 21 A6 21 43 A4 | unclassified
        FCB     $18,$94,$25,$85,$80,$26,$16,$A6,$24,$43,$A4,$1B,$94,$28,$85,$09 ; CE1B: 18 94 25 85 80 26 16 A6 24 43 A4 1B 94 28 85 09 | unclassified
        FCB     $26,$0B,$A6,$25,$43,$A4,$1C,$94,$29,$85,$01,$27,$06,$14,$CB,$01 ; CE2B: 26 0B A6 25 43 A4 1C 94 29 85 01 27 06 14 CB 01 | unclassified
        FCB     $7E,$D1,$42,$15,$CB,$01,$CE,$9A,$84,$96,$DA,$A1,$1E,$23,$03,$7E ; CE3B: 7E D1 42 15 CB 01 CE 9A 84 96 DA A1 1E 23 03 7E | unclassified
        FCB     $D1,$42,$C6,$01,$D1,$AF,$25,$04,$D1,$B0,$25,$7B,$1F,$00,$08,$08 ; CE4B: D1 42 C6 01 D1 AF 25 04 D1 B0 25 7B 1F 00 08 08 | unclassified
        FCB     $13,$5F,$03,$04,$13,$CB,$04,$6F,$12,$5A,$80,$6B,$1F,$00,$02,$05 ; CE5B: 13 5F 03 04 13 CB 04 6F 12 5A 80 6B 1F 00 02 05 | unclassified
        FCB     $B6,$02,$2A,$26,$62,$1F,$00,$01,$05,$B6,$02,$29,$26,$59,$E6,$15 ; CE6B: B6 02 2A 26 62 1F 00 01 05 B6 02 29 26 59 E6 15 | unclassified
        FCB     $12,$44,$40,$02,$E6,$16,$A6,$13,$13,$CB,$08,$02,$A6,$14,$15,$CB ; CE7B: 12 44 40 02 E6 16 A6 13 13 CB 08 02 A6 14 15 CB | unclassified
        FCB     $08,$91,$9E,$22,$0B,$E6,$17,$12,$44,$40,$02,$E6,$18,$14,$CB,$08 ; CE8B: 08 91 9E 22 0B E6 17 12 44 40 02 E6 18 14 CB 08 | unclassified
        FCB     $1F,$00,$04,$04,$D1,$68,$22,$2F,$12,$CB,$04,$15,$13,$5A,$40,$11 ; CE9B: 1F 00 04 04 D1 68 22 2F 12 CB 04 15 13 5A 40 11 | unclassified
        FCB     $D6,$B1,$27,$0D,$3A,$A6,$06,$12,$44,$40,$02,$A6,$09,$91,$9E,$22 ; CEAB: D6 B1 27 0D 3A A6 06 12 44 40 02 A6 09 91 9E 22 | unclassified
        FCB     $16,$CE,$9A,$84,$12,$CB,$80,$0F,$A6,$11,$13,$CB,$02,$02,$A6,$12 ; CEBB: 16 CE 9A 84 12 CB 80 0F A6 11 13 CB 02 02 A6 12 | unclassified
        FCB     $91,$6A,$24,$06,$14,$CB,$02,$7E,$D1,$42,$15,$CB,$02,$1F,$00,$20 ; CECB: 91 6A 24 06 14 CB 02 7E D1 42 15 CB 02 1F 00 20 | unclassified
        FCB     $0C,$A6,$03,$13,$44,$40,$02,$A6,$04,$91,$6A,$22,$10,$1F,$00,$40 ; CEDB: 0C A6 03 13 44 40 02 A6 04 91 6A 22 10 1F 00 40 | unclassified
        FCB     $0F,$A6,$01,$13,$44,$40,$02,$A6,$02,$91,$60,$23,$03,$7E,$CE,$D2 ; CEEB: 0F A6 01 13 44 40 02 A6 02 91 60 23 03 7E CE D2 | unclassified
        FCB     $CE,$9C,$08,$96,$E3,$48,$24,$02,$86,$FF,$BD,$EC,$08,$16,$DD,$F4 ; CEFB: CE 9C 08 96 E3 48 24 02 86 FF BD EC 08 16 DD F4 | unclassified
        FCB     $CE,$9C,$19,$96,$E3,$48,$24,$02,$86,$FF,$BD,$EC,$08,$16,$DD,$F6 ; CF0B: CE 9C 19 96 E3 48 24 02 86 FF BD EC 08 16 DD F6 | unclassified
        FCB     $B6,$02,$2B,$26,$6D,$12,$CB,$04,$0D,$13,$5A,$04,$09,$D6,$B1,$C1 ; CF1B: B6 02 2B 26 6D 12 CB 04 0D 13 5A 04 09 D6 B1 C1 | unclassified
        FCB     $03,$26,$63,$7E,$D0,$20,$1F,$00,$80,$55,$D6,$B1,$13,$5A,$20,$17 ; CF2B: 03 26 63 7E D0 20 1F 00 80 55 D6 B1 13 5A 20 17 | unclassified
        FCB     $5A,$2B,$53,$CE,$9A,$A8,$13,$CB,$04,$02,$CB,$06,$13,$CB,$40,$02 ; CF3B: 5A 2B 53 CE 9A A8 13 CB 04 02 CB 06 13 CB 40 02 | unclassified
        FCB     $CB,$03,$3A,$A6,$00,$D6,$B1,$CE,$D1,$B6,$12,$CB,$04,$06,$13,$5A ; CF4B: CB 03 3A A6 00 D6 B1 CE D1 B6 12 CB 04 06 13 5A | unclassified
        FCB     $02,$06,$20,$02,$CB,$04,$CB,$04,$58,$13,$CB,$40,$02,$CB,$18,$3A ; CF5B: 02 06 20 02 CB 04 CB 04 58 13 CB 40 02 CB 18 3A | unclassified
        FCB     $EE,$00,$27,$22,$12,$5A,$20,$05,$96,$68,$BD,$EC,$08,$D6,$A2,$3D ; CF6B: EE 00 27 22 12 5A 20 05 96 68 BD EC 08 D6 A2 3D | unclassified
        FCB     $05,$24,$02,$86,$FF,$91,$9E,$24,$09,$A6,$00,$91,$9E,$24,$03,$7E ; CF7B: 05 24 02 86 FF 91 9E 24 09 A6 00 91 9E 24 03 7E | unclassified
        FCB     $D0,$20,$12,$44,$40,$03,$7E,$D1,$42,$13,$CB,$40,$06,$7F,$00,$EF ; CF8B: D0 20 12 44 40 03 7E D1 42 13 CB 40 06 7F 00 EF | unclassified
        FCB     $15,$CB,$70,$CE,$9B,$C4,$18,$CE,$01,$0F,$BD,$D1,$51,$B6,$01,$15 ; CF9B: 15 CB 70 CE 9B C4 18 CE 01 0F BD D1 51 B6 01 15 | unclassified
        FCB     $26,$11,$B6,$02,$2B,$27,$04,$A6,$66,$20,$08,$CE,$9B,$D5,$96,$68 ; CFAB: 26 11 B6 02 2B 27 04 A6 66 20 08 CE 9B D5 96 68 | unclassified
        FCB     $BD,$EC,$08,$C6,$08,$3D,$B7,$02,$2C,$FB,$02,$2C,$D0,$F3,$24,$01 ; CFBB: BD EC 08 C6 08 3D B7 02 2C FB 02 2C D0 F3 24 01 | unclassified
        FCB     $5A,$92,$F2,$24,$4D,$40,$50,$82,$00,$1A,$93,$D5,$23,$02,$DC,$D5 ; CFCB: 5A 92 F2 24 4D 40 50 82 00 1A 93 D5 23 02 DC D5 | unclassified
        FCB     $DD,$D7,$DC,$F4,$1A,$93,$D7,$22,$39,$12,$CB,$10,$21,$DC,$D1,$B3 ; CFDB: DD D7 DC F4 1A 93 D7 22 39 12 CB 10 21 DC D1 B3 | unclassified
        FCB     $9C,$2B,$22,$13,$B6,$01,$11,$26,$08,$CE,$9B,$E6,$96,$68,$BD,$EC ; CFEB: 9C 2B 22 13 B6 01 11 26 08 CE 9B E6 96 68 BD EC | unclassified
        FCB     $08,$91,$EF,$24,$1A,$20,$1B,$96,$EF,$97,$C8,$14,$CB,$10,$B6,$01 ; CFFB: 08 91 EF 24 1A 20 1B 96 EF 97 C8 14 CB 10 B6 01 | unclassified
        FCB     $12,$26,$08,$CE,$9B,$F7,$96,$68,$BD,$EC,$08,$91,$EF,$25,$03,$7E ; D00B: 12 26 08 CE 9B F7 96 68 BD EC 08 91 EF 25 03 7E | unclassified
        FCB     $D1,$24,$7E,$D1,$42,$12,$CB,$40,$0D,$14,$CB,$40,$4F,$97,$F8,$97 ; D01B: D1 24 7E D1 42 12 CB 40 0D 14 CB 40 4F 97 F8 97 | unclassified
        FCB     $EF,$B6,$9A,$A7,$97,$CA,$12,$CB,$20,$76,$CE,$9C,$2D,$18,$CE,$01 ; D02B: EF B6 9A A7 97 CA 12 CB 20 76 CE 9C 2D 18 CE 01 | unclassified
        FCB     $0D,$BD,$D1,$51,$B6,$01,$15,$26,$08,$CE,$9C,$3E,$96,$9E,$BD,$EC ; D03B: 0D BD D1 51 B6 01 15 26 08 CE 9C 3E 96 9E BD EC | unclassified
        FCB     $08,$C6,$08,$3D,$B7,$02,$2C,$FB,$02,$2C,$DB,$F3,$24,$01,$5C,$99 ; D04B: 08 C6 08 3D B7 02 2C FB 02 2C DB F3 24 01 5C 99 | unclassified
        FCB     $F2,$24,$03,$CC,$FF,$FF,$1A,$93,$D5,$24,$02,$DC,$D5,$DD,$D7,$DE ; D05B: F2 24 03 CC FF FF 1A 93 D5 24 02 DC D5 DD D7 DE | unclassified
        FCB     $D1,$BC,$9A,$A3,$23,$06,$86,$01,$97,$CA,$20,$0A,$BC,$9A,$A5,$24 ; D06B: D1 BC 9A A3 23 06 86 01 97 CA 20 0A BC 9A A5 24 | unclassified
        FCB     $05,$7A,$00,$CA,$27,$0A,$DC,$D7,$1A,$93,$F6,$24,$03,$7E,$D1,$24 ; D07B: 05 7A 00 CA 27 0A DC D7 1A 93 F6 24 03 7E D1 24 | unclassified
        FCB     $96,$EF,$97,$C9,$14,$CB,$20,$CE,$9C,$60,$18,$CE,$01,$13,$BD,$D1 ; D08B: 96 EF 97 C9 14 CB 20 CE 9C 60 18 CE 01 13 BD D1 | unclassified
        FCB     $51,$4F,$97,$DA,$97,$EF,$A6,$11,$97,$CE,$A6,$16,$97,$D9,$20,$79 ; D09B: 51 4F 97 DA 97 EF A6 11 97 CE A6 16 97 D9 20 79 | unclassified
        FCB     $D6,$B1,$D1,$A9,$23,$0D,$13,$5F,$04,$04,$C1,$03,$27,$05,$DC,$F6 ; D0AB: D6 B1 D1 A9 23 0D 13 5F 04 04 C1 03 27 05 DC F6 | unclassified
        FCB     $7E,$D1,$4E,$CE,$9C,$60,$18,$CE,$01,$13,$BD,$D1,$51,$D6,$CE,$27 ; D0BB: 7E D1 4E CE 9C 60 18 CE 01 13 BD D1 51 D6 CE 27 | unclassified
        FCB     $03,$5A,$20,$10,$E6,$11,$27,$0C,$96,$CD,$AB,$12,$28,$04,$86,$7F ; D0CB: 03 5A 20 10 E6 11 27 0C 96 CD AB 12 28 04 86 7F | unclassified
        FCB     $89,$00,$97,$CD,$D7,$CE,$18,$DE,$D1,$D6,$D9,$27,$03,$5A,$20,$13 ; D0DB: 89 00 97 CD D7 CE 18 DE D1 D6 D9 27 03 5A 20 13 | unclassified
        FCB     $1A,$AC,$13,$23,$10,$96,$CD,$AB,$15,$28,$04,$86,$7F,$89,$00,$97 ; D0EB: 1A AC 13 23 10 96 CD AB 15 28 04 86 7F 89 00 97 | unclassified
        FCB     $CD,$E6,$16,$D7,$D9,$D6,$DA,$5C,$1A,$AC,$17,$24,$01,$5F,$D7,$DA ; D0FB: CD E6 16 D7 D9 D6 DA 5C 1A AC 17 24 01 5F D7 DA | unclassified
        FCB     $96,$D5,$04,$80,$80,$9B,$CD,$28,$04,$86,$7F,$89,$00,$8B,$80,$05 ; D10B: 96 D5 04 80 80 9B CD 28 04 86 7F 89 00 8B 80 05 | unclassified
        FCB     $D6,$D6,$24,$03,$CC,$FF,$FF,$DD,$D7,$DC,$F4,$1A,$93,$D7,$24,$09 ; D11B: D6 D6 24 03 CC FF FF DD D7 DC F4 1A 93 D7 24 09 | unclassified
        FCB     $DC,$F6,$1A,$93,$D7,$23,$02,$DC,$D7,$DD,$F2,$93,$D5,$46,$89,$00 ; D12B: DC F6 1A 93 D7 23 02 DC D7 DD F2 93 D5 46 89 00 | unclassified
        FCB     $28,$01,$4A,$97,$CD,$20,$0E,$15,$CB,$60,$D6,$F8,$5C,$27,$02,$D7 ; D13B: 28 01 4A 97 CD 20 0E 15 CB 60 D6 F8 5C 27 02 D7 | unclassified
        FCB     $F8,$4F,$5F,$DD,$F2,$39,$18,$A6,$00,$16,$26,$4C,$3C,$7F,$02,$2F ; D14B: F8 4F 5F DD F2 39 18 A6 00 16 26 4C 3C 7F 02 2F | unclassified
        FCB     $CE,$9C,$4F,$96,$E3,$48,$24,$02,$86,$FF,$BD,$EC,$08,$38,$36,$E6 ; D15B: CE 9C 4F 96 E3 48 24 02 86 FF BD EC 08 38 36 E6 | unclassified
        FCB     $00,$3D,$FD,$02,$2D,$33,$96,$68,$BD,$EC,$08,$3D,$B3,$02,$2D,$79 ; D16B: 00 3D FD 02 2D 33 96 68 BD EC 08 3D B3 02 2D 79 | unclassified
        FCB     $02,$2F,$70,$02,$2F,$05,$79,$02,$2F,$AB,$00,$37,$F6,$02,$2F,$C9 ; D17B: 02 2F 70 02 2F 05 79 02 2F AB 00 37 F6 02 2F C9 | unclassified
        FCB     $00,$33,$2C,$02,$4F,$5F,$26,$0D,$B7,$02,$2C,$FB,$02,$2C,$24,$08 ; D18B: 00 33 2C 02 4F 5F 26 0D B7 02 2C FB 02 2C 24 08 | unclassified
        FCB     $C3,$01,$01,$24,$03,$CC,$FF,$FF,$80,$80,$18,$AB,$01,$28,$07,$CC ; D19B: C3 01 01 24 03 CC FF FF 80 80 18 AB 01 28 07 CC | unclassified
        FCB     $7F,$FF,$C9,$00,$89,$00,$8B,$80,$DD,$D5,$39,$00,$00,$9B,$3C,$9B ; D1AB: 7F FF C9 00 89 00 8B 80 DD D5 39 00 00 9B 3C 9B | unclassified
        FCB     $4D,$9B,$5E,$00,$00,$00,$00,$9B,$6F,$9B,$80,$00,$00,$9B,$91,$9B ; D1BB: 4D 9B 5E 00 00 00 00 9B 6F 9B 80 00 00 9B 91 9B | unclassified
        FCB     $A2,$9B,$B3,$00,$00,$9A,$B4,$9A,$C5,$9A,$D6,$00,$00,$00,$00,$9A ; D1CB: A2 9B B3 00 00 9A B4 9A C5 9A D6 00 00 00 00 9A | unclassified
        FCB     $E7,$9A,$F8,$00,$00,$9B,$09,$9B,$1A,$9B,$2B,$13,$46,$04,$03,$7E ; D1DB: E7 9A F8 00 00 9B 09 9B 1A 9B 2B 13 46 04 03 7E | unclassified
        FCB     $D6,$0F,$CE,$9C,$79,$1F,$02,$02,$60,$B6,$01,$D7,$13,$5A,$80,$1A ; D1EB: D6 0F CE 9C 79 1F 02 02 60 B6 01 D7 13 5A 80 1A | unclassified
        FCB     $12,$24,$02,$4C,$D6,$9E,$E1,$4E,$24,$03,$14,$7B,$01,$13,$7B,$01 ; D1FB: 12 24 02 4C D6 9E E1 4E 24 03 14 7B 01 13 7B 01 | unclassified
        FCB     $4C,$E1,$4F,$23,$48,$15,$7B,$01,$20,$1F,$15,$7B,$01,$13,$24,$02 ; D20B: 4C E1 4F 23 48 15 7B 01 20 1F 15 7B 01 13 24 02 | unclassified
        FCB     $38,$4C,$A1,$50,$25,$34,$D6,$2F,$E1,$51,$24,$2D,$5C,$5C,$D7,$2F ; D21B: 38 4C A1 50 25 34 D6 2F E1 51 24 2D 5C 5C D7 2F | unclassified
        FCB     $15,$24,$02,$D6,$3D,$CB,$00,$20,$1E,$4C,$A1,$50,$25,$1C,$14,$24 ; D22B: 15 24 02 D6 3D CB 00 20 1E 4C A1 50 25 1C 14 24 | unclassified
        FCB     $02,$D6,$3D,$C0,$02,$12,$1B,$02,$05,$14,$1B,$02,$C0,$02,$D7,$3D ; D23B: 02 D6 3D C0 02 12 1B 02 05 14 1B 02 C0 02 D7 3D | unclassified
        FCB     $D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$D7,$1F,$02,$01 ; D24B: D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 D7 1F 02 01 | unclassified
        FCB     $60,$B6,$01,$D8,$12,$5A,$80,$1A,$12,$24,$01,$4C,$D6,$9E,$E1,$52 ; D25B: 60 B6 01 D8 12 5A 80 1A 12 24 01 4C D6 9E E1 52 | unclassified
        FCB     $23,$03,$14,$7B,$02,$13,$7B,$02,$4C,$E1,$53,$22,$48,$15,$7B,$02 ; D26B: 23 03 14 7B 02 13 7B 02 4C E1 53 22 48 15 7B 02 | unclassified
        FCB     $20,$1F,$15,$7B,$02,$13,$24,$01,$38,$4C,$A1,$54,$25,$34,$D6,$30 ; D27B: 20 1F 15 7B 02 13 24 01 38 4C A1 54 25 34 D6 30 | unclassified
        FCB     $E1,$55,$24,$2D,$5C,$5C,$D7,$30,$15,$24,$01,$D6,$3D,$CB,$FF,$20 ; D28B: E1 55 24 2D 5C 5C D7 30 15 24 01 D6 3D CB FF 20 | unclassified
        FCB     $1E,$4C,$A1,$54,$25,$1C,$14,$24,$01,$D6,$3D,$C0,$01,$12,$1B,$01 ; D29B: 1E 4C A1 54 25 1C 14 24 01 D6 3D C0 01 12 1B 01 | unclassified
        FCB     $05,$14,$1B,$01,$C0,$01,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7 ; D2AB: 05 14 1B 01 C0 01 D7 3D D6 3D DB 3C 7F 00 3C D7 | unclassified
        FCB     $3D,$4F,$B7,$01,$D8,$1F,$03,$80,$66,$B6,$01,$D9,$12,$7A,$40,$17 ; D2BB: 3D 4F B7 01 D8 1F 03 80 66 B6 01 D9 12 7A 40 17 | unclassified
        FCB     $13,$25,$80,$5B,$D6,$31,$E1,$59,$24,$55,$5C,$5C,$D7,$31,$15,$25 ; D2CB: 13 25 80 5B D6 31 E1 59 24 55 5C 5C D7 31 15 25 | unclassified
        FCB     $80,$D6,$3D,$CB,$7E,$20,$46,$18,$DE,$CF,$1A,$AC,$56,$2D,$40,$12 ; D2DB: 80 D6 3D CB 7E 20 46 18 DE CF 1A AC 56 2D 40 12 | unclassified
        FCB     $25,$80,$33,$13,$CB,$20,$38,$D6,$AD,$27,$34,$C1,$03,$27,$30,$12 ; D2EB: 25 80 33 13 CB 20 38 D6 AD 27 34 C1 03 27 30 12 | unclassified
        FCB     $28,$08,$2C,$12,$28,$01,$28,$12,$23,$02,$24,$13,$5F,$0F,$20,$4C ; D2FB: 28 08 2C 12 28 01 28 12 23 02 24 13 5F 0F 20 4C | unclassified
        FCB     $A1,$58,$25,$1C,$14,$25,$80,$D6,$3D,$C0,$80,$12,$1C,$80,$05,$14 ; D30B: A1 58 25 1C 14 25 80 D6 3D C0 80 12 1C 80 05 14 | unclassified
        FCB     $1C,$80,$C0,$80,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F ; D31B: 1C 80 C0 80 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F | unclassified
        FCB     $B7,$01,$D9,$1F,$06,$20,$64,$B6,$01,$DE,$18,$DE,$D1,$1A,$AC,$62 ; D32B: B7 01 D9 1F 06 20 64 B6 01 DE 18 DE D1 1A AC 62 | unclassified
        FCB     $22,$1B,$12,$7A,$40,$55,$13,$28,$20,$51,$D6,$32,$E1,$65,$24,$4B ; D33B: 22 1B 12 7A 40 55 13 28 20 51 D6 32 E1 65 24 4B | unclassified
        FCB     $5C,$5C,$D7,$32,$15,$28,$20,$D6,$3D,$CB,$1E,$20,$3C,$12,$28,$20 ; D34B: 5C 5C D7 32 15 28 20 D6 3D CB 1E 20 3C 12 28 20 | unclassified
        FCB     $31,$D6,$AD,$C1,$03,$26,$34,$13,$CB,$20,$30,$12,$28,$08,$2C,$12 ; D35B: 31 D6 AD C1 03 26 34 13 CB 20 30 12 28 08 2C 12 | unclassified
        FCB     $28,$01,$28,$12,$23,$02,$24,$13,$5F,$0F,$20,$4C,$A1,$64,$25,$1C ; D36B: 28 01 28 12 23 02 24 13 5F 0F 20 4C A1 64 25 1C | unclassified
        FCB     $14,$28,$20,$D6,$3D,$C0,$20,$12,$1F,$20,$05,$14,$1F,$20,$C0,$20 ; D37B: 14 28 20 D6 3D C0 20 12 1F 20 05 14 1F 20 C0 20 | unclassified
        FCB     $D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$DE,$1F ; D38B: D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 DE 1F | unclassified
        FCB     $06,$10,$6F,$B6,$01,$DF,$12,$7A,$40,$0D,$13,$28,$10,$64,$15,$28 ; D39B: 06 10 6F B6 01 DF 12 7A 40 0D 13 28 10 64 15 28 | unclassified
        FCB     $10,$D6,$3D,$CB,$10,$20,$59,$18,$DE,$CF,$1A,$AC,$68,$2F,$53,$1A ; D3AB: 10 D6 3D CB 10 20 59 18 DE CF 1A AC 68 2F 53 1A | unclassified
        FCB     $AC,$66,$2C,$4E,$12,$28,$10,$41,$D6,$68,$E1,$6B,$23,$44,$12,$22 ; D3BB: AC 66 2C 4E 12 28 10 41 D6 68 E1 6B 23 44 12 22 | unclassified
        FCB     $01,$40,$12,$23,$80,$3C,$12,$CB,$20,$38,$D6,$AD,$27,$34,$C1,$03 ; D3CB: 01 40 12 23 80 3C 12 CB 20 38 D6 AD 27 34 C1 03 | unclassified
        FCB     $27,$30,$12,$28,$08,$2C,$12,$28,$01,$28,$12,$23,$02,$24,$13,$5F ; D3DB: 27 30 12 28 08 2C 12 28 01 28 12 23 02 24 13 5F | unclassified
        FCB     $0F,$20,$4C,$A1,$6A,$25,$1C,$14,$28,$10,$D6,$3D,$C0,$10,$12,$1F ; D3EB: 0F 20 4C A1 6A 25 1C 14 28 10 D6 3D C0 10 12 1F | unclassified
        FCB     $10,$05,$14,$1F,$10,$C0,$10,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C ; D3FB: 10 05 14 1F 10 C0 10 D7 3D D6 3D DB 3C 7F 00 3C | unclassified
        FCB     $D7,$3D,$4F,$B7,$01,$DF,$1F,$06,$02,$4C,$B6,$01,$E2,$F6,$01,$48 ; D40B: D7 3D 4F B7 01 DF 1F 06 02 4C B6 01 E2 F6 01 48 | unclassified
        FCB     $2A,$01,$50,$E1,$73,$22,$1B,$12,$7A,$40,$3B,$13,$28,$02,$37,$D6 ; D41B: 2A 01 50 E1 73 22 1B 12 7A 40 3B 13 28 02 37 D6 | unclassified
        FCB     $34,$E1,$75,$24,$31,$5C,$5C,$D7,$34,$15,$28,$02,$D6,$3D,$CB,$00 ; D42B: 34 E1 75 24 31 5C 5C D7 34 15 28 02 D6 3D CB 00 | unclassified
        FCB     $20,$22,$12,$28,$02,$17,$4C,$A1,$74,$25,$1C,$14,$28,$02,$D6,$3D ; D43B: 20 22 12 28 02 17 4C A1 74 25 1C 14 28 02 D6 3D | unclassified
        FCB     $C0,$02,$12,$1F,$02,$05,$14,$1F,$02,$C0,$02,$D7,$3D,$D6,$3D,$DB ; D44B: C0 02 12 1F 02 05 14 1F 02 C0 02 D7 3D D6 3D DB | unclassified
        FCB     $3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01,$E2,$1F,$08,$40,$1F,$B6,$01 ; D45B: 3C 7F 00 3C D7 3D 4F B7 01 E2 1F 08 40 1F B6 01 | unclassified
        FCB     $E9,$12,$7A,$40,$1B,$13,$2A,$40,$14,$D6,$38,$E1,$89,$24,$0E,$5C ; D46B: E9 12 7A 40 1B 13 2A 40 14 D6 38 E1 89 24 0E 5C | unclassified
        FCB     $5C,$D7,$38,$15,$2A,$40,$D6,$3D,$CB,$3E,$7E,$D5,$06,$7E,$D5,$08 ; D47B: 5C D7 38 15 2A 40 D6 3D CB 3E 7E D5 06 7E D5 08 | unclassified
        FCB     $18,$DE,$A5,$1A,$AC,$8E,$23,$05,$1A,$AC,$90,$25,$70,$1A,$AC,$92 ; D48B: 18 DE A5 1A AC 8E 23 05 1A AC 90 25 70 1A AC 92 | unclassified
        FCB     $23,$05,$1A,$AC,$94,$25,$66,$1A,$AC,$96,$23,$05,$1A,$AC,$98,$25 ; D49B: 23 05 1A AC 94 25 66 1A AC 96 23 05 1A AC 98 25 | unclassified
        FCB     $5C,$1A,$AC,$9A,$23,$05,$1A,$AC,$9C,$25,$52,$1A,$AC,$9E,$23,$05 ; D4AB: 5C 1A AC 9A 23 05 1A AC 9C 25 52 1A AC 9E 23 05 | unclassified
        FCB     $1A,$AC,$A0,$25,$48,$12,$2A,$40,$3B,$D6,$68,$E1,$8C,$23,$3E,$D6 ; D4BB: 1A AC A0 25 48 12 2A 40 3B D6 68 E1 8C 23 3E D6 | unclassified
        FCB     $9E,$E1,$8D,$23,$38,$13,$5F,$2F,$34,$12,$23,$20,$30,$12,$28,$04 ; D4CB: 9E E1 8D 23 38 13 5F 2F 34 12 23 20 30 12 28 04 | unclassified
        FCB     $2C,$12,$28,$01,$28,$12,$22,$01,$24,$12,$23,$80,$20,$4C,$A1,$88 ; D4DB: 2C 12 28 01 28 12 22 01 24 12 23 80 20 4C A1 88 | unclassified
        FCB     $25,$1C,$14,$2A,$40,$D6,$3D,$C0,$40,$12,$21,$40,$05,$14,$21,$40 ; D4EB: 25 1C 14 2A 40 D6 3D C0 40 12 21 40 05 14 21 40 | unclassified
        FCB     $C0,$40,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01 ; D4FB: C0 40 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 | unclassified
        FCB     $E9,$1F,$08,$20,$78,$B6,$01,$EA,$12,$7A,$40,$17,$13,$2A,$20,$6D ; D50B: E9 1F 08 20 78 B6 01 EA 12 7A 40 17 13 2A 20 6D | unclassified
        FCB     $D6,$39,$E1,$8B,$24,$67,$5C,$5C,$D7,$39,$15,$2A,$20,$D6,$3D,$CB ; D51B: D6 39 E1 8B 24 67 5C 5C D7 39 15 2A 20 D6 3D CB | unclassified
        FCB     $1E,$20,$58,$D6,$AD,$C1,$02,$24,$58,$18,$DE,$A5,$1A,$AC,$98,$22 ; D52B: 1E 20 58 D6 AD C1 02 24 58 18 DE A5 1A AC 98 22 | unclassified
        FCB     $4C,$12,$2A,$20,$3F,$12,$22,$01,$44,$12,$23,$80,$40,$D6,$68,$E1 ; D53B: 4C 12 2A 20 3F 12 22 01 44 12 23 80 40 D6 68 E1 | unclassified
        FCB     $8C,$23,$3A,$12,$23,$20,$36,$12,$28,$04,$32,$12,$28,$01,$2E,$D6 ; D54B: 8C 23 3A 12 23 20 36 12 28 04 32 12 28 01 2E D6 | unclassified
        FCB     $9E,$E1,$8D,$23,$28,$12,$23,$02,$24,$13,$5F,$0F,$20,$4C,$A1,$8A ; D55B: 9E E1 8D 23 28 12 23 02 24 13 5F 0F 20 4C A1 8A | unclassified
        FCB     $25,$1C,$14,$2A,$20,$D6,$3D,$C0,$20,$12,$21,$20,$05,$14,$21,$20 ; D56B: 25 1C 14 2A 20 D6 3D C0 20 12 21 20 05 14 21 20 | unclassified
        FCB     $C0,$20,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01 ; D57B: C0 20 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 | unclassified
        FCB     $EA,$1F,$08,$10,$78,$B6,$01,$EB,$12,$7A,$40,$17,$13,$2A,$10,$6D ; D58B: EA 1F 08 10 78 B6 01 EB 12 7A 40 17 13 2A 10 6D | unclassified
        FCB     $D6,$3A,$E1,$A3,$24,$67,$5C,$5C,$D7,$3A,$15,$2A,$10,$D6,$3D,$CB ; D59B: D6 3A E1 A3 24 67 5C 5C D7 3A 15 2A 10 D6 3D CB | unclassified
        FCB     $0E,$20,$58,$D6,$AD,$C1,$02,$25,$58,$18,$DE,$A5,$1A,$AC,$92,$25 ; D5AB: 0E 20 58 D6 AD C1 02 25 58 18 DE A5 1A AC 92 25 | unclassified
        FCB     $4C,$12,$2A,$10,$3F,$12,$22,$01,$44,$12,$23,$80,$40,$D6,$68,$E1 ; D5BB: 4C 12 2A 10 3F 12 22 01 44 12 23 80 40 D6 68 E1 | unclassified
        FCB     $8C,$23,$3A,$12,$23,$20,$36,$12,$28,$04,$32,$12,$28,$01,$2E,$D6 ; D5CB: 8C 23 3A 12 23 20 36 12 28 04 32 12 28 01 2E D6 | unclassified
        FCB     $9E,$E1,$8D,$23,$28,$12,$23,$02,$24,$13,$5F,$0F,$20,$4C,$A1,$A2 ; D5DB: 9E E1 8D 23 28 12 23 02 24 13 5F 0F 20 4C A1 A2 | unclassified
        FCB     $25,$1C,$14,$2A,$10,$D6,$3D,$C0,$10,$12,$21,$10,$05,$14,$21,$10 ; D5EB: 25 1C 14 2A 10 D6 3D C0 10 12 21 10 05 14 21 10 | unclassified
        FCB     $C0,$10,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$4F,$B7,$01 ; D5FB: C0 10 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 4F B7 01 | unclassified
        FCB     $EB,$14,$7A,$40,$39                      ; D60B: EB 14 7A 40 39 | unclassified
L_D610:
        JSR     L_D61A                                   ; D610: BD D6 1A | ext
        JSR     L_D681                                   ; D613: BD D6 81 | ext
        JSR     L_5400                                   ; D616: BD 54 00 | ext
        RTS                                              ; D619: 39 | inh
L_D61A:
        SEI                                              ; D61A: 0F | inh
        BRCLR   $45,$03,L_D651                           ; D61B: 13 45 03 32 | dirbitrel
        LDAA    $0287                                    ; D61F: B6 02 87 | ext
        INCA                                             ; D622: 4C | inh
        BEQ     L_D62C                                   ; D623: 27 07 | rel
        STAA    $0287                                    ; D625: B7 02 87 | ext
        CMPA    #$C8                                     ; D628: 81 C8 | imm8
        BCS     L_D651                                   ; D62A: 25 25 | rel
L_D62C:
        CLR     $02B9                                    ; D62C: 7F 02 B9 | ext
        CLR     $02AE                                    ; D62F: 7F 02 AE | ext
        BCLR    $45,$03                                  ; D632: 15 45 03 | dirbit
        BCLR    $E2,$D0                                  ; D635: 15 E2 D0 | dirbit
        BCLR    $46,$43                                  ; D638: 15 46 43 | dirbit
        LDX     #$0800                                   ; D63B: CE 08 00 | imm16
        BCLR    $00,X,$80                                ; D63E: 1D 00 80 | ixbit
        BCLR    $6F,$80                                  ; D641: 15 6F 80 | dirbit
        LDAA    #$26                                     ; D644: 86 26 | imm8
        STAA    $302D                                    ; D646: B7 30 2D | ext
        CLRA                                             ; D649: 4F | inh
        CLRB                                             ; D64A: 5F | inh
        STD     $0282                                    ; D64B: FD 02 82 | ext
        STD     $0280                                    ; D64E: FD 02 80 | ext
L_D651:
        CLI                                              ; D651: 0E | inh
        BRCLR   $46,$18,L_D66A                           ; D652: 13 46 18 14 | dirbitrel
        LDX     $0288                                    ; D656: FE 02 88 | ext
        INX                                              ; D659: 08 | inh
        STX     $0288                                    ; D65A: FF 02 88 | ext
        CPX     $8699                                    ; D65D: BC 86 99 | ext
        BCS     L_D680                                   ; D660: 25 1E | rel
        LDX     #$0001                                   ; D662: CE 00 01 | imm16
        STX     $028A                                    ; D665: FF 02 8A | ext
        BRA     L_D680                                   ; D668: 20 16 | rel
L_D66A:
        LDX     $028A                                    ; D66A: FE 02 8A | ext
        BEQ     L_D680                                   ; D66D: 27 11 | rel
        INX                                              ; D66F: 08 | inh
        STX     $028A                                    ; D670: FF 02 8A | ext
        CPX     $869B                                    ; D673: BC 86 9B | ext
        BCS     L_D680                                   ; D676: 25 08 | rel
        CLRA                                             ; D678: 4F | inh
        CLRB                                             ; D679: 5F | inh
        STD     $028A                                    ; D67A: FD 02 8A | ext
        STD     $0288                                    ; D67D: FD 02 88 | ext
L_D680:
        RTS                                              ; D680: 39 | inh
L_D681:
        BRCLR   $45,$02,L_D6AD                           ; D681: 13 45 02 28 | dirbitrel
        LDAA    $02B9                                    ; D685: B6 02 B9 | ext
        CMPA    #$04                                     ; D688: 81 04 | imm8
        BNE     L_D6AD                                   ; D68A: 26 21 | rel
        LDD     $028A                                    ; D68C: FC 02 8A | ext
        BNE     L_D6AD                                   ; D68F: 26 1C | rel
        BSET    $46,$08                                  ; D691: 14 46 08 | dirbit
        LDAA    $02BA                                    ; D694: B6 02 BA | ext
        TAB                                              ; D697: 16 | inh
        EORA    #$40                                     ; D698: 88 40 | imm8
        ORAA    #$3F                                     ; D69A: 8A 3F | imm8
        BMI     L_D69F                                   ; D69C: 2B 01 | rel
        CLRA                                             ; D69E: 4F | inh
L_D69F:
        STAA    $010C                                    ; D69F: B7 01 0C | ext
        ANDB    #$07                                     ; D6A2: C4 07 | imm8
        STAB    $0105                                    ; D6A4: F7 01 05 | ext
        LDAA    $02BB                                    ; D6A7: B6 02 BB | ext
        STAA    $0116                                    ; D6AA: B7 01 16 | ext
L_D6AD:
        BRCLR   $46,$08,L_D6CA                           ; D6AD: 13 46 08 19 | dirbitrel
        BRCLR   $45,$02,L_D6BA                           ; D6B1: 13 45 02 05 | dirbitrel
        LDD     $028A                                    ; D6B5: FC 02 8A | ext
        BEQ     L_D6CA                                   ; D6B8: 27 10 | rel
L_D6BA:
        CLRA                                             ; D6BA: 4F | inh
        STAA    $02B9                                    ; D6BB: B7 02 B9 | ext
        STAA    $010C                                    ; D6BE: B7 01 0C | ext
        STAA    $0105                                    ; D6C1: B7 01 05 | ext
        STAA    $0116                                    ; D6C4: B7 01 16 | ext
        BCLR    $46,$08                                  ; D6C7: 15 46 08 | dirbit
L_D6CA:
        BRCLR   $45,$01,L_D6EE                           ; D6CA: 13 45 01 20 | dirbitrel
        LDAA    $02AE                                    ; D6CE: B6 02 AE | ext
        CMPA    #$04                                     ; D6D1: 81 04 | imm8
        BNE     L_D6EE                                   ; D6D3: 26 19 | rel
        BSET    $46,$10                                  ; D6D5: 14 46 10 | dirbit
        LDAA    $02B1                                    ; D6D8: B6 02 B1 | ext
        BITA    #$10                                     ; D6DB: 85 10 | imm8
        BEQ     L_D6EB                                   ; D6DD: 27 0C | rel
        BRSET   $E2,$10,L_D6EE                           ; D6DF: 12 E2 10 0B | dirbitrel
        JSR     L_6000                                   ; D6E3: BD 60 00 | ext
        BSET    $E2,$10                                  ; D6E6: 14 E2 10 | dirbit
        BRA     L_D6EE                                   ; D6E9: 20 03 | rel
L_D6EB:
        BCLR    $E2,$10                                  ; D6EB: 15 E2 10 | dirbit
L_D6EE:
        BRSET   $46,$02,L_D6FD                           ; D6EE: 12 46 02 0B | dirbitrel
        BRCLR   $46,$10,L_D709                           ; D6F2: 13 46 10 13 | dirbitrel
        LDAA    $02B1                                    ; D6F6: B6 02 B1 | ext
        BITA    #$40                                     ; D6F9: 85 40 | imm8
        BEQ     L_D709                                   ; D6FB: 27 0C | rel
L_D6FD:
        BRSET   $E2,$80,L_D70C                           ; D6FD: 12 E2 80 0B | dirbitrel
        JSR     L_E95F                                   ; D701: BD E9 5F | ext
        BSET    $E2,$80                                  ; D704: 14 E2 80 | dirbit
        BRA     L_D70C                                   ; D707: 20 03 | rel
L_D709:
        BCLR    $E2,$80                                  ; D709: 15 E2 80 | dirbit
L_D70C:
        BRCLR   $46,$01,L_D71C                           ; D70C: 13 46 01 0C | dirbitrel
        BRSET   $E2,$40,L_D71F                           ; D710: 12 E2 40 0B | dirbitrel
        JSR     L_E9AA                                   ; D714: BD E9 AA | ext
        BSET    $E2,$40                                  ; D717: 14 E2 40 | dirbit
        BRA     L_D71F                                   ; D71A: 20 03 | rel
L_D71C:
        BCLR    $E2,$40                                  ; D71C: 15 E2 40 | dirbit
L_D71F:
        BRCLR   $46,$10,L_D735                           ; D71F: 13 46 10 12 | dirbitrel
        BRCLR   $45,$01,L_D72C                           ; D723: 13 45 01 05 | dirbitrel
        LDD     $028A                                    ; D727: FC 02 8A | ext
        BEQ     L_D735                                   ; D72A: 27 09 | rel
L_D72C:
        BCLR    $46,$10                                  ; D72C: 15 46 10 | dirbit
        CLR     $02AE                                    ; D72F: 7F 02 AE | ext
        BCLR    $5B,$04                                  ; D732: 15 5B 04 | dirbit
L_D735:
        RTS                                              ; D735: 39 | inh
        FCB     $CE,$9C,$79,$1F,$19,$08,$04,$12,$26,$08,$09,$12,$43,$80,$21,$B6 ; D736: CE 9C 79 1F 19 08 04 12 26 08 09 12 43 80 21 B6 | unclassified
        FCB     $01,$00,$26,$1C,$F6,$01,$05,$26,$04,$C6,$01,$D7,$B1,$B6,$01,$16 ; D746: 01 00 26 1C F6 01 05 26 04 C6 01 D7 B1 B6 01 16 | unclassified
        FCB     $26,$05,$86,$00,$B7,$01,$46,$B6,$01,$0C,$26,$04,$4F,$5F,$DD,$F2 ; D756: 26 05 86 00 B7 01 46 B6 01 0C 26 04 4F 5F DD F2 | unclassified
        FCB     $15,$70,$60,$D6,$B1,$27,$09,$5A,$27,$09,$14,$70,$40,$5A,$27,$03 ; D766: 15 70 60 D6 B1 27 09 5A 27 09 14 70 40 5A 27 03 | unclassified
        FCB     $14,$70,$20,$12,$EA,$80,$28,$96,$78,$27,$21,$15,$6F,$40,$CE,$00 ; D776: 14 70 20 12 EA 80 28 96 78 27 21 15 6F 40 CE 00 | unclassified
        FCB     $09,$18,$CE,$9C,$69,$E6,$21,$18,$E5,$21,$26,$0C,$18,$09,$09,$26 ; D786: 09 18 CE 9C 69 E6 21 18 E5 21 26 0C 18 09 09 26 | unclassified
        FCB     $F4,$D6,$F9,$27,$0A,$5A,$20,$02,$C6,$30,$D7,$F9,$14,$6F,$40,$14 ; D796: F4 D6 F9 27 0A 5A 20 02 C6 30 D7 F9 14 6F 40 14 | unclassified
        FCB     $70,$01,$13,$EC,$08,$17,$FC,$3F,$E0,$12,$43,$02,$06,$01,$01,$01 ; D7A6: 70 01 13 EC 08 17 FC 3F E0 12 43 02 06 01 01 01 | unclassified
        FCB     $FC,$3F,$C6,$CE,$00,$91,$E7,$06,$6F,$03,$15,$EC,$08,$15,$44,$40 ; D7B6: FC 3F C6 CE 00 91 E7 06 6F 03 15 EC 08 15 44 40 | unclassified
        FCB     $DC,$F2,$13,$5A,$80,$05,$CC,$00,$00,$DD,$F2,$27,$2D,$14,$44,$40 ; D7C6: DC F2 13 5A 80 05 CC 00 00 DD F2 27 2D 14 44 40 | unclassified
        FCB     $1A,$83,$00,$FA,$24,$05,$CC,$00,$00,$20,$1F,$1A,$83,$01,$F4,$24 ; D7D6: 1A 83 00 FA 24 05 CC 00 00 20 1F 1A 83 01 F4 24 | unclassified
        FCB     $05,$CC,$01,$F4,$20,$14,$1A,$83,$FF,$06,$25,$05,$CC,$FF,$FF,$20 ; D7E6: 05 CC 01 F4 20 14 1A 83 FF 06 25 05 CC FF FF 20 | unclassified
        FCB     $09,$1A,$83,$FE,$0C,$23,$03,$CC,$FE,$0C,$04,$04,$04,$04,$DD,$F0 ; D7F6: 09 1A 83 FE 0C 23 03 CC FE 0C 04 04 04 04 DD F0 | unclassified
        FCB     $96,$B1,$97,$AC,$39,$CE,$80,$0D,$1F,$00,$01,$08,$13,$73,$80,$04 ; D806: 96 B1 97 AC 39 CE 80 0D 1F 00 01 08 13 73 80 04 | unclassified
        FCB     $13,$E8,$34,$06,$86,$FF,$B7,$01,$BD,$39,$15,$7C,$04,$B6,$86,$27 ; D816: 13 E8 34 06 86 FF B7 01 BD 39 15 7C 04 B6 86 27 | unclassified
        FCB     $B0,$01,$B2,$24,$04,$40,$14,$7C,$04,$B7,$01,$B7,$13,$43,$40,$05 ; D826: B0 01 B2 24 04 40 14 7C 04 B7 01 B7 13 43 40 05 | unclassified
        FCB     $BD,$58,$09,$25,$E1,$B6,$86,$29,$27,$43,$FC,$01,$5F,$B0,$86,$29 ; D836: BD 58 09 25 E1 B6 86 29 27 43 FC 01 5F B0 86 29 | unclassified
        FCB     $25,$20,$BD,$E9,$E2,$B7,$01,$B8,$14,$7C,$40,$12,$7C,$80,$29,$B6 ; D846: 25 20 BD E9 E2 B7 01 B8 14 7C 40 12 7C 80 29 B6 | unclassified
        FCB     $86,$34,$B1,$01,$6A,$25,$03,$B6,$01,$6A,$B7,$01,$AA,$14,$7C,$80 ; D856: 86 34 B1 01 6A 25 03 B6 01 6A B7 01 AA 14 7C 80 | unclassified
        FCB     $20,$16,$40,$50,$82,$00,$BD,$E9,$E2,$B7,$01,$B8,$15,$7C,$40,$13 ; D866: 20 16 40 50 82 00 BD E9 E2 B7 01 B8 15 7C 40 13 | unclassified
        FCB     $7C,$80,$0A,$B1,$86,$2A,$24,$05,$15,$7C,$13,$20,$03,$15,$7C,$80 ; D876: 7C 80 0A B1 86 2A 24 05 15 7C 13 20 03 15 7C 80 | unclassified
        FCB     $13,$7C,$04,$17,$D6,$7C,$C5,$81,$26,$0B,$B6,$01,$6A,$B1,$01,$AA ; D886: 13 7C 04 17 D6 7C C5 81 26 0B B6 01 6A B1 01 AA | unclassified
        FCB     $22,$03,$B7,$01,$AA,$14,$7C,$01,$15,$7C,$12,$D6,$7C,$C5,$81,$26 ; D896: 22 03 B7 01 AA 14 7C 01 15 7C 12 D6 7C C5 81 26 | unclassified
        FCB     $03,$7E,$D9,$40,$CE,$86,$3B,$B6,$01,$BD,$44,$BD,$EB,$E0,$F6,$01 ; D8A6: 03 7E D9 40 CE 86 3B B6 01 BD 44 BD EB E0 F6 01 | unclassified
        FCB     $B8,$CE,$86,$32,$13,$7C,$01,$04,$08,$F6,$01,$B7,$3D,$BD,$E9,$DF ; D8B6: B8 CE 86 32 13 7C 01 04 08 F6 01 B7 3D BD E9 DF | unclassified
        FCB     $FD,$01,$AE,$A6,$00,$CE,$01,$AE,$BD,$EC,$B3,$FD,$01,$AE,$B6,$86 ; D8C6: FD 01 AE A6 00 CE 01 AE BD EC B3 FD 01 AE B6 86 | unclassified
        FCB     $30,$F6,$01,$B7,$3D,$BD,$E9,$E2,$FD,$01,$B4,$7F,$01,$B6,$13,$7C ; D8D6: 30 F6 01 B7 3D BD E9 E2 FD 01 B4 7F 01 B6 13 7C | unclassified
        FCB     $80,$14,$B6,$01,$B8,$F6,$86,$31,$3D,$BD,$E9,$DC,$B7,$01,$B6,$12 ; D8E6: 80 14 B6 01 B8 F6 86 31 3D BD E9 DC B7 01 B6 12 | unclassified
        FCB     $7C,$04,$03,$FD,$01,$B4,$D6,$7C,$C5,$44,$27,$26,$FC,$01,$AA,$B3 ; D8F6: 7C 04 03 FD 01 B4 D6 7C C5 44 27 26 FC 01 AA B3 | unclassified
        FCB     $01,$AE,$25,$05,$B1,$86,$35,$24,$06,$B6,$86,$35,$7E,$D9,$BE,$FD ; D906: 01 AE 25 05 B1 86 35 24 06 B6 86 35 7E D9 BE FD | unclassified
        FCB     $01,$AA,$B3,$01,$B4,$25,$05,$B1,$86,$35,$24,$03,$B6,$86,$35,$7E ; D916: 01 AA B3 01 B4 25 05 B1 86 35 24 03 B6 86 35 7E | unclassified
        FCB     $D9,$C2,$FC,$01,$AA,$F3,$01,$AE,$24,$03,$CC,$FF,$FF,$FD,$01,$AA ; D926: D9 C2 FC 01 AA F3 01 AE 24 03 CC FF FF FD 01 AA | unclassified
        FCB     $F3,$01,$B4,$24,$02,$86,$FF,$7E,$D9,$C2,$7F,$01,$B6,$12,$7C,$02 ; D936: F3 01 B4 24 02 86 FF 7E D9 C2 7F 01 B6 12 7C 02 | unclassified
        FCB     $26,$B6,$01,$B1,$2B,$45,$81,$20,$23,$02,$86,$20,$CE,$86,$41,$BD ; D946: 26 B6 01 B1 2B 45 81 20 23 02 86 20 CE 86 41 BD | unclassified
        FCB     $EB,$FD,$B1,$01,$B2,$24,$34,$14,$7C,$02,$B6,$86,$34,$B1,$01,$6A ; D956: EB FD B1 01 B2 24 34 14 7C 02 B6 86 34 B1 01 6A | unclassified
        FCB     $23,$4E,$B6,$01,$6A,$20,$49,$12,$7C,$10,$06,$4F,$B0,$01,$B1,$2D ; D966: 23 4E B6 01 6A 20 49 12 7C 10 06 4F B0 01 B1 2D | unclassified
        FCB     $1E,$14,$7C,$10,$B6,$01,$BD,$F6,$86,$39,$B1,$86,$38,$24,$03,$F6 ; D976: 1E 14 7C 10 B6 01 BD F6 86 39 B1 86 38 24 03 F6 | unclassified
        FCB     $86,$3A,$B6,$01,$B7,$3D,$F3,$01,$AA,$24,$2E,$86,$FF,$20,$29,$CE ; D986: 86 3A B6 01 B7 3D F3 01 AA 24 2E 86 FF 20 29 CE | unclassified
        FCB     $86,$4D,$B6,$02,$49,$81,$80,$23,$02,$86,$80,$44,$BD,$EC,$08,$F6 ; D996: 86 4D B6 02 49 81 80 23 02 86 80 44 BD EC 08 F6 | unclassified
        FCB     $01,$B1,$3D,$BD,$E9,$E2,$16,$B6,$01,$AA,$10,$F6,$01,$AB,$25,$05 ; D9A6: 01 B1 3D BD E9 E2 16 B6 01 AA 10 F6 01 AB 25 05 | unclassified
        FCB     $B1,$86,$36,$24,$03,$B6,$86,$36,$5F,$FD,$01,$AA,$D6,$7C,$C5,$84 ; D9B6: B1 86 36 24 03 B6 86 36 5F FD 01 AA D6 7C C5 84 | unclassified
        FCB     $27,$1A,$12,$7C,$40,$09,$BB,$01,$B6,$24,$11,$86,$FF,$20,$0D,$B0 ; D9C6: 27 1A 12 7C 40 09 BB 01 B6 24 11 86 FF 20 0D B0 | unclassified
        FCB     $01,$B6,$25,$05,$B1,$86,$35,$24,$03,$B6,$86,$35,$B7,$01,$BD,$C5 ; D9D6: 01 B6 25 05 B1 86 35 24 03 B6 86 35 B7 01 BD C5 | unclassified
        FCB     $11,$27,$14,$F6,$01,$AC,$26,$0F,$13,$7C,$01,$08,$B6,$01,$B2,$B1 ; D9E6: 11 27 14 F6 01 AC 26 0F 13 7C 01 08 B6 01 B2 B1 | unclassified
        FCB     $86,$28,$24,$03,$15,$7C,$13,$39,$F6,$01,$BD,$F0,$01,$6A,$24,$01 ; D9F6: 86 28 24 03 15 7C 13 39 F6 01 BD F0 01 6A 24 01 | unclassified
        FCB     $50,$F7,$01,$BE,$CE,$86,$52,$B6,$01,$BE,$BD,$EB,$FD,$F6,$01,$BE ; DA06: 50 F7 01 BE CE 86 52 B6 01 BE BD EB FD F6 01 BE | unclassified
        FCB     $3D,$BD,$E9,$E2,$FD,$01,$B9,$CE,$86,$5C,$B6,$01,$BE,$BD,$EB,$FD ; DA16: 3D BD E9 E2 FD 01 B9 CE 86 5C B6 01 BE BD EB FD | unclassified
        FCB     $F6,$01,$BE,$3D,$FD,$01,$BB,$8F,$B6,$01,$BD,$B1,$01,$6A,$8F,$24 ; DA26: F6 01 BE 3D FD 01 BB 8F B6 01 BD B1 01 6A 8F 24 | unclassified
        FCB     $19,$F3,$01,$AC,$24,$03,$CC,$FF,$00,$FD,$01,$AC,$F3,$01,$B9,$25 ; DA36: 19 F3 01 AC 24 03 CC FF 00 FD 01 AC F3 01 B9 25 | unclassified
        FCB     $05,$C3,$00,$80,$24,$17,$86,$FF,$20,$13,$FC,$01,$AC,$B3,$01,$BB ; DA46: 05 C3 00 80 24 17 86 FF 20 13 FC 01 AC B3 01 BB | unclassified
        FCB     $24,$02,$4F,$5F,$FD,$01,$AC,$B3,$01,$B9,$24,$E5,$4F,$F6,$01,$BD ; DA56: 24 02 4F 5F FD 01 AC B3 01 B9 24 E5 4F F6 01 BD | unclassified
        FCB     $C1,$FF,$26,$03,$7F,$01,$AC,$16,$13,$75,$10,$03,$5F,$20,$0E,$13 ; DA66: C1 FF 26 03 7F 01 AC 16 13 75 10 03 5F 20 0E 13 | unclassified
        FCB     $46,$10,$0A,$B6,$02,$B3,$85,$01,$27,$03,$F6,$02,$B4,$86,$1F,$FD ; DA76: 46 10 0A B6 02 B3 85 01 27 03 F6 02 B4 86 1F FD | unclassified
        FCB     $08,$0C,$39                              ; DA86: 08 0C 39 | unclassified
L_DA89:
        LDX     #$3000                                   ; DA89: CE 30 00 | imm16
        LDAA    #$02                                     ; DA8C: 86 02 | imm8
        JSR     L_E8EC                                   ; DA8E: BD E8 EC | ext
        LDAA    #$01                                     ; DA91: 86 01 | imm8
        SEI                                              ; DA93: 0F | inh
        JSR     L_E8D9                                   ; DA94: BD E8 D9 | ext
        LDAB    $34,X                                    ; DA97: E6 34 | ix
        CLI                                              ; DA99: 0E | inh
        LDAA    $B4                                      ; DA9A: 96 B4 | dir
        STAB    $B4                                      ; DA9C: D7 B4 | dir
        SBA                                              ; DA9E: 10 | inh
        BCC     L_DAA2                                   ; DA9F: 24 01 | rel
        CLRA                                             ; DAA1: 4F | inh
L_DAA2:
        STAA    $B5                                      ; DAA2: 97 B5 | dir
        RTS                                              ; DAA4: 39 | inh
        FCB     $01,$01                                  ; DAA5: 01 01 | unclassified
L_DAA7:
        BCLR    $74,$18                                  ; DAA7: 15 74 18 | dirbit
        LDAA    $019C                                    ; DAAA: B6 01 9C | ext
        CMPA    #$28                                     ; DAAD: 81 28 | imm8
        BCS     L_DABA                                   ; DAAF: 25 09 | rel
        CMPA    #$64                                     ; DAB1: 81 64 | imm8
        BCC     L_DABF                                   ; DAB3: 24 0A | rel
        BSET    $74,$08                                  ; DAB5: 14 74 08 | dirbit
        BRA     L_DABF                                   ; DAB8: 20 05 | rel
L_DABA:
        BSET    $74,$10                                  ; DABA: 14 74 10 | dirbit
        BRA     L_DABF                                   ; DABD: 20 00 | rel
L_DABF:
        JMP     L_ECF5                                   ; DABF: 7E EC F5 | ext
L_DAC2:
        BRSET   $73,$80,L_DAD5                           ; DAC2: 12 73 80 0F | dirbitrel
        LDAA    $0249                                    ; DAC6: B6 02 49 | ext
        STAA    $50                                      ; DAC9: 97 50 | dir
        CLRB                                             ; DACB: 5F | inh
        LDAA    $82AA                                    ; DACC: B6 82 AA | ext
        STD     $0165                                    ; DACF: FD 01 65 | ext
        STAA    $019F                                    ; DAD2: B7 01 9F | ext
L_DAD5:
        JMP     L_DAD8                                   ; DAD5: 7E DA D8 | ext
L_DAD8:
        LDAA    $02D0                                    ; DAD8: B6 02 D0 | ext
        BEQ     L_DAE0                                   ; DADB: 27 03 | rel
        BSET    $41,$10                                  ; DADD: 14 41 10 | dirbit
L_DAE0:
        LDX     #$3000                                   ; DAE0: CE 30 00 | imm16
        BSET    $22,X,$20                                ; DAE3: 1C 22 20 | ixbit
        LDD     $3FFC                                    ; DAE6: FC 3F FC | ext
        ANDB    #$FA                                     ; DAE9: C4 FA | imm8
        ORAB    #$3A                                     ; DAEB: CA 3A | imm8
        ORAA    #$B9                                     ; DAED: 8A B9 | imm8
        NOP                                              ; DAEF: 01 | inh
        NOP                                              ; DAF0: 01 | inh
        NOP                                              ; DAF1: 01 | inh
        JSR     L_42F2                                   ; DAF2: BD 42 F2 | ext
        BCLR    $70,$82                                  ; DAF5: 15 70 82 | dirbit
        JMP     L_409B                                   ; DAF8: 7E 40 9B | ext
        FCB     $A7,$0D,$A7,$2C,$A7,$28,$A7,$3E,$A7,$5C,$A7,$03,$86,$20,$A7,$21 ; DAFB: A7 0D A7 2C A7 28 A7 3E A7 5C A7 03 86 20 A7 21 | unclassified
        FCB     $86,$40,$A7,$26,$86,$38,$A7,$01,$86,$3C,$A7,$09,$86,$04,$A7,$2B ; DB0B: 86 40 A7 26 86 38 A7 01 86 3C A7 09 86 04 A7 2B | unclassified
        FCB     $86,$05,$A7,$5D,$86,$06,$A7,$5F,$86,$40,$A7,$5E,$86,$F0,$B7,$08 ; DB1B: 86 05 A7 5D 86 06 A7 5F 86 40 A7 5E 86 F0 B7 08 | unclassified
        FCB     $01,$86,$FF,$B7,$08,$03,$86,$00,$B7,$08,$05,$39 ; DB2B: 01 86 FF B7 08 03 86 00 B7 08 05 39 | unclassified
L_DB37:
        LDX     $0165                                    ; DB37: FE 01 65 | ext
        LDAB    $85CD                                    ; DB3A: F6 85 CD | ext
        LDAA    $019F                                    ; DB3D: B6 01 9F | ext
        JSR     L_EBA8                                   ; DB40: BD EB A8 | ext
        STD     $0165                                    ; DB43: FD 01 65 | ext
        CLRB                                             ; DB46: 5F | inh
        LDAA    $0249                                    ; DB47: B6 02 49 | ext
        CMPA    $85D0                                    ; DB4A: B1 85 D0 | ext
        BCS     L_DB7E                                   ; DB4D: 25 2F | rel
        BRSET   $EA,$01,L_DB7E                           ; DB4F: 12 EA 01 2B | dirbitrel
        BRCLR   $3E,$20,L_DB62                           ; DB53: 13 3E 20 0B | dirbitrel
        LDAB    $021D                                    ; DB57: F6 02 1D | ext
        CMPB    $85D1                                    ; DB5A: F1 85 D1 | ext
        BHI     L_DB7E                                   ; DB5D: 22 1F | rel
        INCB                                             ; DB5F: 5C | inh
        BRA     L_DB79                                   ; DB60: 20 17 | rel
L_DB62:
        LDAA    $DD                                      ; DB62: 96 DD | dir
        CMPA    $85CE                                    ; DB64: B1 85 CE | ext
        BHI     L_DB7E                                   ; DB67: 22 15 | rel
        LDAA    $0159                                    ; DB69: B6 01 59 | ext
        CMPA    $85CF                                    ; DB6C: B1 85 CF | ext
        BCS     L_DB7E                                   ; DB6F: 25 0D | rel
        BRSET   $74,$02,L_DB79                           ; DB71: 12 74 02 04 | dirbitrel
        BRSET   $3F,$80,L_DB7E                           ; DB75: 12 3F 80 05 | dirbitrel
L_DB79:
        BSET    $63,$01                                  ; DB79: 14 63 01 | dirbit
        BRA     L_DB81                                   ; DB7C: 20 03 | rel
L_DB7E:
        BCLR    $63,$01                                  ; DB7E: 15 63 01 | dirbit
L_DB81:
        STAB    $021D                                    ; DB81: F7 02 1D | ext
        BRA     L_DB86                                   ; DB84: 20 00 | rel
L_DB86:
        LDY     #$800B                                   ; DB86: 18 CE 80 0B | imm16
        CLRB                                             ; DB8A: 5F | inh
        LDAA    $019E                                    ; DB8B: B6 01 9E | ext
        CMPA    #$AB                                     ; DB8E: 81 AB | imm8
        BCS     L_DB9B                                   ; DB90: 25 09 | rel
        BRSET   $75,$10,L_DBAF                           ; DB92: 12 75 10 19 | dirbitrel
        BSET    $75,$10                                  ; DB96: 14 75 10 | dirbit
        BRA     L_DB9E                                   ; DB99: 20 03 | rel
L_DB9B:
        BCLR    $75,$10                                  ; DB9B: 15 75 10 | dirbit
L_DB9E:
        BRSET   $73,$80,L_DBB2                           ; DB9E: 12 73 80 10 | dirbitrel
        BRSET   $EA,$80,L_DBAA                           ; DBA2: 12 EA 80 04 | dirbitrel
        LDAA    #$04                                     ; DBA6: 86 04 | imm8
        BRA     L_DBC2                                   ; DBA8: 20 18 | rel
L_DBAA:
        LDAA    #$FF                                     ; DBAA: 86 FF | imm8
        DECB                                             ; DBAC: 5A | inh
        BRA     L_DBC2                                   ; DBAD: 20 13 | rel
L_DBAF:
        CLRA                                             ; DBAF: 4F | inh
        BRA     L_DBD5                                   ; DBB0: 20 23 | rel
L_DBB2:
        CLRA                                             ; DBB2: 4F | inh
        BRCLR   $63,$01,L_DBB9                           ; DBB3: 13 63 01 02 | dirbitrel
        ORAA    #$80                                     ; DBB7: 8A 80 | imm8
L_DBB9:
        BRCLR   $7C,$08,L_DBBF                           ; DBB9: 13 7C 08 02 | dirbitrel
        ORAA    #$04                                     ; DBBD: 8A 04 | imm8
L_DBBF:
        LDAB    $01A0                                    ; DBBF: F6 01 A0 | ext
L_DBC2:
        EORA    $800E                                    ; DBC2: B8 80 0E | ext
        BRCLR   $E9,$04,L_DBCF                           ; DBC5: 13 E9 04 06 | dirbitrel
        SUBB    $85A0                                    ; DBC9: F0 85 A0 | ext
        BCC     L_DBCF                                   ; DBCC: 24 01 | rel
        CLRB                                             ; DBCE: 5F | inh
L_DBCF:
        BRCLR   $00,Y,$10,L_DBD5                         ; DBCF: 18 1F 00 10 01 | iybitrel
        COMB                                             ; DBD4: 53 | inh
L_DBD5:
        BRCLR   $46,$10,L_DBE5                           ; DBD5: 13 46 10 0C | dirbitrel
        PSHA                                             ; DBD9: 36 | inh
        LDAA    $02B3                                    ; DBDA: B6 02 B3 | ext
        BITA    #$02                                     ; DBDD: 85 02 | imm8
        PULA                                             ; DBDF: 32 | inh
        BEQ     L_DBE5                                   ; DBE0: 27 03 | rel
        LDAB    $02B4                                    ; DBE2: F6 02 B4 | ext
L_DBE5:
        JMP     L_54C1                                   ; DBE5: 7E 54 C1 | ext
        FCB     $18,$1F,$00,$08,$06,$CE,$D0,$00,$3A,$3A,$3A,$3A ; DBE8: 18 1F 00 08 06 CE D0 00 3A 3A 3A 3A | unclassified
L_DBF4:
        STX     $0836                                    ; DBF4: FF 08 36 | ext
        LDX     #$D000                                   ; DBF7: CE D0 00 | imm16
        BRCLR   $46,$10,L_DC0E                           ; DBFA: 13 46 10 10 | dirbitrel
        LDAB    $02AF                                    ; DBFE: F6 02 AF | ext
        BITB    #$02                                     ; DC01: C5 02 | imm8
        BEQ     L_DC0E                                   ; DC03: 27 09 | rel
        LDAB    $02B0                                    ; DC05: F6 02 B0 | ext
        BITB    #$02                                     ; DC08: C5 02 | imm8
        BEQ     L_DC14                                   ; DC0A: 27 08 | rel
        BRA     L_DC11                                   ; DC0C: 20 03 | rel
L_DC0E:
        TSTA                                             ; DC0E: 4D | inh
        BPL     L_DC14                                   ; DC0F: 2A 03 | rel
L_DC11:
        LDX     #$FFFF                                   ; DC11: CE FF FF | imm16
L_DC14:
        STX     $0832                                    ; DC14: FF 08 32 | ext
        LDX     #$7F00                                   ; DC17: CE 7F 00 | imm16
        BRCLR   $46,$10,L_DC2E                           ; DC1A: 13 46 10 10 | dirbitrel
        LDAB    $02AF                                    ; DC1E: F6 02 AF | ext
        BITB    #$01                                     ; DC21: C5 01 | imm8
        BEQ     L_DC2E                                   ; DC23: 27 09 | rel
        LDAB    $02B0                                    ; DC25: F6 02 B0 | ext
        BITB    #$01                                     ; DC28: C5 01 | imm8
        BEQ     L_DC35                                   ; DC2A: 27 09 | rel
        BRA     L_DC32                                   ; DC2C: 20 04 | rel
L_DC2E:
        ANDA    #$04                                     ; DC2E: 84 04 | imm8
        BEQ     L_DC35                                   ; DC30: 27 03 | rel
L_DC32:
        LDX     #$7FFF                                   ; DC32: CE 7F FF | imm16
L_DC35:
        STX     $080E                                    ; DC35: FF 08 0E | ext
        RTS                                              ; DC38: 39 | inh
L_DC39:
        BRCLR   $02,$10,L_DC40                           ; DC39: 13 02 10 03 | dirbitrel
        JMP     L_DE9A                                   ; DC3D: 7E DE 9A | ext
L_DC40:
        JMP     L_5620                                   ; DC40: 7E 56 20 | ext
        FCB     $01,$01,$01,$01,$01,$7F,$01,$2A          ; DC43: 01 01 01 01 01 7F 01 2A | unclassified
L_DC4B:
        LDAA    $52                                      ; DC4B: 96 52 | dir
        LDX     #$861A                                   ; DC4D: CE 86 1A | imm16
        JSR     L_EC08                                   ; DC50: BD EC 08 | ext
        BRCLR   $40,$08,L_DC5A                           ; DC53: 13 40 08 03 | dirbitrel
        ADDA    $85EA                                    ; DC57: BB 85 EA | ext
L_DC5A:
        BRCLR   $46,$10,L_DC6A                           ; DC5A: 13 46 10 0C | dirbitrel
        LDAB    $02B5                                    ; DC5E: F6 02 B5 | ext
        ANDB    #$03                                     ; DC61: C4 03 | imm8
        CMPB    #$03                                     ; DC63: C1 03 | imm8
        BNE     L_DC6A                                   ; DC65: 26 03 | rel
        LDAA    $02B6                                    ; DC67: B6 02 B6 | ext
L_DC6A:
        STAA    $012D                                    ; DC6A: B7 01 2D | ext
        LDAA    $B5                                      ; DC6D: 96 B5 | dir
        CMPA    $85EC                                    ; DC6F: B1 85 EC | ext
        BCS     L_DC85                                   ; DC72: 25 11 | rel
        LDAA    $85EB                                    ; DC74: B6 85 EB | ext
        CMPA    $0121                                    ; DC77: B1 01 21 | ext
        BCS     L_DC82                                   ; DC7A: 25 06 | rel
        STAA    $0121                                    ; DC7C: B7 01 21 | ext
        CLR     $0122                                    ; DC7F: 7F 01 22 | ext
L_DC82:
        BSET    $40,$40                                  ; DC82: 14 40 40 | dirbit
L_DC85:
        BRSET   $40,$40,L_DC8C                           ; DC85: 12 40 40 03 | dirbitrel
        JMP     L_DD24                                   ; DC89: 7E DD 24 | ext
L_DC8C:
        LDX     $85F0                                    ; DC8C: FE 85 F0 | ext
        LDAB    $DE                                      ; DC8F: D6 DE | dir
        JMP     L_DC99                                   ; DC91: 7E DC 99 | ext
        FCB     $01,$01,$01,$01,$01                      ; DC94: 01 01 01 01 01 | unclassified
L_DC99:
        CMPB    $85F8                                    ; DC99: F1 85 F8 | ext
        LDAA    $85F3                                    ; DC9C: B6 85 F3 | ext
        BCS     L_DCAF                                   ; DC9F: 25 0E | rel
        LDX     $85F1                                    ; DCA1: FE 85 F1 | ext
        CMPB    $85F9                                    ; DCA4: F1 85 F9 | ext
        BCS     L_DCAC                                   ; DCA7: 25 03 | rel
        LDX     $85F2                                    ; DCA9: FE 85 F2 | ext
L_DCAC:
        LDAA    $85F4                                    ; DCAC: B6 85 F4 | ext
L_DCAF:
        BRSET   $44,$02,L_DCBB                           ; DCAF: 12 44 02 08 | dirbitrel
        BSET    $44,$02                                  ; DCB3: 14 44 02 | dirbit
        STAA    $0128                                    ; DCB6: B7 01 28 | ext
        BRA     L_DCE5                                   ; DCB9: 20 2A | rel
L_DCBB:
        LDAB    $0128                                    ; DCBB: F6 01 28 | ext
        BEQ     L_DCC6                                   ; DCBE: 27 06 | rel
        DECB                                             ; DCC0: 5A | inh
        STAB    $0128                                    ; DCC1: F7 01 28 | ext
        BRA     L_DCE5                                   ; DCC4: 20 1F | rel
L_DCC6:
        LDAA    $0127                                    ; DCC6: B6 01 27 | ext
        LDAB    $DE                                      ; DCC9: D6 DE | dir
        NOP                                              ; DCCB: 01 | inh
        CMPB    $5381                                    ; DCCC: F1 53 81 | ext
        BCS     L_DCD9                                   ; DCCF: 25 08 | rel
        CMPA    $85FA                                    ; DCD1: B1 85 FA | ext
        BHI     L_DCD9                                   ; DCD4: 22 03 | rel
        LDAA    $85FA                                    ; DCD6: B6 85 FA | ext
L_DCD9:
        PSHX                                             ; DCD9: 3C | inh
        PULB                                             ; DCDA: 33 | inh
        INS                                              ; DCDB: 31 | inh
        LDX     $0125                                    ; DCDC: FE 01 25 | ext
        JSR     L_EBA8                                   ; DCDF: BD EB A8 | ext
        STD     $0125                                    ; DCE2: FD 01 25 | ext
L_DCE5:
        LDAB    $0121                                    ; DCE5: F6 01 21 | ext
        BNE     L_DCED                                   ; DCE8: 26 03 | rel
        BCLR    $63,$20                                  ; DCEA: 15 63 20 | dirbit
L_DCED:
        LDAB    $85F5                                    ; DCED: F6 85 F5 | ext
        BRCLR   $63,$20,L_DCF7                           ; DCF0: 13 63 20 03 | dirbitrel
        LDAB    $85F6                                    ; DCF4: F6 85 F6 | ext
L_DCF7:
        CLRA                                             ; DCF7: 4F | inh
        LDX     $0121                                    ; DCF8: FE 01 21 | ext
        JSR     L_EBA8                                   ; DCFB: BD EB A8 | ext
        STD     $0121                                    ; DCFE: FD 01 21 | ext
        LDX     $0123                                    ; DD01: FE 01 23 | ext
        LDAB    $85F7                                    ; DD04: F6 85 F7 | ext
        CLRA                                             ; DD07: 4F | inh
        JSR     L_EBA8                                   ; DD08: BD EB A8 | ext
        STD     $0123                                    ; DD0B: FD 01 23 | ext
        ORAA    $0125                                    ; DD0E: BA 01 25 | ext
        ORAA    $0121                                    ; DD11: BA 01 21 | ext
        BNE     L_DD19                                   ; DD14: 26 03 | rel
        BCLR    $40,$40                                  ; DD16: 15 40 40 | dirbit
L_DD19:
        BRSET   $40,$20,L_DD2B                           ; DD19: 12 40 20 0E | dirbitrel
        LDAA    $012B                                    ; DD1D: B6 01 2B | ext
        BEQ     L_DD2F                                   ; DD20: 27 0D | rel
        BRA     L_DD2B                                   ; DD22: 20 07 | rel
L_DD24:
        BRCLR   $43,$40,L_DD2B                           ; DD24: 13 43 40 03 | dirbitrel
        JSR     $5815                                    ; DD28: BD 58 15 | ext
L_DD2B:
        BRSET   $73,$80,L_DD38                           ; DD2B: 12 73 80 09 | dirbitrel
L_DD2F:
        LDAA    $85DC                                    ; DD2F: B6 85 DC | ext
        STAA    $0129                                    ; DD32: B7 01 29 | ext
        JMP     L_DE9A                                   ; DD35: 7E DE 9A | ext
L_DD38:
        LDAA    $0129                                    ; DD38: B6 01 29 | ext
        BEQ     L_DD44                                   ; DD3B: 27 07 | rel
        DECA                                             ; DD3D: 4A | inh
        STAA    $0129                                    ; DD3E: B7 01 29 | ext
        JMP     L_DE9A                                   ; DD41: 7E DE 9A | ext
L_DD44:
        BRCLR   $46,$10,L_DD53                           ; DD44: 13 46 10 0B | dirbitrel
        LDX     #$02B1                                   ; DD48: CE 02 B1 | imm16
        BRCLR   $00,X,$02,L_DD53                         ; DD4B: 1F 00 02 04 | ixbitrel
        BRCLR   $01,X,$02,L_DD9A                         ; DD4F: 1F 01 02 47 | ixbitrel
L_DD53:
        BRCLR   $40,$80,L_DD63                           ; DD53: 13 40 80 0C | dirbitrel
        LDAA    $85D7                                    ; DD57: B6 85 D7 | ext
        ADDA    $85DF                                    ; DD5A: BB 85 DF | ext
        BCC     L_DD66                                   ; DD5D: 24 07 | rel
        LDAA    #$FF                                     ; DD5F: 86 FF | imm8
        BRA     L_DD66                                   ; DD61: 20 03 | rel
L_DD63:
        LDAA    $012D                                    ; DD63: B6 01 2D | ext
L_DD66:
        STAA    $012E                                    ; DD66: B7 01 2E | ext
        LDX     #$85D9                                   ; DD69: CE 85 D9 | imm16
        SUBA    $DF                                      ; DD6C: 90 DF | dir
        BHI     L_DD7C                                   ; DD6E: 22 0C | rel
        BSET    $75,$80                                  ; DD70: 14 75 80 | dirbit
        NEGA                                             ; DD73: 40 | inh
        CMPA    $85DD                                    ; DD74: B1 85 DD | ext
        BLS     L_DD87                                   ; DD77: 23 0E | rel
        INX                                              ; DD79: 08 | inh
        BRA     L_DD87                                   ; DD7A: 20 0B | rel
L_DD7C:
        INX                                              ; DD7C: 08 | inh
        INX                                              ; DD7D: 08 | inh
        BCLR    $75,$80                                  ; DD7E: 15 75 80 | dirbit
        CMPA    $85DE                                    ; DD81: B1 85 DE | ext
        BLS     L_DD87                                   ; DD84: 23 01 | rel
        INX                                              ; DD86: 08 | inh
L_DD87:
        LDAB    $00,X                                    ; DD87: E6 00 | ix
        STAB    $0129                                    ; DD89: F7 01 29 | ext
        CMPA    $85DF                                    ; DD8C: B1 85 DF | ext
        BLS     L_DD9A                                   ; DD8F: 23 09 | rel
        JMP     L_56EE                                   ; DD91: 7E 56 EE | ext
        FCB     $01,$01                                  ; DD94: 01 01 | unclassified
L_DD96:
        BRCLR   $40,$80,L_DDDC                           ; DD96: 13 40 80 42 | dirbitrel
L_DD9A:
        JMP     L_DE9A                                   ; DD9A: 7E DE 9A | ext
L_DD9D:
        LDAA    $016A                                    ; DD9D: B6 01 6A | ext
        CMPA    $85D8                                    ; DDA0: B1 85 D8 | ext
        BHI     L_DDDC                                   ; DDA3: 22 37 | rel
        BRSET   $40,$20,L_DDF2                           ; DDA5: 12 40 20 49 | dirbitrel
        CLRA                                             ; DDA9: 4F | inh
        LDAA    $012C                                    ; DDAA: B6 01 2C | ext
        BEQ     L_DDC0                                   ; DDAD: 27 11 | rel
        BRCLR   $04,$20,L_DDD9                           ; DDAF: 13 04 20 26 | dirbitrel
        LDAB    $0249                                    ; DDB3: F6 02 49 | ext
        CMPB    $85FF                                    ; DDB6: F1 85 FF | ext
        BLS     L_DDD9                                   ; DDB9: 23 1E | rel
        LDAA    $85EE                                    ; DDBB: B6 85 EE | ext
        BRA     L_DDC7                                   ; DDBE: 20 07 | rel
L_DDC0:
        BRA     L_DDF2                                   ; DDC0: 20 30 | rel
        FCB     $01,$01,$B6,$85,$EF                      ; DDC2: 01 01 B6 85 EF | unclassified
L_DDC7:
        BRSET   $40,$40,L_DDD9                           ; DDC7: 12 40 40 0E | dirbitrel
        LDAB    $012A                                    ; DDCB: F6 01 2A | ext
        CMPA    $DF                                      ; DDCE: 91 DF | dir
        BCC     L_DDD9                                   ; DDD0: 24 07 | rel
        INCB                                             ; DDD2: 5C | inh
        BNE     L_DDD6                                   ; DDD3: 26 01 | rel
        DECB                                             ; DDD5: 5A | inh
L_DDD6:
        STAB    $012A                                    ; DDD6: F7 01 2A | ext
L_DDD9:
        JMP     L_DE9A                                   ; DDD9: 7E DE 9A | ext
L_DDDC:
        LDAA    $012B                                    ; DDDC: B6 01 2B | ext
        BRCLR   $75,$80,L_DDE9                           ; DDDF: 13 75 80 06 | dirbitrel
        TSTA                                             ; DDE3: 4D | inh
        BEQ     L_DDEC                                   ; DDE4: 27 06 | rel
L_DDE6:
        DECA                                             ; DDE6: 4A | inh
        BRA     L_DDEC                                   ; DDE7: 20 03 | rel
L_DDE9:
        INCA                                             ; DDE9: 4C | inh
        BEQ     L_DDE6                                   ; DDEA: 27 FA | rel
L_DDEC:
        STAA    $012B                                    ; DDEC: B7 01 2B | ext
        JMP     L_DE9A                                   ; DDEF: 7E DE 9A | ext
L_DDF2:
        LDAA    $012A                                    ; DDF2: B6 01 2A | ext
        BEQ     L_DDFB                                   ; DDF5: 27 04 | rel
        DECA                                             ; DDF7: 4A | inh
        STAA    $012A                                    ; DDF8: B7 01 2A | ext
L_DDFB:
        BRCLR   $75,$80,L_DE29                           ; DDFB: 13 75 80 2A | dirbitrel
        LDAB    $012B                                    ; DDFF: F6 01 2B | ext
        BEQ     L_DE0A                                   ; DE02: 27 06 | rel
        DECB                                             ; DE04: 5A | inh
        STAB    $012B                                    ; DE05: F7 01 2B | ext
        BRA     L_DE43                                   ; DE08: 20 39 | rel
L_DE0A:
        BRCLR   $40,$08,L_DE22                           ; DE0A: 13 40 08 14 | dirbitrel
        LDAA    $0120                                    ; DE0E: B6 01 20 | ext
        LDAB    $07                                      ; DE11: D6 07 | dir
        CBA                                              ; DE13: 11 | inh
        BHI     L_DE1C                                   ; DE14: 22 06 | rel
        TSTB                                             ; DE16: 5D | inh
        BEQ     L_DE1A                                   ; DE17: 27 01 | rel
        DECB                                             ; DE19: 5A | inh
L_DE1A:
        STAB    $07                                      ; DE1A: D7 07 | dir
L_DE1C:
        TSTA                                             ; DE1C: 4D | inh
        BEQ     L_DE3D                                   ; DE1D: 27 1E | rel
        DECA                                             ; DE1F: 4A | inh
        BRA     L_DE31                                   ; DE20: 20 0F | rel
L_DE22:
        LDAA    $07                                      ; DE22: 96 07 | dir
        BEQ     L_DE3D                                   ; DE24: 27 17 | rel
        DECA                                             ; DE26: 4A | inh
        BRA     L_DE39                                   ; DE27: 20 10 | rel
L_DE29:
        JMP     L_56A5                                   ; DE29: 7E 56 A5 | ext
        FCB     $01                                      ; DE2C: 01 | unclassified
L_DE2D:
        LDAA    $0120                                    ; DE2D: B6 01 20 | ext
        INCA                                             ; DE30: 4C | inh
L_DE31:
        STAA    $0120                                    ; DE31: B7 01 20 | ext
        BRA     L_DE43                                   ; DE34: 20 0D | rel
L_DE36:
        LDAA    $07                                      ; DE36: 96 07 | dir
        INCA                                             ; DE38: 4C | inh
L_DE39:
        STAA    $07                                      ; DE39: 97 07 | dir
        BRA     L_DE43                                   ; DE3B: 20 06 | rel
L_DE3D:
        INC     >$0008                                   ; DE3D: 7C 00 08 | ext
        BCLR    $40,$03                                  ; DE40: 15 40 03 | dirbit
L_DE43:
        LDX     #$0007                                   ; DE43: CE 00 07 | imm16
        LDAB    $8575                                    ; DE46: F6 85 75 | ext
        BITB    #$20                                     ; DE49: C5 20 | imm8
        BEQ     L_DE51                                   ; DE4B: 27 04 | rel
        BRSET   $04,$40,L_DE83                           ; DE4D: 12 04 40 32 | dirbitrel
L_DE51:
        LDAB    $0120                                    ; DE51: F6 01 20 | ext
        SUBB    $07                                      ; DE54: D0 07 | dir
        BRSET   $40,$08,L_DE71                           ; DE56: 12 40 08 17 | dirbitrel
        LDX     #$0120                                   ; DE5A: CE 01 20 | imm16
        BCS     L_DE7D                                   ; DE5D: 25 1E | rel
        CMPB    $85E2                                    ; DE5F: F1 85 E2 | ext
        BCS     L_DE7D                                   ; DE62: 25 19 | rel
        CMPB    $85E3                                    ; DE64: F1 85 E3 | ext
        BLS     L_DE9A                                   ; DE67: 23 31 | rel
L_DE69:
        TST     $00,X                                    ; DE69: 6D 00 | ix
        BEQ     L_DE9A                                   ; DE6B: 27 2D | rel
L_DE6D:
        DEC     $00,X                                    ; DE6D: 6A 00 | ix
        BRA     L_DE9A                                   ; DE6F: 20 29 | rel
L_DE71:
        BCS     L_DE69                                   ; DE71: 25 F6 | rel
        CMPB    $85E2                                    ; DE73: F1 85 E2 | ext
        BCS     L_DE69                                   ; DE76: 25 F1 | rel
        CMPB    $85E3                                    ; DE78: F1 85 E3 | ext
        BLS     L_DE9A                                   ; DE7B: 23 1D | rel
L_DE7D:
        INC     $00,X                                    ; DE7D: 6C 00 | ix
        BEQ     L_DE6D                                   ; DE7F: 27 EC | rel
        BRA     L_DE9A                                   ; DE81: 20 17 | rel
L_DE83:
        LDAB    $85E1                                    ; DE83: F6 85 E1 | ext
        BRCLR   $40,$08,L_DE94                           ; DE86: 13 40 08 0A | dirbitrel
        LDX     #$0120                                   ; DE8A: CE 01 20 | imm16
        ADDB    $85D3                                    ; DE8D: FB 85 D3 | ext
        BCC     L_DE94                                   ; DE90: 24 02 | rel
        LDAB    #$FF                                     ; DE92: C6 FF | imm8
L_DE94:
        CMPB    $00,X                                    ; DE94: E1 00 | ix
        BLS     L_DE9A                                   ; DE96: 23 02 | rel
        STAB    $00,X                                    ; DE98: E7 00 | ix
L_DE9A:
        JMP     L_ED02                                   ; DE9A: 7E ED 02 | ext
L_DE9D:
        BRSET   $02,$10,L_DEBF                           ; DE9D: 12 02 10 1E | dirbitrel
        LDX     #$5311                                   ; DEA1: CE 53 11 | imm16
        LDAA    $DE                                      ; DEA4: 96 DE | dir
        LDAB    #$10                                     ; DEA6: C6 10 | imm8
        JSR     L_EC08                                   ; DEA8: BD EC 08 | ext
        LDAB    $0198                                    ; DEAB: F6 01 98 | ext
        MUL                                              ; DEAE: 3D | inh
        ADCA    #$00                                     ; DEAF: 89 00 | imm8
        NEGA                                             ; DEB1: 40 | inh
        BNE     L_DEB6                                   ; DEB2: 26 02 | rel
        LDAA    #$FF                                     ; DEB4: 86 FF | imm8
L_DEB6:
        ADDA    $0198                                    ; DEB6: BB 01 98 | ext
        BCS     L_DEBC                                   ; DEB9: 25 01 | rel
        CLRA                                             ; DEBB: 4F | inh
L_DEBC:
        STAA    $0198                                    ; DEBC: B7 01 98 | ext
L_DEBF:
        JMP     L_4540                                   ; DEBF: 7E 45 40 | ext
        FCB     $84,$10,$27,$33,$CE,$30,$00,$86,$00,$BD,$E8,$EC,$86,$00,$0F,$BD ; DEC2: 84 10 27 33 CE 30 00 86 00 BD E8 EC 86 00 0F BD | unclassified
        FCB     $E8,$D9,$A6,$34,$0E,$B1,$85,$B4,$22,$05,$B1,$85,$B5,$24,$12,$B6 ; DED2: E8 D9 A6 34 0E B1 85 B4 22 05 B1 85 B5 24 12 B6 | unclassified
        FCB     $01,$97,$B1,$85,$B3,$22,$05,$7C,$01,$97,$20,$0B,$14,$E9,$40,$20 ; DEE2: 01 97 B1 85 B3 22 05 7C 01 97 20 0B 14 E9 40 20 | unclassified
        FCB     $06,$15,$E9,$40,$7F,$01,$97,$7E,$D8,$0B  ; DEF2: 06 15 E9 40 7F 01 97 7E D8 0B | unclassified
L_DEFC:
        JMP     L_5493                                   ; DEFC: 7E 54 93 | ext
        FCB     $A6,$00,$B1,$02,$49,$22,$4E,$A6,$06,$13,$65,$10,$02,$A6,$05,$B1 ; DEFF: A6 00 B1 02 49 22 4E A6 06 13 65 10 02 A6 05 B1 | unclassified
        FCB     $01,$53,$25,$05,$15,$65,$10,$20,$3C,$14,$65,$10,$96,$E8,$85,$24 ; DF0F: 01 53 25 05 15 65 10 20 3C 14 65 10 96 E8 85 24 | unclassified
        FCB     $26,$15,$A6,$04,$13,$65,$20,$02,$A6,$03,$B1,$01,$6A,$25,$05,$15 ; DF1F: 26 15 A6 04 13 65 20 02 A6 03 B1 01 6A 25 05 15 | unclassified
        FCB     $65,$20,$20,$21,$14,$65,$20,$7D,$80,$0C,$2B,$09,$12,$04,$40,$20 ; DF2F: 65 20 20 21 14 65 20 7D 80 0C 2B 09 12 04 40 20 | unclassified
        FCB     $F6,$01,$5F,$20,$02,$D6,$DE,$A6,$02,$13,$65,$40,$02,$A6,$01,$11 ; DF3F: F6 01 5F 20 02 D6 DE A6 02 13 65 40 02 A6 01 11 | unclassified
        FCB     $23,$0B,$15,$65,$40,$4F,$20,$6A,$15,$65,$04,$20,$F8,$14,$65,$40 ; DF4F: 23 0B 15 65 40 4F 20 6A 15 65 04 20 F8 14 65 40 | unclassified
        FCB     $A6,$0A,$12,$65,$04,$02,$A6,$0B,$B1,$01,$5D,$25,$EB,$14,$65,$04 ; DF5F: A6 0A 12 65 04 02 A6 0B B1 01 5D 25 EB 14 65 04 | unclassified
        FCB     $F6,$81,$B4,$F1,$01,$6A,$25,$DD,$CE,$81,$B5,$BD,$EB,$D4,$44,$16 ; DF6F: F6 81 B4 F1 01 6A 25 DD CE 81 B5 BD EB D4 44 16 | unclassified
        FCB     $96,$DE,$81,$A0,$23,$02,$86,$A0,$BD,$EC,$25,$36,$CE,$82,$0A,$B6 ; DF7F: 96 DE 81 A0 23 02 86 A0 BD EC 25 36 CE 82 0A B6 | unclassified
        FCB     $02,$49,$C6,$50,$BD,$EB,$E1,$33,$3D,$05,$24,$02,$86,$FF,$36,$17 ; DF8F: 02 49 C6 50 BD EB E1 33 3D 05 24 02 86 FF 36 17 | unclassified
        FCB     $CE,$82,$12,$BD,$EA,$56,$16,$B6,$01,$53,$44,$BD,$EC,$25,$33,$3D ; DF9F: CE 82 12 BD EA 56 16 B6 01 53 44 BD EC 25 33 3D | unclassified
        FCB     $05,$24,$02,$86,$FF,$36,$B6,$01,$A0,$5F,$8F,$32,$F6,$81,$B0,$BD ; DFAF: 05 24 02 86 FF 36 B6 01 A0 5F 8F 32 F6 81 B0 BD | unclassified
        FCB     $EB,$A8,$B7,$01,$A0,$13,$43,$40,$03,$BD,$58,$18,$C6,$A0,$3D,$89 ; DFBF: EB A8 B7 01 A0 13 43 40 03 BD 58 18 C6 A0 3D 89 | unclassified
        FCB     $00,$F6,$01,$5D,$C1,$C0,$24,$0C,$C1,$40,$22,$02,$C6,$40,$50,$54 ; DFCF: 00 F6 01 5D C1 C0 24 0C C1 40 22 02 C6 40 50 54 | unclassified
        FCB     $CB,$60,$20,$02,$50,$58,$CE,$82,$35,$BD,$EC,$25,$36,$CE,$82,$A0 ; DFDF: CB 60 20 02 50 58 CE 82 35 BD EC 25 36 CE 82 A0 | unclassified
        FCB     $BD,$EA,$56,$BD,$EC,$04,$33,$3D,$05,$24,$02,$86,$FF,$B7,$01,$A1 ; DFEF: BD EA 56 BD EC 04 33 3D 05 24 02 86 FF B7 01 A1 | unclassified
        FCB     $15,$65,$80,$B6,$01,$A0,$B1,$81,$B1,$23,$07,$12,$E9,$01,$03,$14 ; DFFF: 15 65 80 B6 01 A0 B1 81 B1 23 07 12 E9 01 03 14 | unclassified
        FCB     $65,$80,$39                              ; E00F: 65 80 39 | unclassified
L_E012:
        JMP     L_5483                                   ; E012: 7E 54 83 | ext
        FCB     $04,$18,$CE,$85,$D2,$CE,$01,$5F,$BD,$EC,$97,$FD,$01,$5F,$81,$3C ; E015: 04 18 CE 85 D2 CE 01 5F BD EC 97 FD 01 5F 81 3C | unclassified
        FCB     $23,$02,$86,$3C,$C6,$CD,$3D,$05,$05,$C3,$00,$80,$B7,$01,$61,$39 ; E025: 23 02 86 3C C6 CD 3D 05 05 C3 00 80 B7 01 61 39 | unclassified
L_E035:
        BSET    $E8,$80                                  ; E035: 14 E8 80 | dirbit
        BRCLR   $02,$F0,L_E03F                           ; E038: 13 02 F0 03 | dirbitrel
        BCLR    $E8,$80                                  ; E03C: 15 E8 80 | dirbit
L_E03F:
        BCLR    $47,$61                                  ; E03F: 15 47 61 | dirbit
        LDAA    $22                                      ; E042: 96 22 | dir
        ANDA    #$61                                     ; E044: 84 61 | imm8
        ANDA    $8574                                    ; E046: B4 85 74 | ext
        ORAA    $47                                      ; E049: 9A 47 | dir
        STAA    $47                                      ; E04B: 97 47 | dir
        BCLR    $48,$A0                                  ; E04D: 15 48 A0 | dirbit
        LDAA    $23                                      ; E050: 96 23 | dir
        ANDA    #$A0                                     ; E052: 84 A0 | imm8
        ANDA    $8575                                    ; E054: B4 85 75 | ext
        ORAA    $48                                      ; E057: 9A 48 | dir
        STAA    $48                                      ; E059: 97 48 | dir
        BRSET   $74,$10,L_E068                           ; E05B: 12 74 10 09 | dirbitrel
        BCLR    $EA,$80                                  ; E05F: 15 EA 80 | dirbit
        BCLR    $55,$1C                                  ; E062: 15 55 1C | dirbit
        JMP     L_E0BD                                   ; E065: 7E E0 BD | ext
L_E068:
        BSET    $EA,$80                                  ; E068: 14 EA 80 | dirbit
        CLR     $01CD                                    ; E06B: 7F 01 CD | ext
        BRSET   $73,$80,L_E078                           ; E06E: 12 73 80 06 | dirbitrel
        BCLR    $55,$1C                                  ; E072: 15 55 1C | dirbit
        JMP     L_E0CE                                   ; E075: 7E E0 CE | ext
L_E078:
        BRSET   $3F,$80,L_E08A                           ; E078: 12 3F 80 0E | dirbitrel
L_E07C:
        LDAA    $55                                      ; E07C: 96 55 | dir
        ANDA    #$F7                                     ; E07E: 84 F7 | imm8
        EORA    #$40                                     ; E080: 88 40 | imm8
        STAA    $55                                      ; E082: 97 55 | dir
        BITA    #$40                                     ; E084: 85 40 | imm8
        BNE     L_E0B2                                   ; E086: 26 2A | rel
        BRA     L_E0A6                                   ; E088: 20 1C | rel
L_E08A:
        BRSET   $55,$08,L_E09B                           ; E08A: 12 55 08 0D | dirbitrel
        BRCLR   $E8,$80,L_E07C                           ; E08E: 13 E8 80 EA | dirbitrel
        BSET    $55,$08                                  ; E092: 14 55 08 | dirbit
L_E095:
        BRSET   $3F,$40,L_E0AA                           ; E095: 12 3F 40 11 | dirbitrel
        BRA     L_E0AF                                   ; E099: 20 14 | rel
L_E09B:
        BRCLR   $E8,$80,L_E0B2                           ; E09B: 13 E8 80 13 | dirbitrel
        BRCLR   $55,$10,L_E095                           ; E09F: 13 55 10 F2 | dirbitrel
        BCLR    $55,$10                                  ; E0A3: 15 55 10 | dirbit
L_E0A6:
        BRSET   $6F,$20,L_E0AF                           ; E0A6: 12 6F 20 05 | dirbitrel
L_E0AA:
        BSET    $6F,$20                                  ; E0AA: 14 6F 20 | dirbit
        BRA     L_E0B2                                   ; E0AD: 20 03 | rel
L_E0AF:
        BCLR    $6F,$20                                  ; E0AF: 15 6F 20 | dirbit
L_E0B2:
        CLRA                                             ; E0B2: 4F | inh
        STAA    $42                                      ; E0B3: 97 42 | dir
        STAA    $01C1                                    ; E0B5: B7 01 C1 | ext
        BSET    $55,$04                                  ; E0B8: 14 55 04 | dirbit
        BRA     L_E0E1                                   ; E0BB: 20 24 | rel
L_E0BD:
        CLRA                                             ; E0BD: 4F | inh
        STAA    $42                                      ; E0BE: 97 42 | dir
        STAA    $01C1                                    ; E0C0: B7 01 C1 | ext
        BRCLR   $4B,$20,L_E0CA                           ; E0C3: 13 4B 20 03 | dirbitrel
        JMP     L_E4B9                                   ; E0C7: 7E E4 B9 | ext
L_E0CA:
        BRSET   $73,$80,L_E0E1                           ; E0CA: 12 73 80 13 | dirbitrel
L_E0CE:
        CLRA                                             ; E0CE: 4F | inh
        STAA    $01C4                                    ; E0CF: B7 01 C4 | ext
        STAA    $01D5                                    ; E0D2: B7 01 D5 | ext
        STAA    $01C5                                    ; E0D5: B7 01 C5 | ext
        STAA    $01C6                                    ; E0D8: B7 01 C6 | ext
        STAA    $01CC                                    ; E0DB: B7 01 CC | ext
        JMP     L_E404                                   ; E0DE: 7E E4 04 | ext
L_E0E1:
        BRSET   $55,$02,L_E10E                           ; E0E1: 12 55 02 29 | dirbitrel
        LDAB    $0143                                    ; E0E5: F6 01 43 | ext
        CMPB    #$0A                                     ; E0E8: C1 0A | imm8
        BCS     L_E10E                                   ; E0EA: 25 22 | rel
        BSET    $55,$02                                  ; E0EC: 14 55 02 | dirbit
        INC     >$003C                                   ; E0EF: 7C 00 3C | ext
        DEC     >$003D                                   ; E0F2: 7A 00 3D | ext
        LDAA    $3C                                      ; E0F5: 96 3C | dir
        CMPA    $9CA0                                    ; E0F7: B1 9C A0 | ext
        BLS     L_E10E                                   ; E0FA: 23 12 | rel
        CLRA                                             ; E0FC: 4F | inh
        LDX     #$0009                                   ; E0FD: CE 00 09 | imm16
L_E100:
        STAA    $18,X                                    ; E100: A7 18 | ix
        DEX                                              ; E102: 09 | inh
        BNE     L_E100                                   ; E103: 26 FB | rel
        STAA    $3C                                      ; E105: 97 3C | dir
        STAA    $42                                      ; E107: 97 42 | dir
        JSR     L_E952                                   ; E109: BD E9 52 | ext
        STAA    $3D                                      ; E10C: 97 3D | dir
L_E10E:
        LDAB    $E8                                      ; E10E: D6 E8 | dir
        BITB    #$24                                     ; E110: C5 24 | imm8
        BNE     L_E165                                   ; E112: 26 51 | rel
        BRSET   $EA,$40,L_E124                           ; E114: 12 EA 40 0C | dirbitrel
        LDD     $0142                                    ; E118: FC 01 42 | ext
        LSRD                                             ; E11B: 04 | inh
        CMPB    $8581                                    ; E11C: F1 85 81 | ext
        BCS     L_E165                                   ; E11F: 25 44 | rel
        BSET    $EA,$40                                  ; E121: 14 EA 40 | dirbit
L_E124:
        LDAB    $019F                                    ; E124: F6 01 9F | ext
        CMPB    $8583                                    ; E127: F1 85 83 | ext
        BHI     L_E165                                   ; E12A: 22 39 | rel
        CMPB    $8582                                    ; E12C: F1 85 82 | ext
        BLS     L_E165                                   ; E12F: 23 34 | rel
        LDAB    $01C7                                    ; E131: F6 01 C7 | ext
        CMPB    $8585                                    ; E134: F1 85 85 | ext
        BHI     L_E16A                                   ; E137: 22 31 | rel
        LDAA    $02                                      ; E139: 96 02 | dir
        ANDA    #$F0                                     ; E13B: 84 F0 | imm8
        BNE     L_E16D                                   ; E13D: 26 2E | rel
        LDAA    $0143                                    ; E13F: B6 01 43 | ext
        BITA    #$01                                     ; E142: 85 01 | imm8
        BNE     L_E16D                                   ; E144: 26 27 | rel
        LDAB    $0249                                    ; E146: F6 02 49 | ext
        CMPB    $8586                                    ; E149: F1 85 86 | ext
        BLS     L_E16D                                   ; E14C: 23 1F | rel
        LDAA    $016A                                    ; E14E: B6 01 6A | ext
        CMPA    $8584                                    ; E151: B1 85 84 | ext
        BHI     L_E160                                   ; E154: 22 0A | rel
        TST     $01C7                                    ; E156: 7D 01 C7 | ext
        BEQ     L_E16D                                   ; E159: 27 12 | rel
        DEC     $01C7                                    ; E15B: 7A 01 C7 | ext
        BRA     L_E16D                                   ; E15E: 20 0D | rel
L_E160:
        INC     $01C7                                    ; E160: 7C 01 C7 | ext
        BRA     L_E16D                                   ; E163: 20 08 | rel
L_E165:
        CLR     $01C7                                    ; E165: 7F 01 C7 | ext
        BRA     L_E16D                                   ; E168: 20 03 | rel
L_E16A:
        BSET    $47,$80                                  ; E16A: 14 47 80 | dirbit
L_E16D:
        JMP     L_E275                                   ; E16D: 7E E2 75 | ext
        FCB     $1F,$00,$01,$12,$12,$E8,$10,$08,$B6,$01,$AC,$B1,$85,$93,$25,$06 ; E170: 1F 00 01 12 12 E8 10 08 B6 01 AC B1 85 93 25 06 | unclassified
        FCB     $14,$49,$80,$14,$E8,$10,$CE,$85,$76,$1F,$00,$40,$04,$13,$E9,$08 ; E180: 14 49 80 14 E8 10 CE 85 76 1F 00 40 04 13 E9 08 | unclassified
        FCB     $03,$7E,$E2,$15,$12,$3F,$80,$03,$7E,$E2,$65,$12,$63,$08,$F9,$12 ; E190: 03 7E E2 15 12 3F 80 03 7E E2 65 12 63 08 F9 12 | unclassified
        FCB     $E9,$10,$05,$B6,$01,$C8,$26,$43,$B6,$01,$A0,$B1,$85,$99,$25,$3B ; E1A0: E9 10 05 B6 01 C8 26 43 B6 01 A0 B1 85 99 25 3B | unclassified
        FCB     $B6,$01,$5D,$B1,$85,$95,$23,$33,$B1,$85,$96,$22,$2E,$B6,$01,$6A ; E1B0: B6 01 5D B1 85 95 23 33 B1 85 96 22 2E B6 01 6A | unclassified
        FCB     $B1,$85,$97,$23,$26,$B1,$85,$98,$22,$21,$B0,$01,$6E,$24,$01,$40 ; E1C0: B1 85 97 23 26 B1 85 98 22 21 B0 01 6E 24 01 40 | unclassified
        FCB     $B1,$85,$9C,$22,$16,$96,$DE,$7D,$80,$0C,$2B,$03,$B6,$01,$5F,$B1 ; E1D0: B1 85 9C 22 16 96 DE 7D 80 0C 2B 03 B6 01 5F B1 | unclassified
        FCB     $85,$9F,$25,$71,$13,$65,$01,$05,$15,$65,$01,$20,$68,$B6,$01,$A2 ; E1E0: 85 9F 25 71 13 65 01 05 15 65 01 20 68 B6 01 A2 | unclassified
        FCB     $12,$E9,$04,$27,$80,$80,$24,$01,$40,$B1,$82,$D0,$22,$57,$14,$E9 ; E1F0: 12 E9 04 27 80 80 24 01 40 B1 82 D0 22 57 14 E9 | unclassified
        FCB     $10,$B6,$01,$C8,$B1,$85,$9A,$22,$03,$4C,$20,$0A,$14,$E9,$04,$B6 ; E200: 10 B6 01 C8 B1 85 9A 22 03 4C 20 0A 14 E9 04 B6 | unclassified
        FCB     $01,$A2,$B7,$01,$C9,$4F,$B7,$01,$C8,$20,$53,$B0,$01,$C9,$25,$05 ; E210: 01 A2 B7 01 C9 4F B7 01 C8 20 53 B0 01 C9 25 05 | unclassified
        FCB     $B1,$85,$9E,$24,$1A,$B6,$01,$C8,$B1,$85,$9D,$25,$DC,$B6,$01,$CA ; E220: B1 85 9E 24 1A B6 01 C8 B1 85 9D 25 DC B6 01 CA | unclassified
        FCB     $4C,$B1,$85,$9B,$25,$04,$14,$E9,$01,$4A,$B7,$01,$CA,$20,$16,$B6 ; E230: 4C B1 85 9B 25 04 14 E9 01 4A B7 01 CA 20 16 B6 | unclassified
        FCB     $01,$CA,$27,$01,$4A,$26,$F3,$15,$E9,$01,$B7,$01,$CA,$B6,$80,$0B ; E240: 01 CA 27 01 4A 26 F3 15 E9 01 B7 01 CA B6 80 0B | unclassified
        FCB     $2A,$03,$14,$E9,$08,$12,$E9,$10,$0C,$13,$E8,$80,$0E,$B6,$01,$C8 ; E250: 2A 03 14 E9 08 12 E9 10 0C 13 E8 80 0E B6 01 C8 | unclassified
        FCB     $27,$09,$4A,$20,$03,$B6,$85,$94,$B7,$01,$C8,$15,$E9,$14,$13,$E9 ; E260: 27 09 4A 20 03 B6 85 94 B7 01 C8 15 E9 14 13 E9 | unclassified
        FCB     $01,$03,$14,$49,$40                      ; E270: 01 03 14 49 40 | unclassified
L_E275:
        BCLR    $24,$20                                  ; E275: 15 24 20 | dirbit
        LDAB    $E8                                      ; E278: D6 E8 | dir
        ANDB    #$BF                                     ; E27A: C4 BF | imm8
        BITB    #$24                                     ; E27C: C5 24 | imm8
        BNE     L_E2A5                                   ; E27E: 26 25 | rel
        LDAA    $85A2                                    ; E280: B6 85 A2 | ext
        CMPA    $0247                                    ; E283: B1 02 47 | ext
        BLS     L_E28B                                   ; E286: 23 03 | rel
        LDAA    $0247                                    ; E288: B6 02 47 | ext
L_E28B:
        CMPA    $019A                                    ; E28B: B1 01 9A | ext
        BCC     L_E2A5                                   ; E28E: 24 15 | rel
        LDAA    $01D5                                    ; E290: B6 01 D5 | ext
        CMPA    $85A3                                    ; E293: B1 85 A3 | ext
        BHI     L_E2AA                                   ; E296: 22 12 | rel
        LDAA    $016A                                    ; E298: B6 01 6A | ext
        SUBA    $85A1                                    ; E29B: B0 85 A1 | ext
        BCC     L_E2A5                                   ; E29E: 24 05 | rel
        INC     $01D5                                    ; E2A0: 7C 01 D5 | ext
        BRA     L_E2B2                                   ; E2A3: 20 0D | rel
L_E2A5:
        CLR     $01D5                                    ; E2A5: 7F 01 D5 | ext
        BRA     L_E2B2                                   ; E2A8: 20 08 | rel
L_E2AA:
        BSET    $49,$20                                  ; E2AA: 14 49 20 | dirbit
        BSET    $24,$20                                  ; E2AD: 14 24 20 | dirbit
        ORAB    #$40                                     ; E2B0: CA 40 | imm8
L_E2B2:
        STAB    $E8                                      ; E2B2: D7 E8 | dir
        BRSET   $5B,$04,L_E2E8                           ; E2B4: 12 5B 04 30 | dirbitrel
        BRSET   $74,$08,L_E2E8                           ; E2B8: 12 74 08 2C | dirbitrel
        BRSET   $02,$10,L_E2E8                           ; E2BC: 12 02 10 28 | dirbitrel
        BRCLR   $73,$40,L_E2E8                           ; E2C0: 13 73 40 24 | dirbitrel
        CLRB                                             ; E2C4: 5F | inh
        LDX     $3FCA                                    ; E2C5: FE 3F CA | ext
        LDAA    $DD                                      ; E2C8: 96 DD | dir
        CMPA    $85AF                                    ; E2CA: B1 85 AF | ext
        BLS     L_E2E2                                   ; E2CD: 23 13 | rel
        CPX     $0195                                    ; E2CF: BC 01 95 | ext
        BNE     L_E2E2                                   ; E2D2: 26 0E | rel
        LDAB    $01CE                                    ; E2D4: F6 01 CE | ext
        CMPB    $85B2                                    ; E2D7: F1 85 B2 | ext
        BHI     L_E2DF                                   ; E2DA: 22 03 | rel
        INCB                                             ; E2DC: 5C | inh
        BRA     L_E2E2                                   ; E2DD: 20 03 | rel
L_E2DF:
        BSET    $04,$80                                  ; E2DF: 14 04 80 | dirbit
L_E2E2:
        STAB    $01CE                                    ; E2E2: F7 01 CE | ext
        STX     $0195                                    ; E2E5: FF 01 95 | ext
L_E2E8:
        JMP     L_E380                                   ; E2E8: 7E E3 80 | ext
        FCB     $84,$10,$27,$19,$B6,$02,$49,$B1,$85,$BB,$25,$11,$F6,$01,$CC,$F1 ; E2EB: 84 10 27 19 B6 02 49 B1 85 BB 25 11 F6 01 CC F1 | unclassified
        FCB     $85,$B8,$22,$0B,$D6,$02,$C1,$0D,$26,$03,$7C,$01,$CC,$20,$76,$13 ; E2FB: 85 B8 22 0B D6 02 C1 0D 26 03 7C 01 CC 20 76 13 | unclassified
        FCB     $E9,$80,$05,$15,$E9,$20,$20,$6D,$12,$E9,$20,$69,$96,$74,$85,$18 ; E30B: E9 80 05 15 E9 20 20 6D 12 E9 20 69 96 74 85 18 | unclassified
        FCB     $26,$63,$12,$45,$01,$5F,$13,$E9,$02,$15,$12,$73,$20,$11,$12,$3E ; E31B: 26 63 12 45 01 5F 13 E9 02 15 12 73 20 11 12 3E | unclassified
        FCB     $20,$53,$F6,$01,$6A,$F1,$85,$BD,$22,$4B,$14,$73,$20,$20,$46,$12 ; E32B: 20 53 F6 01 6A F1 85 BD 22 4B 14 73 20 20 46 12 | unclassified
        FCB     $3E,$20,$08,$B6,$01,$6A,$B1,$85,$BD,$23,$3A,$96,$E8,$85,$48,$26 ; E33B: 3E 20 08 B6 01 6A B1 85 BD 23 3A 96 E8 85 48 26 | unclassified
        FCB     $34,$96,$5B,$9A,$04,$2B,$2E,$12,$EA,$08,$2A,$96,$DE,$B1,$85,$BE ; E34B: 34 96 5B 9A 04 2B 2E 12 EA 08 2A 96 DE B1 85 BE | unclassified
        FCB     $22,$23,$B6,$01,$53,$B1,$85,$BF,$23,$1B,$B6,$02,$49,$B1,$85,$BC ; E35B: 22 23 B6 01 53 B1 85 BF 23 1B B6 02 49 B1 85 BC | unclassified
        FCB     $22,$13,$B6,$01,$CB,$4C,$B1,$85,$BA,$23,$0B,$13,$E9,$02,$03,$14 ; E36B: 22 13 B6 01 CB 4C B1 85 BA 23 0B 13 E9 02 03 14 | unclassified
        FCB     $E9,$20,$14,$E9,$02                      ; E37B: E9 20 14 E9 02 | unclassified
L_E380:
        CLRA                                             ; E380: 4F | inh
        STAA    $01CB                                    ; E381: B7 01 CB | ext
        LDAA    $E9                                      ; E384: 96 E9 | dir
        BITA    #$60                                     ; E386: 85 60 | imm8
        BEQ     L_E38D                                   ; E388: 27 03 | rel
        BSET    $4A,$10                                  ; E38A: 14 4A 10 | dirbit
L_E38D:
        BCLR    $EA,$02                                  ; E38D: 15 EA 02 | dirbit
        LDAA    $85C3                                    ; E390: B6 85 C3 | ext
        CMPA    $0165                                    ; E393: B1 01 65 | ext
        BLS     L_E3B1                                   ; E396: 23 19 | rel
        LDAA    $01C5                                    ; E398: B6 01 C5 | ext
        CMPA    $85C4                                    ; E39B: B1 85 C4 | ext
        BHI     L_E3B6                                   ; E39E: 22 16 | rel
        BRCLR   $3F,$80,L_E3B1                           ; E3A0: 13 3F 80 0D | dirbitrel
        BRSET   $EA,$04,L_E3B1                           ; E3A4: 12 EA 04 09 | dirbitrel
        BRCLR   $E8,$80,L_E3BC                           ; E3A8: 13 E8 80 10 | dirbitrel
        INC     $01C5                                    ; E3AC: 7C 01 C5 | ext
        BRA     L_E3BC                                   ; E3AF: 20 0B | rel
L_E3B1:
        CLR     $01C5                                    ; E3B1: 7F 01 C5 | ext
        BRA     L_E3BC                                   ; E3B4: 20 06 | rel
L_E3B6:
        BSET    $4A,$08                                  ; E3B6: 14 4A 08 | dirbit
        BSET    $EA,$02                                  ; E3B9: 14 EA 02 | dirbit
L_E3BC:
        LDAA    $0165                                    ; E3BC: B6 01 65 | ext
        CMPA    $85C5                                    ; E3BF: B1 85 C5 | ext
        BLS     L_E3EA                                   ; E3C2: 23 26 | rel
        LDAA    $01C6                                    ; E3C4: B6 01 C6 | ext
        CMPA    $85C6                                    ; E3C7: B1 85 C6 | ext
        BHI     L_E3EF                                   ; E3CA: 22 23 | rel
        BRCLR   $3F,$80,L_E3EA                           ; E3CC: 13 3F 80 1A | dirbitrel
        BRSET   $EA,$04,L_E3EA                           ; E3D0: 12 EA 04 16 | dirbitrel
        LDAA    $016A                                    ; E3D4: B6 01 6A | ext
        CMPA    $85C7                                    ; E3D7: B1 85 C7 | ext
        BHI     L_E3E1                                   ; E3DA: 22 05 | rel
        CMPA    $85C8                                    ; E3DC: B1 85 C8 | ext
        BCC     L_E3EA                                   ; E3DF: 24 09 | rel
L_E3E1:
        BRCLR   $E8,$80,L_E3F5                           ; E3E1: 13 E8 80 10 | dirbitrel
        INC     $01C6                                    ; E3E5: 7C 01 C6 | ext
        BRA     L_E3F5                                   ; E3E8: 20 0B | rel
L_E3EA:
        CLR     $01C6                                    ; E3EA: 7F 01 C6 | ext
        BRA     L_E3F5                                   ; E3ED: 20 06 | rel
L_E3EF:
        BSET    $4A,$04                                  ; E3EF: 14 4A 04 | dirbit
        BSET    $EA,$02                                  ; E3F2: 14 EA 02 | dirbit
L_E3F5:
        BCLR    $EA,$04                                  ; E3F5: 15 EA 04 | dirbit
        LDAB    $EA                                      ; E3F8: D6 EA | dir
        ANDB    $800C                                    ; E3FA: F4 80 0C | ext
        BITB    #$02                                     ; E3FD: C5 02 | imm8
        BEQ     L_E404                                   ; E3FF: 27 03 | rel
        JSR     L_E91C                                   ; E401: BD E9 1C | ext
L_E404:
        BRCLR   $55,$04,L_E40B                           ; E404: 13 55 04 03 | dirbitrel
        JMP     L_E4BC                                   ; E408: 7E E4 BC | ext
L_E40B:
        BRCLR   $EA,$80,L_E415                           ; E40B: 13 EA 80 06 | dirbitrel
        JSR     L_E4C5                                   ; E40F: BD E4 C5 | ext
        JMP     L_E4B0                                   ; E412: 7E E4 B0 | ext
L_E415:
        BRCLR   $5B,$10,L_E41C                           ; E415: 13 5B 10 03 | dirbitrel
        JMP     L_E4BC                                   ; E419: 7E E4 BC | ext
L_E41C:
        LDY     #$857C                                   ; E41C: 18 CE 85 7C | imm16
        CLRA                                             ; E420: 4F | inh
        LDX     #$0009                                   ; E421: CE 00 09 | imm16
L_E424:
        ORAA    $BE,X                                    ; E424: AA BE | ix
        DEX                                              ; E426: 09 | inh
        BNE     L_E424                                   ; E427: 26 FB | rel
        TSTA                                             ; E429: 4D | inh
        BNE     L_E44A                                   ; E42A: 26 1E | rel
        LDX     #$0009                                   ; E42C: CE 00 09 | imm16
L_E42F:
        LDAA    $00,Y                                    ; E42F: 18 A6 00 | iy
        ANDA    $46,X                                    ; E432: A4 46 | ix
        STAA    $BE,X                                    ; E434: A7 BE | ix
        DEY                                              ; E436: 18 09 | inh
        DEX                                              ; E438: 09 | inh
        BNE     L_E42F                                   ; E439: 26 F4 | rel
        LDAA    $01CD                                    ; E43B: B6 01 CD | ext
        BEQ     L_E445                                   ; E43E: 27 05 | rel
        DEC     $01CD                                    ; E440: 7A 01 CD | ext
        BRA     L_E49C                                   ; E443: 20 57 | rel
L_E445:
        BCLR    $EA,$01                                  ; E445: 15 EA 01 | dirbit
        BRA     L_E49C                                   ; E448: 20 52 | rel
L_E44A:
        LDX     #$0009                                   ; E44A: CE 00 09 | imm16
        CLRA                                             ; E44D: 4F | inh
L_E44E:
        LDAB    $46,X                                    ; E44E: E6 46 | ix
        ANDB    $BE,X                                    ; E450: E4 BE | ix
        ANDB    $00,Y                                    ; E452: 18 E4 00 | iy
        STAB    $BE,X                                    ; E455: E7 BE | ix
        ORAA    $BE,X                                    ; E457: AA BE | ix
        DEY                                              ; E459: 18 09 | inh
        DEX                                              ; E45B: 09 | inh
        BNE     L_E44E                                   ; E45C: 26 F0 | rel
        INC     $01CD                                    ; E45E: 7C 01 CD | ext
        LDX     #$857D                                   ; E461: CE 85 7D | imm16
        BRCLR   $EA,$01,L_E46A                           ; E464: 13 EA 01 02 | dirbitrel
        INX                                              ; E468: 08 | inh
        INX                                              ; E469: 08 | inh
L_E46A:
        TSTA                                             ; E46A: 4D | inh
        BEQ     L_E46E                                   ; E46B: 27 01 | rel
        INX                                              ; E46D: 08 | inh
L_E46E:
        LDAB    $00,X                                    ; E46E: E6 00 | ix
        CMPB    $01CD                                    ; E470: F1 01 CD | ext
        BCC     L_E49C                                   ; E473: 24 27 | rel
        STAB    $01CD                                    ; E475: F7 01 CD | ext
        TSTA                                             ; E478: 4D | inh
        BEQ     L_E49C                                   ; E479: 27 21 | rel
        LDAA    $857F                                    ; E47B: B6 85 7F | ext
        STAA    $01CD                                    ; E47E: B7 01 CD | ext
        CLRB                                             ; E481: 5F | inh
        LDX     #$0009                                   ; E482: CE 00 09 | imm16
L_E485:
        LDAA    $18,X                                    ; E485: A6 18 | ix
        ORAA    $BE,X                                    ; E487: AA BE | ix
        STAA    $18,X                                    ; E489: A7 18 | ix
        STAB    $BE,X                                    ; E48B: E7 BE | ix
        DEY                                              ; E48D: 18 09 | inh
        DEX                                              ; E48F: 09 | inh
        BNE     L_E485                                   ; E490: 26 F3 | rel
        STAB    $3C                                      ; E492: D7 3C | dir
        JSR     L_E952                                   ; E494: BD E9 52 | ext
        STAA    $3D                                      ; E497: 97 3D | dir
        BSET    $EA,$01                                  ; E499: 14 EA 01 | dirbit
L_E49C:
        BRSET   $73,$80,L_E4A9                           ; E49C: 12 73 80 09 | dirbitrel
        BRSET   $73,$02,L_E4B9                           ; E4A0: 12 73 02 15 | dirbitrel
        BSET    $73,$02                                  ; E4A4: 14 73 02 | dirbit
        BRA     L_E4AC                                   ; E4A7: 20 03 | rel
L_E4A9:
        BCLR    $73,$02                                  ; E4A9: 15 73 02 | dirbit
L_E4AC:
        BRSET   $74,$08,L_E4B9                           ; E4AC: 12 74 08 09 | dirbitrel
L_E4B0:
        BRSET   $EA,$01,L_E4B9                           ; E4B0: 12 EA 01 05 | dirbitrel
        BCLR    $6F,$20                                  ; E4B4: 15 6F 20 | dirbit
        BRA     L_E4BC                                   ; E4B7: 20 03 | rel
L_E4B9:
        BSET    $6F,$20                                  ; E4B9: 14 6F 20 | dirbit
L_E4BC:
        LDX     #$0009                                   ; E4BC: CE 00 09 | imm16
L_E4BF:
        CLR     $46,X                                    ; E4BF: 6F 46 | ix
        DEX                                              ; E4C1: 09 | inh
        BNE     L_E4BF                                   ; E4C2: 26 FB | rel
        RTS                                              ; E4C4: 39 | inh
L_E4C5:
        BRCLR   $42,$40,L_E534                           ; E4C5: 13 42 40 6B | dirbitrel
        DEC     $01C3                                    ; E4C9: 7A 01 C3 | ext
        BNE     L_E4E8                                   ; E4CC: 26 1A | rel
        LDAB    #$04                                     ; E4CE: C6 04 | imm8
        BRSET   $EA,$01,L_E54F                           ; E4D0: 12 EA 01 7B | dirbitrel
        LDX     #$01BF                                   ; E4D4: CE 01 BF | imm16
        BRCLR   $42,$20,L_E4DC                           ; E4D7: 13 42 20 01 | dirbitrel
        INX                                              ; E4DB: 08 | inh
L_E4DC:
        DEC     $00,X                                    ; E4DC: 6A 00 | ix
        BMI     L_E4EA                                   ; E4DE: 2B 0A | rel
        BSET    $EA,$01                                  ; E4E0: 14 EA 01 | dirbit
        LDAB    #$04                                     ; E4E3: C6 04 | imm8
        STAB    $01C3                                    ; E4E5: F7 01 C3 | ext
L_E4E8:
        BRA     L_E555                                   ; E4E8: 20 6B | rel
L_E4EA:
        BRSET   $42,$20,L_E4F5                           ; E4EA: 12 42 20 07 | dirbitrel
        BSET    $42,$20                                  ; E4EE: 14 42 20 | dirbit
        LDAB    #$08                                     ; E4F1: C6 08 | imm8
        BRA     L_E54F                                   ; E4F3: 20 5A | rel
L_E4F5:
        BCLR    $42,$20                                  ; E4F5: 15 42 20 | dirbit
        BRCLR   $42,$03,L_E501                           ; E4F8: 13 42 03 05 | dirbitrel
        DEC     >$0042                                   ; E4FC: 7A 00 42 | ext
        BRA     L_E537                                   ; E4FF: 20 36 | rel
L_E501:
        LDAB    $01C1                                    ; E501: F6 01 C1 | ext
        CMPB    #$47                                     ; E504: C1 47 | imm8
        BLS     L_E510                                   ; E506: 23 08 | rel
        CLR     $01C1                                    ; E508: 7F 01 C1 | ext
        BCLR    $42,$40                                  ; E50B: 15 42 40 | dirbit
        BRA     L_E552                                   ; E50E: 20 42 | rel
L_E510:
        BITB    #$07                                     ; E510: C5 07 | imm8
        BNE     L_E52C                                   ; E512: 26 18 | rel
        LSRB                                             ; E514: 54 | inh
        LSRB                                             ; E515: 54 | inh
        LSRB                                             ; E516: 54 | inh
        LDX     #$9C79                                   ; E517: CE 9C 79 | imm16
        ABX                                              ; E51A: 3A | inh
        LDAA    $00,X                                    ; E51B: A6 00 | ix
        LDX     #$8574                                   ; E51D: CE 85 74 | imm16
        ABX                                              ; E520: 3A | inh
        ORAA    $00,X                                    ; E521: AA 00 | ix
        LDX     #$0019                                   ; E523: CE 00 19 | imm16
        ABX                                              ; E526: 3A | inh
        ANDA    $00,X                                    ; E527: A4 00 | ix
        STAA    $01C2                                    ; E529: B7 01 C2 | ext
L_E52C:
        INC     $01C1                                    ; E52C: 7C 01 C1 | ext
        ASL     $01C2                                    ; E52F: 78 01 C2 | ext
        BCC     L_E501                                   ; E532: 24 CD | rel
L_E534:
        BSET    $42,$02                                  ; E534: 14 42 02 | dirbit
L_E537:
        LDAB    $01C1                                    ; E537: F6 01 C1 | ext
        LDX     #$F1F8                                   ; E53A: CE F1 F8 | imm16
        ABX                                              ; E53D: 3A | inh
        LDAA    $00,X                                    ; E53E: A6 00 | ix
        TAB                                              ; E540: 16 | inh
        ANDB    #$0F                                     ; E541: C4 0F | imm8
        LSRA                                             ; E543: 44 | inh
        LSRA                                             ; E544: 44 | inh
        LSRA                                             ; E545: 44 | inh
        LSRA                                             ; E546: 44 | inh
        STD     $01BF                                    ; E547: FD 01 BF | ext
        LDAB    #$1C                                     ; E54A: C6 1C | imm8
        BSET    $42,$40                                  ; E54C: 14 42 40 | dirbit
L_E54F:
        STAB    $01C3                                    ; E54F: F7 01 C3 | ext
L_E552:
        BCLR    $EA,$01                                  ; E552: 15 EA 01 | dirbit
L_E555:
        BRSET   $EA,$01,L_E55E                           ; E555: 12 EA 01 05 | dirbitrel
        BCLR    $6F,$40                                  ; E559: 15 6F 40 | dirbit
        BRA     L_E561                                   ; E55C: 20 03 | rel
L_E55E:
        BSET    $6F,$40                                  ; E55E: 14 6F 40 | dirbit
L_E561:
        RTS                                              ; E561: 39 | inh
L_E562:
        LDX     #$8578                                   ; E562: CE 85 78 | imm16
        BRCLR   $00,X,$04,L_E5A6                         ; E565: 1F 00 04 3D | ixbitrel
        BRSET   $EB,$01,L_E5A3                           ; E569: 12 EB 01 36 | dirbitrel
        BRCLR   $EB,$08,L_E5A6                           ; E56D: 13 EB 08 35 | dirbitrel
        LDAB    $019E                                    ; E571: F6 01 9E | ext
        CMPB    $85CC                                    ; E574: F1 85 CC | ext
        BCS     L_E5A6                                   ; E577: 25 2D | rel
        LDAA    $B4                                      ; E579: 96 B4 | dir
        BRCLR   $EB,$02,L_E58A                           ; E57B: 13 EB 02 0B | dirbitrel
        BRCLR   $73,$80,L_E5A6                           ; E57F: 13 73 80 23 | dirbitrel
        CMPA    $85CB                                    ; E583: B1 85 CB | ext
        BCC     L_E5A6                                   ; E586: 24 1E | rel
        BRA     L_E5A3                                   ; E588: 20 19 | rel
L_E58A:
        LDAB    $01DB                                    ; E58A: F6 01 DB | ext
        INCB                                             ; E58D: 5C | inh
        STAB    $01DB                                    ; E58E: F7 01 DB | ext
        CMPB    $85C9                                    ; E591: F1 85 C9 | ext
        BHI     L_E5A0                                   ; E594: 22 0A | rel
        CMPA    $85CA                                    ; E596: B1 85 CA | ext
        BCS     L_E5A6                                   ; E599: 25 0B | rel
        BSET    $EB,$02                                  ; E59B: 14 EB 02 | dirbit
        BRA     L_E5A6                                   ; E59E: 20 06 | rel
L_E5A0:
        BSET    $EB,$01                                  ; E5A0: 14 EB 01 | dirbit
L_E5A3:
        BSET    $4B,$04                                  ; E5A3: 14 4B 04 | dirbit
L_E5A6:
        LDAA    $EB                                      ; E5A6: 96 EB | dir
        TAB                                              ; E5A8: 16 | inh
        ANDB    #$F3                                     ; E5A9: C4 F3 | imm8
        ANDA    #$04                                     ; E5AB: 84 04 | imm8
        ASLA                                             ; E5AD: 48 | inh
        ABA                                              ; E5AE: 1B | inh
        STAA    $EB                                      ; E5AF: 97 EB | dir
        BRCLR   $02,$10,L_E5B6                           ; E5B1: 13 02 10 01 | dirbitrel
        RTS                                              ; E5B5: 39 | inh
L_E5B6:
        LDAA    $B4                                      ; E5B6: 96 B4 | dir
        LDX     #$8458                                   ; E5B8: CE 84 58 | imm16
        JSR     L_EC08                                   ; E5BB: BD EC 08 | ext
        STAA    $0211                                    ; E5BE: B7 02 11 | ext
        LDAA    $0249                                    ; E5C1: B6 02 49 | ext
        LDX     #$8469                                   ; E5C4: CE 84 69 | imm16
        JSR     L_EBFD                                   ; E5C7: BD EB FD | ext
        STAA    $01F8                                    ; E5CA: B7 01 F8 | ext
        LDAA    $0249                                    ; E5CD: B6 02 49 | ext
        LDX     #$8473                                   ; E5D0: CE 84 73 | imm16
        JSR     L_EC08                                   ; E5D3: BD EC 08 | ext
        STAA    $01F3                                    ; E5D6: B7 01 F3 | ext
        LDAA    $0249                                    ; E5D9: B6 02 49 | ext
        LDX     #$8446                                   ; E5DC: CE 84 46 | imm16
        JSR     L_EBFD                                   ; E5DF: BD EB FD | ext
        STAA    $0203                                    ; E5E2: B7 02 03 | ext
        BRSET   $73,$80,L_E63E                           ; E5E5: 12 73 80 55 | dirbitrel
        BRSET   $04,$08,L_E617                           ; E5E9: 12 04 08 2A | dirbitrel
        LDAA    $0249                                    ; E5ED: B6 02 49 | ext
        LDX     #$848E                                   ; E5F0: CE 84 8E | imm16
        JSR     L_EC08                                   ; E5F3: BD EC 08 | ext
        STAA    $0242                                    ; E5F6: B7 02 42 | ext
        LDX     #$8151                                   ; E5F9: CE 81 51 | imm16
        LDAA    $0249                                    ; E5FC: B6 02 49 | ext
        JSR     L_EBFD                                   ; E5FF: BD EB FD | ext
        STAA    $0244                                    ; E602: B7 02 44 | ext
        LDX     #$815B                                   ; E605: CE 81 5B | imm16
        LDAA    $0249                                    ; E608: B6 02 49 | ext
        JSR     L_EBFD                                   ; E60B: BD EB FD | ext
        STAA    $0245                                    ; E60E: B7 02 45 | ext
        LDAB    $82F2                                    ; E611: F6 82 F2 | ext
        STAB    $0243                                    ; E614: F7 02 43 | ext
L_E617:
        LDX     #$849F                                   ; E617: CE 84 9F | imm16
        LDAA    $0249                                    ; E61A: B6 02 49 | ext
        JSR     L_EC08                                   ; E61D: BD EC 08 | ext
        STAA    $0216                                    ; E620: B7 02 16 | ext
        LDX     #$84B0                                   ; E623: CE 84 B0 | imm16
        LDAA    $0249                                    ; E626: B6 02 49 | ext
        JSR     L_EC08                                   ; E629: BD EC 08 | ext
        STAA    $0215                                    ; E62C: B7 02 15 | ext
        LDX     #$8165                                   ; E62F: CE 81 65 | imm16
        LDAA    $0249                                    ; E632: B6 02 49 | ext
        JSR     L_EBFD                                   ; E635: BD EB FD | ext
        STAA    $018F                                    ; E638: B7 01 8F | ext
        JMP     L_E6C8                                   ; E63B: 7E E6 C8 | ext
L_E63E:
        LDAA    $0243                                    ; E63E: B6 02 43 | ext
        BNE     L_E696                                   ; E641: 26 53 | rel
        JMP     L_E662                                   ; E643: 7E E6 62 | ext
        FCB     $01,$01,$B1,$83,$1E,$26,$0C,$F6,$02,$49,$F1,$83,$1C,$22,$04,$12 ; E646: 01 01 B1 83 1E 26 0C F6 02 49 F1 83 1C 22 04 12 | unclassified
        FCB     $40,$10,$45,$4A,$B7,$02,$21,$26,$3F,$14,$3F,$08 ; E656: 40 10 45 4A B7 02 21 26 3F 14 3F 08 | unclassified
L_E662:
        LDX     #$856E                                   ; E662: CE 85 6E | imm16
        LDAA    $021F                                    ; E665: B6 02 1F | ext
        JSR     L_EBE0                                   ; E668: BD EB E0 | ext
        CMPA    $0212                                    ; E66B: B1 02 12 | ext
        BHI     L_E69B                                   ; E66E: 22 2B | rel
        CLR     $0212                                    ; E670: 7F 02 12 | ext
        LDAA    $0242                                    ; E673: B6 02 42 | ext
        LDAB    $0216                                    ; E676: F6 02 16 | ext
        MUL                                              ; E679: 3D | inh
        STAA    $0242                                    ; E67A: B7 02 42 | ext
        JMP     L_E69E                                   ; E67D: 7E E6 9E | ext
        FCB     $01,$B1,$83,$1D,$22,$18,$F6,$02,$49,$F1,$83,$1C,$22,$10,$F6,$83 ; E680: 01 B1 83 1D 22 18 F6 02 49 F1 83 1C 22 10 F6 83 | unclassified
        FCB     $1E,$F7,$02,$21,$20,$08                  ; E690: 1E F7 02 21 20 08 | unclassified
L_E696:
        DEC     $0243                                    ; E696: 7A 02 43 | ext
        BRA     L_E69E                                   ; E699: 20 03 | rel
L_E69B:
        INC     $0212                                    ; E69B: 7C 02 12 | ext
L_E69E:
        LDAA    $0245                                    ; E69E: B6 02 45 | ext
        BEQ     L_E6AE                                   ; E6A1: 27 0B | rel
        LDAA    $02                                      ; E6A3: 96 02 | dir
        ANDA    #$F0                                     ; E6A5: 84 F0 | imm8
        BNE     L_E6C8                                   ; E6A7: 26 1F | rel
        DEC     $0245                                    ; E6A9: 7A 02 45 | ext
        BRA     L_E6C8                                   ; E6AC: 20 1A | rel
L_E6AE:
        LDAA    $0190                                    ; E6AE: B6 01 90 | ext
        BEQ     L_E6B8                                   ; E6B1: 27 05 | rel
        DEC     $0190                                    ; E6B3: 7A 01 90 | ext
        BRA     L_E6C8                                   ; E6B6: 20 10 | rel
L_E6B8:
        LDAA    $8029                                    ; E6B8: B6 80 29 | ext
        STAA    $0190                                    ; E6BB: B7 01 90 | ext
        LDAA    $0244                                    ; E6BE: B6 02 44 | ext
        LDAB    $018F                                    ; E6C1: F6 01 8F | ext
        MUL                                              ; E6C4: 3D | inh
        STAA    $0244                                    ; E6C5: B7 02 44 | ext
L_E6C8:
        LDX     #$84C1                                   ; E6C8: CE 84 C1 | imm16
        LDAA    $0249                                    ; E6CB: B6 02 49 | ext
        JSR     L_EC08                                   ; E6CE: BD EC 08 | ext
        STAA    $0214                                    ; E6D1: B7 02 14 | ext
        BRCLR   $73,$80,L_E74B                           ; E6D4: 13 73 80 73 | dirbitrel
        BRCLR   $EA,$02,L_E6E1                           ; E6D8: 13 EA 02 05 | dirbitrel
        CLR     $01F7                                    ; E6DC: 7F 01 F7 | ext
        BRA     L_E74B                                   ; E6DF: 20 6A | rel
L_E6E1:
        BRCLR   $46,$10,L_E6F2                           ; E6E1: 13 46 10 0D | dirbitrel
        LDX     #$02B1                                   ; E6E5: CE 02 B1 | imm16
        BRCLR   $00,X,$01,L_E6F2                         ; E6E8: 1F 00 01 06 | ixbitrel
        BRCLR   $01,X,$01,L_E74B                         ; E6EC: 1F 01 01 5B | ixbitrel
        BRA     L_E73C                                   ; E6F0: 20 4A | rel
L_E6F2:
        LDAA    $01F7                                    ; E6F2: B6 01 F7 | ext
        CMPA    $82B6                                    ; E6F5: B1 82 B6 | ext
        BCC     L_E700                                   ; E6F8: 24 06 | rel
        INCA                                             ; E6FA: 4C | inh
        STAA    $01F7                                    ; E6FB: B7 01 F7 | ext
        BRA     L_E703                                   ; E6FE: 20 03 | rel
L_E700:
        BCLR    $04,$01                                  ; E700: 15 04 01 | dirbit
L_E703:
        BRCLR   $04,$01,L_E74B                           ; E703: 13 04 01 44 | dirbitrel
        BRSET   $74,$10,L_E729                           ; E707: 12 74 10 1E | dirbitrel
        BRSET   $04,$02,L_E729                           ; E70B: 12 04 02 1A | dirbitrel
        LDD     $0142                                    ; E70F: FC 01 42 | ext
        LSRD                                             ; E712: 04 | inh
        LDAA    $50                                      ; E713: 96 50 | dir
        CMPA    $82B2                                    ; E715: B1 82 B2 | ext
        BHI     L_E721                                   ; E718: 22 07 | rel
        CMPB    $82B4                                    ; E71A: F1 82 B4 | ext
        BCC     L_E726                                   ; E71D: 24 07 | rel
        BRA     L_E74B                                   ; E71F: 20 2A | rel
L_E721:
        CMPB    $82B3                                    ; E721: F1 82 B3 | ext
        BCS     L_E74B                                   ; E724: 25 25 | rel
L_E726:
        BSET    $04,$02                                  ; E726: 14 04 02 | dirbit
L_E729:
        LDAA    $0249                                    ; E729: B6 02 49 | ext
        CMPA    $82B5                                    ; E72C: B1 82 B5 | ext
        BLS     L_E74B                                   ; E72F: 23 1A | rel
        BRCLR   $43,$40,L_E73C                           ; E731: 13 43 40 07 | dirbitrel
        LDAA    $088D                                    ; E735: B6 08 8D | ext
        ANDA    #$03                                     ; E738: 84 03 | imm8
        BNE     L_E74B                                   ; E73A: 26 0F | rel
L_E73C:
        BSET    $63,$80                                  ; E73C: 14 63 80 | dirbit
        BSET    $3F,$A0                                  ; E73F: 14 3F A0 | dirbit
        BRCLR   $74,$02,L_E750                           ; E742: 13 74 02 0A | dirbitrel
        BCLR    $3F,$82                                  ; E746: 15 3F 82 | dirbit
        BRA     L_E77A                                   ; E749: 20 2F | rel
L_E74B:
        BCLR    $3F,$A2                                  ; E74B: 15 3F A2 | dirbit
        BRA     L_E77A                                   ; E74E: 20 2A | rel
L_E750:
        LDAA    $E8                                      ; E750: 96 E8 | dir
        ANDA    #$48                                     ; E752: 84 48 | imm8
        BNE     L_E777                                   ; E754: 26 21 | rel
        LDAA    $01FE                                    ; E756: B6 01 FE | ext
        CMPA    $82C3                                    ; E759: B1 82 C3 | ext
        BNE     L_E777                                   ; E75C: 26 19 | rel
        LDAA    $0159                                    ; E75E: B6 01 59 | ext
        CMPA    $82B8                                    ; E761: B1 82 B8 | ext
        BHI     L_E777                                   ; E764: 22 11 | rel
        CMPA    $82B7                                    ; E766: B1 82 B7 | ext
        BCS     L_E777                                   ; E769: 25 0C | rel
        LDAA    $DE                                      ; E76B: 96 DE | dir
        CMPA    $82B9                                    ; E76D: B1 82 B9 | ext
        BCC     L_E777                                   ; E770: 24 05 | rel
        BSET    $3F,$02                                  ; E772: 14 3F 02 | dirbit
        BRA     L_E77A                                   ; E775: 20 03 | rel
L_E777:
        BCLR    $3F,$02                                  ; E777: 15 3F 02 | dirbit
L_E77A:
        RTS                                              ; E77A: 39 | inh
        FCB     $12,$46,$04,$07,$CE,$9C,$79,$1E,$08,$04,$03,$7E,$E8,$1A,$D6,$ED ; E77B: 12 46 04 07 CE 9C 79 1E 08 04 03 7E E8 1A D6 ED | unclassified
        FCB     $58,$25,$03,$58,$24,$02,$C6,$FF,$F1,$91,$4D,$2D,$1F,$D6,$A9,$26 ; E78B: 58 25 03 58 24 02 C6 FF F1 91 4D 2D 1F D6 A9 26 | unclassified
        FCB     $1D,$F6,$01,$30,$E1,$A7,$23,$77,$12,$2A,$04,$6A,$BD,$E8,$1B,$25 ; E79B: 1D F6 01 30 E1 A7 23 77 12 2A 04 6A BD E8 1B 25 | unclassified
        FCB     $6E,$B6,$01,$EC,$4C,$A1,$AA,$24,$4B,$B7,$01,$EC,$20,$61,$D6,$A9 ; E7AB: 6E B6 01 EC 4C A1 AA 24 4B B7 01 EC 20 61 D6 A9 | unclassified
        FCB     $C1,$01,$26,$1D,$F6,$01,$31,$E1,$A8,$23,$54,$12,$2A,$04,$47,$BD ; E7BB: C1 01 26 1D F6 01 31 E1 A8 23 54 12 2A 04 47 BD | unclassified
        FCB     $E8,$1B,$25,$4B,$B6,$01,$ED,$4C,$A1,$AB,$24,$28,$B7,$01,$ED,$20 ; E7CB: E8 1B 25 4B B6 01 ED 4C A1 AB 24 28 B7 01 ED 20 | unclassified
        FCB     $3E,$D6,$A9,$C1,$02,$26,$38,$F6,$01,$32,$E1,$A9,$23,$31,$12,$2A ; E7DB: 3E D6 A9 C1 02 26 38 F6 01 32 E1 A9 23 31 12 2A | unclassified
        FCB     $04,$24,$BD,$E8,$1B,$25,$28,$B6,$01,$EE,$4C,$A1,$AC,$24,$05,$B7 ; E7EB: 04 24 BD E8 1B 25 28 B6 01 EE 4C A1 AC 24 05 B7 | unclassified
        FCB     $01,$EE,$20,$1B,$14,$2A,$04,$D6,$3D,$C0,$04,$12,$21,$04,$05,$14 ; E7FB: 01 EE 20 1B 14 2A 04 D6 3D C0 04 12 21 04 05 14 | unclassified
        FCB     $21,$04,$C0,$04,$D7,$3D,$D6,$3D,$DB,$3C,$7F,$00,$3C,$D7,$3D,$39 ; E80B: 21 04 C0 04 D7 3D D6 3D DB 3C 7F 00 3C D7 3D 39 | unclassified
        FCB     $0D,$12,$27,$40,$2B,$12,$27,$20,$27,$12,$22,$01,$23,$12,$23,$80 ; E81B: 0D 12 27 40 2B 12 27 20 27 12 22 01 23 12 23 80 | unclassified
        FCB     $1F,$12,$28,$01,$1B,$12,$23,$20,$17,$12,$28,$04,$13,$D6,$6A,$F1 ; E82B: 1F 12 28 01 1B 12 23 20 17 12 28 04 13 D6 6A F1 | unclassified
        FCB     $9D,$1D,$25,$0C,$D6,$68,$F1,$9D,$1E,$25,$05,$D6,$9E,$F1,$9D,$1F ; E83B: 9D 1D 25 0C D6 68 F1 9D 1E 25 05 D6 9E F1 9D 1F | unclassified
        FCB     $39,$D6,$5F,$C4,$07,$26,$02,$C6,$06,$54,$F1,$90,$3D,$24,$03,$F6 ; E84B: 39 D6 5F C4 07 26 02 C6 06 54 F1 90 3D 24 03 F6 | unclassified
        FCB     $90,$3D,$11,$23,$01,$17,$39,$18,$A6,$02,$18,$A0,$06,$26,$10,$18 ; E85B: 90 3D 11 23 01 17 39 18 A6 02 18 A0 06 26 10 18 | unclassified
        FCB     $E6,$03,$27,$06,$5A,$18,$E7,$03,$26,$2F,$18,$ED,$07,$20,$2A,$37 ; E86B: E6 03 27 06 5A 18 E7 03 26 2F 18 ED 07 20 2A 37 | unclassified
        FCB     $18,$E6,$03,$27,$11,$16,$4F,$05,$05,$05,$03,$18,$EC,$00,$18,$A3 ; E87B: 18 E6 03 27 11 16 4F 05 05 05 03 18 EC 00 18 A3 | unclassified
        FCB     $04,$8F,$03,$CD,$EF,$07,$CD,$EE,$00,$CD,$EF,$04,$18,$A6,$02,$18 ; E88B: 04 8F 03 CD EF 07 CD EE 00 CD EF 04 18 A6 02 18 | unclassified
        FCB     $A7,$06,$32,$18,$A7,$03,$18,$EC,$07,$39  ; E89B: A7 06 32 18 A7 03 18 EC 07 39 | unclassified
L_E8A5:
        JMP     L_4105                                   ; E8A5: 7E 41 05 | ext
        FCB     $86,$01,$BD,$E8,$EC,$86,$10,$8D,$28,$A6,$31,$B7,$01,$9C,$A6,$32 ; E8A8: 86 01 BD E8 EC 86 10 8D 28 A6 31 B7 01 9C A6 32 | unclassified
        FCB     $B7,$01,$99,$A6,$33,$B7,$01,$9B,$A6,$34,$B7,$01,$9E,$86,$14,$8D ; E8B8: B7 01 99 A6 33 B7 01 9B A6 34 B7 01 9E 86 14 8D | unclassified
        FCB     $10,$A6,$31,$B7,$01,$9D,$A6,$32,$B7,$01,$9A,$A6,$33,$B7,$01,$9F ; E8C8: 10 A6 31 B7 01 9D A6 32 B7 01 9A A6 33 B7 01 9F | unclassified
        FCB     $39                                      ; E8D8: 39 | unclassified
L_E8D9:
        STAA    $3030                                    ; E8D9: B7 30 30 | ext
        LDAB    #$0C                                     ; E8DC: C6 0C | imm8
L_E8DE:
        BRSET   $30,X,$80,L_E8EB                         ; E8DE: 1E 30 80 09 | ixbitrel
        DECB                                             ; E8E2: 5A | inh
        BNE     L_E8DE                                   ; E8E3: 26 F9 | rel
        BSET    $41,$01                                  ; E8E5: 14 41 01 | dirbit
        BSET    $4B,$02                                  ; E8E8: 14 4B 02 | dirbit
L_E8EB:
        RTS                                              ; E8EB: 39 | inh
L_E8EC:
        JMP     L_40E2                                   ; E8EC: 7E 40 E2 | ext
        FCB     $48,$48,$48,$AA,$08,$A7,$08,$39,$96,$66,$80,$80,$E6,$00,$3D,$7D ; E8EF: 48 48 48 AA 08 A7 08 39 96 66 80 80 E6 00 3D 7D | unclassified
        FCB     $00,$66,$2B,$02,$A0,$00,$8B,$40,$2E,$03,$CC,$00,$00,$05,$39 ; E8FF: 00 66 2B 02 A0 00 8B 40 2E 03 CC 00 00 05 39 | unclassified
L_E90E:
        LDX     #$0232                                   ; E90E: CE 02 32 | imm16
        LDAA    #$80                                     ; E911: 86 80 | imm8
L_E913:
        STAA    $00,X                                    ; E913: A7 00 | ix
        INX                                              ; E915: 08 | inh
        CPX     #$0241                                   ; E916: 8C 02 41 | imm16
        BLS     L_E913                                   ; E919: 23 F8 | rel
        RTS                                              ; E91B: 39 | inh
L_E91C:
        LDAA    $82D6                                    ; E91C: B6 82 D6 | ext
        LDAB    $82D7                                    ; E91F: F6 82 D7 | ext
        LDX     #$0232                                   ; E922: CE 02 32 | imm16
L_E925:
        CMPA    $00,X                                    ; E925: A1 00 | ix
        BCC     L_E92B                                   ; E927: 24 02 | rel
        STAA    $00,X                                    ; E929: A7 00 | ix
L_E92B:
        CMPB    $00,X                                    ; E92B: E1 00 | ix
        BLS     L_E931                                   ; E92D: 23 02 | rel
        STAB    $00,X                                    ; E92F: E7 00 | ix
L_E931:
        INX                                              ; E931: 08 | inh
        CPX     #$0241                                   ; E932: 8C 02 41 | imm16
        BLS     L_E925                                   ; E935: 23 EE | rel
        RTS                                              ; E937: 39 | inh
L_E938:
        LDY     #$0000                                   ; E938: 18 CE 00 00 | imm16
        CLRA                                             ; E93C: 4F | inh
L_E93D:
        INCA                                             ; E93D: 4C | inh
        BNE     L_E94A                                   ; E93E: 26 0A | rel
        LDAB    #$55                                     ; E940: C6 55 | imm8
        STAB    $303A                                    ; E942: F7 30 3A | ext
        LDAB    #$AA                                     ; E945: C6 AA | imm8
        STAB    $303A                                    ; E947: F7 30 3A | ext
L_E94A:
        LDAB    $00,X                                    ; E94A: E6 00 | ix
        ABY                                              ; E94C: 18 3A | inh
        INX                                              ; E94E: 08 | inh
        BNE     L_E93D                                   ; E94F: 26 EC | rel
        RTS                                              ; E951: 39 | inh
L_E952:
        LDX     #$003C                                   ; E952: CE 00 3C | imm16
        LDAB    #$24                                     ; E955: C6 24 | imm8
        CLRA                                             ; E957: 4F | inh
L_E958:
        SUBA    $00,X                                    ; E958: A0 00 | ix
        DEX                                              ; E95A: 09 | inh
        DECB                                             ; E95B: 5A | inh
        BNE     L_E958                                   ; E95C: 26 FA | rel
        RTS                                              ; E95E: 39 | inh
L_E95F:
        LDX     #$0009                                   ; E95F: CE 00 09 | imm16
        LDY     #$E9A9                                   ; E962: 18 CE E9 A9 | imm16
L_E966:
        LDAA    $18,X                                    ; E966: A6 18 | ix
        ANDA    $00,Y                                    ; E968: 18 A4 00 | iy
        STAA    $18,X                                    ; E96B: A7 18 | ix
        LDAA    $21,X                                    ; E96D: A6 21 | ix
        ANDA    $00,Y                                    ; E96F: 18 A4 00 | iy
        STAA    $21,X                                    ; E972: A7 21 | ix
        LDAA    $BE,X                                    ; E974: A6 BE | ix
        ANDA    $00,Y                                    ; E976: 18 A4 00 | iy
        STAA    $BE,X                                    ; E979: A7 BE | ix
        LDAA    $46,X                                    ; E97B: A6 46 | ix
        ANDA    $00,Y                                    ; E97D: 18 A4 00 | iy
        STAA    $46,X                                    ; E980: A7 46 | ix
        DEY                                              ; E982: 18 09 | inh
        DEX                                              ; E984: 09 | inh
        BNE     L_E966                                   ; E985: 26 DF | rel
        BCLR    $04,$80                                  ; E987: 15 04 80 | dirbit
        BCLR    $5B,$80                                  ; E98A: 15 5B 80 | dirbit
        BCLR    $E9,$22                                  ; E98D: 15 E9 22 | dirbit
        BCLR    $EB,$01                                  ; E990: 15 EB 01 | dirbit
        BCLR    $E8,$10                                  ; E993: 15 E8 10 | dirbit
        CLRA                                             ; E996: 4F | inh
        STAA    $2B                                      ; E997: 97 2B | dir
        STAA    $2C                                      ; E999: 97 2C | dir
        JSR     L_E952                                   ; E99B: BD E9 52 | ext
        STAA    $3D                                      ; E99E: 97 3D | dir
        RTS                                              ; E9A0: 39 | inh
        FCB     $1E,$5F,$0F,$C3,$D9,$FF,$FF,$FF,$FF      ; E9A1: 1E 5F 0F C3 D9 FF FF FF FF | unclassified
L_E9AA:
        LDX     #$0009                                   ; E9AA: CE 00 09 | imm16
        LDY     #$E9D2                                   ; E9AD: 18 CE E9 D2 | imm16
L_E9B1:
        LDAA    $18,X                                    ; E9B1: A6 18 | ix
        ANDA    $00,Y                                    ; E9B3: 18 A4 00 | iy
        STAA    $18,X                                    ; E9B6: A7 18 | ix
        LDAA    $21,X                                    ; E9B8: A6 21 | ix
        ANDA    $00,Y                                    ; E9BA: 18 A4 00 | iy
        STAA    $21,X                                    ; E9BD: A7 21 | ix
        DEY                                              ; E9BF: 18 09 | inh
        DEX                                              ; E9C1: 09 | inh
        BNE     L_E9B1                                   ; E9C2: 26 ED | rel
        JSR     L_E952                                   ; E9C4: BD E9 52 | ext
        STAA    $3D                                      ; E9C7: 97 3D | dir
        RTS                                              ; E9C9: 39 | inh
        FCB     $9E,$5D,$FC,$7F,$F7,$9F,$C0,$70,$8B      ; E9CA: 9E 5D FC 7F F7 9F C0 70 8B | unclassified
L_E9D3:
        LDAA    $3066                                    ; E9D3: B6 30 66 | ext
        EORA    #$80                                     ; E9D6: 88 80 | imm8
        STAA    $3066                                    ; E9D8: B7 30 66 | ext
        RTS                                              ; E9DB: 39 | inh
        FCB     $05,$25,$09,$05,$25,$06,$05,$25,$03,$05,$24,$03,$CC,$FF,$FF,$39 ; E9DC: 05 25 09 05 25 06 05 25 03 05 24 03 CC FF FF 39 | unclassified
L_E9EC:
        CLRA                                             ; E9EC: 4F | inh
        BRSET   $5B,$10,L_EA31                           ; E9ED: 12 5B 10 40 | dirbitrel
        LDAB    $0159                                    ; E9F1: F6 01 59 | ext
        CMPB    $0247                                    ; E9F4: F1 02 47 | ext
        BHI     L_EA31                                   ; E9F7: 22 38 | rel
        LDAA    $E8                                      ; E9F9: 96 E8 | dir
        ANDA    #$0C                                     ; E9FB: 84 0C | imm8
        BEQ     L_EA04                                   ; E9FD: 27 05 | rel
        CMPB    $85A8                                    ; E9FF: F1 85 A8 | ext
        BCS     L_EA4B                                   ; EA02: 25 47 | rel
L_EA04:
        LDAA    $DD                                      ; EA04: 96 DD | dir
        CMPA    $8025                                    ; EA06: B1 80 25 | ext
        BHI     L_EA46                                   ; EA09: 22 3B | rel
        LDAA    $016A                                    ; EA0B: B6 01 6A | ext
        CMPA    $8026                                    ; EA0E: B1 80 26 | ext
        BLS     L_EA46                                   ; EA11: 23 33 | rel
        SUBA    $016E                                    ; EA13: B0 01 6E | ext
        BCC     L_EA19                                   ; EA16: 24 01 | rel
        NEGA                                             ; EA18: 40 | inh
L_EA19:
        CMPA    $8027                                    ; EA19: B1 80 27 | ext
        BHI     L_EA46                                   ; EA1C: 22 28 | rel
        LDAA    $016A                                    ; EA1E: B6 01 6A | ext
        LDX     #$81A2                                   ; EA21: CE 81 A2 | imm16
        JSR     L_EBFD                                   ; EA24: BD EB FD | ext
        LDAB    $DE                                      ; EA27: D6 DE | dir
        SUBB    #$10                                     ; EA29: C0 10 | imm8
        BCC     L_EA2E                                   ; EA2B: 24 01 | rel
        CLRB                                             ; EA2D: 5F | inh
L_EA2E:
        MUL                                              ; EA2E: 3D | inh
        ADCA    #$00                                     ; EA2F: 89 00 | imm8
L_EA31:
        ADDA    $0159                                    ; EA31: BB 01 59 | ext
        BCC     L_EA38                                   ; EA34: 24 02 | rel
        LDAA    #$FF                                     ; EA36: 86 FF | imm8
L_EA38:
        STAA    $0246                                    ; EA38: B7 02 46 | ext
        LDAB    $8028                                    ; EA3B: F6 80 28 | ext
        LDX     $0247                                    ; EA3E: FE 02 47 | ext
        JSR     L_EBA8                                   ; EA41: BD EB A8 | ext
        BRA     L_EA52                                   ; EA44: 20 0C | rel
L_EA46:
        LDAA    $0247                                    ; EA46: B6 02 47 | ext
        BNE     L_EA55                                   ; EA49: 26 0A | rel
L_EA4B:
        LDAA    $85A8                                    ; EA4B: B6 85 A8 | ext
        CLRB                                             ; EA4E: 5F | inh
        STAA    $0246                                    ; EA4F: B7 02 46 | ext
L_EA52:
        STD     $0247                                    ; EA52: FD 02 47 | ext
L_EA55:
        RTS                                              ; EA55: 39 | inh
L_EA56:
        LDAA    $0247                                    ; EA56: B6 02 47 | ext
        SUBA    #$0D                                     ; EA59: 80 0D | imm8
        LDAB    #$97                                     ; EA5B: C6 97 | imm8
        MUL                                              ; EA5D: 3D | inh
        ADCA    #$00                                     ; EA5E: 89 00 | imm8
        CMPA    #$8F                                     ; EA60: 81 8F | imm8
        BLS     L_EA66                                   ; EA62: 23 02 | rel
        LDAA    #$8F                                     ; EA64: 86 8F | imm8
L_EA66:
        LDAB    #$60                                     ; EA66: C6 60 | imm8
L_EA68:
        RTS                                              ; EA68: 39 | inh
L_EA69:
        LDAA    $019A                                    ; EA69: B6 01 9A | ext
        LDAB    $E8                                      ; EA6C: D6 E8 | dir
        BITB    #$48                                     ; EA6E: C5 48 | imm8
        BEQ     L_EA9B                                   ; EA70: 27 29 | rel
        BRCLR   $73,$80,L_EA98                           ; EA72: 13 73 80 22 | dirbitrel
        LDAA    $85A9                                    ; EA76: B6 85 A9 | ext
        LDAB    $016A                                    ; EA79: F6 01 6A | ext
        MUL                                              ; EA7C: 3D | inh
        ASLD                                             ; EA7D: 05 | inh
        BCS     L_EA98                                   ; EA7E: 25 18 | rel
        ASLD                                             ; EA80: 05 | inh
        BCS     L_EA98                                   ; EA81: 25 15 | rel
        PSHA                                             ; EA83: 36 | inh
        LDAA    $DE                                      ; EA84: 96 DE | dir
        LSRA                                             ; EA86: 44 | inh
        LDX     #$85AA                                   ; EA87: CE 85 AA | imm16
        LDAB    #$10                                     ; EA8A: C6 10 | imm8
        JSR     L_EBE1                                   ; EA8C: BD EB E1 | ext
        PULB                                             ; EA8F: 33 | inh
        ABA                                              ; EA90: 1B | inh
        BCS     L_EA98                                   ; EA91: 25 05 | rel
        CMPA    $85A8                                    ; EA93: B1 85 A8 | ext
        BLS     L_EA9B                                   ; EA96: 23 03 | rel
L_EA98:
        LDAA    $85A8                                    ; EA98: B6 85 A8 | ext
L_EA9B:
        LDX     #$8012                                   ; EA9B: CE 80 12 | imm16
        LDAB    $64                                      ; EA9E: D6 64 | dir
        ANDB    #$01                                     ; EAA0: C4 01 | imm8
        ABX                                              ; EAA2: 3A | inh
        LDAB    $00,X                                    ; EAA3: E6 00 | ix
        LDX     $0156                                    ; EAA5: FE 01 56 | ext
        JSR     L_EBA8                                   ; EAA8: BD EB A8 | ext
        STD     $0156                                    ; EAAB: FD 01 56 | ext
        ASLB                                             ; EAAE: 58 | inh
        ADCA    #$00                                     ; EAAF: 89 00 | imm8
        STAA    $0159                                    ; EAB1: B7 01 59 | ext
        LDX     #$0156                                   ; EAB4: CE 01 56 | imm16
        LDAA    #$BD                                     ; EAB7: 86 BD | imm8
        JSR     L_ECB3                                   ; EAB9: BD EC B3 | ext
        ADDD    #$1532                                   ; EABC: C3 15 32 | imm16
        STAA    $015A                                    ; EABF: B7 01 5A | ext
        RTS                                              ; EAC2: 39 | inh
L_EAC3:
        SEI                                              ; EAC3: 0F | inh
        LDAA    $0800                                    ; EAC4: B6 08 00 | ext
        ANDA    #$0F                                     ; EAC7: 84 0F | imm8
        LDAB    $6F                                      ; EAC9: D6 6F | dir
        ANDB    #$F0                                     ; EACB: C4 F0 | imm8
        JSR     L_41D4                                   ; EACD: BD 41 D4 | ext
        ABA                                              ; EAD0: 1B | inh
        STAA    $6F                                      ; EAD1: 97 6F | dir
        LDAA    $70                                      ; EAD3: 96 70 | dir
        JSR     L_4201                                   ; EAD5: BD 42 01 | ext
        LDAA    $0804                                    ; EAD8: B6 08 04 | ext
        STAA    $71                                      ; EADB: 97 71 | dir
        ANDA    #$1C                                     ; EADD: 84 1C | imm8
        ORAA    #$82                                     ; EADF: 8A 82 | imm8
        BRCLR   $71,$02,L_EAE7                           ; EAE1: 13 71 02 02 | dirbitrel
        ORAA    #$20                                     ; EAE5: 8A 20 | imm8
L_EAE7:
        BRCLR   $71,$01,L_EAED                           ; EAE7: 13 71 01 02 | dirbitrel
        ORAA    #$40                                     ; EAEB: 8A 40 | imm8
L_EAED:
        STAA    $58                                      ; EAED: 97 58 | dir
        LDAA    $72                                      ; EAEF: 96 72 | dir
        STAA    $0807                                    ; EAF1: B7 08 07 | ext
        CLI                                              ; EAF4: 0E | inh
        RTS                                              ; EAF5: 39 | inh
L_EAF6:
        MUL                                              ; EAF6: 3D | inh
        ASLD                                             ; EAF7: 05 | inh
        BCS     L_EB00                                   ; EAF8: 25 06 | rel
        TSTB                                             ; EAFA: 5D | inh
        BPL     L_EB02                                   ; EAFB: 2A 05 | rel
        INCA                                             ; EAFD: 4C | inh
        BNE     L_EB02                                   ; EAFE: 26 02 | rel
L_EB00:
        LDAA    #$FF                                     ; EB00: 86 FF | imm8
L_EB02:
        RTS                                              ; EB02: 39 | inh
L_EB03:
        LDAA    $019D                                    ; EB03: B6 01 9D | ext
        LDAB    $E8                                      ; EB06: D6 E8 | dir
        BITB    #$24                                     ; EB08: C5 24 | imm8
        BEQ     L_EB0F                                   ; EB0A: 27 03 | rel
        LDAA    $8592                                    ; EB0C: B6 85 92 | ext
L_EB0F:
        PSHA                                             ; EB0F: 36 | inh
        LDAB    $0170                                    ; EB10: F6 01 70 | ext
        CBA                                              ; EB13: 11 | inh
        BHI     L_EB22                                   ; EB14: 22 0C | rel
        LDX     $0170                                    ; EB16: FE 01 70 | ext
        LDAB    $82A6                                    ; EB19: F6 82 A6 | ext
        JSR     L_EBA8                                   ; EB1C: BD EB A8 | ext
        STD     $0170                                    ; EB1F: FD 01 70 | ext
L_EB22:
        LDD     $0170                                    ; EB22: FC 01 70 | ext
        ADDD    #$0080                                   ; EB25: C3 00 80 | imm16
        TAB                                              ; EB28: 16 | inh
        PULA                                             ; EB29: 32 | inh
        SBA                                              ; EB2A: 10 | inh
        BCC     L_EB2E                                   ; EB2B: 24 01 | rel
        CLRA                                             ; EB2D: 4F | inh
L_EB2E:
        LDAB    $82A4                                    ; EB2E: F6 82 A4 | ext
        BSR     L_EB37                                   ; EB31: 8D 04 | rel
        STAA    $016A                                    ; EB33: B7 01 6A | ext
        RTS                                              ; EB36: 39 | inh
L_EB37:
        MUL                                              ; EB37: 3D | inh
        ASLD                                             ; EB38: 05 | inh
        BCS     L_EB43                                   ; EB39: 25 08 | rel
        ASLD                                             ; EB3B: 05 | inh
        BCS     L_EB43                                   ; EB3C: 25 05 | rel
        ADDD    #$0080                                   ; EB3E: C3 00 80 | imm16
        BCC     L_EB45                                   ; EB41: 24 02 | rel
L_EB43:
        LDAA    #$FF                                     ; EB43: 86 FF | imm8
L_EB45:
        RTS                                              ; EB45: 39 | inh
L_EB46:
        LDX     $0182                                    ; EB46: FE 01 82 | ext
        CPX     #$FEF0                                   ; EB49: 8C FE F0 | imm16
        BHI     L_EB58                                   ; EB4C: 22 0A | rel
        LDAA    #$FF                                     ; EB4E: 86 FF | imm8
        JSR     L_EBA8                                   ; EB50: BD EB A8 | ext
        STD     $0182                                    ; EB53: FD 01 82 | ext
        BRA     L_EB5E                                   ; EB56: 20 06 | rel
L_EB58:
        BCLR    $75,$20                                  ; EB58: 15 75 20 | dirbit
        BSET    $75,$40                                  ; EB5B: 14 75 40 | dirbit
L_EB5E:
        RTS                                              ; EB5E: 39 | inh
L_EB5F:
        PSHX                                             ; EB5F: 3C | inh
        TSX                                              ; EB60: 30 | inh
        SUBD    $00,X                                    ; EB61: A3 00 | ix
        PSHB                                             ; EB63: 37 | inh
        LDAB    $00,Y                                    ; EB64: 18 E6 00 | iy
        BCS     L_EB6C                                   ; EB67: 25 03 | rel
        MUL                                              ; EB69: 3D | inh
        BRA     L_EB70                                   ; EB6A: 20 04 | rel
L_EB6C:
        MUL                                              ; EB6C: 3D | inh
        SUBA    $00,Y                                    ; EB6D: 18 A0 00 | iy
L_EB70:
        ADDD    $00,X                                    ; EB70: E3 00 | ix
        STD     $00,X                                    ; EB72: ED 00 | ix
        PULA                                             ; EB74: 32 | inh
        LDAB    $00,Y                                    ; EB75: 18 E6 00 | iy
        MUL                                              ; EB78: 3D | inh
        ADCA    $01,X                                    ; EB79: A9 01 | ix
        TAB                                              ; EB7B: 16 | inh
        LDAA    $00,X                                    ; EB7C: A6 00 | ix
        ADCA    #$00                                     ; EB7E: 89 00 | imm8
        PULX                                             ; EB80: 38 | inh
        RTS                                              ; EB81: 39 | inh
        FCB     $3C,$30,$A3,$00,$37,$2D,$06,$18,$E6,$00,$3D,$20,$07,$18,$E6,$00 ; EB82: 3C 30 A3 00 37 2D 06 18 E6 00 3D 20 07 18 E6 00 | unclassified
        FCB     $3D,$18,$A0,$00,$E3,$00,$ED,$00,$32,$18,$E6,$00,$3D,$A9,$01,$16 ; EB92: 3D 18 A0 00 E3 00 ED 00 32 18 E6 00 3D A9 01 16 | unclassified
        FCB     $A6,$00,$89,$00,$38,$39                  ; EBA2: A6 00 89 00 38 39 | unclassified
L_EBA8:
        PSHB                                             ; EBA8: 37 | inh
        PSHX                                             ; EBA9: 3C | inh
        PSHX                                             ; EBAA: 3C | inh
        TSX                                              ; EBAB: 30 | inh
        SUBA    $00,X                                    ; EBAC: A0 00 | ix
        BCC     L_EBB7                                   ; EBAE: 24 07 | rel
        NEGB                                             ; EBB0: 50 | inh
        ADDB    $00,X                                    ; EBB1: EB 00 | ix
        STAB    $00,X                                    ; EBB3: E7 00 | ix
        LDAB    $04,X                                    ; EBB5: E6 04 | ix
L_EBB7:
        MUL                                              ; EBB7: 3D | inh
        STAB    $01,X                                    ; EBB8: E7 01 | ix
        PSHA                                             ; EBBA: 36 | inh
        LDD     $03,X                                    ; EBBB: EC 03 | ix
        NEGB                                             ; EBBD: 50 | inh
        BEQ     L_EBC3                                   ; EBBE: 27 03 | rel
        MUL                                              ; EBC0: 3D | inh
        ADCA    #$00                                     ; EBC1: 89 00 | imm8
L_EBC3:
        TAB                                              ; EBC3: 16 | inh
        PULA                                             ; EBC4: 32 | inh
        ADDD    $00,X                                    ; EBC5: E3 00 | ix
        PULX                                             ; EBC7: 38 | inh
        PULX                                             ; EBC8: 38 | inh
        INS                                              ; EBC9: 31 | inh
        RTS                                              ; EBCA: 39 | inh
        FCB     $B6,$01,$6A,$E6,$00,$C1,$03,$27,$0A,$B6,$01,$5D,$E6,$00,$27,$03 ; EBCB: B6 01 6A E6 00 C1 03 27 0A B6 01 5D E6 00 27 03 | unclassified
        FCB     $B6,$01,$53,$08,$39                      ; EBDB: B6 01 53 08 39 | unclassified
L_EBE0:
        CLRB                                             ; EBE0: 5F | inh
L_EBE1:
        CMPA    $00,X                                    ; EBE1: A1 00 | ix
        BLS     L_EBE7                                   ; EBE3: 23 02 | rel
        LDAA    $00,X                                    ; EBE5: A6 00 | ix
L_EBE7:
        INX                                              ; EBE7: 08 | inh
        BSR     L_EC04                                   ; EBE8: 8D 1A | rel
        RTS                                              ; EBEA: 39 | inh
        FCB     $3C,$37,$A0,$00,$24,$01,$4F,$A1,$01,$23,$02,$A6,$01,$C6,$02,$3A ; EBEB: 3C 37 A0 00 24 01 4F A1 01 23 02 A6 01 C6 02 3A | unclassified
        FCB     $20,$02                                  ; EBFB: 20 02 | unclassified
L_EBFD:
        PSHX                                             ; EBFD: 3C | inh
        PSHB                                             ; EBFE: 37 | inh
        LDAB    $00,X                                    ; EBFF: E6 00 | ix
        INX                                              ; EC01: 08 | inh
        BRA     L_EC0C                                   ; EC02: 20 08 | rel
L_EC04:
        SBA                                              ; EC04: 10 | inh
        BCC     L_EC08                                   ; EC05: 24 01 | rel
        CLRA                                             ; EC07: 4F | inh
L_EC08:
        PSHX                                             ; EC08: 3C | inh
        PSHB                                             ; EC09: 37 | inh
        LDAB    #$10                                     ; EC0A: C6 10 | imm8
L_EC0C:
        MUL                                              ; EC0C: 3D | inh
        PSHB                                             ; EC0D: 37 | inh
        TAB                                              ; EC0E: 16 | inh
        ABX                                              ; EC0F: 3A | inh
        LDD     $00,X                                    ; EC10: EC 00 | ix
        SBA                                              ; EC12: 10 | inh
        PULB                                             ; EC13: 33 | inh
        BCC     L_EC1C                                   ; EC14: 24 06 | rel
        NEGA                                             ; EC16: 40 | inh
        MUL                                              ; EC17: 3D | inh
        ADCA    $00,X                                    ; EC18: A9 00 | ix
        BRA     L_EC22                                   ; EC1A: 20 06 | rel
L_EC1C:
        MUL                                              ; EC1C: 3D | inh
        ADCA    #$00                                     ; EC1D: 89 00 | imm8
        NEGA                                             ; EC1F: 40 | inh
        ADDA    $00,X                                    ; EC20: AB 00 | ix
L_EC22:
        PULB                                             ; EC22: 33 | inh
        PULX                                             ; EC23: 38 | inh
        RTS                                              ; EC24: 39 | inh
L_EC25:
        PSHY                                             ; EC25: 18 3C | inh
        PSHB                                             ; EC27: 37 | inh
        PSHX                                             ; EC28: 3C | inh
        SUBA    $00,X                                    ; EC29: A0 00 | ix
        BCC     L_EC2E                                   ; EC2B: 24 01 | rel
        CLRA                                             ; EC2D: 4F | inh
L_EC2E:
        SUBB    $01,X                                    ; EC2E: E0 01 | ix
        BCC     L_EC33                                   ; EC30: 24 01 | rel
        CLRB                                             ; EC32: 5F | inh
L_EC33:
        PSHX                                             ; EC33: 3C | inh
        PULY                                             ; EC34: 18 38 | inh
        PSHA                                             ; EC36: 36 | inh
        LDAA    #$10                                     ; EC37: 86 10 | imm8
        MUL                                              ; EC39: 3D | inh
        PSHB                                             ; EC3A: 37 | inh
        TAB                                              ; EC3B: 16 | inh
        ABX                                              ; EC3C: 3A | inh
        PULA                                             ; EC3D: 32 | inh
        PULB                                             ; EC3E: 33 | inh
        PSHA                                             ; EC3F: 36 | inh
        LDAA    #$10                                     ; EC40: 86 10 | imm8
        MUL                                              ; EC42: 3D | inh
        PSHB                                             ; EC43: 37 | inh
        LDAB    $02,Y                                    ; EC44: 18 E6 02 | iy
        MUL                                              ; EC47: 3D | inh
        ABX                                              ; EC48: 3A | inh
        PSHX                                             ; EC49: 3C | inh
        LDAB    $02,Y                                    ; EC4A: 18 E6 02 | iy
        ABX                                              ; EC4D: 3A | inh
        TSY                                              ; EC4E: 18 30 | inh
        LDD     $03,X                                    ; EC50: EC 03 | ix
        SBA                                              ; EC52: 10 | inh
        LDAB    $03,Y                                    ; EC53: 18 E6 03 | iy
        BCC     L_EC5E                                   ; EC56: 24 06 | rel
        NEGA                                             ; EC58: 40 | inh
        MUL                                              ; EC59: 3D | inh
        ADCA    $03,X                                    ; EC5A: A9 03 | ix
        BRA     L_EC64                                   ; EC5C: 20 06 | rel
L_EC5E:
        MUL                                              ; EC5E: 3D | inh
        ADCA    #$00                                     ; EC5F: 89 00 | imm8
        NEGA                                             ; EC61: 40 | inh
        ADDA    $03,X                                    ; EC62: AB 03 | ix
L_EC64:
        PULX                                             ; EC64: 38 | inh
        PSHA                                             ; EC65: 36 | inh
        LDD     $03,X                                    ; EC66: EC 03 | ix
        SBA                                              ; EC68: 10 | inh
        LDAB    $03,Y                                    ; EC69: 18 E6 03 | iy
        BCC     L_EC74                                   ; EC6C: 24 06 | rel
        NEGA                                             ; EC6E: 40 | inh
        MUL                                              ; EC6F: 3D | inh
        ADCA    $03,X                                    ; EC70: A9 03 | ix
        BRA     L_EC7A                                   ; EC72: 20 06 | rel
L_EC74:
        MUL                                              ; EC74: 3D | inh
        ADCA    #$00                                     ; EC75: 89 00 | imm8
        NEGA                                             ; EC77: 40 | inh
        ADDA    $03,X                                    ; EC78: AB 03 | ix
L_EC7A:
        PULB                                             ; EC7A: 33 | inh
        PSHA                                             ; EC7B: 36 | inh
        SBA                                              ; EC7C: 10 | inh
        LDAB    $02,Y                                    ; EC7D: 18 E6 02 | iy
        BCC     L_EC89                                   ; EC80: 24 07 | rel
        NEGA                                             ; EC82: 40 | inh
        MUL                                              ; EC83: 3D | inh
        ADCA    $01,Y                                    ; EC84: 18 A9 01 | iy
        BRA     L_EC90                                   ; EC87: 20 07 | rel
L_EC89:
        MUL                                              ; EC89: 3D | inh
        ADCA    #$00                                     ; EC8A: 89 00 | imm8
        NEGA                                             ; EC8C: 40 | inh
        ADDA    $01,Y                                    ; EC8D: 18 AB 01 | iy
L_EC90:
        INS                                              ; EC90: 31 | inh
        PULX                                             ; EC91: 38 | inh
        PULX                                             ; EC92: 38 | inh
        PULB                                             ; EC93: 33 | inh
        PULY                                             ; EC94: 18 38 | inh
        RTS                                              ; EC96: 39 | inh
        FCB     $3C,$37,$36,$30,$18,$A6,$00,$BD,$EC,$B3,$38,$38,$3C,$37,$36,$18 ; EC97: 3C 37 36 30 18 A6 00 BD EC B3 38 38 3C 37 36 18 | unclassified
        FCB     $A6,$00,$40,$BD,$EC,$B3,$30,$E3,$00,$38,$38,$39 ; ECA7: A6 00 40 BD EC B3 30 E3 00 38 38 39 | unclassified
L_ECB3:
        PSHX                                             ; ECB3: 3C | inh
        PSHA                                             ; ECB4: 36 | inh
        LDAB    $01,X                                    ; ECB5: E6 01 | ix
        MUL                                              ; ECB7: 3D | inh
        ADCA    #$00                                     ; ECB8: 89 00 | imm8
        PSHA                                             ; ECBA: 36 | inh
        LDAA    $00,X                                    ; ECBB: A6 00 | ix
        TSX                                              ; ECBD: 30 | inh
        LDAB    $01,X                                    ; ECBE: E6 01 | ix
        MUL                                              ; ECC0: 3D | inh
        ADDB    $00,X                                    ; ECC1: EB 00 | ix
        ADCA    #$00                                     ; ECC3: 89 00 | imm8
        PULX                                             ; ECC5: 38 | inh
        PULX                                             ; ECC6: 38 | inh
        RTS                                              ; ECC7: 39 | inh
        FCB     $3C,$36,$3C,$37,$36,$30,$A6,$03,$3D,$ED,$05,$EC,$01,$3D,$EB,$05 ; ECC8: 3C 36 3C 37 36 30 A6 03 3D ED 05 EC 01 3D EB 05 | unclassified
        FCB     $89,$00,$ED,$04,$A6,$00,$E6,$03,$6F,$03,$3D,$E3,$04,$69,$03,$ED ; ECD8: 89 00 ED 04 A6 00 E6 03 6F 03 3D E3 04 69 03 ED | unclassified
        FCB     $04,$A6,$00,$E6,$02,$3D,$E3,$03,$31,$38,$38,$38,$39 ; ECE8: 04 A6 00 E6 02 3D E3 03 31 38 38 38 39 | unclassified
L_ECF5:
        BRCLR   $43,$40,L_ECFC                           ; ECF5: 13 43 40 03 | dirbitrel
        JSR     $5806                                    ; ECF9: BD 58 06 | ext
L_ECFC:
        LDAA    #$F7                                     ; ECFC: 86 F7 | imm8
        STAA    $0873                                    ; ECFE: B7 08 73 | ext
        RTS                                              ; ED01: 39 | inh
L_ED02:
        LDX     $5800                                    ; ED02: FE 58 00 | ext
        CPX     #$7E58                                   ; ED05: 8C 7E 58 | imm16
        BNE     L_ED0D                                   ; ED08: 26 03 | rel
        JSR     $580C                                    ; ED0A: BD 58 0C | ext
L_ED0D:
        RTS                                              ; ED0D: 39 | inh
        FCB     $86,$40,$B7,$30,$23,$FE,$01,$A8,$12,$44,$04,$17,$27,$0B,$14,$44 ; ED0E: 86 40 B7 30 23 FE 01 A8 12 44 04 17 27 0B 14 44 | unclassified
        FCB     $04,$B6,$08,$30,$8A,$40,$B7,$08,$30,$FC,$30,$18,$5F,$8B,$10,$84 ; ED1E: 04 B6 08 30 8A 40 B7 08 30 FC 30 18 5F 8B 10 84 | unclassified
        FCB     $F0,$20,$1A,$08,$8C,$10,$00,$27,$0C,$09,$15,$44,$04,$B6,$08,$30 ; ED2E: F0 20 1A 08 8C 10 00 27 0C 09 15 44 04 B6 08 30 | unclassified
        FCB     $84,$BF,$B7,$08,$30,$3C,$30,$FC,$30,$18,$E3,$00,$38,$FD,$30,$18 ; ED3E: 84 BF B7 08 30 3C 30 FC 30 18 E3 00 38 FD 30 18 | unclassified
        FCB     $3B                                      ; ED4E: 3B | unclassified
L_ED4F:
        LDAA    $45                                      ; ED4F: 96 45 | dir
        ANDA    #$03                                     ; ED51: 84 03 | imm8
        BNE     L_EDB2                                   ; ED53: 26 5D | rel
        LDX     #$8666                                   ; ED55: CE 86 66 | imm16
        LDAB    $02                                      ; ED58: D6 02 | dir
        ANDB    #$1F                                     ; ED5A: C4 1F | imm8
        ABX                                              ; ED5C: 3A | inh
        LDX     $00,X                                    ; ED5D: EE 00 | ix
        BEQ     L_EDB2                                   ; ED5F: 27 51 | rel
        LDAA    $02,X                                    ; ED61: A6 02 | ix
        BEQ     L_EDB2                                   ; ED63: 27 4D | rel
        BRSET   $46,$40,L_EDAF                           ; ED65: 12 46 40 46 | dirbitrel
        BSET    $46,$40                                  ; ED69: 14 46 40 | dirbit
        JSR     L_5A2C                                   ; ED6C: BD 5A 2C | ext
        LDAB    $302E                                    ; ED6F: F6 30 2E | ext
        STAA    $302F                                    ; ED72: B7 30 2F | ext
        STAA    $0281                                    ; ED75: B7 02 81 | ext
        LDAB    $04,X                                    ; ED78: E6 04 | ix
        STAB    $0285                                    ; ED7A: F7 02 85 | ext
        SEI                                              ; ED7D: 0F | inh
        BEQ     L_ED99                                   ; ED7E: 27 19 | rel
        LDAA    $03,X                                    ; ED80: A6 03 | ix
        BITA    #$C0                                     ; ED82: 85 C0 | imm8
        BNE     L_ED99                                   ; ED84: 26 13 | rel
        LDY     $05,X                                    ; ED86: 1A EE 05 | ix
L_ED89:
        PSHX                                             ; ED89: 3C | inh
        LDX     $09,X                                    ; ED8A: EE 09 | ix
        LDAA    $00,X                                    ; ED8C: A6 00 | ix
        STAA    $00,Y                                    ; ED8E: 18 A7 00 | iy
        INY                                              ; ED91: 18 08 | inh
        PULX                                             ; ED93: 38 | inh
        INX                                              ; ED94: 08 | inh
        INX                                              ; ED95: 08 | inh
        DECB                                             ; ED96: 5A | inh
        BNE     L_ED89                                   ; ED97: 26 F0 | rel
L_ED99:
        LDAB    #$01                                     ; ED99: C6 01 | imm8
        STAB    $0280                                    ; ED9B: F7 02 80 | ext
        LDX     #$0800                                   ; ED9E: CE 08 00 | imm16
        JSR     L_4197                                   ; EDA1: BD 41 97 | ext
        BSET    $6F,$80                                  ; EDA4: 14 6F 80 | dirbit
        CLI                                              ; EDA7: 0E | inh
        LDAA    #$88                                     ; EDA8: 86 88 | imm8
        STAA    $302D                                    ; EDAA: B7 30 2D | ext
        BRA     L_EDB2                                   ; EDAD: 20 03 | rel
L_EDAF:
        BSET    $46,$20                                  ; EDAF: 14 46 20 | dirbit
L_EDB2:
        RTS                                              ; EDB2: 39 | inh
L_EDB3:
        LDX     #$3000                                   ; EDB3: CE 30 00 | imm16
        BRCLR   $2D,X,$20,L_EDC3                         ; EDB6: 1F 2D 20 09 | ixbitrel
        BRCLR   $2E,X,$20,L_EDE8                         ; EDBA: 1F 2E 20 2A | ixbitrel
        JSR     L_EED1                                   ; EDBE: BD EE D1 | ext
        BRA     L_EDE8                                   ; EDC1: 20 25 | rel
L_EDC3:
        BRCLR   $2D,X,$80,L_EDD0                         ; EDC3: 1F 2D 80 09 | ixbitrel
        BRCLR   $2E,X,$80,L_EDE8                         ; EDC7: 1F 2E 80 1D | ixbitrel
        JSR     L_EDE9                                   ; EDCB: BD ED E9 | ext
        BRA     L_EDE8                                   ; EDCE: 20 18 | rel
L_EDD0:
        BRCLR   $2D,X,$40,L_EDE8                         ; EDD0: 1F 2D 40 14 | ixbitrel
        BRCLR   $2E,X,$40,L_EDE8                         ; EDD4: 1F 2E 40 10 | ixbitrel
        LDAA    #$26                                     ; EDD8: 86 26 | imm8
        STAA    $2D,X                                    ; EDDA: A7 2D | ix
        LDX     #$0800                                   ; EDDC: CE 08 00 | imm16
        JSR     L_41AC                                   ; EDDF: BD 41 AC | ext
        BCLR    $6F,$80                                  ; EDE2: 15 6F 80 | dirbit
        BCLR    $46,$40                                  ; EDE5: 15 46 40 | dirbit
L_EDE8:
        RTI                                              ; EDE8: 3B | inh
L_EDE9:
        LDX     $0282                                    ; EDE9: FE 02 82 | ext
        LDAB    $0280                                    ; EDEC: F6 02 80 | ext
        DECB                                             ; EDEF: 5A | inh
        BNE     L_EE19                                   ; EDF0: 26 27 | rel
        LDAA    $04,X                                    ; EDF2: A6 04 | ix
        BRCLR   $45,$03,L_EE11                           ; EDF4: 13 45 03 19 | dirbitrel
        PSHA                                             ; EDF8: 36 | inh
        LDAB    $02AE                                    ; EDF9: F6 02 AE | ext
        LDAA    $0284                                    ; EDFC: B6 02 84 | ext
        CMPA    #$F5                                     ; EDFF: 81 F5 | imm8
        BNE     L_EE06                                   ; EE01: 26 03 | rel
        LDAB    $02B9                                    ; EE03: F6 02 B9 | ext
L_EE06:
        PULA                                             ; EE06: 32 | inh
        CMPB    #$03                                     ; EE07: C1 03 | imm8
        BNE     L_EE11                                   ; EE09: 26 06 | rel
        LDAA    $0285                                    ; EE0B: B6 02 85 | ext
        DECA                                             ; EE0E: 4A | inh
        LSRA                                             ; EE0F: 44 | inh
        INCA                                             ; EE10: 4C | inh
L_EE11:
        STAA    $0285                                    ; EE11: B7 02 85 | ext
        ADDA    #$55                                     ; EE14: 8B 55 | imm8
        JMP     L_EEAC                                   ; EE16: 7E EE AC | ext
L_EE19:
        DECB                                             ; EE19: 5A | inh
        BNE     L_EE2F                                   ; EE1A: 26 13 | rel
        BRCLR   $45,$03,L_EE2F                           ; EE1C: 13 45 03 0F | dirbitrel
        LDAA    $02AE                                    ; EE20: B6 02 AE | ext
        LDAB    $0284                                    ; EE23: F6 02 84 | ext
        CMPB    #$F5                                     ; EE26: C1 F5 | imm8
        BNE     L_EE2D                                   ; EE28: 26 03 | rel
        LDAA    $02B9                                    ; EE2A: B6 02 B9 | ext
L_EE2D:
        BRA     L_EEAC                                   ; EE2D: 20 7D | rel
L_EE2F:
        CMPB    $0285                                    ; EE2F: F1 02 85 | ext
        BCC     L_EEA6                                   ; EE32: 24 72 | rel
        BRSET   $46,$80,L_EE9A                           ; EE34: 12 46 80 62 | dirbitrel
        BRSET   $03,X,$80,L_EE47                         ; EE38: 1E 03 80 0B | ixbitrel
        BRSET   $03,X,$40,L_EE4E                         ; EE3C: 1E 03 40 0E | ixbitrel
        LDX     $05,X                                    ; EE40: EE 05 | ix
        ABX                                              ; EE42: 3A | inh
        LDAA    $00,X                                    ; EE43: A6 00 | ix
        BRA     L_EEAC                                   ; EE45: 20 65 | rel
L_EE47:
        DECB                                             ; EE47: 5A | inh
        ASLB                                             ; EE48: 58 | inh
        ABX                                              ; EE49: 3A | inh
        LDX     $09,X                                    ; EE4A: EE 09 | ix
        BRA     L_EE7A                                   ; EE4C: 20 2C | rel
L_EE4E:
        DECB                                             ; EE4E: 5A | inh
        LDX     $05,X                                    ; EE4F: EE 05 | ix
        PSHB                                             ; EE51: 37 | inh
        LDAA    $02AE                                    ; EE52: B6 02 AE | ext
        LDAB    $0284                                    ; EE55: F6 02 84 | ext
        CMPB    #$F4                                     ; EE58: C1 F4 | imm8
        BEQ     L_EE64                                   ; EE5A: 27 08 | rel
        LDAA    $02B9                                    ; EE5C: B6 02 B9 | ext
        CMPB    #$F5                                     ; EE5F: C1 F5 | imm8
        BEQ     L_EE64                                   ; EE61: 27 01 | rel
        CLRA                                             ; EE63: 4F | inh
L_EE64:
        PULB                                             ; EE64: 33 | inh
        CMPA    #$02                                     ; EE65: 81 02 | imm8
        BEQ     L_EE76                                   ; EE67: 27 0D | rel
        ASLB                                             ; EE69: 58 | inh
        INCB                                             ; EE6A: 5C | inh
        CMPA    #$04                                     ; EE6B: 81 04 | imm8
        BNE     L_EE71                                   ; EE6D: 26 02 | rel
        ADDB    #$0A                                     ; EE6F: CB 0A | imm8
L_EE71:
        ABX                                              ; EE71: 3A | inh
        LDX     $00,X                                    ; EE72: EE 00 | ix
        BRA     L_EE7A                                   ; EE74: 20 04 | rel
L_EE76:
        INX                                              ; EE76: 08 | inh
        LDX     $00,X                                    ; EE77: EE 00 | ix
        ABX                                              ; EE79: 3A | inh
L_EE7A:
        CPX     #$1000                                   ; EE7A: 8C 10 00 | imm16
        BCS     L_EEA2                                   ; EE7D: 25 23 | rel
        CPX     #$6FFF                                   ; EE7F: 8C 6F FF | imm16
        BHI     L_EEA2                                   ; EE82: 22 1E | rel
        XGDX                                             ; EE84: 8F | inh
        BRCLR   $74,$08,L_EE8D                           ; EE85: 13 74 08 04 | dirbitrel
        ANDA    #$8F                                     ; EE89: 84 8F | imm8
        BRA     L_EE8F                                   ; EE8B: 20 02 | rel
L_EE8D:
        ANDA    #$BF                                     ; EE8D: 84 BF | imm8
L_EE8F:
        XGDX                                             ; EE8F: 8F | inh
        LDD     $00,X                                    ; EE90: EC 00 | ix
        STAB    $0286                                    ; EE92: F7 02 86 | ext
        BSET    $46,$80                                  ; EE95: 14 46 80 | dirbit
        BRA     L_EEAC                                   ; EE98: 20 12 | rel
L_EE9A:
        BCLR    $46,$80                                  ; EE9A: 15 46 80 | dirbit
        LDAA    $0286                                    ; EE9D: B6 02 86 | ext
        BRA     L_EEAC                                   ; EEA0: 20 0A | rel
L_EEA2:
        LDAA    $00,X                                    ; EEA2: A6 00 | ix
        BRA     L_EEAC                                   ; EEA4: 20 06 | rel
L_EEA6:
        BNE     L_EEBA                                   ; EEA6: 26 12 | rel
        LDAA    $0281                                    ; EEA8: B6 02 81 | ext
        NEGA                                             ; EEAB: 40 | inh
L_EEAC:
        STAA    $302F                                    ; EEAC: B7 30 2F | ext
        ADDA    $0281                                    ; EEAF: BB 02 81 | ext
        STAA    $0281                                    ; EEB2: B7 02 81 | ext
        INC     $0280                                    ; EEB5: 7C 02 80 | ext
        BRA     L_EED0                                   ; EEB8: 20 16 | rel
L_EEBA:
        CLRA                                             ; EEBA: 4F | inh
        CLRB                                             ; EEBB: 5F | inh
        BCLR    $46,$80                                  ; EEBC: 15 46 80 | dirbit
        STD     $0280                                    ; EEBF: FD 02 80 | ext
        STD     $0282                                    ; EEC2: FD 02 82 | ext
        LDAA    $302E                                    ; EEC5: B6 30 2E | ext
        LDAA    $302F                                    ; EEC8: B6 30 2F | ext
        LDAA    #$40                                     ; EECB: 86 40 | imm8
        STAA    $302D                                    ; EECD: B7 30 2D | ext
L_EED0:
        RTS                                              ; EED0: 39 | inh
L_EED1:
        LDAB    $302E                                    ; EED1: F6 30 2E | ext
        LDAA    $302F                                    ; EED4: B6 30 2F | ext
        LDX     $0282                                    ; EED7: FE 02 82 | ext
        CLR     $0287                                    ; EEDA: 7F 02 87 | ext
        BITB    #$0E                                     ; EEDD: C5 0E | imm8
        BNE     L_EF53                                   ; EEDF: 26 72 | rel
        TAB                                              ; EEE1: 16 | inh
        ADDB    $0281                                    ; EEE2: FB 02 81 | ext
        STAB    $0281                                    ; EEE5: F7 02 81 | ext
        LDAB    $0280                                    ; EEE8: F6 02 80 | ext
        BNE     L_EF1B                                   ; EEEB: 26 2E | rel
        LDX     #$869D                                   ; EEED: CE 86 9D | imm16
        BRCLR   $74,$08,L_EEF7                           ; EEF0: 13 74 08 03 | dirbitrel
        LDX     #$F16A                                   ; EEF4: CE F1 6A | imm16
L_EEF7:
        CMPA    $02,X                                    ; EEF7: A1 02 | ix
        BEQ     L_EF01                                   ; EEF9: 27 06 | rel
        LDX     $00,X                                    ; EEFB: EE 00 | ix
        BNE     L_EEF7                                   ; EEFD: 26 F8 | rel
        BRA     L_EF53                                   ; EEFF: 20 52 | rel
L_EF01:
        CMPA    #$F4                                     ; EF01: 81 F4 | imm8
        BNE     L_EF0A                                   ; EF03: 26 05 | rel
        BSET    $45,$01                                  ; EF05: 14 45 01 | dirbit
        BRA     L_EF11                                   ; EF08: 20 07 | rel
L_EF0A:
        CMPA    #$F5                                     ; EF0A: 81 F5 | imm8
        BNE     L_EF11                                   ; EF0C: 26 03 | rel
        BSET    $45,$02                                  ; EF0E: 14 45 02 | dirbit
L_EF11:
        STX     $0282                                    ; EF11: FF 02 82 | ext
        LDAA    #$24                                     ; EF14: 86 24 | imm8
        STAA    $302D                                    ; EF16: B7 30 2D | ext
        BRA     L_EF4D                                   ; EF19: 20 32 | rel
L_EF1B:
        DECB                                             ; EF1B: 5A | inh
        BNE     L_EF2B                                   ; EF1C: 26 0D | rel
        SUBA    #$55                                     ; EF1E: 80 55 | imm8
        BCS     L_EF53                                   ; EF20: 25 31 | rel
        CMPA    #$22                                     ; EF22: 81 22 | imm8
        BHI     L_EF53                                   ; EF24: 22 2D | rel
        STAA    $0285                                    ; EF26: B7 02 85 | ext
        BRA     L_EF4D                                   ; EF29: 20 22 | rel
L_EF2B:
        DECB                                             ; EF2B: 5A | inh
        CMPB    $0285                                    ; EF2C: F1 02 85 | ext
        BCC     L_EF56                                   ; EF2F: 24 25 | rel
        TSTB                                             ; EF31: 5D | inh
        BNE     L_EF48                                   ; EF32: 26 14 | rel
        BRCLR   $45,$03,L_EF48                           ; EF34: 13 45 03 10 | dirbitrel
        CMPA    #$0A                                     ; EF38: 81 0A | imm8
        BHI     L_EF53                                   ; EF3A: 22 17 | rel
        PSHB                                             ; EF3C: 37 | inh
        TAB                                              ; EF3D: 16 | inh
        ASLB                                             ; EF3E: 58 | inh
        ABX                                              ; EF3F: 3A | inh
        PULB                                             ; EF40: 33 | inh
        LDX     $09,X                                    ; EF41: EE 09 | ix
        BEQ     L_EF53                                   ; EF43: 27 0E | rel
        STX     $0282                                    ; EF45: FF 02 82 | ext
L_EF48:
        LDX     $07,X                                    ; EF48: EE 07 | ix
        ABX                                              ; EF4A: 3A | inh
        STAA    $00,X                                    ; EF4B: A7 00 | ix
L_EF4D:
        INC     $0280                                    ; EF4D: 7C 02 80 | ext
        JMP     L_EFF5                                   ; EF50: 7E EF F5 | ext
L_EF53:
        JMP     L_EFE8                                   ; EF53: 7E EF E8 | ext
L_EF56:
        LDAB    $0281                                    ; EF56: F6 02 81 | ext
        BNE     L_EF53                                   ; EF59: 26 F8 | rel
        LDAB    $02,X                                    ; EF5B: E6 02 | ix
        STAB    $0284                                    ; EF5D: F7 02 84 | ext
        LDY     #$02AE                                   ; EF60: 18 CE 02 AE | imm16
        LDAA    $0285                                    ; EF64: B6 02 85 | ext
        BRSET   $74,$08,L_EFAD                           ; EF67: 12 74 08 42 | dirbitrel
        CMPB    #$F5                                     ; EF6B: C1 F5 | imm8
        BNE     L_EF73                                   ; EF6D: 26 04 | rel
        LDY     #$02B9                                   ; EF6F: 18 CE 02 B9 | imm16
L_EF73:
        BCLR    $46,$03                                  ; EF73: 15 46 03 | dirbit
        LDAB    $028C                                    ; EF76: F6 02 8C | ext
        STAB    $00,Y                                    ; EF79: 18 E7 00 | iy
        BNE     L_EF8E                                   ; EF7C: 26 10 | rel
        LDAB    #$FE                                     ; EF7E: C6 FE | imm8
        CPY     #$02B9                                   ; EF80: 18 8C 02 B9 | imm16
        BNE     L_EF88                                   ; EF84: 26 02 | rel
        LDAB    #$FD                                     ; EF86: C6 FD | imm8
L_EF88:
        ANDB    $45                                      ; EF88: D4 45 | dir
        STAB    $45                                      ; EF8A: D7 45 | dir
        BRA     L_EFBE                                   ; EF8C: 20 30 | rel
L_EF8E:
        CMPB    #$0A                                     ; EF8E: C1 0A | imm8
        BNE     L_EFA3                                   ; EF90: 26 11 | rel
        LDAB    $0284                                    ; EF92: F6 02 84 | ext
        CMPB    #$F5                                     ; EF95: C1 F5 | imm8
        BEQ     L_EF9E                                   ; EF97: 27 05 | rel
        BSET    $46,$02                                  ; EF99: 14 46 02 | dirbit
        BRA     L_EFBE                                   ; EF9C: 20 20 | rel
L_EF9E:
        BSET    $46,$01                                  ; EF9E: 14 46 01 | dirbit
        BRA     L_EFBE                                   ; EFA1: 20 1B | rel
L_EFA3:
        CMPB    #$04                                     ; EFA3: C1 04 | imm8
        BNE     L_EFBE                                   ; EFA5: 26 17 | rel
        CMPA    #$0B                                     ; EFA7: 81 0B | imm8
        BLS     L_EFAD                                   ; EFA9: 23 02 | rel
        LDAA    #$0B                                     ; EFAB: 86 0B | imm8
L_EFAD:
        TSTA                                             ; EFAD: 4D | inh
        BEQ     L_EFBE                                   ; EFAE: 27 0E | rel
        LDX     #$028C                                   ; EFB0: CE 02 8C | imm16
L_EFB3:
        LDAB    $00,X                                    ; EFB3: E6 00 | ix
        STAB    $00,Y                                    ; EFB5: 18 E7 00 | iy
        INX                                              ; EFB8: 08 | inh
        INY                                              ; EFB9: 18 08 | inh
        DECA                                             ; EFBB: 4A | inh
        BNE     L_EFB3                                   ; EFBC: 26 F5 | rel
L_EFBE:
        LDX     $0282                                    ; EFBE: FE 02 82 | ext
        BRSET   $04,X,$80,L_EFE8                         ; EFC1: 1E 04 80 23 | ixbitrel
L_EFC5:
        JSR     L_5A2C                                   ; EFC5: BD 5A 2C | ext
        LDAB    $302E                                    ; EFC8: F6 30 2E | ext
        LDAA    $02,X                                    ; EFCB: A6 02 | ix
        STAA    $302F                                    ; EFCD: B7 30 2F | ext
        STAA    $0281                                    ; EFD0: B7 02 81 | ext
        LDAB    #$01                                     ; EFD3: C6 01 | imm8
        STAB    $0280                                    ; EFD5: F7 02 80 | ext
        LDX     #$0800                                   ; EFD8: CE 08 00 | imm16
        JSR     L_4197                                   ; EFDB: BD 41 97 | ext
        BSET    $6F,$80                                  ; EFDE: 14 6F 80 | dirbit
        LDAA    #$88                                     ; EFE1: 86 88 | imm8
        STAA    $302D                                    ; EFE3: B7 30 2D | ext
        BRA     L_EFF5                                   ; EFE6: 20 0D | rel
L_EFE8:
        CLRA                                             ; EFE8: 4F | inh
        CLRB                                             ; EFE9: 5F | inh
        STD     $0282                                    ; EFEA: FD 02 82 | ext
        STD     $0280                                    ; EFED: FD 02 80 | ext
        LDAA    #$26                                     ; EFF0: 86 26 | imm8
        STAA    $302D                                    ; EFF2: B7 30 2D | ext
L_EFF5:
        RTS                                              ; EFF5: 39 | inh
L_EFF6:
        LDS     #$03FF                                   ; EFF6: 8E 03 FF | imm16
        LDAA    #$01                                     ; EFF9: 86 01 | imm8
        LDX     #$3000                                   ; EFFB: CE 30 00 | imm16
        JSR     L_E8EC                                   ; EFFE: BD E8 EC | ext
        CLRA                                             ; F001: 4F | inh
        JSR     L_E8D9                                   ; F002: BD E8 D9 | ext
        LDAA    $3031                                    ; F005: B6 30 31 | ext
        CMPA    #$64                                     ; F008: 81 64 | imm8
        BCC     L_F010                                   ; F00A: 24 04 | rel
        CMPA    #$28                                     ; F00C: 81 28 | imm8
        BCC     L_F011                                   ; F00E: 24 01 | rel
L_F010:
        SWI                                              ; F010: 3F | inh
L_F011:
        CLI                                              ; F011: 0E | inh
        LDD     #$AA55                                   ; F012: CC AA 55 | imm16
        STAA    $303A                                    ; F015: B7 30 3A | ext
        STAB    $303A                                    ; F018: F7 30 3A | ext
        LDAB    $0284                                    ; F01B: F6 02 84 | ext
        CMPB    #$02                                     ; F01E: C1 02 | imm8
        BEQ     L_F02D                                   ; F020: 27 0B | rel
        JSR     L_E9D3                                   ; F022: BD E9 D3 | ext
        CMPB    #$03                                     ; F025: C1 03 | imm8
        BNE     L_F037                                   ; F027: 26 0E | rel
        BRCLR   $01,$01,L_F037                           ; F029: 13 01 01 0A | dirbitrel
L_F02D:
        BSET    $01,$01                                  ; F02D: 14 01 01 | dirbit
        LDX     $02AE                                    ; F030: FE 02 AE | ext
        JSR     $00,X                                    ; F033: AD 00 | ix
        BRA     L_F055                                   ; F035: 20 1E | rel
L_F037:
        CMPB    #$01                                     ; F037: C1 01 | imm8
        BNE     L_F058                                   ; F039: 26 1D | rel
        BCLR    $01,$01                                  ; F03B: 15 01 01 | dirbit
        LDX     $02AE                                    ; F03E: FE 02 AE | ext
        LDY     #$02B0                                   ; F041: 18 CE 02 B0 | imm16
        LDAB    #$20                                     ; F045: C6 20 | imm8
L_F047:
        LDAA    $00,Y                                    ; F047: 18 A6 00 | iy
        STAA    $00,X                                    ; F04A: A7 00 | ix
        INY                                              ; F04C: 18 08 | inh
        INX                                              ; F04E: 08 | inh
        DECB                                             ; F04F: 5A | inh
        BNE     L_F047                                   ; F050: 26 F5 | rel
        COM     $0284                                    ; F052: 73 02 84 | ext
L_F055:
        JMP     L_F159                                   ; F055: 7E F1 59 | ext
L_F058:
        LDX     #$F197                                   ; F058: CE F1 97 | imm16
        TSTB                                             ; F05B: 5D | inh
        BNE     L_F0B3                                   ; F05C: 26 55 | rel
        LDY     #$0804                                   ; F05E: 18 CE 08 04 | imm16
        BRCLR   $00,Y,$20,L_F0B3                         ; F062: 18 1F 00 20 4C | iybitrel
        LDD     #$00C5                                   ; F067: CC 00 C5 | imm16
        JSR     L_42BE                                   ; F06A: BD 42 BE | ext
        JSR     L_F169                                   ; F06D: BD F1 69 | ext
        LDX     #$0042                                   ; F070: CE 00 42 | imm16
        JSR     L_4387                                   ; F073: BD 43 87 | ext
        JSR     L_F169                                   ; F076: BD F1 69 | ext
        LDD     #$FFF1                                   ; F079: CC FF F1 | imm16
        SUBD    #$0005                                   ; F07C: 83 00 05 | imm16
        JSR     L_439C                                   ; F07F: BD 43 9C | ext
        LDAB    $02                                      ; F082: D6 02 | dir
        CMPB    #$5F                                     ; F084: C1 5F | imm8
        BLS     L_F089                                   ; F086: 23 01 | rel
        CLRB                                             ; F088: 5F | inh
L_F089:
        STAB    $02                                      ; F089: D7 02 | dir
        BITB    #$0F                                     ; F08B: C5 0F | imm8
        BNE     L_F055                                   ; F08D: 26 C6 | rel
        PSHB                                             ; F08F: 37 | inh
        LDAA    $0802                                    ; F090: B6 08 02 | ext
        TAB                                              ; F093: 16 | inh
        ANDA    #$0C                                     ; F094: 84 0C | imm8
        BEQ     L_F0A0                                   ; F096: 27 08 | rel
        CMPA    #$0C                                     ; F098: 81 0C | imm8
        BEQ     L_F0A0                                   ; F09A: 27 04 | rel
        EORB    #$08                                     ; F09C: C8 08 | imm8
        BRA     L_F0A2                                   ; F09E: 20 02 | rel
L_F0A0:
        EORB    #$04                                     ; F0A0: C8 04 | imm8
L_F0A2:
        ORAB    #$11                                     ; F0A2: CA 11 | imm8
        JSR     L_420E                                   ; F0A4: BD 42 0E | ext
        PULB                                             ; F0A7: 33 | inh
        LSRB                                             ; F0A8: 54 | inh
        LSRB                                             ; F0A9: 54 | inh
        LSRB                                             ; F0AA: 54 | inh
        LSRB                                             ; F0AB: 54 | inh
        LDAA    #$03                                     ; F0AC: 86 03 | imm8
        MUL                                              ; F0AE: 3D | inh
        LDX     #$F185                                   ; F0AF: CE F1 85 | imm16
        ABX                                              ; F0B2: 3A | inh
L_F0B3:
        LDAA    $0800                                    ; F0B3: B6 08 00 | ext
        ANDA    #$8F                                     ; F0B6: 84 8F | imm8
        ORAA    $00,X                                    ; F0B8: AA 00 | ix
        JSR     L_41C1                                   ; F0BA: BD 41 C1 | ext
        LDAA    $0802                                    ; F0BD: B6 08 02 | ext
        ANDA    #$9F                                     ; F0C0: 84 9F | imm8
        ORAA    $01,X                                    ; F0C2: AA 01 | ix
        JSR     L_4201                                   ; F0C4: BD 42 01 | ext
        LDAA    $0810                                    ; F0C7: B6 08 10 | ext
        ANDA    #$FB                                     ; F0CA: 84 FB | imm8
        ORAA    $02,X                                    ; F0CC: AA 02 | ix
        JSR     L_41E7                                   ; F0CE: BD 41 E7 | ext
        CPX     #$F197                                   ; F0D1: 8C F1 97 | imm16
        BNE     L_F102                                   ; F0D4: 26 2C | rel
        LDX     #$D000                                   ; F0D6: CE D0 00 | imm16
        STX     $0832                                    ; F0D9: FF 08 32 | ext
        JSR     L_F169                                   ; F0DC: BD F1 69 | ext
        STX     $0834                                    ; F0DF: FF 08 34 | ext
        JSR     L_F169                                   ; F0E2: BD F1 69 | ext
        STX     $0836                                    ; F0E5: FF 08 36 | ext
        STX     $0808                                    ; F0E8: FF 08 08 | ext
        STX     $080C                                    ; F0EB: FF 08 0C | ext
        STX     $080E                                    ; F0EE: FF 08 0E | ext
        LDX     #$3000                                   ; F0F1: CE 30 00 | imm16
        BCLR    $44,$04                                  ; F0F4: 15 44 04 | dirbit
        JSR     L_40D3                                   ; F0F7: BD 40 D3 | ext
        LDX     #$0000                                   ; F0FA: CE 00 00 | imm16
        STX     $01A8                                    ; F0FD: FF 01 A8 | ext
        BRA     L_F159                                   ; F100: 20 57 | rel
L_F102:
        LDX     #$D099                                   ; F102: CE D0 99 | imm16
        STX     $0832                                    ; F105: FF 08 32 | ext
        BSR     L_F169                                   ; F108: 8D 5F | rel
        LDX     #$D0CC                                   ; F10A: CE D0 CC | imm16
        STX     $0834                                    ; F10D: FF 08 34 | ext
        BSR     L_F169                                   ; F110: 8D 57 | rel
        LDX     #$D165                                   ; F112: CE D1 65 | imm16
        STX     $0836                                    ; F115: FF 08 36 | ext
        LDX     #$7F40                                   ; F118: CE 7F 40 | imm16
        STX     $080C                                    ; F11B: FF 08 0C | ext
        LDX     #$7F4D                                   ; F11E: CE 7F 4D | imm16
        STX     $080E                                    ; F121: FF 08 0E | ext
        LDX     #$0D1A                                   ; F124: CE 0D 1A | imm16
        STX     $0808                                    ; F127: FF 08 08 | ext
        LDX     #$0666                                   ; F12A: CE 06 66 | imm16
        STX     $01A8                                    ; F12D: FF 01 A8 | ext
        BRSET   $44,$01,L_F153                           ; F130: 12 44 01 1F | dirbitrel
        SEI                                              ; F134: 0F | inh
        LDD     $300E                                    ; F135: FC 30 0E | ext
        ADDD    #$0003                                   ; F138: C3 00 03 | imm16
        ANDA    #$F0                                     ; F13B: 84 F0 | imm8
        ADDA    #$10                                     ; F13D: 8B 10 | imm8
        CLRB                                             ; F13F: 5F | inh
        STD     $3018                                    ; F140: FD 30 18 | ext
        LDX     #$3000                                   ; F143: CE 30 00 | imm16
        BSET    $22,X,$40                                ; F146: 1C 22 40 | ixbit
        JSR     L_40C4                                   ; F149: BD 40 C4 | ext
        BSET    $44,$04                                  ; F14C: 14 44 04 | dirbit
        BSET    $44,$01                                  ; F14F: 14 44 01 | dirbit
        CLI                                              ; F152: 0E | inh
L_F153:
        LDX     #$F173                                   ; F153: CE F1 73 | imm16
        JSR     L_EFC5                                   ; F156: BD EF C5 | ext
L_F159:
        NOP                                              ; F159: 01 | inh
        NOP                                              ; F15A: 01 | inh
        NOP                                              ; F15B: 01 | inh
        NOP                                              ; F15C: 01 | inh
        NOP                                              ; F15D: 01 | inh
        NOP                                              ; F15E: 01 | inh
        NOP                                              ; F15F: 01 | inh
        NOP                                              ; F160: 01 | inh
        NOP                                              ; F161: 01 | inh
        NOP                                              ; F162: 01 | inh
        NOP                                              ; F163: 01 | inh
        NOP                                              ; F164: 01 | inh
        NOP                                              ; F165: 01 | inh
        NOP                                              ; F166: 01 | inh
        BRA     L_F159                                   ; F167: 20 F0 | rel
L_F169:
        RTS                                              ; F169: 39 | inh
        FCB     $F1,$73,$01,$00,$00,$02,$AE,$02,$8C,$F1,$7C,$02,$00,$00,$02,$AE ; F16A: F1 73 01 00 00 02 AE 02 8C F1 7C 02 00 00 02 AE | unclassified
        FCB     $02,$8C,$00,$00,$03,$00,$1B,$02,$8C,$02,$8C,$10,$00,$04,$10,$20 ; F17A: 02 8C 00 00 03 00 1B 02 8C 02 8C 10 00 04 10 20 | unclassified
        FCB     $00,$10,$40,$00,$30,$00,$00,$50,$00,$00,$00,$00,$00,$10,$00,$00 ; F18A: 00 10 40 00 30 00 00 50 00 00 00 00 00 10 00 00 | unclassified
L_F19A:
        BSET    $00,$08                                  ; F19A: 14 00 08 | dirbit
L_F19D:
        BRA     L_F19D                                   ; F19D: 20 FE | rel
L_F19F:
        BSET    $00,$04                                  ; F19F: 14 00 04 | dirbit
        PULA                                             ; F1A2: 32 | inh
        ORAA    #$40                                     ; F1A3: 8A 40 | imm8
        PSHA                                             ; F1A5: 36 | inh
        RTI                                              ; F1A6: 3B | inh
        FCB     $14,$00,$02,$3B                          ; F1A7: 14 00 02 3B | unclassified
L_F1AB:
        BSET    $00,$10                                  ; F1AB: 14 00 10 | dirbit
        BRA     L_F1BD                                   ; F1AE: 20 0D | rel
L_F1B0:
        BSET    $00,$20                                  ; F1B0: 14 00 20 | dirbit
        BRA     L_F1BD                                   ; F1B3: 20 08 | rel
L_F1B5:
        BSET    $00,$40                                  ; F1B5: 14 00 40 | dirbit
        BRA     L_F1BD                                   ; F1B8: 20 03 | rel
L_F1BA:
        BSET    $00,$80                                  ; F1BA: 14 00 80 | dirbit
L_F1BD:
        JMP     L_A000                                   ; F1BD: 7E A0 00 | ext
L_F1C0:
        LDAA    #$60                                     ; F1C0: 86 60 | imm8
        STAA    $3022                                    ; F1C2: B7 30 22 | ext
        LDAA    #$9F                                     ; F1C5: 86 9F | imm8
        STAA    $3023                                    ; F1C7: B7 30 23 | ext
        RTI                                              ; F1CA: 3B | inh
L_F1CB:
        LDAA    #$03                                     ; F1CB: 86 03 | imm8
        STAA    $3024                                    ; F1CD: B7 30 24 | ext
        LDAA    #$FF                                     ; F1D0: 86 FF | imm8
        STAA    $3025                                    ; F1D2: B7 30 25 | ext
L_F1D5:
        RTI                                              ; F1D5: 3B | inh
        FCB     $FF,$D7,$9B,$84,$75,$6A,$61,$58,$51,$4A,$43,$3C,$34,$2C,$22,$16 ; F1D6: FF D7 9B 84 75 6A 61 58 51 4A 43 3C 34 2C 22 16 | unclassified
        FCB     $00,$FF,$FF,$FA,$E0,$CD,$BF,$B2,$A7,$9D,$93,$89,$7F,$74,$67,$57 ; F1E6: 00 FF FF FA E0 CD BF B2 A7 9D 93 89 7F 74 67 57 | unclassified
        FCB     $3D,$00,$12,$13,$14,$15,$16,$17,$18,$19,$21,$22,$23,$24,$25,$26 ; F1F6: 3D 00 12 13 14 15 16 17 18 19 21 22 23 24 25 26 | unclassified
        FCB     $27,$28,$29,$31,$32,$33,$34,$35,$36,$37,$38,$39,$41,$42,$43,$44 ; F206: 27 28 29 31 32 33 34 35 36 37 38 39 41 42 43 44 | unclassified
        FCB     $45,$46,$47,$48,$49,$51,$52,$53,$54,$55,$56,$57,$58,$59,$61,$62 ; F216: 45 46 47 48 49 51 52 53 54 55 56 57 58 59 61 62 | unclassified
        FCB     $63,$64,$65,$66,$67,$68,$69,$71,$72,$73,$74,$75,$76,$77,$78,$79 ; F226: 63 64 65 66 67 68 69 71 72 73 74 75 76 77 78 79 | unclassified
        FCB     $81,$82,$83,$84,$85,$86,$87,$88,$89,$91,$92,$00,$00,$00,$00,$00 ; F236: 81 82 83 84 85 86 87 88 89 91 92 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F246: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F256: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F266: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F276: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F286: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F296: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F2F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F306: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F316: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F326: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F336: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F346: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F356: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F366: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F376: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F386: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F396: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F3F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F406: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F416: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F426: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F436: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F446: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F456: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F466: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F476: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F486: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F496: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F4F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F506: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F516: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F526: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F536: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F546: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F556: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F566: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F576: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F586: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F596: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F5F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F606: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F616: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F626: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F636: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F646: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F656: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F666: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F676: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F686: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F696: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F6F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F706: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F716: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F726: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F736: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F746: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F756: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F766: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F776: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F786: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F796: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F7F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F806: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F816: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F826: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F836: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F846: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F856: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F866: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F876: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F886: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F896: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F8F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F906: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F916: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F926: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F936: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F946: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F956: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F966: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F976: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F986: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F996: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9A6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9B6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9C6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9D6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9E6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; F9F6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA06: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FA96: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAA6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAB6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAC6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAD6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAE6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FAF6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB06: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FB96: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBA6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBB6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBC6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBD6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBE6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FBF6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC06: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FC96: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCA6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCB6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCC6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCD6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCE6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FCF6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD06: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FD96: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDA6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDB6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDC6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDD6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDE6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FDF6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE06: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FE96: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FEA6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FEB6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FEC6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FED6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FEE6: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$7E,$DD,$2F,$7E,$B1,$70 ; FEF6: 00 00 00 00 00 00 00 00 00 00 7E DD 2F 7E B1 70 | unclassified
        FCB     $7E,$E9,$52,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF06: 7E E9 52 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF16: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF26: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF36: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF46: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF56: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF66: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF76: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FF86: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$E9,$38,$E8,$D9,$E8,$EC ; FF96: 00 00 00 00 00 00 00 00 00 00 E9 38 E8 D9 E8 EC | unclassified
        FCB     $E9,$D3,$00,$3D,$02,$8C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00 ; FFA6: E9 D3 00 3D 02 8C 00 00 00 00 00 00 00 00 00 00 | unclassified
        FCB     $00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFB6: 00 00 00 00 00 00 00 00 00 00 | unclassified

; ===== RESERVED VECTOR WORDS =====
        ORG     $FFC0
        FDB     $F1D5                                    ; FFC0: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFC2: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFC4: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFC6: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFC8: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFCA: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFCC: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFCE: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFD0: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFD2: F1 D5 | reserved vector address
        FDB     $F1D5                                    ; FFD4: F1 D5 | reserved vector address

; ===== MC68HC11F1 INTERRUPT AND RESET VECTORS =====
        ORG     $FFD6
VEC_SCI:
        FDB     L_EDB3                                   ; FFD6: ED B3 | SCI
VEC_SPI:
        FDB     L_F1D5                                   ; FFD8: F1 D5 | SPI
VEC_PA_EDGE:
        FDB     L_F1CB                                   ; FFDA: F1 CB | PA_EDGE
VEC_PA_OVERFLOW:
        FDB     L_F1CB                                   ; FFDC: F1 CB | PA_OVERFLOW
VEC_TIMER_OVERFLOW:
        FDB     L_F1CB                                   ; FFDE: F1 CB | TIMER_OVERFLOW
VEC_IC4_OC5:
        FDB     L_F1C0                                   ; FFE0: F1 C0 | IC4_OC5
VEC_OC4:
        FDB     L_F1C0                                   ; FFE2: F1 C0 | OC4
VEC_OC3:
        FDB     L_A316                                   ; FFE4: A3 16 | OC3
VEC_OC2:
        FDB     L_54F1                                   ; FFE6: 54 F1 | OC2
VEC_OC1:
        FDB     L_44CB                                   ; FFE8: 44 CB | OC1
VEC_IC3:
        FDB     L_F1C0                                   ; FFEA: F1 C0 | IC3
VEC_IC2:
        FDB     L_F1C0                                   ; FFEC: F1 C0 | IC2
VEC_IC1:
        FDB     L_F1C0                                   ; FFEE: F1 C0 | IC1
VEC_RTI:
        FDB     L_F1C0                                   ; FFF0: F1 C0 | RTI
VEC_IRQ:
        FDB     L_4472                                   ; FFF2: 44 72 | IRQ
VEC_XIRQ:
        FDB     L_F19F                                   ; FFF4: F1 9F | XIRQ
VEC_SWI:
        FDB     L_F19A                                   ; FFF6: F1 9A | SWI
VEC_ILLEGAL_OPCODE:
        FDB     L_F1AB                                   ; FFF8: F1 AB | ILLEGAL_OPCODE
VEC_COP:
        FDB     L_F1B0                                   ; FFFA: F1 B0 | COP
VEC_CLOCK_MONITOR:
        FDB     L_F1B5                                   ; FFFC: F1 B5 | CLOCK_MONITOR
VEC_RESET:
        FDB     L_F1BA                                   ; FFFE: F1 BA | RESET
        END
