/* _ZN11LevelObject13showHighlightEi
 * LevelObject::showHighlight(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10846
 * Address: 0x003cb600  Size: 0x300
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 10846
 * Status: analysis listing
 */

003cb600 <_ZN11LevelObject13showHighlightEi>:
  3cb600:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cb604:	e1d033db 	ldrsb	r3, [r0, #59]
  3cb608:	e24dd050 	sub	sp, sp, #80	; 0x50
  3cb60c:	e1a04000 	mov	r4, r0
  3cb610:	e1530001 	cmp	r3, r1
  3cb614:	e1a06001 	mov	r6, r1
  3cb618:	0a000014 	beq	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb61c:	e5903028 	ldr	r3, [r0, #40]
  3cb620:	e3530000 	cmp	r3, #0	; 0x0
  3cb624:	0a000003 	beq	3cb638 <_ZN11LevelObject13showHighlightEi+0x38>
  3cb628:	e59330f8 	ldr	r3, [r3, #248]
  3cb62c:	e2033018 	and	r3, r3, #24	; 0x18
  3cb630:	e3530018 	cmp	r3, #24	; 0x18
  3cb634:	0a00002d 	beq	3cb6f0 <_ZN11LevelObject13showHighlightEi+0xf0>
  3cb638:	e3560000 	cmp	r6, #0	; 0x0
  3cb63c:	e5c4603b 	strb	r6, [r4, #59]
  3cb640:	ba00000c 	blt	3cb678 <_ZN11LevelObject13showHighlightEi+0x78>
  3cb644:	e594300c 	ldr	r3, [r4, #12]
  3cb648:	e1a00004 	mov	r0, r4
  3cb64c:	e5933034 	ldr	r3, [r3, #52]
  3cb650:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  3cb654:	ebfffd92 	bl	3caca4 <_ZN11LevelObject10setMapIconEi>
  3cb658:	e594300c 	ldr	r3, [r4, #12]
  3cb65c:	e5945028 	ldr	r5, [r4, #40]
  3cb660:	e5933028 	ldr	r3, [r3, #40]
  3cb664:	e3550000 	cmp	r5, #0	; 0x0
  3cb668:	e7937106 	ldr	r7, [r3, r6, lsl #2]
  3cb66c:	0a00003d 	beq	3cb768 <_ZN11LevelObject13showHighlightEi+0x168>
  3cb670:	e28dd050 	add	sp, sp, #80	; 0x50
  3cb674:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cb678:	e5943028 	ldr	r3, [r4, #40]
  3cb67c:	e3530000 	cmp	r3, #0	; 0x0
  3cb680:	0afffffa 	beq	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb684:	e1a00003 	mov	r0, r3
  3cb688:	e3a01000 	mov	r1, #0	; 0x0
  3cb68c:	e5933000 	ldr	r3, [r3]
  3cb690:	e1a0e00f 	mov	lr, pc
  3cb694:	e593f054 	ldr	pc, [r3, #84]
  3cb698:	e5d4303a 	ldrb	r3, [r4, #58]
  3cb69c:	e35300ff 	cmp	r3, #255	; 0xff
  3cb6a0:	0afffff2 	beq	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb6a4:	e5943024 	ldr	r3, [r4, #36]
  3cb6a8:	e3530000 	cmp	r3, #0	; 0x0
  3cb6ac:	0a000005 	beq	3cb6c8 <_ZN11LevelObject13showHighlightEi+0xc8>
  3cb6b0:	e2840024 	add	r0, r4, #36	; 0x24
  3cb6b4:	eb00a56f 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb6b8:	e2841028 	add	r1, r4, #40	; 0x28
  3cb6bc:	e5903000 	ldr	r3, [r0]
  3cb6c0:	e1a0e00f 	mov	lr, pc
  3cb6c4:	e593f074 	ldr	pc, [r3, #116]
  3cb6c8:	eb006846 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3cb6cc:	e5d4103a 	ldrb	r1, [r4, #58]
  3cb6d0:	e5942028 	ldr	r2, [r4, #40]
  3cb6d4:	eb006c76 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  3cb6d8:	e3500000 	cmp	r0, #0	; 0x0
  3cb6dc:	0affffe3 	beq	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb6e0:	e2840028 	add	r0, r4, #40	; 0x28
  3cb6e4:	e3a01000 	mov	r1, #0	; 0x0
  3cb6e8:	eb00aee9 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  3cb6ec:	eaffffdf 	b	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb6f0:	e3710001 	cmn	r1, #1	; 0x1
  3cb6f4:	0affffcf 	beq	3cb638 <_ZN11LevelObject13showHighlightEi+0x38>
  3cb6f8:	e3e01000 	mvn	r1, #0	; 0x0
  3cb6fc:	ebffffbf 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  3cb700:	e1a00004 	mov	r0, r4
  3cb704:	e3a01000 	mov	r1, #0	; 0x0
  3cb708:	e3a02001 	mov	r2, #1	; 0x1
  3cb70c:	eb01537d 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  3cb710:	ebff14bd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3cb714:	e1a07000 	mov	r7, r0
  3cb718:	e5b780fc 	ldr	r8, [r7, #252]!
  3cb71c:	e1580007 	cmp	r8, r7
  3cb720:	0affffc4 	beq	3cb638 <_ZN11LevelObject13showHighlightEi+0x38>
  3cb724:	e5983008 	ldr	r3, [r8, #8]
  3cb728:	e5985000 	ldr	r5, [r8]
  3cb72c:	e1540003 	cmp	r4, r3
  3cb730:	0a000006 	beq	3cb750 <_ZN11LevelObject13showHighlightEi+0x150>
  3cb734:	e1570005 	cmp	r7, r5
  3cb738:	e1a08005 	mov	r8, r5
  3cb73c:	0affffbd 	beq	3cb638 <_ZN11LevelObject13showHighlightEi+0x38>
  3cb740:	e5983008 	ldr	r3, [r8, #8]
  3cb744:	e5985000 	ldr	r5, [r8]
  3cb748:	e1540003 	cmp	r4, r3
  3cb74c:	1afffff8 	bne	3cb734 <_ZN11LevelObject13showHighlightEi+0x134>
  3cb750:	e1a00008 	mov	r0, r8
  3cb754:	eb21bf37 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  3cb758:	e1a00008 	mov	r0, r8
  3cb75c:	e3a01000 	mov	r1, #0	; 0x0
  3cb760:	ebff0306 	bl	38c380 <_Z10CustomFreePvi>
  3cb764:	eafffff2 	b	3cb734 <_ZN11LevelObject13showHighlightEi+0x134>
  3cb768:	e5943024 	ldr	r3, [r4, #36]
  3cb76c:	e3530000 	cmp	r3, #0	; 0x0
  3cb770:	0affffbe 	beq	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb774:	eb00681b 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3cb778:	e1a02005 	mov	r2, r5
  3cb77c:	e1a03005 	mov	r3, r5
  3cb780:	e1a01007 	mov	r1, r7
  3cb784:	e58d5000 	str	r5, [sp]
  3cb788:	e3a05001 	mov	r5, #1	; 0x1
  3cb78c:	e58d5004 	str	r5, [sp, #4]
  3cb790:	eb006b1d 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  3cb794:	e2846028 	add	r6, r4, #40	; 0x28
  3cb798:	e1a01000 	mov	r1, r0
  3cb79c:	e1a00006 	mov	r0, r6
  3cb7a0:	eb00aebb 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  3cb7a4:	e5c4703a 	strb	r7, [r4, #58]
  3cb7a8:	e2840024 	add	r0, r4, #36	; 0x24
  3cb7ac:	eb00a531 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb7b0:	e1a01006 	mov	r1, r6
  3cb7b4:	e5903000 	ldr	r3, [r0]
  3cb7b8:	e1a0e00f 	mov	lr, pc
  3cb7bc:	e593f070 	ldr	pc, [r3, #112]
  3cb7c0:	e1a00006 	mov	r0, r6
  3cb7c4:	eb00a52b 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb7c8:	e1a01005 	mov	r1, r5
  3cb7cc:	e5903000 	ldr	r3, [r0]
  3cb7d0:	e1a0e00f 	mov	lr, pc
  3cb7d4:	e593f054 	ldr	pc, [r3, #84]
  3cb7d8:	e1a00006 	mov	r0, r6
  3cb7dc:	eb00a525 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb7e0:	eb0b33a9 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3cb7e4:	e5905000 	ldr	r5, [r0]
  3cb7e8:	e5953008 	ldr	r3, [r5, #8]
  3cb7ec:	e3530000 	cmp	r3, #0	; 0x0
  3cb7f0:	0a000032 	beq	3cb8c0 <_ZN11LevelObject13showHighlightEi+0x2c0>
  3cb7f4:	e1a00003 	mov	r0, r3
  3cb7f8:	e5933000 	ldr	r3, [r3]
  3cb7fc:	e1a0e00f 	mov	lr, pc
  3cb800:	e593f044 	ldr	pc, [r3, #68]
  3cb804:	e5903000 	ldr	r3, [r0]
  3cb808:	e1a05000 	mov	r5, r0
  3cb80c:	e3530000 	cmp	r3, #0	; 0x0
  3cb810:	0a000020 	beq	3cb898 <_ZN11LevelObject13showHighlightEi+0x298>
  3cb814:	e3a01001 	mov	r1, #1	; 0x1
  3cb818:	e28d700c 	add	r7, sp, #12	; 0xc
  3cb81c:	e1a00003 	mov	r0, r3
  3cb820:	e5933000 	ldr	r3, [r3]
  3cb824:	e1a0e00f 	mov	lr, pc
  3cb828:	e593f044 	ldr	pc, [r3, #68]
  3cb82c:	e1a00007 	mov	r0, r7
  3cb830:	e3a05000 	mov	r5, #0	; 0x0
  3cb834:	e5cd504c 	strb	r5, [sp, #76]
  3cb838:	eb00a554 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3cb83c:	e1a00006 	mov	r0, r6
  3cb840:	eb00a50c 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb844:	e1a01007 	mov	r1, r7
  3cb848:	eb0b317d 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  3cb84c:	e1a00006 	mov	r0, r6
  3cb850:	eb00a508 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb854:	e5943000 	ldr	r3, [r4]
  3cb858:	e1a07000 	mov	r7, r0
  3cb85c:	e1a00004 	mov	r0, r4
  3cb860:	e1a0e00f 	mov	lr, pc
  3cb864:	e593f054 	ldr	pc, [r3, #84]
  3cb868:	e3a01000 	mov	r1, #0	; 0x0
  3cb86c:	e1a02001 	mov	r2, r1
  3cb870:	ee070a10 	fmsr	s14, r0
  3cb874:	eef87ac7 	fsitos	s15, s14
  3cb878:	e1a00007 	mov	r0, r7
  3cb87c:	ee173a90 	fmrs	r3, s15
  3cb880:	eb0b340b 	bl	6988b4 <_ZN6glitch5scene10ISceneNode11setPositionEfff>
  3cb884:	e1a00006 	mov	r0, r6
  3cb888:	eb00a4fa 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3cb88c:	e1a01005 	mov	r1, r5
  3cb890:	eb0b351a 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  3cb894:	eaffff75 	b	3cb670 <_ZN11LevelObject13showHighlightEi+0x70>
  3cb898:	e59f0048 	ldr	r0, [pc, #72]	; 3cb8e8 <_ZN11LevelObject13showHighlightEi+0x2e8>
  3cb89c:	e3a010a6 	mov	r1, #166	; 0xa6
  3cb8a0:	e59f2044 	ldr	r2, [pc, #68]	; 3cb8ec <_ZN11LevelObject13showHighlightEi+0x2ec>
  3cb8a4:	e59f3044 	ldr	r3, [pc, #68]	; 3cb8f0 <_ZN11LevelObject13showHighlightEi+0x2f0>
  3cb8a8:	e08f0000 	add	r0, pc, r0
  3cb8ac:	e08f2002 	add	r2, pc, r2
  3cb8b0:	e08f3003 	add	r3, pc, r3
  3cb8b4:	ebfe96b1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cb8b8:	e5953000 	ldr	r3, [r5]
  3cb8bc:	eaffffd4 	b	3cb814 <_ZN11LevelObject13showHighlightEi+0x214>
  3cb8c0:	e59f002c 	ldr	r0, [pc, #44]	; 3cb8f4 <_ZN11LevelObject13showHighlightEi+0x2f4>
  3cb8c4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cb8c8:	e59f2028 	ldr	r2, [pc, #40]	; 3cb8f8 <_ZN11LevelObject13showHighlightEi+0x2f8>
  3cb8cc:	e59f3028 	ldr	r3, [pc, #40]	; 3cb8fc <_ZN11LevelObject13showHighlightEi+0x2fc>
  3cb8d0:	e08f0000 	add	r0, pc, r0
  3cb8d4:	e08f2002 	add	r2, pc, r2
  3cb8d8:	e08f3003 	add	r3, pc, r3
  3cb8dc:	ebfe96a7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cb8e0:	e5953008 	ldr	r3, [r5, #8]
  3cb8e4:	eaffffc2 	b	3cb7f4 <_ZN11LevelObject13showHighlightEi+0x1f4>
  3cb8e8:	0095e4ec 	.word	0x0095e4ec
  3cb8ec:	0096a850 	.word	0x0096a850
  3cb8f0:	0095e520 	.word	0x0095e520
  3cb8f4:	0095e4c4 	.word	0x0095e4c4
  3cb8f8:	0096a778 	.word	0x0096a778
  3cb8fc:	0095e4f8 	.word	0x0095e4f8
