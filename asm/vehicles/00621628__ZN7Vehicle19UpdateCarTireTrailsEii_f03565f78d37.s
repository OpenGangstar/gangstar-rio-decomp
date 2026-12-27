/* _ZN7Vehicle19UpdateCarTireTrailsEii
 * Vehicle::UpdateCarTireTrails(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11094
 * Address: 0x00621628  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11094
 * Status: analysis listing
 */

00621628 <_ZN7Vehicle19UpdateCarTireTrailsEii>:
  621628:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62162c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  621630:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  621634:	e5903000 	ldr	r3, [r0]
  621638:	e1a06000 	mov	r6, r0
  62163c:	e1a08002 	mov	r8, r2
  621640:	e1a0e00f 	mov	lr, pc
  621644:	e593f150 	ldr	pc, [r3, #336]
  621648:	e3500000 	cmp	r0, #0	; 0x0
  62164c:	0a000052 	beq	62179c <_ZN7Vehicle19UpdateCarTireTrailsEii+0x174>
  621650:	e59622dc 	ldr	r2, [r6, #732]
  621654:	e3520000 	cmp	r2, #0	; 0x0
  621658:	da00004f 	ble	62179c <_ZN7Vehicle19UpdateCarTireTrailsEii+0x174>
  62165c:	e3a04000 	mov	r4, #0	; 0x0
  621660:	eeb79a00 	fconsts	s18, #112
  621664:	e1a05004 	mov	r5, r4
  621668:	e1a0a00d 	mov	sl, sp
  62166c:	e28d900c 	add	r9, sp, #12	; 0xc
  621670:	eddf8a56 	flds	s17, [pc, #344]
  621674:	ed9f8a56 	flds	s16, [pc, #344]
  621678:	ed9faa56 	flds	s20, [pc, #344]
  62167c:	eef09a08 	fconsts	s19, #8
  621680:	ea000003 	b	621694 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x6c>
  621684:	e2855001 	add	r5, r5, #1	; 0x1
  621688:	e2844050 	add	r4, r4, #80	; 0x50
  62168c:	e1550002 	cmp	r5, r2
  621690:	aa000041 	bge	62179c <_ZN7Vehicle19UpdateCarTireTrailsEii+0x174>
  621694:	e59632e0 	ldr	r3, [r6, #736]
  621698:	e0833004 	add	r3, r3, r4
  62169c:	e5d33034 	ldrb	r3, [r3, #52]
  6216a0:	e3530000 	cmp	r3, #0	; 0x0
  6216a4:	0afffff6 	beq	621684 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x5c>
  6216a8:	e1a00006 	mov	r0, r6
  6216ac:	e7c7701f 	bfc	r7, #0, #8
  6216b0:	eb003304 	bl	62e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>
  6216b4:	e2863e4f 	add	r3, r6, #1264	; 0x4f0
  6216b8:	e2833008 	add	r3, r3, #8	; 0x8
  6216bc:	edd37a00 	flds	s15, [r3]
  6216c0:	eef47ae8 	fcmpes	s15, s17
  6216c4:	e7cf741f 	bfc	r7, #8, #8
  6216c8:	e7d7781f 	bfc	r7, #16, #8
  6216cc:	e7df7c18 	bfi	r7, r8, #24, #8
  6216d0:	eef1fa10 	fmstat
  6216d4:	da00000c 	ble	62170c <_ZN7Vehicle19UpdateCarTireTrailsEii+0xe4>
  6216d8:	e59622dc 	ldr	r2, [r6, #732]
  6216dc:	e2423002 	sub	r3, r2, #2	; 0x2
  6216e0:	e1530005 	cmp	r3, r5
  6216e4:	caffffe6 	bgt	621684 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x5c>
  6216e8:	e3550000 	cmp	r5, #0	; 0x0
  6216ec:	03520002 	cmpeq	r2, #2	; 0x2
  6216f0:	03a02002 	moveq	r2, #2	; 0x2
  6216f4:	0affffe2 	beq	621684 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x5c>
  6216f8:	ee677a8a 	fmuls	s15, s15, s20
  6216fc:	eefd7ae7 	ftosizs	s15, s15
  621700:	ee173a90 	fmrs	r3, s15
  621704:	e7df7c13 	bfi	r7, r3, #24, #8
  621708:	e38778ff 	orr	r7, r7, #16711680	; 0xff0000
  62170c:	e3500000 	cmp	r0, #0	; 0x0
  621710:	0a00001c 	beq	621788 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x160>
  621714:	e59632e0 	ldr	r3, [r6, #736]
  621718:	e083b004 	add	fp, r3, r4
  62171c:	e59b2044 	ldr	r2, [fp, #68]
  621720:	e3520000 	cmp	r2, #0	; 0x0
  621724:	0a00001f 	beq	6217a8 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x180>
  621728:	e0833004 	add	r3, r3, r4
  62172c:	ed8d8a03 	fsts	s16, [sp, #12]
  621730:	ed8d8a04 	fsts	s16, [sp, #16]
  621734:	ed8d9a05 	fsts	s18, [sp, #20]
  621738:	e5930044 	ldr	r0, [r3, #68]
  62173c:	e1a0100d 	mov	r1, sp
  621740:	e1a02009 	mov	r2, r9
  621744:	e3a03000 	mov	r3, #0	; 0x0
  621748:	e5807040 	str	r7, [r0, #64]
  62174c:	e59602e0 	ldr	r0, [r6, #736]
  621750:	e0800004 	add	r0, r0, r4
  621754:	edd07a03 	flds	s15, [r0, #12]
  621758:	edcd7a00 	fsts	s15, [sp]
  62175c:	ee776a88 	fadds	s13, s15, s16
  621760:	edd07a04 	flds	s15, [r0, #16]
  621764:	edcd7a01 	fsts	s15, [sp, #4]
  621768:	ed907a05 	flds	s14, [r0, #20]
  62176c:	ee777a88 	fadds	s15, s15, s16
  621770:	edcd6a00 	fsts	s13, [sp]
  621774:	ee377a29 	fadds	s14, s14, s19
  621778:	edcd7a01 	fsts	s15, [sp, #4]
  62177c:	ed8d7a02 	fsts	s14, [sp, #8]
  621780:	e5900044 	ldr	r0, [r0, #68]
  621784:	ebf90ea7 	bl	465228 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b>
  621788:	e59622dc 	ldr	r2, [r6, #732]
  62178c:	e2855001 	add	r5, r5, #1	; 0x1
  621790:	e2844050 	add	r4, r4, #80	; 0x50
  621794:	e1550002 	cmp	r5, r2
  621798:	baffffbd 	blt	621694 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x6c>
  62179c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  6217a0:	ecbd8b06 	vldmia	sp!, {d8-d10}
  6217a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6217a8:	ebf619b4 	bl	3a7e80 <_ZN9GS3DStuff11GetTrailMgrEv>
  6217ac:	ebf91171 	bl	465d78 <_ZN8TrailMgr10AllocTrailEv>
  6217b0:	e58b0044 	str	r0, [fp, #68]
  6217b4:	e59632e0 	ldr	r3, [r6, #736]
  6217b8:	e0832004 	add	r2, r3, r4
  6217bc:	e5922044 	ldr	r2, [r2, #68]
  6217c0:	e3520000 	cmp	r2, #0	; 0x0
  6217c4:	1affffd7 	bne	621728 <_ZN7Vehicle19UpdateCarTireTrailsEii+0x100>
  6217c8:	e59622dc 	ldr	r2, [r6, #732]
  6217cc:	eaffffee 	b	62178c <_ZN7Vehicle19UpdateCarTireTrailsEii+0x164>
  6217d0:	3c23d70a 	.word	0x3c23d70a
  6217d4:	00000000 	.word	0x00000000
  6217d8:	42480000 	.word	0x42480000
