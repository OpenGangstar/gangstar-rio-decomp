/* _ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff
 * CustomSkyBoxSceneNode::setSkyColor(SkyBoxColors&, float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29533
 * Address: 0x00474510  Size: 0x474
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 29533
 * Status: analysis listing
 */

00474510 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff>:
  474510:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  474514:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  474518:	e1a09000 	mov	r9, r0
  47451c:	ee082a10 	fmsr	s16, r2
  474520:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  474524:	e1a0a001 	mov	sl, r1
  474528:	e5992168 	ldr	r2, [r9, #360]
  47452c:	e28d0024 	add	r0, sp, #36	; 0x24
  474530:	ee083a90 	fmsr	s17, r3
  474534:	ed9d9a18 	flds	s18, [sp, #96]
  474538:	e1a01002 	mov	r1, r2
  47453c:	eddd9a19 	flds	s19, [sp, #100]
  474540:	e5923000 	ldr	r3, [r2]
  474544:	e1a0e00f 	mov	lr, pc
  474548:	e593f0f8 	ldr	pc, [r3, #248]
  47454c:	e59d3024 	ldr	r3, [sp, #36]
  474550:	e3530000 	cmp	r3, #0	; 0x0
  474554:	0a0000c9 	beq	474880 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x370>
  474558:	e1a01003 	mov	r1, r3
  47455c:	e28d0020 	add	r0, sp, #32	; 0x20
  474560:	e5933000 	ldr	r3, [r3]
  474564:	e3a02000 	mov	r2, #0	; 0x0
  474568:	e1a0e00f 	mov	lr, pc
  47456c:	e593f014 	ldr	pc, [r3, #20]
  474570:	e59d3020 	ldr	r3, [sp, #32]
  474574:	e3530000 	cmp	r3, #0	; 0x0
  474578:	0a0000ca 	beq	4748a8 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x398>
  47457c:	e5930008 	ldr	r0, [r3, #8]
  474580:	e3500000 	cmp	r0, #0	; 0x0
  474584:	e58d001c 	str	r0, [sp, #28]
  474588:	0a0000d3 	beq	4748dc <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x3cc>
  47458c:	e3a01001 	mov	r1, #1	; 0x1
  474590:	ebfc49aa 	bl	386c40 <__aeabi_uwrite8+0x610>
  474594:	e59d001c 	ldr	r0, [sp, #28]
  474598:	e3500000 	cmp	r0, #0	; 0x0
  47459c:	0a0000ce 	beq	4748dc <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x3cc>
  4745a0:	e3a01012 	mov	r1, #18	; 0x12
  4745a4:	e2802014 	add	r2, r0, #20	; 0x14
  4745a8:	e5903010 	ldr	r3, [r0, #16]
  4745ac:	eb0b2b7a 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  4745b0:	e1a04000 	mov	r4, r0
  4745b4:	e5900000 	ldr	r0, [r0]
  4745b8:	e3500000 	cmp	r0, #0	; 0x0
  4745bc:	0a0000d7 	beq	474920 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x410>
  4745c0:	e3a02000 	mov	r2, #0	; 0x0
  4745c4:	e3e03000 	mvn	r3, #0	; 0x0
  4745c8:	e3a01005 	mov	r1, #5	; 0x5
  4745cc:	e2896f4b 	add	r6, r9, #300	; 0x12c
  4745d0:	eb0b32eb 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  4745d4:	e5945004 	ldr	r5, [r4, #4]
  4745d8:	e3e03000 	mvn	r3, #0	; 0x0
  4745dc:	e3a07007 	mov	r7, #7	; 0x7
  4745e0:	e1a08003 	mov	r8, r3
  4745e4:	e28db014 	add	fp, sp, #20	; 0x14
  4745e8:	e28a2008 	add	r2, sl, #8	; 0x8
  4745ec:	e5cd3018 	strb	r3, [sp, #24]
  4745f0:	e58d200c 	str	r2, [sp, #12]
  4745f4:	e28a200c 	add	r2, sl, #12	; 0xc
  4745f8:	e5cd3019 	strb	r3, [sp, #25]
  4745fc:	e58d2008 	str	r2, [sp, #8]
  474600:	e28a2010 	add	r2, sl, #16	; 0x10
  474604:	e5cd301a 	strb	r3, [sp, #26]
  474608:	e58d2004 	str	r2, [sp, #4]
  47460c:	e28d2018 	add	r2, sp, #24	; 0x18
  474610:	e5cd301b 	strb	r3, [sp, #27]
  474614:	e58d2000 	str	r2, [sp]
  474618:	e0805005 	add	r5, r0, r5
  47461c:	e3570006 	cmp	r7, #6	; 0x6
  474620:	e5cd8014 	strb	r8, [sp, #20]
  474624:	e5cd8015 	strb	r8, [sp, #21]
  474628:	e5cd8016 	strb	r8, [sp, #22]
  47462c:	e5cd8017 	strb	r8, [sp, #23]
  474630:	0a000081 	beq	47483c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x32c>
  474634:	e3570007 	cmp	r7, #7	; 0x7
  474638:	0a00007c 	beq	474830 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x320>
  47463c:	e3570005 	cmp	r7, #5	; 0x5
  474640:	0a000073 	beq	474814 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x304>
  474644:	ee687a29 	fmuls	s15, s16, s19
  474648:	e1a0000b 	mov	r0, fp
  47464c:	e59d1004 	ldr	r1, [sp, #4]
  474650:	e59d2000 	ldr	r2, [sp]
  474654:	ee173a90 	fmrs	r3, s15
  474658:	eb056bd3 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  47465c:	e4162004 	ldr	r2, [r6], #-4
  474660:	e3520000 	cmp	r2, #0	; 0x0
  474664:	0a000010 	beq	4746ac <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x19c>
  474668:	e892000c 	ldm	r2, {r2, r3}
  47466c:	e0623003 	rsb	r3, r2, r3
  474670:	e1b03123 	lsrs	r3, r3, #2
  474674:	0a00000c 	beq	4746ac <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x19c>
  474678:	e3a03000 	mov	r3, #0	; 0x0
  47467c:	e7921103 	ldr	r1, [r2, r3, lsl #2]
  474680:	e2833001 	add	r3, r3, #1	; 0x1
  474684:	e1d420be 	ldrh	r2, [r4, #14]
  474688:	e0020291 	mul	r2, r1, r2
  47468c:	e59d1014 	ldr	r1, [sp, #20]
  474690:	e7851002 	str	r1, [r5, r2]
  474694:	e5962004 	ldr	r2, [r6, #4]
  474698:	e5921004 	ldr	r1, [r2, #4]
  47469c:	e5922000 	ldr	r2, [r2]
  4746a0:	e0621001 	rsb	r1, r2, r1
  4746a4:	e1530141 	cmp	r3, r1, asr #2
  4746a8:	3afffff3 	bcc	47467c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x16c>
  4746ac:	e2477001 	sub	r7, r7, #1	; 0x1
  4746b0:	e59d3014 	ldr	r3, [sp, #20]
  4746b4:	e3570003 	cmp	r7, #3	; 0x3
  4746b8:	e58d3018 	str	r3, [sp, #24]
  4746bc:	1affffd6 	bne	47461c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x10c>
  4746c0:	e2896e11 	add	r6, r9, #272	; 0x110
  4746c4:	e3a07000 	mov	r7, #0	; 0x0
  4746c8:	e3e08000 	mvn	r8, #0	; 0x0
  4746cc:	e28d9010 	add	r9, sp, #16	; 0x10
  4746d0:	e28db018 	add	fp, sp, #24	; 0x18
  4746d4:	e28a201c 	add	r2, sl, #28	; 0x1c
  4746d8:	e28a3018 	add	r3, sl, #24	; 0x18
  4746dc:	e58d2008 	str	r2, [sp, #8]
  4746e0:	e58d3004 	str	r3, [sp, #4]
  4746e4:	e28a2014 	add	r2, sl, #20	; 0x14
  4746e8:	e58d2000 	str	r2, [sp]
  4746ec:	e3570002 	cmp	r7, #2	; 0x2
  4746f0:	e5cd8010 	strb	r8, [sp, #16]
  4746f4:	e5cd8011 	strb	r8, [sp, #17]
  4746f8:	e5cd8012 	strb	r8, [sp, #18]
  4746fc:	e5cd8013 	strb	r8, [sp, #19]
  474700:	0a000040 	beq	474808 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2f8>
  474704:	e3570003 	cmp	r7, #3	; 0x3
  474708:	0a000037 	beq	4747ec <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2dc>
  47470c:	e3570001 	cmp	r7, #1	; 0x1
  474710:	0a00002e 	beq	4747d0 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2c0>
  474714:	e59a3020 	ldr	r3, [sl, #32]
  474718:	e58d3010 	str	r3, [sp, #16]
  47471c:	e4963004 	ldr	r3, [r6], #4
  474720:	e3530000 	cmp	r3, #0	; 0x0
  474724:	0a000011 	beq	474770 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x260>
  474728:	e5931004 	ldr	r1, [r3, #4]
  47472c:	e5932000 	ldr	r2, [r3]
  474730:	e0623001 	rsb	r3, r2, r1
  474734:	e1b03123 	lsrs	r3, r3, #2
  474738:	0a00000c 	beq	474770 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x260>
  47473c:	e3a03000 	mov	r3, #0	; 0x0
  474740:	e7921103 	ldr	r1, [r2, r3, lsl #2]
  474744:	e2833001 	add	r3, r3, #1	; 0x1
  474748:	e1d420be 	ldrh	r2, [r4, #14]
  47474c:	e0020291 	mul	r2, r1, r2
  474750:	e59d1010 	ldr	r1, [sp, #16]
  474754:	e7851002 	str	r1, [r5, r2]
  474758:	e5162004 	ldr	r2, [r6, #-4]
  47475c:	e5921004 	ldr	r1, [r2, #4]
  474760:	e5922000 	ldr	r2, [r2]
  474764:	e0621001 	rsb	r1, r2, r1
  474768:	e1530141 	cmp	r3, r1, asr #2
  47476c:	3afffff3 	bcc	474740 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x230>
  474770:	e2877001 	add	r7, r7, #1	; 0x1
  474774:	e59d3010 	ldr	r3, [sp, #16]
  474778:	e3570004 	cmp	r7, #4	; 0x4
  47477c:	e58d3018 	str	r3, [sp, #24]
  474780:	1affffd9 	bne	4746ec <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x1dc>
  474784:	e3550000 	cmp	r5, #0	; 0x0
  474788:	0a000003 	beq	47479c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x28c>
  47478c:	e5940000 	ldr	r0, [r4]
  474790:	e3500000 	cmp	r0, #0	; 0x0
  474794:	0a00002f 	beq	474858 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x348>
  474798:	ebfc539f 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  47479c:	e28d001c 	add	r0, sp, #28	; 0x1c
  4747a0:	ebfe00c7 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  4747a4:	e59d0020 	ldr	r0, [sp, #32]
  4747a8:	e3500000 	cmp	r0, #0	; 0x0
  4747ac:	0a000000 	beq	4747b4 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2a4>
  4747b0:	ebfc5389 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4747b4:	e59d0024 	ldr	r0, [sp, #36]
  4747b8:	e3500000 	cmp	r0, #0	; 0x0
  4747bc:	0a000000 	beq	4747c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2b4>
  4747c0:	ebfc5385 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4747c4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4747c8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4747cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4747d0:	ee687a28 	fmuls	s15, s16, s17
  4747d4:	e1a00009 	mov	r0, r9
  4747d8:	e59d1008 	ldr	r1, [sp, #8]
  4747dc:	e1a0200b 	mov	r2, fp
  4747e0:	ee173a90 	fmrs	r3, s15
  4747e4:	eb056b70 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  4747e8:	eaffffcb 	b	47471c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x20c>
  4747ec:	e59d1000 	ldr	r1, [sp]
  4747f0:	e1a00009 	mov	r0, r9
  4747f4:	ee687a09 	fmuls	s15, s16, s18
  4747f8:	e1a0200b 	mov	r2, fp
  4747fc:	ee173a90 	fmrs	r3, s15
  474800:	eb056b69 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  474804:	eaffffc4 	b	47471c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x20c>
  474808:	e1a00009 	mov	r0, r9
  47480c:	e59d1004 	ldr	r1, [sp, #4]
  474810:	eafffff7 	b	4747f4 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x2e4>
  474814:	ee687a09 	fmuls	s15, s16, s18
  474818:	e1a0000b 	mov	r0, fp
  47481c:	e59d1008 	ldr	r1, [sp, #8]
  474820:	e59d2000 	ldr	r2, [sp]
  474824:	ee173a90 	fmrs	r3, s15
  474828:	eb056b5f 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  47482c:	eaffff8a 	b	47465c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x14c>
  474830:	e59a3004 	ldr	r3, [sl, #4]
  474834:	e58d3014 	str	r3, [sp, #20]
  474838:	eaffff87 	b	47465c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x14c>
  47483c:	ee687a28 	fmuls	s15, s16, s17
  474840:	e1a0000b 	mov	r0, fp
  474844:	e59d100c 	ldr	r1, [sp, #12]
  474848:	e59d2000 	ldr	r2, [sp]
  47484c:	ee173a90 	fmrs	r3, s15
  474850:	eb056b55 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  474854:	eaffff80 	b	47465c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x14c>
  474858:	e59f00e8 	ldr	r0, [pc, #232]	; 474948 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x438>
  47485c:	e3a010a6 	mov	r1, #166	; 0xa6
  474860:	e59f20e4 	ldr	r2, [pc, #228]	; 47494c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x43c>
  474864:	e59f30e4 	ldr	r3, [pc, #228]	; 474950 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x440>
  474868:	e08f0000 	add	r0, pc, r0
  47486c:	e08f2002 	add	r2, pc, r2
  474870:	e08f3003 	add	r3, pc, r3
  474874:	ebfbf2c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474878:	e5940000 	ldr	r0, [r4]
  47487c:	eaffffc5 	b	474798 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x288>
  474880:	e59f00cc 	ldr	r0, [pc, #204]	; 474954 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x444>
  474884:	e3a010a6 	mov	r1, #166	; 0xa6
  474888:	e59f20c8 	ldr	r2, [pc, #200]	; 474958 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x448>
  47488c:	e59f30c8 	ldr	r3, [pc, #200]	; 47495c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x44c>
  474890:	e08f0000 	add	r0, pc, r0
  474894:	e08f2002 	add	r2, pc, r2
  474898:	e08f3003 	add	r3, pc, r3
  47489c:	ebfbf2b7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4748a0:	e59d3024 	ldr	r3, [sp, #36]
  4748a4:	eaffff2b 	b	474558 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x48>
  4748a8:	e59f00b0 	ldr	r0, [pc, #176]	; 474960 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x450>
  4748ac:	e3a010a6 	mov	r1, #166	; 0xa6
  4748b0:	e59f20ac 	ldr	r2, [pc, #172]	; 474964 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x454>
  4748b4:	e59f30ac 	ldr	r3, [pc, #172]	; 474968 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x458>
  4748b8:	e08f0000 	add	r0, pc, r0
  4748bc:	e08f2002 	add	r2, pc, r2
  4748c0:	e08f3003 	add	r3, pc, r3
  4748c4:	ebfbf2ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4748c8:	e59d3020 	ldr	r3, [sp, #32]
  4748cc:	e5930008 	ldr	r0, [r3, #8]
  4748d0:	e3500000 	cmp	r0, #0	; 0x0
  4748d4:	e58d001c 	str	r0, [sp, #28]
  4748d8:	1affff2b 	bne	47458c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x7c>
  4748dc:	e59f0088 	ldr	r0, [pc, #136]	; 47496c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x45c>
  4748e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4748e4:	e59f2084 	ldr	r2, [pc, #132]	; 474970 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x460>
  4748e8:	e59f3084 	ldr	r3, [pc, #132]	; 474974 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x464>
  4748ec:	e08f0000 	add	r0, pc, r0
  4748f0:	e08f2002 	add	r2, pc, r2
  4748f4:	e08f3003 	add	r3, pc, r3
  4748f8:	ebfbf2a0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4748fc:	e59d001c 	ldr	r0, [sp, #28]
  474900:	e3a01012 	mov	r1, #18	; 0x12
  474904:	e2802014 	add	r2, r0, #20	; 0x14
  474908:	e5903010 	ldr	r3, [r0, #16]
  47490c:	eb0b2aa2 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  474910:	e1a04000 	mov	r4, r0
  474914:	e5900000 	ldr	r0, [r0]
  474918:	e3500000 	cmp	r0, #0	; 0x0
  47491c:	1affff27 	bne	4745c0 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0xb0>
  474920:	e59f0050 	ldr	r0, [pc, #80]	; 474978 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x468>
  474924:	e3a010a6 	mov	r1, #166	; 0xa6
  474928:	e59f204c 	ldr	r2, [pc, #76]	; 47497c <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x46c>
  47492c:	e59f304c 	ldr	r3, [pc, #76]	; 474980 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0x470>
  474930:	e08f0000 	add	r0, pc, r0
  474934:	e08f2002 	add	r2, pc, r2
  474938:	e08f3003 	add	r3, pc, r3
  47493c:	ebfbf28f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474940:	e5940000 	ldr	r0, [r4]
  474944:	eaffff1d 	b	4745c0 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff+0xb0>
  474948:	008b552c 	.word	0x008b552c
  47494c:	008c4e18 	.word	0x008c4e18
  474950:	008b5560 	.word	0x008b5560
  474954:	008b5504 	.word	0x008b5504
  474958:	008c4fc0 	.word	0x008c4fc0
  47495c:	008b5538 	.word	0x008b5538
  474960:	008b54dc 	.word	0x008b54dc
  474964:	008c4fe8 	.word	0x008c4fe8
  474968:	008b5510 	.word	0x008b5510
  47496c:	008b54a8 	.word	0x008b54a8
  474970:	008c4d3c 	.word	0x008c4d3c
  474974:	008b54dc 	.word	0x008b54dc
  474978:	008b5464 	.word	0x008b5464
  47497c:	008c4d50 	.word	0x008c4d50
  474980:	008b5498 	.word	0x008b5498
