/* _ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti
 * ExplosiveCar::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26131
 * Address: 0x004fe2e4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26131
 * Status: analysis listing
 */

004fe2e4 <_ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti>:
  4fe2e4:	e3510002 	cmp	r1, #2	; 0x2
  4fe2e8:	e92d4010 	push	{r4, lr}
  4fe2ec:	e1a04000 	mov	r4, r0
  4fe2f0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4fe2f4:	0a000016 	beq	4fe354 <_ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti+0x70>
  4fe2f8:	e59dc010 	ldr	ip, [sp, #16]
  4fe2fc:	e58dc000 	str	ip, [sp]
  4fe300:	ebffe230 	bl	4f6bc8 <_ZN10GameObject11applyDamageEiiP11LevelObjecti>
  4fe304:	e3500000 	cmp	r0, #0	; 0x0
  4fe308:	0a000011 	beq	4fe354 <_ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti+0x70>
  4fe30c:	e594015c 	ldr	r0, [r4, #348]
  4fe310:	e3500000 	cmp	r0, #0	; 0x0
  4fe314:	0a00000c 	beq	4fe34c <_ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti+0x68>
  4fe318:	ebfdbbe4 	bl	46d2b0 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  4fe31c:	ed947a2e 	flds	s14, [r4, #184]
  4fe320:	edd47a30 	flds	s15, [r4, #192]
  4fe324:	eeb87ac7 	fsitos	s14, s14
  4fe328:	eef87ae7 	fsitos	s15, s15
  4fe32c:	eec77a27 	fdivs	s15, s14, s15
  4fe330:	eeb77a00 	fconsts	s14, #112
  4fe334:	ee777a67 	fsubs	s15, s14, s15
  4fe338:	ee070a10 	fmsr	s14, r0
  4fe33c:	e594015c 	ldr	r0, [r4, #348]
  4fe340:	ee777ac7 	fsubs	s15, s15, s14
  4fe344:	ee171a90 	fmrs	r1, s15
  4fe348:	ebfdbbeb 	bl	46d2fc <_ZN16CCarMorphingMesh14addFrontWeightEf>
  4fe34c:	e3a00001 	mov	r0, #1	; 0x1
  4fe350:	ea000000 	b	4fe358 <_ZN12ExplosiveCar11applyDamageEiiP11LevelObjecti+0x74>
  4fe354:	e3a00000 	mov	r0, #0	; 0x0
  4fe358:	e28dd008 	add	sp, sp, #8	; 0x8
  4fe35c:	e8bd8010 	pop	{r4, pc}
