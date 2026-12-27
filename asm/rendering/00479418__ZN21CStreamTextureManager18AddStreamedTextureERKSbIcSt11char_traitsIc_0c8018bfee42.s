/* _ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb
 * CStreamTextureManager::AddStreamedTexture(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::collada::SImage*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20771
 * Address: 0x00479418  Size: 0x27c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 20771
 * Status: analysis listing
 */

00479418 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb>:
  479418:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47941c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  479420:	e1a05001 	mov	r5, r1
  479424:	e2817094 	add	r7, r1, #148	; 0x94
  479428:	e58d3020 	str	r3, [sp, #32]
  47942c:	e1a06000 	mov	r6, r0
  479430:	e5dd3054 	ldrb	r3, [sp, #84]
  479434:	e1a00007 	mov	r0, r7
  479438:	e58d201c 	str	r2, [sp, #28]
  47943c:	e59d4050 	ldr	r4, [sp, #80]
  479440:	e58d3024 	str	r3, [sp, #36]
  479444:	eb12077e 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  479448:	e59590c4 	ldr	r9, [r5, #196]
  47944c:	e595b0c8 	ldr	fp, [r5, #200]
  479450:	e069b00b 	rsb	fp, r9, fp
  479454:	e1b0b14b 	asrs	fp, fp, #2
  479458:	0a000014 	beq	4794b0 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x98>
  47945c:	e3a03000 	mov	r3, #0	; 0x0
  479460:	e1a08003 	mov	r8, r3
  479464:	ea000003 	b	479478 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x60>
  479468:	e2888001 	add	r8, r8, #1	; 0x1
  47946c:	e158000b 	cmp	r8, fp
  479470:	e1a03008 	mov	r3, r8
  479474:	0a00000d 	beq	4794b0 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x98>
  479478:	e799a103 	ldr	sl, [r9, r3, lsl #2]
  47947c:	e1a01004 	mov	r1, r4
  479480:	e59a007c 	ldr	r0, [sl, #124]
  479484:	ebfbdf9c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  479488:	e3500000 	cmp	r0, #0	; 0x0
  47948c:	0afffff5 	beq	479468 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x50>
  479490:	e1a0100a 	mov	r1, sl
  479494:	e1a00006 	mov	r0, r6
  479498:	ebfff9e0 	bl	477c20 <_ZN14CStreamTexture16getLowResTextureEv>
  47949c:	e1a00007 	mov	r0, r7
  4794a0:	eb12076f 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  4794a4:	e1a00006 	mov	r0, r6
  4794a8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4794ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4794b0:	ebfc6044 	bl	3915c8 <_Z14GetVideoDriverv>
  4794b4:	e59f11d0 	ldr	r1, [pc, #464]	; 47968c <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x274>
  4794b8:	e3a020e4 	mov	r2, #228	; 0xe4
  4794bc:	e3a03001 	mov	r3, #1	; 0x1
  4794c0:	e08f1001 	add	r1, pc, r1
  4794c4:	e590a0c8 	ldr	sl, [r0, #200]
  4794c8:	e3a000d0 	mov	r0, #208	; 0xd0
  4794cc:	ebfc4b76 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4794d0:	e595c0d0 	ldr	ip, [r5, #208]
  4794d4:	e3a01000 	mov	r1, #0	; 0x0
  4794d8:	e59d201c 	ldr	r2, [sp, #28]
  4794dc:	e1a03001 	mov	r3, r1
  4794e0:	e58da004 	str	sl, [sp, #4]
  4794e4:	e58dc000 	str	ip, [sp]
  4794e8:	e59dc020 	ldr	ip, [sp, #32]
  4794ec:	e58d400c 	str	r4, [sp, #12]
  4794f0:	e58dc008 	str	ip, [sp, #8]
  4794f4:	e59dc024 	ldr	ip, [sp, #36]
  4794f8:	e58dc010 	str	ip, [sp, #16]
  4794fc:	e1a08000 	mov	r8, r0
  479500:	ebfff442 	bl	476610 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb>
  479504:	e595b0c8 	ldr	fp, [r5, #200]
  479508:	e59530cc 	ldr	r3, [r5, #204]
  47950c:	e15b0003 	cmp	fp, r3
  479510:	0a000008 	beq	479538 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x120>
  479514:	e35b0000 	cmp	fp, #0	; 0x0
  479518:	158b8000 	strne	r8, [fp]
  47951c:	1595b0c8 	ldrne	fp, [r5, #200]
  479520:	e28bb004 	add	fp, fp, #4	; 0x4
  479524:	e585b0c8 	str	fp, [r5, #200]
  479528:	e1a01008 	mov	r1, r8
  47952c:	e1a00006 	mov	r0, r6
  479530:	ebfff9ba 	bl	477c20 <_ZN14CStreamTexture16getLowResTextureEv>
  479534:	eaffffd8 	b	47949c <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x84>
  479538:	e28540c4 	add	r4, r5, #196	; 0xc4
  47953c:	e1a00004 	mov	r0, r4
  479540:	eb005cea 	bl	4908f0 <_ZNKSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE4sizeEv>
  479544:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  479548:	0a00004c 	beq	479680 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x268>
  47954c:	e1a00004 	mov	r0, r4
  479550:	eb005ce6 	bl	4908f0 <_ZNKSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE4sizeEv>
  479554:	e1a0a000 	mov	sl, r0
  479558:	e1a00004 	mov	r0, r4
  47955c:	eb005ce3 	bl	4908f0 <_ZNKSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE4sizeEv>
  479560:	e3500001 	cmp	r0, #1	; 0x1
  479564:	208aa000 	addcs	sl, sl, r0
  479568:	328aa001 	addcc	sl, sl, #1	; 0x1
  47956c:	e1a00004 	mov	r0, r4
  479570:	eb005cde 	bl	4908f0 <_ZNKSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE4sizeEv>
  479574:	e15a0000 	cmp	sl, r0
  479578:	33e04103 	mvncc	r4, #-1073741824	; 0xc0000000
  47957c:	2a000036 	bcs	47965c <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x244>
  479580:	e595a0c4 	ldr	sl, [r5, #196]
  479584:	e3540000 	cmp	r4, #0	; 0x0
  479588:	01a09004 	moveq	r9, r4
  47958c:	e06aa00b 	rsb	sl, sl, fp
  479590:	e1a0a14a 	asr	sl, sl, #2
  479594:	1a000034 	bne	47966c <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x254>
  479598:	e084310a 	add	r3, r4, sl, lsl #2
  47959c:	e3530000 	cmp	r3, #0	; 0x0
  4795a0:	1784810a 	strne	r8, [r4, sl, lsl #2]
  4795a4:	e59510c4 	ldr	r1, [r5, #196]
  4795a8:	e15b0001 	cmp	fp, r1
  4795ac:	01a03004 	moveq	r3, r4
  4795b0:	0a00000d 	beq	4795ec <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x1d4>
  4795b4:	e2810004 	add	r0, r1, #4	; 0x4
  4795b8:	e3a03000 	mov	r3, #0	; 0x0
  4795bc:	e060000b 	rsb	r0, r0, fp
  4795c0:	e3c00003 	bic	r0, r0, #3	; 0x3
  4795c4:	e2800004 	add	r0, r0, #4	; 0x4
  4795c8:	e0842003 	add	r2, r4, r3
  4795cc:	e3520000 	cmp	r2, #0	; 0x0
  4795d0:	17912003 	ldrne	r2, [r1, r3]
  4795d4:	17842003 	strne	r2, [r4, r3]
  4795d8:	e2833004 	add	r3, r3, #4	; 0x4
  4795dc:	e1530000 	cmp	r3, r0
  4795e0:	1afffff8 	bne	4795c8 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x1b0>
  4795e4:	e081b003 	add	fp, r1, r3
  4795e8:	e0843003 	add	r3, r4, r3
  4795ec:	e59510c8 	ldr	r1, [r5, #200]
  4795f0:	e283a004 	add	sl, r3, #4	; 0x4
  4795f4:	e15b0001 	cmp	fp, r1
  4795f8:	0a00000d 	beq	479634 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x21c>
  4795fc:	e1a0200b 	mov	r2, fp
  479600:	e1a0300a 	mov	r3, sl
  479604:	e3530000 	cmp	r3, #0	; 0x0
  479608:	15920000 	ldrne	r0, [r2]
  47960c:	e2822004 	add	r2, r2, #4	; 0x4
  479610:	15830000 	strne	r0, [r3]
  479614:	e1510002 	cmp	r1, r2
  479618:	e2833004 	add	r3, r3, #4	; 0x4
  47961c:	1afffff8 	bne	479604 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x1ec>
  479620:	e28b3004 	add	r3, fp, #4	; 0x4
  479624:	e0633001 	rsb	r3, r3, r1
  479628:	e3c33003 	bic	r3, r3, #3	; 0x3
  47962c:	e2833004 	add	r3, r3, #4	; 0x4
  479630:	e08aa003 	add	sl, sl, r3
  479634:	e59500c4 	ldr	r0, [r5, #196]
  479638:	e3500000 	cmp	r0, #0	; 0x0
  47963c:	0a000001 	beq	479648 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x230>
  479640:	e3a01000 	mov	r1, #0	; 0x0
  479644:	ebfc4b4d 	bl	38c380 <_Z10CustomFreePvi>
  479648:	e0849009 	add	r9, r4, r9
  47964c:	e585a0c8 	str	sl, [r5, #200]
  479650:	e58590cc 	str	r9, [r5, #204]
  479654:	e58540c4 	str	r4, [r5, #196]
  479658:	eaffffb2 	b	479528 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x110>
  47965c:	e3e04103 	mvn	r4, #-1073741824	; 0xc0000000
  479660:	e15a0004 	cmp	sl, r4
  479664:	31a0400a 	movcc	r4, sl
  479668:	eaffffc4 	b	479580 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x168>
  47966c:	e1a09104 	lsl	r9, r4, #2
  479670:	e1a00009 	mov	r0, r9
  479674:	ebfc4b3b 	bl	38c368 <_Z11CustomAllocj>
  479678:	e1a04000 	mov	r4, r0
  47967c:	eaffffc5 	b	479598 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x180>
  479680:	e59f0008 	ldr	r0, [pc, #8]	; 479690 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb+0x278>
  479684:	e08f0000 	add	r0, pc, r0
  479688:	eb1effa8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  47968c:	008bf2d8 	.word	0x008bf2d8
  479690:	008b0818 	.word	0x008b0818
