/* _ZN18MissionIntroLayoutC2Ev
 * MissionIntroLayout::MissionIntroLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4772
 * Address: 0x005c4448  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionIntroLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4772
 * Status: analysis listing
 */

005c4448 <_ZN18MissionIntroLayoutC2Ev>:
  5c4448:	e59f10b8 	ldr	r1, [pc, #184]	; 5c4508 <_ZN18MissionIntroLayoutC2Ev+0xc0>
  5c444c:	e3a03001 	mov	r3, #1	; 0x1
  5c4450:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c4454:	e3002969 	movw	r2, #2409	; 0x969
  5c4458:	e1a04000 	mov	r4, r0
  5c445c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c4460:	e08f1001 	add	r1, pc, r1
  5c4464:	e3a00f46 	mov	r0, #280	; 0x118
  5c4468:	ebf71f8f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c446c:	e59f5098 	ldr	r5, [pc, #152]	; 5c450c <_ZN18MissionIntroLayoutC2Ev+0xc4>
  5c4470:	e59f1098 	ldr	r1, [pc, #152]	; 5c4510 <_ZN18MissionIntroLayoutC2Ev+0xc8>
  5c4474:	e08f5005 	add	r5, pc, r5
  5c4478:	e59f6094 	ldr	r6, [pc, #148]	; 5c4514 <_ZN18MissionIntroLayoutC2Ev+0xcc>
  5c447c:	e08f1001 	add	r1, pc, r1
  5c4480:	e1a02005 	mov	r2, r5
  5c4484:	e08f6006 	add	r6, pc, r6
  5c4488:	e1a07000 	mov	r7, r0
  5c448c:	ebffd45f 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c4490:	e59f3080 	ldr	r3, [pc, #128]	; 5c4518 <_ZN18MissionIntroLayoutC2Ev+0xd0>
  5c4494:	e3a02001 	mov	r2, #1	; 0x1
  5c4498:	e5847004 	str	r7, [r4, #4]
  5c449c:	e5c42008 	strb	r2, [r4, #8]
  5c44a0:	e7963003 	ldr	r3, [r6, r3]
  5c44a4:	e2833008 	add	r3, r3, #8	; 0x8
  5c44a8:	e5843000 	str	r3, [r4]
  5c44ac:	ebf73156 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c44b0:	e3a03000 	mov	r3, #0	; 0x0
  5c44b4:	e5c03070 	strb	r3, [r0, #112]
  5c44b8:	e59f305c 	ldr	r3, [pc, #92]	; 5c451c <_ZN18MissionIntroLayoutC2Ev+0xd4>
  5c44bc:	e7963003 	ldr	r3, [r6, r3]
  5c44c0:	e5d33000 	ldrb	r3, [r3]
  5c44c4:	e3530000 	cmp	r3, #0	; 0x0
  5c44c8:	0a00000b 	beq	5c44fc <_ZN18MissionIntroLayoutC2Ev+0xb4>
  5c44cc:	e28d6004 	add	r6, sp, #4	; 0x4
  5c44d0:	e1a01005 	mov	r1, r5
  5c44d4:	e28d200c 	add	r2, sp, #12	; 0xc
  5c44d8:	e1a00006 	mov	r0, r6
  5c44dc:	eb1aa90e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c44e0:	e1a00006 	mov	r0, r6
  5c44e4:	e5941004 	ldr	r1, [r4, #4]
  5c44e8:	ebffce40 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c44ec:	e59d0004 	ldr	r0, [sp, #4]
  5c44f0:	e28d1008 	add	r1, sp, #8	; 0x8
  5c44f4:	e240000c 	sub	r0, r0, #12	; 0xc
  5c44f8:	eb1aa69e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c44fc:	e1a00004 	mov	r0, r4
  5c4500:	e28dd014 	add	sp, sp, #20	; 0x14
  5c4504:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c4508:	0078d358 	.word	0x0078d358
  5c450c:	0078d890 	.word	0x0078d890
  5c4510:	0078d874 	.word	0x0078d874
  5c4514:	008c1020 	.word	0x008c1020
  5c4518:	00001fe8 	.word	0x00001fe8
  5c451c:	00000794 	.word	0x00000794
