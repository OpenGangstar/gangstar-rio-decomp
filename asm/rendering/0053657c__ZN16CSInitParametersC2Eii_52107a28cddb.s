/* _ZN16CSInitParametersC2Eii
 * CSInitParameters::CSInitParameters(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8487
 * Address: 0x0053657c  Size: 0x28c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CSInitParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8487
 * Status: analysis listing
 */

0053657c <_ZN16CSInitParametersC2Eii>:
  53657c:	eeb77a00 	fconsts	s14, #112
  536580:	eddf7a95 	flds	s15, [pc, #596]
  536584:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  536588:	ed2d8b02 	vstmdb	sp!, {d8}
  53658c:	e59f326c 	ldr	r3, [pc, #620]	; 536800 <_ZN16CSInitParametersC2Eii+0x284>
  536590:	e1a08002 	mov	r8, r2
  536594:	e59f2268 	ldr	r2, [pc, #616]	; 536804 <_ZN16CSInitParametersC2Eii+0x288>
  536598:	e08f3003 	add	r3, pc, r3
  53659c:	e1a04000 	mov	r4, r0
  5365a0:	e3a00000 	mov	r0, #0	; 0x0
  5365a4:	e284cf7a 	add	ip, r4, #488	; 0x1e8
  5365a8:	e793e002 	ldr	lr, [r3, r2]
  5365ac:	e1a05000 	mov	r5, r0
  5365b0:	e2842058 	add	r2, r4, #88	; 0x58
  5365b4:	e3e06000 	mvn	r6, #0	; 0x0
  5365b8:	e28ee008 	add	lr, lr, #8	; 0x8
  5365bc:	e3e07000 	mvn	r7, #0	; 0x0
  5365c0:	edc47a07 	fsts	s15, [r4, #28]
  5365c4:	edc47a01 	fsts	s15, [r4, #4]
  5365c8:	eddf7a84 	flds	s15, [pc, #528]
  5365cc:	e5840000 	str	r0, [r4]
  5365d0:	edc47a05 	fsts	s15, [r4, #20]
  5365d4:	edc47a04 	fsts	s15, [r4, #16]
  5365d8:	ed847a03 	fsts	s14, [r4, #12]
  5365dc:	eddf7a80 	flds	s15, [pc, #512]
  5365e0:	ed847a02 	fsts	s14, [r4, #8]
  5365e4:	edc47a06 	fsts	s15, [r4, #24]
  5365e8:	e1c260f8 	strd	r6, [r2, #8]
  5365ec:	e5825010 	str	r5, [r2, #16]
  5365f0:	e5825014 	str	r5, [r2, #20]
  5365f4:	e5825018 	str	r5, [r2, #24]
  5365f8:	e582501c 	str	r5, [r2, #28]
  5365fc:	e5825020 	str	r5, [r2, #32]
  536600:	e482e028 	str	lr, [r2], #40
  536604:	e152000c 	cmp	r2, ip
  536608:	1afffff6 	bne	5365e8 <_ZN16CSInitParametersC2Eii+0x6c>
  53660c:	e1a0300e 	mov	r3, lr
  536610:	e1a02007 	mov	r2, r7
  536614:	e2840f82 	add	r0, r4, #520	; 0x208
  536618:	e284efe6 	add	lr, r4, #920	; 0x398
  53661c:	e1a0c006 	mov	ip, r6
  536620:	e580c008 	str	ip, [r0, #8]
  536624:	e580200c 	str	r2, [r0, #12]
  536628:	e5805010 	str	r5, [r0, #16]
  53662c:	e5805014 	str	r5, [r0, #20]
  536630:	e5805018 	str	r5, [r0, #24]
  536634:	e580501c 	str	r5, [r0, #28]
  536638:	e5805020 	str	r5, [r0, #32]
  53663c:	e4803028 	str	r3, [r0], #40
  536640:	e150000e 	cmp	r0, lr
  536644:	1afffff5 	bne	536620 <_ZN16CSInitParametersC2Eii+0xa4>
  536648:	eeb77a00 	fconsts	s14, #112
  53664c:	e300e438 	movw	lr, #1080	; 0x438
  536650:	e3a06d0f 	mov	r6, #960	; 0x3c0
  536654:	e3000408 	movw	r0, #1032	; 0x408
  536658:	e084a00e 	add	sl, r4, lr
  53665c:	e084b006 	add	fp, r4, r6
  536660:	e0849000 	add	r9, r4, r0
  536664:	e28bb004 	add	fp, fp, #4	; 0x4
  536668:	e2899004 	add	r9, r9, #4	; 0x4
  53666c:	e28aa004 	add	sl, sl, #4	; 0x4
  536670:	e784c006 	str	ip, [r4, r6]
  536674:	eddf6a5b 	flds	s13, [pc, #364]
  536678:	e58b2000 	str	r2, [fp]
  53667c:	e1a07101 	lsl	r7, r1, #2
  536680:	e58433b8 	str	r3, [r4, #952]
  536684:	eddf7a55 	flds	s15, [pc, #340]
  536688:	e784c000 	str	ip, [r4, r0]
  53668c:	e1a00007 	mov	r0, r7
  536690:	e58453c8 	str	r5, [r4, #968]
  536694:	e1a06108 	lsl	r6, r8, #2
  536698:	e58453cc 	str	r5, [r4, #972]
  53669c:	ed9f8a52 	flds	s16, [pc, #328]
  5366a0:	e58453d0 	str	r5, [r4, #976]
  5366a4:	eddf8a51 	flds	s17, [pc, #324]
  5366a8:	e58453d4 	str	r5, [r4, #980]
  5366ac:	e58453d8 	str	r5, [r4, #984]
  5366b0:	e5892000 	str	r2, [r9]
  5366b4:	e784c00e 	str	ip, [r4, lr]
  5366b8:	e5843400 	str	r3, [r4, #1024]
  5366bc:	e5845410 	str	r5, [r4, #1040]
  5366c0:	e5845414 	str	r5, [r4, #1044]
  5366c4:	e5845418 	str	r5, [r4, #1048]
  5366c8:	e584541c 	str	r5, [r4, #1052]
  5366cc:	e5845420 	str	r5, [r4, #1056]
  5366d0:	e58a2000 	str	r2, [sl]
  5366d4:	edc46a10 	fsts	s13, [r4, #64]
  5366d8:	ed847a03 	fsts	s14, [r4, #12]
  5366dc:	ed847a02 	fsts	s14, [r4, #8]
  5366e0:	eef66a00 	fconsts	s13, #96
  5366e4:	e5843430 	str	r3, [r4, #1072]
  5366e8:	e5845440 	str	r5, [r4, #1088]
  5366ec:	e3a03014 	mov	r3, #20	; 0x14
  5366f0:	e5845444 	str	r5, [r4, #1092]
  5366f4:	e5843034 	str	r3, [r4, #52]
  5366f8:	e3a03001 	mov	r3, #1	; 0x1
  5366fc:	e5845448 	str	r5, [r4, #1096]
  536700:	e5843000 	str	r3, [r4]
  536704:	e3a03064 	mov	r3, #100	; 0x64
  536708:	e584544c 	str	r5, [r4, #1100]
  53670c:	e5845450 	str	r5, [r4, #1104]
  536710:	e5845030 	str	r5, [r4, #48]
  536714:	eeb17a04 	fconsts	s14, #20
  536718:	edc46a0e 	fsts	s13, [r4, #56]
  53671c:	eddf6a2e 	flds	s13, [pc, #184]
  536720:	edc46a01 	fsts	s13, [r4, #4]
  536724:	ed847a0f 	fsts	s14, [r4, #60]
  536728:	edc47a04 	fsts	s15, [r4, #16]
  53672c:	e5841050 	str	r1, [r4, #80]
  536730:	edc47a05 	fsts	s15, [r4, #20]
  536734:	e5843020 	str	r3, [r4, #32]
  536738:	eddf7a29 	flds	s15, [pc, #164]
  53673c:	e3a03032 	mov	r3, #50	; 0x32
  536740:	edc47a06 	fsts	s15, [r4, #24]
  536744:	e5843024 	str	r3, [r4, #36]
  536748:	ebf957a0 	bl	38c5d0 <_Z8VoxAllocj>
  53674c:	e58401ec 	str	r0, [r4, #492]
  536750:	e1a00007 	mov	r0, r7
  536754:	ebf9579d 	bl	38c5d0 <_Z8VoxAllocj>
  536758:	e58401f0 	str	r0, [r4, #496]
  53675c:	e1a00007 	mov	r0, r7
  536760:	ebf9579a 	bl	38c5d0 <_Z8VoxAllocj>
  536764:	ed848a7e 	fsts	s16, [r4, #504]
  536768:	edc48a7f 	fsts	s17, [r4, #508]
  53676c:	e5848200 	str	r8, [r4, #512]
  536770:	e58401f4 	str	r0, [r4, #500]
  536774:	e1a00006 	mov	r0, r6
  536778:	ebf95794 	bl	38c5d0 <_Z8VoxAllocj>
  53677c:	e584039c 	str	r0, [r4, #924]
  536780:	e1a00006 	mov	r0, r6
  536784:	ebf95791 	bl	38c5d0 <_Z8VoxAllocj>
  536788:	e58403a0 	str	r0, [r4, #928]
  53678c:	e1a00006 	mov	r0, r6
  536790:	ebf9578e 	bl	38c5d0 <_Z8VoxAllocj>
  536794:	eddf7a16 	flds	s15, [pc, #88]
  536798:	ed848aea 	fsts	s16, [r4, #936]
  53679c:	edc47afd 	fsts	s15, [r4, #1012]
  5367a0:	edc48aeb 	fsts	s17, [r4, #940]
  5367a4:	eddf7a13 	flds	s15, [pc, #76]
  5367a8:	e5c45464 	strb	r5, [r4, #1124]
  5367ac:	edc47afe 	fsts	s15, [r4, #1016]
  5367b0:	e5c453b1 	strb	r5, [r4, #945]
  5367b4:	eddf7a10 	flds	s15, [pc, #64]
  5367b8:	e5c453fc 	strb	r5, [r4, #1020]
  5367bc:	ee173a90 	fmrs	r3, s15
  5367c0:	e5c4542c 	strb	r5, [r4, #1068]
  5367c4:	e5c4545c 	strb	r5, [r4, #1116]
  5367c8:	e5843460 	str	r3, [r4, #1120]
  5367cc:	e58403a4 	str	r0, [r4, #932]
  5367d0:	e1a00004 	mov	r0, r4
  5367d4:	ecbd8b02 	vldmia	sp!, {d8}
  5367d8:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5367dc:	7f7fffff 	.word	0x7f7fffff
  5367e0:	43b40000 	.word	0x43b40000
  5367e4:	00000000 	.word	0x00000000
  5367e8:	3d23d70a 	.word	0x3d23d70a
  5367ec:	3ee66666 	.word	0x3ee66666
  5367f0:	3f0ccccd 	.word	0x3f0ccccd
  5367f4:	3e4ccccd 	.word	0x3e4ccccd
  5367f8:	3e99999a 	.word	0x3e99999a
  5367fc:	3dcccccd 	.word	0x3dcccccd
  536800:	0094ef0c 	.word	0x0094ef0c
  536804:	00001950 	.word	0x00001950
