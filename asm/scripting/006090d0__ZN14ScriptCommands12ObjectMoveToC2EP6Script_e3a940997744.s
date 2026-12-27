/* _ZN14ScriptCommands12ObjectMoveToC2EP6Script
 * ScriptCommands::ObjectMoveTo::ObjectMoveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6880
 * Address: 0x006090d0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6880
 * Status: analysis listing
 */

006090d0 <_ZN14ScriptCommands12ObjectMoveToC2EP6Script>:
  6090d0:	e59f2044 	ldr	r2, [pc, #68]	; 60911c <_ZN14ScriptCommands12ObjectMoveToC2EP6Script+0x4c>
  6090d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6090d8:	e59fc040 	ldr	ip, [pc, #64]	; 609120 <_ZN14ScriptCommands12ObjectMoveToC2EP6Script+0x50>
  6090dc:	e59f4040 	ldr	r4, [pc, #64]	; 609124 <_ZN14ScriptCommands12ObjectMoveToC2EP6Script+0x54>
  6090e0:	e08f2002 	add	r2, pc, r2
  6090e4:	e5801004 	str	r1, [r0, #4]
  6090e8:	e792c00c 	ldr	ip, [r2, ip]
  6090ec:	e7924004 	ldr	r4, [r2, r4]
  6090f0:	e3a02000 	mov	r2, #0	; 0x0
  6090f4:	e580200c 	str	r2, [r0, #12]
  6090f8:	e28c2040 	add	r2, ip, #64	; 0x40
  6090fc:	e284400c 	add	r4, r4, #12	; 0xc
  609100:	e28cc008 	add	ip, ip, #8	; 0x8
  609104:	e5804014 	str	r4, [r0, #20]
  609108:	e5802008 	str	r2, [r0, #8]
  60910c:	e580c000 	str	ip, [r0]
  609110:	e5804010 	str	r4, [r0, #16]
  609114:	e8bd0010 	pop	{r4}
  609118:	e12fff1e 	bx	lr
  60911c:	0087c3c4 	.word	0x0087c3c4
  609120:	0000246c 	.word	0x0000246c
  609124:	000041b8 	.word	0x000041b8
