/* _ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE
 * CCustomResFactory::createImage(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SImage*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25833
 * Address: 0x00468354  Size: 0x258
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25833
 * Status: analysis listing
 */

00468354 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE>:
  468354:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  468358:	e59f4220 	ldr	r4, [pc, #544]	; 468580 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x22c>
  46835c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  468360:	e59f721c 	ldr	r7, [pc, #540]	; 468584 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x230>
  468364:	e1a05000 	mov	r5, r0
  468368:	e08f4004 	add	r4, pc, r4
  46836c:	e59d8050 	ldr	r8, [sp, #80]
  468370:	e3a00000 	mov	r0, #0	; 0x0
  468374:	e5850000 	str	r0, [r5]
  468378:	e1a09003 	mov	r9, r3
  46837c:	e7940007 	ldr	r0, [r4, r7]
  468380:	e1a0a002 	mov	sl, r2
  468384:	e58d1008 	str	r1, [sp, #8]
  468388:	eb124bad 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  46838c:	e5986008 	ldr	r6, [r8, #8]
  468390:	e59f11f0 	ldr	r1, [pc, #496]	; 468588 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x234>
  468394:	e1a00006 	mov	r0, r6
  468398:	e08f1001 	add	r1, pc, r1
  46839c:	ebfc23d6 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  4683a0:	e59f11e4 	ldr	r1, [pc, #484]	; 46858c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x238>
  4683a4:	e08f1001 	add	r1, pc, r1
  4683a8:	e1a0b000 	mov	fp, r0
  4683ac:	e1a00006 	mov	r0, r6
  4683b0:	ebfc23d1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  4683b4:	e58d000c 	str	r0, [sp, #12]
  4683b8:	eb00415d 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  4683bc:	e5d03008 	ldrb	r3, [r0, #8]
  4683c0:	e3530000 	cmp	r3, #0	; 0x0
  4683c4:	0a000006 	beq	4683e4 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x90>
  4683c8:	e59d200c 	ldr	r2, [sp, #12]
  4683cc:	e2523000 	subs	r3, r2, #0	; 0x0
  4683d0:	13a03001 	movne	r3, #1	; 0x1
  4683d4:	e35b0000 	cmp	fp, #0	; 0x0
  4683d8:	13a03000 	movne	r3, #0	; 0x0
  4683dc:	e3530000 	cmp	r3, #0	; 0x0
  4683e0:	1a00002a 	bne	468490 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x13c>
  4683e4:	e28d6014 	add	r6, sp, #20	; 0x14
  4683e8:	e1a0200a 	mov	r2, sl
  4683ec:	e1a03009 	mov	r3, r9
  4683f0:	e59d1008 	ldr	r1, [sp, #8]
  4683f4:	e1a00006 	mov	r0, r6
  4683f8:	e58d8000 	str	r8, [sp]
  4683fc:	eb0e9914 	bl	80e854 <_ZN6glitch7collada15CColladaFactory11createImageERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_6SImageE>
  468400:	e1a00005 	mov	r0, r5
  468404:	e1a01006 	mov	r1, r6
  468408:	eb008feb 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  46840c:	e1a00006 	mov	r0, r6
  468410:	ebfe3165 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  468414:	e5956000 	ldr	r6, [r5]
  468418:	e3560000 	cmp	r6, #0	; 0x0
  46841c:	0a000016 	beq	46847c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x128>
  468420:	e5963030 	ldr	r3, [r6, #48]
  468424:	e2033007 	and	r3, r3, #7	; 0x7
  468428:	e3530003 	cmp	r3, #3	; 0x3
  46842c:	0a000031 	beq	4684f8 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x1a4>
  468430:	e3560000 	cmp	r6, #0	; 0x0
  468434:	0a000010 	beq	46847c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x128>
  468438:	e5d6303b 	ldrb	r3, [r6, #59]
  46843c:	e3530001 	cmp	r3, #1	; 0x1
  468440:	9a00000d 	bls	46847c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x128>
  468444:	e1a00006 	mov	r0, r6
  468448:	e3a01001 	mov	r1, #1	; 0x1
  46844c:	eb0bd999 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  468450:	e5950000 	ldr	r0, [r5]
  468454:	e3500000 	cmp	r0, #0	; 0x0
  468458:	0a000034 	beq	468530 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x1dc>
  46845c:	e3a01005 	mov	r1, #5	; 0x5
  468460:	eb0bd982 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  468464:	e5950000 	ldr	r0, [r5]
  468468:	e3500000 	cmp	r0, #0	; 0x0
  46846c:	0a000039 	beq	468558 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x204>
  468470:	e3001000 	movw	r1, #0	; 0x0
  468474:	e3441080 	movt	r1, #16512	; 0x4080
  468478:	eb0bd9e5 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  46847c:	e7940007 	ldr	r0, [r4, r7]
  468480:	eb124b77 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  468484:	e1a00005 	mov	r0, r5
  468488:	e28dd02c 	add	sp, sp, #44	; 0x2c
  46848c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  468490:	eb004127 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  468494:	e59f10f4 	ldr	r1, [pc, #244]	; 468590 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x23c>
  468498:	e28d901c 	add	r9, sp, #28	; 0x1c
  46849c:	e28da018 	add	sl, sp, #24	; 0x18
  4684a0:	e28d2024 	add	r2, sp, #36	; 0x24
  4684a4:	e08f1001 	add	r1, pc, r1
  4684a8:	e1a0b000 	mov	fp, r0
  4684ac:	e1a00009 	mov	r0, r9
  4684b0:	ebfe2fa3 	bl	3f4344 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  4684b4:	e1a02009 	mov	r2, r9
  4684b8:	e1a03008 	mov	r3, r8
  4684bc:	e1a0100b 	mov	r1, fp
  4684c0:	e1a0000a 	mov	r0, sl
  4684c4:	e3a0c001 	mov	ip, #1	; 0x1
  4684c8:	e88d1040 	stm	sp, {r6, ip}
  4684cc:	eb0043d1 	bl	479418 <_ZN21CStreamTextureManager18AddStreamedTextureERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPNS2_7collada6SImageEPKcb>
  4684d0:	e1a0100a 	mov	r1, sl
  4684d4:	e1a00005 	mov	r0, r5
  4684d8:	eb008fb7 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  4684dc:	e1a0000a 	mov	r0, sl
  4684e0:	ebfe3131 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4684e4:	e59d001c 	ldr	r0, [sp, #28]
  4684e8:	e28d1020 	add	r1, sp, #32	; 0x20
  4684ec:	e240000c 	sub	r0, r0, #12	; 0xc
  4684f0:	ebfe72a6 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  4684f4:	eaffffc6 	b	468414 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xc0>
  4684f8:	e1a00006 	mov	r0, r6
  4684fc:	e3a01000 	mov	r1, #0	; 0x0
  468500:	e3a02002 	mov	r2, #2	; 0x2
  468504:	eb0bd977 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  468508:	e1a00006 	mov	r0, r6
  46850c:	e3a01001 	mov	r1, #1	; 0x1
  468510:	e3a02002 	mov	r2, #2	; 0x2
  468514:	eb0bd973 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  468518:	e3a01002 	mov	r1, #2	; 0x2
  46851c:	e1a00006 	mov	r0, r6
  468520:	e1a02001 	mov	r2, r1
  468524:	eb0bd96f 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  468528:	e5956000 	ldr	r6, [r5]
  46852c:	eaffffbf 	b	468430 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0xdc>
  468530:	e59f005c 	ldr	r0, [pc, #92]	; 468594 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x240>
  468534:	e3a010a6 	mov	r1, #166	; 0xa6
  468538:	e59f2058 	ldr	r2, [pc, #88]	; 468598 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x244>
  46853c:	e59f3058 	ldr	r3, [pc, #88]	; 46859c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x248>
  468540:	e08f0000 	add	r0, pc, r0
  468544:	e08f2002 	add	r2, pc, r2
  468548:	e08f3003 	add	r3, pc, r3
  46854c:	ebfc238b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  468550:	e5950000 	ldr	r0, [r5]
  468554:	eaffffc0 	b	46845c <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x108>
  468558:	e59f0040 	ldr	r0, [pc, #64]	; 4685a0 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x24c>
  46855c:	e3a010a6 	mov	r1, #166	; 0xa6
  468560:	e59f203c 	ldr	r2, [pc, #60]	; 4685a4 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x250>
  468564:	e59f303c 	ldr	r3, [pc, #60]	; 4685a8 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x254>
  468568:	e08f0000 	add	r0, pc, r0
  46856c:	e08f2002 	add	r2, pc, r2
  468570:	e08f3003 	add	r3, pc, r3
  468574:	ebfc2381 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  468578:	e5950000 	ldr	r0, [r5]
  46857c:	eaffffbb 	b	468470 <_ZN17CCustomResFactory11createImageERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_6SImageE+0x11c>
  468580:	00a1d13c 	.word	0x00a1d13c
  468584:	00002258 	.word	0x00002258
  468588:	008cf8fc 	.word	0x008cf8fc
  46858c:	008cf900 	.word	0x008cf900
  468590:	008fc824 	.word	0x008fc824
  468594:	008c1854 	.word	0x008c1854
  468598:	008d12bc 	.word	0x008d12bc
  46859c:	008c1888 	.word	0x008c1888
  4685a0:	008c182c 	.word	0x008c182c
  4685a4:	008d1294 	.word	0x008d1294
  4685a8:	008c1860 	.word	0x008c1860
