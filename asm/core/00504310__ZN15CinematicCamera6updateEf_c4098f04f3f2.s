/* _ZN15CinematicCamera6updateEf
 * CinematicCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24215
 * Address: 0x00504310  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24215
 * Status: analysis listing
 */

00504310 <_ZN15CinematicCamera6updateEf>:
  504310:	e92d4010 	push	{r4, lr}
  504314:	e1a04000 	mov	r4, r0
  504318:	e24dd018 	sub	sp, sp, #24	; 0x18
  50431c:	e28d000c 	add	r0, sp, #12	; 0xc
  504320:	e5941100 	ldr	r1, [r4, #256]
  504324:	eb06516d 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  504328:	e1a0000d 	mov	r0, sp
  50432c:	e5941100 	ldr	r1, [r4, #256]
  504330:	eb06516a 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  504334:	e5943100 	ldr	r3, [r4, #256]
  504338:	eddd7a00 	flds	s15, [sp]
  50433c:	edc47a02 	fsts	s15, [r4, #8]
  504340:	eddd7a01 	flds	s15, [sp, #4]
  504344:	edc47a03 	fsts	s15, [r4, #12]
  504348:	eddd7a02 	flds	s15, [sp, #8]
  50434c:	e1a00003 	mov	r0, r3
  504350:	edc47a04 	fsts	s15, [r4, #16]
  504354:	e5933000 	ldr	r3, [r3]
  504358:	e1a0e00f 	mov	lr, pc
  50435c:	e593f114 	ldr	pc, [r3, #276]
  504360:	eef77a00 	fconsts	s15, #112
  504364:	ee070a10 	fmsr	s14, r0
  504368:	eeb47a67 	fcmps	s14, s15
  50436c:	eef1fa10 	fmstat
  504370:	1a000006 	bne	504390 <_ZN15CinematicCamera6updateEf+0x80>
  504374:	e5943100 	ldr	r3, [r4, #256]
  504378:	e3001000 	movw	r1, #0	; 0x0
  50437c:	e34411a0 	movt	r1, #16800	; 0x41a0
  504380:	e1a00003 	mov	r0, r3
  504384:	e5933000 	ldr	r3, [r3]
  504388:	e1a0e00f 	mov	lr, pc
  50438c:	e593f128 	ldr	pc, [r3, #296]
  504390:	e28dd018 	add	sp, sp, #24	; 0x18
  504394:	e8bd8010 	pop	{r4, pc}
