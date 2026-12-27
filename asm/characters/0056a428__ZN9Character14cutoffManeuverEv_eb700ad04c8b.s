/* _ZN9Character14cutoffManeuverEv
 * Character::cutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14799
 * Address: 0x0056a428  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14799
 * Status: analysis listing
 */

0056a428 <_ZN9Character14cutoffManeuverEv>:
  56a428:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  56a42c:	e5903960 	ldr	r3, [r0, #2400]
  56a430:	e3a06002 	mov	r6, #2	; 0x2
  56a434:	e3a07000 	mov	r7, #0	; 0x0
  56a438:	e1a04000 	mov	r4, r0
  56a43c:	e24dd060 	sub	sp, sp, #96	; 0x60
  56a440:	e593204c 	ldr	r2, [r3, #76]
  56a444:	e1c281d8 	ldrd	r8, [r2, #24]
  56a448:	e0080006 	and	r0, r8, r6
  56a44c:	e0091007 	and	r1, r9, r7
  56a450:	e190c001 	orrs	ip, r0, r1
  56a454:	1a000077 	bne	56a638 <_ZN9Character14cutoffManeuverEv+0x210>
  56a458:	e5d22020 	ldrb	r2, [r2, #32]
  56a45c:	e3520000 	cmp	r2, #0	; 0x0
  56a460:	0a000005 	beq	56a47c <_ZN9Character14cutoffManeuverEv+0x54>
  56a464:	e1a00003 	mov	r0, r3
  56a468:	e3500000 	cmp	r0, #0	; 0x0
  56a46c:	0a000002 	beq	56a47c <_ZN9Character14cutoffManeuverEv+0x54>
  56a470:	e594376c 	ldr	r3, [r4, #1900]
  56a474:	e1530000 	cmp	r3, r0
  56a478:	0a000073 	beq	56a64c <_ZN9Character14cutoffManeuverEv+0x224>
  56a47c:	eddf7a76 	flds	s15, [pc, #472]
  56a480:	e28d0048 	add	r0, sp, #72	; 0x48
  56a484:	edcd7a17 	fsts	s15, [sp, #92]
  56a488:	edcd7a15 	fsts	s15, [sp, #84]
  56a48c:	edcd7a16 	fsts	s15, [sp, #88]
  56a490:	e1a01004 	mov	r1, r4
  56a494:	e5943000 	ldr	r3, [r4]
  56a498:	e1a0e00f 	mov	lr, pc
  56a49c:	e593f06c 	ldr	pc, [r3, #108]
  56a4a0:	e5943960 	ldr	r3, [r4, #2400]
  56a4a4:	e28d003c 	add	r0, sp, #60	; 0x3c
  56a4a8:	e1a01003 	mov	r1, r3
  56a4ac:	e5933000 	ldr	r3, [r3]
  56a4b0:	e1a0e00f 	mov	lr, pc
  56a4b4:	e593f06c 	ldr	pc, [r3, #108]
  56a4b8:	ed9d7a13 	flds	s14, [sp, #76]
  56a4bc:	eddd7a10 	flds	s15, [sp, #64]
  56a4c0:	ee777a67 	fsubs	s15, s14, s15
  56a4c4:	eddd6a12 	flds	s13, [sp, #72]
  56a4c8:	ed9d7a0f 	flds	s14, [sp, #60]
  56a4cc:	ee677aa7 	fmuls	s15, s15, s15
  56a4d0:	ee367ac7 	fsubs	s14, s13, s14
  56a4d4:	eddd6a14 	flds	s13, [sp, #80]
  56a4d8:	ee477a07 	fmacs	s15, s14, s14
  56a4dc:	ed9d7a11 	flds	s14, [sp, #68]
  56a4e0:	ee367ac7 	fsubs	s14, s13, s14
  56a4e4:	ee477a07 	fmacs	s15, s14, s14
  56a4e8:	ed9f7a5c 	flds	s14, [pc, #368]
  56a4ec:	eef47ac7 	fcmpes	s15, s14
  56a4f0:	eef1fa10 	fmstat
  56a4f4:	ca00003a 	bgt	56a5e4 <_ZN9Character14cutoffManeuverEv+0x1bc>
  56a4f8:	e5943960 	ldr	r3, [r4, #2400]
  56a4fc:	e28d0024 	add	r0, sp, #36	; 0x24
  56a500:	e1a01003 	mov	r1, r3
  56a504:	e5933000 	ldr	r3, [r3]
  56a508:	e1a0e00f 	mov	lr, pc
  56a50c:	e593f06c 	ldr	pc, [r3, #108]
  56a510:	e5943960 	ldr	r3, [r4, #2400]
  56a514:	e28d0018 	add	r0, sp, #24	; 0x18
  56a518:	e1a01003 	mov	r1, r3
  56a51c:	e5933000 	ldr	r3, [r3]
  56a520:	e1a0e00f 	mov	lr, pc
  56a524:	e593f078 	ldr	pc, [r3, #120]
  56a528:	eddf6a4d 	flds	s13, [pc, #308]
  56a52c:	eddd5a06 	flds	s11, [sp, #24]
  56a530:	ed9d6a09 	flds	s12, [sp, #36]
  56a534:	ee056aa6 	fmacs	s12, s11, s13
  56a538:	e5943000 	ldr	r3, [r4]
  56a53c:	eddd7a0a 	flds	s15, [sp, #40]
  56a540:	ed9d7a0b 	flds	s14, [sp, #44]
  56a544:	eddd5a08 	flds	s11, [sp, #32]
  56a548:	e28d000c 	add	r0, sp, #12	; 0xc
  56a54c:	e1a01004 	mov	r1, r4
  56a550:	ee057aa6 	fmacs	s14, s11, s13
  56a554:	ed8d6a15 	fsts	s12, [sp, #84]
  56a558:	ed9d6a07 	flds	s12, [sp, #28]
  56a55c:	ee467a26 	fmacs	s15, s12, s13
  56a560:	ed8d7a17 	fsts	s14, [sp, #92]
  56a564:	edcd7a16 	fsts	s15, [sp, #88]
  56a568:	e1a0e00f 	mov	lr, pc
  56a56c:	e593f06c 	ldr	pc, [r3, #108]
  56a570:	ed9d7a04 	flds	s14, [sp, #16]
  56a574:	eddd7a16 	flds	s15, [sp, #88]
  56a578:	ee777a67 	fsubs	s15, s14, s15
  56a57c:	eddd6a03 	flds	s13, [sp, #12]
  56a580:	ed9d7a15 	flds	s14, [sp, #84]
  56a584:	ee677aa7 	fmuls	s15, s15, s15
  56a588:	ee367ac7 	fsubs	s14, s13, s14
  56a58c:	eddd6a05 	flds	s13, [sp, #20]
  56a590:	ee477a07 	fmacs	s15, s14, s14
  56a594:	ed9d7a17 	flds	s14, [sp, #92]
  56a598:	ee367ac7 	fsubs	s14, s13, s14
  56a59c:	ee477a07 	fmacs	s15, s14, s14
  56a5a0:	ed9f7a30 	flds	s14, [pc, #192]
  56a5a4:	eef47ac7 	fcmpes	s15, s14
  56a5a8:	eef1fa10 	fmstat
  56a5ac:	9a000009 	bls	56a5d8 <_ZN9Character14cutoffManeuverEv+0x1b0>
  56a5b0:	e1a00004 	mov	r0, r4
  56a5b4:	e28d1054 	add	r1, sp, #84	; 0x54
  56a5b8:	e3a02064 	mov	r2, #100	; 0x64
  56a5bc:	e3a03001 	mov	r3, #1	; 0x1
  56a5c0:	e3a0c000 	mov	ip, #0	; 0x0
  56a5c4:	e58dc004 	str	ip, [sp, #4]
  56a5c8:	e58dc000 	str	ip, [sp]
  56a5cc:	eb001b48 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a5d0:	e28dd060 	add	sp, sp, #96	; 0x60
  56a5d4:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  56a5d8:	e1a00004 	mov	r0, r4
  56a5dc:	eb00a41d 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  56a5e0:	eafffffa 	b	56a5d0 <_ZN9Character14cutoffManeuverEv+0x1a8>
  56a5e4:	e5943960 	ldr	r3, [r4, #2400]
  56a5e8:	e28d0030 	add	r0, sp, #48	; 0x30
  56a5ec:	e1a01003 	mov	r1, r3
  56a5f0:	e5933000 	ldr	r3, [r3]
  56a5f4:	e1a0e00f 	mov	lr, pc
  56a5f8:	e593f06c 	ldr	pc, [r3, #108]
  56a5fc:	e1a00004 	mov	r0, r4
  56a600:	e28d1054 	add	r1, sp, #84	; 0x54
  56a604:	e3a02064 	mov	r2, #100	; 0x64
  56a608:	e3a03001 	mov	r3, #1	; 0x1
  56a60c:	eddd7a0c 	flds	s15, [sp, #48]
  56a610:	e3a0c000 	mov	ip, #0	; 0x0
  56a614:	edcd7a15 	fsts	s15, [sp, #84]
  56a618:	e58dc004 	str	ip, [sp, #4]
  56a61c:	eddd7a0d 	flds	s15, [sp, #52]
  56a620:	e58dc000 	str	ip, [sp]
  56a624:	edcd7a16 	fsts	s15, [sp, #88]
  56a628:	eddd7a0e 	flds	s15, [sp, #56]
  56a62c:	edcd7a17 	fsts	s15, [sp, #92]
  56a630:	eb001b2f 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a634:	eaffffe5 	b	56a5d0 <_ZN9Character14cutoffManeuverEv+0x1a8>
  56a638:	e1a00003 	mov	r0, r3
  56a63c:	e5933000 	ldr	r3, [r3]
  56a640:	e1a0e00f 	mov	lr, pc
  56a644:	e593f140 	ldr	pc, [r3, #320]
  56a648:	eaffff86 	b	56a468 <_ZN9Character14cutoffManeuverEv+0x40>
  56a64c:	e1a00004 	mov	r0, r4
  56a650:	e3a01007 	mov	r1, #7	; 0x7
  56a654:	eb00a3fd 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  56a658:	eaffffdc 	b	56a5d0 <_ZN9Character14cutoffManeuverEv+0x1a8>
  56a65c:	00000000 	.word	0x00000000
  56a660:	4a742400 	.word	0x4a742400
  56a664:	44160000 	.word	0x44160000
  56a668:	48742400 	.word	0x48742400
