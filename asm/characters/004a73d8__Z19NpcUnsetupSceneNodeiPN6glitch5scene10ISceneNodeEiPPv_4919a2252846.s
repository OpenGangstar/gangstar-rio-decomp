/* _Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv
 * NpcUnsetupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15811
 * Address: 0x004a73d8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:NpcUnsetupSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15811
 * Status: analysis listing
 */

004a73d8 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv>:
  4a73d8:	e92d4030 	push	{r4, r5, lr}
  4a73dc:	e1a04001 	mov	r4, r1
  4a73e0:	e59110fc 	ldr	r1, [r1, #252]
  4a73e4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4a73e8:	e593201c 	ldr	r2, [r3, #28]
  4a73ec:	e3510000 	cmp	r1, #0	; 0x0
  4a73f0:	e5935018 	ldr	r5, [r3, #24]
  4a73f4:	0a000017 	beq	4a7458 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x80>
  4a73f8:	e591300c 	ldr	r3, [r1, #12]
  4a73fc:	e5942000 	ldr	r2, [r4]
  4a7400:	e3530000 	cmp	r3, #0	; 0x0
  4a7404:	e5925070 	ldr	r5, [r2, #112]
  4a7408:	e58d3004 	str	r3, [sp, #4]
  4a740c:	0a000005 	beq	4a7428 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x50>
  4a7410:	e5932000 	ldr	r2, [r3]
  4a7414:	e3a01001 	mov	r1, #1	; 0x1
  4a7418:	e512000c 	ldr	r0, [r2, #-12]
  4a741c:	e2800004 	add	r0, r0, #4	; 0x4
  4a7420:	e0830000 	add	r0, r3, r0
  4a7424:	ebfb7e05 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a7428:	e1a00004 	mov	r0, r4
  4a742c:	e28d1004 	add	r1, sp, #4	; 0x4
  4a7430:	e12fff35 	blx	r5
  4a7434:	e59d3004 	ldr	r3, [sp, #4]
  4a7438:	e3530000 	cmp	r3, #0	; 0x0
  4a743c:	0a000003 	beq	4a7450 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x78>
  4a7440:	e5932000 	ldr	r2, [r3]
  4a7444:	e512000c 	ldr	r0, [r2, #-12]
  4a7448:	e0830000 	add	r0, r3, r0
  4a744c:	ebfb8862 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a7450:	e28dd00c 	add	sp, sp, #12	; 0xc
  4a7454:	e8bd8030 	pop	{r4, r5, pc}
  4a7458:	e3520000 	cmp	r2, #0	; 0x0
  4a745c:	0a000003 	beq	4a7470 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x98>
  4a7460:	e1a00002 	mov	r0, r2
  4a7464:	e5923000 	ldr	r3, [r2]
  4a7468:	e1a0e00f 	mov	lr, pc
  4a746c:	e593f004 	ldr	pc, [r3, #4]
  4a7470:	e3550000 	cmp	r5, #0	; 0x0
  4a7474:	0afffff5 	beq	4a7450 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x78>
  4a7478:	e1a00005 	mov	r0, r5
  4a747c:	e5953000 	ldr	r3, [r5]
  4a7480:	e1a0e00f 	mov	lr, pc
  4a7484:	e593f004 	ldr	pc, [r3, #4]
  4a7488:	eafffff0 	b	4a7450 <_Z19NpcUnsetupSceneNodeiPN6glitch5scene10ISceneNodeEiPPv+0x78>
