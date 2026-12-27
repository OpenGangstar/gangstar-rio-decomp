/* _ZN11LevelObject17isVisibleOnScreenEv
 * LevelObject::isVisibleOnScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32846
 * Address: 0x003cd4f4  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32846
 * Status: analysis listing
 */

003cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>:
  3cd4f4:	e92d4030 	push	{r4, r5, lr}
  3cd4f8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3cd4fc:	e5903000 	ldr	r3, [r0]
  3cd500:	e1a04000 	mov	r4, r0
  3cd504:	e1a0e00f 	mov	lr, pc
  3cd508:	e593f0b8 	ldr	pc, [r3, #184]
  3cd50c:	e2505000 	subs	r5, r0, #0	; 0x0
  3cd510:	0a00000e 	beq	3cd550 <_ZN11LevelObject17isVisibleOnScreenEv+0x5c>
  3cd514:	eb04d022 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3cd518:	eb04daa6 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3cd51c:	e5903000 	ldr	r3, [r0]
  3cd520:	e1a0e00f 	mov	lr, pc
  3cd524:	e593f13c 	ldr	pc, [r3, #316]
  3cd528:	e5953000 	ldr	r3, [r5]
  3cd52c:	e1a04000 	mov	r4, r0
  3cd530:	e1a00005 	mov	r0, r5
  3cd534:	e1a0e00f 	mov	lr, pc
  3cd538:	e593f048 	ldr	pc, [r3, #72]
  3cd53c:	e1a01000 	mov	r1, r0
  3cd540:	e1a00004 	mov	r0, r4
  3cd544:	ebfef09b 	bl	3897b8 <_ZNK6glitch5scene12SViewFrustum10intersectsERKNS_4core8aabbox3dIfEE>
  3cd548:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3cd54c:	e8bd8030 	pop	{r4, r5, pc}
  3cd550:	e5940024 	ldr	r0, [r4, #36]
  3cd554:	e3500000 	cmp	r0, #0	; 0x0
  3cd558:	0afffffa 	beq	3cd548 <_ZN11LevelObject17isVisibleOnScreenEv+0x54>
  3cd55c:	e5943000 	ldr	r3, [r4]
  3cd560:	e1a00004 	mov	r0, r4
  3cd564:	e1a0e00f 	mov	lr, pc
  3cd568:	e593f0bc 	ldr	pc, [r3, #188]
  3cd56c:	edd07a00 	flds	s15, [r0]
  3cd570:	edcd7a00 	fsts	s15, [sp]
  3cd574:	edd07a01 	flds	s15, [r0, #4]
  3cd578:	edcd7a01 	fsts	s15, [sp, #4]
  3cd57c:	edd07a02 	flds	s15, [r0, #8]
  3cd580:	edcd7a02 	fsts	s15, [sp, #8]
  3cd584:	edd07a03 	flds	s15, [r0, #12]
  3cd588:	edcd7a03 	fsts	s15, [sp, #12]
  3cd58c:	edd07a04 	flds	s15, [r0, #16]
  3cd590:	edcd7a04 	fsts	s15, [sp, #16]
  3cd594:	edd07a05 	flds	s15, [r0, #20]
  3cd598:	edcd7a05 	fsts	s15, [sp, #20]
  3cd59c:	eb04d000 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3cd5a0:	eb04da84 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3cd5a4:	e5903000 	ldr	r3, [r0]
  3cd5a8:	e1a0e00f 	mov	lr, pc
  3cd5ac:	e593f13c 	ldr	pc, [r3, #316]
  3cd5b0:	e1a0100d 	mov	r1, sp
  3cd5b4:	ebfef07f 	bl	3897b8 <_ZNK6glitch5scene12SViewFrustum10intersectsERKNS_4core8aabbox3dIfEE>
  3cd5b8:	eaffffe2 	b	3cd548 <_ZN11LevelObject17isVisibleOnScreenEv+0x54>
