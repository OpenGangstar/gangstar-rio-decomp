/* _ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject
 * Character::debugWeaponAdd(glitch::core::vector3d<float>, glitch::core::vector3d<float>, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8141
 * Address: 0x00590620  Size: 0x2a4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8141
 * Status: analysis listing
 */

00590620 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject>:
  590620:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  590624:	e1a04000 	mov	r4, r0
  590628:	e2800c07 	add	r0, r0, #1792	; 0x700
  59062c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  590630:	e280000c 	add	r0, r0, #12	; 0xc
  590634:	e1a05002 	mov	r5, r2
  590638:	e1a06003 	mov	r6, r3
  59063c:	ebf99870 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  590640:	e594a71c 	ldr	sl, [r4, #1820]
  590644:	e5949720 	ldr	r9, [r4, #1824]
  590648:	e15a0009 	cmp	sl, r9
  59064c:	0a000018 	beq	5906b4 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x94>
  590650:	e35a0000 	cmp	sl, #0	; 0x0
  590654:	0a000006 	beq	590674 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x54>
  590658:	edd57a00 	flds	s15, [r5]
  59065c:	edca7a00 	fsts	s15, [sl]
  590660:	edd57a01 	flds	s15, [r5, #4]
  590664:	edca7a01 	fsts	s15, [sl, #4]
  590668:	edd57a02 	flds	s15, [r5, #8]
  59066c:	edca7a02 	fsts	s15, [sl, #8]
  590670:	e594a71c 	ldr	sl, [r4, #1820]
  590674:	e28aa00c 	add	sl, sl, #12	; 0xc
  590678:	e584a71c 	str	sl, [r4, #1820]
  59067c:	e3560000 	cmp	r6, #0	; 0x0
  590680:	0a000078 	beq	590868 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x248>
  590684:	e2840e72 	add	r0, r4, #1824	; 0x720
  590688:	e28d1004 	add	r1, sp, #4	; 0x4
  59068c:	e2800004 	add	r0, r0, #4	; 0x4
  590690:	e3e02000 	mvn	r2, #0	; 0x0
  590694:	e3a03000 	mov	r3, #0	; 0x0
  590698:	e5cd2007 	strb	r2, [sp, #7]
  59069c:	e5cd3006 	strb	r3, [sp, #6]
  5906a0:	e5cd2004 	strb	r2, [sp, #4]
  5906a4:	e5cd3005 	strb	r3, [sp, #5]
  5906a8:	ebfb0939 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  5906ac:	e28dd00c 	add	sp, sp, #12	; 0xc
  5906b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5906b4:	e2848e71 	add	r8, r4, #1808	; 0x710
  5906b8:	e3057555 	movw	r7, #21845	; 0x5555
  5906bc:	e2888008 	add	r8, r8, #8	; 0x8
  5906c0:	e3417555 	movt	r7, #5461	; 0x1555
  5906c4:	e1a00008 	mov	r0, r8
  5906c8:	ebfe0dff 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  5906cc:	e1500007 	cmp	r0, r7
  5906d0:	0a000077 	beq	5908b4 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x294>
  5906d4:	e1a00008 	mov	r0, r8
  5906d8:	ebfe0dfb 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  5906dc:	e1a0b000 	mov	fp, r0
  5906e0:	e1a00008 	mov	r0, r8
  5906e4:	ebfe0df8 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  5906e8:	e3500001 	cmp	r0, #1	; 0x1
  5906ec:	208bb000 	addcs	fp, fp, r0
  5906f0:	328bb001 	addcc	fp, fp, #1	; 0x1
  5906f4:	e1a00008 	mov	r0, r8
  5906f8:	ebfe0df3 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  5906fc:	e15b0000 	cmp	fp, r0
  590700:	33e08003 	mvncc	r8, #3	; 0x3
  590704:	2a000061 	bcs	590890 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x270>
  590708:	e5943718 	ldr	r3, [r4, #1816]
  59070c:	e3570000 	cmp	r7, #0	; 0x0
  590710:	e063300a 	rsb	r3, r3, sl
  590714:	e1a03143 	asr	r3, r3, #2
  590718:	e083b103 	add	fp, r3, r3, lsl #2
  59071c:	e08bb20b 	add	fp, fp, fp, lsl #4
  590720:	e08bb40b 	add	fp, fp, fp, lsl #8
  590724:	e08bb80b 	add	fp, fp, fp, lsl #16
  590728:	e083b08b 	add	fp, r3, fp, lsl #1
  59072c:	1a00005c 	bne	5908a4 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x284>
  590730:	e08bb08b 	add	fp, fp, fp, lsl #1
  590734:	e097310b 	adds	r3, r7, fp, lsl #2
  590738:	0a000006 	beq	590758 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x138>
  59073c:	edd57a00 	flds	s15, [r5]
  590740:	ee172a90 	fmrs	r2, s15
  590744:	e787210b 	str	r2, [r7, fp, lsl #2]
  590748:	edd57a01 	flds	s15, [r5, #4]
  59074c:	edc37a01 	fsts	s15, [r3, #4]
  590750:	edd57a02 	flds	s15, [r5, #8]
  590754:	edc37a02 	fsts	s15, [r3, #8]
  590758:	e5941718 	ldr	r1, [r4, #1816]
  59075c:	e15a0001 	cmp	sl, r1
  590760:	01a03007 	moveq	r3, r7
  590764:	0a000019 	beq	5907d0 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x1b0>
  590768:	e1a02001 	mov	r2, r1
  59076c:	e1a03007 	mov	r3, r7
  590770:	e3530000 	cmp	r3, #0	; 0x0
  590774:	0a000005 	beq	590790 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x170>
  590778:	edd27a00 	flds	s15, [r2]
  59077c:	edc37a00 	fsts	s15, [r3]
  590780:	edd27a01 	flds	s15, [r2, #4]
  590784:	edc37a01 	fsts	s15, [r3, #4]
  590788:	edd27a02 	flds	s15, [r2, #8]
  59078c:	edc37a02 	fsts	s15, [r3, #8]
  590790:	e282200c 	add	r2, r2, #12	; 0xc
  590794:	e283300c 	add	r3, r3, #12	; 0xc
  590798:	e1590002 	cmp	r9, r2
  59079c:	1afffff3 	bne	590770 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x150>
  5907a0:	e281200c 	add	r2, r1, #12	; 0xc
  5907a4:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5907a8:	e0622009 	rsb	r2, r2, r9
  5907ac:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  5907b0:	e1a02122 	lsr	r2, r2, #2
  5907b4:	e0030293 	mul	r3, r3, r2
  5907b8:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  5907bc:	e2833001 	add	r3, r3, #1	; 0x1
  5907c0:	e0833083 	add	r3, r3, r3, lsl #1
  5907c4:	e1a03103 	lsl	r3, r3, #2
  5907c8:	e081a003 	add	sl, r1, r3
  5907cc:	e0873003 	add	r3, r7, r3
  5907d0:	e594171c 	ldr	r1, [r4, #1820]
  5907d4:	e283500c 	add	r5, r3, #12	; 0xc
  5907d8:	e151000a 	cmp	r1, sl
  5907dc:	0a000017 	beq	590840 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x220>
  5907e0:	e1a0200a 	mov	r2, sl
  5907e4:	e1a03005 	mov	r3, r5
  5907e8:	e3530000 	cmp	r3, #0	; 0x0
  5907ec:	0a000005 	beq	590808 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x1e8>
  5907f0:	edd27a00 	flds	s15, [r2]
  5907f4:	edc37a00 	fsts	s15, [r3]
  5907f8:	edd27a01 	flds	s15, [r2, #4]
  5907fc:	edc37a01 	fsts	s15, [r3, #4]
  590800:	edd27a02 	flds	s15, [r2, #8]
  590804:	edc37a02 	fsts	s15, [r3, #8]
  590808:	e282200c 	add	r2, r2, #12	; 0xc
  59080c:	e283300c 	add	r3, r3, #12	; 0xc
  590810:	e1510002 	cmp	r1, r2
  590814:	1afffff3 	bne	5907e8 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x1c8>
  590818:	e28a200c 	add	r2, sl, #12	; 0xc
  59081c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  590820:	e0622001 	rsb	r2, r2, r1
  590824:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  590828:	e1a02122 	lsr	r2, r2, #2
  59082c:	e0030293 	mul	r3, r3, r2
  590830:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  590834:	e2833001 	add	r3, r3, #1	; 0x1
  590838:	e0833083 	add	r3, r3, r3, lsl #1
  59083c:	e0855103 	add	r5, r5, r3, lsl #2
  590840:	e5940718 	ldr	r0, [r4, #1816]
  590844:	e3500000 	cmp	r0, #0	; 0x0
  590848:	0a000001 	beq	590854 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x234>
  59084c:	e3a01000 	mov	r1, #0	; 0x0
  590850:	ebf7eeca 	bl	38c380 <_Z10CustomFreePvi>
  590854:	e0878008 	add	r8, r7, r8
  590858:	e584571c 	str	r5, [r4, #1820]
  59085c:	e5848720 	str	r8, [r4, #1824]
  590860:	e5847718 	str	r7, [r4, #1816]
  590864:	eaffff84 	b	59067c <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x5c>
  590868:	e2840e72 	add	r0, r4, #1824	; 0x720
  59086c:	e1a0100d 	mov	r1, sp
  590870:	e2800004 	add	r0, r0, #4	; 0x4
  590874:	e3e03000 	mvn	r3, #0	; 0x0
  590878:	e5cd3003 	strb	r3, [sp, #3]
  59087c:	e5cd3000 	strb	r3, [sp]
  590880:	e5cd3001 	strb	r3, [sp, #1]
  590884:	e5cd3002 	strb	r3, [sp, #2]
  590888:	ebfb08c1 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  59088c:	eaffff86 	b	5906ac <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x8c>
  590890:	e15b0007 	cmp	fp, r7
  590894:	31a0700b 	movcc	r7, fp
  590898:	e0878087 	add	r8, r7, r7, lsl #1
  59089c:	e1a08108 	lsl	r8, r8, #2
  5908a0:	eaffff98 	b	590708 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0xe8>
  5908a4:	e1a00008 	mov	r0, r8
  5908a8:	ebf7eeae 	bl	38c368 <_Z11CustomAllocj>
  5908ac:	e1a07000 	mov	r7, r0
  5908b0:	eaffff9e 	b	590730 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x110>
  5908b4:	e59f0004 	ldr	r0, [pc, #4]	; 5908c0 <_ZN9Character14debugWeaponAddEN6glitch4core8vector3dIfEES3_P11LevelObject+0x2a0>
  5908b8:	e08f0000 	add	r0, pc, r0
  5908bc:	eb1aa31b 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5908c0:	007995e4 	.word	0x007995e4
