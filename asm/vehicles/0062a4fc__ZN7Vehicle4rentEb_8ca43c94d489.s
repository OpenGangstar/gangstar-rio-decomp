/* _ZN7Vehicle4rentEb
 * Vehicle::rent(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18843
 * Address: 0x0062a4fc  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18843
 * Status: analysis listing
 */

0062a4fc <_ZN7Vehicle4rentEb>:
  62a4fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  62a500:	e5903518 	ldr	r3, [r0, #1304]
  62a504:	e1a07001 	mov	r7, r1
  62a508:	e3a01020 	mov	r1, #32	; 0x20
  62a50c:	e3833801 	orr	r3, r3, #65536	; 0x10000
  62a510:	e5803518 	str	r3, [r0, #1304]
  62a514:	e1a04000 	mov	r4, r0
  62a518:	ebf681e1 	bl	3caca4 <_ZN11LevelObject10setMapIconEi>
  62a51c:	e3570000 	cmp	r7, #0	; 0x0
  62a520:	e1a00004 	mov	r0, r4
  62a524:	13a01003 	movne	r1, #3	; 0x3
  62a528:	03e01000 	mvneq	r1, #0	; 0x0
  62a52c:	e59f5148 	ldr	r5, [pc, #328]	; 62a67c <_ZN7Vehicle4rentEb+0x180>
  62a530:	ebf68432 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  62a534:	e1a00004 	mov	r0, r4
  62a538:	e1a01007 	mov	r1, r7
  62a53c:	e3a02001 	mov	r2, #1	; 0x1
  62a540:	ebf7d7f0 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  62a544:	e59f3134 	ldr	r3, [pc, #308]	; 62a680 <_ZN7Vehicle4rentEb+0x184>
  62a548:	e08f5005 	add	r5, pc, r5
  62a54c:	e7958003 	ldr	r8, [r5, r3]
  62a550:	e5983000 	ldr	r3, [r8]
  62a554:	e3130001 	tst	r3, #1	; 0x1
  62a558:	0a000036 	beq	62a638 <_ZN7Vehicle4rentEb+0x13c>
  62a55c:	e59f6120 	ldr	r6, [pc, #288]	; 62a684 <_ZN7Vehicle4rentEb+0x188>
  62a560:	e7953006 	ldr	r3, [r5, r6]
  62a564:	e5b3a0fc 	ldr	sl, [r3, #252]!
  62a568:	e15a0003 	cmp	sl, r3
  62a56c:	0a000008 	beq	62a594 <_ZN7Vehicle4rentEb+0x98>
  62a570:	e59a3008 	ldr	r3, [sl, #8]
  62a574:	e59a8000 	ldr	r8, [sl]
  62a578:	e1540003 	cmp	r4, r3
  62a57c:	0a000027 	beq	62a620 <_ZN7Vehicle4rentEb+0x124>
  62a580:	e7953006 	ldr	r3, [r5, r6]
  62a584:	e1a0a008 	mov	sl, r8
  62a588:	e28330fc 	add	r3, r3, #252	; 0xfc
  62a58c:	e1580003 	cmp	r8, r3
  62a590:	1afffff6 	bne	62a570 <_ZN7Vehicle4rentEb+0x74>
  62a594:	e3570000 	cmp	r7, #0	; 0x0
  62a598:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  62a59c:	ebf5991a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  62a5a0:	e1a06000 	mov	r6, r0
  62a5a4:	e1a05000 	mov	r5, r0
  62a5a8:	e5b630fc 	ldr	r3, [r6, #252]!
  62a5ac:	e1530006 	cmp	r3, r6
  62a5b0:	0a000006 	beq	62a5d0 <_ZN7Vehicle4rentEb+0xd4>
  62a5b4:	e5932008 	ldr	r2, [r3, #8]
  62a5b8:	e1540002 	cmp	r4, r2
  62a5bc:	0a000003 	beq	62a5d0 <_ZN7Vehicle4rentEb+0xd4>
  62a5c0:	e5933000 	ldr	r3, [r3]
  62a5c4:	e1560003 	cmp	r6, r3
  62a5c8:	1afffff9 	bne	62a5b4 <_ZN7Vehicle4rentEb+0xb8>
  62a5cc:	e1a03006 	mov	r3, r6
  62a5d0:	e1560003 	cmp	r6, r3
  62a5d4:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  62a5d8:	e1a00004 	mov	r0, r4
  62a5dc:	ebf681b2 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  62a5e0:	e59580ec 	ldr	r8, [r5, #236]
  62a5e4:	e1a07000 	mov	r7, r0
  62a5e8:	e3a00018 	mov	r0, #24	; 0x18
  62a5ec:	ebf5875d 	bl	38c368 <_Z11CustomAllocj>
  62a5f0:	e1a01006 	mov	r1, r6
  62a5f4:	e3700008 	cmn	r0, #8	; 0x8
  62a5f8:	15808010 	strne	r8, [r0, #16]
  62a5fc:	13a03000 	movne	r3, #0	; 0x0
  62a600:	1580700c 	strne	r7, [r0, #12]
  62a604:	15803014 	strne	r3, [r0, #20]
  62a608:	15804008 	strne	r4, [r0, #8]
  62a60c:	eb184383 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  62a610:	e59530ec 	ldr	r3, [r5, #236]
  62a614:	e2833001 	add	r3, r3, #1	; 0x1
  62a618:	e58530ec 	str	r3, [r5, #236]
  62a61c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  62a620:	e1a0000a 	mov	r0, sl
  62a624:	eb184383 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  62a628:	e1a0000a 	mov	r0, sl
  62a62c:	e3a01000 	mov	r1, #0	; 0x0
  62a630:	ebf58752 	bl	38c380 <_Z10CustomFreePvi>
  62a634:	eaffffd1 	b	62a580 <_ZN7Vehicle4rentEb+0x84>
  62a638:	e1a00008 	mov	r0, r8
  62a63c:	ebf51a1d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62a640:	e3500000 	cmp	r0, #0	; 0x0
  62a644:	0affffc4 	beq	62a55c <_ZN7Vehicle4rentEb+0x60>
  62a648:	e59f6034 	ldr	r6, [pc, #52]	; 62a684 <_ZN7Vehicle4rentEb+0x188>
  62a64c:	e795a006 	ldr	sl, [r5, r6]
  62a650:	e1a0000a 	mov	r0, sl
  62a654:	ebfe3e7b 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  62a658:	e1a00008 	mov	r0, r8
  62a65c:	ebf51ac3 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62a660:	e59f3020 	ldr	r3, [pc, #32]	; 62a688 <_ZN7Vehicle4rentEb+0x18c>
  62a664:	e1a0000a 	mov	r0, sl
  62a668:	e7951003 	ldr	r1, [r5, r3]
  62a66c:	e59f3018 	ldr	r3, [pc, #24]	; 62a68c <_ZN7Vehicle4rentEb+0x190>
  62a670:	e7952003 	ldr	r2, [r5, r3]
  62a674:	ebf518e9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62a678:	eaffffb8 	b	62a560 <_ZN7Vehicle4rentEb+0x64>
  62a67c:	0085af5c 	.word	0x0085af5c
  62a680:	00000fd4 	.word	0x00000fd4
  62a684:	00002a7c 	.word	0x00002a7c
  62a688:	00003998 	.word	0x00003998
  62a68c:	00001838 	.word	0x00001838
