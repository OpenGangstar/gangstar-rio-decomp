/* _ZN21CStreamTextureManager13SetLightmapIdEif
 * CStreamTextureManager::SetLightmapId(int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10293
 * Address: 0x0047a244  Size: 0x3d4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 10293
 * Status: analysis listing
 */

0047a244 <_ZN21CStreamTextureManager13SetLightmapIdEif>:
  47a244:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47a248:	ed2d8b02 	vstmdb	sp!, {d8}
  47a24c:	edd07a01 	flds	s15, [r0, #4]
  47a250:	eef57ac0 	fcmpezs	s15
  47a254:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  47a258:	e1a04000 	mov	r4, r0
  47a25c:	e1a09001 	mov	r9, r1
  47a260:	ee082a10 	fmsr	s16, r2
  47a264:	eef1fa10 	fmstat
  47a268:	da000002 	ble	47a278 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x34>
  47a26c:	eeb58ac0 	fcmpezs	s16
  47a270:	eef1fa10 	fmstat
  47a274:	9a00007d 	bls	47a470 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x22c>
  47a278:	e5d43001 	ldrb	r3, [r4, #1]
  47a27c:	ed848a01 	fsts	s16, [r4, #4]
  47a280:	e1530009 	cmp	r3, r9
  47a284:	0a000048 	beq	47a3ac <_ZN21CStreamTextureManager13SetLightmapIdEif+0x168>
  47a288:	e1a07004 	mov	r7, r4
  47a28c:	e59f334c 	ldr	r3, [pc, #844]	; 47a5e0 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x39c>
  47a290:	e5c49001 	strb	r9, [r4, #1]
  47a294:	e08f3003 	add	r3, pc, r3
  47a298:	e58d3004 	str	r3, [sp, #4]
  47a29c:	e5b7608c 	ldr	r6, [r7, #140]!
  47a2a0:	e59f333c 	ldr	r3, [pc, #828]	; 47a5e4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3a0>
  47a2a4:	e59f833c 	ldr	r8, [pc, #828]	; 47a5e8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3a4>
  47a2a8:	e1570006 	cmp	r7, r6
  47a2ac:	e59fa338 	ldr	sl, [pc, #824]	; 47a5ec <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3a8>
  47a2b0:	e59f9338 	ldr	r9, [pc, #824]	; 47a5f0 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3ac>
  47a2b4:	e08f8008 	add	r8, pc, r8
  47a2b8:	e08fa00a 	add	sl, pc, sl
  47a2bc:	e58d3008 	str	r3, [sp, #8]
  47a2c0:	e08f9009 	add	r9, pc, r9
  47a2c4:	0a000038 	beq	47a3ac <_ZN21CStreamTextureManager13SetLightmapIdEif+0x168>
  47a2c8:	e5965008 	ldr	r5, [r6, #8]
  47a2cc:	e3550000 	cmp	r5, #0	; 0x0
  47a2d0:	0a000051 	beq	47a41c <_ZN21CStreamTextureManager13SetLightmapIdEif+0x1d8>
  47a2d4:	e1a00005 	mov	r0, r5
  47a2d8:	e3a01001 	mov	r1, #1	; 0x1
  47a2dc:	ebfc3257 	bl	386c40 <__aeabi_uwrite8+0x610>
  47a2e0:	e5950004 	ldr	r0, [r5, #4]
  47a2e4:	e3500000 	cmp	r0, #0	; 0x0
  47a2e8:	0a000053 	beq	47a43c <_ZN21CStreamTextureManager13SetLightmapIdEif+0x1f8>
  47a2ec:	e59f1300 	ldr	r1, [pc, #768]	; 47a5f4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3b0>
  47a2f0:	e3a02000 	mov	r2, #0	; 0x0
  47a2f4:	e08f1001 	add	r1, pc, r1
  47a2f8:	eb0b50d5 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  47a2fc:	e28d3018 	add	r3, sp, #24	; 0x18
  47a300:	e3a01000 	mov	r1, #0	; 0x0
  47a304:	e1a02001 	mov	r2, r1
  47a308:	e5231004 	str	r1, [r3, #-4]!
  47a30c:	e6ef1070 	uxtb	r1, r0
  47a310:	e1a00005 	mov	r0, r5
  47a314:	eb0c3011 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  47a318:	e59400c4 	ldr	r0, [r4, #196]
  47a31c:	e59410c8 	ldr	r1, [r4, #200]
  47a320:	e59d2014 	ldr	r2, [sp, #20]
  47a324:	eb005976 	bl	490904 <_ZSt7find_ifIN9__gnu_cxx17__normal_iteratorIPP14CStreamTextureSt6vectorIS3_13GameAllocatorIS3_EEEE12correspondToET_SB_SB_T0_>
  47a328:	e59430c8 	ldr	r3, [r4, #200]
  47a32c:	e1530000 	cmp	r3, r0
  47a330:	0a000006 	beq	47a350 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x10c>
  47a334:	e590b000 	ldr	fp, [r0]
  47a338:	e5d41001 	ldrb	r1, [r4, #1]
  47a33c:	e1a0000b 	mov	r0, fp
  47a340:	ebfff8d5 	bl	47869c <_ZN14CStreamTexture19updateLowResTextureEi>
  47a344:	e59b3084 	ldr	r3, [fp, #132]
  47a348:	e3530001 	cmp	r3, #1	; 0x1
  47a34c:	0a000043 	beq	47a460 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x21c>
  47a350:	e59db014 	ldr	fp, [sp, #20]
  47a354:	e35b0000 	cmp	fp, #0	; 0x0
  47a358:	0a000008 	beq	47a380 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x13c>
  47a35c:	e28b0004 	add	r0, fp, #4	; 0x4
  47a360:	e3a01001 	mov	r1, #1	; 0x1
  47a364:	ebfc3243 	bl	386c78 <__aeabi_uwrite8+0x648>
  47a368:	e3500000 	cmp	r0, #0	; 0x0
  47a36c:	1a000017 	bne	47a3d0 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x18c>
  47a370:	e1a0000b 	mov	r0, fp
  47a374:	e59b3000 	ldr	r3, [fp]
  47a378:	e1a0e00f 	mov	lr, pc
  47a37c:	e593f004 	ldr	pc, [r3, #4]
  47a380:	e5953000 	ldr	r3, [r5]
  47a384:	e3530002 	cmp	r3, #2	; 0x2
  47a388:	0a000020 	beq	47a410 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x1cc>
  47a38c:	e1a00005 	mov	r0, r5
  47a390:	e3a01001 	mov	r1, #1	; 0x1
  47a394:	ebfc3237 	bl	386c78 <__aeabi_uwrite8+0x648>
  47a398:	e3500000 	cmp	r0, #0	; 0x0
  47a39c:	0a000005 	beq	47a3b8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x174>
  47a3a0:	e5966000 	ldr	r6, [r6]
  47a3a4:	e1570006 	cmp	r7, r6
  47a3a8:	1affffc6 	bne	47a2c8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x84>
  47a3ac:	e28dd01c 	add	sp, sp, #28	; 0x1c
  47a3b0:	ecbd8b02 	vldmia	sp!, {d8}
  47a3b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47a3b8:	e1a00005 	mov	r0, r5
  47a3bc:	eb0b4400 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47a3c0:	e1a00005 	mov	r0, r5
  47a3c4:	ebfc48a6 	bl	38c664 <_ZdlPv>
  47a3c8:	e5966000 	ldr	r6, [r6]
  47a3cc:	eafffff4 	b	47a3a4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x160>
  47a3d0:	e59b1004 	ldr	r1, [fp, #4]
  47a3d4:	e3510001 	cmp	r1, #1	; 0x1
  47a3d8:	1affffe8 	bne	47a380 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x13c>
  47a3dc:	e59b0050 	ldr	r0, [fp, #80]
  47a3e0:	e3500000 	cmp	r0, #0	; 0x0
  47a3e4:	e58d0010 	str	r0, [sp, #16]
  47a3e8:	0a000001 	beq	47a3f4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x1b0>
  47a3ec:	e2800004 	add	r0, r0, #4	; 0x4
  47a3f0:	ebfc3212 	bl	386c40 <__aeabi_uwrite8+0x610>
  47a3f4:	e1a0000b 	mov	r0, fp
  47a3f8:	eb0b9550 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  47a3fc:	e28d0010 	add	r0, sp, #16	; 0x10
  47a400:	ebfde969 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  47a404:	e5953000 	ldr	r3, [r5]
  47a408:	e3530002 	cmp	r3, #2	; 0x2
  47a40c:	1affffde 	bne	47a38c <_ZN21CStreamTextureManager13SetLightmapIdEif+0x148>
  47a410:	e1a00005 	mov	r0, r5
  47a414:	eb0b4a75 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  47a418:	eaffffdb 	b	47a38c <_ZN21CStreamTextureManager13SetLightmapIdEif+0x148>
  47a41c:	e1a00008 	mov	r0, r8
  47a420:	e3a010a6 	mov	r1, #166	; 0xa6
  47a424:	e1a0200a 	mov	r2, sl
  47a428:	e1a03009 	mov	r3, r9
  47a42c:	ebfbdbd3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47a430:	e5950004 	ldr	r0, [r5, #4]
  47a434:	e3500000 	cmp	r0, #0	; 0x0
  47a438:	1affffab 	bne	47a2ec <_ZN21CStreamTextureManager13SetLightmapIdEif+0xa8>
  47a43c:	e59d3008 	ldr	r3, [sp, #8]
  47a440:	e3a010a6 	mov	r1, #166	; 0xa6
  47a444:	e59d0004 	ldr	r0, [sp, #4]
  47a448:	e08f2003 	add	r2, pc, r3
  47a44c:	e59f31a4 	ldr	r3, [pc, #420]	; 47a5f8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3b4>
  47a450:	e08f3003 	add	r3, pc, r3
  47a454:	ebfbdbc9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47a458:	e5950004 	ldr	r0, [r5, #4]
  47a45c:	eaffffa2 	b	47a2ec <_ZN21CStreamTextureManager13SetLightmapIdEif+0xa8>
  47a460:	e1a0100b 	mov	r1, fp
  47a464:	e1a00004 	mov	r0, r4
  47a468:	eb0000ec 	bl	47a820 <_ZN21CStreamTextureManager26AddHighResTexturesToReloadER14CStreamTexture>
  47a46c:	eaffffb7 	b	47a350 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x10c>
  47a470:	e59f3184 	ldr	r3, [pc, #388]	; 47a5fc <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3b8>
  47a474:	e1a08000 	mov	r8, r0
  47a478:	e59fa180 	ldr	sl, [pc, #384]	; 47a600 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3bc>
  47a47c:	e08f3003 	add	r3, pc, r3
  47a480:	e58d3004 	str	r3, [sp, #4]
  47a484:	e59f3178 	ldr	r3, [pc, #376]	; 47a604 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3c0>
  47a488:	e08fa00a 	add	sl, pc, sl
  47a48c:	e59fb174 	ldr	fp, [pc, #372]	; 47a608 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3c4>
  47a490:	e5b8708c 	ldr	r7, [r8, #140]!
  47a494:	e08f3003 	add	r3, pc, r3
  47a498:	e58d3008 	str	r3, [sp, #8]
  47a49c:	e08fb00b 	add	fp, pc, fp
  47a4a0:	e59f3164 	ldr	r3, [pc, #356]	; 47a60c <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3c8>
  47a4a4:	e58d300c 	str	r3, [sp, #12]
  47a4a8:	e1580007 	cmp	r8, r7
  47a4ac:	0affff71 	beq	47a278 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x34>
  47a4b0:	e5975008 	ldr	r5, [r7, #8]
  47a4b4:	e3550000 	cmp	r5, #0	; 0x0
  47a4b8:	0a00002d 	beq	47a574 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x330>
  47a4bc:	e1a00005 	mov	r0, r5
  47a4c0:	e3a01001 	mov	r1, #1	; 0x1
  47a4c4:	ebfc31dd 	bl	386c40 <__aeabi_uwrite8+0x610>
  47a4c8:	e5950004 	ldr	r0, [r5, #4]
  47a4cc:	e3500000 	cmp	r0, #0	; 0x0
  47a4d0:	0a00002f 	beq	47a594 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x350>
  47a4d4:	e59f1134 	ldr	r1, [pc, #308]	; 47a610 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3cc>
  47a4d8:	e3a02000 	mov	r2, #0	; 0x0
  47a4dc:	e28d6018 	add	r6, sp, #24	; 0x18
  47a4e0:	e08f1001 	add	r1, pc, r1
  47a4e4:	eb0b505a 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  47a4e8:	e3a03000 	mov	r3, #0	; 0x0
  47a4ec:	e1a02003 	mov	r2, r3
  47a4f0:	e5263004 	str	r3, [r6, #-4]!
  47a4f4:	e1a03006 	mov	r3, r6
  47a4f8:	e6ef1070 	uxtb	r1, r0
  47a4fc:	e1a00005 	mov	r0, r5
  47a500:	eb0c2f96 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  47a504:	e59400c4 	ldr	r0, [r4, #196]
  47a508:	e59410c8 	ldr	r1, [r4, #200]
  47a50c:	e59d2014 	ldr	r2, [sp, #20]
  47a510:	eb0058fb 	bl	490904 <_ZSt7find_ifIN9__gnu_cxx17__normal_iteratorIPP14CStreamTextureSt6vectorIS3_13GameAllocatorIS3_EEEE12correspondToET_SB_SB_T0_>
  47a514:	e59430c8 	ldr	r3, [r4, #200]
  47a518:	e1530000 	cmp	r3, r0
  47a51c:	0a000003 	beq	47a530 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x2ec>
  47a520:	e5900000 	ldr	r0, [r0]
  47a524:	e5903084 	ldr	r3, [r0, #132]
  47a528:	e3530001 	cmp	r3, #1	; 0x1
  47a52c:	0a000021 	beq	47a5b8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x374>
  47a530:	e1a00006 	mov	r0, r6
  47a534:	ebfde91c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  47a538:	e5953000 	ldr	r3, [r5]
  47a53c:	e3530002 	cmp	r3, #2	; 0x2
  47a540:	0a000023 	beq	47a5d4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x390>
  47a544:	e1a00005 	mov	r0, r5
  47a548:	e3a01001 	mov	r1, #1	; 0x1
  47a54c:	ebfc31c9 	bl	386c78 <__aeabi_uwrite8+0x648>
  47a550:	e3500000 	cmp	r0, #0	; 0x0
  47a554:	15977000 	ldrne	r7, [r7]
  47a558:	1affffd2 	bne	47a4a8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x264>
  47a55c:	e1a00005 	mov	r0, r5
  47a560:	eb0b4397 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47a564:	e1a00005 	mov	r0, r5
  47a568:	ebfc483d 	bl	38c664 <_ZdlPv>
  47a56c:	e5977000 	ldr	r7, [r7]
  47a570:	eaffffcc 	b	47a4a8 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x264>
  47a574:	e1a0000a 	mov	r0, sl
  47a578:	e3a010a6 	mov	r1, #166	; 0xa6
  47a57c:	e1a0200b 	mov	r2, fp
  47a580:	e59d3004 	ldr	r3, [sp, #4]
  47a584:	ebfbdb7d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47a588:	e5950004 	ldr	r0, [r5, #4]
  47a58c:	e3500000 	cmp	r0, #0	; 0x0
  47a590:	1affffcf 	bne	47a4d4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x290>
  47a594:	e59d300c 	ldr	r3, [sp, #12]
  47a598:	e3a010a6 	mov	r1, #166	; 0xa6
  47a59c:	e59d0008 	ldr	r0, [sp, #8]
  47a5a0:	e08f2003 	add	r2, pc, r3
  47a5a4:	e59f3068 	ldr	r3, [pc, #104]	; 47a614 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x3d0>
  47a5a8:	e08f3003 	add	r3, pc, r3
  47a5ac:	ebfbdb73 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47a5b0:	e5950004 	ldr	r0, [r5, #4]
  47a5b4:	eaffffc6 	b	47a4d4 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x290>
  47a5b8:	e5d41001 	ldrb	r1, [r4, #1]
  47a5bc:	ebfff87b 	bl	4787b0 <_ZN14CStreamTexture18updateAlphaTextureEi>
  47a5c0:	e1a00006 	mov	r0, r6
  47a5c4:	ebfde8f8 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  47a5c8:	e5953000 	ldr	r3, [r5]
  47a5cc:	e3530002 	cmp	r3, #2	; 0x2
  47a5d0:	1affffdb 	bne	47a544 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x300>
  47a5d4:	e1a00005 	mov	r0, r5
  47a5d8:	eb0b4a04 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  47a5dc:	eaffffd8 	b	47a544 <_ZN21CStreamTextureManager13SetLightmapIdEif+0x300>
  47a5e0:	008afb00 	.word	0x008afb00
  47a5e4:	008bf10c 	.word	0x008bf10c
  47a5e8:	008afae0 	.word	0x008afae0
  47a5ec:	008bf47c 	.word	0x008bf47c
  47a5f0:	008afb10 	.word	0x008afb10
  47a5f4:	008be524 	.word	0x008be524
  47a5f8:	008af980 	.word	0x008af980
  47a5fc:	008af954 	.word	0x008af954
  47a600:	008af90c 	.word	0x008af90c
  47a604:	008af900 	.word	0x008af900
  47a608:	008bf298 	.word	0x008bf298
  47a60c:	008befb4 	.word	0x008befb4
  47a610:	008be338 	.word	0x008be338
  47a614:	008af828 	.word	0x008af828
