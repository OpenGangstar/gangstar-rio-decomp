/* _ZNK9Character14isUnderVehicleEv
 * Character::isUnderVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 711
 * Address: 0x0057e4a0  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 711
 * Status: analysis listing
 */

0057e4a0 <_ZNK9Character14isUnderVehicleEv>:
  57e4a0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57e4a4:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  57e4a8:	e1a04000 	mov	r4, r0
  57e4ac:	e5900888 	ldr	r0, [r0, #2184]
  57e4b0:	e24dd044 	sub	sp, sp, #68	; 0x44
  57e4b4:	e3500000 	cmp	r0, #0	; 0x0
  57e4b8:	0a00004a 	beq	57e5e8 <_ZNK9Character14isUnderVehicleEv+0x148>
  57e4bc:	e28d5004 	add	r5, sp, #4	; 0x4
  57e4c0:	e3002000 	movw	r2, #0	; 0x0
  57e4c4:	e1a01005 	mov	r1, r5
  57e4c8:	e3442248 	movt	r2, #16968	; 0x4248
  57e4cc:	eddf7a63 	flds	s15, [pc, #396]
  57e4d0:	edcd7a0c 	fsts	s15, [sp, #48]
  57e4d4:	edcd7a01 	fsts	s15, [sp, #4]
  57e4d8:	edcd7a02 	fsts	s15, [sp, #8]
  57e4dc:	edcd7a03 	fsts	s15, [sp, #12]
  57e4e0:	edcd7a04 	fsts	s15, [sp, #16]
  57e4e4:	edcd7a05 	fsts	s15, [sp, #20]
  57e4e8:	edcd7a06 	fsts	s15, [sp, #24]
  57e4ec:	edcd7a07 	fsts	s15, [sp, #28]
  57e4f0:	edcd7a08 	fsts	s15, [sp, #32]
  57e4f4:	edcd7a09 	fsts	s15, [sp, #36]
  57e4f8:	edcd7a0a 	fsts	s15, [sp, #40]
  57e4fc:	edcd7a0b 	fsts	s15, [sp, #44]
  57e500:	eb02a33a 	bl	6271f0 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>
  57e504:	e5943000 	ldr	r3, [r4]
  57e508:	e28d0034 	add	r0, sp, #52	; 0x34
  57e50c:	e1a01004 	mov	r1, r4
  57e510:	e1a0e00f 	mov	lr, pc
  57e514:	e593f06c 	ldr	pc, [r3, #108]
  57e518:	e5d43741 	ldrb	r3, [r4, #1857]
  57e51c:	eddd8a01 	flds	s17, [sp, #4]
  57e520:	ed9d8a02 	flds	s16, [sp, #8]
  57e524:	e3530000 	cmp	r3, #0	; 0x0
  57e528:	ed9daa0d 	flds	s20, [sp, #52]
  57e52c:	edddaa0e 	flds	s21, [sp, #56]
  57e530:	eddd9a04 	flds	s19, [sp, #16]
  57e534:	ed9d9a05 	flds	s18, [sp, #20]
  57e538:	ee3aca68 	fsubs	s24, s20, s17
  57e53c:	eddd7a0f 	flds	s15, [sp, #60]
  57e540:	edddba07 	flds	s23, [sp, #28]
  57e544:	ed9dba08 	flds	s22, [sp, #32]
  57e548:	edddea0a 	flds	s29, [sp, #40]
  57e54c:	ed9dea0b 	flds	s28, [sp, #44]
  57e550:	ee3adac8 	fsubs	s26, s21, s16
  57e554:	ee79dae8 	fsubs	s27, s19, s17
  57e558:	ee79ca48 	fsubs	s25, s18, s16
  57e55c:	1a000025 	bne	57e5f8 <_ZNK9Character14isUnderVehicleEv+0x158>
  57e560:	ee6c7a2c 	fmuls	s15, s24, s25
  57e564:	ee5d7a2d 	fmscs	s15, s26, s27
  57e568:	eef57ac0 	fcmpezs	s15
  57e56c:	eef1fa10 	fmstat
  57e570:	4a00001c 	bmi	57e5e8 <_ZNK9Character14isUnderVehicleEv+0x148>
  57e574:	ee3a7a69 	fsubs	s14, s20, s19
  57e578:	ee7b7a49 	fsubs	s15, s22, s18
  57e57c:	ee677a27 	fmuls	s15, s14, s15
  57e580:	ee3a9ac9 	fsubs	s18, s21, s18
  57e584:	ee7b9ae9 	fsubs	s19, s23, s19
  57e588:	ee597a29 	fmscs	s15, s18, s19
  57e58c:	eef57ac0 	fcmpezs	s15
  57e590:	eef1fa10 	fmstat
  57e594:	4a000013 	bmi	57e5e8 <_ZNK9Character14isUnderVehicleEv+0x148>
  57e598:	ee3a7a6b 	fsubs	s14, s20, s23
  57e59c:	ee7e7a4b 	fsubs	s15, s28, s22
  57e5a0:	ee677a27 	fmuls	s15, s14, s15
  57e5a4:	ee3abacb 	fsubs	s22, s21, s22
  57e5a8:	ee7ebaeb 	fsubs	s23, s29, s23
  57e5ac:	ee5b7a2b 	fmscs	s15, s22, s23
  57e5b0:	eef57ac0 	fcmpezs	s15
  57e5b4:	eef1fa10 	fmstat
  57e5b8:	4a00000a 	bmi	57e5e8 <_ZNK9Character14isUnderVehicleEv+0x148>
  57e5bc:	ee3aaa6e 	fsubs	s20, s20, s29
  57e5c0:	ee388a4e 	fsubs	s16, s16, s28
  57e5c4:	ee6a7a08 	fmuls	s15, s20, s16
  57e5c8:	ee7aaace 	fsubs	s21, s21, s28
  57e5cc:	ee788aee 	fsubs	s17, s17, s29
  57e5d0:	ee5a7aa8 	fmscs	s15, s21, s17
  57e5d4:	eef57ac0 	fcmpezs	s15
  57e5d8:	eef1fa10 	fmstat
  57e5dc:	43a00000 	movmi	r0, #0	; 0x0
  57e5e0:	53a00001 	movpl	r0, #1	; 0x1
  57e5e4:	ea000000 	b	57e5ec <_ZNK9Character14isUnderVehicleEv+0x14c>
  57e5e8:	e3a00000 	mov	r0, #0	; 0x0
  57e5ec:	e28dd044 	add	sp, sp, #68	; 0x44
  57e5f0:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  57e5f4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57e5f8:	ed9f7a19 	flds	s14, [pc, #100]
  57e5fc:	ee777a87 	fadds	s15, s15, s14
  57e600:	e285700c 	add	r7, r5, #12	; 0xc
  57e604:	e1a00005 	mov	r0, r5
  57e608:	e1a01007 	mov	r1, r7
  57e60c:	e2856018 	add	r6, r5, #24	; 0x18
  57e610:	e3e02000 	mvn	r2, #0	; 0x0
  57e614:	e2854024 	add	r4, r5, #36	; 0x24
  57e618:	edcd7a0c 	fsts	s15, [sp, #48]
  57e61c:	edcd7a03 	fsts	s15, [sp, #12]
  57e620:	edcd7a06 	fsts	s15, [sp, #24]
  57e624:	edcd7a09 	fsts	s15, [sp, #36]
  57e628:	ebf8d375 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  57e62c:	e1a00007 	mov	r0, r7
  57e630:	e1a01006 	mov	r1, r6
  57e634:	e3e02000 	mvn	r2, #0	; 0x0
  57e638:	ebf8d371 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  57e63c:	e1a00006 	mov	r0, r6
  57e640:	e1a01004 	mov	r1, r4
  57e644:	e3e02000 	mvn	r2, #0	; 0x0
  57e648:	ebf8d36d 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  57e64c:	e1a00004 	mov	r0, r4
  57e650:	e1a01005 	mov	r1, r5
  57e654:	e3e02000 	mvn	r2, #0	; 0x0
  57e658:	ebf8d369 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  57e65c:	eaffffbf 	b	57e560 <_ZNK9Character14isUnderVehicleEv+0xc0>
  57e660:	00000000 	.word	0x00000000
  57e664:	43480000 	.word	0x43480000
