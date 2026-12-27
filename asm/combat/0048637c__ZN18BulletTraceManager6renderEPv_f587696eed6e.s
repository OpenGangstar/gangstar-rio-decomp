/* _ZN18BulletTraceManager6renderEPv
 * BulletTraceManager::render(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24901
 * Address: 0x0048637c  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 24901
 * Status: analysis listing
 */

0048637c <_ZN18BulletTraceManager6renderEPv>:
  48637c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  486380:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  486384:	e59032f0 	ldr	r3, [r0, #752]
  486388:	e24dd078 	sub	sp, sp, #120	; 0x78
  48638c:	e1a04000 	mov	r4, r0
  486390:	e3530000 	cmp	r3, #0	; 0x0
  486394:	0a0000c6 	beq	4866b4 <_ZN18BulletTraceManager6renderEPv+0x338>
  486398:	e5930014 	ldr	r0, [r3, #20]
  48639c:	e3500000 	cmp	r0, #0	; 0x0
  4863a0:	e58d0074 	str	r0, [sp, #116]
  4863a4:	0a000002 	beq	4863b4 <_ZN18BulletTraceManager6renderEPv+0x38>
  4863a8:	e2800004 	add	r0, r0, #4	; 0x4
  4863ac:	e3a01001 	mov	r1, #1	; 0x1
  4863b0:	ebfc0222 	bl	386c40 <__aeabi_uwrite8+0x610>
  4863b4:	e28d5068 	add	r5, sp, #104	; 0x68
  4863b8:	e28d1074 	add	r1, sp, #116	; 0x74
  4863bc:	e1a00005 	mov	r0, r5
  4863c0:	e3a02005 	mov	r2, #5	; 0x5
  4863c4:	ebff3944 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  4863c8:	e59460f0 	ldr	r6, [r4, #240]
  4863cc:	e59d706c 	ldr	r7, [sp, #108]
  4863d0:	e59610d8 	ldr	r1, [r6, #216]
  4863d4:	e3510000 	cmp	r1, #0	; 0x0
  4863d8:	0a0000ab 	beq	48668c <_ZN18BulletTraceManager6renderEPv+0x310>
  4863dc:	e28d005c 	add	r0, sp, #92	; 0x5c
  4863e0:	e2846fbb 	add	r6, r4, #748	; 0x2ec
  4863e4:	eb08493d 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4863e8:	e59402ec 	ldr	r0, [r4, #748]
  4863ec:	e59430f0 	ldr	r3, [r4, #240]
  4863f0:	e3500000 	cmp	r0, #0	; 0x0
  4863f4:	03a020ff 	moveq	r2, #255	; 0xff
  4863f8:	e5938010 	ldr	r8, [r3, #16]
  4863fc:	0a000001 	beq	486408 <_ZN18BulletTraceManager6renderEPv+0x8c>
  486400:	eb0b158b 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  486404:	e1a02000 	mov	r2, r0
  486408:	e1a01006 	mov	r1, r6
  48640c:	e1a00008 	mov	r0, r8
  486410:	e3a03000 	mov	r3, #0	; 0x0
  486414:	e3a06000 	mov	r6, #0	; 0x0
  486418:	eb0bc6f4 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  48641c:	e59430f0 	ldr	r3, [r4, #240]
  486420:	e1a0000d 	mov	r0, sp
  486424:	e1a0a00d 	mov	sl, sp
  486428:	e5939010 	ldr	r9, [r3, #16]
  48642c:	e5993000 	ldr	r3, [r9]
  486430:	e593804c 	ldr	r8, [r3, #76]
  486434:	e5cd6040 	strb	r6, [sp, #64]
  486438:	ebfdba54 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  48643c:	e1a00009 	mov	r0, r9
  486440:	e1a01006 	mov	r1, r6
  486444:	e1a0200d 	mov	r2, sp
  486448:	e12fff38 	blx	r8
  48644c:	e59432e8 	ldr	r3, [r4, #744]
  486450:	e1530006 	cmp	r3, r6
  486454:	da00005a 	ble	4865c4 <_ZN18BulletTraceManager6renderEPv+0x248>
  486458:	e59f927c 	ldr	r9, [pc, #636]	; 4866dc <_ZN18BulletTraceManager6renderEPv+0x360>
  48645c:	eeb7da00 	fconsts	s26, #112
  486460:	e59fa278 	ldr	sl, [pc, #632]	; 4866e0 <_ZN18BulletTraceManager6renderEPv+0x364>
  486464:	e1a08004 	mov	r8, r4
  486468:	e08f9009 	add	r9, pc, r9
  48646c:	e08fa00a 	add	sl, pc, sl
  486470:	ea000019 	b	4864dc <_ZN18BulletTraceManager6renderEPv+0x160>
  486474:	eef07a69 	fcpys	s15, s19
  486478:	ed87aa08 	fsts	s20, [r7, #32]
  48647c:	edc7aa09 	fsts	s21, [r7, #36]
  486480:	e5993000 	ldr	r3, [r9]
  486484:	edc79a0a 	fsts	s19, [r7, #40]
  486488:	ee4b7a08 	fmacs	s15, s22, s16
  48648c:	e5932000 	ldr	r2, [r3]
  486490:	e587202c 	str	r2, [r7, #44]
  486494:	ee0baa28 	fmacs	s20, s22, s17
  486498:	edc77a06 	fsts	s15, [r7, #24]
  48649c:	ee4baa09 	fmacs	s21, s22, s18
  4864a0:	ed87aa04 	fsts	s20, [r7, #16]
  4864a4:	edc7aa05 	fsts	s21, [r7, #20]
  4864a8:	e5933000 	ldr	r3, [r3]
  4864ac:	edc7ba00 	fsts	s23, [r7]
  4864b0:	ed87ca01 	fsts	s24, [r7, #4]
  4864b4:	edc7ca02 	fsts	s25, [r7, #8]
  4864b8:	eeb08a67 	fcpys	s16, s15
  4864bc:	e587301c 	str	r3, [r7, #28]
  4864c0:	e59a3000 	ldr	r3, [sl]
  4864c4:	e5933000 	ldr	r3, [r3]
  4864c8:	e587300c 	str	r3, [r7, #12]
  4864cc:	e2877030 	add	r7, r7, #48	; 0x30
  4864d0:	e59432e8 	ldr	r3, [r4, #744]
  4864d4:	e1530006 	cmp	r3, r6
  4864d8:	da000039 	ble	4865c4 <_ZN18BulletTraceManager6renderEPv+0x248>
  4864dc:	edd87a4d 	flds	s15, [r8, #308]
  4864e0:	edd8ba43 	flds	s23, [r8, #268]
  4864e4:	edd89a45 	flds	s19, [r8, #276]
  4864e8:	ed987a46 	flds	s14, [r8, #280]
  4864ec:	edd86a48 	flds	s13, [r8, #288]
  4864f0:	ee377a6b 	fsubs	s14, s14, s23
  4864f4:	ed98ca4f 	flds	s24, [r8, #316]
  4864f8:	edd8aa44 	flds	s21, [r8, #272]
  4864fc:	ed989a47 	flds	s18, [r8, #284]
  486500:	ed9d6a19 	flds	s12, [sp, #100]
  486504:	ed98ba50 	flds	s22, [r8, #320]
  486508:	e2866001 	add	r6, r6, #1	; 0x1
  48650c:	e288803c 	add	r8, r8, #60	; 0x3c
  486510:	ee37cacc 	fsubs	s24, s15, s24
  486514:	ee766ae9 	fsubs	s13, s13, s19
  486518:	eef0ca69 	fcpys	s25, s19
  48651c:	eeb0aa6b 	fcpys	s20, s23
  486520:	ee479aa6 	fmacs	s19, s15, s13
  486524:	ee4cca26 	fmacs	s25, s24, s13
  486528:	eddd6a17 	flds	s13, [sp, #92]
  48652c:	ee07aa87 	fmacs	s20, s15, s14
  486530:	ee399a6a 	fsubs	s18, s18, s21
  486534:	ee4cba07 	fmacs	s23, s24, s14
  486538:	eeb07a6a 	fcpys	s14, s21
  48653c:	ee47aa89 	fmacs	s21, s15, s18
  486540:	ee0c7a09 	fmacs	s14, s24, s18
  486544:	ee766aca 	fsubs	s13, s13, s20
  486548:	ee7c5ae9 	fsubs	s11, s25, s19
  48654c:	ee269aa5 	fmuls	s18, s13, s11
  486550:	ee366a69 	fsubs	s12, s12, s19
  486554:	ee7b7aca 	fsubs	s15, s23, s20
  486558:	eeb0ca47 	fcpys	s24, s14
  48655c:	ee377a6a 	fsubs	s14, s14, s21
  486560:	ee169a27 	fmscs	s18, s12, s15
  486564:	ee668a07 	fmuls	s17, s12, s14
  486568:	ed9d6a18 	flds	s12, [sp, #96]
  48656c:	ee366a6a 	fsubs	s12, s12, s21
  486570:	ee568a25 	fmscs	s17, s12, s11
  486574:	ee268a27 	fmuls	s16, s12, s15
  486578:	ee697a09 	fmuls	s15, s18, s18
  48657c:	ee168a87 	fmscs	s16, s13, s14
  486580:	ee487aa8 	fmacs	s15, s17, s17
  486584:	ee487a08 	fmacs	s15, s16, s16
  486588:	eef57a40 	fcmpzs	s15
  48658c:	eef1fa10 	fmstat
  486590:	0affffb7 	beq	486474 <_ZN18BulletTraceManager6renderEPv+0xf8>
  486594:	eeb17ae7 	fsqrts	s14, s15
  486598:	ee170a90 	fmrs	r0, s15
  48659c:	eeb47a47 	fcmps	s14, s14
  4865a0:	eef1fa10 	fmstat
  4865a4:	0a000001 	beq	4865b0 <_ZN18BulletTraceManager6renderEPv+0x234>
  4865a8:	ebfba89e 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4865ac:	ee070a10 	fmsr	s14, r0
  4865b0:	eecd7a07 	fdivs	s15, s26, s14
  4865b4:	ee288a27 	fmuls	s16, s16, s15
  4865b8:	ee688aa7 	fmuls	s17, s17, s15
  4865bc:	ee299a27 	fmuls	s18, s18, s15
  4865c0:	eaffffab 	b	486474 <_ZN18BulletTraceManager6renderEPv+0xf8>
  4865c4:	e59402f0 	ldr	r0, [r4, #752]
  4865c8:	e59420f0 	ldr	r2, [r4, #240]
  4865cc:	e3500000 	cmp	r0, #0	; 0x0
  4865d0:	e5926010 	ldr	r6, [r2, #16]
  4865d4:	e58d0070 	str	r0, [sp, #112]
  4865d8:	0a000002 	beq	4865e8 <_ZN18BulletTraceManager6renderEPv+0x26c>
  4865dc:	e3a01001 	mov	r1, #1	; 0x1
  4865e0:	ebfc0196 	bl	386c40 <__aeabi_uwrite8+0x610>
  4865e4:	e59432e8 	ldr	r3, [r4, #744]
  4865e8:	e1a00006 	mov	r0, r6
  4865ec:	e28d1070 	add	r1, sp, #112	; 0x70
  4865f0:	e28d2044 	add	r2, sp, #68	; 0x44
  4865f4:	e0833083 	add	r3, r3, r3, lsl #1
  4865f8:	e3a0c0ff 	mov	ip, #255	; 0xff
  4865fc:	e58d3054 	str	r3, [sp, #84]
  486600:	e58d304c 	str	r3, [sp, #76]
  486604:	e3a03006 	mov	r3, #6	; 0x6
  486608:	e1cdc5b8 	strh	ip, [sp, #88]
  48660c:	e1cd35ba 	strh	r3, [sp, #90]
  486610:	e3a03000 	mov	r3, #0	; 0x0
  486614:	e58d3050 	str	r3, [sp, #80]
  486618:	e58d3044 	str	r3, [sp, #68]
  48661c:	e58d3048 	str	r3, [sp, #72]
  486620:	eb00610d 	bl	49ea5c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xfbc>
  486624:	e59d0044 	ldr	r0, [sp, #68]
  486628:	e3500000 	cmp	r0, #0	; 0x0
  48662c:	0a000000 	beq	486634 <_ZN18BulletTraceManager6renderEPv+0x2b8>
  486630:	ebfc0be9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  486634:	e59d4070 	ldr	r4, [sp, #112]
  486638:	e3540000 	cmp	r4, #0	; 0x0
  48663c:	0a000004 	beq	486654 <_ZN18BulletTraceManager6renderEPv+0x2d8>
  486640:	e1a00004 	mov	r0, r4
  486644:	e3a01001 	mov	r1, #1	; 0x1
  486648:	ebfc018a 	bl	386c78 <__aeabi_uwrite8+0x648>
  48664c:	e3500000 	cmp	r0, #0	; 0x0
  486650:	0a000008 	beq	486678 <_ZN18BulletTraceManager6renderEPv+0x2fc>
  486654:	e1a00005 	mov	r0, r5
  486658:	ebff39d1 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  48665c:	e59d0074 	ldr	r0, [sp, #116]
  486660:	e3500000 	cmp	r0, #0	; 0x0
  486664:	0a000000 	beq	48666c <_ZN18BulletTraceManager6renderEPv+0x2f0>
  486668:	ebfc0bdb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48666c:	e28dd078 	add	sp, sp, #120	; 0x78
  486670:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  486674:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  486678:	e1a00004 	mov	r0, r4
  48667c:	eb0ae265 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  486680:	e1a00004 	mov	r0, r4
  486684:	ebfc17f6 	bl	38c664 <_ZdlPv>
  486688:	eafffff1 	b	486654 <_ZN18BulletTraceManager6renderEPv+0x2d8>
  48668c:	e59f0050 	ldr	r0, [pc, #80]	; 4866e4 <_ZN18BulletTraceManager6renderEPv+0x368>
  486690:	e3a010a6 	mov	r1, #166	; 0xa6
  486694:	e59f204c 	ldr	r2, [pc, #76]	; 4866e8 <_ZN18BulletTraceManager6renderEPv+0x36c>
  486698:	e59f304c 	ldr	r3, [pc, #76]	; 4866ec <_ZN18BulletTraceManager6renderEPv+0x370>
  48669c:	e08f0000 	add	r0, pc, r0
  4866a0:	e08f2002 	add	r2, pc, r2
  4866a4:	e08f3003 	add	r3, pc, r3
  4866a8:	ebfbab34 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4866ac:	e59610d8 	ldr	r1, [r6, #216]
  4866b0:	eaffff49 	b	4863dc <_ZN18BulletTraceManager6renderEPv+0x60>
  4866b4:	e59f0034 	ldr	r0, [pc, #52]	; 4866f0 <_ZN18BulletTraceManager6renderEPv+0x374>
  4866b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4866bc:	e59f2030 	ldr	r2, [pc, #48]	; 4866f4 <_ZN18BulletTraceManager6renderEPv+0x378>
  4866c0:	e59f3030 	ldr	r3, [pc, #48]	; 4866f8 <_ZN18BulletTraceManager6renderEPv+0x37c>
  4866c4:	e08f0000 	add	r0, pc, r0
  4866c8:	e08f2002 	add	r2, pc, r2
  4866cc:	e08f3003 	add	r3, pc, r3
  4866d0:	ebfbab2a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4866d4:	e59432f0 	ldr	r3, [r4, #752]
  4866d8:	eaffff2e 	b	486398 <_ZN18BulletTraceManager6renderEPv+0x1c>
  4866dc:	00a0190c 	.word	0x00a0190c
  4866e0:	00a0023c 	.word	0x00a0023c
  4866e4:	008a36f8 	.word	0x008a36f8
  4866e8:	008b3038 	.word	0x008b3038
  4866ec:	008a372c 	.word	0x008a372c
  4866f0:	008a36d0 	.word	0x008a36d0
  4866f4:	008b2f64 	.word	0x008b2f64
  4866f8:	008a3704 	.word	0x008a3704
