/* _ZN18MissionIntroLayoutC1Ev
 * MissionIntroLayout::MissionIntroLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24751
 * Address: 0x005c4520  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionIntroLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24751
 * Status: analysis listing
 */

005c4520 <_ZN18MissionIntroLayoutC1Ev>:
  5c4520:	e59f10b8 	ldr	r1, [pc, #184]	; 5c45e0 <_ZN18MissionIntroLayoutC1Ev+0xc0>
  5c4524:	e3a03001 	mov	r3, #1	; 0x1
  5c4528:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c452c:	e3002969 	movw	r2, #2409	; 0x969
  5c4530:	e1a04000 	mov	r4, r0
  5c4534:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c4538:	e08f1001 	add	r1, pc, r1
  5c453c:	e3a00f46 	mov	r0, #280	; 0x118
  5c4540:	ebf71f59 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c4544:	e59f5098 	ldr	r5, [pc, #152]	; 5c45e4 <_ZN18MissionIntroLayoutC1Ev+0xc4>
  5c4548:	e59f1098 	ldr	r1, [pc, #152]	; 5c45e8 <_ZN18MissionIntroLayoutC1Ev+0xc8>
  5c454c:	e08f5005 	add	r5, pc, r5
  5c4550:	e59f6094 	ldr	r6, [pc, #148]	; 5c45ec <_ZN18MissionIntroLayoutC1Ev+0xcc>
  5c4554:	e08f1001 	add	r1, pc, r1
  5c4558:	e1a02005 	mov	r2, r5
  5c455c:	e08f6006 	add	r6, pc, r6
  5c4560:	e1a07000 	mov	r7, r0
  5c4564:	ebffd429 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c4568:	e59f3080 	ldr	r3, [pc, #128]	; 5c45f0 <_ZN18MissionIntroLayoutC1Ev+0xd0>
  5c456c:	e3a02001 	mov	r2, #1	; 0x1
  5c4570:	e5847004 	str	r7, [r4, #4]
  5c4574:	e5c42008 	strb	r2, [r4, #8]
  5c4578:	e7963003 	ldr	r3, [r6, r3]
  5c457c:	e2833008 	add	r3, r3, #8	; 0x8
  5c4580:	e5843000 	str	r3, [r4]
  5c4584:	ebf73120 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4588:	e3a03000 	mov	r3, #0	; 0x0
  5c458c:	e5c03070 	strb	r3, [r0, #112]
  5c4590:	e59f305c 	ldr	r3, [pc, #92]	; 5c45f4 <_ZN18MissionIntroLayoutC1Ev+0xd4>
  5c4594:	e7963003 	ldr	r3, [r6, r3]
  5c4598:	e5d33000 	ldrb	r3, [r3]
  5c459c:	e3530000 	cmp	r3, #0	; 0x0
  5c45a0:	0a00000b 	beq	5c45d4 <_ZN18MissionIntroLayoutC1Ev+0xb4>
  5c45a4:	e28d6004 	add	r6, sp, #4	; 0x4
  5c45a8:	e1a01005 	mov	r1, r5
  5c45ac:	e28d200c 	add	r2, sp, #12	; 0xc
  5c45b0:	e1a00006 	mov	r0, r6
  5c45b4:	eb1aa8d8 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c45b8:	e1a00006 	mov	r0, r6
  5c45bc:	e5941004 	ldr	r1, [r4, #4]
  5c45c0:	ebffce0a 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c45c4:	e59d0004 	ldr	r0, [sp, #4]
  5c45c8:	e28d1008 	add	r1, sp, #8	; 0x8
  5c45cc:	e240000c 	sub	r0, r0, #12	; 0xc
  5c45d0:	eb1aa668 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c45d4:	e1a00004 	mov	r0, r4
  5c45d8:	e28dd014 	add	sp, sp, #20	; 0x14
  5c45dc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c45e0:	0078d280 	.word	0x0078d280
  5c45e4:	0078d7b8 	.word	0x0078d7b8
  5c45e8:	0078d79c 	.word	0x0078d79c
  5c45ec:	008c0f48 	.word	0x008c0f48
  5c45f0:	00001fe8 	.word	0x00001fe8
  5c45f4:	00000794 	.word	0x00000794
