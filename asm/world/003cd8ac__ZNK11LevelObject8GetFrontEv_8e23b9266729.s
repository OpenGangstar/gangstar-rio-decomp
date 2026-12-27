/* _ZNK11LevelObject8GetFrontEv
 * LevelObject::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24286
 * Address: 0x003cd8ac  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 24286
 * Status: analysis listing
 */

003cd8ac <_ZNK11LevelObject8GetFrontEv>:
  3cd8ac:	e92d4070 	push	{r4, r5, r6, lr}
  3cd8b0:	e5913024 	ldr	r3, [r1, #36]
  3cd8b4:	e1a05001 	mov	r5, r1
  3cd8b8:	e1a04000 	mov	r4, r0
  3cd8bc:	e3530000 	cmp	r3, #0	; 0x0
  3cd8c0:	0a00000e 	beq	3cd900 <_ZNK11LevelObject8GetFrontEv+0x54>
  3cd8c4:	e1a00003 	mov	r0, r3
  3cd8c8:	e5933000 	ldr	r3, [r3]
  3cd8cc:	e1a0e00f 	mov	lr, pc
  3cd8d0:	e593f050 	ldr	pc, [r3, #80]
  3cd8d4:	edd06a06 	flds	s13, [r0, #24]
  3cd8d8:	ed907a04 	flds	s14, [r0, #16]
  3cd8dc:	edd07a05 	flds	s15, [r0, #20]
  3cd8e0:	eef16a66 	fnegs	s13, s13
  3cd8e4:	e1a00004 	mov	r0, r4
  3cd8e8:	eeb17a47 	fnegs	s14, s14
  3cd8ec:	edc46a02 	fsts	s13, [r4, #8]
  3cd8f0:	eef17a67 	fnegs	s15, s15
  3cd8f4:	ed847a00 	fsts	s14, [r4]
  3cd8f8:	edc47a01 	fsts	s15, [r4, #4]
  3cd8fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cd900:	e59f0020 	ldr	r0, [pc, #32]	; 3cd928 <_ZNK11LevelObject8GetFrontEv+0x7c>
  3cd904:	e3a010a6 	mov	r1, #166	; 0xa6
  3cd908:	e59f201c 	ldr	r2, [pc, #28]	; 3cd92c <_ZNK11LevelObject8GetFrontEv+0x80>
  3cd90c:	e59f301c 	ldr	r3, [pc, #28]	; 3cd930 <_ZNK11LevelObject8GetFrontEv+0x84>
  3cd910:	e08f0000 	add	r0, pc, r0
  3cd914:	e08f2002 	add	r2, pc, r2
  3cd918:	e08f3003 	add	r3, pc, r3
  3cd91c:	ebfe8e97 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cd920:	e5953024 	ldr	r3, [r5, #36]
  3cd924:	eaffffe6 	b	3cd8c4 <_ZNK11LevelObject8GetFrontEv+0x18>
  3cd928:	0095c484 	.word	0x0095c484
  3cd92c:	009614ec 	.word	0x009614ec
  3cd930:	0095c4b8 	.word	0x0095c4b8
