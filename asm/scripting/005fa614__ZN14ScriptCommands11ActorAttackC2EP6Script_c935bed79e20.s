/* _ZN14ScriptCommands11ActorAttackC2EP6Script
 * ScriptCommands::ActorAttack::ActorAttack(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15106
 * Address: 0x005fa614  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15106
 * Status: analysis listing
 */

005fa614 <_ZN14ScriptCommands11ActorAttackC2EP6Script>:
  5fa614:	e59f204c 	ldr	r2, [pc, #76]	; 5fa668 <_ZN14ScriptCommands11ActorAttackC2EP6Script+0x54>
  5fa618:	e92d0030 	push	{r4, r5}
  5fa61c:	e59fc048 	ldr	ip, [pc, #72]	; 5fa66c <_ZN14ScriptCommands11ActorAttackC2EP6Script+0x58>
  5fa620:	e59f5048 	ldr	r5, [pc, #72]	; 5fa670 <_ZN14ScriptCommands11ActorAttackC2EP6Script+0x5c>
  5fa624:	e08f2002 	add	r2, pc, r2
  5fa628:	e3a04000 	mov	r4, #0	; 0x0
  5fa62c:	e5801004 	str	r1, [r0, #4]
  5fa630:	e792c00c 	ldr	ip, [r2, ip]
  5fa634:	e7925005 	ldr	r5, [r2, r5]
  5fa638:	e5804014 	str	r4, [r0, #20]
  5fa63c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fa640:	e285500c 	add	r5, r5, #12	; 0xc
  5fa644:	e28cc008 	add	ip, ip, #8	; 0x8
  5fa648:	e580501c 	str	r5, [r0, #28]
  5fa64c:	e5802008 	str	r2, [r0, #8]
  5fa650:	e580c000 	str	ip, [r0]
  5fa654:	e580400c 	str	r4, [r0, #12]
  5fa658:	e5c04010 	strb	r4, [r0, #16]
  5fa65c:	e5805018 	str	r5, [r0, #24]
  5fa660:	e8bd0030 	pop	{r4, r5}
  5fa664:	e12fff1e 	bx	lr
  5fa668:	0088ae80 	.word	0x0088ae80
  5fa66c:	0000426c 	.word	0x0000426c
  5fa670:	000041b8 	.word	0x000041b8
