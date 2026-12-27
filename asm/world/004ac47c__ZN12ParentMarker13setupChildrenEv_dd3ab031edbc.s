/* _ZN12ParentMarker13setupChildrenEv
 * ParentMarker::setupChildren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18469
 * Address: 0x004ac47c  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 18469
 * Status: analysis listing
 */

004ac47c <_ZN12ParentMarker13setupChildrenEv>:
  4ac47c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ac480:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4ac484:	e5905098 	ldr	r5, [r0, #152]
  4ac488:	e59f124c 	ldr	r1, [pc, #588]	; 4ac6dc <_ZN12ParentMarker13setupChildrenEv+0x260>
  4ac48c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4ac490:	e1a04000 	mov	r4, r0
  4ac494:	e3a02032 	mov	r2, #50	; 0x32
  4ac498:	e3a03002 	mov	r3, #2	; 0x2
  4ac49c:	e08f1001 	add	r1, pc, r1
  4ac4a0:	e1a00285 	lsl	r0, r5, #5
  4ac4a4:	ebfb7f80 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ac4a8:	e3550000 	cmp	r5, #0	; 0x0
  4ac4ac:	e1a07000 	mov	r7, r0
  4ac4b0:	0a000010 	beq	4ac4f8 <_ZN12ParentMarker13setupChildrenEv+0x7c>
  4ac4b4:	eeb77a00 	fconsts	s14, #112
  4ac4b8:	e3a02000 	mov	r2, #0	; 0x0
  4ac4bc:	e1a03000 	mov	r3, r0
  4ac4c0:	e1a01002 	mov	r1, r2
  4ac4c4:	eddf7a83 	flds	s15, [pc, #524]
  4ac4c8:	e2822001 	add	r2, r2, #1	; 0x1
  4ac4cc:	e5831000 	str	r1, [r3]
  4ac4d0:	e1520005 	cmp	r2, r5
  4ac4d4:	edc37a01 	fsts	s15, [r3, #4]
  4ac4d8:	edc37a02 	fsts	s15, [r3, #8]
  4ac4dc:	edc37a03 	fsts	s15, [r3, #12]
  4ac4e0:	edc37a04 	fsts	s15, [r3, #16]
  4ac4e4:	edc37a05 	fsts	s15, [r3, #20]
  4ac4e8:	edc37a06 	fsts	s15, [r3, #24]
  4ac4ec:	ed837a07 	fsts	s14, [r3, #28]
  4ac4f0:	e2833020 	add	r3, r3, #32	; 0x20
  4ac4f4:	1afffff3 	bne	4ac4c8 <_ZN12ParentMarker13setupChildrenEv+0x4c>
  4ac4f8:	e5943098 	ldr	r3, [r4, #152]
  4ac4fc:	e5847094 	str	r7, [r4, #148]
  4ac500:	e3530000 	cmp	r3, #0	; 0x0
  4ac504:	da000059 	ble	4ac670 <_ZN12ParentMarker13setupChildrenEv+0x1f4>
  4ac508:	e59f31d0 	ldr	r3, [pc, #464]	; 4ac6e0 <_ZN12ParentMarker13setupChildrenEv+0x264>
  4ac50c:	e3a05000 	mov	r5, #0	; 0x0
  4ac510:	e28da00c 	add	sl, sp, #12	; 0xc
  4ac514:	e1a0b00d 	mov	fp, sp
  4ac518:	e79f8003 	ldr	r8, [pc, r3]
  4ac51c:	ea000000 	b	4ac524 <_ZN12ParentMarker13setupChildrenEv+0xa8>
  4ac520:	e5947094 	ldr	r7, [r4, #148]
  4ac524:	e5943088 	ldr	r3, [r4, #136]
  4ac528:	e3a02000 	mov	r2, #0	; 0x0
  4ac52c:	e1a00008 	mov	r0, r8
  4ac530:	e0876285 	add	r6, r7, r5, lsl #5
  4ac534:	e7931105 	ldr	r1, [r3, r5, lsl #2]
  4ac538:	eb04c479 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  4ac53c:	e1a09000 	mov	r9, r0
  4ac540:	e1a01000 	mov	r1, r0
  4ac544:	e1a0000a 	mov	r0, sl
  4ac548:	e5993000 	ldr	r3, [r9]
  4ac54c:	e1a0e00f 	mov	lr, pc
  4ac550:	e593f06c 	ldr	pc, [r3, #108]
  4ac554:	e1a01004 	mov	r1, r4
  4ac558:	e1a0000d 	mov	r0, sp
  4ac55c:	e5943000 	ldr	r3, [r4]
  4ac560:	e1a0e00f 	mov	lr, pc
  4ac564:	e593f06c 	ldr	pc, [r3, #108]
  4ac568:	e5943000 	ldr	r3, [r4]
  4ac56c:	e1a00004 	mov	r0, r4
  4ac570:	eddd7a00 	flds	s15, [sp]
  4ac574:	ed9daa03 	flds	s20, [sp, #12]
  4ac578:	edddaa04 	flds	s21, [sp, #16]
  4ac57c:	ee3aaa67 	fsubs	s20, s20, s15
  4ac580:	ed9dba05 	flds	s22, [sp, #20]
  4ac584:	eddd7a01 	flds	s15, [sp, #4]
  4ac588:	ee7aaae7 	fsubs	s21, s21, s15
  4ac58c:	eddd7a02 	flds	s15, [sp, #8]
  4ac590:	ee3bba67 	fsubs	s22, s22, s15
  4ac594:	e1a0e00f 	mov	lr, pc
  4ac598:	e593f070 	ldr	pc, [r3, #112]
  4ac59c:	e5993000 	ldr	r3, [r9]
  4ac5a0:	e1a02000 	mov	r2, r0
  4ac5a4:	ed909a00 	flds	s18, [r0]
  4ac5a8:	edd08a02 	flds	s17, [r0, #8]
  4ac5ac:	edd09a01 	flds	s19, [r0, #4]
  4ac5b0:	e1a00009 	mov	r0, r9
  4ac5b4:	ed928a03 	flds	s16, [r2, #12]
  4ac5b8:	e1a0e00f 	mov	lr, pc
  4ac5bc:	e593f070 	ldr	pc, [r3, #112]
  4ac5c0:	eeb19a49 	fnegs	s18, s18
  4ac5c4:	eef19a69 	fnegs	s19, s19
  4ac5c8:	eef18a68 	fnegs	s17, s17
  4ac5cc:	edd05a00 	flds	s11, [r0]
  4ac5d0:	ed904a03 	flds	s8, [r0, #12]
  4ac5d4:	ee296a25 	fmuls	s12, s18, s11
  4ac5d8:	edd04a01 	flds	s9, [r0, #4]
  4ac5dc:	ed905a02 	flds	s10, [r0, #8]
  4ac5e0:	e7879285 	str	r9, [r7, r5, lsl #5]
  4ac5e4:	ed86aa01 	fsts	s20, [r6, #4]
  4ac5e8:	edc6aa02 	fsts	s21, [r6, #8]
  4ac5ec:	ed86ba03 	fsts	s22, [r6, #12]
  4ac5f0:	e1a00008 	mov	r0, r8
  4ac5f4:	ee696a04 	fmuls	s13, s18, s8
  4ac5f8:	ee297a84 	fmuls	s14, s19, s8
  4ac5fc:	ee687a84 	fmuls	s15, s17, s8
  4ac600:	ee146a08 	fmscs	s12, s8, s16
  4ac604:	ee456a88 	fmacs	s13, s11, s16
  4ac608:	ee047a88 	fmacs	s14, s9, s16
  4ac60c:	ee457a08 	fmacs	s15, s10, s16
  4ac610:	ee096ae4 	fnmacs	s12, s19, s9
  4ac614:	ee496a85 	fmacs	s13, s19, s10
  4ac618:	ee087aa5 	fmacs	s14, s17, s11
  4ac61c:	ee497a24 	fmacs	s15, s18, s9
  4ac620:	ee086ac5 	fnmacs	s12, s17, s10
  4ac624:	ee486ae4 	fnmacs	s13, s17, s9
  4ac628:	ed866a07 	fsts	s12, [r6, #28]
  4ac62c:	ee097a45 	fnmacs	s14, s18, s10
  4ac630:	edc66a04 	fsts	s13, [r6, #16]
  4ac634:	ee497ae5 	fnmacs	s15, s19, s11
  4ac638:	ed867a05 	fsts	s14, [r6, #20]
  4ac63c:	edc67a06 	fsts	s15, [r6, #24]
  4ac640:	e5943094 	ldr	r3, [r4, #148]
  4ac644:	e7931285 	ldr	r1, [r3, r5, lsl #5]
  4ac648:	eb04c3ef 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4ac64c:	e5943094 	ldr	r3, [r4, #148]
  4ac650:	e1a00008 	mov	r0, r8
  4ac654:	e3a02003 	mov	r2, #3	; 0x3
  4ac658:	e7931285 	ldr	r1, [r3, r5, lsl #5]
  4ac65c:	e2855001 	add	r5, r5, #1	; 0x1
  4ac660:	eb04c57c 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4ac664:	e5943098 	ldr	r3, [r4, #152]
  4ac668:	e1530005 	cmp	r3, r5
  4ac66c:	caffffab 	bgt	4ac520 <_ZN12ParentMarker13setupChildrenEv+0xa4>
  4ac670:	e594a088 	ldr	sl, [r4, #136]
  4ac674:	e594708c 	ldr	r7, [r4, #140]
  4ac678:	e15a0007 	cmp	sl, r7
  4ac67c:	0a000008 	beq	4ac6a4 <_ZN12ParentMarker13setupChildrenEv+0x228>
  4ac680:	e59f305c 	ldr	r3, [pc, #92]	; 4ac6e4 <_ZN12ParentMarker13setupChildrenEv+0x268>
  4ac684:	e1a0500a 	mov	r5, sl
  4ac688:	e79f8003 	ldr	r8, [pc, r3]
  4ac68c:	e4956004 	ldr	r6, [r5], #4
  4ac690:	e246600c 	sub	r6, r6, #12	; 0xc
  4ac694:	e1560008 	cmp	r6, r8
  4ac698:	1a000005 	bne	4ac6b4 <_ZN12ParentMarker13setupChildrenEv+0x238>
  4ac69c:	e1570005 	cmp	r7, r5
  4ac6a0:	1afffff9 	bne	4ac68c <_ZN12ParentMarker13setupChildrenEv+0x210>
  4ac6a4:	e584a08c 	str	sl, [r4, #140]
  4ac6a8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4ac6ac:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4ac6b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ac6b4:	e3e01000 	mvn	r1, #0	; 0x0
  4ac6b8:	e2860008 	add	r0, r6, #8	; 0x8
  4ac6bc:	eb1f5e07 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac6c0:	e3500000 	cmp	r0, #0	; 0x0
  4ac6c4:	cafffff4 	bgt	4ac69c <_ZN12ParentMarker13setupChildrenEv+0x220>
  4ac6c8:	e1a00006 	mov	r0, r6
  4ac6cc:	e3a01000 	mov	r1, #0	; 0x0
  4ac6d0:	ebfb7f2a 	bl	38c380 <_Z10CustomFreePvi>
  4ac6d4:	eafffff0 	b	4ac69c <_ZN12ParentMarker13setupChildrenEv+0x220>
  4ac6d8:	00000000 	.word	0x00000000
  4ac6dc:	0088e890 	.word	0x0088e890
  4ac6e0:	009dc58c 	.word	0x009dc58c
  4ac6e4:	009dcfd4 	.word	0x009dcfd4
