/* _ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script
 * ScriptCommands::ActorCanUseCoversInCombat::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26267
 * Address: 0x006025d4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26267
 * Status: analysis listing
 */

006025d4 <_ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script>:
  6025d4:	e59f105c 	ldr	r1, [pc, #92]	; 602638 <_ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script+0x64>
  6025d8:	e300296b 	movw	r2, #2411	; 0x96b
  6025dc:	e92d4070 	push	{r4, r5, r6, lr}
  6025e0:	e08f1001 	add	r1, pc, r1
  6025e4:	e1a05000 	mov	r5, r0
  6025e8:	e3a03001 	mov	r3, #1	; 0x1
  6025ec:	e3a00018 	mov	r0, #24	; 0x18
  6025f0:	e59f4044 	ldr	r4, [pc, #68]	; 60263c <_ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script+0x68>
  6025f4:	ebf6272c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6025f8:	e59f1040 	ldr	r1, [pc, #64]	; 602640 <_ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script+0x6c>
  6025fc:	e59f2040 	ldr	r2, [pc, #64]	; 602644 <_ZN14ScriptCommands25ActorCanUseCoversInCombat6createEP6Script+0x70>
  602600:	e08f4004 	add	r4, pc, r4
  602604:	e3a0c000 	mov	ip, #0	; 0x0
  602608:	e7941001 	ldr	r1, [r4, r1]
  60260c:	e7942002 	ldr	r2, [r4, r2]
  602610:	e281100c 	add	r1, r1, #12	; 0xc
  602614:	e5805004 	str	r5, [r0, #4]
  602618:	e5801014 	str	r1, [r0, #20]
  60261c:	e2821040 	add	r1, r2, #64	; 0x40
  602620:	e5c0c010 	strb	ip, [r0, #16]
  602624:	e2822008 	add	r2, r2, #8	; 0x8
  602628:	e5801008 	str	r1, [r0, #8]
  60262c:	e5802000 	str	r2, [r0]
  602630:	e580c00c 	str	ip, [r0, #12]
  602634:	e8bd8070 	pop	{r4, r5, r6, pc}
  602638:	00750e04 	.word	0x00750e04
  60263c:	00882ea4 	.word	0x00882ea4
  602640:	000041b8 	.word	0x000041b8
  602644:	00001590 	.word	0x00001590
