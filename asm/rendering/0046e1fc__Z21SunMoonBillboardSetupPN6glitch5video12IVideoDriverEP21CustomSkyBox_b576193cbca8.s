/* _Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb
 * SunMoonBillboardSetup(glitch::video::IVideoDriver*, CustomSkyBoxSceneNode*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21034
 * Address: 0x0046e1fc  Size: 0x510
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunMoonBillboardSetup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21034
 * Status: analysis listing
 */

0046e1fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb>:
  46e1fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46e200:	ed2d8b02 	vstmdb	sp!, {d8}
  46e204:	e59f13b8 	ldr	r1, [pc, #952]	; 46e5c4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3c8>
  46e208:	eddf7aeb 	flds	s15, [pc, #940]
  46e20c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  46e210:	e1a0b000 	mov	fp, r0
  46e214:	e08f1001 	add	r1, pc, r1
  46e218:	e3a00f79 	mov	r0, #484	; 0x1e4
  46e21c:	e58d2010 	str	r2, [sp, #16]
  46e220:	e3a02038 	mov	r2, #56	; 0x38
  46e224:	e58d3014 	str	r3, [sp, #20]
  46e228:	e3a03001 	mov	r3, #1	; 0x1
  46e22c:	ed9f8ae3 	flds	s16, [pc, #908]
  46e230:	edcd7a0f 	fsts	s15, [sp, #60]
  46e234:	edcd7a0e 	fsts	s15, [sp, #56]
  46e238:	e08d9002 	add	r9, sp, r2
  46e23c:	ed8d8a0b 	fsts	s16, [sp, #44]
  46e240:	ed8d8a0c 	fsts	s16, [sp, #48]
  46e244:	ed8d8a0d 	fsts	s16, [sp, #52]
  46e248:	ebfc7817 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46e24c:	e59f5374 	ldr	r5, [pc, #884]	; 46e5c8 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3cc>
  46e250:	e3a07000 	mov	r7, #0	; 0x0
  46e254:	e59f2370 	ldr	r2, [pc, #880]	; 46e5cc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3d0>
  46e258:	e1a03007 	mov	r3, r7
  46e25c:	e08f5005 	add	r5, pc, r5
  46e260:	e59fe368 	ldr	lr, [pc, #872]	; 46e5d0 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3d4>
  46e264:	e28d8018 	add	r8, sp, #24	; 0x18
  46e268:	e795c002 	ldr	ip, [r5, r2]
  46e26c:	e1a0200b 	mov	r2, fp
  46e270:	e795e00e 	ldr	lr, [r5, lr]
  46e274:	e59ca03c 	ldr	sl, [ip, #60]
  46e278:	e28ee008 	add	lr, lr, #8	; 0x8
  46e27c:	e2801f77 	add	r1, r0, #476	; 0x1dc
  46e280:	e2806004 	add	r6, r0, #4	; 0x4
  46e284:	e1a04000 	mov	r4, r0
  46e288:	e5817004 	str	r7, [r1, #4]
  46e28c:	e28c1004 	add	r1, ip, #4	; 0x4
  46e290:	e580e1dc 	str	lr, [r0, #476]
  46e294:	e580a004 	str	sl, [r0, #4]
  46e298:	e59ce040 	ldr	lr, [ip, #64]
  46e29c:	e51ac00c 	ldr	ip, [sl, #-12]
  46e2a0:	e28da050 	add	sl, sp, #80	; 0x50
  46e2a4:	e786e00c 	str	lr, [r6, ip]
  46e2a8:	e28dc02c 	add	ip, sp, #44	; 0x2c
  46e2ac:	e58d9004 	str	r9, [sp, #4]
  46e2b0:	e58dc000 	str	ip, [sp]
  46e2b4:	e3e0c000 	mvn	ip, #0	; 0x0
  46e2b8:	e58dc008 	str	ip, [sp, #8]
  46e2bc:	e58dc00c 	str	ip, [sp, #12]
  46e2c0:	eb0846fe 	bl	67fec0 <_ZN6glitch5scene19CBillboardSceneNodeC2EPNS_5video12IVideoDriverEiRKNS_4core8vector3dIfEERKNS5_11dimension2dIfEENS2_6SColorESE_>
  46e2c4:	e59f1308 	ldr	r1, [pc, #776]	; 46e5d4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3d8>
  46e2c8:	e2843f72 	add	r3, r4, #456	; 0x1c8
  46e2cc:	e1a02007 	mov	r2, r7
  46e2d0:	e7951001 	ldr	r1, [r5, r1]
  46e2d4:	e2810f5f 	add	r0, r1, #380	; 0x17c
  46e2d8:	e58401dc 	str	r0, [r4, #476]
  46e2dc:	e2810010 	add	r0, r1, #16	; 0x10
  46e2e0:	e2811078 	add	r1, r1, #120	; 0x78
  46e2e4:	e8840003 	stm	r4, {r0, r1}
  46e2e8:	e8990003 	ldm	r9, {r0, r1}
  46e2ec:	e8830003 	stm	r3, {r0, r1}
  46e2f0:	ed848a76 	fsts	s16, [r4, #472]
  46e2f4:	e59f12dc 	ldr	r1, [pc, #732]	; 46e5d8 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3dc>
  46e2f8:	ed848a74 	fsts	s16, [r4, #464]
  46e2fc:	ed848a75 	fsts	s16, [r4, #468]
  46e300:	e1a00008 	mov	r0, r8
  46e304:	e08f1001 	add	r1, pc, r1
  46e308:	e58d7054 	str	r7, [sp, #84]
  46e30c:	eb0d0b4c 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  46e310:	ebfc8cac 	bl	3915c8 <_Z14GetVideoDriverv>
  46e314:	e59f32c0 	ldr	r3, [pc, #704]	; 46e5dc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3e0>
  46e318:	e1a01008 	mov	r1, r8
  46e31c:	e28dc04c 	add	ip, sp, #76	; 0x4c
  46e320:	e08f3003 	add	r3, pc, r3
  46e324:	e58d704c 	str	r7, [sp, #76]
  46e328:	e58dc000 	str	ip, [sp]
  46e32c:	e1a02000 	mov	r2, r0
  46e330:	e1a0000a 	mov	r0, sl
  46e334:	eb0d1429 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  46e338:	e59d304c 	ldr	r3, [sp, #76]
  46e33c:	e1530007 	cmp	r3, r7
  46e340:	0a000003 	beq	46e354 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x158>
  46e344:	e5932000 	ldr	r2, [r3]
  46e348:	e512000c 	ldr	r0, [r2, #-12]
  46e34c:	e0830000 	add	r0, r3, r0
  46e350:	ebfc6ca1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e354:	e3a02000 	mov	r2, #0	; 0x0
  46e358:	e1a0100a 	mov	r1, sl
  46e35c:	e28d0048 	add	r0, sp, #72	; 0x48
  46e360:	e1a03002 	mov	r3, r2
  46e364:	eb0b74eb 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  46e368:	e59d7048 	ldr	r7, [sp, #72]
  46e36c:	e3570000 	cmp	r7, #0	; 0x0
  46e370:	0a000002 	beq	46e380 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x184>
  46e374:	e1a00007 	mov	r0, r7
  46e378:	e3a01001 	mov	r1, #1	; 0x1
  46e37c:	ebfc622f 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e380:	e59d0054 	ldr	r0, [sp, #84]
  46e384:	e58d7054 	str	r7, [sp, #84]
  46e388:	e3500000 	cmp	r0, #0	; 0x0
  46e38c:	0a000000 	beq	46e394 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x198>
  46e390:	ebfec263 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46e394:	e59d0048 	ldr	r0, [sp, #72]
  46e398:	e3500000 	cmp	r0, #0	; 0x0
  46e39c:	0a000000 	beq	46e3a4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x1a8>
  46e3a0:	ebfec25f 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46e3a4:	e28d7044 	add	r7, sp, #68	; 0x44
  46e3a8:	e3a03000 	mov	r3, #0	; 0x0
  46e3ac:	e59b10c8 	ldr	r1, [fp, #200]
  46e3b0:	e1a00007 	mov	r0, r7
  46e3b4:	e59d2010 	ldr	r2, [sp, #16]
  46e3b8:	eb0ba7c1 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  46e3bc:	e59d3014 	ldr	r3, [sp, #20]
  46e3c0:	e3530000 	cmp	r3, #0	; 0x0
  46e3c4:	0a000054 	beq	46e51c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x320>
  46e3c8:	e59da054 	ldr	sl, [sp, #84]
  46e3cc:	e35a0000 	cmp	sl, #0	; 0x0
  46e3d0:	0a0000b9 	beq	46e6bc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x4c0>
  46e3d4:	e59d0050 	ldr	r0, [sp, #80]
  46e3d8:	e3500000 	cmp	r0, #0	; 0x0
  46e3dc:	0a000098 	beq	46e644 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x448>
  46e3e0:	e59f11f8 	ldr	r1, [pc, #504]	; 46e5e0 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3e4>
  46e3e4:	e08f1001 	add	r1, pc, r1
  46e3e8:	eb0b7f37 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  46e3ec:	e5ca0008 	strb	r0, [sl, #8]
  46e3f0:	e59da054 	ldr	sl, [sp, #84]
  46e3f4:	e35a0000 	cmp	sl, #0	; 0x0
  46e3f8:	0a000054 	beq	46e550 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x354>
  46e3fc:	e59a0004 	ldr	r0, [sl, #4]
  46e400:	e3500000 	cmp	r0, #0	; 0x0
  46e404:	0a00005d 	beq	46e580 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x384>
  46e408:	e59f11d4 	ldr	r1, [pc, #468]	; 46e5e4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3e8>
  46e40c:	e3a02000 	mov	r2, #0	; 0x0
  46e410:	e08f1001 	add	r1, pc, r1
  46e414:	eb0b808e 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  46e418:	e1a0a000 	mov	sl, r0
  46e41c:	e59d0054 	ldr	r0, [sp, #84]
  46e420:	e3500000 	cmp	r0, #0	; 0x0
  46e424:	0a0000ae 	beq	46e6e4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x4e8>
  46e428:	e3a02000 	mov	r2, #0	; 0x0
  46e42c:	e1a0100a 	mov	r1, sl
  46e430:	e1a03007 	mov	r3, r7
  46e434:	e28da058 	add	sl, sp, #88	; 0x58
  46e438:	eb0c5504 	bl	783850 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46e43c:	e1a00004 	mov	r0, r4
  46e440:	e28d1054 	add	r1, sp, #84	; 0x54
  46e444:	eb084950 	bl	68098c <_ZN6glitch5scene19CBillboardSceneNode11setMaterialERKN5boost13intrusive_ptrINS_5video9CMaterialEEE>
  46e448:	e1a00006 	mov	r0, r6
  46e44c:	e3a01000 	mov	r1, #0	; 0x0
  46e450:	e5943004 	ldr	r3, [r4, #4]
  46e454:	e1a0e00f 	mov	lr, pc
  46e458:	e593f054 	ldr	pc, [r3, #84]
  46e45c:	e3a01064 	mov	r1, #100	; 0x64
  46e460:	e1a00006 	mov	r0, r6
  46e464:	e5943004 	ldr	r3, [r4, #4]
  46e468:	e1a0e00f 	mov	lr, pc
  46e46c:	e593f0d4 	ldr	pc, [r3, #212]
  46e470:	e59f3170 	ldr	r3, [pc, #368]	; 46e5e8 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3ec>
  46e474:	e7950003 	ldr	r0, [r5, r3]
  46e478:	ebfdff5e 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  46e47c:	e3a01001 	mov	r1, #1	; 0x1
  46e480:	e5903000 	ldr	r3, [r0]
  46e484:	e1a05000 	mov	r5, r0
  46e488:	e5939070 	ldr	r9, [r3, #112]
  46e48c:	e52a6018 	str	r6, [sl, #-24]!
  46e490:	e5943004 	ldr	r3, [r4, #4]
  46e494:	e513000c 	ldr	r0, [r3, #-12]
  46e498:	e2800004 	add	r0, r0, #4	; 0x4
  46e49c:	e0860000 	add	r0, r6, r0
  46e4a0:	ebfc61e6 	bl	386c40 <__aeabi_uwrite8+0x610>
  46e4a4:	e1a00005 	mov	r0, r5
  46e4a8:	e1a0100a 	mov	r1, sl
  46e4ac:	e12fff39 	blx	r9
  46e4b0:	e59d3040 	ldr	r3, [sp, #64]
  46e4b4:	e3530000 	cmp	r3, #0	; 0x0
  46e4b8:	0a000003 	beq	46e4cc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x2d0>
  46e4bc:	e5932000 	ldr	r2, [r3]
  46e4c0:	e512000c 	ldr	r0, [r2, #-12]
  46e4c4:	e0830000 	add	r0, r3, r0
  46e4c8:	ebfc6c43 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46e4cc:	e1a00007 	mov	r0, r7
  46e4d0:	ebfe1935 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  46e4d4:	e59d5050 	ldr	r5, [sp, #80]
  46e4d8:	e3550000 	cmp	r5, #0	; 0x0
  46e4dc:	0a000004 	beq	46e4f4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x2f8>
  46e4e0:	e1a00005 	mov	r0, r5
  46e4e4:	e3a01001 	mov	r1, #1	; 0x1
  46e4e8:	ebfc61e2 	bl	386c78 <__aeabi_uwrite8+0x648>
  46e4ec:	e3500000 	cmp	r0, #0	; 0x0
  46e4f0:	0a00002c 	beq	46e5a8 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3ac>
  46e4f4:	e1a00008 	mov	r0, r8
  46e4f8:	eb0d0c17 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  46e4fc:	e59d0054 	ldr	r0, [sp, #84]
  46e500:	e3500000 	cmp	r0, #0	; 0x0
  46e504:	0a000000 	beq	46e50c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x310>
  46e508:	ebfec205 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46e50c:	e1a00004 	mov	r0, r4
  46e510:	e28dd05c 	add	sp, sp, #92	; 0x5c
  46e514:	ecbd8b02 	vldmia	sp!, {d8}
  46e518:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46e51c:	e59da054 	ldr	sl, [sp, #84]
  46e520:	e35a0000 	cmp	sl, #0	; 0x0
  46e524:	0a000050 	beq	46e66c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x470>
  46e528:	e59d0050 	ldr	r0, [sp, #80]
  46e52c:	e3500000 	cmp	r0, #0	; 0x0
  46e530:	0a000057 	beq	46e694 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x498>
  46e534:	e59f10b0 	ldr	r1, [pc, #176]	; 46e5ec <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3f0>
  46e538:	e08f1001 	add	r1, pc, r1
  46e53c:	eb0b7ee2 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  46e540:	e5ca0008 	strb	r0, [sl, #8]
  46e544:	e59da054 	ldr	sl, [sp, #84]
  46e548:	e35a0000 	cmp	sl, #0	; 0x0
  46e54c:	1affffaa 	bne	46e3fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x200>
  46e550:	e59f0098 	ldr	r0, [pc, #152]	; 46e5f0 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3f4>
  46e554:	e3a010a6 	mov	r1, #166	; 0xa6
  46e558:	e59f2094 	ldr	r2, [pc, #148]	; 46e5f4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3f8>
  46e55c:	e59f3094 	ldr	r3, [pc, #148]	; 46e5f8 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x3fc>
  46e560:	e08f0000 	add	r0, pc, r0
  46e564:	e08f2002 	add	r2, pc, r2
  46e568:	e08f3003 	add	r3, pc, r3
  46e56c:	ebfc0b83 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e570:	e59da054 	ldr	sl, [sp, #84]
  46e574:	e59a0004 	ldr	r0, [sl, #4]
  46e578:	e3500000 	cmp	r0, #0	; 0x0
  46e57c:	1affffa1 	bne	46e408 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x20c>
  46e580:	e59f0074 	ldr	r0, [pc, #116]	; 46e5fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x400>
  46e584:	e3a010a6 	mov	r1, #166	; 0xa6
  46e588:	e59f2070 	ldr	r2, [pc, #112]	; 46e600 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x404>
  46e58c:	e59f3070 	ldr	r3, [pc, #112]	; 46e604 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x408>
  46e590:	e08f0000 	add	r0, pc, r0
  46e594:	e08f2002 	add	r2, pc, r2
  46e598:	e08f3003 	add	r3, pc, r3
  46e59c:	ebfc0b77 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e5a0:	e59a0004 	ldr	r0, [sl, #4]
  46e5a4:	eaffff97 	b	46e408 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x20c>
  46e5a8:	e1a00005 	mov	r0, r5
  46e5ac:	eb0b7ddd 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  46e5b0:	e1a00005 	mov	r0, r5
  46e5b4:	ebfc782a 	bl	38c664 <_ZdlPv>
  46e5b8:	eaffffcd 	b	46e4f4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x2f8>
  46e5bc:	43800000 	.word	0x43800000
  46e5c0:	00000000 	.word	0x00000000
  46e5c4:	008c9ec4 	.word	0x008c9ec4
  46e5c8:	00a17248 	.word	0x00a17248
  46e5cc:	00001854 	.word	0x00001854
  46e5d0:	00002b58 	.word	0x00002b58
  46e5d4:	00001700 	.word	0x00001700
  46e5d8:	008be73c 	.word	0x008be73c
  46e5dc:	008bf694 	.word	0x008bf694
  46e5e0:	008c9d54 	.word	0x008c9d54
  46e5e4:	008c9d68 	.word	0x008c9d68
  46e5e8:	000025b4 	.word	0x000025b4
  46e5ec:	008c9c20 	.word	0x008c9c20
  46e5f0:	008bb834 	.word	0x008bb834
  46e5f4:	008cb1d0 	.word	0x008cb1d0
  46e5f8:	008bb868 	.word	0x008bb868
  46e5fc:	008bb804 	.word	0x008bb804
  46e600:	008cafc0 	.word	0x008cafc0
  46e604:	008bb838 	.word	0x008bb838
  46e608:	008bb740 	.word	0x008bb740
  46e60c:	008caefc 	.word	0x008caefc
  46e610:	008bb774 	.word	0x008bb774
  46e614:	008bb718 	.word	0x008bb718
  46e618:	008cb0b4 	.word	0x008cb0b4
  46e61c:	008bb74c 	.word	0x008bb74c
  46e620:	008bb6f0 	.word	0x008bb6f0
  46e624:	008caeac 	.word	0x008caeac
  46e628:	008bb724 	.word	0x008bb724
  46e62c:	008bb6c8 	.word	0x008bb6c8
  46e630:	008cb064 	.word	0x008cb064
  46e634:	008bb6fc 	.word	0x008bb6fc
  46e638:	008bb6a0 	.word	0x008bb6a0
  46e63c:	008cb03c 	.word	0x008cb03c
  46e640:	008bb6d4 	.word	0x008bb6d4
  46e644:	e51f0044 	ldr	r0, [pc, #-68]	; 46e608 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x40c>
  46e648:	e3a010a6 	mov	r1, #166	; 0xa6
  46e64c:	e51f2048 	ldr	r2, [pc, #-72]	; 46e60c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x410>
  46e650:	e51f3048 	ldr	r3, [pc, #-72]	; 46e610 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x414>
  46e654:	e08f0000 	add	r0, pc, r0
  46e658:	e08f2002 	add	r2, pc, r2
  46e65c:	e08f3003 	add	r3, pc, r3
  46e660:	ebfc0b46 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e664:	e59d0050 	ldr	r0, [sp, #80]
  46e668:	eaffff5c 	b	46e3e0 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x1e4>
  46e66c:	e51f0060 	ldr	r0, [pc, #-96]	; 46e614 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x418>
  46e670:	e3a010a6 	mov	r1, #166	; 0xa6
  46e674:	e51f2064 	ldr	r2, [pc, #-100]	; 46e618 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x41c>
  46e678:	e51f3064 	ldr	r3, [pc, #-100]	; 46e61c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x420>
  46e67c:	e08f0000 	add	r0, pc, r0
  46e680:	e08f2002 	add	r2, pc, r2
  46e684:	e08f3003 	add	r3, pc, r3
  46e688:	ebfc0b3c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e68c:	e59da054 	ldr	sl, [sp, #84]
  46e690:	eaffffa4 	b	46e528 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x32c>
  46e694:	e51f007c 	ldr	r0, [pc, #-124]	; 46e620 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x424>
  46e698:	e3a010a6 	mov	r1, #166	; 0xa6
  46e69c:	e51f2080 	ldr	r2, [pc, #-128]	; 46e624 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x428>
  46e6a0:	e51f3080 	ldr	r3, [pc, #-128]	; 46e628 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x42c>
  46e6a4:	e08f0000 	add	r0, pc, r0
  46e6a8:	e08f2002 	add	r2, pc, r2
  46e6ac:	e08f3003 	add	r3, pc, r3
  46e6b0:	ebfc0b32 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e6b4:	e59d0050 	ldr	r0, [sp, #80]
  46e6b8:	eaffff9d 	b	46e534 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x338>
  46e6bc:	e51f0098 	ldr	r0, [pc, #-152]	; 46e62c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x430>
  46e6c0:	e3a010a6 	mov	r1, #166	; 0xa6
  46e6c4:	e51f209c 	ldr	r2, [pc, #-156]	; 46e630 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x434>
  46e6c8:	e51f309c 	ldr	r3, [pc, #-156]	; 46e634 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x438>
  46e6cc:	e08f0000 	add	r0, pc, r0
  46e6d0:	e08f2002 	add	r2, pc, r2
  46e6d4:	e08f3003 	add	r3, pc, r3
  46e6d8:	ebfc0b28 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e6dc:	e59da054 	ldr	sl, [sp, #84]
  46e6e0:	eaffff3b 	b	46e3d4 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x1d8>
  46e6e4:	e51f00b4 	ldr	r0, [pc, #-180]	; 46e638 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x43c>
  46e6e8:	e3a010a6 	mov	r1, #166	; 0xa6
  46e6ec:	e51f20b8 	ldr	r2, [pc, #-184]	; 46e63c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x440>
  46e6f0:	e51f30b8 	ldr	r3, [pc, #-184]	; 46e640 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x444>
  46e6f4:	e08f0000 	add	r0, pc, r0
  46e6f8:	e08f2002 	add	r2, pc, r2
  46e6fc:	e08f3003 	add	r3, pc, r3
  46e700:	ebfc0b1e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46e704:	e59d0054 	ldr	r0, [sp, #84]
  46e708:	eaffff46 	b	46e428 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb+0x22c>
