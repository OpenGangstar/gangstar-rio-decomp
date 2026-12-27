/* _ZN7Vehicle19_applyStopConditionEv
 * Vehicle::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34323
 * Address: 0x00623370  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34323
 * Status: analysis listing
 */

00623370 <_ZN7Vehicle19_applyStopConditionEv>:
  623370:	e5d020fc 	ldrb	r2, [r0, #252]
  623374:	e92d4010 	push	{r4, lr}
  623378:	e3120001 	tst	r2, #1	; 0x1
  62337c:	18bd8010 	popne	{r4, pc}
  623380:	eef67a00 	fconsts	s15, #96
  623384:	ed907a26 	flds	s14, [r0, #152]
  623388:	eeb47ae7 	fcmpes	s14, s15
  62338c:	eef1fa10 	fmstat
  623390:	88bd8010 	pophi	{r4, pc}
  623394:	e5d0254e 	ldrb	r2, [r0, #1358]
  623398:	e3520000 	cmp	r2, #0	; 0x0
  62339c:	08bd8010 	popeq	{r4, pc}
  6233a0:	e5903000 	ldr	r3, [r0]
  6233a4:	e1a0e00f 	mov	lr, pc
  6233a8:	e593f0c4 	ldr	pc, [r3, #196]
  6233ac:	e8bd8010 	pop	{r4, pc}
