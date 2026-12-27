/* _ZNK15CinematicCamera11getPositionEv
 * CinematicCamera::getPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31294
 * Address: 0x005043ac  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31294
 * Status: analysis listing
 */

005043ac <_ZNK15CinematicCamera11getPositionEv>:
  5043ac:	e92d4010 	push	{r4, lr}
  5043b0:	e1a04000 	mov	r4, r0
  5043b4:	e24dd010 	sub	sp, sp, #16	; 0x10
  5043b8:	e3a01000 	mov	r1, #0	; 0x0
  5043bc:	e5900100 	ldr	r0, [r0, #256]
  5043c0:	eb06524e 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  5043c4:	e28d0004 	add	r0, sp, #4	; 0x4
  5043c8:	e5941100 	ldr	r1, [r4, #256]
  5043cc:	eb065143 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5043d0:	eddd7a01 	flds	s15, [sp, #4]
  5043d4:	edc47a3d 	fsts	s15, [r4, #244]
  5043d8:	e28400f4 	add	r0, r4, #244	; 0xf4
  5043dc:	eddd7a02 	flds	s15, [sp, #8]
  5043e0:	edc47a3e 	fsts	s15, [r4, #248]
  5043e4:	eddd7a03 	flds	s15, [sp, #12]
  5043e8:	edc47a3f 	fsts	s15, [r4, #252]
  5043ec:	e28dd010 	add	sp, sp, #16	; 0x10
  5043f0:	e8bd8010 	pop	{r4, pc}
