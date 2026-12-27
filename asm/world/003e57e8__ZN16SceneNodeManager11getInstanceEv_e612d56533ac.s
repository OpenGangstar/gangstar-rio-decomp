/* _ZN16SceneNodeManager11getInstanceEv
 * SceneNodeManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30328
 * Address: 0x003e57e8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 30328
 * Status: analysis listing
 */

003e57e8 <_ZN16SceneNodeManager11getInstanceEv>:
  3e57e8:	e92d4070 	push	{r4, r5, r6, lr}
  3e57ec:	e59f405c 	ldr	r4, [pc, #92]	; 3e5850 <_ZN16SceneNodeManager11getInstanceEv+0x68>
  3e57f0:	e08f4004 	add	r4, pc, r4
  3e57f4:	e5943000 	ldr	r3, [r4]
  3e57f8:	e3130001 	tst	r3, #1	; 0x1
  3e57fc:	0a000002 	beq	3e580c <_ZN16SceneNodeManager11getInstanceEv+0x24>
  3e5800:	e59f004c 	ldr	r0, [pc, #76]	; 3e5854 <_ZN16SceneNodeManager11getInstanceEv+0x6c>
  3e5804:	e08f0000 	add	r0, pc, r0
  3e5808:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e580c:	e1a00004 	mov	r0, r4
  3e5810:	ebfe2da8 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3e5814:	e3500000 	cmp	r0, #0	; 0x0
  3e5818:	0afffff8 	beq	3e5800 <_ZN16SceneNodeManager11getInstanceEv+0x18>
  3e581c:	e59f5034 	ldr	r5, [pc, #52]	; 3e5858 <_ZN16SceneNodeManager11getInstanceEv+0x70>
  3e5820:	e08f5005 	add	r5, pc, r5
  3e5824:	e1a00005 	mov	r0, r5
  3e5828:	ebffff96 	bl	3e5688 <_ZN16SceneNodeManagerC1Ev>
  3e582c:	e1a00004 	mov	r0, r4
  3e5830:	ebfe2e4e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3e5834:	e59f3020 	ldr	r3, [pc, #32]	; 3e585c <_ZN16SceneNodeManager11getInstanceEv+0x74>
  3e5838:	e1a00005 	mov	r0, r5
  3e583c:	e79f1003 	ldr	r1, [pc, r3]
  3e5840:	e59f3018 	ldr	r3, [pc, #24]	; 3e5860 <_ZN16SceneNodeManager11getInstanceEv+0x78>
  3e5844:	e79f2003 	ldr	r2, [pc, r3]
  3e5848:	ebfe2c74 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3e584c:	eaffffeb 	b	3e5800 <_ZN16SceneNodeManager11getInstanceEv+0x18>
  3e5850:	00ab8a48 	.word	0x00ab8a48
  3e5854:	00ab8a38 	.word	0x00ab8a38
  3e5858:	00ab8a1c 	.word	0x00ab8a1c
  3e585c:	00aa17d4 	.word	0x00aa17d4
  3e5860:	00aa1498 	.word	0x00aa1498
