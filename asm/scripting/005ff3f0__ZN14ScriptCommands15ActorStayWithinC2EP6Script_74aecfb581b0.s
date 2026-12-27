/* _ZN14ScriptCommands15ActorStayWithinC2EP6Script
 * ScriptCommands::ActorStayWithin::ActorStayWithin(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17701
 * Address: 0x005ff3f0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17701
 * Status: analysis listing
 */

005ff3f0 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script>:
  5ff3f0:	e59fc054 	ldr	ip, [pc, #84]	; 5ff44c <_ZN14ScriptCommands15ActorStayWithinC2EP6Script+0x5c>
  5ff3f4:	e3a02000 	mov	r2, #0	; 0x0
  5ff3f8:	e92d0030 	push	{r4, r5}
  5ff3fc:	e59f504c 	ldr	r5, [pc, #76]	; 5ff450 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script+0x60>
  5ff400:	e59f404c 	ldr	r4, [pc, #76]	; 5ff454 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script+0x64>
  5ff404:	e08fc00c 	add	ip, pc, ip
  5ff408:	e5801004 	str	r1, [r0, #4]
  5ff40c:	e79c5005 	ldr	r5, [ip, r5]
  5ff410:	e79c4004 	ldr	r4, [ip, r4]
  5ff414:	e285500c 	add	r5, r5, #12	; 0xc
  5ff418:	e5802020 	str	r2, [r0, #32]
  5ff41c:	e2841040 	add	r1, r4, #64	; 0x40
  5ff420:	e5805024 	str	r5, [r0, #36]
  5ff424:	e2844008 	add	r4, r4, #8	; 0x8
  5ff428:	e5801008 	str	r1, [r0, #8]
  5ff42c:	e5804000 	str	r4, [r0]
  5ff430:	e580200c 	str	r2, [r0, #12]
  5ff434:	e5802010 	str	r2, [r0, #16]
  5ff438:	e5802014 	str	r2, [r0, #20]
  5ff43c:	e5c02018 	strb	r2, [r0, #24]
  5ff440:	e580201c 	str	r2, [r0, #28]
  5ff444:	e8bd0030 	pop	{r4, r5}
  5ff448:	e12fff1e 	bx	lr
  5ff44c:	008860a0 	.word	0x008860a0
  5ff450:	000041b8 	.word	0x000041b8
  5ff454:	000033f4 	.word	0x000033f4
