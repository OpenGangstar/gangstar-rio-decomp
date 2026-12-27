/* _ZN11LevelObject6moveToEPS_
 * LevelObject::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34611
 * Address: 0x003cb3d8  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 34611
 * Status: analysis listing
 */

003cb3d8 <_ZN11LevelObject6moveToEPS_>:
  3cb3d8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cb3dc:	e24dd018 	sub	sp, sp, #24	; 0x18
  3cb3e0:	e1a05001 	mov	r5, r1
  3cb3e4:	e1a04000 	mov	r4, r0
  3cb3e8:	eb000381 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3cb3ec:	e3500000 	cmp	r0, #0	; 0x0
  3cb3f0:	0a000026 	beq	3cb490 <_ZN11LevelObject6moveToEPS_+0xb8>
  3cb3f4:	e5942000 	ldr	r2, [r4]
  3cb3f8:	e1a00005 	mov	r0, r5
  3cb3fc:	e5953000 	ldr	r3, [r5]
  3cb400:	e28d700c 	add	r7, sp, #12	; 0xc
  3cb404:	e1a0600d 	mov	r6, sp
  3cb408:	e5928084 	ldr	r8, [r2, #132]
  3cb40c:	e1a0e00f 	mov	lr, pc
  3cb410:	e593f070 	ldr	pc, [r3, #112]
  3cb414:	e1a01000 	mov	r1, r0
  3cb418:	e1a00004 	mov	r0, r4
  3cb41c:	e12fff38 	blx	r8
  3cb420:	e5942000 	ldr	r2, [r4]
  3cb424:	e5953000 	ldr	r3, [r5]
  3cb428:	e1a01005 	mov	r1, r5
  3cb42c:	e1a00007 	mov	r0, r7
  3cb430:	e592507c 	ldr	r5, [r2, #124]
  3cb434:	e1a0e00f 	mov	lr, pc
  3cb438:	e593f06c 	ldr	pc, [r3, #108]
  3cb43c:	e1a00004 	mov	r0, r4
  3cb440:	e1a01007 	mov	r1, r7
  3cb444:	e12fff35 	blx	r5
  3cb448:	e1a01004 	mov	r1, r4
  3cb44c:	e1a0000d 	mov	r0, sp
  3cb450:	e5943000 	ldr	r3, [r4]
  3cb454:	e594502c 	ldr	r5, [r4, #44]
  3cb458:	e1a0e00f 	mov	lr, pc
  3cb45c:	e593f06c 	ldr	pc, [r3, #108]
  3cb460:	e5943000 	ldr	r3, [r4]
  3cb464:	e1a00004 	mov	r0, r4
  3cb468:	e1a0e00f 	mov	lr, pc
  3cb46c:	e593f0bc 	ldr	pc, [r3, #188]
  3cb470:	e1a0100d 	mov	r1, sp
  3cb474:	e1a03000 	mov	r3, r0
  3cb478:	edd07a02 	flds	s15, [r0, #8]
  3cb47c:	ed937a05 	flds	s14, [r3, #20]
  3cb480:	ee777a67 	fsubs	s15, s14, s15
  3cb484:	e1a00005 	mov	r0, r5
  3cb488:	ee172a90 	fmrs	r2, s15
  3cb48c:	eb002ebf 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  3cb490:	e28dd018 	add	sp, sp, #24	; 0x18
  3cb494:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
