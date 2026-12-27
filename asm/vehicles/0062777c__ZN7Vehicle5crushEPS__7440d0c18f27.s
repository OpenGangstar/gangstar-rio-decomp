/* _ZN7Vehicle5crushEPS_
 * Vehicle::crush(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22133
 * Address: 0x0062777c  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 22133
 * Status: analysis listing
 */

0062777c <_ZN7Vehicle5crushEPS_>:
  62777c:	e3a03000 	mov	r3, #0	; 0x0
  627780:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  627784:	e1a04000 	mov	r4, r0
  627788:	e5803370 	str	r3, [r0, #880]
  62778c:	e24dd010 	sub	sp, sp, #16	; 0x10
  627790:	e1a05001 	mov	r5, r1
  627794:	e1a01003 	mov	r1, r3
  627798:	e3a03002 	mov	r3, #2	; 0x2
  62779c:	e5803374 	str	r3, [r0, #884]
  6277a0:	ebf68d34 	bl	3cac78 <_ZN11LevelObject6setLodEh>
  6277a4:	e1a00004 	mov	r0, r4
  6277a8:	e3a01001 	mov	r1, #1	; 0x1
  6277ac:	ebffd537 	bl	61cc90 <_ZN7Vehicle20getCrushedDebrisNodeEb>
  6277b0:	e3500000 	cmp	r0, #0	; 0x0
  6277b4:	e5840130 	str	r0, [r4, #304]
  6277b8:	0a000026 	beq	627858 <_ZN7Vehicle5crushEPS_+0xdc>
  6277bc:	e5946024 	ldr	r6, [r4, #36]
  6277c0:	e3560000 	cmp	r6, #0	; 0x0
  6277c4:	0a00005a 	beq	627934 <_ZN7Vehicle5crushEPS_+0x1b8>
  6277c8:	e5963000 	ldr	r3, [r6]
  6277cc:	e5937070 	ldr	r7, [r3, #112]
  6277d0:	e58d000c 	str	r0, [sp, #12]
  6277d4:	e5903000 	ldr	r3, [r0]
  6277d8:	e3a01001 	mov	r1, #1	; 0x1
  6277dc:	e513300c 	ldr	r3, [r3, #-12]
  6277e0:	e2833004 	add	r3, r3, #4	; 0x4
  6277e4:	e0800003 	add	r0, r0, r3
  6277e8:	ebf57d14 	bl	386c40 <__aeabi_uwrite8+0x610>
  6277ec:	e1a00006 	mov	r0, r6
  6277f0:	e28d100c 	add	r1, sp, #12	; 0xc
  6277f4:	e12fff37 	blx	r7
  6277f8:	e59d600c 	ldr	r6, [sp, #12]
  6277fc:	e3560000 	cmp	r6, #0	; 0x0
  627800:	0a000007 	beq	627824 <_ZN7Vehicle5crushEPS_+0xa8>
  627804:	e5963000 	ldr	r3, [r6]
  627808:	e3a01001 	mov	r1, #1	; 0x1
  62780c:	e513800c 	ldr	r8, [r3, #-12]
  627810:	e0867008 	add	r7, r6, r8
  627814:	e2870004 	add	r0, r7, #4	; 0x4
  627818:	ebf57d16 	bl	386c78 <__aeabi_uwrite8+0x648>
  62781c:	e3500000 	cmp	r0, #0	; 0x0
  627820:	0a00002c 	beq	6278d8 <_ZN7Vehicle5crushEPS_+0x15c>
  627824:	e5943130 	ldr	r3, [r4, #304]
  627828:	e3a01001 	mov	r1, #1	; 0x1
  62782c:	e1a00003 	mov	r0, r3
  627830:	e5933000 	ldr	r3, [r3]
  627834:	e1a0e00f 	mov	lr, pc
  627838:	e593f054 	ldr	pc, [r3, #84]
  62783c:	e5943134 	ldr	r3, [r4, #308]
  627840:	e59f112c 	ldr	r1, [pc, #300]	; 627974 <_ZN7Vehicle5crushEPS_+0x1f8>
  627844:	e1a00003 	mov	r0, r3
  627848:	e08f1001 	add	r1, pc, r1
  62784c:	e5933000 	ldr	r3, [r3]
  627850:	e1a0e00f 	mov	lr, pc
  627854:	e593f018 	ldr	pc, [r3, #24]
  627858:	e59415d8 	ldr	r1, [r4, #1496]
  62785c:	e3e03000 	mvn	r3, #0	; 0x0
  627860:	e1a00004 	mov	r0, r4
  627864:	e58d3000 	str	r3, [sp]
  627868:	e3a02009 	mov	r2, #9	; 0x9
  62786c:	e1a03005 	mov	r3, r5
  627870:	e594c000 	ldr	ip, [r4]
  627874:	e59465dc 	ldr	r6, [r4, #1500]
  627878:	e1a0e00f 	mov	lr, pc
  62787c:	e59cf0d0 	ldr	pc, [ip, #208]
  627880:	e3550000 	cmp	r5, #0	; 0x0
  627884:	e59435dc 	ldr	r3, [r4, #1500]
  627888:	0a000010 	beq	6278d0 <_ZN7Vehicle5crushEPS_+0x154>
  62788c:	e3530000 	cmp	r3, #0	; 0x0
  627890:	c3a02000 	movgt	r2, #0	; 0x0
  627894:	d3a02001 	movle	r2, #1	; 0x1
  627898:	e3560000 	cmp	r6, #0	; 0x0
  62789c:	d3a02000 	movle	r2, #0	; 0x0
  6278a0:	e3520000 	cmp	r2, #0	; 0x0
  6278a4:	0a000009 	beq	6278d0 <_ZN7Vehicle5crushEPS_+0x154>
  6278a8:	e59537d0 	ldr	r3, [r5, #2000]
  6278ac:	e3530000 	cmp	r3, #0	; 0x0
  6278b0:	d3a00000 	movle	r0, #0	; 0x0
  6278b4:	c59537dc 	ldrgt	r3, [r5, #2012]
  6278b8:	c5930000 	ldrgt	r0, [r3]
  6278bc:	e59f30b4 	ldr	r3, [pc, #180]	; 627978 <_ZN7Vehicle5crushEPS_+0x1fc>
  6278c0:	e79f3003 	ldr	r3, [pc, r3]
  6278c4:	e5933000 	ldr	r3, [r3]
  6278c8:	e1530000 	cmp	r3, r0
  6278cc:	0a00000a 	beq	6278fc <_ZN7Vehicle5crushEPS_+0x180>
  6278d0:	e28dd010 	add	sp, sp, #16	; 0x10
  6278d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6278d8:	e1a00007 	mov	r0, r7
  6278dc:	e7963008 	ldr	r3, [r6, r8]
  6278e0:	e1a0e00f 	mov	lr, pc
  6278e4:	e593f008 	ldr	pc, [r3, #8]
  6278e8:	e7963008 	ldr	r3, [r6, r8]
  6278ec:	e1a00007 	mov	r0, r7
  6278f0:	e1a0e00f 	mov	lr, pc
  6278f4:	e593f004 	ldr	pc, [r3, #4]
  6278f8:	eaffffc9 	b	627824 <_ZN7Vehicle5crushEPS_+0xa8>
  6278fc:	e3a02000 	mov	r2, #0	; 0x0
  627900:	e1a01004 	mov	r1, r4
  627904:	ebfa26e9 	bl	4b14b0 <_ZN6Player14onObjectKilledEP11LevelObjecti>
  627908:	e5953050 	ldr	r3, [r5, #80]
  62790c:	e30021eb 	movw	r2, #491	; 0x1eb
  627910:	e1530002 	cmp	r3, r2
  627914:	0a000001 	beq	627920 <_ZN7Vehicle5crushEPS_+0x1a4>
  627918:	e3530f7b 	cmp	r3, #492	; 0x1ec
  62791c:	1affffeb 	bne	6278d0 <_ZN7Vehicle5crushEPS_+0x154>
  627920:	e59f3054 	ldr	r3, [pc, #84]	; 62797c <_ZN7Vehicle5crushEPS_+0x200>
  627924:	e1a01004 	mov	r1, r4
  627928:	e79f0003 	ldr	r0, [pc, r3]
  62792c:	ebf8e232 	bl	4601fc <_ZN18AchievementManager20recordCrushedVehicleERK7Vehicle>
  627930:	eaffffe6 	b	6278d0 <_ZN7Vehicle5crushEPS_+0x154>
  627934:	e59f0044 	ldr	r0, [pc, #68]	; 627980 <_ZN7Vehicle5crushEPS_+0x204>
  627938:	e3a010a6 	mov	r1, #166	; 0xa6
  62793c:	e59f2040 	ldr	r2, [pc, #64]	; 627984 <_ZN7Vehicle5crushEPS_+0x208>
  627940:	e59f3040 	ldr	r3, [pc, #64]	; 627988 <_ZN7Vehicle5crushEPS_+0x20c>
  627944:	e08f0000 	add	r0, pc, r0
  627948:	e08f2002 	add	r2, pc, r2
  62794c:	e08f3003 	add	r3, pc, r3
  627950:	ebf5268a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  627954:	e5946024 	ldr	r6, [r4, #36]
  627958:	e5940130 	ldr	r0, [r4, #304]
  62795c:	e5963000 	ldr	r3, [r6]
  627960:	e3500000 	cmp	r0, #0	; 0x0
  627964:	e5937070 	ldr	r7, [r3, #112]
  627968:	e58d000c 	str	r0, [sp, #12]
  62796c:	0affff9e 	beq	6277ec <_ZN7Vehicle5crushEPS_+0x70>
  627970:	eaffff97 	b	6277d4 <_ZN7Vehicle5crushEPS_+0x58>
  627974:	0072db70 	.word	0x0072db70
  627978:	0086132c 	.word	0x0086132c
  62797c:	0085f1ec 	.word	0x0085f1ec
  627980:	00702450 	.word	0x00702450
  627984:	0072e388 	.word	0x0072e388
  627988:	00702484 	.word	0x00702484
