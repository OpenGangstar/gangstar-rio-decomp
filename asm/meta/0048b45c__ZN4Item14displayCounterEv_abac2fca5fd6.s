/* _ZN4Item14displayCounterEv
 * Item::displayCounter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34468
 * Address: 0x0048b45c  Size: 0x2e8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34468
 * Status: analysis listing
 */

0048b45c <_ZN4Item14displayCounterEv>:
  48b45c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  48b460:	e59f42b4 	ldr	r4, [pc, #692]	; 48b71c <_ZN4Item14displayCounterEv+0x2c0>
  48b464:	e59f62b4 	ldr	r6, [pc, #692]	; 48b720 <_ZN4Item14displayCounterEv+0x2c4>
  48b468:	e24dd050 	sub	sp, sp, #80	; 0x50
  48b46c:	e08f4004 	add	r4, pc, r4
  48b470:	e5903050 	ldr	r3, [r0, #80]
  48b474:	e1a05000 	mov	r5, r0
  48b478:	e7942006 	ldr	r2, [r4, r6]
  48b47c:	e353009d 	cmp	r3, #157	; 0x9d
  48b480:	e5922000 	ldr	r2, [r2]
  48b484:	e58d204c 	str	r2, [sp, #76]
  48b488:	0a000072 	beq	48b658 <_ZN4Item14displayCounterEv+0x1fc>
  48b48c:	e353009e 	cmp	r3, #158	; 0x9e
  48b490:	0a000040 	beq	48b598 <_ZN4Item14displayCounterEv+0x13c>
  48b494:	e353009f 	cmp	r3, #159	; 0x9f
  48b498:	0a00000f 	beq	48b4dc <_ZN4Item14displayCounterEv+0x80>
  48b49c:	e28d5004 	add	r5, sp, #4	; 0x4
  48b4a0:	e1a00005 	mov	r0, r5
  48b4a4:	ebff3015 	bl	457500 <_ZN8SaveGameC1Ev>
  48b4a8:	ebff43c7 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  48b4ac:	e1a01000 	mov	r1, r0
  48b4b0:	e1a00005 	mov	r0, r5
  48b4b4:	ebff306b 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  48b4b8:	e1a00005 	mov	r0, r5
  48b4bc:	ebff302a 	bl	45756c <_ZN8SaveGameD1Ev>
  48b4c0:	e7943006 	ldr	r3, [r4, r6]
  48b4c4:	e59d204c 	ldr	r2, [sp, #76]
  48b4c8:	e5933000 	ldr	r3, [r3]
  48b4cc:	e1520003 	cmp	r2, r3
  48b4d0:	1a000090 	bne	48b718 <_ZN4Item14displayCounterEv+0x2bc>
  48b4d4:	e28dd050 	add	sp, sp, #80	; 0x50
  48b4d8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  48b4dc:	e59f0240 	ldr	r0, [pc, #576]	; 48b724 <_ZN4Item14displayCounterEv+0x2c8>
  48b4e0:	e3a03001 	mov	r3, #1	; 0x1
  48b4e4:	e3a07000 	mov	r7, #0	; 0x0
  48b4e8:	e5c5309c 	strb	r3, [r5, #156]
  48b4ec:	e7942000 	ldr	r2, [r4, r0]
  48b4f0:	e5923000 	ldr	r3, [r2]
  48b4f4:	e5921004 	ldr	r1, [r2, #4]
  48b4f8:	ea000003 	b	48b50c <_ZN4Item14displayCounterEv+0xb0>
  48b4fc:	e4932004 	ldr	r2, [r3], #4
  48b500:	e5d2209c 	ldrb	r2, [r2, #156]
  48b504:	e3520000 	cmp	r2, #0	; 0x0
  48b508:	12877001 	addne	r7, r7, #1	; 0x1
  48b50c:	e1510003 	cmp	r1, r3
  48b510:	1afffff9 	bne	48b4fc <_ZN4Item14displayCounterEv+0xa0>
  48b514:	e7940000 	ldr	r0, [r4, r0]
  48b518:	e28d500c 	add	r5, sp, #12	; 0xc
  48b51c:	eb0004f1 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  48b520:	e59f1200 	ldr	r1, [pc, #512]	; 48b728 <_ZN4Item14displayCounterEv+0x2cc>
  48b524:	e1a02007 	mov	r2, r7
  48b528:	e08f1001 	add	r1, pc, r1
  48b52c:	e1a03000 	mov	r3, r0
  48b530:	e1a00005 	mov	r0, r5
  48b534:	ebfb9734 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  48b538:	e59f21ec 	ldr	r2, [pc, #492]	; 48b72c <_ZN4Item14displayCounterEv+0x2d0>
  48b53c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  48b540:	e30311f6 	movw	r1, #12790	; 0x31f6
  48b544:	e3403001 	movt	r3, #1	; 0x1
  48b548:	e7942002 	ldr	r2, [r4, r2]
  48b54c:	e5922000 	ldr	r2, [r2]
  48b550:	e7920003 	ldr	r0, [r2, r3]
  48b554:	eb0263fb 	bl	524548 <_ZNK13StringManager9getStringEi>
  48b558:	e1a01000 	mov	r1, r0
  48b55c:	e1a00005 	mov	r0, r5
  48b560:	ebfb97da 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  48b564:	ebfc1528 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b568:	e5903004 	ldr	r3, [r0, #4]
  48b56c:	e3530000 	cmp	r3, #0	; 0x0
  48b570:	0a000003 	beq	48b584 <_ZN4Item14displayCounterEv+0x128>
  48b574:	ebfc1524 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b578:	e1a01005 	mov	r1, r5
  48b57c:	e5900004 	ldr	r0, [r0, #4]
  48b580:	eb04c904 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  48b584:	e59f31a4 	ldr	r3, [pc, #420]	; 48b730 <_ZN4Item14displayCounterEv+0x2d4>
  48b588:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  48b58c:	e7943003 	ldr	r3, [r4, r3]
  48b590:	e5832000 	str	r2, [r3]
  48b594:	eaffffc0 	b	48b49c <_ZN4Item14displayCounterEv+0x40>
  48b598:	e59f0194 	ldr	r0, [pc, #404]	; 48b734 <_ZN4Item14displayCounterEv+0x2d8>
  48b59c:	e3a03001 	mov	r3, #1	; 0x1
  48b5a0:	e3a08000 	mov	r8, #0	; 0x0
  48b5a4:	e5c5309c 	strb	r3, [r5, #156]
  48b5a8:	e7942000 	ldr	r2, [r4, r0]
  48b5ac:	e5923000 	ldr	r3, [r2]
  48b5b0:	e5921004 	ldr	r1, [r2, #4]
  48b5b4:	ea000003 	b	48b5c8 <_ZN4Item14displayCounterEv+0x16c>
  48b5b8:	e4932004 	ldr	r2, [r3], #4
  48b5bc:	e5d2209c 	ldrb	r2, [r2, #156]
  48b5c0:	e3520000 	cmp	r2, #0	; 0x0
  48b5c4:	12888001 	addne	r8, r8, #1	; 0x1
  48b5c8:	e1510003 	cmp	r1, r3
  48b5cc:	1afffff9 	bne	48b5b8 <_ZN4Item14displayCounterEv+0x15c>
  48b5d0:	e7940000 	ldr	r0, [r4, r0]
  48b5d4:	e28d700c 	add	r7, sp, #12	; 0xc
  48b5d8:	eb0004c2 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  48b5dc:	e59f1154 	ldr	r1, [pc, #340]	; 48b738 <_ZN4Item14displayCounterEv+0x2dc>
  48b5e0:	e1a02008 	mov	r2, r8
  48b5e4:	e08f1001 	add	r1, pc, r1
  48b5e8:	e1a03000 	mov	r3, r0
  48b5ec:	e1a00007 	mov	r0, r7
  48b5f0:	ebfb9705 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  48b5f4:	e59f2130 	ldr	r2, [pc, #304]	; 48b72c <_ZN4Item14displayCounterEv+0x2d0>
  48b5f8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  48b5fc:	e30311f9 	movw	r1, #12793	; 0x31f9
  48b600:	e3403001 	movt	r3, #1	; 0x1
  48b604:	e7942002 	ldr	r2, [r4, r2]
  48b608:	e5922000 	ldr	r2, [r2]
  48b60c:	e7920003 	ldr	r0, [r2, r3]
  48b610:	eb0263cc 	bl	524548 <_ZNK13StringManager9getStringEi>
  48b614:	e1a01000 	mov	r1, r0
  48b618:	e1a00007 	mov	r0, r7
  48b61c:	ebfb97ab 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  48b620:	ebfc14f9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b624:	e5903004 	ldr	r3, [r0, #4]
  48b628:	e3530000 	cmp	r3, #0	; 0x0
  48b62c:	0a000003 	beq	48b640 <_ZN4Item14displayCounterEv+0x1e4>
  48b630:	ebfc14f5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b634:	e1a01007 	mov	r1, r7
  48b638:	e5900004 	ldr	r0, [r0, #4]
  48b63c:	eb04c8d5 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  48b640:	e59f30e8 	ldr	r3, [pc, #232]	; 48b730 <_ZN4Item14displayCounterEv+0x2d4>
  48b644:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  48b648:	e7943003 	ldr	r3, [r4, r3]
  48b64c:	e5832000 	str	r2, [r3]
  48b650:	e5953050 	ldr	r3, [r5, #80]
  48b654:	eaffff8e 	b	48b494 <_ZN4Item14displayCounterEv+0x38>
  48b658:	e59f00dc 	ldr	r0, [pc, #220]	; 48b73c <_ZN4Item14displayCounterEv+0x2e0>
  48b65c:	e3a03001 	mov	r3, #1	; 0x1
  48b660:	e3a08000 	mov	r8, #0	; 0x0
  48b664:	e5c5309c 	strb	r3, [r5, #156]
  48b668:	e7942000 	ldr	r2, [r4, r0]
  48b66c:	e5923000 	ldr	r3, [r2]
  48b670:	e5921004 	ldr	r1, [r2, #4]
  48b674:	ea000003 	b	48b688 <_ZN4Item14displayCounterEv+0x22c>
  48b678:	e4932004 	ldr	r2, [r3], #4
  48b67c:	e5d2209c 	ldrb	r2, [r2, #156]
  48b680:	e3520000 	cmp	r2, #0	; 0x0
  48b684:	12888001 	addne	r8, r8, #1	; 0x1
  48b688:	e1510003 	cmp	r1, r3
  48b68c:	1afffff9 	bne	48b678 <_ZN4Item14displayCounterEv+0x21c>
  48b690:	e7940000 	ldr	r0, [r4, r0]
  48b694:	e28d700c 	add	r7, sp, #12	; 0xc
  48b698:	eb000492 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  48b69c:	e59f109c 	ldr	r1, [pc, #156]	; 48b740 <_ZN4Item14displayCounterEv+0x2e4>
  48b6a0:	e1a02008 	mov	r2, r8
  48b6a4:	e08f1001 	add	r1, pc, r1
  48b6a8:	e1a03000 	mov	r3, r0
  48b6ac:	e1a00007 	mov	r0, r7
  48b6b0:	ebfb96d5 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  48b6b4:	e59f2070 	ldr	r2, [pc, #112]	; 48b72c <_ZN4Item14displayCounterEv+0x2d0>
  48b6b8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  48b6bc:	e30311f7 	movw	r1, #12791	; 0x31f7
  48b6c0:	e3403001 	movt	r3, #1	; 0x1
  48b6c4:	e7942002 	ldr	r2, [r4, r2]
  48b6c8:	e5922000 	ldr	r2, [r2]
  48b6cc:	e7920003 	ldr	r0, [r2, r3]
  48b6d0:	eb02639c 	bl	524548 <_ZNK13StringManager9getStringEi>
  48b6d4:	e1a01000 	mov	r1, r0
  48b6d8:	e1a00007 	mov	r0, r7
  48b6dc:	ebfb977b 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  48b6e0:	ebfc14c9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b6e4:	e5903004 	ldr	r3, [r0, #4]
  48b6e8:	e3530000 	cmp	r3, #0	; 0x0
  48b6ec:	0a000003 	beq	48b700 <_ZN4Item14displayCounterEv+0x2a4>
  48b6f0:	ebfc14c5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b6f4:	e1a01007 	mov	r1, r7
  48b6f8:	e5900004 	ldr	r0, [r0, #4]
  48b6fc:	eb04c8a5 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  48b700:	e59f3028 	ldr	r3, [pc, #40]	; 48b730 <_ZN4Item14displayCounterEv+0x2d4>
  48b704:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  48b708:	e7943003 	ldr	r3, [r4, r3]
  48b70c:	e5832000 	str	r2, [r3]
  48b710:	e5953050 	ldr	r3, [r5, #80]
  48b714:	eaffff5c 	b	48b48c <_ZN4Item14displayCounterEv+0x30>
  48b718:	ebfb94c3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  48b71c:	009fa038 	.word	0x009fa038
  48b720:	00004038 	.word	0x00004038
  48b724:	000045dc 	.word	0x000045dc
  48b728:	008adb04 	.word	0x008adb04
  48b72c:	000047e0 	.word	0x000047e0
  48b730:	000041ec 	.word	0x000041ec
  48b734:	00001480 	.word	0x00001480
  48b738:	008ada48 	.word	0x008ada48
  48b73c:	000005a4 	.word	0x000005a4
  48b740:	008ad988 	.word	0x008ad988
