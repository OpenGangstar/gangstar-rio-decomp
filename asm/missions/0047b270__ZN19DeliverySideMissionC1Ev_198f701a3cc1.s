/* _ZN19DeliverySideMissionC1Ev
 * DeliverySideMission::DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11261
 * Address: 0x0047b270  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11261
 * Status: analysis listing
 */

0047b270 <_ZN19DeliverySideMissionC1Ev>:
  47b270:	e59f3080 	ldr	r3, [pc, #128]	; 47b2f8 <_ZN19DeliverySideMissionC1Ev+0x88>
  47b274:	eddf7a1e 	flds	s15, [pc, #120]
  47b278:	e59f107c 	ldr	r1, [pc, #124]	; 47b2fc <_ZN19DeliverySideMissionC1Ev+0x8c>
  47b27c:	e59f207c 	ldr	r2, [pc, #124]	; 47b300 <_ZN19DeliverySideMissionC1Ev+0x90>
  47b280:	e08f3003 	add	r3, pc, r3
  47b284:	e92d4070 	push	{r4, r5, r6, lr}
  47b288:	edc07a04 	fsts	s15, [r0, #16]
  47b28c:	e7931001 	ldr	r1, [r3, r1]
  47b290:	e7932002 	ldr	r2, [r3, r2]
  47b294:	e3a05000 	mov	r5, #0	; 0x0
  47b298:	e1a04000 	mov	r4, r0
  47b29c:	e5805004 	str	r5, [r0, #4]
  47b2a0:	e2822008 	add	r2, r2, #8	; 0x8
  47b2a4:	e281100c 	add	r1, r1, #12	; 0xc
  47b2a8:	e5802000 	str	r2, [r0]
  47b2ac:	e5801024 	str	r1, [r0, #36]
  47b2b0:	e5805008 	str	r5, [r0, #8]
  47b2b4:	e580500c 	str	r5, [r0, #12]
  47b2b8:	e5805014 	str	r5, [r0, #20]
  47b2bc:	e5805018 	str	r5, [r0, #24]
  47b2c0:	e5c0501c 	strb	r5, [r0, #28]
  47b2c4:	e5805020 	str	r5, [r0, #32]
  47b2c8:	e5805028 	str	r5, [r0, #40]
  47b2cc:	e580502c 	str	r5, [r0, #44]
  47b2d0:	e5805030 	str	r5, [r0, #48]
  47b2d4:	eb0003ca 	bl	47c204 <_ZN11SideMission4initEv>
  47b2d8:	e3a00063 	mov	r0, #99	; 0x63
  47b2dc:	e2841028 	add	r1, r4, #40	; 0x28
  47b2e0:	eb00013f 	bl	47b7e4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47b2e4:	e5c4501c 	strb	r5, [r4, #28]
  47b2e8:	e5845034 	str	r5, [r4, #52]
  47b2ec:	e1a00004 	mov	r0, r4
  47b2f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  47b2f4:	00000000 	.word	0x00000000
  47b2f8:	00a0a224 	.word	0x00a0a224
  47b2fc:	000041b8 	.word	0x000041b8
  47b300:	00001b58 	.word	0x00001b58
