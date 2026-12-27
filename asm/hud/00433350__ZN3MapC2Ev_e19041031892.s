/* _ZN3MapC2Ev
 * Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16302
 * Address: 0x00433350  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16302
 * Status: analysis listing
 */

00433350 <_ZN3MapC2Ev>:
  433350:	e92d4070 	push	{r4, r5, r6, lr}
  433354:	eddf7a96 	flds	s15, [pc, #600]
  433358:	e3a05000 	mov	r5, #0	; 0x0
  43335c:	edc07a11 	fsts	s15, [r0, #68]
  433360:	e24dd008 	sub	sp, sp, #8	; 0x8
  433364:	edc07a04 	fsts	s15, [r0, #16]
  433368:	edc07a05 	fsts	s15, [r0, #20]
  43336c:	edc07a0c 	fsts	s15, [r0, #48]
  433370:	edc07a0d 	fsts	s15, [r0, #52]
  433374:	edc07a0e 	fsts	s15, [r0, #56]
  433378:	edc07a0f 	fsts	s15, [r0, #60]
  43337c:	edc07a10 	fsts	s15, [r0, #64]
  433380:	e5805000 	str	r5, [r0]
  433384:	e1a04000 	mov	r4, r0
  433388:	e5c0500c 	strb	r5, [r0, #12]
  43338c:	e5805018 	str	r5, [r0, #24]
  433390:	e580501c 	str	r5, [r0, #28]
  433394:	e5805020 	str	r5, [r0, #32]
  433398:	e5805024 	str	r5, [r0, #36]
  43339c:	e5805028 	str	r5, [r0, #40]
  4333a0:	e580502c 	str	r5, [r0, #44]
  4333a4:	e5805050 	str	r5, [r0, #80]
  4333a8:	e1c055b4 	strh	r5, [r0, #84]
  4333ac:	e1c055b6 	strh	r5, [r0, #86]
  4333b0:	ebfd7884 	bl	3915c8 <_Z14GetVideoDriverv>
  4333b4:	e1a03005 	mov	r3, r5
  4333b8:	e3a02008 	mov	r2, #8	; 0x8
  4333bc:	e59010c4 	ldr	r1, [r0, #196]
  4333c0:	e28d0004 	add	r0, sp, #4	; 0x4
  4333c4:	eb0c82bd 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  4333c8:	e59d6004 	ldr	r6, [sp, #4]
  4333cc:	e1560005 	cmp	r6, r5
  4333d0:	0a000002 	beq	4333e0 <_ZN3MapC2Ev+0x90>
  4333d4:	e1a00006 	mov	r0, r6
  4333d8:	e3a01001 	mov	r1, #1	; 0x1
  4333dc:	ebfd4e17 	bl	386c40 <__aeabi_uwrite8+0x610>
  4333e0:	e5945050 	ldr	r5, [r4, #80]
  4333e4:	e5846050 	str	r6, [r4, #80]
  4333e8:	e3550000 	cmp	r5, #0	; 0x0
  4333ec:	0a000007 	beq	433410 <_ZN3MapC2Ev+0xc0>
  4333f0:	e5953000 	ldr	r3, [r5]
  4333f4:	e3530002 	cmp	r3, #2	; 0x2
  4333f8:	0a000067 	beq	43359c <_ZN3MapC2Ev+0x24c>
  4333fc:	e1a00005 	mov	r0, r5
  433400:	e3a01001 	mov	r1, #1	; 0x1
  433404:	ebfd4e1b 	bl	386c78 <__aeabi_uwrite8+0x648>
  433408:	e3500000 	cmp	r0, #0	; 0x0
  43340c:	0a000023 	beq	4334a0 <_ZN3MapC2Ev+0x150>
  433410:	e59d5004 	ldr	r5, [sp, #4]
  433414:	e3550000 	cmp	r5, #0	; 0x0
  433418:	0a000007 	beq	43343c <_ZN3MapC2Ev+0xec>
  43341c:	e5953000 	ldr	r3, [r5]
  433420:	e3530002 	cmp	r3, #2	; 0x2
  433424:	0a00005f 	beq	4335a8 <_ZN3MapC2Ev+0x258>
  433428:	e1a00005 	mov	r0, r5
  43342c:	e3a01001 	mov	r1, #1	; 0x1
  433430:	ebfd4e10 	bl	386c78 <__aeabi_uwrite8+0x648>
  433434:	e3500000 	cmp	r0, #0	; 0x0
  433438:	0a00001d 	beq	4334b4 <_ZN3MapC2Ev+0x164>
  43343c:	e5945050 	ldr	r5, [r4, #80]
  433440:	e3550000 	cmp	r5, #0	; 0x0
  433444:	0a000021 	beq	4334d0 <_ZN3MapC2Ev+0x180>
  433448:	e5950004 	ldr	r0, [r5, #4]
  43344c:	e3500000 	cmp	r0, #0	; 0x0
  433450:	0a00002a 	beq	433500 <_ZN3MapC2Ev+0x1b0>
  433454:	e3a02000 	mov	r2, #0	; 0x0
  433458:	e3a01003 	mov	r1, #3	; 0x3
  43345c:	e1a03002 	mov	r3, r2
  433460:	eb0c6b4e 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  433464:	e5945050 	ldr	r5, [r4, #80]
  433468:	e3550000 	cmp	r5, #0	; 0x0
  43346c:	e1c405b4 	strh	r0, [r4, #84]
  433470:	0a000033 	beq	433544 <_ZN3MapC2Ev+0x1f4>
  433474:	e5950004 	ldr	r0, [r5, #4]
  433478:	e3500000 	cmp	r0, #0	; 0x0
  43347c:	0a00003c 	beq	433574 <_ZN3MapC2Ev+0x224>
  433480:	e3a02000 	mov	r2, #0	; 0x0
  433484:	e3a01002 	mov	r1, #2	; 0x2
  433488:	e1a03002 	mov	r3, r2
  43348c:	eb0c6b43 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  433490:	e1c405b6 	strh	r0, [r4, #86]
  433494:	e1a00004 	mov	r0, r4
  433498:	e28dd008 	add	sp, sp, #8	; 0x8
  43349c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4334a0:	e1a00005 	mov	r0, r5
  4334a4:	eb0c5fc6 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4334a8:	e1a00005 	mov	r0, r5
  4334ac:	ebfd646c 	bl	38c664 <_ZdlPv>
  4334b0:	eaffffd6 	b	433410 <_ZN3MapC2Ev+0xc0>
  4334b4:	e1a00005 	mov	r0, r5
  4334b8:	eb0c5fc1 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4334bc:	e1a00005 	mov	r0, r5
  4334c0:	ebfd6467 	bl	38c664 <_ZdlPv>
  4334c4:	e5945050 	ldr	r5, [r4, #80]
  4334c8:	e3550000 	cmp	r5, #0	; 0x0
  4334cc:	1affffdd 	bne	433448 <_ZN3MapC2Ev+0xf8>
  4334d0:	e59f00e0 	ldr	r0, [pc, #224]	; 4335b8 <_ZN3MapC2Ev+0x268>
  4334d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4334d8:	e59f20dc 	ldr	r2, [pc, #220]	; 4335bc <_ZN3MapC2Ev+0x26c>
  4334dc:	e59f30dc 	ldr	r3, [pc, #220]	; 4335c0 <_ZN3MapC2Ev+0x270>
  4334e0:	e08f0000 	add	r0, pc, r0
  4334e4:	e08f2002 	add	r2, pc, r2
  4334e8:	e08f3003 	add	r3, pc, r3
  4334ec:	ebfcf7a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4334f0:	e5945050 	ldr	r5, [r4, #80]
  4334f4:	e5950004 	ldr	r0, [r5, #4]
  4334f8:	e3500000 	cmp	r0, #0	; 0x0
  4334fc:	1affffd4 	bne	433454 <_ZN3MapC2Ev+0x104>
  433500:	e59f00bc 	ldr	r0, [pc, #188]	; 4335c4 <_ZN3MapC2Ev+0x274>
  433504:	e3a010a6 	mov	r1, #166	; 0xa6
  433508:	e59f20b8 	ldr	r2, [pc, #184]	; 4335c8 <_ZN3MapC2Ev+0x278>
  43350c:	e59f30b8 	ldr	r3, [pc, #184]	; 4335cc <_ZN3MapC2Ev+0x27c>
  433510:	e08f0000 	add	r0, pc, r0
  433514:	e08f2002 	add	r2, pc, r2
  433518:	e08f3003 	add	r3, pc, r3
  43351c:	ebfcf797 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433520:	e3a02000 	mov	r2, #0	; 0x0
  433524:	e5950004 	ldr	r0, [r5, #4]
  433528:	e3a01003 	mov	r1, #3	; 0x3
  43352c:	e1a03002 	mov	r3, r2
  433530:	eb0c6b1a 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  433534:	e5945050 	ldr	r5, [r4, #80]
  433538:	e3550000 	cmp	r5, #0	; 0x0
  43353c:	e1c405b4 	strh	r0, [r4, #84]
  433540:	1affffcb 	bne	433474 <_ZN3MapC2Ev+0x124>
  433544:	e59f0084 	ldr	r0, [pc, #132]	; 4335d0 <_ZN3MapC2Ev+0x280>
  433548:	e3a010a6 	mov	r1, #166	; 0xa6
  43354c:	e59f2080 	ldr	r2, [pc, #128]	; 4335d4 <_ZN3MapC2Ev+0x284>
  433550:	e59f3080 	ldr	r3, [pc, #128]	; 4335d8 <_ZN3MapC2Ev+0x288>
  433554:	e08f0000 	add	r0, pc, r0
  433558:	e08f2002 	add	r2, pc, r2
  43355c:	e08f3003 	add	r3, pc, r3
  433560:	ebfcf786 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433564:	e5945050 	ldr	r5, [r4, #80]
  433568:	e5950004 	ldr	r0, [r5, #4]
  43356c:	e3500000 	cmp	r0, #0	; 0x0
  433570:	1affffc2 	bne	433480 <_ZN3MapC2Ev+0x130>
  433574:	e59f0060 	ldr	r0, [pc, #96]	; 4335dc <_ZN3MapC2Ev+0x28c>
  433578:	e3a010a6 	mov	r1, #166	; 0xa6
  43357c:	e59f205c 	ldr	r2, [pc, #92]	; 4335e0 <_ZN3MapC2Ev+0x290>
  433580:	e59f305c 	ldr	r3, [pc, #92]	; 4335e4 <_ZN3MapC2Ev+0x294>
  433584:	e08f0000 	add	r0, pc, r0
  433588:	e08f2002 	add	r2, pc, r2
  43358c:	e08f3003 	add	r3, pc, r3
  433590:	ebfcf77a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433594:	e5950004 	ldr	r0, [r5, #4]
  433598:	eaffffb8 	b	433480 <_ZN3MapC2Ev+0x130>
  43359c:	e1a00005 	mov	r0, r5
  4335a0:	eb0c6612 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4335a4:	eaffff94 	b	4333fc <_ZN3MapC2Ev+0xac>
  4335a8:	e1a00005 	mov	r0, r5
  4335ac:	eb0c660f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4335b0:	eaffff9c 	b	433428 <_ZN3MapC2Ev+0xd8>
  4335b4:	00000000 	.word	0x00000000
  4335b8:	008f68b4 	.word	0x008f68b4
  4335bc:	00903c6c 	.word	0x00903c6c
  4335c0:	008f68e8 	.word	0x008f68e8
  4335c4:	008f6884 	.word	0x008f6884
  4335c8:	00903b28 	.word	0x00903b28
  4335cc:	008f68b8 	.word	0x008f68b8
  4335d0:	008f6840 	.word	0x008f6840
  4335d4:	00903bf8 	.word	0x00903bf8
  4335d8:	008f6874 	.word	0x008f6874
  4335dc:	008f6810 	.word	0x008f6810
  4335e0:	00903ab4 	.word	0x00903ab4
  4335e4:	008f6844 	.word	0x008f6844
