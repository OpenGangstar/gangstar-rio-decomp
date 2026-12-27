/* _ZN19DeliverySideMissionC2Ev
 * DeliverySideMission::DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12332
 * Address: 0x0047b1dc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12332
 * Status: analysis listing
 */

0047b1dc <_ZN19DeliverySideMissionC2Ev>:
  47b1dc:	e59f3080 	ldr	r3, [pc, #128]	; 47b264 <_ZN19DeliverySideMissionC2Ev+0x88>
  47b1e0:	eddf7a1e 	flds	s15, [pc, #120]
  47b1e4:	e59f107c 	ldr	r1, [pc, #124]	; 47b268 <_ZN19DeliverySideMissionC2Ev+0x8c>
  47b1e8:	e59f207c 	ldr	r2, [pc, #124]	; 47b26c <_ZN19DeliverySideMissionC2Ev+0x90>
  47b1ec:	e08f3003 	add	r3, pc, r3
  47b1f0:	e92d4070 	push	{r4, r5, r6, lr}
  47b1f4:	edc07a04 	fsts	s15, [r0, #16]
  47b1f8:	e7931001 	ldr	r1, [r3, r1]
  47b1fc:	e7932002 	ldr	r2, [r3, r2]
  47b200:	e3a05000 	mov	r5, #0	; 0x0
  47b204:	e1a04000 	mov	r4, r0
  47b208:	e5805004 	str	r5, [r0, #4]
  47b20c:	e2822008 	add	r2, r2, #8	; 0x8
  47b210:	e281100c 	add	r1, r1, #12	; 0xc
  47b214:	e5802000 	str	r2, [r0]
  47b218:	e5801024 	str	r1, [r0, #36]
  47b21c:	e5805008 	str	r5, [r0, #8]
  47b220:	e580500c 	str	r5, [r0, #12]
  47b224:	e5805014 	str	r5, [r0, #20]
  47b228:	e5805018 	str	r5, [r0, #24]
  47b22c:	e5c0501c 	strb	r5, [r0, #28]
  47b230:	e5805020 	str	r5, [r0, #32]
  47b234:	e5805028 	str	r5, [r0, #40]
  47b238:	e580502c 	str	r5, [r0, #44]
  47b23c:	e5805030 	str	r5, [r0, #48]
  47b240:	eb0003ef 	bl	47c204 <_ZN11SideMission4initEv>
  47b244:	e3a00063 	mov	r0, #99	; 0x63
  47b248:	e2841028 	add	r1, r4, #40	; 0x28
  47b24c:	eb000164 	bl	47b7e4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47b250:	e5c4501c 	strb	r5, [r4, #28]
  47b254:	e5845034 	str	r5, [r4, #52]
  47b258:	e1a00004 	mov	r0, r4
  47b25c:	e8bd8070 	pop	{r4, r5, r6, pc}
  47b260:	00000000 	.word	0x00000000
  47b264:	00a0a2b8 	.word	0x00a0a2b8
  47b268:	000041b8 	.word	0x000041b8
  47b26c:	00001b58 	.word	0x00001b58
