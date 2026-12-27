/* _ZN17CCustomFileSystem17CreateAndOpenFileEPKc
 * CCustomFileSystem::CreateAndOpenFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4546
 * Address: 0x004673b8  Size: 0x780
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 4546
 * Status: analysis listing
 */

004673b8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc>:
  4673b8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4673bc:	e1a06001 	mov	r6, r1
  4673c0:	e59f173c 	ldr	r1, [pc, #1852]	; 467b04 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x74c>
  4673c4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4673c8:	e59f8738 	ldr	r8, [pc, #1848]	; 467b08 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x750>
  4673cc:	e58d2008 	str	r2, [sp, #8]
  4673d0:	e58d101c 	str	r1, [sp, #28]
  4673d4:	e08f8008 	add	r8, pc, r8
  4673d8:	e59d201c 	ldr	r2, [sp, #28]
  4673dc:	e3a01000 	mov	r1, #0	; 0x0
  4673e0:	e58d0020 	str	r0, [sp, #32]
  4673e4:	e7980002 	ldr	r0, [r8, r2]
  4673e8:	eb1273c0 	bl	9042f0 <_ZN3glf18ReadWriteMutexLock9writeLockEj>
  4673ec:	e5963030 	ldr	r3, [r6, #48]
  4673f0:	e5962034 	ldr	r2, [r6, #52]
  4673f4:	e0632002 	rsb	r2, r3, r2
  4673f8:	e1b02122 	lsrs	r2, r2, #2
  4673fc:	0a0000eb 	beq	4677b0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3f8>
  467400:	e28d2038 	add	r2, sp, #56	; 0x38
  467404:	e58d2024 	str	r2, [sp, #36]
  467408:	e59f26fc 	ldr	r2, [pc, #1788]	; 467b0c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x754>
  46740c:	e3a01000 	mov	r1, #0	; 0x0
  467410:	e58d1014 	str	r1, [sp, #20]
  467414:	e08f2002 	add	r2, pc, r2
  467418:	e58d2010 	str	r2, [sp, #16]
  46741c:	e59f26ec 	ldr	r2, [pc, #1772]	; 467b10 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x758>
  467420:	e08f2002 	add	r2, pc, r2
  467424:	e58d2028 	str	r2, [sp, #40]
  467428:	e59f26e4 	ldr	r2, [pc, #1764]	; 467b14 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x75c>
  46742c:	e08f2002 	add	r2, pc, r2
  467430:	e58d202c 	str	r2, [sp, #44]
  467434:	e59f26dc 	ldr	r2, [pc, #1756]	; 467b18 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x760>
  467438:	e08f2002 	add	r2, pc, r2
  46743c:	e58d2018 	str	r2, [sp, #24]
  467440:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  467444:	e1a01101 	lsl	r1, r1, #2
  467448:	e59d0024 	ldr	r0, [sp, #36]
  46744c:	e58d100c 	str	r1, [sp, #12]
  467450:	e1a01003 	mov	r1, r3
  467454:	e59d2008 	ldr	r2, [sp, #8]
  467458:	e5933000 	ldr	r3, [r3]
  46745c:	e1a0e00f 	mov	lr, pc
  467460:	e593f00c 	ldr	pc, [r3, #12]
  467464:	e59d4038 	ldr	r4, [sp, #56]
  467468:	e3540000 	cmp	r4, #0	; 0x0
  46746c:	0a00000d 	beq	4674a8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0xf0>
  467470:	e59d2020 	ldr	r2, [sp, #32]
  467474:	e2840004 	add	r0, r4, #4	; 0x4
  467478:	e5824000 	str	r4, [r2]
  46747c:	ebfc884d 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  467480:	e59d0038 	ldr	r0, [sp, #56]
  467484:	e3500000 	cmp	r0, #0	; 0x0
  467488:	0a000000 	beq	467490 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0xd8>
  46748c:	ebfc8852 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467490:	e59d201c 	ldr	r2, [sp, #28]
  467494:	e7980002 	ldr	r0, [r8, r2]
  467498:	eb127413 	bl	9044ec <_ZN3glf18ReadWriteMutexLock11writeUnlockEv>
  46749c:	e59d0020 	ldr	r0, [sp, #32]
  4674a0:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4674a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4674a8:	e596303c 	ldr	r3, [r6, #60]
  4674ac:	e5962040 	ldr	r2, [r6, #64]
  4674b0:	e0632002 	rsb	r2, r3, r2
  4674b4:	e1b02122 	lsrs	r2, r2, #2
  4674b8:	0a0000b4 	beq	467790 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3d8>
  4674bc:	e59f9658 	ldr	r9, [pc, #1624]	; 467b1c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x764>
  4674c0:	e7937104 	ldr	r7, [r3, r4, lsl #2]
  4674c4:	e247b00c 	sub	fp, r7, #12	; 0xc
  4674c8:	e59b3008 	ldr	r3, [fp, #8]
  4674cc:	e3530000 	cmp	r3, #0	; 0x0
  4674d0:	ba0000f9 	blt	4678bc <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x504>
  4674d4:	e7983009 	ldr	r3, [r8, r9]
  4674d8:	e15b0003 	cmp	fp, r3
  4674dc:	1a000155 	bne	467a38 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x680>
  4674e0:	e28b500c 	add	r5, fp, #12	; 0xc
  4674e4:	e515b00c 	ldr	fp, [r5, #-12]
  4674e8:	e245700c 	sub	r7, r5, #12	; 0xc
  4674ec:	e37b0113 	cmn	fp, #-1073741820	; 0xc0000004
  4674f0:	0a000164 	beq	467a88 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x6d0>
  4674f4:	e5973004 	ldr	r3, [r7, #4]
  4674f8:	e28ba001 	add	sl, fp, #1	; 0x1
  4674fc:	e15a0003 	cmp	sl, r3
  467500:	8a000002 	bhi	467510 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x158>
  467504:	e5972008 	ldr	r2, [r7, #8]
  467508:	e3520000 	cmp	r2, #0	; 0x0
  46750c:	da000114 	ble	467964 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x5ac>
  467510:	e59d1010 	ldr	r1, [sp, #16]
  467514:	e1550001 	cmp	r5, r1
  467518:	8a0000b3 	bhi	4677ec <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x434>
  46751c:	e085200b 	add	r2, r5, fp
  467520:	e1520001 	cmp	r2, r1
  467524:	3a0000b0 	bcc	4677ec <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x434>
  467528:	e15a0003 	cmp	sl, r3
  46752c:	0a00011e 	beq	4679ac <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x5f4>
  467530:	e15a000b 	cmp	sl, fp
  467534:	21a0b00a 	movcs	fp, sl
  467538:	e37b0113 	cmn	fp, #-1073741820	; 0xc0000004
  46753c:	8a00015a 	bhi	467aac <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x6f4>
  467540:	e153000b 	cmp	r3, fp
  467544:	2a000013 	bcs	467598 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x1e0>
  467548:	e1a02083 	lsl	r2, r3, #1
  46754c:	e15b0002 	cmp	fp, r2
  467550:	31a0b002 	movcc	fp, r2
  467554:	e28b201d 	add	r2, fp, #29	; 0x1d
  467558:	e28b000d 	add	r0, fp, #13	; 0xd
  46755c:	e3520a01 	cmp	r2, #4096	; 0x1000
  467560:	93a01000 	movls	r1, #0	; 0x0
  467564:	83a01001 	movhi	r1, #1	; 0x1
  467568:	e153000b 	cmp	r3, fp
  46756c:	23a01000 	movcs	r1, #0	; 0x0
  467570:	e3510000 	cmp	r1, #0	; 0x0
  467574:	0a000008 	beq	46759c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x1e4>
  467578:	e1a02a02 	lsl	r2, r2, #20
  46757c:	e28bba01 	add	fp, fp, #4096	; 0x1000
  467580:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  467584:	e1a02a22 	lsr	r2, r2, #20
  467588:	e062200b 	rsb	r2, r2, fp
  46758c:	e1520003 	cmp	r2, r3
  467590:	31a0b002 	movcc	fp, r2
  467594:	21a0b003 	movcs	fp, r3
  467598:	e28b000d 	add	r0, fp, #13	; 0xd
  46759c:	e3a01000 	mov	r1, #0	; 0x0
  4675a0:	ebfc93c2 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  4675a4:	e3a02000 	mov	r2, #0	; 0x0
  4675a8:	e580b004 	str	fp, [r0, #4]
  4675ac:	e1a03000 	mov	r3, r0
  4675b0:	e5802008 	str	r2, [r0, #8]
  4675b4:	e5972000 	ldr	r2, [r7]
  4675b8:	e3520000 	cmp	r2, #0	; 0x0
  4675bc:	0280b00c 	addeq	fp, r0, #12	; 0xc
  4675c0:	1a0000fe 	bne	4679c0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x608>
  4675c4:	e7980009 	ldr	r0, [r8, r9]
  4675c8:	e3a01000 	mov	r1, #0	; 0x0
  4675cc:	e5832000 	str	r2, [r3]
  4675d0:	e1570000 	cmp	r7, r0
  4675d4:	e5831008 	str	r1, [r3, #8]
  4675d8:	e7cb1002 	strb	r1, [fp, r2]
  4675dc:	1a000138 	bne	467ac4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x70c>
  4675e0:	e51b200c 	ldr	r2, [fp, #-12]
  4675e4:	e08b2002 	add	r2, fp, r2
  4675e8:	e59d3018 	ldr	r3, [sp, #24]
  4675ec:	e24b700c 	sub	r7, fp, #12	; 0xc
  4675f0:	e0655003 	rsb	r5, r5, r3
  4675f4:	e08bb005 	add	fp, fp, r5
  4675f8:	e1a05002 	mov	r5, r2
  4675fc:	e5dbe000 	ldrb	lr, [fp]
  467600:	e1a03007 	mov	r3, r7
  467604:	e3a0c000 	mov	ip, #0	; 0x0
  467608:	e28d1040 	add	r1, sp, #64	; 0x40
  46760c:	e28d203c 	add	r2, sp, #60	; 0x3c
  467610:	e1a00007 	mov	r0, r7
  467614:	e5c5e000 	strb	lr, [r5]
  467618:	e587c008 	str	ip, [r7, #8]
  46761c:	e683a00a 	str	sl, [r3], sl
  467620:	e5c3c00c 	strb	ip, [r3, #12]
  467624:	eb00a72d 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  467628:	e1a0a000 	mov	sl, r0
  46762c:	e59d0008 	ldr	r0, [sp, #8]
  467630:	e58da034 	str	sl, [sp, #52]
  467634:	ebfc23ca 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  467638:	e250b000 	subs	fp, r0, #0	; 0x0
  46763c:	0a000028 	beq	4676e4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x32c>
  467640:	e51a300c 	ldr	r3, [sl, #-12]
  467644:	e30f1ffc 	movw	r1, #65532	; 0xfffc
  467648:	e3431fff 	movt	r1, #16383	; 0x3fff
  46764c:	e24a200c 	sub	r2, sl, #12	; 0xc
  467650:	e0631001 	rsb	r1, r3, r1
  467654:	e151000b 	cmp	r1, fp
  467658:	3a00010d 	bcc	467a94 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x6dc>
  46765c:	e5921004 	ldr	r1, [r2, #4]
  467660:	e08b5003 	add	r5, fp, r3
  467664:	e1550001 	cmp	r5, r1
  467668:	8a000003 	bhi	46767c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x2c4>
  46766c:	e5922008 	ldr	r2, [r2, #8]
  467670:	e3520000 	cmp	r2, #0	; 0x0
  467674:	d59d1008 	ldrle	r1, [sp, #8]
  467678:	da00000d 	ble	4676b4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x2fc>
  46767c:	e59d1008 	ldr	r1, [sp, #8]
  467680:	e151000a 	cmp	r1, sl
  467684:	3a000051 	bcc	4677d0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x418>
  467688:	e08a3003 	add	r3, sl, r3
  46768c:	e1510003 	cmp	r1, r3
  467690:	8a00004e 	bhi	4677d0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x418>
  467694:	e1a01005 	mov	r1, r5
  467698:	e28d0034 	add	r0, sp, #52	; 0x34
  46769c:	ebfeacdf 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4676a0:	e59d3008 	ldr	r3, [sp, #8]
  4676a4:	e06a1003 	rsb	r1, sl, r3
  4676a8:	e59da034 	ldr	sl, [sp, #52]
  4676ac:	e08a1001 	add	r1, sl, r1
  4676b0:	e51a300c 	ldr	r3, [sl, #-12]
  4676b4:	e35b0001 	cmp	fp, #1	; 0x1
  4676b8:	e08a0003 	add	r0, sl, r3
  4676bc:	0a000040 	beq	4677c4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x40c>
  4676c0:	e1a0200b 	mov	r2, fp
  4676c4:	ebfc263a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4676c8:	e59d2034 	ldr	r2, [sp, #52]
  4676cc:	e3a03000 	mov	r3, #0	; 0x0
  4676d0:	e242100c 	sub	r1, r2, #12	; 0xc
  4676d4:	e0810005 	add	r0, r1, r5
  4676d8:	e5813008 	str	r3, [r1, #8]
  4676dc:	e502500c 	str	r5, [r2, #-12]
  4676e0:	e5c0300c 	strb	r3, [r0, #12]
  4676e4:	e7985009 	ldr	r5, [r8, r9]
  4676e8:	e1570005 	cmp	r7, r5
  4676ec:	1a0000d5 	bne	467a48 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x690>
  4676f0:	e59d100c 	ldr	r1, [sp, #12]
  4676f4:	e28d0030 	add	r0, sp, #48	; 0x30
  4676f8:	e5963030 	ldr	r3, [r6, #48]
  4676fc:	e59d2034 	ldr	r2, [sp, #52]
  467700:	e7933001 	ldr	r3, [r3, r1]
  467704:	e1a01003 	mov	r1, r3
  467708:	e5933000 	ldr	r3, [r3]
  46770c:	e1a0e00f 	mov	lr, pc
  467710:	e593f00c 	ldr	pc, [r3, #12]
  467714:	e59d0030 	ldr	r0, [sp, #48]
  467718:	e3500000 	cmp	r0, #0	; 0x0
  46771c:	0a00000d 	beq	467758 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3a0>
  467720:	e59d2020 	ldr	r2, [sp, #32]
  467724:	e3a01001 	mov	r1, #1	; 0x1
  467728:	e5820000 	str	r0, [r2]
  46772c:	e2800004 	add	r0, r0, #4	; 0x4
  467730:	ebfc7d42 	bl	386c40 <__aeabi_uwrite8+0x610>
  467734:	e59d0030 	ldr	r0, [sp, #48]
  467738:	e3500000 	cmp	r0, #0	; 0x0
  46773c:	0a000000 	beq	467744 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x38c>
  467740:	ebfc87a5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467744:	e59d0034 	ldr	r0, [sp, #52]
  467748:	e28d1044 	add	r1, sp, #68	; 0x44
  46774c:	e240000c 	sub	r0, r0, #12	; 0xc
  467750:	ebfe760e 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  467754:	eaffff49 	b	467480 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0xc8>
  467758:	e59d7034 	ldr	r7, [sp, #52]
  46775c:	e247700c 	sub	r7, r7, #12	; 0xc
  467760:	e1570005 	cmp	r7, r5
  467764:	1a0000bf 	bne	467a68 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x6b0>
  467768:	e596303c 	ldr	r3, [r6, #60]
  46776c:	e2844001 	add	r4, r4, #1	; 0x1
  467770:	e5962040 	ldr	r2, [r6, #64]
  467774:	e0632002 	rsb	r2, r3, r2
  467778:	e1540142 	cmp	r4, r2, asr #2
  46777c:	3affff4f 	bcc	4674c0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x108>
  467780:	e59d0038 	ldr	r0, [sp, #56]
  467784:	e3500000 	cmp	r0, #0	; 0x0
  467788:	0a000000 	beq	467790 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3d8>
  46778c:	ebfc8792 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467790:	e59d1014 	ldr	r1, [sp, #20]
  467794:	e5963030 	ldr	r3, [r6, #48]
  467798:	e2811001 	add	r1, r1, #1	; 0x1
  46779c:	e58d1014 	str	r1, [sp, #20]
  4677a0:	e5962034 	ldr	r2, [r6, #52]
  4677a4:	e0632002 	rsb	r2, r3, r2
  4677a8:	e1510142 	cmp	r1, r2, asr #2
  4677ac:	3affff23 	bcc	467440 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x88>
  4677b0:	e1a01006 	mov	r1, r6
  4677b4:	e59d2008 	ldr	r2, [sp, #8]
  4677b8:	e59d0020 	ldr	r0, [sp, #32]
  4677bc:	eb09b20a 	bl	6d3fec <_ZN6glitch2io14CGlfFileSystem17createAndOpenFileEPKc>
  4677c0:	eaffff32 	b	467490 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0xd8>
  4677c4:	e5d12000 	ldrb	r2, [r1]
  4677c8:	e7ca2003 	strb	r2, [sl, r3]
  4677cc:	eaffffbd 	b	4676c8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x310>
  4677d0:	e1a01005 	mov	r1, r5
  4677d4:	e28d0034 	add	r0, sp, #52	; 0x34
  4677d8:	ebfeac90 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  4677dc:	e59da034 	ldr	sl, [sp, #52]
  4677e0:	e59d1008 	ldr	r1, [sp, #8]
  4677e4:	e51a300c 	ldr	r3, [sl, #-12]
  4677e8:	eaffffb1 	b	4676b4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x2fc>
  4677ec:	e15a0003 	cmp	sl, r3
  4677f0:	0a000067 	beq	467994 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x5dc>
  4677f4:	e15a000b 	cmp	sl, fp
  4677f8:	21a0500a 	movcs	r5, sl
  4677fc:	31a0500b 	movcc	r5, fp
  467800:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  467804:	8a0000ab 	bhi	467ab8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x700>
  467808:	e1530005 	cmp	r3, r5
  46780c:	2a000013 	bcs	467860 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4a8>
  467810:	e1a02083 	lsl	r2, r3, #1
  467814:	e1550002 	cmp	r5, r2
  467818:	31a05002 	movcc	r5, r2
  46781c:	e285201d 	add	r2, r5, #29	; 0x1d
  467820:	e285000d 	add	r0, r5, #13	; 0xd
  467824:	e3520a01 	cmp	r2, #4096	; 0x1000
  467828:	93a01000 	movls	r1, #0	; 0x0
  46782c:	83a01001 	movhi	r1, #1	; 0x1
  467830:	e1530005 	cmp	r3, r5
  467834:	23a01000 	movcs	r1, #0	; 0x0
  467838:	e3510000 	cmp	r1, #0	; 0x0
  46783c:	0a000008 	beq	467864 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4ac>
  467840:	e1a02a02 	lsl	r2, r2, #20
  467844:	e2855a01 	add	r5, r5, #4096	; 0x1000
  467848:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  46784c:	e1a02a22 	lsr	r2, r2, #20
  467850:	e0622005 	rsb	r2, r2, r5
  467854:	e1520003 	cmp	r2, r3
  467858:	31a05002 	movcc	r5, r2
  46785c:	21a05003 	movcs	r5, r3
  467860:	e285000d 	add	r0, r5, #13	; 0xd
  467864:	e3a01000 	mov	r1, #0	; 0x0
  467868:	ebfc9310 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  46786c:	e3a03000 	mov	r3, #0	; 0x0
  467870:	e5805004 	str	r5, [r0, #4]
  467874:	e1a0b000 	mov	fp, r0
  467878:	e5803008 	str	r3, [r0, #8]
  46787c:	e5972000 	ldr	r2, [r7]
  467880:	e1520003 	cmp	r2, r3
  467884:	0280500c 	addeq	r5, r0, #12	; 0xc
  467888:	1a000056 	bne	4679e8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x630>
  46788c:	e7981009 	ldr	r1, [r8, r9]
  467890:	e3a03000 	mov	r3, #0	; 0x0
  467894:	e58b2000 	str	r2, [fp]
  467898:	e1570001 	cmp	r7, r1
  46789c:	e58b3008 	str	r3, [fp, #8]
  4678a0:	e7c53002 	strb	r3, [r5, r2]
  4678a4:	1a00008e 	bne	467ae4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x72c>
  4678a8:	e515300c 	ldr	r3, [r5, #-12]
  4678ac:	e245700c 	sub	r7, r5, #12	; 0xc
  4678b0:	e59db028 	ldr	fp, [sp, #40]
  4678b4:	e0855003 	add	r5, r5, r3
  4678b8:	eaffff4f 	b	4675fc <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x244>
  4678bc:	e517500c 	ldr	r5, [r7, #-12]
  4678c0:	e59b3004 	ldr	r3, [fp, #4]
  4678c4:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  4678c8:	8a000074 	bhi	467aa0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x6e8>
  4678cc:	e1550003 	cmp	r5, r3
  4678d0:	9a000002 	bls	4678e0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x528>
  4678d4:	e1a02083 	lsl	r2, r3, #1
  4678d8:	e1550002 	cmp	r5, r2
  4678dc:	31a05002 	movcc	r5, r2
  4678e0:	e285201d 	add	r2, r5, #29	; 0x1d
  4678e4:	e285000d 	add	r0, r5, #13	; 0xd
  4678e8:	e3520a01 	cmp	r2, #4096	; 0x1000
  4678ec:	93a01000 	movls	r1, #0	; 0x0
  4678f0:	83a01001 	movhi	r1, #1	; 0x1
  4678f4:	e1530005 	cmp	r3, r5
  4678f8:	23a01000 	movcs	r1, #0	; 0x0
  4678fc:	e3510000 	cmp	r1, #0	; 0x0
  467900:	0a000008 	beq	467928 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x570>
  467904:	e1a02a02 	lsl	r2, r2, #20
  467908:	e2855a01 	add	r5, r5, #4096	; 0x1000
  46790c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  467910:	e1a02a22 	lsr	r2, r2, #20
  467914:	e0622005 	rsb	r2, r2, r5
  467918:	e1520003 	cmp	r2, r3
  46791c:	31a05002 	movcc	r5, r2
  467920:	21a05003 	movcs	r5, r3
  467924:	e285000d 	add	r0, r5, #13	; 0xd
  467928:	e3a01000 	mov	r1, #0	; 0x0
  46792c:	ebfc92df 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  467930:	e3a03000 	mov	r3, #0	; 0x0
  467934:	e5805004 	str	r5, [r0, #4]
  467938:	e1a0a000 	mov	sl, r0
  46793c:	e5803008 	str	r3, [r0, #8]
  467940:	e517200c 	ldr	r2, [r7, #-12]
  467944:	e1520003 	cmp	r2, r3
  467948:	0280500c 	addeq	r5, r0, #12	; 0xc
  46794c:	1a000008 	bne	467974 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x5bc>
  467950:	e3a03000 	mov	r3, #0	; 0x0
  467954:	e58a2000 	str	r2, [sl]
  467958:	e58a3008 	str	r3, [sl, #8]
  46795c:	e7c53002 	strb	r3, [r5, r2]
  467960:	eafffedf 	b	4674e4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x12c>
  467964:	e085500b 	add	r5, r5, fp
  467968:	e59fb1b0 	ldr	fp, [pc, #432]	; 467b20 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x768>
  46796c:	e08fb00b 	add	fp, pc, fp
  467970:	eaffff21 	b	4675fc <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x244>
  467974:	e3520001 	cmp	r2, #1	; 0x1
  467978:	e280500c 	add	r5, r0, #12	; 0xc
  46797c:	e28b100c 	add	r1, fp, #12	; 0xc
  467980:	0a000028 	beq	467a28 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x670>
  467984:	e1a00005 	mov	r0, r5
  467988:	ebfc2589 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  46798c:	e517200c 	ldr	r2, [r7, #-12]
  467990:	eaffffee 	b	467950 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x598>
  467994:	e5972008 	ldr	r2, [r7, #8]
  467998:	e3520000 	cmp	r2, #0	; 0x0
  46799c:	caffff94 	bgt	4677f4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x43c>
  4679a0:	e085500b 	add	r5, r5, fp
  4679a4:	e59db02c 	ldr	fp, [sp, #44]
  4679a8:	eaffff13 	b	4675fc <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x244>
  4679ac:	e5971008 	ldr	r1, [r7, #8]
  4679b0:	e3510000 	cmp	r1, #0	; 0x0
  4679b4:	d1a0b005 	movle	fp, r5
  4679b8:	cafffedc 	bgt	467530 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x178>
  4679bc:	eaffff09 	b	4675e8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x230>
  4679c0:	e3520001 	cmp	r2, #1	; 0x1
  4679c4:	e280b00c 	add	fp, r0, #12	; 0xc
  4679c8:	e287100c 	add	r1, r7, #12	; 0xc
  4679cc:	0a000011 	beq	467a18 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x660>
  4679d0:	e1a0000b 	mov	r0, fp
  4679d4:	e58d3004 	str	r3, [sp, #4]
  4679d8:	ebfc2575 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4679dc:	e5972000 	ldr	r2, [r7]
  4679e0:	e59d3004 	ldr	r3, [sp, #4]
  4679e4:	eafffef6 	b	4675c4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x20c>
  4679e8:	e3520001 	cmp	r2, #1	; 0x1
  4679ec:	e280500c 	add	r5, r0, #12	; 0xc
  4679f0:	e287100c 	add	r1, r7, #12	; 0xc
  4679f4:	0a000003 	beq	467a08 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x650>
  4679f8:	e1a00005 	mov	r0, r5
  4679fc:	ebfc256c 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  467a00:	e5972000 	ldr	r2, [r7]
  467a04:	eaffffa0 	b	46788c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4d4>
  467a08:	e5d7300c 	ldrb	r3, [r7, #12]
  467a0c:	e5c0300c 	strb	r3, [r0, #12]
  467a10:	e5972000 	ldr	r2, [r7]
  467a14:	eaffff9c 	b	46788c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4d4>
  467a18:	e5d7200c 	ldrb	r2, [r7, #12]
  467a1c:	e5c0200c 	strb	r2, [r0, #12]
  467a20:	e5972000 	ldr	r2, [r7]
  467a24:	eafffee6 	b	4675c4 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x20c>
  467a28:	e5db300c 	ldrb	r3, [fp, #12]
  467a2c:	e5c0300c 	strb	r3, [r0, #12]
  467a30:	e517200c 	ldr	r2, [r7, #-12]
  467a34:	eaffffc5 	b	467950 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x598>
  467a38:	e28b0008 	add	r0, fp, #8	; 0x8
  467a3c:	e3a01001 	mov	r1, #1	; 0x1
  467a40:	eb20716f 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  467a44:	eafffea5 	b	4674e0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x128>
  467a48:	e2870008 	add	r0, r7, #8	; 0x8
  467a4c:	e3e01000 	mvn	r1, #0	; 0x0
  467a50:	eb207122 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  467a54:	e3500000 	cmp	r0, #0	; 0x0
  467a58:	caffff24 	bgt	4676f0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x338>
  467a5c:	e1a00007 	mov	r0, r7
  467a60:	ebfc92a5 	bl	38c4fc <_Z10GlitchFreePv>
  467a64:	eaffff21 	b	4676f0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x338>
  467a68:	e2870008 	add	r0, r7, #8	; 0x8
  467a6c:	e3e01000 	mvn	r1, #0	; 0x0
  467a70:	eb20711a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  467a74:	e3500000 	cmp	r0, #0	; 0x0
  467a78:	caffff3a 	bgt	467768 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3b0>
  467a7c:	e1a00007 	mov	r0, r7
  467a80:	ebfc929d 	bl	38c4fc <_Z10GlitchFreePv>
  467a84:	eaffff37 	b	467768 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x3b0>
  467a88:	e59f0094 	ldr	r0, [pc, #148]	; 467b24 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x76c>
  467a8c:	e08f0000 	add	r0, pc, r0
  467a90:	eb1f46a6 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  467a94:	e59f008c 	ldr	r0, [pc, #140]	; 467b28 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x770>
  467a98:	e08f0000 	add	r0, pc, r0
  467a9c:	eb1f46a3 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  467aa0:	e59f0084 	ldr	r0, [pc, #132]	; 467b2c <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x774>
  467aa4:	e08f0000 	add	r0, pc, r0
  467aa8:	eb1f46a0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  467aac:	e59f007c 	ldr	r0, [pc, #124]	; 467b30 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x778>
  467ab0:	e08f0000 	add	r0, pc, r0
  467ab4:	eb1f469d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  467ab8:	e59f0074 	ldr	r0, [pc, #116]	; 467b34 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x77c>
  467abc:	e08f0000 	add	r0, pc, r0
  467ac0:	eb1f469a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  467ac4:	e2870008 	add	r0, r7, #8	; 0x8
  467ac8:	e3e01000 	mvn	r1, #0	; 0x0
  467acc:	eb207103 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  467ad0:	e3500000 	cmp	r0, #0	; 0x0
  467ad4:	cafffec1 	bgt	4675e0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x228>
  467ad8:	e1a00007 	mov	r0, r7
  467adc:	ebfc9286 	bl	38c4fc <_Z10GlitchFreePv>
  467ae0:	eafffebe 	b	4675e0 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x228>
  467ae4:	e2870008 	add	r0, r7, #8	; 0x8
  467ae8:	e3e01000 	mvn	r1, #0	; 0x0
  467aec:	eb2070fb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  467af0:	e3500000 	cmp	r0, #0	; 0x0
  467af4:	caffff6b 	bgt	4678a8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4f0>
  467af8:	e1a00007 	mov	r0, r7
  467afc:	ebfc927e 	bl	38c4fc <_Z10GlitchFreePv>
  467b00:	eaffff68 	b	4678a8 <_ZN17CCustomFileSystem17CreateAndOpenFileEPKc+0x4f0>
  467b04:	000015cc 	.word	0x000015cc
  467b08:	00a1e0d0 	.word	0x00a1e0d0
  467b0c:	0092f3c8 	.word	0x0092f3c8
  467b10:	0092f3bc 	.word	0x0092f3bc
  467b14:	0092f3b0 	.word	0x0092f3b0
  467b18:	0092f3a4 	.word	0x0092f3a4
  467b1c:	00002a74 	.word	0x00002a74
  467b20:	0092ee70 	.word	0x0092ee70
  467b24:	008c5324 	.word	0x008c5324
  467b28:	008c5318 	.word	0x008c5318
  467b2c:	008c6838 	.word	0x008c6838
  467b30:	008c682c 	.word	0x008c682c
  467b34:	008c6820 	.word	0x008c6820
