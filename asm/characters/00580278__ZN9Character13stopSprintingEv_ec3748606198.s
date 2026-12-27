/* _ZN9Character13stopSprintingEv
 * Character::stopSprinting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2825
 * Address: 0x00580278  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2825
 * Status: analysis listing
 */

00580278 <_ZN9Character13stopSprintingEv>:
  580278:	e92d4070 	push	{r4, r5, r6, lr}
  58027c:	e5d0397e 	ldrb	r3, [r0, #2430]
  580280:	e59f50e4 	ldr	r5, [pc, #228]	; 58036c <_ZN9Character13stopSprintingEv+0xf4>
  580284:	e1a04000 	mov	r4, r0
  580288:	e3530000 	cmp	r3, #0	; 0x0
  58028c:	e08f5005 	add	r5, pc, r5
  580290:	08bd8070 	popeq	{r4, r5, r6, pc}
  580294:	e59035d8 	ldr	r3, [r0, #1496]
  580298:	e3530000 	cmp	r3, #0	; 0x0
  58029c:	0a000024 	beq	580334 <_ZN9Character13stopSprintingEv+0xbc>
  5802a0:	e59f60c8 	ldr	r6, [pc, #200]	; 580370 <_ZN9Character13stopSprintingEv+0xf8>
  5802a4:	e7952006 	ldr	r2, [r5, r6]
  5802a8:	e3073abc 	movw	r3, #31420	; 0x7abc
  5802ac:	e3403001 	movt	r3, #1	; 0x1
  5802b0:	e5922000 	ldr	r2, [r2]
  5802b4:	e7923003 	ldr	r3, [r2, r3]
  5802b8:	e593301c 	ldr	r3, [r3, #28]
  5802bc:	e1a00003 	mov	r0, r3
  5802c0:	e5933000 	ldr	r3, [r3]
  5802c4:	e1a0e00f 	mov	lr, pc
  5802c8:	e593f010 	ldr	pc, [r3, #16]
  5802cc:	e59435d0 	ldr	r3, [r4, #1488]
  5802d0:	ee063a90 	fmsr	s13, r3
  5802d4:	eef86a66 	fuitos	s13, s13
  5802d8:	e59435d4 	ldr	r3, [r4, #1492]
  5802dc:	ee073a90 	fmsr	s15, r3
  5802e0:	e2843e5e 	add	r3, r4, #1504	; 0x5e0
  5802e4:	ed937a00 	flds	s14, [r3]
  5802e8:	e3a01000 	mov	r1, #0	; 0x0
  5802ec:	eef87a67 	fuitos	s15, s15
  5802f0:	ee050a90 	fmsr	s11, r0
  5802f4:	eeb86a65 	fuitos	s12, s11
  5802f8:	e1a00004 	mov	r0, r4
  5802fc:	ee766a66 	fsubs	s13, s12, s13
  580300:	eec67aa7 	fdivs	s15, s13, s15
  580304:	ee777a67 	fsubs	s15, s14, s15
  580308:	eef57ac0 	fcmpezs	s15
  58030c:	ee173a90 	fmrs	r3, s15
  580310:	e58435e0 	str	r3, [r4, #1504]
  580314:	eef1fa10 	fmstat
  580318:	4ddf7a12 	fldsmi	s15, [pc, #72]
  58031c:	4e173a90 	fmrsmi	r3, s15
  580320:	458435e0 	strmi	r3, [r4, #1504]
  580324:	eb000129 	bl	5807d0 <_ZN9Character14setIsSprintingEb>
  580328:	e3a03000 	mov	r3, #0	; 0x0
  58032c:	e5c43aae 	strb	r3, [r4, #2734]
  580330:	e8bd8070 	pop	{r4, r5, r6, pc}
  580334:	e59f6034 	ldr	r6, [pc, #52]	; 580370 <_ZN9Character13stopSprintingEv+0xf8>
  580338:	e3073abc 	movw	r3, #31420	; 0x7abc
  58033c:	e3403001 	movt	r3, #1	; 0x1
  580340:	e7952006 	ldr	r2, [r5, r6]
  580344:	e5922000 	ldr	r2, [r2]
  580348:	e7923003 	ldr	r3, [r2, r3]
  58034c:	e593301c 	ldr	r3, [r3, #28]
  580350:	e1a00003 	mov	r0, r3
  580354:	e5933000 	ldr	r3, [r3]
  580358:	e1a0e00f 	mov	lr, pc
  58035c:	e593f010 	ldr	pc, [r3, #16]
  580360:	e58405d8 	str	r0, [r4, #1496]
  580364:	eaffffce 	b	5802a4 <_ZN9Character13stopSprintingEv+0x2c>
  580368:	00000000 	.word	0x00000000
  58036c:	00905218 	.word	0x00905218
  580370:	000047e0 	.word	0x000047e0
