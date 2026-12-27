/* _ZN9Character13updateCatchUpEf
 * Character::updateCatchUp(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1953
 * Address: 0x0059337c  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1953
 * Status: analysis listing
 */

0059337c <_ZN9Character13updateCatchUpEf>:
  59337c:	e92d4010 	push	{r4, lr}
  593380:	eddf7a6f 	flds	s15, [pc, #444]
  593384:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  593388:	e1a04000 	mov	r4, r0
  59338c:	e24dd028 	sub	sp, sp, #40	; 0x28
  593390:	edcd7a09 	fsts	s15, [sp, #36]
  593394:	e5900914 	ldr	r0, [r0, #2324]
  593398:	ee091a90 	fmsr	s19, r1
  59339c:	edcd7a07 	fsts	s15, [sp, #28]
  5933a0:	edcd7a08 	fsts	s15, [sp, #32]
  5933a4:	e3500000 	cmp	r0, #0	; 0x0
  5933a8:	0a000004 	beq	5933c0 <_ZN9Character13updateCatchUpEf+0x44>
  5933ac:	e5941924 	ldr	r1, [r4, #2340]
  5933b0:	e28d201c 	add	r2, sp, #28	; 0x1c
  5933b4:	ebfc6ebc 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  5933b8:	e3500000 	cmp	r0, #0	; 0x0
  5933bc:	1a000004 	bne	5933d4 <_ZN9Character13updateCatchUpEf+0x58>
  5933c0:	eeff9a00 	fconsts	s19, #240
  5933c4:	ee190a90 	fmrs	r0, s19
  5933c8:	e28dd028 	add	sp, sp, #40	; 0x28
  5933cc:	ecbd8b08 	vldmia	sp!, {d8-d11}
  5933d0:	e8bd8010 	pop	{r4, pc}
  5933d4:	e28d0010 	add	r0, sp, #16	; 0x10
  5933d8:	e1a01004 	mov	r1, r4
  5933dc:	e5943000 	ldr	r3, [r4]
  5933e0:	e1a0e00f 	mov	lr, pc
  5933e4:	e593f06c 	ldr	pc, [r3, #108]
  5933e8:	eddd7a05 	flds	s15, [sp, #20]
  5933ec:	eddd8a08 	flds	s17, [sp, #32]
  5933f0:	ee788ae7 	fsubs	s17, s17, s15
  5933f4:	e5943698 	ldr	r3, [r4, #1688]
  5933f8:	e28d0004 	add	r0, sp, #4	; 0x4
  5933fc:	eddd7a04 	flds	s15, [sp, #16]
  593400:	ed9d9a07 	flds	s18, [sp, #28]
  593404:	e1a01003 	mov	r1, r3
  593408:	ed9d8a09 	flds	s16, [sp, #36]
  59340c:	e5933000 	ldr	r3, [r3]
  593410:	ee399a67 	fsubs	s18, s18, s15
  593414:	eddd7a06 	flds	s15, [sp, #24]
  593418:	ee388a67 	fsubs	s16, s16, s15
  59341c:	e1a0e00f 	mov	lr, pc
  593420:	e593f06c 	ldr	pc, [r3, #108]
  593424:	eddd5a04 	flds	s11, [sp, #16]
  593428:	ed9d5a05 	flds	s10, [sp, #20]
  59342c:	eddd4a06 	flds	s9, [sp, #24]
  593430:	ed9daa01 	flds	s20, [sp, #4]
  593434:	edddaa02 	flds	s21, [sp, #8]
  593438:	ed9dba03 	flds	s22, [sp, #12]
  59343c:	ee287aa8 	fmuls	s14, s17, s17
  593440:	ee097a09 	fmacs	s14, s18, s18
  593444:	ee087a08 	fmacs	s14, s16, s16
  593448:	eeb57a40 	fcmpzs	s14
  59344c:	ee3aaa65 	fsubs	s20, s20, s11
  593450:	eef1fa10 	fmstat
  593454:	ee7aaac5 	fsubs	s21, s21, s10
  593458:	ee3bba64 	fsubs	s22, s22, s9
  59345c:	1a000028 	bne	593504 <_ZN9Character13updateCatchUpEf+0x188>
  593460:	ee6a7aa8 	fmuls	s15, s21, s17
  593464:	e59436a4 	ldr	r3, [r4, #1700]
  593468:	ee063a10 	fmsr	s12, r3
  59346c:	e59436a0 	ldr	r3, [r4, #1696]
  593470:	ee043a10 	fmsr	s8, r3
  593474:	ee4a7a09 	fmacs	s15, s20, s18
  593478:	ee4b7a08 	fmacs	s15, s22, s16
  59347c:	eeb07a45 	fcpys	s14, s10
  593480:	ee077aa8 	fmacs	s14, s15, s17
  593484:	eef06a65 	fcpys	s13, s11
  593488:	ee476a89 	fmacs	s13, s15, s18
  59348c:	eeb86ac6 	fsitos	s12, s12
  593490:	ee067a28 	fmacs	s14, s12, s17
  593494:	eef03a64 	fcpys	s7, s9
  593498:	ee473a88 	fmacs	s7, s15, s16
  59349c:	ee466a09 	fmacs	s13, s12, s18
  5934a0:	ee357a47 	fsubs	s14, s10, s14
  5934a4:	eef07a63 	fcpys	s15, s7
  5934a8:	ee277a28 	fmuls	s14, s14, s17
  5934ac:	ee467a08 	fmacs	s15, s12, s16
  5934b0:	ee756ae6 	fsubs	s13, s11, s13
  5934b4:	ee067a89 	fmacs	s14, s13, s18
  5934b8:	ee747ae7 	fsubs	s15, s9, s15
  5934bc:	ee077a88 	fmacs	s14, s15, s16
  5934c0:	eef87ac4 	fsitos	s15, s8
  5934c4:	eec77a27 	fdivs	s15, s14, s15
  5934c8:	eeb77a00 	fconsts	s14, #112
  5934cc:	eef47ac7 	fcmpes	s15, s14
  5934d0:	eef1fa10 	fmstat
  5934d4:	cebf7a00 	fconstsgt	s14, #240
  5934d8:	ca000003 	bgt	5934ec <_ZN9Character13updateCatchUpEf+0x170>
  5934dc:	eeff6a00 	fconsts	s13, #240
  5934e0:	eef47ae6 	fcmpes	s15, s13
  5934e4:	eef1fa10 	fmstat
  5934e8:	5eb17a67 	fnegspl	s14, s15
  5934ec:	e2844e69 	add	r4, r4, #1680	; 0x690
  5934f0:	e284400c 	add	r4, r4, #12	; 0xc
  5934f4:	edd46a00 	flds	s13, [r4]
  5934f8:	ee677a26 	fmuls	s15, s14, s13
  5934fc:	ee479aa9 	fmacs	s19, s15, s19
  593500:	eaffffaf 	b	5933c4 <_ZN9Character13updateCatchUpEf+0x48>
  593504:	eef17ac7 	fsqrts	s15, s14
  593508:	eef47a67 	fcmps	s15, s15
  59350c:	eef1fa10 	fmstat
  593510:	0a000005 	beq	59352c <_ZN9Character13updateCatchUpEf+0x1b0>
  593514:	ee170a10 	fmrs	r0, s14
  593518:	ebf774c2 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  59351c:	eddd5a04 	flds	s11, [sp, #16]
  593520:	ed9d5a05 	flds	s10, [sp, #20]
  593524:	eddd4a06 	flds	s9, [sp, #24]
  593528:	ee070a90 	fmsr	s15, r0
  59352c:	eeb77a00 	fconsts	s14, #112
  593530:	eec77a27 	fdivs	s15, s14, s15
  593534:	ee288a27 	fmuls	s16, s16, s15
  593538:	ee299a27 	fmuls	s18, s18, s15
  59353c:	ee688aa7 	fmuls	s17, s17, s15
  593540:	eaffffc6 	b	593460 <_ZN9Character13updateCatchUpEf+0xe4>
  593544:	00000000 	.word	0x00000000
