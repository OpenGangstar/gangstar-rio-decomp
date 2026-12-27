/* _Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE
 * OverrideVertexColor(boost::intrusive_ptr<glitch::scene::IMesh>, int, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25998
 * Address: 0x005d3414  Size: 0x334
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:OverrideVertexColor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25998
 * Status: analysis listing
 */

005d3414 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE>:
  5d3414:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5d3418:	e5903000 	ldr	r3, [r0]
  5d341c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d3420:	e1a04000 	mov	r4, r0
  5d3424:	e3530000 	cmp	r3, #0	; 0x0
  5d3428:	e1a05001 	mov	r5, r1
  5d342c:	e1a06002 	mov	r6, r2
  5d3430:	0a000093 	beq	5d3684 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x270>
  5d3434:	e1a01003 	mov	r1, r3
  5d3438:	e1a02005 	mov	r2, r5
  5d343c:	e5933000 	ldr	r3, [r3]
  5d3440:	e28d0004 	add	r0, sp, #4	; 0x4
  5d3444:	e1a0e00f 	mov	lr, pc
  5d3448:	e593f014 	ldr	pc, [r3, #20]
  5d344c:	e59d5004 	ldr	r5, [sp, #4]
  5d3450:	e3550000 	cmp	r5, #0	; 0x0
  5d3454:	0a000080 	beq	5d365c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x248>
  5d3458:	e5954008 	ldr	r4, [r5, #8]
  5d345c:	e3540000 	cmp	r4, #0	; 0x0
  5d3460:	0a000003 	beq	5d3474 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x60>
  5d3464:	e1a00004 	mov	r0, r4
  5d3468:	e3a01001 	mov	r1, #1	; 0x1
  5d346c:	ebf6cdf3 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d3470:	e59d5004 	ldr	r5, [sp, #4]
  5d3474:	e3550000 	cmp	r5, #0	; 0x0
  5d3478:	0a000004 	beq	5d3490 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x7c>
  5d347c:	e2850004 	add	r0, r5, #4	; 0x4
  5d3480:	e3a01001 	mov	r1, #1	; 0x1
  5d3484:	ebf6cdfb 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3488:	e3500000 	cmp	r0, #0	; 0x0
  5d348c:	0a000042 	beq	5d359c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x188>
  5d3490:	e3540000 	cmp	r4, #0	; 0x0
  5d3494:	0a00004a 	beq	5d35c4 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x1b0>
  5d3498:	e5943010 	ldr	r3, [r4, #16]
  5d349c:	e1a00004 	mov	r0, r4
  5d34a0:	e3a01012 	mov	r1, #18	; 0x12
  5d34a4:	e2842014 	add	r2, r4, #20	; 0x14
  5d34a8:	eb05afbb 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  5d34ac:	e5943010 	ldr	r3, [r4, #16]
  5d34b0:	e1500003 	cmp	r0, r3
  5d34b4:	e1a05000 	mov	r5, r0
  5d34b8:	0a00002c 	beq	5d3570 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x15c>
  5d34bc:	e5947014 	ldr	r7, [r4, #20]
  5d34c0:	e3570000 	cmp	r7, #0	; 0x0
  5d34c4:	0a000078 	beq	5d36ac <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x298>
  5d34c8:	e2870004 	add	r0, r7, #4	; 0x4
  5d34cc:	e3a01001 	mov	r1, #1	; 0x1
  5d34d0:	ebf6cdda 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d34d4:	e5940014 	ldr	r0, [r4, #20]
  5d34d8:	e3500000 	cmp	r0, #0	; 0x0
  5d34dc:	0a000072 	beq	5d36ac <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x298>
  5d34e0:	e3a02000 	mov	r2, #0	; 0x0
  5d34e4:	e3a01004 	mov	r1, #4	; 0x4
  5d34e8:	e3e03000 	mvn	r3, #0	; 0x0
  5d34ec:	eb05b724 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  5d34f0:	e594c008 	ldr	ip, [r4, #8]
  5d34f4:	e5952004 	ldr	r2, [r5, #4]
  5d34f8:	e35c0000 	cmp	ip, #0	; 0x0
  5d34fc:	da000008 	ble	5d3524 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x110>
  5d3500:	e0802002 	add	r2, r0, r2
  5d3504:	e3a03000 	mov	r3, #0	; 0x0
  5d3508:	e5961000 	ldr	r1, [r6]
  5d350c:	e2833001 	add	r3, r3, #1	; 0x1
  5d3510:	e15c0003 	cmp	ip, r3
  5d3514:	e5821000 	str	r1, [r2]
  5d3518:	e1d510be 	ldrh	r1, [r5, #14]
  5d351c:	e0822001 	add	r2, r2, r1
  5d3520:	1afffff8 	bne	5d3508 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0xf4>
  5d3524:	e3500000 	cmp	r0, #0	; 0x0
  5d3528:	0a000009 	beq	5d3554 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x140>
  5d352c:	e3570000 	cmp	r7, #0	; 0x0
  5d3530:	0a00006c 	beq	5d36e8 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x2d4>
  5d3534:	e5d7301b 	ldrb	r3, [r7, #27]
  5d3538:	e203201f 	and	r2, r3, #31	; 0x1f
  5d353c:	e3520001 	cmp	r2, #1	; 0x1
  5d3540:	9a000031 	bls	5d360c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x1f8>
  5d3544:	e2422001 	sub	r2, r2, #1	; 0x1
  5d3548:	e3c3301f 	bic	r3, r3, #31	; 0x1f
  5d354c:	e1823003 	orr	r3, r2, r3
  5d3550:	e5c7301b 	strb	r3, [r7, #27]
  5d3554:	e3570000 	cmp	r7, #0	; 0x0
  5d3558:	0a000004 	beq	5d3570 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x15c>
  5d355c:	e2870004 	add	r0, r7, #4	; 0x4
  5d3560:	e3a01001 	mov	r1, #1	; 0x1
  5d3564:	ebf6cdc3 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3568:	e3500000 	cmp	r0, #0	; 0x0
  5d356c:	0a00001d 	beq	5d35e8 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x1d4>
  5d3570:	e1a00004 	mov	r0, r4
  5d3574:	e3a01001 	mov	r1, #1	; 0x1
  5d3578:	ebf6cdbe 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d357c:	e3500000 	cmp	r0, #0	; 0x0
  5d3580:	1a000003 	bne	5d3594 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x180>
  5d3584:	e1a00004 	mov	r0, r4
  5d3588:	eb05aea2 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5d358c:	e1a00004 	mov	r0, r4
  5d3590:	ebf6e433 	bl	38c664 <_ZdlPv>
  5d3594:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d3598:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5d359c:	e1a00005 	mov	r0, r5
  5d35a0:	e5953000 	ldr	r3, [r5]
  5d35a4:	e1a0e00f 	mov	lr, pc
  5d35a8:	e593f008 	ldr	pc, [r3, #8]
  5d35ac:	e1a00005 	mov	r0, r5
  5d35b0:	e5953000 	ldr	r3, [r5]
  5d35b4:	e1a0e00f 	mov	lr, pc
  5d35b8:	e593f004 	ldr	pc, [r3, #4]
  5d35bc:	e3540000 	cmp	r4, #0	; 0x0
  5d35c0:	1affffb4 	bne	5d3498 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x84>
  5d35c4:	e59f0140 	ldr	r0, [pc, #320]	; 5d370c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x2f8>
  5d35c8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d35cc:	e59f213c 	ldr	r2, [pc, #316]	; 5d3710 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x2fc>
  5d35d0:	e59f313c 	ldr	r3, [pc, #316]	; 5d3714 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x300>
  5d35d4:	e08f0000 	add	r0, pc, r0
  5d35d8:	e08f2002 	add	r2, pc, r2
  5d35dc:	e08f3003 	add	r3, pc, r3
  5d35e0:	ebf67766 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d35e4:	eaffffab 	b	5d3498 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x84>
  5d35e8:	e1a00007 	mov	r0, r7
  5d35ec:	e5973000 	ldr	r3, [r7]
  5d35f0:	e1a0e00f 	mov	lr, pc
  5d35f4:	e593f008 	ldr	pc, [r3, #8]
  5d35f8:	e1a00007 	mov	r0, r7
  5d35fc:	e5973000 	ldr	r3, [r7]
  5d3600:	e1a0e00f 	mov	lr, pc
  5d3604:	e593f004 	ldr	pc, [r3, #4]
  5d3608:	eaffffd8 	b	5d3570 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x15c>
  5d360c:	e5d7201a 	ldrb	r2, [r7, #26]
  5d3610:	e3120040 	tst	r2, #64	; 0x40
  5d3614:	1a00002e 	bne	5d36d4 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x2c0>
  5d3618:	e1a032a3 	lsr	r3, r3, #5
  5d361c:	e3530002 	cmp	r3, #2	; 0x2
  5d3620:	9a00000a 	bls	5d3650 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x23c>
  5d3624:	e5d73019 	ldrb	r3, [r7, #25]
  5d3628:	e3530004 	cmp	r3, #4	; 0x4
  5d362c:	0a000007 	beq	5d3650 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x23c>
  5d3630:	e5971008 	ldr	r1, [r7, #8]
  5d3634:	e3120010 	tst	r2, #16	; 0x10
  5d3638:	13a03000 	movne	r3, #0	; 0x0
  5d363c:	03a03004 	moveq	r3, #4	; 0x4
  5d3640:	e3510000 	cmp	r1, #0	; 0x0
  5d3644:	13822002 	orrne	r2, r2, #2	; 0x2
  5d3648:	e1833002 	orr	r3, r3, r2
  5d364c:	e5c7301a 	strb	r3, [r7, #26]
  5d3650:	e3a03000 	mov	r3, #0	; 0x0
  5d3654:	e5c7301b 	strb	r3, [r7, #27]
  5d3658:	eaffffbd 	b	5d3554 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x140>
  5d365c:	e59f00b4 	ldr	r0, [pc, #180]	; 5d3718 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x304>
  5d3660:	e3a010a6 	mov	r1, #166	; 0xa6
  5d3664:	e59f20b0 	ldr	r2, [pc, #176]	; 5d371c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x308>
  5d3668:	e59f30b0 	ldr	r3, [pc, #176]	; 5d3720 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x30c>
  5d366c:	e08f0000 	add	r0, pc, r0
  5d3670:	e08f2002 	add	r2, pc, r2
  5d3674:	e08f3003 	add	r3, pc, r3
  5d3678:	ebf67740 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d367c:	e59d5004 	ldr	r5, [sp, #4]
  5d3680:	eaffff74 	b	5d3458 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x44>
  5d3684:	e59f0098 	ldr	r0, [pc, #152]	; 5d3724 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x310>
  5d3688:	e3a010a6 	mov	r1, #166	; 0xa6
  5d368c:	e59f2094 	ldr	r2, [pc, #148]	; 5d3728 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x314>
  5d3690:	e59f3094 	ldr	r3, [pc, #148]	; 5d372c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x318>
  5d3694:	e08f0000 	add	r0, pc, r0
  5d3698:	e08f2002 	add	r2, pc, r2
  5d369c:	e08f3003 	add	r3, pc, r3
  5d36a0:	ebf67736 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d36a4:	e5943000 	ldr	r3, [r4]
  5d36a8:	eaffff61 	b	5d3434 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x20>
  5d36ac:	e59f007c 	ldr	r0, [pc, #124]	; 5d3730 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x31c>
  5d36b0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d36b4:	e59f2078 	ldr	r2, [pc, #120]	; 5d3734 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x320>
  5d36b8:	e59f3078 	ldr	r3, [pc, #120]	; 5d3738 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x324>
  5d36bc:	e08f0000 	add	r0, pc, r0
  5d36c0:	e08f2002 	add	r2, pc, r2
  5d36c4:	e08f3003 	add	r3, pc, r3
  5d36c8:	ebf6772c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d36cc:	e5940014 	ldr	r0, [r4, #20]
  5d36d0:	eaffff82 	b	5d34e0 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0xcc>
  5d36d4:	e5973000 	ldr	r3, [r7]
  5d36d8:	e1a00007 	mov	r0, r7
  5d36dc:	e1a0e00f 	mov	lr, pc
  5d36e0:	e593f01c 	ldr	pc, [r3, #28]
  5d36e4:	eaffffd9 	b	5d3650 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x23c>
  5d36e8:	e59f004c 	ldr	r0, [pc, #76]	; 5d373c <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x328>
  5d36ec:	e3a010a6 	mov	r1, #166	; 0xa6
  5d36f0:	e59f2048 	ldr	r2, [pc, #72]	; 5d3740 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x32c>
  5d36f4:	e59f3048 	ldr	r3, [pc, #72]	; 5d3744 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x330>
  5d36f8:	e08f0000 	add	r0, pc, r0
  5d36fc:	e08f2002 	add	r2, pc, r2
  5d3700:	e08f3003 	add	r3, pc, r3
  5d3704:	ebf6771d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d3708:	eaffff89 	b	5d3534 <_Z19OverrideVertexColorN5boost13intrusive_ptrIN6glitch5scene5IMeshEEEiRKNS1_5video6SColorE+0x120>
  5d370c:	007567c0 	.word	0x007567c0
  5d3710:	0077f158 	.word	0x0077f158
  5d3714:	007567f4 	.word	0x007567f4
  5d3718:	00756728 	.word	0x00756728
  5d371c:	0077f014 	.word	0x0077f014
  5d3720:	0075675c 	.word	0x0075675c
  5d3724:	00756700 	.word	0x00756700
  5d3728:	0077ef9c 	.word	0x0077ef9c
  5d372c:	00756734 	.word	0x00756734
  5d3730:	007566d8 	.word	0x007566d8
  5d3734:	0077f01c 	.word	0x0077f01c
  5d3738:	0075670c 	.word	0x0075670c
  5d373c:	0075669c 	.word	0x0075669c
  5d3740:	0077efe0 	.word	0x0077efe0
  5d3744:	007566d0 	.word	0x007566d0
