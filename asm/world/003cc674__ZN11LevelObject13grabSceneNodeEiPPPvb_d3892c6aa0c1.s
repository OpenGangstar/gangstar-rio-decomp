/* _ZN11LevelObject13grabSceneNodeEiPPPvb
 * LevelObject::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35290
 * Address: 0x003cc674  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 35290
 * Status: analysis listing
 */

003cc674 <_ZN11LevelObject13grabSceneNodeEiPPPvb>:
  3cc674:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cc678:	e24dd018 	sub	sp, sp, #24	; 0x18
  3cc67c:	e1a07001 	mov	r7, r1
  3cc680:	e1a06002 	mov	r6, r2
  3cc684:	e1a05003 	mov	r5, r3
  3cc688:	e1a04000 	mov	r4, r0
  3cc68c:	ebfffcc8 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cc690:	e3500000 	cmp	r0, #0	; 0x0
  3cc694:	0a000035 	beq	3cc770 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0xfc>
  3cc698:	e5940024 	ldr	r0, [r4, #36]
  3cc69c:	e3500000 	cmp	r0, #0	; 0x0
  3cc6a0:	0a000001 	beq	3cc6ac <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x38>
  3cc6a4:	e28dd018 	add	sp, sp, #24	; 0x18
  3cc6a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cc6ac:	eb00644d 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3cc6b0:	e1a08000 	mov	r8, r0
  3cc6b4:	e1a00004 	mov	r0, r4
  3cc6b8:	ebfffcc7 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  3cc6bc:	e1a03007 	mov	r3, r7
  3cc6c0:	e1a02004 	mov	r2, r4
  3cc6c4:	e58d6000 	str	r6, [sp]
  3cc6c8:	e58d5004 	str	r5, [sp, #4]
  3cc6cc:	e1a01000 	mov	r1, r0
  3cc6d0:	e1a00008 	mov	r0, r8
  3cc6d4:	eb00674c 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  3cc6d8:	e1a01000 	mov	r1, r0
  3cc6dc:	e2840024 	add	r0, r4, #36	; 0x24
  3cc6e0:	eb00aaeb 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  3cc6e4:	e5940024 	ldr	r0, [r4, #36]
  3cc6e8:	e3500000 	cmp	r0, #0	; 0x0
  3cc6ec:	1a000008 	bne	3cc714 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0xa0>
  3cc6f0:	e59f00d4 	ldr	r0, [pc, #212]	; 3cc7cc <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x158>
  3cc6f4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cc6f8:	e59f20d0 	ldr	r2, [pc, #208]	; 3cc7d0 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x15c>
  3cc6fc:	e59f30d0 	ldr	r3, [pc, #208]	; 3cc7d4 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x160>
  3cc700:	e08f0000 	add	r0, pc, r0
  3cc704:	e08f2002 	add	r2, pc, r2
  3cc708:	e08f3003 	add	r3, pc, r3
  3cc70c:	ebfe931b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cc710:	e5940024 	ldr	r0, [r4, #36]
  3cc714:	e5903000 	ldr	r3, [r0]
  3cc718:	eddf7a2a 	flds	s15, [pc, #168]
  3cc71c:	e28d100c 	add	r1, sp, #12	; 0xc
  3cc720:	e59330a8 	ldr	r3, [r3, #168]
  3cc724:	edcd7a05 	fsts	s15, [sp, #20]
  3cc728:	edcd7a03 	fsts	s15, [sp, #12]
  3cc72c:	edcd7a04 	fsts	s15, [sp, #16]
  3cc730:	e12fff33 	blx	r3
  3cc734:	e5940024 	ldr	r0, [r4, #36]
  3cc738:	e3500000 	cmp	r0, #0	; 0x0
  3cc73c:	0a00000d 	beq	3cc778 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x104>
  3cc740:	e3a01000 	mov	r1, #0	; 0x0
  3cc744:	eb0b316d 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  3cc748:	e5943024 	ldr	r3, [r4, #36]
  3cc74c:	e3530000 	cmp	r3, #0	; 0x0
  3cc750:	0a000012 	beq	3cc7a0 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x12c>
  3cc754:	e1a00003 	mov	r0, r3
  3cc758:	e3a01001 	mov	r1, #1	; 0x1
  3cc75c:	e5933000 	ldr	r3, [r3]
  3cc760:	e1a0e00f 	mov	lr, pc
  3cc764:	e593f054 	ldr	pc, [r3, #84]
  3cc768:	e1a00004 	mov	r0, r4
  3cc76c:	ebfffea3 	bl	3cc200 <_ZN11LevelObject11setLodNodesEv>
  3cc770:	e5940024 	ldr	r0, [r4, #36]
  3cc774:	eaffffca 	b	3cc6a4 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x30>
  3cc778:	e59f0058 	ldr	r0, [pc, #88]	; 3cc7d8 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x164>
  3cc77c:	e3a010a6 	mov	r1, #166	; 0xa6
  3cc780:	e59f2054 	ldr	r2, [pc, #84]	; 3cc7dc <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x168>
  3cc784:	e59f3054 	ldr	r3, [pc, #84]	; 3cc7e0 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x16c>
  3cc788:	e08f0000 	add	r0, pc, r0
  3cc78c:	e08f2002 	add	r2, pc, r2
  3cc790:	e08f3003 	add	r3, pc, r3
  3cc794:	ebfe92f9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cc798:	e5940024 	ldr	r0, [r4, #36]
  3cc79c:	eaffffe7 	b	3cc740 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0xcc>
  3cc7a0:	e59f003c 	ldr	r0, [pc, #60]	; 3cc7e4 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x170>
  3cc7a4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cc7a8:	e59f2038 	ldr	r2, [pc, #56]	; 3cc7e8 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x174>
  3cc7ac:	e59f3038 	ldr	r3, [pc, #56]	; 3cc7ec <_ZN11LevelObject13grabSceneNodeEiPPPvb+0x178>
  3cc7b0:	e08f0000 	add	r0, pc, r0
  3cc7b4:	e08f2002 	add	r2, pc, r2
  3cc7b8:	e08f3003 	add	r3, pc, r3
  3cc7bc:	ebfe92ef 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cc7c0:	e5943024 	ldr	r3, [r4, #36]
  3cc7c4:	eaffffe2 	b	3cc754 <_ZN11LevelObject13grabSceneNodeEiPPPvb+0xe0>
  3cc7c8:	00000000 	.word	0x00000000
  3cc7cc:	0095d694 	.word	0x0095d694
  3cc7d0:	009626fc 	.word	0x009626fc
  3cc7d4:	0095d6c8 	.word	0x0095d6c8
  3cc7d8:	0095d60c 	.word	0x0095d60c
  3cc7dc:	00962674 	.word	0x00962674
  3cc7e0:	0095d640 	.word	0x0095d640
  3cc7e4:	0095d5e4 	.word	0x0095d5e4
  3cc7e8:	0096264c 	.word	0x0096264c
  3cc7ec:	0095d618 	.word	0x0095d618
