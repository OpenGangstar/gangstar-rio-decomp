/* _ZNK13StringManager9getStringEi
 * StringManager::getString(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19438
 * Address: 0x00524548  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19438
 * Status: analysis listing
 */

00524548 <_ZNK13StringManager9getStringEi>:
  524548:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  52454c:	e1a05001 	mov	r5, r1
  524550:	e1a04000 	mov	r4, r0
  524554:	ebf94378 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  524558:	ebf943a7 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  52455c:	e3500000 	cmp	r0, #0	; 0x0
  524560:	0a00003d 	beq	52465c <_ZNK13StringManager9getStringEi+0x114>
  524564:	e2453c31 	sub	r3, r5, #12544	; 0x3100
  524568:	e2433005 	sub	r3, r3, #5	; 0x5
  52456c:	e3530038 	cmp	r3, #56	; 0x38
  524570:	908ff103 	addls	pc, pc, r3, lsl #2
  524574:	ea000038 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524578:	ea000076 	b	524758 <_ZNK13StringManager9getStringEi+0x210>
  52457c:	ea000036 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524580:	ea000078 	b	524768 <_ZNK13StringManager9getStringEi+0x220>
  524584:	ea000034 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524588:	ea000074 	b	524760 <_ZNK13StringManager9getStringEi+0x218>
  52458c:	ea000032 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524590:	ea00007c 	b	524788 <_ZNK13StringManager9getStringEi+0x240>
  524594:	ea000030 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524598:	ea000078 	b	524780 <_ZNK13StringManager9getStringEi+0x238>
  52459c:	ea00002e 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245a0:	ea000074 	b	524778 <_ZNK13StringManager9getStringEi+0x230>
  5245a4:	ea00002c 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245a8:	ea000070 	b	524770 <_ZNK13StringManager9getStringEi+0x228>
  5245ac:	ea00002a 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245b0:	ea00004a 	b	5246e0 <_ZNK13StringManager9getStringEi+0x198>
  5245b4:	ea000028 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245b8:	ea00007c 	b	5247b0 <_ZNK13StringManager9getStringEi+0x268>
  5245bc:	ea000026 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245c0:	ea00007e 	b	5247c0 <_ZNK13StringManager9getStringEi+0x278>
  5245c4:	ea000024 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245c8:	ea00007a 	b	5247b8 <_ZNK13StringManager9getStringEi+0x270>
  5245cc:	ea000022 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245d0:	ea000074 	b	5247a8 <_ZNK13StringManager9getStringEi+0x260>
  5245d4:	ea000020 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245d8:	ea000070 	b	5247a0 <_ZNK13StringManager9getStringEi+0x258>
  5245dc:	ea00001e 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245e0:	ea00006c 	b	524798 <_ZNK13StringManager9getStringEi+0x250>
  5245e4:	ea00001c 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245e8:	ea000068 	b	524790 <_ZNK13StringManager9getStringEi+0x248>
  5245ec:	ea00001a 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245f0:	ea000054 	b	524748 <_ZNK13StringManager9getStringEi+0x200>
  5245f4:	ea000018 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  5245f8:	ea000050 	b	524740 <_ZNK13StringManager9getStringEi+0x1f8>
  5245fc:	ea000016 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524600:	ea00004c 	b	524738 <_ZNK13StringManager9getStringEi+0x1f0>
  524604:	ea000014 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524608:	ea000048 	b	524730 <_ZNK13StringManager9getStringEi+0x1e8>
  52460c:	ea000012 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524610:	ea000044 	b	524728 <_ZNK13StringManager9getStringEi+0x1e0>
  524614:	ea000010 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524618:	ea000040 	b	524720 <_ZNK13StringManager9getStringEi+0x1d8>
  52461c:	ea00000e 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524620:	ea00003c 	b	524718 <_ZNK13StringManager9getStringEi+0x1d0>
  524624:	ea00000c 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524628:	ea000038 	b	524710 <_ZNK13StringManager9getStringEi+0x1c8>
  52462c:	ea00000a 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524630:	ea000034 	b	524708 <_ZNK13StringManager9getStringEi+0x1c0>
  524634:	ea000008 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524638:	ea000030 	b	524700 <_ZNK13StringManager9getStringEi+0x1b8>
  52463c:	ea000006 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524640:	ea00002c 	b	5246f8 <_ZNK13StringManager9getStringEi+0x1b0>
  524644:	ea000004 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524648:	ea000003 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  52464c:	ea000002 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524650:	ea000026 	b	5246f0 <_ZNK13StringManager9getStringEi+0x1a8>
  524654:	ea000000 	b	52465c <_ZNK13StringManager9getStringEi+0x114>
  524658:	ea00003c 	b	524750 <_ZNK13StringManager9getStringEi+0x208>
  52465c:	e3550000 	cmp	r5, #0	; 0x0
  524660:	aa000002 	bge	524670 <_ZNK13StringManager9getStringEi+0x128>
  524664:	e59f315c 	ldr	r3, [pc, #348]	; 5247c8 <_ZNK13StringManager9getStringEi+0x280>
  524668:	e79f0003 	ldr	r0, [pc, r3]
  52466c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  524670:	e1a07a05 	lsl	r7, r5, #20
  524674:	e7e35655 	ubfx	r5, r5, #12, #4
  524678:	e1a07a27 	lsr	r7, r7, #20
  52467c:	e0856105 	add	r6, r5, r5, lsl #2
  524680:	e1a07187 	lsl	r7, r7, #3
  524684:	e1a06106 	lsl	r6, r6, #2
  524688:	e1a00004 	mov	r0, r4
  52468c:	e594101c 	ldr	r1, [r4, #28]
  524690:	e1a02005 	mov	r2, r5
  524694:	ebfff791 	bl	5224e0 <_ZNK13StringManager17isPackSheetLoadedEjj>
  524698:	e3500000 	cmp	r0, #0	; 0x0
  52469c:	0a000005 	beq	5246b8 <_ZNK13StringManager9getStringEi+0x170>
  5246a0:	e5943010 	ldr	r3, [r4, #16]
  5246a4:	e0836006 	add	r6, r3, r6
  5246a8:	e5963008 	ldr	r3, [r6, #8]
  5246ac:	e0837007 	add	r7, r3, r7
  5246b0:	e5970004 	ldr	r0, [r7, #4]
  5246b4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5246b8:	e1a02005 	mov	r2, r5
  5246bc:	e1a00004 	mov	r0, r4
  5246c0:	e594101c 	ldr	r1, [r4, #28]
  5246c4:	ebfffc32 	bl	523794 <_ZN13StringManager13loadPackSheetEjj>
  5246c8:	e5943010 	ldr	r3, [r4, #16]
  5246cc:	e0836006 	add	r6, r3, r6
  5246d0:	e5963008 	ldr	r3, [r6, #8]
  5246d4:	e0837007 	add	r7, r3, r7
  5246d8:	e5970004 	ldr	r0, [r7, #4]
  5246dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5246e0:	e30172e0 	movw	r7, #4832	; 0x12e0
  5246e4:	e3a0603c 	mov	r6, #60	; 0x3c
  5246e8:	e3a05003 	mov	r5, #3	; 0x3
  5246ec:	eaffffe5 	b	524688 <_ZNK13StringManager9getStringEi+0x140>
  5246f0:	e3017378 	movw	r7, #4984	; 0x1378
  5246f4:	eafffffa 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5246f8:	e3017370 	movw	r7, #4976	; 0x1370
  5246fc:	eafffff8 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524700:	e3017368 	movw	r7, #4968	; 0x1368
  524704:	eafffff6 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524708:	e3017360 	movw	r7, #4960	; 0x1360
  52470c:	eafffff4 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524710:	e3017358 	movw	r7, #4952	; 0x1358
  524714:	eafffff2 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524718:	e3017350 	movw	r7, #4944	; 0x1350
  52471c:	eafffff0 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524720:	e3017348 	movw	r7, #4936	; 0x1348
  524724:	eaffffee 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524728:	e3a07d4d 	mov	r7, #4928	; 0x1340
  52472c:	eaffffec 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524730:	e3017338 	movw	r7, #4920	; 0x1338
  524734:	eaffffea 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524738:	e3017330 	movw	r7, #4912	; 0x1330
  52473c:	eaffffe8 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524740:	e3017328 	movw	r7, #4904	; 0x1328
  524744:	eaffffe6 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524748:	e3017320 	movw	r7, #4896	; 0x1320
  52474c:	eaffffe4 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524750:	e3a07d4e 	mov	r7, #4992	; 0x1380
  524754:	eaffffe2 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524758:	e30172a8 	movw	r7, #4776	; 0x12a8
  52475c:	eaffffe0 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524760:	e30172b8 	movw	r7, #4792	; 0x12b8
  524764:	eaffffde 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524768:	e30172b0 	movw	r7, #4784	; 0x12b0
  52476c:	eaffffdc 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524770:	e30172d8 	movw	r7, #4824	; 0x12d8
  524774:	eaffffda 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524778:	e30172d0 	movw	r7, #4816	; 0x12d0
  52477c:	eaffffd8 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524780:	e30172c8 	movw	r7, #4808	; 0x12c8
  524784:	eaffffd6 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524788:	e3a07d4b 	mov	r7, #4800	; 0x12c0
  52478c:	eaffffd4 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524790:	e3017318 	movw	r7, #4888	; 0x1318
  524794:	eaffffd2 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  524798:	e3017310 	movw	r7, #4880	; 0x1310
  52479c:	eaffffd0 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247a0:	e3017308 	movw	r7, #4872	; 0x1308
  5247a4:	eaffffce 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247a8:	e3a07c13 	mov	r7, #4864	; 0x1300
  5247ac:	eaffffcc 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247b0:	e30172e8 	movw	r7, #4840	; 0x12e8
  5247b4:	eaffffca 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247b8:	e30172f8 	movw	r7, #4856	; 0x12f8
  5247bc:	eaffffc8 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247c0:	e30172f0 	movw	r7, #4848	; 0x12f0
  5247c4:	eaffffc6 	b	5246e4 <_ZNK13StringManager9getStringEi+0x19c>
  5247c8:	00905170 	.word	0x00905170
