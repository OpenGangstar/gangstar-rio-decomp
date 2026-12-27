/* _ZN10GameObject6UpdateEi
 * GameObject::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21049
 * Address: 0x004f6814  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 21049
 * Status: analysis listing
 */

004f6814 <_ZN10GameObject6UpdateEi>:
  4f6814:	e92d4010 	push	{r4, lr}
  4f6818:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4f681c:	e1a04000 	mov	r4, r0
  4f6820:	e24dd028 	sub	sp, sp, #40	; 0x28
  4f6824:	ebfb5579 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  4f6828:	e59430b0 	ldr	r3, [r4, #176]
  4f682c:	e3530000 	cmp	r3, #0	; 0x0
  4f6830:	0a000010 	beq	4f6878 <_ZN10GameObject6UpdateEi+0x64>
  4f6834:	e28d001c 	add	r0, sp, #28	; 0x1c
  4f6838:	e1a01004 	mov	r1, r4
  4f683c:	e5943000 	ldr	r3, [r4]
  4f6840:	e1a0e00f 	mov	lr, pc
  4f6844:	e593f06c 	ldr	pc, [r3, #108]
  4f6848:	e59400b0 	ldr	r0, [r4, #176]
  4f684c:	eddf7a3f 	flds	s15, [pc, #252]
  4f6850:	ed9d7a09 	flds	s14, [sp, #36]
  4f6854:	edcd7a02 	fsts	s15, [sp, #8]
  4f6858:	edcd7a01 	fsts	s15, [sp, #4]
  4f685c:	eddf7a3c 	flds	s15, [pc, #240]
  4f6860:	ee676a27 	fmuls	s13, s14, s15
  4f6864:	e28d2004 	add	r2, sp, #4	; 0x4
  4f6868:	eef77a00 	fconsts	s15, #112
  4f686c:	ee161a90 	fmrs	r1, s13
  4f6870:	edcd7a03 	fsts	s15, [sp, #12]
  4f6874:	eb11cd9b 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f6878:	e59f30dc 	ldr	r3, [pc, #220]	; 4f695c <_ZN10GameObject6UpdateEi+0x148>
  4f687c:	e79f3003 	ldr	r3, [pc, r3]
  4f6880:	e5d33000 	ldrb	r3, [r3]
  4f6884:	e3530000 	cmp	r3, #0	; 0x0
  4f6888:	0a000002 	beq	4f6898 <_ZN10GameObject6UpdateEi+0x84>
  4f688c:	e28dd028 	add	sp, sp, #40	; 0x28
  4f6890:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4f6894:	e8bd8010 	pop	{r4, pc}
  4f6898:	eb002b41 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4f689c:	eb002e0d 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4f68a0:	e1a01004 	mov	r1, r4
  4f68a4:	e5943000 	ldr	r3, [r4]
  4f68a8:	e1a02000 	mov	r2, r0
  4f68ac:	e28d0010 	add	r0, sp, #16	; 0x10
  4f68b0:	ed929a02 	flds	s18, [r2, #8]
  4f68b4:	edd28a00 	flds	s17, [r2]
  4f68b8:	ed928a01 	flds	s16, [r2, #4]
  4f68bc:	e1a0e00f 	mov	lr, pc
  4f68c0:	e593f06c 	ldr	pc, [r3, #108]
  4f68c4:	eddd7a05 	flds	s15, [sp, #20]
  4f68c8:	ee378ac8 	fsubs	s16, s15, s16
  4f68cc:	eddd7a04 	flds	s15, [sp, #16]
  4f68d0:	e5943000 	ldr	r3, [r4]
  4f68d4:	e28d0004 	add	r0, sp, #4	; 0x4
  4f68d8:	e1a01004 	mov	r1, r4
  4f68dc:	ee288a08 	fmuls	s16, s16, s16
  4f68e0:	ee778ae8 	fsubs	s17, s15, s17
  4f68e4:	eddd7a06 	flds	s15, [sp, #24]
  4f68e8:	ee088aa8 	fmacs	s16, s17, s17
  4f68ec:	ee379ac9 	fsubs	s18, s15, s18
  4f68f0:	e1a0e00f 	mov	lr, pc
  4f68f4:	e593f06c 	ldr	pc, [r3, #108]
  4f68f8:	e5943008 	ldr	r3, [r4, #8]
  4f68fc:	e3130002 	tst	r3, #2	; 0x2
  4f6900:	ee098a09 	fmacs	s16, s18, s18
  4f6904:	0a000008 	beq	4f692c <_ZN10GameObject6UpdateEi+0x118>
  4f6908:	eddf7a12 	flds	s15, [pc, #72]
  4f690c:	eeb48ae7 	fcmpes	s16, s15
  4f6910:	eef1fa10 	fmstat
  4f6914:	daffffdc 	ble	4f688c <_ZN10GameObject6UpdateEi+0x78>
  4f6918:	e1a00004 	mov	r0, r4
  4f691c:	e5943000 	ldr	r3, [r4]
  4f6920:	e1a0e00f 	mov	lr, pc
  4f6924:	e593f138 	ldr	pc, [r3, #312]
  4f6928:	eaffffd7 	b	4f688c <_ZN10GameObject6UpdateEi+0x78>
  4f692c:	eddf7a09 	flds	s15, [pc, #36]
  4f6930:	eeb48ae7 	fcmpes	s16, s15
  4f6934:	eef1fa10 	fmstat
  4f6938:	8affffd3 	bhi	4f688c <_ZN10GameObject6UpdateEi+0x78>
  4f693c:	e1a00004 	mov	r0, r4
  4f6940:	e5943000 	ldr	r3, [r4]
  4f6944:	e1a0e00f 	mov	lr, pc
  4f6948:	e593f134 	ldr	pc, [r3, #308]
  4f694c:	eaffffce 	b	4f688c <_ZN10GameObject6UpdateEi+0x78>
  4f6950:	00000000 	.word	0x00000000
  4f6954:	3c23d70a 	.word	0x3c23d70a
  4f6958:	4bbebc20 	.word	0x4bbebc20
  4f695c:	009932c4 	.word	0x009932c4
