/* _ZN14ScriptCommands11ActorAttackC1EP6Script
 * ScriptCommands::ActorAttack::ActorAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22349
 * Address: 0x005fa674  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22349
 * Status: analysis listing
 */

005fa674 <_ZN14ScriptCommands11ActorAttackC1EP6Script>:
  5fa674:	e59f204c 	ldr	r2, [pc, #76]	; 5fa6c8 <_ZN14ScriptCommands11ActorAttackC1EP6Script+0x54>
  5fa678:	e92d0030 	push	{r4, r5}
  5fa67c:	e59fc048 	ldr	ip, [pc, #72]	; 5fa6cc <_ZN14ScriptCommands11ActorAttackC1EP6Script+0x58>
  5fa680:	e59f5048 	ldr	r5, [pc, #72]	; 5fa6d0 <_ZN14ScriptCommands11ActorAttackC1EP6Script+0x5c>
  5fa684:	e08f2002 	add	r2, pc, r2
  5fa688:	e3a04000 	mov	r4, #0	; 0x0
  5fa68c:	e5801004 	str	r1, [r0, #4]
  5fa690:	e792c00c 	ldr	ip, [r2, ip]
  5fa694:	e7925005 	ldr	r5, [r2, r5]
  5fa698:	e5804014 	str	r4, [r0, #20]
  5fa69c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fa6a0:	e285500c 	add	r5, r5, #12	; 0xc
  5fa6a4:	e28cc008 	add	ip, ip, #8	; 0x8
  5fa6a8:	e580501c 	str	r5, [r0, #28]
  5fa6ac:	e5802008 	str	r2, [r0, #8]
  5fa6b0:	e580c000 	str	ip, [r0]
  5fa6b4:	e580400c 	str	r4, [r0, #12]
  5fa6b8:	e5c04010 	strb	r4, [r0, #16]
  5fa6bc:	e5805018 	str	r5, [r0, #24]
  5fa6c0:	e8bd0030 	pop	{r4, r5}
  5fa6c4:	e12fff1e 	bx	lr
  5fa6c8:	0088ae20 	.word	0x0088ae20
  5fa6cc:	0000426c 	.word	0x0000426c
  5fa6d0:	000041b8 	.word	0x000041b8
