/* _ZN14AnimatedButton6updateEd
 * AnimatedButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6562
 * Address: 0x00427f98  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 6562
 * Status: analysis listing
 */

00427f98 <_ZN14AnimatedButton6updateEd>:
  427f98:	e92d4010 	push	{r4, lr}
  427f9c:	ed2d8b02 	vstmdb	sp!, {d8}
  427fa0:	e1a04000 	mov	r4, r0
  427fa4:	ec432b18 	vmov	d8, r2, r3
  427fa8:	eb00513f 	bl	43c4ac <_ZN13VirtualButton6updateEd>
  427fac:	eef77bc8 	fcvtsd	s15, d8
  427fb0:	e594007c 	ldr	r0, [r4, #124]
  427fb4:	ee171a90 	fmrs	r1, s15
  427fb8:	ecbd8b02 	vldmia	sp!, {d8}
  427fbc:	e8bd4010 	pop	{r4, lr}
  427fc0:	ea06fd20 	b	5e7448 <_ZN10AnimObject11UpdateFrameEf>
