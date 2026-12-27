/* _ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi
 * SpawnZone::GetMovingCarPos(SpawnPointInfo const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29768
 * Address: 0x004c4474  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29768
 * Status: analysis listing
 */

004c4474 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi>:
  4c4474:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c4478:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4c447c:	e1a04000 	mov	r4, r0
  4c4480:	edd27a01 	flds	s15, [r2, #4]
  4c4484:	edc07a00 	fsts	s15, [r0]
  4c4488:	edd27a02 	flds	s15, [r2, #8]
  4c448c:	edc07a01 	fsts	s15, [r0, #4]
  4c4490:	edd27a03 	flds	s15, [r2, #12]
  4c4494:	edc07a02 	fsts	s15, [r0, #8]
  4c4498:	e59f0340 	ldr	r0, [pc, #832]	; 4c47e0 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x36c>
  4c449c:	e5922024 	ldr	r2, [r2, #36]
  4c44a0:	e1a06003 	mov	r6, r3
  4c44a4:	e79f5000 	ldr	r5, [pc, r0]
  4c44a8:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4c44ac:	e7e2c852 	ubfx	ip, r2, #16, #3
  4c44b0:	e1a039a2 	lsr	r3, r2, #19
  4c44b4:	e595000c 	ldr	r0, [r5, #12]
  4c44b8:	e58d20c4 	str	r2, [sp, #196]
  4c44bc:	e0833183 	add	r3, r3, r3, lsl #3
  4c44c0:	e7d03103 	ldrb	r3, [r0, r3, lsl #2]
  4c44c4:	e15c0003 	cmp	ip, r3
  4c44c8:	0a000003 	beq	4c44dc <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x68>
  4c44cc:	e1a00004 	mov	r0, r4
  4c44d0:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4c44d4:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4c44d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c44dc:	e28d30c8 	add	r3, sp, #200	; 0xc8
  4c44e0:	e1a00001 	mov	r0, r1
  4c44e4:	eeb79a00 	fconsts	s18, #112
  4c44e8:	e5232008 	str	r2, [r3, #-8]!
  4c44ec:	e1a01003 	mov	r1, r3
  4c44f0:	eb000737 	bl	4c61d4 <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID>
  4c44f4:	ee056a90 	fmsr	s11, r6
  4c44f8:	eef87ae5 	fsitos	s15, s11
  4c44fc:	ee777aa7 	fadds	s15, s15, s15
  4c4500:	ee377ac9 	fsubs	s14, s15, s18
  4c4504:	ee060a90 	fmsr	s13, r0
  4c4508:	eef87ae6 	fsitos	s15, s13
  4c450c:	ee777aa7 	fadds	s15, s15, s15
  4c4510:	ee878a27 	fdivs	s16, s14, s15
  4c4514:	ebfab3f3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c4518:	e1dd2cb6 	ldrh	r2, [sp, #198]
  4c451c:	e5dd30c6 	ldrb	r3, [sp, #198]
  4c4520:	e595500c 	ldr	r5, [r5, #12]
  4c4524:	e1a021a2 	lsr	r2, r2, #3
  4c4528:	e2033007 	and	r3, r3, #7	; 0x7
  4c452c:	e1ddccb4 	ldrh	ip, [sp, #196]
  4c4530:	e0822182 	add	r2, r2, r2, lsl #3
  4c4534:	e1a01283 	lsl	r1, r3, #5
  4c4538:	e0852102 	add	r2, r5, r2, lsl #2
  4c453c:	e0411103 	sub	r1, r1, r3, lsl #2
  4c4540:	e1a030ac 	lsr	r3, ip, #1
  4c4544:	e5922008 	ldr	r2, [r2, #8]
  4c4548:	e7922001 	ldr	r2, [r2, r1]
  4c454c:	e0823283 	add	r3, r2, r3, lsl #5
  4c4550:	e5d35012 	ldrb	r5, [r3, #18]
  4c4554:	e7e16155 	ubfx	r6, r5, #2, #2
  4c4558:	e2055003 	and	r5, r5, #3	; 0x3
  4c455c:	e3560000 	cmp	r6, #0	; 0x0
  4c4560:	ee070a90 	fmsr	s15, r0
  4c4564:	eeb87ae7 	fsitos	s14, s15
  4c4568:	eddf7a9a 	flds	s15, [pc, #616]
  4c456c:	ee678a27 	fmuls	s17, s14, s15
  4c4570:	1a00005e 	bne	4c46f0 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x27c>
  4c4574:	e3550000 	cmp	r5, #0	; 0x0
  4c4578:	0affffd3 	beq	4c44cc <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x58>
  4c457c:	e3056556 	movw	r6, #21846	; 0x5556
  4c4580:	e2453001 	sub	r3, r5, #1	; 0x1
  4c4584:	e3456555 	movt	r6, #21845	; 0x5555
  4c4588:	e28d80c4 	add	r8, sp, #196	; 0xc4
  4c458c:	e28d006c 	add	r0, sp, #108	; 0x6c
  4c4590:	e1a01008 	mov	r1, r8
  4c4594:	e0c2c396 	smull	ip, r2, r6, r3
  4c4598:	eddf7a8f 	flds	s15, [pc, #572]
  4c459c:	edcd7a20 	fsts	s15, [sp, #128]
  4c45a0:	edcd7a24 	fsts	s15, [sp, #144]
  4c45a4:	e28dc030 	add	ip, sp, #48	; 0x30
  4c45a8:	edcd7a25 	fsts	s15, [sp, #148]
  4c45ac:	edcd7a26 	fsts	s15, [sp, #152]
  4c45b0:	edcd7a21 	fsts	s15, [sp, #132]
  4c45b4:	e58dc000 	str	ip, [sp]
  4c45b8:	edcd7a22 	fsts	s15, [sp, #136]
  4c45bc:	edcd7a23 	fsts	s15, [sp, #140]
  4c45c0:	edcd7a1e 	fsts	s15, [sp, #120]
  4c45c4:	edcd7a1f 	fsts	s15, [sp, #124]
  4c45c8:	ee399a48 	fsubs	s18, s18, s16
  4c45cc:	e0422fc3 	sub	r2, r2, r3, asr #31
  4c45d0:	e28d7084 	add	r7, sp, #132	; 0x84
  4c45d4:	e28da048 	add	sl, sp, #72	; 0x48
  4c45d8:	e28d903c 	add	r9, sp, #60	; 0x3c
  4c45dc:	e0822082 	add	r2, r2, r2, lsl #1
  4c45e0:	e28db024 	add	fp, sp, #36	; 0x24
  4c45e4:	e0622003 	rsb	r2, r2, r3
  4c45e8:	ebfb6e49 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c45ec:	e0c32596 	smull	r2, r3, r6, r5
  4c45f0:	eddd7a1b 	flds	s15, [sp, #108]
  4c45f4:	edcd7a24 	fsts	s15, [sp, #144]
  4c45f8:	e28d0060 	add	r0, sp, #96	; 0x60
  4c45fc:	eddd7a1c 	flds	s15, [sp, #112]
  4c4600:	e1a01008 	mov	r1, r8
  4c4604:	e28dc018 	add	ip, sp, #24	; 0x18
  4c4608:	edcd7a25 	fsts	s15, [sp, #148]
  4c460c:	e58dc004 	str	ip, [sp, #4]
  4c4610:	eddd7a1d 	flds	s15, [sp, #116]
  4c4614:	edcd7a26 	fsts	s15, [sp, #152]
  4c4618:	e1a02083 	lsl	r2, r3, #1
  4c461c:	e0822003 	add	r2, r2, r3
  4c4620:	e0622005 	rsb	r2, r2, r5
  4c4624:	e2855001 	add	r5, r5, #1	; 0x1
  4c4628:	ebfb6e39 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c462c:	e1a01008 	mov	r1, r8
  4c4630:	e0c62596 	smull	r2, r6, r6, r5
  4c4634:	eddd7a18 	flds	s15, [sp, #96]
  4c4638:	edcd7a21 	fsts	s15, [sp, #132]
  4c463c:	eddd7a19 	flds	s15, [sp, #100]
  4c4640:	e28d0054 	add	r0, sp, #84	; 0x54
  4c4644:	edcd7a22 	fsts	s15, [sp, #136]
  4c4648:	eddd7a1a 	flds	s15, [sp, #104]
  4c464c:	edcd7a23 	fsts	s15, [sp, #140]
  4c4650:	e0866086 	add	r6, r6, r6, lsl #1
  4c4654:	e0662005 	rsb	r2, r6, r5
  4c4658:	ebfb6e2d 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c465c:	e1a0000a 	mov	r0, sl
  4c4660:	e28d1078 	add	r1, sp, #120	; 0x78
  4c4664:	e1a02007 	mov	r2, r7
  4c4668:	eddd7a15 	flds	s15, [sp, #84]
  4c466c:	edcd7a1e 	fsts	s15, [sp, #120]
  4c4670:	eddd7a16 	flds	s15, [sp, #88]
  4c4674:	edcd7a1f 	fsts	s15, [sp, #124]
  4c4678:	eddd7a17 	flds	s15, [sp, #92]
  4c467c:	edcd7a20 	fsts	s15, [sp, #128]
  4c4680:	ebfcc07a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4c4684:	ee695a28 	fmuls	s11, s18, s17
  4c4688:	e1a0100a 	mov	r1, sl
  4c468c:	e1a00009 	mov	r0, r9
  4c4690:	ee152a90 	fmrs	r2, s11
  4c4694:	ebfcc068 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  4c4698:	e1a02009 	mov	r2, r9
  4c469c:	e59d0000 	ldr	r0, [sp]
  4c46a0:	e1a01007 	mov	r1, r7
  4c46a4:	ebfcc03b 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  4c46a8:	e1a02007 	mov	r2, r7
  4c46ac:	e1a0000b 	mov	r0, fp
  4c46b0:	e28d1090 	add	r1, sp, #144	; 0x90
  4c46b4:	ebfcc06d 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4c46b8:	e1a0100b 	mov	r1, fp
  4c46bc:	ee182a10 	fmrs	r2, s16
  4c46c0:	e59d0004 	ldr	r0, [sp, #4]
  4c46c4:	ebfcc05c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  4c46c8:	e89d0006 	ldm	sp, {r1, r2}
  4c46cc:	e28d000c 	add	r0, sp, #12	; 0xc
  4c46d0:	ebfcc030 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  4c46d4:	eddd7a03 	flds	s15, [sp, #12]
  4c46d8:	edc47a00 	fsts	s15, [r4]
  4c46dc:	eddd7a04 	flds	s15, [sp, #16]
  4c46e0:	edc47a01 	fsts	s15, [r4, #4]
  4c46e4:	eddd7a05 	flds	s15, [sp, #20]
  4c46e8:	edc47a02 	fsts	s15, [r4, #8]
  4c46ec:	eaffff76 	b	4c44cc <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x58>
  4c46f0:	e3055556 	movw	r5, #21846	; 0x5556
  4c46f4:	e2467001 	sub	r7, r6, #1	; 0x1
  4c46f8:	e3455555 	movt	r5, #21845	; 0x5555
  4c46fc:	e28d80c4 	add	r8, sp, #196	; 0xc4
  4c4700:	e28d00b4 	add	r0, sp, #180	; 0xb4
  4c4704:	e1a01008 	mov	r1, r8
  4c4708:	e0c32695 	smull	r2, r3, r5, r6
  4c470c:	e1a02083 	lsl	r2, r3, #1
  4c4710:	e0823003 	add	r3, r2, r3
  4c4714:	e0632006 	rsb	r2, r3, r6
  4c4718:	e2866001 	add	r6, r6, #1	; 0x1
  4c471c:	ebfb6dfc 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c4720:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4c4724:	e0c23695 	smull	r3, r2, r5, r6
  4c4728:	ed9dba2d 	flds	s22, [sp, #180]
  4c472c:	edddba2e 	flds	s23, [sp, #184]
  4c4730:	ed9dca2f 	flds	s24, [sp, #188]
  4c4734:	e1a01008 	mov	r1, r8
  4c4738:	e0c5c795 	smull	ip, r5, r5, r7
  4c473c:	e0822082 	add	r2, r2, r2, lsl #1
  4c4740:	e0622006 	rsb	r2, r2, r6
  4c4744:	ebfb6df2 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c4748:	e1a01008 	mov	r1, r8
  4c474c:	e0455fc7 	sub	r5, r5, r7, asr #31
  4c4750:	e28d009c 	add	r0, sp, #156	; 0x9c
  4c4754:	eddd9a2a 	flds	s19, [sp, #168]
  4c4758:	ed9daa2b 	flds	s20, [sp, #172]
  4c475c:	e0855085 	add	r5, r5, r5, lsl #1
  4c4760:	edddaa2c 	flds	s21, [sp, #176]
  4c4764:	e0652007 	rsb	r2, r5, r7
  4c4768:	ebfb6de9 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  4c476c:	ee286a88 	fmuls	s12, s17, s16
  4c4770:	eddd6a29 	flds	s13, [sp, #164]
  4c4774:	ed9d7a27 	flds	s14, [sp, #156]
  4c4778:	eddd7a28 	flds	s15, [sp, #160]
  4c477c:	ee766aea 	fsubs	s13, s13, s21
  4c4780:	eef05a6a 	fcpys	s11, s21
  4c4784:	ee465a26 	fmacs	s11, s12, s13
  4c4788:	ee377a69 	fsubs	s14, s14, s19
  4c478c:	eef06a65 	fcpys	s13, s11
  4c4790:	eef05a69 	fcpys	s11, s19
  4c4794:	ee465a07 	fmacs	s11, s12, s14
  4c4798:	ee777aca 	fsubs	s15, s15, s20
  4c479c:	eeb07a65 	fcpys	s14, s11
  4c47a0:	eef05a4a 	fcpys	s11, s20
  4c47a4:	ee465a27 	fmacs	s11, s12, s15
  4c47a8:	ee398a48 	fsubs	s16, s18, s16
  4c47ac:	ee7b9a69 	fsubs	s19, s22, s19
  4c47b0:	ee3baaca 	fsubs	s20, s23, s20
  4c47b4:	ee7caa6a 	fsubs	s21, s24, s21
  4c47b8:	eef07a65 	fcpys	s15, s11
  4c47bc:	ee486a2a 	fmacs	s13, s16, s21
  4c47c0:	ee087a29 	fmacs	s14, s16, s19
  4c47c4:	edc46a02 	fsts	s13, [r4, #8]
  4c47c8:	ee487a0a 	fmacs	s15, s16, s20
  4c47cc:	ed847a00 	fsts	s14, [r4]
  4c47d0:	edc47a01 	fsts	s15, [r4, #4]
  4c47d4:	eaffff3c 	b	4c44cc <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi+0x58>
  4c47d8:	30000000 	.word	0x30000000
  4c47dc:	00000000 	.word	0x00000000
  4c47e0:	009c5680 	.word	0x009c5680
