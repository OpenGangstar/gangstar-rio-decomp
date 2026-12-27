/* _ZN18BulletTraceManagerD2Ev
 * BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28272
 * Address: 0x004852c4  Size: 0x588
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 28272
 * Status: analysis listing
 */

004852c4 <_ZN18BulletTraceManagerD2Ev>:
  4852c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4852c8:	e5913000 	ldr	r3, [r1]
  4852cc:	e2807e33 	add	r7, r0, #816	; 0x330
  4852d0:	e1a05001 	mov	r5, r1
  4852d4:	e1a04000 	mov	r4, r0
  4852d8:	e5803000 	str	r3, [r0]
  4852dc:	e513301c 	ldr	r3, [r3, #-28]
  4852e0:	e5912010 	ldr	r2, [r1, #16]
  4852e4:	e7802003 	str	r2, [r0, r3]
  4852e8:	e5903000 	ldr	r3, [r0]
  4852ec:	e5912014 	ldr	r2, [r1, #20]
  4852f0:	e513300c 	ldr	r3, [r3, #-12]
  4852f4:	e7802003 	str	r2, [r0, r3]
  4852f8:	e5976004 	ldr	r6, [r7, #4]
  4852fc:	e3560000 	cmp	r6, #0	; 0x0
  485300:	0a000007 	beq	485324 <_ZN18BulletTraceManagerD2Ev+0x60>
  485304:	e5963000 	ldr	r3, [r6]
  485308:	e3a01001 	mov	r1, #1	; 0x1
  48530c:	e513a00c 	ldr	sl, [r3, #-12]
  485310:	e086800a 	add	r8, r6, sl
  485314:	e2880004 	add	r0, r8, #4	; 0x4
  485318:	ebfc0656 	bl	386c78 <__aeabi_uwrite8+0x648>
  48531c:	e3500000 	cmp	r0, #0	; 0x0
  485320:	0a000140 	beq	485828 <_ZN18BulletTraceManagerD2Ev+0x564>
  485324:	e5946330 	ldr	r6, [r4, #816]
  485328:	e3560000 	cmp	r6, #0	; 0x0
  48532c:	0a000007 	beq	485350 <_ZN18BulletTraceManagerD2Ev+0x8c>
  485330:	e5963000 	ldr	r3, [r6]
  485334:	e3a01001 	mov	r1, #1	; 0x1
  485338:	e513a00c 	ldr	sl, [r3, #-12]
  48533c:	e086800a 	add	r8, r6, sl
  485340:	e2880004 	add	r0, r8, #4	; 0x4
  485344:	ebfc064b 	bl	386c78 <__aeabi_uwrite8+0x648>
  485348:	e3500000 	cmp	r0, #0	; 0x0
  48534c:	0a00012c 	beq	485804 <_ZN18BulletTraceManagerD2Ev+0x540>
  485350:	e2478008 	sub	r8, r7, #8	; 0x8
  485354:	e5986004 	ldr	r6, [r8, #4]
  485358:	e3560000 	cmp	r6, #0	; 0x0
  48535c:	0a000007 	beq	485380 <_ZN18BulletTraceManagerD2Ev+0xbc>
  485360:	e5963000 	ldr	r3, [r6]
  485364:	e3a01001 	mov	r1, #1	; 0x1
  485368:	e513900c 	ldr	r9, [r3, #-12]
  48536c:	e086a009 	add	sl, r6, r9
  485370:	e28a0004 	add	r0, sl, #4	; 0x4
  485374:	ebfc063f 	bl	386c78 <__aeabi_uwrite8+0x648>
  485378:	e3500000 	cmp	r0, #0	; 0x0
  48537c:	0a000117 	beq	4857e0 <_ZN18BulletTraceManagerD2Ev+0x51c>
  485380:	e5176008 	ldr	r6, [r7, #-8]
  485384:	e3560000 	cmp	r6, #0	; 0x0
  485388:	0a000007 	beq	4853ac <_ZN18BulletTraceManagerD2Ev+0xe8>
  48538c:	e5963000 	ldr	r3, [r6]
  485390:	e3a01001 	mov	r1, #1	; 0x1
  485394:	e513a00c 	ldr	sl, [r3, #-12]
  485398:	e086700a 	add	r7, r6, sl
  48539c:	e2870004 	add	r0, r7, #4	; 0x4
  4853a0:	ebfc0634 	bl	386c78 <__aeabi_uwrite8+0x648>
  4853a4:	e3500000 	cmp	r0, #0	; 0x0
  4853a8:	0a000103 	beq	4857bc <_ZN18BulletTraceManagerD2Ev+0x4f8>
  4853ac:	e2487008 	sub	r7, r8, #8	; 0x8
  4853b0:	e5976004 	ldr	r6, [r7, #4]
  4853b4:	e3560000 	cmp	r6, #0	; 0x0
  4853b8:	0a000007 	beq	4853dc <_ZN18BulletTraceManagerD2Ev+0x118>
  4853bc:	e5963000 	ldr	r3, [r6]
  4853c0:	e3a01001 	mov	r1, #1	; 0x1
  4853c4:	e513900c 	ldr	r9, [r3, #-12]
  4853c8:	e086a009 	add	sl, r6, r9
  4853cc:	e28a0004 	add	r0, sl, #4	; 0x4
  4853d0:	ebfc0628 	bl	386c78 <__aeabi_uwrite8+0x648>
  4853d4:	e3500000 	cmp	r0, #0	; 0x0
  4853d8:	0a0000ee 	beq	485798 <_ZN18BulletTraceManagerD2Ev+0x4d4>
  4853dc:	e5186008 	ldr	r6, [r8, #-8]
  4853e0:	e3560000 	cmp	r6, #0	; 0x0
  4853e4:	0a000007 	beq	485408 <_ZN18BulletTraceManagerD2Ev+0x144>
  4853e8:	e5963000 	ldr	r3, [r6]
  4853ec:	e3a01001 	mov	r1, #1	; 0x1
  4853f0:	e513a00c 	ldr	sl, [r3, #-12]
  4853f4:	e086800a 	add	r8, r6, sl
  4853f8:	e2880004 	add	r0, r8, #4	; 0x4
  4853fc:	ebfc061d 	bl	386c78 <__aeabi_uwrite8+0x648>
  485400:	e3500000 	cmp	r0, #0	; 0x0
  485404:	0a0000da 	beq	485774 <_ZN18BulletTraceManagerD2Ev+0x4b0>
  485408:	e2478008 	sub	r8, r7, #8	; 0x8
  48540c:	e5986004 	ldr	r6, [r8, #4]
  485410:	e3560000 	cmp	r6, #0	; 0x0
  485414:	0a000007 	beq	485438 <_ZN18BulletTraceManagerD2Ev+0x174>
  485418:	e5963000 	ldr	r3, [r6]
  48541c:	e3a01001 	mov	r1, #1	; 0x1
  485420:	e513900c 	ldr	r9, [r3, #-12]
  485424:	e086a009 	add	sl, r6, r9
  485428:	e28a0004 	add	r0, sl, #4	; 0x4
  48542c:	ebfc0611 	bl	386c78 <__aeabi_uwrite8+0x648>
  485430:	e3500000 	cmp	r0, #0	; 0x0
  485434:	0a0000c5 	beq	485750 <_ZN18BulletTraceManagerD2Ev+0x48c>
  485438:	e5176008 	ldr	r6, [r7, #-8]
  48543c:	e3560000 	cmp	r6, #0	; 0x0
  485440:	0a000007 	beq	485464 <_ZN18BulletTraceManagerD2Ev+0x1a0>
  485444:	e5963000 	ldr	r3, [r6]
  485448:	e3a01001 	mov	r1, #1	; 0x1
  48544c:	e513a00c 	ldr	sl, [r3, #-12]
  485450:	e086700a 	add	r7, r6, sl
  485454:	e2870004 	add	r0, r7, #4	; 0x4
  485458:	ebfc0606 	bl	386c78 <__aeabi_uwrite8+0x648>
  48545c:	e3500000 	cmp	r0, #0	; 0x0
  485460:	0a0000b1 	beq	48572c <_ZN18BulletTraceManagerD2Ev+0x468>
  485464:	e2487008 	sub	r7, r8, #8	; 0x8
  485468:	e5976004 	ldr	r6, [r7, #4]
  48546c:	e3560000 	cmp	r6, #0	; 0x0
  485470:	0a000007 	beq	485494 <_ZN18BulletTraceManagerD2Ev+0x1d0>
  485474:	e5963000 	ldr	r3, [r6]
  485478:	e3a01001 	mov	r1, #1	; 0x1
  48547c:	e513900c 	ldr	r9, [r3, #-12]
  485480:	e086a009 	add	sl, r6, r9
  485484:	e28a0004 	add	r0, sl, #4	; 0x4
  485488:	ebfc05fa 	bl	386c78 <__aeabi_uwrite8+0x648>
  48548c:	e3500000 	cmp	r0, #0	; 0x0
  485490:	0a00009c 	beq	485708 <_ZN18BulletTraceManagerD2Ev+0x444>
  485494:	e5186008 	ldr	r6, [r8, #-8]
  485498:	e3560000 	cmp	r6, #0	; 0x0
  48549c:	0a000007 	beq	4854c0 <_ZN18BulletTraceManagerD2Ev+0x1fc>
  4854a0:	e5963000 	ldr	r3, [r6]
  4854a4:	e3a01001 	mov	r1, #1	; 0x1
  4854a8:	e513a00c 	ldr	sl, [r3, #-12]
  4854ac:	e086800a 	add	r8, r6, sl
  4854b0:	e2880004 	add	r0, r8, #4	; 0x4
  4854b4:	ebfc05ef 	bl	386c78 <__aeabi_uwrite8+0x648>
  4854b8:	e3500000 	cmp	r0, #0	; 0x0
  4854bc:	0a000088 	beq	4856e4 <_ZN18BulletTraceManagerD2Ev+0x420>
  4854c0:	e2478008 	sub	r8, r7, #8	; 0x8
  4854c4:	e5986004 	ldr	r6, [r8, #4]
  4854c8:	e3560000 	cmp	r6, #0	; 0x0
  4854cc:	0a000007 	beq	4854f0 <_ZN18BulletTraceManagerD2Ev+0x22c>
  4854d0:	e5963000 	ldr	r3, [r6]
  4854d4:	e3a01001 	mov	r1, #1	; 0x1
  4854d8:	e513900c 	ldr	r9, [r3, #-12]
  4854dc:	e086a009 	add	sl, r6, r9
  4854e0:	e28a0004 	add	r0, sl, #4	; 0x4
  4854e4:	ebfc05e3 	bl	386c78 <__aeabi_uwrite8+0x648>
  4854e8:	e3500000 	cmp	r0, #0	; 0x0
  4854ec:	0a000073 	beq	4856c0 <_ZN18BulletTraceManagerD2Ev+0x3fc>
  4854f0:	e5176008 	ldr	r6, [r7, #-8]
  4854f4:	e3560000 	cmp	r6, #0	; 0x0
  4854f8:	0a000007 	beq	48551c <_ZN18BulletTraceManagerD2Ev+0x258>
  4854fc:	e5963000 	ldr	r3, [r6]
  485500:	e3a01001 	mov	r1, #1	; 0x1
  485504:	e513a00c 	ldr	sl, [r3, #-12]
  485508:	e086700a 	add	r7, r6, sl
  48550c:	e2870004 	add	r0, r7, #4	; 0x4
  485510:	ebfc05d8 	bl	386c78 <__aeabi_uwrite8+0x648>
  485514:	e3500000 	cmp	r0, #0	; 0x0
  485518:	0a00005f 	beq	48569c <_ZN18BulletTraceManagerD2Ev+0x3d8>
  48551c:	e2487008 	sub	r7, r8, #8	; 0x8
  485520:	e5976004 	ldr	r6, [r7, #4]
  485524:	e3560000 	cmp	r6, #0	; 0x0
  485528:	0a000007 	beq	48554c <_ZN18BulletTraceManagerD2Ev+0x288>
  48552c:	e5963000 	ldr	r3, [r6]
  485530:	e3a01001 	mov	r1, #1	; 0x1
  485534:	e513900c 	ldr	r9, [r3, #-12]
  485538:	e086a009 	add	sl, r6, r9
  48553c:	e28a0004 	add	r0, sl, #4	; 0x4
  485540:	ebfc05cc 	bl	386c78 <__aeabi_uwrite8+0x648>
  485544:	e3500000 	cmp	r0, #0	; 0x0
  485548:	0a00004a 	beq	485678 <_ZN18BulletTraceManagerD2Ev+0x3b4>
  48554c:	e5186008 	ldr	r6, [r8, #-8]
  485550:	e3560000 	cmp	r6, #0	; 0x0
  485554:	0a000007 	beq	485578 <_ZN18BulletTraceManagerD2Ev+0x2b4>
  485558:	e5963000 	ldr	r3, [r6]
  48555c:	e3a01001 	mov	r1, #1	; 0x1
  485560:	e513a00c 	ldr	sl, [r3, #-12]
  485564:	e086800a 	add	r8, r6, sl
  485568:	e2880004 	add	r0, r8, #4	; 0x4
  48556c:	ebfc05c1 	bl	386c78 <__aeabi_uwrite8+0x648>
  485570:	e3500000 	cmp	r0, #0	; 0x0
  485574:	0a000036 	beq	485654 <_ZN18BulletTraceManagerD2Ev+0x390>
  485578:	e5176004 	ldr	r6, [r7, #-4]
  48557c:	e3560000 	cmp	r6, #0	; 0x0
  485580:	0a000007 	beq	4855a4 <_ZN18BulletTraceManagerD2Ev+0x2e0>
  485584:	e5963000 	ldr	r3, [r6]
  485588:	e3a01001 	mov	r1, #1	; 0x1
  48558c:	e513a00c 	ldr	sl, [r3, #-12]
  485590:	e086800a 	add	r8, r6, sl
  485594:	e2880004 	add	r0, r8, #4	; 0x4
  485598:	ebfc05b6 	bl	386c78 <__aeabi_uwrite8+0x648>
  48559c:	e3500000 	cmp	r0, #0	; 0x0
  4855a0:	0a000022 	beq	485630 <_ZN18BulletTraceManagerD2Ev+0x36c>
  4855a4:	e5176008 	ldr	r6, [r7, #-8]
  4855a8:	e3560000 	cmp	r6, #0	; 0x0
  4855ac:	0a000007 	beq	4855d0 <_ZN18BulletTraceManagerD2Ev+0x30c>
  4855b0:	e5963000 	ldr	r3, [r6]
  4855b4:	e3a01001 	mov	r1, #1	; 0x1
  4855b8:	e513800c 	ldr	r8, [r3, #-12]
  4855bc:	e0867008 	add	r7, r6, r8
  4855c0:	e2870004 	add	r0, r7, #4	; 0x4
  4855c4:	ebfc05ab 	bl	386c78 <__aeabi_uwrite8+0x648>
  4855c8:	e3500000 	cmp	r0, #0	; 0x0
  4855cc:	0a00000e 	beq	48560c <_ZN18BulletTraceManagerD2Ev+0x348>
  4855d0:	e59402f4 	ldr	r0, [r4, #756]
  4855d4:	e3500000 	cmp	r0, #0	; 0x0
  4855d8:	0a000000 	beq	4855e0 <_ZN18BulletTraceManagerD2Ev+0x31c>
  4855dc:	ebfc0ffe 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4855e0:	e2840e2f 	add	r0, r4, #752	; 0x2f0
  4855e4:	ebfdbd36 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  4855e8:	e59402ec 	ldr	r0, [r4, #748]
  4855ec:	e3500000 	cmp	r0, #0	; 0x0
  4855f0:	0a000000 	beq	4855f8 <_ZN18BulletTraceManagerD2Ev+0x334>
  4855f4:	ebfe65ca 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4855f8:	e2851004 	add	r1, r5, #4	; 0x4
  4855fc:	e1a00004 	mov	r0, r4
  485600:	eb084781 	bl	69740c <_ZN6glitch5scene10ISceneNodeD2Ev>
  485604:	e1a00004 	mov	r0, r4
  485608:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  48560c:	e1a00007 	mov	r0, r7
  485610:	e7963008 	ldr	r3, [r6, r8]
  485614:	e1a0e00f 	mov	lr, pc
  485618:	e593f008 	ldr	pc, [r3, #8]
  48561c:	e7963008 	ldr	r3, [r6, r8]
  485620:	e1a00007 	mov	r0, r7
  485624:	e1a0e00f 	mov	lr, pc
  485628:	e593f004 	ldr	pc, [r3, #4]
  48562c:	eaffffe7 	b	4855d0 <_ZN18BulletTraceManagerD2Ev+0x30c>
  485630:	e1a00008 	mov	r0, r8
  485634:	e796300a 	ldr	r3, [r6, sl]
  485638:	e1a0e00f 	mov	lr, pc
  48563c:	e593f008 	ldr	pc, [r3, #8]
  485640:	e796300a 	ldr	r3, [r6, sl]
  485644:	e1a00008 	mov	r0, r8
  485648:	e1a0e00f 	mov	lr, pc
  48564c:	e593f004 	ldr	pc, [r3, #4]
  485650:	eaffffd3 	b	4855a4 <_ZN18BulletTraceManagerD2Ev+0x2e0>
  485654:	e1a00008 	mov	r0, r8
  485658:	e796300a 	ldr	r3, [r6, sl]
  48565c:	e1a0e00f 	mov	lr, pc
  485660:	e593f008 	ldr	pc, [r3, #8]
  485664:	e796300a 	ldr	r3, [r6, sl]
  485668:	e1a00008 	mov	r0, r8
  48566c:	e1a0e00f 	mov	lr, pc
  485670:	e593f004 	ldr	pc, [r3, #4]
  485674:	eaffffbf 	b	485578 <_ZN18BulletTraceManagerD2Ev+0x2b4>
  485678:	e1a0000a 	mov	r0, sl
  48567c:	e7963009 	ldr	r3, [r6, r9]
  485680:	e1a0e00f 	mov	lr, pc
  485684:	e593f008 	ldr	pc, [r3, #8]
  485688:	e7963009 	ldr	r3, [r6, r9]
  48568c:	e1a0000a 	mov	r0, sl
  485690:	e1a0e00f 	mov	lr, pc
  485694:	e593f004 	ldr	pc, [r3, #4]
  485698:	eaffffab 	b	48554c <_ZN18BulletTraceManagerD2Ev+0x288>
  48569c:	e1a00007 	mov	r0, r7
  4856a0:	e796300a 	ldr	r3, [r6, sl]
  4856a4:	e1a0e00f 	mov	lr, pc
  4856a8:	e593f008 	ldr	pc, [r3, #8]
  4856ac:	e796300a 	ldr	r3, [r6, sl]
  4856b0:	e1a00007 	mov	r0, r7
  4856b4:	e1a0e00f 	mov	lr, pc
  4856b8:	e593f004 	ldr	pc, [r3, #4]
  4856bc:	eaffff96 	b	48551c <_ZN18BulletTraceManagerD2Ev+0x258>
  4856c0:	e1a0000a 	mov	r0, sl
  4856c4:	e7963009 	ldr	r3, [r6, r9]
  4856c8:	e1a0e00f 	mov	lr, pc
  4856cc:	e593f008 	ldr	pc, [r3, #8]
  4856d0:	e7963009 	ldr	r3, [r6, r9]
  4856d4:	e1a0000a 	mov	r0, sl
  4856d8:	e1a0e00f 	mov	lr, pc
  4856dc:	e593f004 	ldr	pc, [r3, #4]
  4856e0:	eaffff82 	b	4854f0 <_ZN18BulletTraceManagerD2Ev+0x22c>
  4856e4:	e1a00008 	mov	r0, r8
  4856e8:	e796300a 	ldr	r3, [r6, sl]
  4856ec:	e1a0e00f 	mov	lr, pc
  4856f0:	e593f008 	ldr	pc, [r3, #8]
  4856f4:	e796300a 	ldr	r3, [r6, sl]
  4856f8:	e1a00008 	mov	r0, r8
  4856fc:	e1a0e00f 	mov	lr, pc
  485700:	e593f004 	ldr	pc, [r3, #4]
  485704:	eaffff6d 	b	4854c0 <_ZN18BulletTraceManagerD2Ev+0x1fc>
  485708:	e1a0000a 	mov	r0, sl
  48570c:	e7963009 	ldr	r3, [r6, r9]
  485710:	e1a0e00f 	mov	lr, pc
  485714:	e593f008 	ldr	pc, [r3, #8]
  485718:	e7963009 	ldr	r3, [r6, r9]
  48571c:	e1a0000a 	mov	r0, sl
  485720:	e1a0e00f 	mov	lr, pc
  485724:	e593f004 	ldr	pc, [r3, #4]
  485728:	eaffff59 	b	485494 <_ZN18BulletTraceManagerD2Ev+0x1d0>
  48572c:	e1a00007 	mov	r0, r7
  485730:	e796300a 	ldr	r3, [r6, sl]
  485734:	e1a0e00f 	mov	lr, pc
  485738:	e593f008 	ldr	pc, [r3, #8]
  48573c:	e796300a 	ldr	r3, [r6, sl]
  485740:	e1a00007 	mov	r0, r7
  485744:	e1a0e00f 	mov	lr, pc
  485748:	e593f004 	ldr	pc, [r3, #4]
  48574c:	eaffff44 	b	485464 <_ZN18BulletTraceManagerD2Ev+0x1a0>
  485750:	e1a0000a 	mov	r0, sl
  485754:	e7963009 	ldr	r3, [r6, r9]
  485758:	e1a0e00f 	mov	lr, pc
  48575c:	e593f008 	ldr	pc, [r3, #8]
  485760:	e7963009 	ldr	r3, [r6, r9]
  485764:	e1a0000a 	mov	r0, sl
  485768:	e1a0e00f 	mov	lr, pc
  48576c:	e593f004 	ldr	pc, [r3, #4]
  485770:	eaffff30 	b	485438 <_ZN18BulletTraceManagerD2Ev+0x174>
  485774:	e1a00008 	mov	r0, r8
  485778:	e796300a 	ldr	r3, [r6, sl]
  48577c:	e1a0e00f 	mov	lr, pc
  485780:	e593f008 	ldr	pc, [r3, #8]
  485784:	e796300a 	ldr	r3, [r6, sl]
  485788:	e1a00008 	mov	r0, r8
  48578c:	e1a0e00f 	mov	lr, pc
  485790:	e593f004 	ldr	pc, [r3, #4]
  485794:	eaffff1b 	b	485408 <_ZN18BulletTraceManagerD2Ev+0x144>
  485798:	e1a0000a 	mov	r0, sl
  48579c:	e7963009 	ldr	r3, [r6, r9]
  4857a0:	e1a0e00f 	mov	lr, pc
  4857a4:	e593f008 	ldr	pc, [r3, #8]
  4857a8:	e7963009 	ldr	r3, [r6, r9]
  4857ac:	e1a0000a 	mov	r0, sl
  4857b0:	e1a0e00f 	mov	lr, pc
  4857b4:	e593f004 	ldr	pc, [r3, #4]
  4857b8:	eaffff07 	b	4853dc <_ZN18BulletTraceManagerD2Ev+0x118>
  4857bc:	e1a00007 	mov	r0, r7
  4857c0:	e796300a 	ldr	r3, [r6, sl]
  4857c4:	e1a0e00f 	mov	lr, pc
  4857c8:	e593f008 	ldr	pc, [r3, #8]
  4857cc:	e796300a 	ldr	r3, [r6, sl]
  4857d0:	e1a00007 	mov	r0, r7
  4857d4:	e1a0e00f 	mov	lr, pc
  4857d8:	e593f004 	ldr	pc, [r3, #4]
  4857dc:	eafffef2 	b	4853ac <_ZN18BulletTraceManagerD2Ev+0xe8>
  4857e0:	e1a0000a 	mov	r0, sl
  4857e4:	e7963009 	ldr	r3, [r6, r9]
  4857e8:	e1a0e00f 	mov	lr, pc
  4857ec:	e593f008 	ldr	pc, [r3, #8]
  4857f0:	e7963009 	ldr	r3, [r6, r9]
  4857f4:	e1a0000a 	mov	r0, sl
  4857f8:	e1a0e00f 	mov	lr, pc
  4857fc:	e593f004 	ldr	pc, [r3, #4]
  485800:	eafffede 	b	485380 <_ZN18BulletTraceManagerD2Ev+0xbc>
  485804:	e1a00008 	mov	r0, r8
  485808:	e796300a 	ldr	r3, [r6, sl]
  48580c:	e1a0e00f 	mov	lr, pc
  485810:	e593f008 	ldr	pc, [r3, #8]
  485814:	e796300a 	ldr	r3, [r6, sl]
  485818:	e1a00008 	mov	r0, r8
  48581c:	e1a0e00f 	mov	lr, pc
  485820:	e593f004 	ldr	pc, [r3, #4]
  485824:	eafffec9 	b	485350 <_ZN18BulletTraceManagerD2Ev+0x8c>
  485828:	e1a00008 	mov	r0, r8
  48582c:	e796300a 	ldr	r3, [r6, sl]
  485830:	e1a0e00f 	mov	lr, pc
  485834:	e593f008 	ldr	pc, [r3, #8]
  485838:	e796300a 	ldr	r3, [r6, sl]
  48583c:	e1a00008 	mov	r0, r8
  485840:	e1a0e00f 	mov	lr, pc
  485844:	e593f004 	ldr	pc, [r3, #4]
  485848:	eafffeb5 	b	485324 <_ZN18BulletTraceManagerD2Ev+0x60>
