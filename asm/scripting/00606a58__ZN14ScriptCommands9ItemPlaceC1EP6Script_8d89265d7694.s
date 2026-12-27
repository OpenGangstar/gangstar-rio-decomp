/* _ZN14ScriptCommands9ItemPlaceC1EP6Script
 * ScriptCommands::ItemPlace::ItemPlace(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12643
 * Address: 0x00606a58  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12643
 * Status: analysis listing
 */

00606a58 <_ZN14ScriptCommands9ItemPlaceC1EP6Script>:
  606a58:	e59f2044 	ldr	r2, [pc, #68]	; 606aa4 <_ZN14ScriptCommands9ItemPlaceC1EP6Script+0x4c>
  606a5c:	e92d0030 	push	{r4, r5}
  606a60:	e59fc040 	ldr	ip, [pc, #64]	; 606aa8 <_ZN14ScriptCommands9ItemPlaceC1EP6Script+0x50>
  606a64:	e59f4040 	ldr	r4, [pc, #64]	; 606aac <_ZN14ScriptCommands9ItemPlaceC1EP6Script+0x54>
  606a68:	e08f2002 	add	r2, pc, r2
  606a6c:	e3a05000 	mov	r5, #0	; 0x0
  606a70:	e5801004 	str	r1, [r0, #4]
  606a74:	e792c00c 	ldr	ip, [r2, ip]
  606a78:	e7924004 	ldr	r4, [r2, r4]
  606a7c:	e5805014 	str	r5, [r0, #20]
  606a80:	e28c2040 	add	r2, ip, #64	; 0x40
  606a84:	e284400c 	add	r4, r4, #12	; 0xc
  606a88:	e28cc008 	add	ip, ip, #8	; 0x8
  606a8c:	e5804010 	str	r4, [r0, #16]
  606a90:	e5802008 	str	r2, [r0, #8]
  606a94:	e580c000 	str	ip, [r0]
  606a98:	e580500c 	str	r5, [r0, #12]
  606a9c:	e8bd0030 	pop	{r4, r5}
  606aa0:	e12fff1e 	bx	lr
  606aa4:	0087ea3c 	.word	0x0087ea3c
  606aa8:	00000e34 	.word	0x00000e34
  606aac:	000041b8 	.word	0x000041b8
