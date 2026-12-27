/* _ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv
 * GhettoBlaster::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34857
 * Address: 0x004f8444  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34857
 * Status: analysis listing
 */

004f8444 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv>:
  4f8444:	e3510004 	cmp	r1, #4	; 0x4
  4f8448:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f844c:	e1a04000 	mov	r4, r0
  4f8450:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4f8454:	0a000001 	beq	4f8460 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0x1c>
  4f8458:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4f845c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f8460:	e5903100 	ldr	r3, [r0, #256]
  4f8464:	e3530000 	cmp	r3, #0	; 0x0
  4f8468:	0a00000b 	beq	4f849c <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0x58>
  4f846c:	e1a00003 	mov	r0, r3
  4f8470:	e3a01000 	mov	r1, #0	; 0x0
  4f8474:	e5933000 	ldr	r3, [r3]
  4f8478:	e1a0e00f 	mov	lr, pc
  4f847c:	e593f044 	ldr	pc, [r3, #68]
  4f8480:	e5943100 	ldr	r3, [r4, #256]
  4f8484:	e59f10b4 	ldr	r1, [pc, #180]	; 4f8540 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0xfc>
  4f8488:	e1a00003 	mov	r0, r3
  4f848c:	e08f1001 	add	r1, pc, r1
  4f8490:	e5933000 	ldr	r3, [r3]
  4f8494:	e1a0e00f 	mov	lr, pc
  4f8498:	e593f018 	ldr	pc, [r3, #24]
  4f849c:	ebfa6223 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f84a0:	e28d603c 	add	r6, sp, #60	; 0x3c
  4f84a4:	e1a01004 	mov	r1, r4
  4f84a8:	e5943000 	ldr	r3, [r4]
  4f84ac:	e28d5010 	add	r5, sp, #16	; 0x10
  4f84b0:	e1a07000 	mov	r7, r0
  4f84b4:	e1a00006 	mov	r0, r6
  4f84b8:	e1a0e00f 	mov	lr, pc
  4f84bc:	e593f06c 	ldr	pc, [r3, #108]
  4f84c0:	e59f207c 	ldr	r2, [pc, #124]	; 4f8544 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0x100>
  4f84c4:	e1a03006 	mov	r3, r6
  4f84c8:	e1a01007 	mov	r1, r7
  4f84cc:	e08f2002 	add	r2, pc, r2
  4f84d0:	e1a00005 	mov	r0, r5
  4f84d4:	eddf7a18 	flds	s15, [pc, #96]
  4f84d8:	e3a07000 	mov	r7, #0	; 0x0
  4f84dc:	edcd7a02 	fsts	s15, [sp, #8]
  4f84e0:	e58d7000 	str	r7, [sp]
  4f84e4:	e3a06001 	mov	r6, #1	; 0x1
  4f84e8:	e58d6004 	str	r6, [sp, #4]
  4f84ec:	eb00935d 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f84f0:	e1a00005 	mov	r0, r5
  4f84f4:	eb1080bf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f84f8:	e59430b4 	ldr	r3, [r4, #180]
  4f84fc:	e3130801 	tst	r3, #65536	; 0x10000
  4f8500:	1a000002 	bne	4f8510 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0xcc>
  4f8504:	e1a00004 	mov	r0, r4
  4f8508:	eb00001c 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f850c:	eaffffd1 	b	4f8458 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0x14>
  4f8510:	e1a01007 	mov	r1, r7
  4f8514:	e1a02006 	mov	r2, r6
  4f8518:	e5943000 	ldr	r3, [r4]
  4f851c:	e1a00004 	mov	r0, r4
  4f8520:	e1a0e00f 	mov	lr, pc
  4f8524:	e593f144 	ldr	pc, [r3, #324]
  4f8528:	ebfa61bc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f852c:	eb0172ce 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f8530:	e1a00004 	mov	r0, r4
  4f8534:	eb000011 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8538:	eaffffc6 	b	4f8458 <_ZN13GhettoBlaster7OnEventEN10GameObject5EventEPv+0x14>
  4f853c:	00000000 	.word	0x00000000
  4f8540:	0084b800 	.word	0x0084b800
  4f8544:	0084b800 	.word	0x0084b800
