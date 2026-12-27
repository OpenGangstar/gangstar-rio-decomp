/* _ZN7MenuMgrD2Ev
 * MenuMgr::~MenuMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14350
 * Address: 0x005ba294  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14350
 * Status: analysis listing
 */

005ba294 <_ZN7MenuMgrD2Ev>:
  5ba294:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ba298:	e1a06000 	mov	r6, r0
  5ba29c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ba2a0:	eb00019f 	bl	5ba924 <_ZN7MenuMgr6UnloadEv>
  5ba2a4:	e5963004 	ldr	r3, [r6, #4]
  5ba2a8:	e3530000 	cmp	r3, #0	; 0x0
  5ba2ac:	0a000003 	beq	5ba2c0 <_ZN7MenuMgrD2Ev+0x2c>
  5ba2b0:	e1a00003 	mov	r0, r3
  5ba2b4:	e5933000 	ldr	r3, [r3]
  5ba2b8:	e1a0e00f 	mov	lr, pc
  5ba2bc:	e593f004 	ldr	pc, [r3, #4]
  5ba2c0:	e59600fc 	ldr	r0, [r6, #252]
  5ba2c4:	e28650fc 	add	r5, r6, #252	; 0xfc
  5ba2c8:	e3a03000 	mov	r3, #0	; 0x0
  5ba2cc:	e5863004 	str	r3, [r6, #4]
  5ba2d0:	e1500005 	cmp	r0, r5
  5ba2d4:	0a000005 	beq	5ba2f0 <_ZN7MenuMgrD2Ev+0x5c>
  5ba2d8:	e5904000 	ldr	r4, [r0]
  5ba2dc:	e3a01000 	mov	r1, #0	; 0x0
  5ba2e0:	ebf74826 	bl	38c380 <_Z10CustomFreePvi>
  5ba2e4:	e1540005 	cmp	r4, r5
  5ba2e8:	e1a00004 	mov	r0, r4
  5ba2ec:	1afffff9 	bne	5ba2d8 <_ZN7MenuMgrD2Ev+0x44>
  5ba2f0:	e59600a4 	ldr	r0, [r6, #164]
  5ba2f4:	e3500000 	cmp	r0, #0	; 0x0
  5ba2f8:	0a000001 	beq	5ba304 <_ZN7MenuMgrD2Ev+0x70>
  5ba2fc:	e3a01000 	mov	r1, #0	; 0x0
  5ba300:	ebf7481e 	bl	38c380 <_Z10CustomFreePvi>
  5ba304:	e2860098 	add	r0, r6, #152	; 0x98
  5ba308:	ebf8e9a7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba30c:	e2860090 	add	r0, r6, #144	; 0x90
  5ba310:	ebf8e9a5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba314:	e286008c 	add	r0, r6, #140	; 0x8c
  5ba318:	ebf8e9a3 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba31c:	e5964088 	ldr	r4, [r6, #136]
  5ba320:	e3540000 	cmp	r4, #0	; 0x0
  5ba324:	0a00000b 	beq	5ba358 <_ZN7MenuMgrD2Ev+0xc4>
  5ba328:	e5943000 	ldr	r3, [r4]
  5ba32c:	e3530002 	cmp	r3, #2	; 0x2
  5ba330:	0a00005a 	beq	5ba4a0 <_ZN7MenuMgrD2Ev+0x20c>
  5ba334:	e1a00004 	mov	r0, r4
  5ba338:	e3a01001 	mov	r1, #1	; 0x1
  5ba33c:	ebf7324d 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba340:	e3500000 	cmp	r0, #0	; 0x0
  5ba344:	1a000003 	bne	5ba358 <_ZN7MenuMgrD2Ev+0xc4>
  5ba348:	e1a00004 	mov	r0, r4
  5ba34c:	eb06441c 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5ba350:	e1a00004 	mov	r0, r4
  5ba354:	ebf748c2 	bl	38c664 <_ZdlPv>
  5ba358:	e5964084 	ldr	r4, [r6, #132]
  5ba35c:	e3540000 	cmp	r4, #0	; 0x0
  5ba360:	0a00000b 	beq	5ba394 <_ZN7MenuMgrD2Ev+0x100>
  5ba364:	e5943000 	ldr	r3, [r4]
  5ba368:	e3530002 	cmp	r3, #2	; 0x2
  5ba36c:	0a000048 	beq	5ba494 <_ZN7MenuMgrD2Ev+0x200>
  5ba370:	e1a00004 	mov	r0, r4
  5ba374:	e3a01001 	mov	r1, #1	; 0x1
  5ba378:	ebf7323e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba37c:	e3500000 	cmp	r0, #0	; 0x0
  5ba380:	1a000003 	bne	5ba394 <_ZN7MenuMgrD2Ev+0x100>
  5ba384:	e1a00004 	mov	r0, r4
  5ba388:	eb06440d 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5ba38c:	e1a00004 	mov	r0, r4
  5ba390:	ebf748b3 	bl	38c664 <_ZdlPv>
  5ba394:	e5960080 	ldr	r0, [r6, #128]
  5ba398:	e3500000 	cmp	r0, #0	; 0x0
  5ba39c:	0a000000 	beq	5ba3a4 <_ZN7MenuMgrD2Ev+0x110>
  5ba3a0:	ebf73c8d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5ba3a4:	e5965074 	ldr	r5, [r6, #116]
  5ba3a8:	e5967078 	ldr	r7, [r6, #120]
  5ba3ac:	e1550007 	cmp	r5, r7
  5ba3b0:	0a00001e 	beq	5ba430 <_ZN7MenuMgrD2Ev+0x19c>
  5ba3b4:	e28d8004 	add	r8, sp, #4	; 0x4
  5ba3b8:	ea000004 	b	5ba3d0 <_ZN7MenuMgrD2Ev+0x13c>
  5ba3bc:	e5943000 	ldr	r3, [r4]
  5ba3c0:	e1a0e00f 	mov	lr, pc
  5ba3c4:	e593f004 	ldr	pc, [r3, #4]
  5ba3c8:	e1570005 	cmp	r7, r5
  5ba3cc:	0a000017 	beq	5ba430 <_ZN7MenuMgrD2Ev+0x19c>
  5ba3d0:	e4954004 	ldr	r4, [r5], #4
  5ba3d4:	e3a01001 	mov	r1, #1	; 0x1
  5ba3d8:	e3540000 	cmp	r4, #0	; 0x0
  5ba3dc:	e2840004 	add	r0, r4, #4	; 0x4
  5ba3e0:	0afffff8 	beq	5ba3c8 <_ZN7MenuMgrD2Ev+0x134>
  5ba3e4:	ebf73223 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba3e8:	e3500000 	cmp	r0, #0	; 0x0
  5ba3ec:	e1a00004 	mov	r0, r4
  5ba3f0:	0afffff1 	beq	5ba3bc <_ZN7MenuMgrD2Ev+0x128>
  5ba3f4:	e5941004 	ldr	r1, [r4, #4]
  5ba3f8:	e3510001 	cmp	r1, #1	; 0x1
  5ba3fc:	1afffff1 	bne	5ba3c8 <_ZN7MenuMgrD2Ev+0x134>
  5ba400:	e5943050 	ldr	r3, [r4, #80]
  5ba404:	e3530000 	cmp	r3, #0	; 0x0
  5ba408:	e2830004 	add	r0, r3, #4	; 0x4
  5ba40c:	e58d3004 	str	r3, [sp, #4]
  5ba410:	0a000000 	beq	5ba418 <_ZN7MenuMgrD2Ev+0x184>
  5ba414:	ebf73209 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ba418:	e1a00004 	mov	r0, r4
  5ba41c:	eb069547 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5ba420:	e1a00008 	mov	r0, r8
  5ba424:	ebf8e960 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba428:	e1570005 	cmp	r7, r5
  5ba42c:	1affffe7 	bne	5ba3d0 <_ZN7MenuMgrD2Ev+0x13c>
  5ba430:	e5960074 	ldr	r0, [r6, #116]
  5ba434:	e3500000 	cmp	r0, #0	; 0x0
  5ba438:	0a000001 	beq	5ba444 <_ZN7MenuMgrD2Ev+0x1b0>
  5ba43c:	e3a01000 	mov	r1, #0	; 0x0
  5ba440:	ebf747ce 	bl	38c380 <_Z10CustomFreePvi>
  5ba444:	e5964064 	ldr	r4, [r6, #100]
  5ba448:	e5967068 	ldr	r7, [r6, #104]
  5ba44c:	e1540007 	cmp	r4, r7
  5ba450:	0a000007 	beq	5ba474 <_ZN7MenuMgrD2Ev+0x1e0>
  5ba454:	e59f3074 	ldr	r3, [pc, #116]	; 5ba4d0 <_ZN7MenuMgrD2Ev+0x23c>
  5ba458:	e79f8003 	ldr	r8, [pc, r3]
  5ba45c:	e4945004 	ldr	r5, [r4], #4
  5ba460:	e245500c 	sub	r5, r5, #12	; 0xc
  5ba464:	e1580005 	cmp	r8, r5
  5ba468:	1a00000f 	bne	5ba4ac <_ZN7MenuMgrD2Ev+0x218>
  5ba46c:	e1570004 	cmp	r7, r4
  5ba470:	1afffff9 	bne	5ba45c <_ZN7MenuMgrD2Ev+0x1c8>
  5ba474:	e5960064 	ldr	r0, [r6, #100]
  5ba478:	e3500000 	cmp	r0, #0	; 0x0
  5ba47c:	0a000001 	beq	5ba488 <_ZN7MenuMgrD2Ev+0x1f4>
  5ba480:	e3a01000 	mov	r1, #0	; 0x0
  5ba484:	ebf747bd 	bl	38c380 <_Z10CustomFreePvi>
  5ba488:	e1a00006 	mov	r0, r6
  5ba48c:	e28dd008 	add	sp, sp, #8	; 0x8
  5ba490:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5ba494:	e1a00004 	mov	r0, r4
  5ba498:	eb064a54 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5ba49c:	eaffffb3 	b	5ba370 <_ZN7MenuMgrD2Ev+0xdc>
  5ba4a0:	e1a00004 	mov	r0, r4
  5ba4a4:	eb064a51 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5ba4a8:	eaffffa1 	b	5ba334 <_ZN7MenuMgrD2Ev+0xa0>
  5ba4ac:	e3e01000 	mvn	r1, #0	; 0x0
  5ba4b0:	e2850008 	add	r0, r5, #8	; 0x8
  5ba4b4:	eb1b2689 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5ba4b8:	e3500000 	cmp	r0, #0	; 0x0
  5ba4bc:	caffffea 	bgt	5ba46c <_ZN7MenuMgrD2Ev+0x1d8>
  5ba4c0:	e1a00005 	mov	r0, r5
  5ba4c4:	e3a01000 	mov	r1, #0	; 0x0
  5ba4c8:	ebf747ac 	bl	38c380 <_Z10CustomFreePvi>
  5ba4cc:	eaffffe6 	b	5ba46c <_ZN7MenuMgrD2Ev+0x1d8>
  5ba4d0:	008cf204 	.word	0x008cf204
