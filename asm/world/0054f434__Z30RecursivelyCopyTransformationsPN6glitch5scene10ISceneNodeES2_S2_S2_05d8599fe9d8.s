/* _Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b
 * RecursivelyCopyTransformations(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*, glitch::scene::ISceneNode*, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3078
 * Address: 0x0054f434  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RecursivelyCopyTransformations
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3078
 * Status: analysis listing
 */

0054f434 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b>:
  54f434:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  54f438:	e1a04002 	mov	r4, r2
  54f43c:	e24dd014 	sub	sp, sp, #20	; 0x14
  54f440:	e5922000 	ldr	r2, [r2]
  54f444:	e1a05003 	mov	r5, r3
  54f448:	e1a08000 	mov	r8, r0
  54f44c:	e58d100c 	str	r1, [sp, #12]
  54f450:	e1a00003 	mov	r0, r3
  54f454:	e5933000 	ldr	r3, [r3]
  54f458:	e1a06004 	mov	r6, r4
  54f45c:	e592a0a8 	ldr	sl, [r2, #168]
  54f460:	e5dd7038 	ldrb	r7, [sp, #56]
  54f464:	e1a0e00f 	mov	lr, pc
  54f468:	e593f0a4 	ldr	pc, [r3, #164]
  54f46c:	e1a01000 	mov	r1, r0
  54f470:	e1a00004 	mov	r0, r4
  54f474:	e12fff3a 	blx	sl
  54f478:	e5942000 	ldr	r2, [r4]
  54f47c:	e5953000 	ldr	r3, [r5]
  54f480:	e1a00005 	mov	r0, r5
  54f484:	e592a0a0 	ldr	sl, [r2, #160]
  54f488:	e1a0e00f 	mov	lr, pc
  54f48c:	e593f09c 	ldr	pc, [r3, #156]
  54f490:	e1a01000 	mov	r1, r0
  54f494:	e1a00004 	mov	r0, r4
  54f498:	e12fff3a 	blx	sl
  54f49c:	e5942000 	ldr	r2, [r4]
  54f4a0:	e5953000 	ldr	r3, [r5]
  54f4a4:	e1a00005 	mov	r0, r5
  54f4a8:	e592a098 	ldr	sl, [r2, #152]
  54f4ac:	e1a0e00f 	mov	lr, pc
  54f4b0:	e593f094 	ldr	pc, [r3, #148]
  54f4b4:	e1a01000 	mov	r1, r0
  54f4b8:	e1a00004 	mov	r0, r4
  54f4bc:	e12fff3a 	blx	sl
  54f4c0:	e5b640dc 	ldr	r4, [r6, #220]!
  54f4c4:	e59550dc 	ldr	r5, [r5, #220]
  54f4c8:	e1560004 	cmp	r6, r4
  54f4cc:	0a000034 	beq	54f5a4 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x170>
  54f4d0:	e3540000 	cmp	r4, #0	; 0x0
  54f4d4:	01a09004 	moveq	r9, r4
  54f4d8:	12449004 	subne	r9, r4, #4	; 0x4
  54f4dc:	e3550000 	cmp	r5, #0	; 0x0
  54f4e0:	01a0a005 	moveq	sl, r5
  54f4e4:	1245a004 	subne	sl, r5, #4	; 0x4
  54f4e8:	e1a0000a 	mov	r0, sl
  54f4ec:	e59a3000 	ldr	r3, [sl]
  54f4f0:	e1a0e00f 	mov	lr, pc
  54f4f4:	e593f038 	ldr	pc, [r3, #56]
  54f4f8:	e59a3000 	ldr	r3, [sl]
  54f4fc:	e1a0000a 	mov	r0, sl
  54f500:	e1a0e00f 	mov	lr, pc
  54f504:	e593f068 	ldr	pc, [r3, #104]
  54f508:	e5993000 	ldr	r3, [r9]
  54f50c:	e1a00009 	mov	r0, r9
  54f510:	e1a0e00f 	mov	lr, pc
  54f514:	e593f038 	ldr	pc, [r3, #56]
  54f518:	e5993000 	ldr	r3, [r9]
  54f51c:	e1a00009 	mov	r0, r9
  54f520:	e1a0e00f 	mov	lr, pc
  54f524:	e593f068 	ldr	pc, [r3, #104]
  54f528:	e1a0000a 	mov	r0, sl
  54f52c:	eb0521e5 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  54f530:	e1a01000 	mov	r1, r0
  54f534:	e1a00009 	mov	r0, r9
  54f538:	eb052241 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  54f53c:	e1a00009 	mov	r0, r9
  54f540:	eb052500 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  54f544:	e3a03000 	mov	r3, #0	; 0x0
  54f548:	e1a02000 	mov	r2, r0
  54f54c:	e5922000 	ldr	r2, [r2]
  54f550:	e1a0b003 	mov	fp, r3
  54f554:	e2833001 	add	r3, r3, #1	; 0x1
  54f558:	e1500002 	cmp	r0, r2
  54f55c:	1afffffa 	bne	54f54c <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x118>
  54f560:	e1a0000a 	mov	r0, sl
  54f564:	eb0524f7 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  54f568:	e3a03000 	mov	r3, #0	; 0x0
  54f56c:	e1a02000 	mov	r2, r0
  54f570:	e5922000 	ldr	r2, [r2]
  54f574:	e1a01003 	mov	r1, r3
  54f578:	e2833001 	add	r3, r3, #1	; 0x1
  54f57c:	e1500002 	cmp	r0, r2
  54f580:	1afffffa 	bne	54f570 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x13c>
  54f584:	e15b0001 	cmp	fp, r1
  54f588:	0a000015 	beq	54f5e4 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x1b0>
  54f58c:	e3570000 	cmp	r7, #0	; 0x0
  54f590:	1a000005 	bne	54f5ac <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x178>
  54f594:	e5944000 	ldr	r4, [r4]
  54f598:	e5955000 	ldr	r5, [r5]
  54f59c:	e1560004 	cmp	r6, r4
  54f5a0:	1affffca 	bne	54f4d0 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x9c>
  54f5a4:	e28dd014 	add	sp, sp, #20	; 0x14
  54f5a8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  54f5ac:	e59d200c 	ldr	r2, [sp, #12]
  54f5b0:	e1a00002 	mov	r0, r2
  54f5b4:	e5923000 	ldr	r3, [r2]
  54f5b8:	e1a0e00f 	mov	lr, pc
  54f5bc:	e593f038 	ldr	pc, [r3, #56]
  54f5c0:	e5983000 	ldr	r3, [r8]
  54f5c4:	e1a00008 	mov	r0, r8
  54f5c8:	e1a0e00f 	mov	lr, pc
  54f5cc:	e593f038 	ldr	pc, [r3, #56]
  54f5d0:	e1a00009 	mov	r0, r9
  54f5d4:	e5993000 	ldr	r3, [r9]
  54f5d8:	e1a0e00f 	mov	lr, pc
  54f5dc:	e593f038 	ldr	pc, [r3, #56]
  54f5e0:	eaffffeb 	b	54f594 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x160>
  54f5e4:	e1a02009 	mov	r2, r9
  54f5e8:	e1a0300a 	mov	r3, sl
  54f5ec:	e1a00008 	mov	r0, r8
  54f5f0:	e59d100c 	ldr	r1, [sp, #12]
  54f5f4:	e58d7000 	str	r7, [sp]
  54f5f8:	ebffff8d 	bl	54f434 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b>
  54f5fc:	eaffffe4 	b	54f594 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b+0x160>
