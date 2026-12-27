/* _ZN12SprintButton6updateEd
 * SprintButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31194
 * Address: 0x0043b4a0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31194
 * Status: analysis listing
 */

0043b4a0 <_ZN12SprintButton6updateEd>:
  43b4a0:	e92d40d0 	push	{r4, r6, r7, lr}
  43b4a4:	e1a07003 	mov	r7, r3
  43b4a8:	e59f303c 	ldr	r3, [pc, #60]	; 43b4ec <_ZN12SprintButton6updateEd+0x4c>
  43b4ac:	e1a04000 	mov	r4, r0
  43b4b0:	e1a06002 	mov	r6, r2
  43b4b4:	e79f3003 	ldr	r3, [pc, r3]
  43b4b8:	e5930000 	ldr	r0, [r3]
  43b4bc:	eb05141a 	bl	58052c <_ZN9Character17getCurrentStaminaEv>
  43b4c0:	edd47a22 	flds	s15, [r4, #136]
  43b4c4:	eef87ae7 	fsitos	s15, s15
  43b4c8:	e1a02006 	mov	r2, r6
  43b4cc:	e1a03007 	mov	r3, r7
  43b4d0:	ee070a10 	fmsr	s14, r0
  43b4d4:	ee677a27 	fmuls	s15, s14, s15
  43b4d8:	e1a00004 	mov	r0, r4
  43b4dc:	eefd7ae7 	ftosizs	s15, s15
  43b4e0:	edc47a24 	fsts	s15, [r4, #144]
  43b4e4:	e8bd40d0 	pop	{r4, r6, r7, lr}
  43b4e8:	ea0003ef 	b	43c4ac <_ZN13VirtualButton6updateEd>
  43b4ec:	00a4d738 	.word	0x00a4d738
