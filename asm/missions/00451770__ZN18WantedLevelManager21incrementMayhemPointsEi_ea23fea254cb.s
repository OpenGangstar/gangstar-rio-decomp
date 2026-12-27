/* _ZN18WantedLevelManager21incrementMayhemPointsEi
 * WantedLevelManager::incrementMayhemPoints(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7442
 * Address: 0x00451770  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 7442
 * Status: analysis listing
 */

00451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>:
  451770:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  451774:	ed2d8b02 	vstmdb	sp!, {d8}
  451778:	e5903004 	ldr	r3, [r0, #4]
  45177c:	e59f5294 	ldr	r5, [pc, #660]	; 451a18 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2a8>
  451780:	e24dd028 	sub	sp, sp, #40	; 0x28
  451784:	e3530004 	cmp	r3, #4	; 0x4
  451788:	e1a04000 	mov	r4, r0
  45178c:	e08f5005 	add	r5, pc, r5
  451790:	e1a06001 	mov	r6, r1
  451794:	ca000002 	bgt	4517a4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x34>
  451798:	e5d0306a 	ldrb	r3, [r0, #106]
  45179c:	e3530000 	cmp	r3, #0	; 0x0
  4517a0:	0a000002 	beq	4517b0 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x40>
  4517a4:	e28dd028 	add	sp, sp, #40	; 0x28
  4517a8:	ecbd8b02 	vldmia	sp!, {d8}
  4517ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4517b0:	eb00011f 	bl	451c34 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv>
  4517b4:	edd47a1e 	flds	s15, [r4, #120]
  4517b8:	eef87ae7 	fsitos	s15, s15
  4517bc:	ee070a10 	fmsr	s14, r0
  4517c0:	eeb47a67 	fcmps	s14, s15
  4517c4:	eef1fa10 	fmstat
  4517c8:	5afffff5 	bpl	4517a4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x34>
  4517cc:	eb00de55 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4517d0:	e5903004 	ldr	r3, [r0, #4]
  4517d4:	e3530000 	cmp	r3, #0	; 0x0
  4517d8:	0eb78a00 	fconstseq	s16, #112
  4517dc:	0a000002 	beq	4517ec <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x7c>
  4517e0:	eb00de50 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4517e4:	e5903004 	ldr	r3, [r0, #4]
  4517e8:	ed938a3b 	flds	s16, [r3, #236]
  4517ec:	e5942004 	ldr	r2, [r4, #4]
  4517f0:	e3520000 	cmp	r2, #0	; 0x0
  4517f4:	0a000042 	beq	451904 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x194>
  4517f8:	e5940014 	ldr	r0, [r4, #20]
  4517fc:	e308351f 	movw	r3, #34079	; 0x851f
  451800:	e5941070 	ldr	r1, [r4, #112]
  451804:	e34531eb 	movt	r3, #20971	; 0x51eb
  451808:	e7900106 	ldr	r0, [r0, r6, lsl #2]
  45180c:	e5900000 	ldr	r0, [r0]
  451810:	e7902102 	ldr	r2, [r0, r2, lsl #2]
  451814:	e0010291 	mul	r1, r1, r2
  451818:	e0c30193 	smull	r0, r3, r3, r1
  45181c:	e1a01fc1 	asr	r1, r1, #31
  451820:	e04132c3 	sub	r3, r1, r3, asr #5
  451824:	e0833002 	add	r3, r3, r2
  451828:	ee073a10 	fmsr	s14, r3
  45182c:	edd47a03 	flds	s15, [r4, #12]
  451830:	eeb87ac7 	fsitos	s14, s14
  451834:	eef87ae7 	fsitos	s15, s15
  451838:	ee477a08 	fmacs	s15, s14, s16
  45183c:	eefd7ae7 	ftosizs	s15, s15
  451840:	ee170a90 	fmrs	r0, s15
  451844:	e3500f7d 	cmp	r0, #500	; 0x1f4
  451848:	edc47a03 	fsts	s15, [r4, #12]
  45184c:	ca000009 	bgt	451878 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x108>
  451850:	e3500000 	cmp	r0, #0	; 0x0
  451854:	b3a03000 	movlt	r3, #0	; 0x0
  451858:	b584300c 	strlt	r3, [r4, #12]
  45185c:	ba000002 	blt	45186c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xfc>
  451860:	e3500063 	cmp	r0, #99	; 0x63
  451864:	e5946004 	ldr	r6, [r4, #4]
  451868:	ca000064 	bgt	451a00 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x290>
  45186c:	ed9f7b67 	vldr	d7, [pc, #412]	; 451a10 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2a0>
  451870:	ed847b16 	vstr	d7, [r4, #88]
  451874:	eaffffca 	b	4517a4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x34>
  451878:	e5946004 	ldr	r6, [r4, #4]
  45187c:	e3a00005 	mov	r0, #5	; 0x5
  451880:	e3a03f7d 	mov	r3, #500	; 0x1f4
  451884:	e584300c 	str	r3, [r4, #12]
  451888:	e1560000 	cmp	r6, r0
  45188c:	e5840004 	str	r0, [r4, #4]
  451890:	0afffff5 	beq	45186c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xfc>
  451894:	e59f7180 	ldr	r7, [pc, #384]	; 451a1c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2ac>
  451898:	e7953007 	ldr	r3, [r5, r7]
  45189c:	e5d33000 	ldrb	r3, [r3]
  4518a0:	e3530000 	cmp	r3, #0	; 0x0
  4518a4:	0a000021 	beq	451930 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x1c0>
  4518a8:	e3560000 	cmp	r6, #0	; 0x0
  4518ac:	1a00000b 	bne	4518e0 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x170>
  4518b0:	e5943004 	ldr	r3, [r4, #4]
  4518b4:	e3530000 	cmp	r3, #0	; 0x0
  4518b8:	da000009 	ble	4518e4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x174>
  4518bc:	ebfcfd1b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4518c0:	e59f2158 	ldr	r2, [pc, #344]	; 451a20 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2b0>
  4518c4:	e1a0500d 	mov	r5, sp
  4518c8:	e08f2002 	add	r2, pc, r2
  4518cc:	e1a01000 	mov	r1, r0
  4518d0:	e1a0000d 	mov	r0, sp
  4518d4:	eb000b92 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  4518d8:	e1a0000d 	mov	r0, sp
  4518dc:	eb131bc5 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4518e0:	e5943004 	ldr	r3, [r4, #4]
  4518e4:	e3a02001 	mov	r2, #1	; 0x1
  4518e8:	e5c4206b 	strb	r2, [r4, #107]
  4518ec:	e3a02064 	mov	r2, #100	; 0x64
  4518f0:	e0030392 	mul	r3, r2, r3
  4518f4:	e3a02000 	mov	r2, #0	; 0x0
  4518f8:	e5c42069 	strb	r2, [r4, #105]
  4518fc:	e584300c 	str	r3, [r4, #12]
  451900:	eaffffd9 	b	45186c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xfc>
  451904:	e1a00004 	mov	r0, r4
  451908:	e1a01006 	mov	r1, r6
  45190c:	eb000047 	bl	451a30 <_ZNK18WantedLevelManager28isSpottedWhileCommitingCrimeEi>
  451910:	e3500000 	cmp	r0, #0	; 0x0
  451914:	05942004 	ldreq	r2, [r4, #4]
  451918:	0affffb6 	beq	4517f8 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x88>
  45191c:	e5943014 	ldr	r3, [r4, #20]
  451920:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  451924:	e5933000 	ldr	r3, [r3]
  451928:	ed937a05 	flds	s14, [r3, #20]
  45192c:	eaffffbe 	b	45182c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xbc>
  451930:	eb003d59 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  451934:	e5903000 	ldr	r3, [r0]
  451938:	e3130001 	tst	r3, #1	; 0x1
  45193c:	0affffd9 	beq	4518a8 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x138>
  451940:	ebfcfc31 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  451944:	e5903004 	ldr	r3, [r0, #4]
  451948:	e3530000 	cmp	r3, #0	; 0x0
  45194c:	0a00000d 	beq	451988 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x218>
  451950:	e59f30cc 	ldr	r3, [pc, #204]	; 451a24 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2b4>
  451954:	e7953003 	ldr	r3, [r5, r3]
  451958:	e5930000 	ldr	r0, [r3]
  45195c:	ebfcfff3 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  451960:	e3500000 	cmp	r0, #0	; 0x0
  451964:	1a000016 	bne	4519c4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x254>
  451968:	e59f80b8 	ldr	r8, [pc, #184]	; 451a28 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2b8>
  45196c:	e7953008 	ldr	r3, [r5, r8]
  451970:	e5d33000 	ldrb	r3, [r3]
  451974:	e3530000 	cmp	r3, #0	; 0x0
  451978:	0a000006 	beq	451998 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x228>
  45197c:	e7953008 	ldr	r3, [r5, r8]
  451980:	e3a02000 	mov	r2, #0	; 0x0
  451984:	e5c32000 	strb	r2, [r3]
  451988:	e7953007 	ldr	r3, [r5, r7]
  45198c:	e3a02001 	mov	r2, #1	; 0x1
  451990:	e5c32000 	strb	r2, [r3]
  451994:	eaffffc3 	b	4518a8 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x138>
  451998:	ebfc8e67 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  45199c:	ebfc8e96 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4519a0:	e3500000 	cmp	r0, #0	; 0x0
  4519a4:	0a00000e 	beq	4519e4 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x274>
  4519a8:	ebfcfc17 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4519ac:	e3031122 	movw	r1, #12578	; 0x3122
  4519b0:	e3032264 	movw	r2, #12900	; 0x3264
  4519b4:	e3a03001 	mov	r3, #1	; 0x1
  4519b8:	e5900004 	ldr	r0, [r0, #4]
  4519bc:	eb05b237 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4519c0:	eaffffed 	b	45197c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x20c>
  4519c4:	ebfcfc10 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4519c8:	e3031122 	movw	r1, #12578	; 0x3122
  4519cc:	e3a02dca 	mov	r2, #12928	; 0x3280
  4519d0:	e3a03001 	mov	r3, #1	; 0x1
  4519d4:	e59f804c 	ldr	r8, [pc, #76]	; 451a28 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x2b8>
  4519d8:	e5900004 	ldr	r0, [r0, #4]
  4519dc:	eb05b22f 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4519e0:	eaffffe5 	b	45197c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x20c>
  4519e4:	ebfcfc08 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4519e8:	e3031122 	movw	r1, #12578	; 0x3122
  4519ec:	e3032123 	movw	r2, #12579	; 0x3123
  4519f0:	e3a03001 	mov	r3, #1	; 0x1
  4519f4:	e5900004 	ldr	r0, [r0, #4]
  4519f8:	eb05b228 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4519fc:	eaffffde 	b	45197c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x20c>
  451a00:	e3a01064 	mov	r1, #100	; 0x64
  451a04:	ebfcbec9 	bl	381530 <__aeabi_idiv>
  451a08:	eaffff9e 	b	451888 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x118>
  451a0c:	e320f000 	nop	{0}
  451a10:	00000000 	.word	0x00000000
  451a14:	00000000 	.word	0x00000000
  451a18:	00a33d18 	.word	0x00a33d18
  451a1c:	00002c14 	.word	0x00002c14
  451a20:	008e557c 	.word	0x008e557c
  451a24:	000047e0 	.word	0x000047e0
  451a28:	00004964 	.word	0x00004964
