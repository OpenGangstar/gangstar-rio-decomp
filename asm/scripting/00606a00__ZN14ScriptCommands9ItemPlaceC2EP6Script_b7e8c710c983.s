/* _ZN14ScriptCommands9ItemPlaceC2EP6Script
 * ScriptCommands::ItemPlace::ItemPlace(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25099
 * Address: 0x00606a00  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25099
 * Status: analysis listing
 */

00606a00 <_ZN14ScriptCommands9ItemPlaceC2EP6Script>:
  606a00:	e59f2044 	ldr	r2, [pc, #68]	; 606a4c <_ZN14ScriptCommands9ItemPlaceC2EP6Script+0x4c>
  606a04:	e92d0030 	push	{r4, r5}
  606a08:	e59fc040 	ldr	ip, [pc, #64]	; 606a50 <_ZN14ScriptCommands9ItemPlaceC2EP6Script+0x50>
  606a0c:	e59f4040 	ldr	r4, [pc, #64]	; 606a54 <_ZN14ScriptCommands9ItemPlaceC2EP6Script+0x54>
  606a10:	e08f2002 	add	r2, pc, r2
  606a14:	e3a05000 	mov	r5, #0	; 0x0
  606a18:	e5801004 	str	r1, [r0, #4]
  606a1c:	e792c00c 	ldr	ip, [r2, ip]
  606a20:	e7924004 	ldr	r4, [r2, r4]
  606a24:	e5805014 	str	r5, [r0, #20]
  606a28:	e28c2040 	add	r2, ip, #64	; 0x40
  606a2c:	e284400c 	add	r4, r4, #12	; 0xc
  606a30:	e28cc008 	add	ip, ip, #8	; 0x8
  606a34:	e5804010 	str	r4, [r0, #16]
  606a38:	e5802008 	str	r2, [r0, #8]
  606a3c:	e580c000 	str	ip, [r0]
  606a40:	e580500c 	str	r5, [r0, #12]
  606a44:	e8bd0030 	pop	{r4, r5}
  606a48:	e12fff1e 	bx	lr
  606a4c:	0087ea94 	.word	0x0087ea94
  606a50:	00000e34 	.word	0x00000e34
  606a54:	000041b8 	.word	0x000041b8
