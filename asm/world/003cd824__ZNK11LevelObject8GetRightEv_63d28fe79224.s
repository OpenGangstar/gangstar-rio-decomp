/* _ZNK11LevelObject8GetRightEv
 * LevelObject::GetRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31045
 * Address: 0x003cd824  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 31045
 * Status: analysis listing
 */

003cd824 <_ZNK11LevelObject8GetRightEv>:
  3cd824:	e92d4070 	push	{r4, r5, r6, lr}
  3cd828:	e5913024 	ldr	r3, [r1, #36]
  3cd82c:	e1a05001 	mov	r5, r1
  3cd830:	e1a04000 	mov	r4, r0
  3cd834:	e3530000 	cmp	r3, #0	; 0x0
  3cd838:	0a00000e 	beq	3cd878 <_ZNK11LevelObject8GetRightEv+0x54>
  3cd83c:	e1a00003 	mov	r0, r3
  3cd840:	e5933000 	ldr	r3, [r3]
  3cd844:	e1a0e00f 	mov	lr, pc
  3cd848:	e593f050 	ldr	pc, [r3, #80]
  3cd84c:	edd06a02 	flds	s13, [r0, #8]
  3cd850:	ed907a00 	flds	s14, [r0]
  3cd854:	edd07a01 	flds	s15, [r0, #4]
  3cd858:	eef16a66 	fnegs	s13, s13
  3cd85c:	e1a00004 	mov	r0, r4
  3cd860:	eeb17a47 	fnegs	s14, s14
  3cd864:	edc46a02 	fsts	s13, [r4, #8]
  3cd868:	eef17a67 	fnegs	s15, s15
  3cd86c:	ed847a00 	fsts	s14, [r4]
  3cd870:	edc47a01 	fsts	s15, [r4, #4]
  3cd874:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cd878:	e59f0020 	ldr	r0, [pc, #32]	; 3cd8a0 <_ZNK11LevelObject8GetRightEv+0x7c>
  3cd87c:	e3a010a6 	mov	r1, #166	; 0xa6
  3cd880:	e59f201c 	ldr	r2, [pc, #28]	; 3cd8a4 <_ZNK11LevelObject8GetRightEv+0x80>
  3cd884:	e59f301c 	ldr	r3, [pc, #28]	; 3cd8a8 <_ZNK11LevelObject8GetRightEv+0x84>
  3cd888:	e08f0000 	add	r0, pc, r0
  3cd88c:	e08f2002 	add	r2, pc, r2
  3cd890:	e08f3003 	add	r3, pc, r3
  3cd894:	ebfe8eb9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cd898:	e5953024 	ldr	r3, [r5, #36]
  3cd89c:	eaffffe6 	b	3cd83c <_ZNK11LevelObject8GetRightEv+0x18>
  3cd8a0:	0095c50c 	.word	0x0095c50c
  3cd8a4:	00961574 	.word	0x00961574
  3cd8a8:	0095c540 	.word	0x0095c540
