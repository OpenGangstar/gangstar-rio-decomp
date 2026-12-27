/* _ZN16SceneNodeManagerC1Ev
 * SceneNodeManager::SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24020
 * Address: 0x003e5688  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 24020
 * Status: analysis listing
 */

003e5688 <_ZN16SceneNodeManagerC1Ev>:
  3e5688:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e568c:	e3a03000 	mov	r3, #0	; 0x0
  3e5690:	e3014db7 	movw	r4, #7607	; 0x1db7
  3e5694:	e1a07000 	mov	r7, r0
  3e5698:	e1a05003 	mov	r5, r3
  3e569c:	e34044c1 	movt	r4, #1217	; 0x4c1
  3e56a0:	e2806024 	add	r6, r0, #36	; 0x24
  3e56a4:	e2801004 	add	r1, r0, #4	; 0x4
  3e56a8:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  3e56ac:	e5803004 	str	r3, [r0, #4]
  3e56b0:	e5801010 	str	r1, [r0, #16]
  3e56b4:	e5802424 	str	r2, [r0, #1060]
  3e56b8:	e5803008 	str	r3, [r0, #8]
  3e56bc:	e5803014 	str	r3, [r0, #20]
  3e56c0:	e580100c 	str	r1, [r0, #12]
  3e56c4:	e5803018 	str	r3, [r0, #24]
  3e56c8:	e580301c 	str	r3, [r0, #28]
  3e56cc:	e5803020 	str	r3, [r0, #32]
  3e56d0:	e5802428 	str	r2, [r0, #1064]
  3e56d4:	e1a00005 	mov	r0, r5
  3e56d8:	e3a01008 	mov	r1, #8	; 0x8
  3e56dc:	ebfffe82 	bl	3e50ec <_Z10crcReflectjc>
  3e56e0:	e3a01020 	mov	r1, #32	; 0x20
  3e56e4:	e2855001 	add	r5, r5, #1	; 0x1
  3e56e8:	e2103080 	ands	r3, r0, #128	; 0x80
  3e56ec:	11a03004 	movne	r3, r4
  3e56f0:	e0233c80 	eor	r3, r3, r0, lsl #25
  3e56f4:	e3530000 	cmp	r3, #0	; 0x0
  3e56f8:	b1a00004 	movlt	r0, r4
  3e56fc:	a3a00000 	movge	r0, #0	; 0x0
  3e5700:	e0200083 	eor	r0, r0, r3, lsl #1
  3e5704:	e3500000 	cmp	r0, #0	; 0x0
  3e5708:	b1a03004 	movlt	r3, r4
  3e570c:	a3a03000 	movge	r3, #0	; 0x0
  3e5710:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5714:	e3500000 	cmp	r0, #0	; 0x0
  3e5718:	b1a03004 	movlt	r3, r4
  3e571c:	a3a03000 	movge	r3, #0	; 0x0
  3e5720:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5724:	e3500000 	cmp	r0, #0	; 0x0
  3e5728:	b1a03004 	movlt	r3, r4
  3e572c:	a3a03000 	movge	r3, #0	; 0x0
  3e5730:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5734:	e3500000 	cmp	r0, #0	; 0x0
  3e5738:	b1a03004 	movlt	r3, r4
  3e573c:	a3a03000 	movge	r3, #0	; 0x0
  3e5740:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5744:	e3500000 	cmp	r0, #0	; 0x0
  3e5748:	b1a03004 	movlt	r3, r4
  3e574c:	a3a03000 	movge	r3, #0	; 0x0
  3e5750:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5754:	e3500000 	cmp	r0, #0	; 0x0
  3e5758:	b1a03004 	movlt	r3, r4
  3e575c:	a3a03000 	movge	r3, #0	; 0x0
  3e5760:	e0230080 	eor	r0, r3, r0, lsl #1
  3e5764:	e5860000 	str	r0, [r6]
  3e5768:	ebfffe5f 	bl	3e50ec <_Z10crcReflectjc>
  3e576c:	e3550c01 	cmp	r5, #256	; 0x100
  3e5770:	e4860004 	str	r0, [r6], #4
  3e5774:	1affffd6 	bne	3e56d4 <_ZN16SceneNodeManagerC1Ev+0x4c>
  3e5778:	e1a00007 	mov	r0, r7
  3e577c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
