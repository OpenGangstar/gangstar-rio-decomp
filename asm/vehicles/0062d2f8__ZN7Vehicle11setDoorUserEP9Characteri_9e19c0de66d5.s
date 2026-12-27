/* _ZN7Vehicle11setDoorUserEP9Characteri
 * Vehicle::setDoorUser(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13949
 * Address: 0x0062d2f8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13949
 * Status: analysis listing
 */

0062d2f8 <_ZN7Vehicle11setDoorUserEP9Characteri>:
  62d2f8:	e92d4070 	push	{r4, r5, r6, lr}
  62d2fc:	e2525000 	subs	r5, r2, #0	; 0x0
  62d300:	e1a06001 	mov	r6, r1
  62d304:	e1a04000 	mov	r4, r0
  62d308:	b8bd8070 	poplt	{r4, r5, r6, pc}
  62d30c:	e59037d4 	ldr	r3, [r0, #2004]
  62d310:	e1550003 	cmp	r5, r3
  62d314:	a8bd8070 	popge	{r4, r5, r6, pc}
  62d318:	e5d037ef 	ldrb	r3, [r0, #2031]
  62d31c:	e3530000 	cmp	r3, #0	; 0x0
  62d320:	1a000004 	bne	62d338 <_ZN7Vehicle11setDoorUserEP9Characteri+0x40>
  62d324:	e59437e8 	ldr	r3, [r4, #2024]
  62d328:	e3a0202c 	mov	r2, #44	; 0x2c
  62d32c:	e0253592 	mla	r5, r2, r5, r3
  62d330:	e5856024 	str	r6, [r5, #36]
  62d334:	e8bd8070 	pop	{r4, r5, r6, pc}
  62d338:	e1a01005 	mov	r1, r5
  62d33c:	eb00000d 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  62d340:	e1560000 	cmp	r6, r0
  62d344:	0afffff6 	beq	62d324 <_ZN7Vehicle11setDoorUserEP9Characteri+0x2c>
  62d348:	e59f0020 	ldr	r0, [pc, #32]	; 62d370 <_ZN7Vehicle11setDoorUserEP9Characteri+0x78>
  62d34c:	e1a01005 	mov	r1, r5
  62d350:	e08f0000 	add	r0, pc, r0
  62d354:	eb0b5eeb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d358:	e3560000 	cmp	r6, #0	; 0x0
  62d35c:	1afffff0 	bne	62d324 <_ZN7Vehicle11setDoorUserEP9Characteri+0x2c>
  62d360:	e59f000c 	ldr	r0, [pc, #12]	; 62d374 <_ZN7Vehicle11setDoorUserEP9Characteri+0x7c>
  62d364:	e08f0000 	add	r0, pc, r0
  62d368:	eb0b5ee6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d36c:	eaffffec 	b	62d324 <_ZN7Vehicle11setDoorUserEP9Characteri+0x2c>
  62d370:	00728370 	.word	0x00728370
  62d374:	00766f30 	.word	0x00766f30
