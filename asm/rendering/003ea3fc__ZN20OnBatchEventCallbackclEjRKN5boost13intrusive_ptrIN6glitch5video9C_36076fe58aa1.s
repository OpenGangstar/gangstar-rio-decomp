/* _ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * OnBatchEventCallback::operator()(unsigned int, boost::intrusive_ptr<glitch::video::CMaterial> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26952
 * Address: 0x003ea3fc  Size: 0x40c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:OnBatchEventCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26952
 * Status: analysis listing
 */

003ea3fc <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  3ea3fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ea400:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3ea404:	e3a03000 	mov	r3, #0	; 0x0
  3ea408:	e59f43d4 	ldr	r4, [pc, #980]	; 3ea7e4 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3e8>
  3ea40c:	e58d2000 	str	r2, [sp]
  3ea410:	e58d0004 	str	r0, [sp, #4]
  3ea414:	e08f4004 	add	r4, pc, r4
  3ea418:	e5926000 	ldr	r6, [r2]
  3ea41c:	e58d3018 	str	r3, [sp, #24]
  3ea420:	e1560003 	cmp	r6, r3
  3ea424:	11a05006 	movne	r5, r6
  3ea428:	0a000062 	beq	3ea5b8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1bc>
  3ea42c:	e5960004 	ldr	r0, [r6, #4]
  3ea430:	e3500000 	cmp	r0, #0	; 0x0
  3ea434:	0a000079 	beq	3ea620 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x224>
  3ea438:	e3a02000 	mov	r2, #0	; 0x0
  3ea43c:	e3a01002 	mov	r1, #2	; 0x2
  3ea440:	e1a03002 	mov	r3, r2
  3ea444:	e28db018 	add	fp, sp, #24	; 0x18
  3ea448:	eb0d8f54 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3ea44c:	e1a0300b 	mov	r3, fp
  3ea450:	e3a02000 	mov	r2, #0	; 0x0
  3ea454:	e1a01000 	mov	r1, r0
  3ea458:	e1a00005 	mov	r0, r5
  3ea45c:	eb0e6fbf 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  3ea460:	e59d3018 	ldr	r3, [sp, #24]
  3ea464:	e3530000 	cmp	r3, #0	; 0x0
  3ea468:	0a000045 	beq	3ea584 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x188>
  3ea46c:	e1d353b4 	ldrh	r5, [r3, #52]
  3ea470:	ebfe9c54 	bl	3915c8 <_Z14GetVideoDriverv>
  3ea474:	e28d9014 	add	r9, sp, #20	; 0x14
  3ea478:	e1a01005 	mov	r1, r5
  3ea47c:	e59000c8 	ldr	r0, [r0, #200]
  3ea480:	eb0dbfca 	bl	75a3b0 <_ZNK6glitch5video15CTextureManager18getTextureFileNameEt>
  3ea484:	e28d2024 	add	r2, sp, #36	; 0x24
  3ea488:	e1a01000 	mov	r1, r0
  3ea48c:	e1a00009 	mov	r0, r9
  3ea490:	eb221121 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3ea494:	e59d2004 	ldr	r2, [sp, #4]
  3ea498:	e5923004 	ldr	r3, [r2, #4]
  3ea49c:	e3530000 	cmp	r3, #0	; 0x0
  3ea4a0:	1a000031 	bne	3ea56c <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x170>
  3ea4a4:	e59f333c 	ldr	r3, [pc, #828]	; 3ea7e8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3ec>
  3ea4a8:	e7948003 	ldr	r8, [r4, r3]
  3ea4ac:	e58d3008 	str	r3, [sp, #8]
  3ea4b0:	e5985008 	ldr	r5, [r8, #8]
  3ea4b4:	e3550000 	cmp	r5, #0	; 0x0
  3ea4b8:	02888004 	addeq	r8, r8, #4	; 0x4
  3ea4bc:	0a000019 	beq	3ea528 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x12c>
  3ea4c0:	e59da014 	ldr	sl, [sp, #20]
  3ea4c4:	e1a06004 	mov	r6, r4
  3ea4c8:	e51a700c 	ldr	r7, [sl, #-12]
  3ea4cc:	e5953010 	ldr	r3, [r5, #16]
  3ea4d0:	e1a0000a 	mov	r0, sl
  3ea4d4:	e1a08005 	mov	r8, r5
  3ea4d8:	e1a01003 	mov	r1, r3
  3ea4dc:	e513400c 	ldr	r4, [r3, #-12]
  3ea4e0:	e1540007 	cmp	r4, r7
  3ea4e4:	31a02004 	movcc	r2, r4
  3ea4e8:	21a02007 	movcs	r2, r7
  3ea4ec:	ebfe1a08 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3ea4f0:	e3a03001 	mov	r3, #1	; 0x1
  3ea4f4:	e3500000 	cmp	r0, #0	; 0x0
  3ea4f8:	00640007 	rsbeq	r0, r4, r7
  3ea4fc:	e3500000 	cmp	r0, #0	; 0x0
  3ea500:	b1a08005 	movlt	r8, r5
  3ea504:	a3a03000 	movge	r3, #0	; 0x0
  3ea508:	b5955008 	ldrlt	r5, [r5, #8]
  3ea50c:	a595500c 	ldrge	r5, [r5, #12]
  3ea510:	e3550000 	cmp	r5, #0	; 0x0
  3ea514:	1affffec 	bne	3ea4cc <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xd0>
  3ea518:	e3530000 	cmp	r3, #0	; 0x0
  3ea51c:	e1a04006 	mov	r4, r6
  3ea520:	01a00008 	moveq	r0, r8
  3ea524:	0a000006 	beq	3ea544 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x148>
  3ea528:	e59d2008 	ldr	r2, [sp, #8]
  3ea52c:	e7943002 	ldr	r3, [r4, r2]
  3ea530:	e593300c 	ldr	r3, [r3, #12]
  3ea534:	e1530008 	cmp	r3, r8
  3ea538:	0a000006 	beq	3ea558 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x15c>
  3ea53c:	e1a00008 	mov	r0, r8
  3ea540:	eb215360 	bl	c3f2c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x718c>
  3ea544:	e2800010 	add	r0, r0, #16	; 0x10
  3ea548:	e1a01009 	mov	r1, r9
  3ea54c:	eb220fa4 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  3ea550:	e3500000 	cmp	r0, #0	; 0x0
  3ea554:	aa000006 	bge	3ea574 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x178>
  3ea558:	e1a01008 	mov	r1, r8
  3ea55c:	e1a02009 	mov	r2, r9
  3ea560:	e3a00000 	mov	r0, #0	; 0x0
  3ea564:	eb00d15d 	bl	41eae0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x62c8>
  3ea568:	ea000001 	b	3ea574 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x178>
  3ea56c:	e3530001 	cmp	r3, #1	; 0x1
  3ea570:	0a000034 	beq	3ea648 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x24c>
  3ea574:	e59d0014 	ldr	r0, [sp, #20]
  3ea578:	e28d101c 	add	r1, sp, #28	; 0x1c
  3ea57c:	e240000c 	sub	r0, r0, #12	; 0xc
  3ea580:	eb220e7c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3ea584:	e59f3260 	ldr	r3, [pc, #608]	; 3ea7ec <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3f0>
  3ea588:	e7943003 	ldr	r3, [r4, r3]
  3ea58c:	e5d33000 	ldrb	r3, [r3]
  3ea590:	e3530000 	cmp	r3, #0	; 0x0
  3ea594:	0a000003 	beq	3ea5a8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1ac>
  3ea598:	eb0238e5 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  3ea59c:	e89d000a 	ldm	sp, {r1, r3}
  3ea5a0:	e5932004 	ldr	r2, [r3, #4]
  3ea5a4:	eb023c3a 	bl	479694 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi>
  3ea5a8:	e1a0000b 	mov	r0, fp
  3ea5ac:	eb0028fe 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3ea5b0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3ea5b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ea5b8:	e59f7230 	ldr	r7, [pc, #560]	; 3ea7f0 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3f4>
  3ea5bc:	e3a010a6 	mov	r1, #166	; 0xa6
  3ea5c0:	e59f822c 	ldr	r8, [pc, #556]	; 3ea7f4 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3f8>
  3ea5c4:	e59fa22c 	ldr	sl, [pc, #556]	; 3ea7f8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3fc>
  3ea5c8:	e08f7007 	add	r7, pc, r7
  3ea5cc:	e08f8008 	add	r8, pc, r8
  3ea5d0:	e1a00007 	mov	r0, r7
  3ea5d4:	e08fa00a 	add	sl, pc, sl
  3ea5d8:	e1a02008 	mov	r2, r8
  3ea5dc:	e1a0300a 	mov	r3, sl
  3ea5e0:	ebfe1b66 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ea5e4:	e59d2000 	ldr	r2, [sp]
  3ea5e8:	e5926000 	ldr	r6, [r2]
  3ea5ec:	e3560000 	cmp	r6, #0	; 0x0
  3ea5f0:	e1a05006 	mov	r5, r6
  3ea5f4:	1affff8c 	bne	3ea42c <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x30>
  3ea5f8:	e1a00007 	mov	r0, r7
  3ea5fc:	e1a0300a 	mov	r3, sl
  3ea600:	e1a02008 	mov	r2, r8
  3ea604:	e3a010a6 	mov	r1, #166	; 0xa6
  3ea608:	ebfe1b5c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ea60c:	e59d3000 	ldr	r3, [sp]
  3ea610:	e5936000 	ldr	r6, [r3]
  3ea614:	e5960004 	ldr	r0, [r6, #4]
  3ea618:	e3500000 	cmp	r0, #0	; 0x0
  3ea61c:	1affff85 	bne	3ea438 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3c>
  3ea620:	e59f01d4 	ldr	r0, [pc, #468]	; 3ea7fc <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x400>
  3ea624:	e3a010a6 	mov	r1, #166	; 0xa6
  3ea628:	e59f21d0 	ldr	r2, [pc, #464]	; 3ea800 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x404>
  3ea62c:	e59f31d0 	ldr	r3, [pc, #464]	; 3ea804 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x408>
  3ea630:	e08f0000 	add	r0, pc, r0
  3ea634:	e08f2002 	add	r2, pc, r2
  3ea638:	e08f3003 	add	r3, pc, r3
  3ea63c:	ebfe1b4f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ea640:	e5960004 	ldr	r0, [r6, #4]
  3ea644:	eaffff7b 	b	3ea438 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3c>
  3ea648:	e59f3198 	ldr	r3, [pc, #408]	; 3ea7e8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3ec>
  3ea64c:	e58d3008 	str	r3, [sp, #8]
  3ea650:	e7943003 	ldr	r3, [r4, r3]
  3ea654:	e2838004 	add	r8, r3, #4	; 0x4
  3ea658:	e5935008 	ldr	r5, [r3, #8]
  3ea65c:	e3550000 	cmp	r5, #0	; 0x0
  3ea660:	0a000019 	beq	3ea6cc <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2d0>
  3ea664:	e1a07004 	mov	r7, r4
  3ea668:	e5952010 	ldr	r2, [r5, #16]
  3ea66c:	e59d3014 	ldr	r3, [sp, #20]
  3ea670:	e1a00002 	mov	r0, r2
  3ea674:	e512600c 	ldr	r6, [r2, #-12]
  3ea678:	e1a01003 	mov	r1, r3
  3ea67c:	e513400c 	ldr	r4, [r3, #-12]
  3ea680:	e1540006 	cmp	r4, r6
  3ea684:	31a02004 	movcc	r2, r4
  3ea688:	21a02006 	movcs	r2, r6
  3ea68c:	ebfe19a0 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3ea690:	e2851010 	add	r1, r5, #16	; 0x10
  3ea694:	e2503000 	subs	r3, r0, #0	; 0x0
  3ea698:	e1a00009 	mov	r0, r9
  3ea69c:	00643006 	rsbeq	r3, r4, r6
  3ea6a0:	e3530000 	cmp	r3, #0	; 0x0
  3ea6a4:	b595500c 	ldrlt	r5, [r5, #12]
  3ea6a8:	ba000004 	blt	3ea6c0 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2c4>
  3ea6ac:	eb220f4c 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  3ea6b0:	e3500000 	cmp	r0, #0	; 0x0
  3ea6b4:	aa000026 	bge	3ea754 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x358>
  3ea6b8:	e1a08005 	mov	r8, r5
  3ea6bc:	e5955008 	ldr	r5, [r5, #8]
  3ea6c0:	e3550000 	cmp	r5, #0	; 0x0
  3ea6c4:	1affffe7 	bne	3ea668 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x26c>
  3ea6c8:	e1a04007 	mov	r4, r7
  3ea6cc:	e1a05008 	mov	r5, r8
  3ea6d0:	e59d2008 	ldr	r2, [sp, #8]
  3ea6d4:	e7947002 	ldr	r7, [r4, r2]
  3ea6d8:	e597600c 	ldr	r6, [r7, #12]
  3ea6dc:	e1560005 	cmp	r6, r5
  3ea6e0:	11a06005 	movne	r6, r5
  3ea6e4:	0a000032 	beq	3ea7b4 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3b8>
  3ea6e8:	e1580006 	cmp	r8, r6
  3ea6ec:	0affffa0 	beq	3ea574 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x178>
  3ea6f0:	e58db00c 	str	fp, [sp, #12]
  3ea6f4:	e28d9020 	add	r9, sp, #32	; 0x20
  3ea6f8:	e59db008 	ldr	fp, [sp, #8]
  3ea6fc:	e1a00006 	mov	r0, r6
  3ea700:	eb2152d6 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  3ea704:	e794500b 	ldr	r5, [r4, fp]
  3ea708:	e2851004 	add	r1, r5, #4	; 0x4
  3ea70c:	e1a07000 	mov	r7, r0
  3ea710:	e1a00006 	mov	r0, r6
  3ea714:	eb215390 	bl	c3f55c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7420>
  3ea718:	e1a01009 	mov	r1, r9
  3ea71c:	e1a06007 	mov	r6, r7
  3ea720:	e1a0a000 	mov	sl, r0
  3ea724:	e5900010 	ldr	r0, [r0, #16]
  3ea728:	e240000c 	sub	r0, r0, #12	; 0xc
  3ea72c:	eb220e11 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3ea730:	e1a0000a 	mov	r0, sl
  3ea734:	ebfe87ca 	bl	38c664 <_ZdlPv>
  3ea738:	e5953014 	ldr	r3, [r5, #20]
  3ea73c:	e1580007 	cmp	r8, r7
  3ea740:	e2433001 	sub	r3, r3, #1	; 0x1
  3ea744:	e5853014 	str	r3, [r5, #20]
  3ea748:	1affffeb 	bne	3ea6fc <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x300>
  3ea74c:	e59db00c 	ldr	fp, [sp, #12]
  3ea750:	eaffff87 	b	3ea574 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x178>
  3ea754:	e1a04007 	mov	r4, r7
  3ea758:	e5956008 	ldr	r6, [r5, #8]
  3ea75c:	e595700c 	ldr	r7, [r5, #12]
  3ea760:	ea000006 	b	3ea780 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x384>
  3ea764:	e2860010 	add	r0, r6, #16	; 0x10
  3ea768:	e1a01009 	mov	r1, r9
  3ea76c:	eb220f1c 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  3ea770:	e3500000 	cmp	r0, #0	; 0x0
  3ea774:	a1a05006 	movge	r5, r6
  3ea778:	b596600c 	ldrlt	r6, [r6, #12]
  3ea77c:	a5966008 	ldrge	r6, [r6, #8]
  3ea780:	e3560000 	cmp	r6, #0	; 0x0
  3ea784:	1afffff6 	bne	3ea764 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x368>
  3ea788:	ea000006 	b	3ea7a8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3ac>
  3ea78c:	e2871010 	add	r1, r7, #16	; 0x10
  3ea790:	e1a00009 	mov	r0, r9
  3ea794:	eb220f12 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  3ea798:	e3500000 	cmp	r0, #0	; 0x0
  3ea79c:	b1a08007 	movlt	r8, r7
  3ea7a0:	a597700c 	ldrge	r7, [r7, #12]
  3ea7a4:	b5977008 	ldrlt	r7, [r7, #8]
  3ea7a8:	e3570000 	cmp	r7, #0	; 0x0
  3ea7ac:	1afffff6 	bne	3ea78c <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x390>
  3ea7b0:	eaffffc6 	b	3ea6d0 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2d4>
  3ea7b4:	e2873004 	add	r3, r7, #4	; 0x4
  3ea7b8:	e1580003 	cmp	r8, r3
  3ea7bc:	1affffc9 	bne	3ea6e8 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2ec>
  3ea7c0:	e1a00007 	mov	r0, r7
  3ea7c4:	e5971008 	ldr	r1, [r7, #8]
  3ea7c8:	eb009263 	bl	40f15c <_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE>
  3ea7cc:	e3a03000 	mov	r3, #0	; 0x0
  3ea7d0:	e5878010 	str	r8, [r7, #16]
  3ea7d4:	e587800c 	str	r8, [r7, #12]
  3ea7d8:	e5873014 	str	r3, [r7, #20]
  3ea7dc:	e5873008 	str	r3, [r7, #8]
  3ea7e0:	eaffff63 	b	3ea574 <_ZN20OnBatchEventCallbackclEjRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x178>
  3ea7e4:	00a9b090 	.word	0x00a9b090
  3ea7e8:	00003368 	.word	0x00003368
  3ea7ec:	00001c18 	.word	0x00001c18
  3ea7f0:	0093f7cc 	.word	0x0093f7cc
  3ea7f4:	00944f5c 	.word	0x00944f5c
  3ea7f8:	0093f7fc 	.word	0x0093f7fc
  3ea7fc:	0093f764 	.word	0x0093f764
  3ea800:	00944f48 	.word	0x00944f48
  3ea804:	0093f798 	.word	0x0093f798
