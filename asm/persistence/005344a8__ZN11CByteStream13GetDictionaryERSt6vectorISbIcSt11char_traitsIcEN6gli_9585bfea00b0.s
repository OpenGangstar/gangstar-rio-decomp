/* _ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb
 * CByteStream::GetDictionary(std::vector<std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> >, std::allocator<std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > > >&, std::vector<std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> >, std::allocator<std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> > > >&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30630
 * Address: 0x005344a8  Size: 0x3d8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30630
 * Status: analysis listing
 */

005344a8 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb>:
  5344a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5344ac:	e24dd034 	sub	sp, sp, #52	; 0x34
  5344b0:	e59f93bc 	ldr	r9, [pc, #956]	; 534874 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3cc>
  5344b4:	e1a0c001 	mov	ip, r1
  5344b8:	e58d2010 	str	r2, [sp, #16]
  5344bc:	e1a04000 	mov	r4, r0
  5344c0:	e591a000 	ldr	sl, [r1]
  5344c4:	e08f9009 	add	r9, pc, r9
  5344c8:	e5915004 	ldr	r5, [r1, #4]
  5344cc:	e58d3014 	str	r3, [sp, #20]
  5344d0:	e15a0005 	cmp	sl, r5
  5344d4:	0a000094 	beq	53472c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x284>
  5344d8:	e59f2398 	ldr	r2, [pc, #920]	; 534878 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3d0>
  5344dc:	e1a0600a 	mov	r6, sl
  5344e0:	e7998002 	ldr	r8, [r9, r2]
  5344e4:	e4967004 	ldr	r7, [r6], #4
  5344e8:	e247700c 	sub	r7, r7, #12	; 0xc
  5344ec:	e1570008 	cmp	r7, r8
  5344f0:	1a00009a 	bne	534760 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x2b8>
  5344f4:	e1550006 	cmp	r5, r6
  5344f8:	1afffff9 	bne	5344e4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3c>
  5344fc:	e58ca004 	str	sl, [ip, #4]
  534500:	e59d1010 	ldr	r1, [sp, #16]
  534504:	e591b000 	ldr	fp, [r1]
  534508:	e591a004 	ldr	sl, [r1, #4]
  53450c:	e15b000a 	cmp	fp, sl
  534510:	0a000082 	beq	534720 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x278>
  534514:	e59f3360 	ldr	r3, [pc, #864]	; 53487c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3d4>
  534518:	e1a0500b 	mov	r5, fp
  53451c:	e7997003 	ldr	r7, [r9, r3]
  534520:	e4956004 	ldr	r6, [r5], #4
  534524:	e246600c 	sub	r6, r6, #12	; 0xc
  534528:	e1560007 	cmp	r6, r7
  53452c:	1a000099 	bne	534798 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x2f0>
  534530:	e15a0005 	cmp	sl, r5
  534534:	1afffff9 	bne	534520 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x78>
  534538:	e59d1010 	ldr	r1, [sp, #16]
  53453c:	e28de030 	add	lr, sp, #48	; 0x30
  534540:	e7992002 	ldr	r2, [r9, r2]
  534544:	e1a0000c 	mov	r0, ip
  534548:	e581b004 	str	fp, [r1, #4]
  53454c:	e282200c 	add	r2, r2, #12	; 0xc
  534550:	e5945020 	ldr	r5, [r4, #32]
  534554:	e594101c 	ldr	r1, [r4, #28]
  534558:	e52e2008 	str	r2, [lr, #-8]!
  53455c:	e1a0200e 	mov	r2, lr
  534560:	e0611005 	rsb	r1, r1, r5
  534564:	e58d3008 	str	r3, [sp, #8]
  534568:	e58dc004 	str	ip, [sp, #4]
  53456c:	e1a01141 	asr	r1, r1, #2
  534570:	eb005012 	bl	5485c0 <_ZNSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE6resizeEjS8_>
  534574:	e59d5028 	ldr	r5, [sp, #40]
  534578:	e59d3008 	ldr	r3, [sp, #8]
  53457c:	e245500c 	sub	r5, r5, #12	; 0xc
  534580:	e59dc004 	ldr	ip, [sp, #4]
  534584:	e1550008 	cmp	r5, r8
  534588:	1a0000a3 	bne	53481c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x374>
  53458c:	e594e02c 	ldr	lr, [r4, #44]
  534590:	e28d2030 	add	r2, sp, #48	; 0x30
  534594:	e5941028 	ldr	r1, [r4, #40]
  534598:	e7993003 	ldr	r3, [r9, r3]
  53459c:	e061100e 	rsb	r1, r1, lr
  5345a0:	e59d0010 	ldr	r0, [sp, #16]
  5345a4:	e283300c 	add	r3, r3, #12	; 0xc
  5345a8:	e522300c 	str	r3, [r2, #-12]!
  5345ac:	e1a01141 	asr	r1, r1, #2
  5345b0:	e58dc004 	str	ip, [sp, #4]
  5345b4:	eb005025 	bl	548650 <_ZNSt6vectorISbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE6resizeEjS8_>
  5345b8:	e59d5024 	ldr	r5, [sp, #36]
  5345bc:	e59dc004 	ldr	ip, [sp, #4]
  5345c0:	e245500c 	sub	r5, r5, #12	; 0xc
  5345c4:	e1550007 	cmp	r5, r7
  5345c8:	1a00009f 	bne	53484c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3a4>
  5345cc:	e5942020 	ldr	r2, [r4, #32]
  5345d0:	e594301c 	ldr	r3, [r4, #28]
  5345d4:	e0631002 	rsb	r1, r3, r2
  5345d8:	e1b01121 	lsrs	r1, r1, #2
  5345dc:	0a00001c 	beq	534654 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x1ac>
  5345e0:	e3a05000 	mov	r5, #0	; 0x0
  5345e4:	e1a0a00c 	mov	sl, ip
  5345e8:	e28d102c 	add	r1, sp, #44	; 0x2c
  5345ec:	e58d701c 	str	r7, [sp, #28]
  5345f0:	e58d1018 	str	r1, [sp, #24]
  5345f4:	e59a6000 	ldr	r6, [sl]
  5345f8:	e1a07105 	lsl	r7, r5, #2
  5345fc:	e793b105 	ldr	fp, [r3, r5, lsl #2]
  534600:	e7969105 	ldr	r9, [r6, r5, lsl #2]
  534604:	e159000b 	cmp	r9, fp
  534608:	0a00000c 	beq	534640 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x198>
  53460c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  534610:	e59b3008 	ldr	r3, [fp, #8]
  534614:	e3530000 	cmp	r3, #0	; 0x0
  534618:	ba000032 	blt	5346e8 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x240>
  53461c:	e15b0008 	cmp	fp, r8
  534620:	1a000049 	bne	53474c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x2a4>
  534624:	e28bb00c 	add	fp, fp, #12	; 0xc
  534628:	e249900c 	sub	r9, r9, #12	; 0xc
  53462c:	e1590008 	cmp	r9, r8
  534630:	1a000071 	bne	5347fc <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x354>
  534634:	e786b007 	str	fp, [r6, r7]
  534638:	e5942020 	ldr	r2, [r4, #32]
  53463c:	e594301c 	ldr	r3, [r4, #28]
  534640:	e0631002 	rsb	r1, r3, r2
  534644:	e2855001 	add	r5, r5, #1	; 0x1
  534648:	e1550141 	cmp	r5, r1, asr #2
  53464c:	3affffe8 	bcc	5345f4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x14c>
  534650:	e59d701c 	ldr	r7, [sp, #28]
  534654:	e594202c 	ldr	r2, [r4, #44]
  534658:	e5943028 	ldr	r3, [r4, #40]
  53465c:	e0631002 	rsb	r1, r3, r2
  534660:	e1b01121 	lsrs	r1, r1, #2
  534664:	0a00001a 	beq	5346d4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x22c>
  534668:	e3a05000 	mov	r5, #0	; 0x0
  53466c:	e28db02c 	add	fp, sp, #44	; 0x2c
  534670:	e59da010 	ldr	sl, [sp, #16]
  534674:	e58db010 	str	fp, [sp, #16]
  534678:	e59a6000 	ldr	r6, [sl]
  53467c:	e1a08105 	lsl	r8, r5, #2
  534680:	e793b105 	ldr	fp, [r3, r5, lsl #2]
  534684:	e7969105 	ldr	r9, [r6, r5, lsl #2]
  534688:	e159000b 	cmp	r9, fp
  53468c:	0a00000c 	beq	5346c4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x21c>
  534690:	e24bb00c 	sub	fp, fp, #12	; 0xc
  534694:	e59b3008 	ldr	r3, [fp, #8]
  534698:	e3530000 	cmp	r3, #0	; 0x0
  53469c:	ba000018 	blt	534704 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x25c>
  5346a0:	e15b0007 	cmp	fp, r7
  5346a4:	1a000023 	bne	534738 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x290>
  5346a8:	e28bb00c 	add	fp, fp, #12	; 0xc
  5346ac:	e249900c 	sub	r9, r9, #12	; 0xc
  5346b0:	e1590007 	cmp	r9, r7
  5346b4:	1a000048 	bne	5347dc <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x334>
  5346b8:	e786b008 	str	fp, [r6, r8]
  5346bc:	e594202c 	ldr	r2, [r4, #44]
  5346c0:	e5943028 	ldr	r3, [r4, #40]
  5346c4:	e0631002 	rsb	r1, r3, r2
  5346c8:	e2855001 	add	r5, r5, #1	; 0x1
  5346cc:	e1550141 	cmp	r5, r1, asr #2
  5346d0:	3affffe8 	bcc	534678 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x1d0>
  5346d4:	e5d43035 	ldrb	r3, [r4, #53]
  5346d8:	e59d2014 	ldr	r2, [sp, #20]
  5346dc:	e5c23000 	strb	r3, [r2]
  5346e0:	e28dd034 	add	sp, sp, #52	; 0x34
  5346e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5346e8:	e1a0000b 	mov	r0, fp
  5346ec:	e59d1018 	ldr	r1, [sp, #24]
  5346f0:	e3a02000 	mov	r2, #0	; 0x0
  5346f4:	ebff908e 	bl	518934 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  5346f8:	e7969007 	ldr	r9, [r6, r7]
  5346fc:	e1a0b000 	mov	fp, r0
  534700:	eaffffc8 	b	534628 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x180>
  534704:	e1a0000b 	mov	r0, fp
  534708:	e59d1010 	ldr	r1, [sp, #16]
  53470c:	e3a02000 	mov	r2, #0	; 0x0
  534710:	eb005288 	bl	549138 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  534714:	e7969008 	ldr	r9, [r6, r8]
  534718:	e1a0b000 	mov	fp, r0
  53471c:	eaffffe2 	b	5346ac <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x204>
  534720:	e59f3154 	ldr	r3, [pc, #340]	; 53487c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3d4>
  534724:	e7997003 	ldr	r7, [r9, r3]
  534728:	eaffff82 	b	534538 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x90>
  53472c:	e59f2144 	ldr	r2, [pc, #324]	; 534878 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x3d0>
  534730:	e7998002 	ldr	r8, [r9, r2]
  534734:	eaffff70 	b	5344fc <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x54>
  534738:	e28b0008 	add	r0, fp, #8	; 0x8
  53473c:	e3a01001 	mov	r1, #1	; 0x1
  534740:	eb1d3e2f 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  534744:	e7969008 	ldr	r9, [r6, r8]
  534748:	eaffffd6 	b	5346a8 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x200>
  53474c:	e28b0008 	add	r0, fp, #8	; 0x8
  534750:	e3a01001 	mov	r1, #1	; 0x1
  534754:	eb1d3e2a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  534758:	e7969007 	ldr	r9, [r6, r7]
  53475c:	eaffffb0 	b	534624 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x17c>
  534760:	e3e01000 	mvn	r1, #0	; 0x0
  534764:	e2870008 	add	r0, r7, #8	; 0x8
  534768:	e58d200c 	str	r2, [sp, #12]
  53476c:	e58dc004 	str	ip, [sp, #4]
  534770:	eb1d3dda 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534774:	e59d200c 	ldr	r2, [sp, #12]
  534778:	e59dc004 	ldr	ip, [sp, #4]
  53477c:	e3500000 	cmp	r0, #0	; 0x0
  534780:	caffff5b 	bgt	5344f4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x4c>
  534784:	e1a00007 	mov	r0, r7
  534788:	ebf95f5b 	bl	38c4fc <_Z10GlitchFreePv>
  53478c:	e59dc004 	ldr	ip, [sp, #4]
  534790:	e59d200c 	ldr	r2, [sp, #12]
  534794:	eaffff56 	b	5344f4 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x4c>
  534798:	e3e01000 	mvn	r1, #0	; 0x0
  53479c:	e2860008 	add	r0, r6, #8	; 0x8
  5347a0:	e58d200c 	str	r2, [sp, #12]
  5347a4:	e58d3008 	str	r3, [sp, #8]
  5347a8:	e58dc004 	str	ip, [sp, #4]
  5347ac:	eb1d3dcb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5347b0:	e59d200c 	ldr	r2, [sp, #12]
  5347b4:	e59d3008 	ldr	r3, [sp, #8]
  5347b8:	e59dc004 	ldr	ip, [sp, #4]
  5347bc:	e3500000 	cmp	r0, #0	; 0x0
  5347c0:	caffff5a 	bgt	534530 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x88>
  5347c4:	e1a00006 	mov	r0, r6
  5347c8:	ebf95f4b 	bl	38c4fc <_Z10GlitchFreePv>
  5347cc:	e59dc004 	ldr	ip, [sp, #4]
  5347d0:	e59d3008 	ldr	r3, [sp, #8]
  5347d4:	e59d200c 	ldr	r2, [sp, #12]
  5347d8:	eaffff54 	b	534530 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x88>
  5347dc:	e2890008 	add	r0, r9, #8	; 0x8
  5347e0:	e3e01000 	mvn	r1, #0	; 0x0
  5347e4:	eb1d3dbd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5347e8:	e3500000 	cmp	r0, #0	; 0x0
  5347ec:	caffffb1 	bgt	5346b8 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x210>
  5347f0:	e1a00009 	mov	r0, r9
  5347f4:	ebf95f40 	bl	38c4fc <_Z10GlitchFreePv>
  5347f8:	eaffffae 	b	5346b8 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x210>
  5347fc:	e2890008 	add	r0, r9, #8	; 0x8
  534800:	e3e01000 	mvn	r1, #0	; 0x0
  534804:	eb1d3db5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534808:	e3500000 	cmp	r0, #0	; 0x0
  53480c:	caffff88 	bgt	534634 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x18c>
  534810:	e1a00009 	mov	r0, r9
  534814:	ebf95f38 	bl	38c4fc <_Z10GlitchFreePv>
  534818:	eaffff85 	b	534634 <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x18c>
  53481c:	e2850008 	add	r0, r5, #8	; 0x8
  534820:	e3e01000 	mvn	r1, #0	; 0x0
  534824:	eb1d3dad 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534828:	e59d3008 	ldr	r3, [sp, #8]
  53482c:	e59dc004 	ldr	ip, [sp, #4]
  534830:	e3500000 	cmp	r0, #0	; 0x0
  534834:	caffff54 	bgt	53458c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0xe4>
  534838:	e1a00005 	mov	r0, r5
  53483c:	ebf95f2e 	bl	38c4fc <_Z10GlitchFreePv>
  534840:	e59dc004 	ldr	ip, [sp, #4]
  534844:	e59d3008 	ldr	r3, [sp, #8]
  534848:	eaffff4f 	b	53458c <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0xe4>
  53484c:	e2850008 	add	r0, r5, #8	; 0x8
  534850:	e3e01000 	mvn	r1, #0	; 0x0
  534854:	eb1d3da1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534858:	e59dc004 	ldr	ip, [sp, #4]
  53485c:	e3500000 	cmp	r0, #0	; 0x0
  534860:	caffff59 	bgt	5345cc <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x124>
  534864:	e1a00005 	mov	r0, r5
  534868:	ebf95f23 	bl	38c4fc <_Z10GlitchFreePv>
  53486c:	e59dc004 	ldr	ip, [sp, #4]
  534870:	eaffff55 	b	5345cc <_ZN11CByteStream13GetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EERb+0x124>
  534874:	00950fe0 	.word	0x00950fe0
  534878:	00002a74 	.word	0x00002a74
  53487c:	00001f3c 	.word	0x00001f3c
