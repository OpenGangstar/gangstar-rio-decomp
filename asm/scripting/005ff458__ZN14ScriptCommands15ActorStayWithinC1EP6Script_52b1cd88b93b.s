/* _ZN14ScriptCommands15ActorStayWithinC1EP6Script
 * ScriptCommands::ActorStayWithin::ActorStayWithin(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26229
 * Address: 0x005ff458  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26229
 * Status: analysis listing
 */

005ff458 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script>:
  5ff458:	e59fc054 	ldr	ip, [pc, #84]	; 5ff4b4 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script+0x5c>
  5ff45c:	e3a02000 	mov	r2, #0	; 0x0
  5ff460:	e92d0030 	push	{r4, r5}
  5ff464:	e59f504c 	ldr	r5, [pc, #76]	; 5ff4b8 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script+0x60>
  5ff468:	e59f404c 	ldr	r4, [pc, #76]	; 5ff4bc <_ZN14ScriptCommands15ActorStayWithinC1EP6Script+0x64>
  5ff46c:	e08fc00c 	add	ip, pc, ip
  5ff470:	e5801004 	str	r1, [r0, #4]
  5ff474:	e79c5005 	ldr	r5, [ip, r5]
  5ff478:	e79c4004 	ldr	r4, [ip, r4]
  5ff47c:	e285500c 	add	r5, r5, #12	; 0xc
  5ff480:	e5802020 	str	r2, [r0, #32]
  5ff484:	e2841040 	add	r1, r4, #64	; 0x40
  5ff488:	e5805024 	str	r5, [r0, #36]
  5ff48c:	e2844008 	add	r4, r4, #8	; 0x8
  5ff490:	e5801008 	str	r1, [r0, #8]
  5ff494:	e5804000 	str	r4, [r0]
  5ff498:	e580200c 	str	r2, [r0, #12]
  5ff49c:	e5802010 	str	r2, [r0, #16]
  5ff4a0:	e5802014 	str	r2, [r0, #20]
  5ff4a4:	e5c02018 	strb	r2, [r0, #24]
  5ff4a8:	e580201c 	str	r2, [r0, #28]
  5ff4ac:	e8bd0030 	pop	{r4, r5}
  5ff4b0:	e12fff1e 	bx	lr
  5ff4b4:	00886038 	.word	0x00886038
  5ff4b8:	000041b8 	.word	0x000041b8
  5ff4bc:	000033f4 	.word	0x000033f4
