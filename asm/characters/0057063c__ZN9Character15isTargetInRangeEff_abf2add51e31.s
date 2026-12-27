/* _ZN9Character15isTargetInRangeEff
 * Character::isTargetInRange(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30023
 * Address: 0x0057063c  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30023
 * Status: analysis listing
 */

0057063c <_ZN9Character15isTargetInRangeEff>:
  57063c:	e92d4010 	push	{r4, lr}
  570640:	ed2d8b02 	vstmdb	sp!, {d8}
  570644:	e5903960 	ldr	r3, [r0, #2400]
  570648:	ee081a10 	fmsr	s16, r1
  57064c:	e24dd030 	sub	sp, sp, #48	; 0x30
  570650:	e1a04000 	mov	r4, r0
  570654:	e3530000 	cmp	r3, #0	; 0x0
  570658:	ee082a90 	fmsr	s17, r2
  57065c:	0a00001c 	beq	5706d4 <_ZN9Character15isTargetInRangeEff+0x98>
  570660:	e1a01003 	mov	r1, r3
  570664:	e28d0018 	add	r0, sp, #24	; 0x18
  570668:	e5933000 	ldr	r3, [r3]
  57066c:	e1a0e00f 	mov	lr, pc
  570670:	e593f06c 	ldr	pc, [r3, #108]
  570674:	e5943000 	ldr	r3, [r4]
  570678:	e28d000c 	add	r0, sp, #12	; 0xc
  57067c:	e1a01004 	mov	r1, r4
  570680:	e1a0e00f 	mov	lr, pc
  570684:	e593f06c 	ldr	pc, [r3, #108]
  570688:	eddd7a04 	flds	s15, [sp, #16]
  57068c:	ed9d7a07 	flds	s14, [sp, #28]
  570690:	ee377a67 	fsubs	s14, s14, s15
  570694:	eddd6a06 	flds	s13, [sp, #24]
  570698:	ee677a07 	fmuls	s15, s14, s14
  57069c:	ed8d7a0a 	fsts	s14, [sp, #40]
  5706a0:	ed9d7a03 	flds	s14, [sp, #12]
  5706a4:	ee367ac7 	fsubs	s14, s13, s14
  5706a8:	eddd6a08 	flds	s13, [sp, #32]
  5706ac:	ee477a07 	fmacs	s15, s14, s14
  5706b0:	ed8d7a09 	fsts	s14, [sp, #36]
  5706b4:	ed9d7a05 	flds	s14, [sp, #20]
  5706b8:	ee367ac7 	fsubs	s14, s13, s14
  5706bc:	ee477a07 	fmacs	s15, s14, s14
  5706c0:	ed8d7a0b 	fsts	s14, [sp, #44]
  5706c4:	eef17ae7 	fsqrts	s15, s15
  5706c8:	eeb48ae7 	fcmpes	s16, s15
  5706cc:	eef1fa10 	fmstat
  5706d0:	aa000003 	bge	5706e4 <_ZN9Character15isTargetInRangeEff+0xa8>
  5706d4:	e3a00000 	mov	r0, #0	; 0x0
  5706d8:	e28dd030 	add	sp, sp, #48	; 0x30
  5706dc:	ecbd8b02 	vldmia	sp!, {d8}
  5706e0:	e8bd8010 	pop	{r4, pc}
  5706e4:	e28d0024 	add	r0, sp, #36	; 0x24
  5706e8:	ebfa103a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5706ec:	e1a01004 	mov	r1, r4
  5706f0:	e5943000 	ldr	r3, [r4]
  5706f4:	e1a0000d 	mov	r0, sp
  5706f8:	e1a0e00f 	mov	lr, pc
  5706fc:	e593f078 	ldr	pc, [r3, #120]
  570700:	ed9d6a0a 	flds	s12, [sp, #40]
  570704:	eddd7a01 	flds	s15, [sp, #4]
  570708:	ee667a27 	fmuls	s15, s12, s15
  57070c:	eddd5a09 	flds	s11, [sp, #36]
  570710:	ed9d6a00 	flds	s12, [sp]
  570714:	ed9d7a0b 	flds	s14, [sp, #44]
  570718:	ed8d7a02 	fsts	s14, [sp, #8]
  57071c:	ee457a86 	fmacs	s15, s11, s12
  570720:	ee477a07 	fmacs	s15, s14, s14
  570724:	eef76a00 	fconsts	s13, #112
  570728:	eef47ae6 	fcmpes	s15, s13
  57072c:	eef1fa10 	fmstat
  570730:	cef07a66 	fcpysgt	s15, s13
  570734:	ca000003 	bgt	570748 <_ZN9Character15isTargetInRangeEff+0x10c>
  570738:	eebf7a00 	fconsts	s14, #240
  57073c:	eef47a47 	fcmps	s15, s14
  570740:	eef1fa10 	fmstat
  570744:	4ef07a47 	fcpysmi	s15, s14
  570748:	ee170a90 	fmrs	r0, s15
  57074c:	ebf800e0 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  570750:	eddf7a0a 	flds	s15, [pc, #40]
  570754:	ee070a10 	fmsr	s14, r0
  570758:	ee677a27 	fmuls	s15, s14, s15
  57075c:	eef47ae8 	fcmpes	s15, s17
  570760:	eef1fa10 	fmstat
  570764:	5affffda 	bpl	5706d4 <_ZN9Character15isTargetInRangeEff+0x98>
  570768:	eef18a68 	fnegs	s17, s17
  57076c:	eef48ae7 	fcmpes	s17, s15
  570770:	eef1fa10 	fmstat
  570774:	53a00000 	movpl	r0, #0	; 0x0
  570778:	43a00001 	movmi	r0, #1	; 0x1
  57077c:	eaffffd5 	b	5706d8 <_ZN9Character15isTargetInRangeEff+0x9c>
  570780:	42652ee0 	.word	0x42652ee0
