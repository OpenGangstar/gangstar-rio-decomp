/* _ZN12SprintButtonD1Ev
 * SprintButton::~SprintButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29530
 * Address: 0x0043b2cc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29530
 * Status: analysis listing
 */

0043b2cc <_ZN12SprintButtonD1Ev>:
  43b2cc:	e59f2030 	ldr	r2, [pc, #48]	; 43b304 <_ZN12SprintButtonD1Ev+0x38>
  43b2d0:	e59f3030 	ldr	r3, [pc, #48]	; 43b308 <_ZN12SprintButtonD1Ev+0x3c>
  43b2d4:	e08f2002 	add	r2, pc, r2
  43b2d8:	e92d4010 	push	{r4, lr}
  43b2dc:	e7923003 	ldr	r3, [r2, r3]
  43b2e0:	e1a04000 	mov	r4, r0
  43b2e4:	e2832080 	add	r2, r3, #128	; 0x80
  43b2e8:	e580200c 	str	r2, [r0, #12]
  43b2ec:	e2832008 	add	r2, r3, #8	; 0x8
  43b2f0:	e2833060 	add	r3, r3, #96	; 0x60
  43b2f4:	e880000c 	stm	r0, {r2, r3}
  43b2f8:	ebffdc4b 	bl	43242c <_ZN10HudElementD2Ev>
  43b2fc:	e1a00004 	mov	r0, r4
  43b300:	e8bd8010 	pop	{r4, pc}
  43b304:	00a4a1d0 	.word	0x00a4a1d0
  43b308:	000045b4 	.word	0x000045b4
