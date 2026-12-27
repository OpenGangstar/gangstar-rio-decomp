/* _ZN6Player15restorePositionEv
 * Player::restorePosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14253
 * Address: 0x004b6708  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 14253
 * Status: analysis listing
 */

004b6708 <_ZN6Player15restorePositionEv>:
  4b6708:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b670c:	e5d03c78 	ldrb	r3, [r0, #3192]
  4b6710:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4b6714:	e1a04000 	mov	r4, r0
  4b6718:	e3530000 	cmp	r3, #0	; 0x0
  4b671c:	1a000001 	bne	4b6728 <_ZN6Player15restorePositionEv+0x20>
  4b6720:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4b6724:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b6728:	e2803d32 	add	r3, r0, #3200	; 0xc80
  4b672c:	ed935a00 	flds	s10, [r3]
  4b6730:	eeb75ac5 	fcvtds	d5, s10
  4b6734:	e2803d32 	add	r3, r0, #3200	; 0xc80
  4b6738:	e2833004 	add	r3, r3, #4	; 0x4
  4b673c:	ed937a00 	flds	s14, [r3]
  4b6740:	e2803ec7 	add	r3, r0, #3184	; 0xc70
  4b6744:	e59f01cc 	ldr	r0, [pc, #460]	; 4b6918 <_ZN6Player15restorePositionEv+0x210>
  4b6748:	e283300c 	add	r3, r3, #12	; 0xc
  4b674c:	edd36a00 	flds	s13, [r3]
  4b6750:	e08f0000 	add	r0, pc, r0
  4b6754:	ed8d5b00 	vstr	d5, [sp]
  4b6758:	eeb75ae6 	fcvtds	d5, s13
  4b675c:	eeb77ac7 	fcvtds	d7, s14
  4b6760:	ec532b15 	vmov	r2, r3, d5
  4b6764:	ed8d7b02 	vstr	d7, [sp, #8]
  4b6768:	eb1139e6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b676c:	e5943884 	ldr	r3, [r4, #2180]
  4b6770:	e3530000 	cmp	r3, #0	; 0x0
  4b6774:	0a000007 	beq	4b6798 <_ZN6Player15restorePositionEv+0x90>
  4b6778:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b677c:	e3a00c01 	mov	r0, #256	; 0x100
  4b6780:	e3a01000 	mov	r1, #0	; 0x0
  4b6784:	e18460d3 	ldrd	r6, [r4, r3]
  4b6788:	e0062000 	and	r2, r6, r0
  4b678c:	e0073001 	and	r3, r7, r1
  4b6790:	e3520c01 	cmp	r2, #256	; 0x100
  4b6794:	0a00001d 	beq	4b6810 <_ZN6Player15restorePositionEv+0x108>
  4b6798:	e1a01004 	mov	r1, r4
  4b679c:	e1a00004 	mov	r0, r4
  4b67a0:	e28d5014 	add	r5, sp, #20	; 0x14
  4b67a4:	e4913c70 	ldr	r3, [r1], #3184
  4b67a8:	e281100c 	add	r1, r1, #12	; 0xc
  4b67ac:	e1a0e00f 	mov	lr, pc
  4b67b0:	e593f07c 	ldr	pc, [r3, #124]
  4b67b4:	e1a01004 	mov	r1, r4
  4b67b8:	e1a00005 	mov	r0, r5
  4b67bc:	e5943000 	ldr	r3, [r4]
  4b67c0:	e594602c 	ldr	r6, [r4, #44]
  4b67c4:	e1a0e00f 	mov	lr, pc
  4b67c8:	e593f06c 	ldr	pc, [r3, #108]
  4b67cc:	e5943000 	ldr	r3, [r4]
  4b67d0:	e1a00004 	mov	r0, r4
  4b67d4:	e1a0e00f 	mov	lr, pc
  4b67d8:	e593f0bc 	ldr	pc, [r3, #188]
  4b67dc:	e1a01005 	mov	r1, r5
  4b67e0:	e1a03000 	mov	r3, r0
  4b67e4:	edd07a02 	flds	s15, [r0, #8]
  4b67e8:	ed937a05 	flds	s14, [r3, #20]
  4b67ec:	ee777a67 	fsubs	s15, s14, s15
  4b67f0:	e1a00006 	mov	r0, r6
  4b67f4:	ee172a90 	fmrs	r2, s15
  4b67f8:	ebfc81e4 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4b67fc:	e594002c 	ldr	r0, [r4, #44]
  4b6800:	ebfc83a9 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  4b6804:	e3a03000 	mov	r3, #0	; 0x0
  4b6808:	e5c43c78 	strb	r3, [r4, #3192]
  4b680c:	eaffffc3 	b	4b6720 <_ZN6Player15restorePositionEv+0x18>
  4b6810:	e3530000 	cmp	r3, #0	; 0x0
  4b6814:	1affffdf 	bne	4b6798 <_ZN6Player15restorePositionEv+0x90>
  4b6818:	e5943000 	ldr	r3, [r4]
  4b681c:	e1a00004 	mov	r0, r4
  4b6820:	e1a0e00f 	mov	lr, pc
  4b6824:	e593f140 	ldr	pc, [r3, #320]
  4b6828:	e2843ec7 	add	r3, r4, #3184	; 0xc70
  4b682c:	e283300c 	add	r3, r3, #12	; 0xc
  4b6830:	edd36a00 	flds	s13, [r3]
  4b6834:	e2843d32 	add	r3, r4, #3200	; 0xc80
  4b6838:	ed937a00 	flds	s14, [r3]
  4b683c:	e2843d32 	add	r3, r4, #3200	; 0xc80
  4b6840:	eddf7a32 	flds	s15, [pc, #200]
  4b6844:	e2833004 	add	r3, r3, #4	; 0x4
  4b6848:	ee766aa7 	fadds	s13, s13, s15
  4b684c:	ed936a00 	flds	s12, [r3]
  4b6850:	e28d102c 	add	r1, sp, #44	; 0x2c
  4b6854:	e28d5020 	add	r5, sp, #32	; 0x20
  4b6858:	ee777a27 	fadds	s15, s14, s15
  4b685c:	ed9f7a2c 	flds	s14, [pc, #176]
  4b6860:	ee367a07 	fadds	s14, s12, s14
  4b6864:	e5903000 	ldr	r3, [r0]
  4b6868:	e593307c 	ldr	r3, [r3, #124]
  4b686c:	edcd6a0b 	fsts	s13, [sp, #44]
  4b6870:	edcd7a0c 	fsts	s15, [sp, #48]
  4b6874:	ed8d7a0d 	fsts	s14, [sp, #52]
  4b6878:	e12fff33 	blx	r3
  4b687c:	e5943000 	ldr	r3, [r4]
  4b6880:	e1a00004 	mov	r0, r4
  4b6884:	e1a0e00f 	mov	lr, pc
  4b6888:	e593f140 	ldr	pc, [r3, #320]
  4b688c:	e5943000 	ldr	r3, [r4]
  4b6890:	e590602c 	ldr	r6, [r0, #44]
  4b6894:	e1a00004 	mov	r0, r4
  4b6898:	e1a0e00f 	mov	lr, pc
  4b689c:	e593f140 	ldr	pc, [r3, #320]
  4b68a0:	e1a03000 	mov	r3, r0
  4b68a4:	e1a01000 	mov	r1, r0
  4b68a8:	e1a00005 	mov	r0, r5
  4b68ac:	e5933000 	ldr	r3, [r3]
  4b68b0:	e1a0e00f 	mov	lr, pc
  4b68b4:	e593f06c 	ldr	pc, [r3, #108]
  4b68b8:	e5943000 	ldr	r3, [r4]
  4b68bc:	e1a00004 	mov	r0, r4
  4b68c0:	e1a0e00f 	mov	lr, pc
  4b68c4:	e593f140 	ldr	pc, [r3, #320]
  4b68c8:	e5903000 	ldr	r3, [r0]
  4b68cc:	e1a0e00f 	mov	lr, pc
  4b68d0:	e593f0bc 	ldr	pc, [r3, #188]
  4b68d4:	e1a01005 	mov	r1, r5
  4b68d8:	e1a03000 	mov	r3, r0
  4b68dc:	edd07a02 	flds	s15, [r0, #8]
  4b68e0:	ed937a05 	flds	s14, [r3, #20]
  4b68e4:	ee777a67 	fsubs	s15, s14, s15
  4b68e8:	e1a00006 	mov	r0, r6
  4b68ec:	ee172a90 	fmrs	r2, s15
  4b68f0:	ebfc81a6 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4b68f4:	e5943000 	ldr	r3, [r4]
  4b68f8:	e1a00004 	mov	r0, r4
  4b68fc:	e1a0e00f 	mov	lr, pc
  4b6900:	e593f140 	ldr	pc, [r3, #320]
  4b6904:	e590002c 	ldr	r0, [r0, #44]
  4b6908:	ebfc8367 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  4b690c:	eaffffbc 	b	4b6804 <_ZN6Player15restorePositionEv+0xfc>
  4b6910:	00000000 	.word	0x00000000
  4b6914:	43fa0000 	.word	0x43fa0000
  4b6918:	008847ec 	.word	0x008847ec
