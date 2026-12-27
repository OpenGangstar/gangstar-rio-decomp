/* _ZN12ParentMarker12ChildrenInfoC1EP11LevelObjectS2_
 * ParentMarker::ChildrenInfo::ChildrenInfo(LevelObject*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18728
 * Address: 0x004aba70  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 18728
 * Status: analysis listing
 */

004aba70 <_ZN12ParentMarker12ChildrenInfoC1EP11LevelObjectS2_>:
  4aba70:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4aba74:	eddf7a44 	flds	s15, [pc, #272]
  4aba78:	e1a04000 	mov	r4, r0
  4aba7c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4aba80:	e1a07002 	mov	r7, r2
  4aba84:	e5841000 	str	r1, [r4]
  4aba88:	edc07a06 	fsts	s15, [r0, #24]
  4aba8c:	edc07a01 	fsts	s15, [r0, #4]
  4aba90:	edc07a02 	fsts	s15, [r0, #8]
  4aba94:	edc07a03 	fsts	s15, [r0, #12]
  4aba98:	edc07a04 	fsts	s15, [r0, #16]
  4aba9c:	edc07a05 	fsts	s15, [r0, #20]
  4abaa0:	eef77a00 	fconsts	s15, #112
  4abaa4:	e28d002c 	add	r0, sp, #44	; 0x2c
  4abaa8:	e1a06001 	mov	r6, r1
  4abaac:	e28d5010 	add	r5, sp, #16	; 0x10
  4abab0:	edc47a07 	fsts	s15, [r4, #28]
  4abab4:	e5913000 	ldr	r3, [r1]
  4abab8:	e1a0e00f 	mov	lr, pc
  4ababc:	e593f06c 	ldr	pc, [r3, #108]
  4abac0:	e1a01007 	mov	r1, r7
  4abac4:	e28d0020 	add	r0, sp, #32	; 0x20
  4abac8:	e5973000 	ldr	r3, [r7]
  4abacc:	e1a0e00f 	mov	lr, pc
  4abad0:	e593f06c 	ldr	pc, [r3, #108]
  4abad4:	eddd6a0b 	flds	s13, [sp, #44]
  4abad8:	eddd5a0d 	flds	s11, [sp, #52]
  4abadc:	ed9d7a09 	flds	s14, [sp, #36]
  4abae0:	eddd7a08 	flds	s15, [sp, #32]
  4abae4:	ed9d6a0c 	flds	s12, [sp, #48]
  4abae8:	ee767ae7 	fsubs	s15, s13, s15
  4abaec:	e1a00007 	mov	r0, r7
  4abaf0:	ee366a47 	fsubs	s12, s12, s14
  4abaf4:	ed9d7a0a 	flds	s14, [sp, #40]
  4abaf8:	edc47a01 	fsts	s15, [r4, #4]
  4abafc:	ee357ac7 	fsubs	s14, s11, s14
  4abb00:	ed846a02 	fsts	s12, [r4, #8]
  4abb04:	ed847a03 	fsts	s14, [r4, #12]
  4abb08:	e5973000 	ldr	r3, [r7]
  4abb0c:	e1a0e00f 	mov	lr, pc
  4abb10:	e593f070 	ldr	pc, [r3, #112]
  4abb14:	e596c000 	ldr	ip, [r6]
  4abb18:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4abb1c:	e885000f 	stm	r5, {r0, r1, r2, r3}
  4abb20:	eddd7a04 	flds	s15, [sp, #16]
  4abb24:	eef17a67 	fnegs	s15, s15
  4abb28:	ed9d7a05 	flds	s14, [sp, #20]
  4abb2c:	e1a00006 	mov	r0, r6
  4abb30:	eeb17a47 	fnegs	s14, s14
  4abb34:	edcd7a04 	fsts	s15, [sp, #16]
  4abb38:	eddd7a06 	flds	s15, [sp, #24]
  4abb3c:	eef17a67 	fnegs	s15, s15
  4abb40:	ed8d7a05 	fsts	s14, [sp, #20]
  4abb44:	edcd7a06 	fsts	s15, [sp, #24]
  4abb48:	e1a0e00f 	mov	lr, pc
  4abb4c:	e59cf070 	ldr	pc, [ip, #112]
  4abb50:	e1a01005 	mov	r1, r5
  4abb54:	e1a02000 	mov	r2, r0
  4abb58:	e1a0000d 	mov	r0, sp
  4abb5c:	ebffdd6c 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4abb60:	eddd7a00 	flds	s15, [sp]
  4abb64:	edc47a04 	fsts	s15, [r4, #16]
  4abb68:	e1a00004 	mov	r0, r4
  4abb6c:	eddd7a01 	flds	s15, [sp, #4]
  4abb70:	edc47a05 	fsts	s15, [r4, #20]
  4abb74:	eddd7a02 	flds	s15, [sp, #8]
  4abb78:	edc47a06 	fsts	s15, [r4, #24]
  4abb7c:	eddd7a03 	flds	s15, [sp, #12]
  4abb80:	edc47a07 	fsts	s15, [r4, #28]
  4abb84:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4abb88:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4abb8c:	00000000 	.word	0x00000000
