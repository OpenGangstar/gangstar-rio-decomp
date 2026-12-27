/* _ZNK11LevelObject5GetUpEv
 * LevelObject::GetUp() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34980
 * Address: 0x004a38bc  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 34980
 * Status: analysis listing
 */

004a38bc <_ZNK11LevelObject5GetUpEv>:
  4a38bc:	e92d4070 	push	{r4, r5, r6, lr}
  4a38c0:	e5913024 	ldr	r3, [r1, #36]
  4a38c4:	e1a05001 	mov	r5, r1
  4a38c8:	e1a04000 	mov	r4, r0
  4a38cc:	e3530000 	cmp	r3, #0	; 0x0
  4a38d0:	0a00000c 	beq	4a3908 <_ZNK11LevelObject5GetUpEv+0x4c>
  4a38d4:	e1a00003 	mov	r0, r3
  4a38d8:	e5933000 	ldr	r3, [r3]
  4a38dc:	e1a0e00f 	mov	lr, pc
  4a38e0:	e593f050 	ldr	pc, [r3, #80]
  4a38e4:	e1a03000 	mov	r3, r0
  4a38e8:	e1a00004 	mov	r0, r4
  4a38ec:	edd36a08 	flds	s13, [r3, #32]
  4a38f0:	ed937a09 	flds	s14, [r3, #36]
  4a38f4:	edd37a0a 	flds	s15, [r3, #40]
  4a38f8:	edc46a00 	fsts	s13, [r4]
  4a38fc:	ed847a01 	fsts	s14, [r4, #4]
  4a3900:	edc47a02 	fsts	s15, [r4, #8]
  4a3904:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a3908:	e59f0020 	ldr	r0, [pc, #32]	; 4a3930 <_ZNK11LevelObject5GetUpEv+0x74>
  4a390c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a3910:	e59f201c 	ldr	r2, [pc, #28]	; 4a3934 <_ZNK11LevelObject5GetUpEv+0x78>
  4a3914:	e59f301c 	ldr	r3, [pc, #28]	; 4a3938 <_ZNK11LevelObject5GetUpEv+0x7c>
  4a3918:	e08f0000 	add	r0, pc, r0
  4a391c:	e08f2002 	add	r2, pc, r2
  4a3920:	e08f3003 	add	r3, pc, r3
  4a3924:	ebfb3695 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a3928:	e5953024 	ldr	r3, [r5, #36]
  4a392c:	eaffffe8 	b	4a38d4 <_ZNK11LevelObject5GetUpEv+0x18>
  4a3930:	0088647c 	.word	0x0088647c
  4a3934:	008a1164 	.word	0x008a1164
  4a3938:	008864b0 	.word	0x008864b0
