/* _ZN12AnimatorTree19enableInterpolationEb
 * AnimatorTree::enableInterpolation(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12710
 * Address: 0x004cb388  Size: 0x30c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 12710
 * Status: analysis listing
 */

004cb388 <_ZN12AnimatorTree19enableInterpolationEb>:
  4cb388:	e92d4070 	push	{r4, r5, r6, lr}
  4cb38c:	e5904004 	ldr	r4, [r0, #4]
  4cb390:	e2215001 	eor	r5, r1, #1	; 0x1
  4cb394:	e5943004 	ldr	r3, [r4, #4]
  4cb398:	e5933014 	ldr	r3, [r3, #20]
  4cb39c:	e1530005 	cmp	r3, r5
  4cb3a0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4cb3a4:	e594301c 	ldr	r3, [r4, #28]
  4cb3a8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3ac:	0a00008d 	beq	4cb5e8 <_ZN12AnimatorTree19enableInterpolationEb+0x260>
  4cb3b0:	e5835014 	str	r5, [r3, #20]
  4cb3b4:	e5943024 	ldr	r3, [r4, #36]
  4cb3b8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3bc:	0a000025 	beq	4cb458 <_ZN12AnimatorTree19enableInterpolationEb+0xd0>
  4cb3c0:	e5835014 	str	r5, [r3, #20]
  4cb3c4:	e5943014 	ldr	r3, [r4, #20]
  4cb3c8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3cc:	0a00002b 	beq	4cb480 <_ZN12AnimatorTree19enableInterpolationEb+0xf8>
  4cb3d0:	e5835014 	str	r5, [r3, #20]
  4cb3d4:	e594303c 	ldr	r3, [r4, #60]
  4cb3d8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3dc:	0a000077 	beq	4cb5c0 <_ZN12AnimatorTree19enableInterpolationEb+0x238>
  4cb3e0:	e5835014 	str	r5, [r3, #20]
  4cb3e4:	e5943044 	ldr	r3, [r4, #68]
  4cb3e8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3ec:	0a00002d 	beq	4cb4a8 <_ZN12AnimatorTree19enableInterpolationEb+0x120>
  4cb3f0:	e5835014 	str	r5, [r3, #20]
  4cb3f4:	e5943034 	ldr	r3, [r4, #52]
  4cb3f8:	e3530000 	cmp	r3, #0	; 0x0
  4cb3fc:	0a000033 	beq	4cb4d0 <_ZN12AnimatorTree19enableInterpolationEb+0x148>
  4cb400:	e5835014 	str	r5, [r3, #20]
  4cb404:	e594304c 	ldr	r3, [r4, #76]
  4cb408:	e3530000 	cmp	r3, #0	; 0x0
  4cb40c:	0a000061 	beq	4cb598 <_ZN12AnimatorTree19enableInterpolationEb+0x210>
  4cb410:	e5835014 	str	r5, [r3, #20]
  4cb414:	e594302c 	ldr	r3, [r4, #44]
  4cb418:	e3530000 	cmp	r3, #0	; 0x0
  4cb41c:	0a000035 	beq	4cb4f8 <_ZN12AnimatorTree19enableInterpolationEb+0x170>
  4cb420:	e5835014 	str	r5, [r3, #20]
  4cb424:	e594300c 	ldr	r3, [r4, #12]
  4cb428:	e3530000 	cmp	r3, #0	; 0x0
  4cb42c:	0a00003b 	beq	4cb520 <_ZN12AnimatorTree19enableInterpolationEb+0x198>
  4cb430:	e5835014 	str	r5, [r3, #20]
  4cb434:	e5943054 	ldr	r3, [r4, #84]
  4cb438:	e3530000 	cmp	r3, #0	; 0x0
  4cb43c:	0a00004b 	beq	4cb570 <_ZN12AnimatorTree19enableInterpolationEb+0x1e8>
  4cb440:	e5835014 	str	r5, [r3, #20]
  4cb444:	e5943004 	ldr	r3, [r4, #4]
  4cb448:	e3530000 	cmp	r3, #0	; 0x0
  4cb44c:	0a00003d 	beq	4cb548 <_ZN12AnimatorTree19enableInterpolationEb+0x1c0>
  4cb450:	e5835014 	str	r5, [r3, #20]
  4cb454:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cb458:	e59f01b0 	ldr	r0, [pc, #432]	; 4cb610 <_ZN12AnimatorTree19enableInterpolationEb+0x288>
  4cb45c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb460:	e59f21ac 	ldr	r2, [pc, #428]	; 4cb614 <_ZN12AnimatorTree19enableInterpolationEb+0x28c>
  4cb464:	e59f31ac 	ldr	r3, [pc, #428]	; 4cb618 <_ZN12AnimatorTree19enableInterpolationEb+0x290>
  4cb468:	e08f0000 	add	r0, pc, r0
  4cb46c:	e08f2002 	add	r2, pc, r2
  4cb470:	e08f3003 	add	r3, pc, r3
  4cb474:	ebfa97c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb478:	e5943024 	ldr	r3, [r4, #36]
  4cb47c:	eaffffcf 	b	4cb3c0 <_ZN12AnimatorTree19enableInterpolationEb+0x38>
  4cb480:	e59f0194 	ldr	r0, [pc, #404]	; 4cb61c <_ZN12AnimatorTree19enableInterpolationEb+0x294>
  4cb484:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb488:	e59f2190 	ldr	r2, [pc, #400]	; 4cb620 <_ZN12AnimatorTree19enableInterpolationEb+0x298>
  4cb48c:	e59f3190 	ldr	r3, [pc, #400]	; 4cb624 <_ZN12AnimatorTree19enableInterpolationEb+0x29c>
  4cb490:	e08f0000 	add	r0, pc, r0
  4cb494:	e08f2002 	add	r2, pc, r2
  4cb498:	e08f3003 	add	r3, pc, r3
  4cb49c:	ebfa97b7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb4a0:	e5943014 	ldr	r3, [r4, #20]
  4cb4a4:	eaffffc9 	b	4cb3d0 <_ZN12AnimatorTree19enableInterpolationEb+0x48>
  4cb4a8:	e59f0178 	ldr	r0, [pc, #376]	; 4cb628 <_ZN12AnimatorTree19enableInterpolationEb+0x2a0>
  4cb4ac:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb4b0:	e59f2174 	ldr	r2, [pc, #372]	; 4cb62c <_ZN12AnimatorTree19enableInterpolationEb+0x2a4>
  4cb4b4:	e59f3174 	ldr	r3, [pc, #372]	; 4cb630 <_ZN12AnimatorTree19enableInterpolationEb+0x2a8>
  4cb4b8:	e08f0000 	add	r0, pc, r0
  4cb4bc:	e08f2002 	add	r2, pc, r2
  4cb4c0:	e08f3003 	add	r3, pc, r3
  4cb4c4:	ebfa97ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb4c8:	e5943044 	ldr	r3, [r4, #68]
  4cb4cc:	eaffffc7 	b	4cb3f0 <_ZN12AnimatorTree19enableInterpolationEb+0x68>
  4cb4d0:	e59f015c 	ldr	r0, [pc, #348]	; 4cb634 <_ZN12AnimatorTree19enableInterpolationEb+0x2ac>
  4cb4d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb4d8:	e59f2158 	ldr	r2, [pc, #344]	; 4cb638 <_ZN12AnimatorTree19enableInterpolationEb+0x2b0>
  4cb4dc:	e59f3158 	ldr	r3, [pc, #344]	; 4cb63c <_ZN12AnimatorTree19enableInterpolationEb+0x2b4>
  4cb4e0:	e08f0000 	add	r0, pc, r0
  4cb4e4:	e08f2002 	add	r2, pc, r2
  4cb4e8:	e08f3003 	add	r3, pc, r3
  4cb4ec:	ebfa97a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb4f0:	e5943034 	ldr	r3, [r4, #52]
  4cb4f4:	eaffffc1 	b	4cb400 <_ZN12AnimatorTree19enableInterpolationEb+0x78>
  4cb4f8:	e59f0140 	ldr	r0, [pc, #320]	; 4cb640 <_ZN12AnimatorTree19enableInterpolationEb+0x2b8>
  4cb4fc:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb500:	e59f213c 	ldr	r2, [pc, #316]	; 4cb644 <_ZN12AnimatorTree19enableInterpolationEb+0x2bc>
  4cb504:	e59f313c 	ldr	r3, [pc, #316]	; 4cb648 <_ZN12AnimatorTree19enableInterpolationEb+0x2c0>
  4cb508:	e08f0000 	add	r0, pc, r0
  4cb50c:	e08f2002 	add	r2, pc, r2
  4cb510:	e08f3003 	add	r3, pc, r3
  4cb514:	ebfa9799 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb518:	e594302c 	ldr	r3, [r4, #44]
  4cb51c:	eaffffbf 	b	4cb420 <_ZN12AnimatorTree19enableInterpolationEb+0x98>
  4cb520:	e59f0124 	ldr	r0, [pc, #292]	; 4cb64c <_ZN12AnimatorTree19enableInterpolationEb+0x2c4>
  4cb524:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb528:	e59f2120 	ldr	r2, [pc, #288]	; 4cb650 <_ZN12AnimatorTree19enableInterpolationEb+0x2c8>
  4cb52c:	e59f3120 	ldr	r3, [pc, #288]	; 4cb654 <_ZN12AnimatorTree19enableInterpolationEb+0x2cc>
  4cb530:	e08f0000 	add	r0, pc, r0
  4cb534:	e08f2002 	add	r2, pc, r2
  4cb538:	e08f3003 	add	r3, pc, r3
  4cb53c:	ebfa978f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb540:	e594300c 	ldr	r3, [r4, #12]
  4cb544:	eaffffb9 	b	4cb430 <_ZN12AnimatorTree19enableInterpolationEb+0xa8>
  4cb548:	e59f0108 	ldr	r0, [pc, #264]	; 4cb658 <_ZN12AnimatorTree19enableInterpolationEb+0x2d0>
  4cb54c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb550:	e59f2104 	ldr	r2, [pc, #260]	; 4cb65c <_ZN12AnimatorTree19enableInterpolationEb+0x2d4>
  4cb554:	e59f3104 	ldr	r3, [pc, #260]	; 4cb660 <_ZN12AnimatorTree19enableInterpolationEb+0x2d8>
  4cb558:	e08f0000 	add	r0, pc, r0
  4cb55c:	e08f2002 	add	r2, pc, r2
  4cb560:	e08f3003 	add	r3, pc, r3
  4cb564:	ebfa9785 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb568:	e5943004 	ldr	r3, [r4, #4]
  4cb56c:	eaffffb7 	b	4cb450 <_ZN12AnimatorTree19enableInterpolationEb+0xc8>
  4cb570:	e59f00ec 	ldr	r0, [pc, #236]	; 4cb664 <_ZN12AnimatorTree19enableInterpolationEb+0x2dc>
  4cb574:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb578:	e59f20e8 	ldr	r2, [pc, #232]	; 4cb668 <_ZN12AnimatorTree19enableInterpolationEb+0x2e0>
  4cb57c:	e59f30e8 	ldr	r3, [pc, #232]	; 4cb66c <_ZN12AnimatorTree19enableInterpolationEb+0x2e4>
  4cb580:	e08f0000 	add	r0, pc, r0
  4cb584:	e08f2002 	add	r2, pc, r2
  4cb588:	e08f3003 	add	r3, pc, r3
  4cb58c:	ebfa977b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb590:	e5943054 	ldr	r3, [r4, #84]
  4cb594:	eaffffa9 	b	4cb440 <_ZN12AnimatorTree19enableInterpolationEb+0xb8>
  4cb598:	e59f00d0 	ldr	r0, [pc, #208]	; 4cb670 <_ZN12AnimatorTree19enableInterpolationEb+0x2e8>
  4cb59c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb5a0:	e59f20cc 	ldr	r2, [pc, #204]	; 4cb674 <_ZN12AnimatorTree19enableInterpolationEb+0x2ec>
  4cb5a4:	e59f30cc 	ldr	r3, [pc, #204]	; 4cb678 <_ZN12AnimatorTree19enableInterpolationEb+0x2f0>
  4cb5a8:	e08f0000 	add	r0, pc, r0
  4cb5ac:	e08f2002 	add	r2, pc, r2
  4cb5b0:	e08f3003 	add	r3, pc, r3
  4cb5b4:	ebfa9771 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb5b8:	e594304c 	ldr	r3, [r4, #76]
  4cb5bc:	eaffff93 	b	4cb410 <_ZN12AnimatorTree19enableInterpolationEb+0x88>
  4cb5c0:	e59f00b4 	ldr	r0, [pc, #180]	; 4cb67c <_ZN12AnimatorTree19enableInterpolationEb+0x2f4>
  4cb5c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb5c8:	e59f20b0 	ldr	r2, [pc, #176]	; 4cb680 <_ZN12AnimatorTree19enableInterpolationEb+0x2f8>
  4cb5cc:	e59f30b0 	ldr	r3, [pc, #176]	; 4cb684 <_ZN12AnimatorTree19enableInterpolationEb+0x2fc>
  4cb5d0:	e08f0000 	add	r0, pc, r0
  4cb5d4:	e08f2002 	add	r2, pc, r2
  4cb5d8:	e08f3003 	add	r3, pc, r3
  4cb5dc:	ebfa9767 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb5e0:	e594303c 	ldr	r3, [r4, #60]
  4cb5e4:	eaffff7d 	b	4cb3e0 <_ZN12AnimatorTree19enableInterpolationEb+0x58>
  4cb5e8:	e59f0098 	ldr	r0, [pc, #152]	; 4cb688 <_ZN12AnimatorTree19enableInterpolationEb+0x300>
  4cb5ec:	e3a010a6 	mov	r1, #166	; 0xa6
  4cb5f0:	e59f2094 	ldr	r2, [pc, #148]	; 4cb68c <_ZN12AnimatorTree19enableInterpolationEb+0x304>
  4cb5f4:	e59f3094 	ldr	r3, [pc, #148]	; 4cb690 <_ZN12AnimatorTree19enableInterpolationEb+0x308>
  4cb5f8:	e08f0000 	add	r0, pc, r0
  4cb5fc:	e08f2002 	add	r2, pc, r2
  4cb600:	e08f3003 	add	r3, pc, r3
  4cb604:	ebfa975d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cb608:	e594301c 	ldr	r3, [r4, #28]
  4cb60c:	eaffff67 	b	4cb3b0 <_ZN12AnimatorTree19enableInterpolationEb+0x28>
  4cb610:	0085e92c 	.word	0x0085e92c
  4cb614:	008799dc 	.word	0x008799dc
  4cb618:	0085e960 	.word	0x0085e960
  4cb61c:	0085e904 	.word	0x0085e904
  4cb620:	00879ad4 	.word	0x00879ad4
  4cb624:	0085e938 	.word	0x0085e938
  4cb628:	0085e8dc 	.word	0x0085e8dc
  4cb62c:	0087998c 	.word	0x0087998c
  4cb630:	0085e910 	.word	0x0085e910
  4cb634:	0085e8b4 	.word	0x0085e8b4
  4cb638:	00879a84 	.word	0x00879a84
  4cb63c:	0085e8e8 	.word	0x0085e8e8
  4cb640:	0085e88c 	.word	0x0085e88c
  4cb644:	00879a5c 	.word	0x00879a5c
  4cb648:	0085e8c0 	.word	0x0085e8c0
  4cb64c:	0085e864 	.word	0x0085e864
  4cb650:	0087996c 	.word	0x0087996c
  4cb654:	0085e898 	.word	0x0085e898
  4cb658:	0085e83c 	.word	0x0085e83c
  4cb65c:	00879a0c 	.word	0x00879a0c
  4cb660:	0085e870 	.word	0x0085e870
  4cb664:	0085e814 	.word	0x0085e814
  4cb668:	0087997c 	.word	0x0087997c
  4cb66c:	0085e848 	.word	0x0085e848
  4cb670:	0085e7ec 	.word	0x0085e7ec
  4cb674:	0087989c 	.word	0x0087989c
  4cb678:	0085e820 	.word	0x0085e820
  4cb67c:	0085e7c4 	.word	0x0085e7c4
  4cb680:	00879874 	.word	0x00879874
  4cb684:	0085e7f8 	.word	0x0085e7f8
  4cb688:	0085e79c 	.word	0x0085e79c
  4cb68c:	0087984c 	.word	0x0087984c
  4cb690:	0085e7d0 	.word	0x0085e7d0
