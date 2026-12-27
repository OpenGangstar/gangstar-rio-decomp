/* _ZN9GS3DStuff8isInGameEv
 * GS3DStuff::isInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33090
 * Address: 0x003b95bc  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 33090
 * Status: analysis listing
 */

003b95bc <_ZN9GS3DStuff8isInGameEv>:
  3b95bc:	e92d4010 	push	{r4, lr}
  3b95c0:	ebff5d96 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b95c4:	eb0674d0 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3b95c8:	e3500000 	cmp	r0, #0	; 0x0
  3b95cc:	0a000001 	beq	3b95d8 <_ZN9GS3DStuff8isInGameEv+0x1c>
  3b95d0:	e3a00000 	mov	r0, #0	; 0x0
  3b95d4:	e8bd8010 	pop	{r4, pc}
  3b95d8:	ebff5d90 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b95dc:	e5d0353c 	ldrb	r3, [r0, #1340]
  3b95e0:	e3530000 	cmp	r3, #0	; 0x0
  3b95e4:	1afffff9 	bne	3b95d0 <_ZN9GS3DStuff8isInGameEv+0x14>
  3b95e8:	e59f3030 	ldr	r3, [pc, #48]	; 3b9620 <_ZN9GS3DStuff8isInGameEv+0x64>
  3b95ec:	e79f3003 	ldr	r3, [pc, r3]
  3b95f0:	e5933000 	ldr	r3, [r3]
  3b95f4:	e35300ff 	cmp	r3, #255	; 0xff
  3b95f8:	0afffff4 	beq	3b95d0 <_ZN9GS3DStuff8isInGameEv+0x14>
  3b95fc:	e59f3020 	ldr	r3, [pc, #32]	; 3b9624 <_ZN9GS3DStuff8isInGameEv+0x68>
  3b9600:	e79f3003 	ldr	r3, [pc, r3]
  3b9604:	e5d33000 	ldrb	r3, [r3]
  3b9608:	e3530000 	cmp	r3, #0	; 0x0
  3b960c:	1affffef 	bne	3b95d0 <_ZN9GS3DStuff8isInGameEv+0x14>
  3b9610:	ebfff92f 	bl	3b7ad4 <_ZN9GS3DStuff11isStreamingEv>
  3b9614:	e2200001 	eor	r0, r0, #1	; 0x1
  3b9618:	e6ef0070 	uxtb	r0, r0
  3b961c:	e8bd8010 	pop	{r4, pc}
  3b9620:	00acd45c 	.word	0x00acd45c
  3b9624:	00ace668 	.word	0x00ace668
