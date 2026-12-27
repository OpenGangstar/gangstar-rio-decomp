/* _ZNK11LevelObject11GetRotationEv
 * LevelObject::GetRotation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11795
 * Address: 0x003cd788  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 11795
 * Status: analysis listing
 */

003cd788 <_ZNK11LevelObject11GetRotationEv>:
  3cd788:	e92d4070 	push	{r4, r5, r6, lr}
  3cd78c:	e59f4084 	ldr	r4, [pc, #132]	; 3cd818 <_ZNK11LevelObject11GetRotationEv+0x90>
  3cd790:	e1a05000 	mov	r5, r0
  3cd794:	e08f4004 	add	r4, pc, r4
  3cd798:	e5943000 	ldr	r3, [r4]
  3cd79c:	e3130001 	tst	r3, #1	; 0x1
  3cd7a0:	0a000007 	beq	3cd7c4 <_ZNK11LevelObject11GetRotationEv+0x3c>
  3cd7a4:	e5953024 	ldr	r3, [r5, #36]
  3cd7a8:	e3530000 	cmp	r3, #0	; 0x0
  3cd7ac:	0a000015 	beq	3cd808 <_ZNK11LevelObject11GetRotationEv+0x80>
  3cd7b0:	e1a00003 	mov	r0, r3
  3cd7b4:	e5933000 	ldr	r3, [r3]
  3cd7b8:	e1a0e00f 	mov	lr, pc
  3cd7bc:	e593f09c 	ldr	pc, [r3, #156]
  3cd7c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cd7c4:	e1a00004 	mov	r0, r4
  3cd7c8:	ebfe8dba 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3cd7cc:	e3500000 	cmp	r0, #0	; 0x0
  3cd7d0:	0afffff3 	beq	3cd7a4 <_ZNK11LevelObject11GetRotationEv+0x1c>
  3cd7d4:	e59f3040 	ldr	r3, [pc, #64]	; 3cd81c <_ZNK11LevelObject11GetRotationEv+0x94>
  3cd7d8:	eddf7a0d 	flds	s15, [pc, #52]
  3cd7dc:	e1a00004 	mov	r0, r4
  3cd7e0:	e08f3003 	add	r3, pc, r3
  3cd7e4:	edc37a02 	fsts	s15, [r3, #8]
  3cd7e8:	edc37a00 	fsts	s15, [r3]
  3cd7ec:	edc37a01 	fsts	s15, [r3, #4]
  3cd7f0:	eef77a00 	fconsts	s15, #112
  3cd7f4:	edc37a03 	fsts	s15, [r3, #12]
  3cd7f8:	ebfe8e5c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3cd7fc:	e5953024 	ldr	r3, [r5, #36]
  3cd800:	e3530000 	cmp	r3, #0	; 0x0
  3cd804:	1affffe9 	bne	3cd7b0 <_ZNK11LevelObject11GetRotationEv+0x28>
  3cd808:	e59f0010 	ldr	r0, [pc, #16]	; 3cd820 <_ZNK11LevelObject11GetRotationEv+0x98>
  3cd80c:	e08f0000 	add	r0, pc, r0
  3cd810:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cd814:	00000000 	.word	0x00000000
  3cd818:	00ad0a6c 	.word	0x00ad0a6c
  3cd81c:	00ad0e88 	.word	0x00ad0e88
  3cd820:	00ad0e5c 	.word	0x00ad0e5c
