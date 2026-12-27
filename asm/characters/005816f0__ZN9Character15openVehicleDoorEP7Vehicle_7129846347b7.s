/* _ZN9Character15openVehicleDoorEP7Vehicle
 * Character::openVehicleDoor(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11148
 * Address: 0x005816f0  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11148
 * Status: analysis listing
 */

005816f0 <_ZN9Character15openVehicleDoorEP7Vehicle>:
  5816f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5816f4:	e2515000 	subs	r5, r1, #0	; 0x0
  5816f8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5816fc:	e1a04000 	mov	r4, r0
  581700:	0a000034 	beq	5817d8 <_ZN9Character15openVehicleDoorEP7Vehicle+0xe8>
  581704:	e59f3224 	ldr	r3, [pc, #548]	; 581930 <_ZN9Character15openVehicleDoorEP7Vehicle+0x240>
  581708:	e79f6003 	ldr	r6, [pc, r3]
  58170c:	e5960000 	ldr	r0, [r6]
  581710:	e3500000 	cmp	r0, #0	; 0x0
  581714:	0a00006a 	beq	5818c4 <_ZN9Character15openVehicleDoorEP7Vehicle+0x1d4>
  581718:	e1a01004 	mov	r1, r4
  58171c:	e1a02005 	mov	r2, r5
  581720:	eb0190c3 	bl	5e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  581724:	e5d4361f 	ldrb	r3, [r4, #1567]
  581728:	e3530000 	cmp	r3, #0	; 0x0
  58172c:	1a00002b 	bne	5817e0 <_ZN9Character15openVehicleDoorEP7Vehicle+0xf0>
  581730:	e1a00004 	mov	r0, r4
  581734:	e5943000 	ldr	r3, [r4]
  581738:	e1a0e00f 	mov	lr, pc
  58173c:	e593f200 	ldr	pc, [r3, #512]
  581740:	e5946704 	ldr	r6, [r4, #1796]
  581744:	e1a00005 	mov	r0, r5
  581748:	e1a01006 	mov	r1, r6
  58174c:	eb02a56f 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  581750:	e2501000 	subs	r1, r0, #0	; 0x0
  581754:	0a000002 	beq	581764 <_ZN9Character15openVehicleDoorEP7Vehicle+0x74>
  581758:	e1a00004 	mov	r0, r4
  58175c:	e3a02001 	mov	r2, #1	; 0x1
  581760:	ebffc7ac 	bl	573618 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb>
  581764:	e1a00005 	mov	r0, r5
  581768:	e1a01006 	mov	r1, r6
  58176c:	eb029e4f 	bl	6290b0 <_ZNK7Vehicle31getOpenDoorFromOutsideAnimationEi>
  581770:	e3560000 	cmp	r6, #0	; 0x0
  581774:	e1a08000 	mov	r8, r0
  581778:	ba000002 	blt	581788 <_ZN9Character15openVehicleDoorEP7Vehicle+0x98>
  58177c:	e59537d4 	ldr	r3, [r5, #2004]
  581780:	e1560003 	cmp	r6, r3
  581784:	ba000037 	blt	581868 <_ZN9Character15openVehicleDoorEP7Vehicle+0x178>
  581788:	e3e0a000 	mvn	sl, #0	; 0x0
  58178c:	e1a00005 	mov	r0, r5
  581790:	e1a0100a 	mov	r1, sl
  581794:	eb027993 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  581798:	e2509000 	subs	r9, r0, #0	; 0x0
  58179c:	0a00003a 	beq	58188c <_ZN9Character15openVehicleDoorEP7Vehicle+0x19c>
  5817a0:	e59f318c 	ldr	r3, [pc, #396]	; 581934 <_ZN9Character15openVehicleDoorEP7Vehicle+0x244>
  5817a4:	e79f7003 	ldr	r7, [pc, r3]
  5817a8:	e5970000 	ldr	r0, [r7]
  5817ac:	e3500000 	cmp	r0, #0	; 0x0
  5817b0:	0a000050 	beq	5818f8 <_ZN9Character15openVehicleDoorEP7Vehicle+0x208>
  5817b4:	e59928d0 	ldr	r2, [r9, #2256]
  5817b8:	e59418d0 	ldr	r1, [r4, #2256]
  5817bc:	ebfc2257 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  5817c0:	e3500000 	cmp	r0, #0	; 0x0
  5817c4:	0a000010 	beq	58180c <_ZN9Character15openVehicleDoorEP7Vehicle+0x11c>
  5817c8:	e1a0100a 	mov	r1, sl
  5817cc:	e1a00005 	mov	r0, r5
  5817d0:	eb028c2d 	bl	62488c <_ZN7Vehicle9swapSeatsEi>
  5817d4:	ea00000c 	b	58180c <_ZN9Character15openVehicleDoorEP7Vehicle+0x11c>
  5817d8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5817dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5817e0:	e1a01005 	mov	r1, r5
  5817e4:	e1a00004 	mov	r0, r4
  5817e8:	eb004765 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  5817ec:	e3500000 	cmp	r0, #0	; 0x0
  5817f0:	15941704 	ldrne	r1, [r4, #1796]
  5817f4:	0a000010 	beq	58183c <_ZN9Character15openVehicleDoorEP7Vehicle+0x14c>
  5817f8:	e1a00004 	mov	r0, r4
  5817fc:	e1a02005 	mov	r2, r5
  581800:	eb004750 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  581804:	e5946704 	ldr	r6, [r4, #1796]
  581808:	e3e08000 	mvn	r8, #0	; 0x0
  58180c:	e3760001 	cmn	r6, #1	; 0x1
  581810:	0afffff0 	beq	5817d8 <_ZN9Character15openVehicleDoorEP7Vehicle+0xe8>
  581814:	e1a00004 	mov	r0, r4
  581818:	e1a01008 	mov	r1, r8
  58181c:	ebffd642 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  581820:	e3500000 	cmp	r0, #0	; 0x0
  581824:	1a00001c 	bne	58189c <_ZN9Character15openVehicleDoorEP7Vehicle+0x1ac>
  581828:	e1a00005 	mov	r0, r5
  58182c:	e1a01006 	mov	r1, r6
  581830:	e28dd00c 	add	sp, sp, #12	; 0xc
  581834:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  581838:	ea028cfe 	b	624c38 <_ZN7Vehicle8openDoorEi>
  58183c:	e5943708 	ldr	r3, [r4, #1800]
  581840:	e3530000 	cmp	r3, #0	; 0x0
  581844:	ba00001c 	blt	5818bc <_ZN9Character15openVehicleDoorEP7Vehicle+0x1cc>
  581848:	e59527d0 	ldr	r2, [r5, #2000]
  58184c:	e1530002 	cmp	r3, r2
  581850:	aa000019 	bge	5818bc <_ZN9Character15openVehicleDoorEP7Vehicle+0x1cc>
  581854:	e0833103 	add	r3, r3, r3, lsl #2
  581858:	e59527dc 	ldr	r2, [r5, #2012]
  58185c:	e0823103 	add	r3, r2, r3, lsl #2
  581860:	e5931008 	ldr	r1, [r3, #8]
  581864:	eaffffe3 	b	5817f8 <_ZN9Character15openVehicleDoorEP7Vehicle+0x108>
  581868:	e59537e8 	ldr	r3, [r5, #2024]
  58186c:	e3a0202c 	mov	r2, #44	; 0x2c
  581870:	e1a00005 	mov	r0, r5
  581874:	e0233692 	mla	r3, r2, r6, r3
  581878:	e593a014 	ldr	sl, [r3, #20]
  58187c:	e1a0100a 	mov	r1, sl
  581880:	eb027958 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  581884:	e2509000 	subs	r9, r0, #0	; 0x0
  581888:	1affffc4 	bne	5817a0 <_ZN9Character15openVehicleDoorEP7Vehicle+0xb0>
  58188c:	e5943670 	ldr	r3, [r4, #1648]
  581890:	e3c33c01 	bic	r3, r3, #256	; 0x100
  581894:	e5843670 	str	r3, [r4, #1648]
  581898:	eaffffdb 	b	58180c <_ZN9Character15openVehicleDoorEP7Vehicle+0x11c>
  58189c:	e1a00004 	mov	r0, r4
  5818a0:	e1a02008 	mov	r2, r8
  5818a4:	e3a010d3 	mov	r1, #211	; 0xd3
  5818a8:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  5818ac:	eddf7a1e 	flds	s15, [pc, #120]
  5818b0:	edcd7a00 	fsts	s15, [sp]
  5818b4:	ebffd65c 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  5818b8:	eaffffda 	b	581828 <_ZN9Character15openVehicleDoorEP7Vehicle+0x138>
  5818bc:	e3e01000 	mvn	r1, #0	; 0x0
  5818c0:	eaffffcc 	b	5817f8 <_ZN9Character15openVehicleDoorEP7Vehicle+0x108>
  5818c4:	e59f106c 	ldr	r1, [pc, #108]	; 581938 <_ZN9Character15openVehicleDoorEP7Vehicle+0x248>
  5818c8:	e3a020c0 	mov	r2, #192	; 0xc0
  5818cc:	e3a03001 	mov	r3, #1	; 0x1
  5818d0:	e3a0004c 	mov	r0, #76	; 0x4c
  5818d4:	e08f1001 	add	r1, pc, r1
  5818d8:	ebf82a73 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5818dc:	e1a07000 	mov	r7, r0
  5818e0:	eb018ff4 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5818e4:	e1a00007 	mov	r0, r7
  5818e8:	e5867000 	str	r7, [r6]
  5818ec:	eb019042 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5818f0:	e5960000 	ldr	r0, [r6]
  5818f4:	eaffff87 	b	581718 <_ZN9Character15openVehicleDoorEP7Vehicle+0x28>
  5818f8:	e59f103c 	ldr	r1, [pc, #60]	; 58193c <_ZN9Character15openVehicleDoorEP7Vehicle+0x24c>
  5818fc:	e3a00001 	mov	r0, #1	; 0x1
  581900:	e3a02036 	mov	r2, #54	; 0x36
  581904:	e1a03000 	mov	r3, r0
  581908:	e08f1001 	add	r1, pc, r1
  58190c:	ebf82a66 	bl	38c2ac <_Z11CustomAllocjPKcii>
  581910:	e1a0b000 	mov	fp, r0
  581914:	ebfc2103 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  581918:	e1a0000b 	mov	r0, fp
  58191c:	e587b000 	str	fp, [r7]
  581920:	ebfc2103 	bl	489d34 <_ZN15FactionsManager4initEv>
  581924:	e5970000 	ldr	r0, [r7]
  581928:	eaffffa1 	b	5817b4 <_ZN9Character15openVehicleDoorEP7Vehicle+0xc4>
  58192c:	42fa0000 	.word	0x42fa0000
  581930:	009083d4 	.word	0x009083d4
  581934:	00906be4 	.word	0x00906be4
  581938:	007b5124 	.word	0x007b5124
  58193c:	007a8600 	.word	0x007a8600
