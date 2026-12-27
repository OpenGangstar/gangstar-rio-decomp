/* _ZN16SceneNodeManagerC2Ev
 * SceneNodeManager::SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30523
 * Address: 0x003e5590  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 30523
 * Status: analysis listing
 */

003e5590 <_ZN16SceneNodeManagerC2Ev>:
  3e5590:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e5594:	e3a03000 	mov	r3, #0	; 0x0
  3e5598:	e3014db7 	movw	r4, #7607	; 0x1db7
  3e559c:	e1a07000 	mov	r7, r0
  3e55a0:	e1a05003 	mov	r5, r3
  3e55a4:	e34044c1 	movt	r4, #1217	; 0x4c1
  3e55a8:	e2806024 	add	r6, r0, #36	; 0x24
  3e55ac:	e2801004 	add	r1, r0, #4	; 0x4
  3e55b0:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  3e55b4:	e5803004 	str	r3, [r0, #4]
  3e55b8:	e5801010 	str	r1, [r0, #16]
  3e55bc:	e5802424 	str	r2, [r0, #1060]
  3e55c0:	e5803008 	str	r3, [r0, #8]
  3e55c4:	e5803014 	str	r3, [r0, #20]
  3e55c8:	e580100c 	str	r1, [r0, #12]
  3e55cc:	e5803018 	str	r3, [r0, #24]
  3e55d0:	e580301c 	str	r3, [r0, #28]
  3e55d4:	e5803020 	str	r3, [r0, #32]
  3e55d8:	e5802428 	str	r2, [r0, #1064]
  3e55dc:	e1a00005 	mov	r0, r5
  3e55e0:	e3a01008 	mov	r1, #8	; 0x8
  3e55e4:	ebfffec0 	bl	3e50ec <_Z10crcReflectjc>
  3e55e8:	e3a01020 	mov	r1, #32	; 0x20
  3e55ec:	e2855001 	add	r5, r5, #1	; 0x1
  3e55f0:	e2103080 	ands	r3, r0, #128	; 0x80
  3e55f4:	11a03004 	movne	r3, r4
  3e55f8:	e0233c80 	eor	r3, r3, r0, lsl #25
  3e55fc:	e3530000 	cmp	r3, #0	; 0x0
  3e5600:	b1a00004 	movlt	r0, r4
  3e5604:	a3a00000 	movge	r0, #0	; 0x0
  3e5608:	e0200083 	eor	r0, r0, r3, lsl #1
  3e560c:	e3500000 	cmp	r0, #0	; 0x0
  3e5610:	b1a03004 	movlt	r3, r4
  3e5614:	a3a03000 	movge	r3, #0	; 0x0
  3e5618:	e0230080 	eor	r0, r3, r0, lsl #1
  3e561c:	e3500000 	cmp	r0, #0	; 0x0
  3e5620:	b1a03004 	movlt	r3, r4
  3e5624:	a3a03000 	movge	r3, #0	; 0x0
  3e5628:	e0230080 	eor	r0, r3, r0, lsl #1
  3e562c:	e3500000 	cmp	r0, #0	; 0x0
  3e5630:	b1a03004 	movlt	r3, r4
  3e5634:	a3a03000 	movge	r3, #0	; 0x0
  3e5638:	e0230080 	eor	r0, r3, r0, lsl #1
  3e563c:	e3500000 	cmp	r0, #0	; 0x0
  3e5640:	b1a03004 	movlt	r3, r4
  3e5644:	a3a03000 	movge	r3, #0	; 0x0
  3e5648:	e0230080 	eor	r0, r3, r0, lsl #1
  3e564c:	e3500000 	cmp	r0, #0	; 0x0
  3e5650:	b1a03004 	movlt	r3, r4
  3e5654:	a3a03000 	movge	r3, #0	; 0x0
  3e5658:	e0230080 	eor	r0, r3, r0, lsl #1
  3e565c:	e3500000 	cmp	r0, #0	; 0x0
  3e5660:	b1a03004 	movlt	r3, r4
  3e5664:	a3a03000 	movge	r3, #0	; 0x0
  3e5668:	e0230080 	eor	r0, r3, r0, lsl #1
  3e566c:	e5860000 	str	r0, [r6]
  3e5670:	ebfffe9d 	bl	3e50ec <_Z10crcReflectjc>
  3e5674:	e3550c01 	cmp	r5, #256	; 0x100
  3e5678:	e4860004 	str	r0, [r6], #4
  3e567c:	1affffd6 	bne	3e55dc <_ZN16SceneNodeManagerC2Ev+0x4c>
  3e5680:	e1a00007 	mov	r0, r7
  3e5684:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
