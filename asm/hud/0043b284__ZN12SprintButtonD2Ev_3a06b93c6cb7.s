/* _ZN12SprintButtonD2Ev
 * SprintButton::~SprintButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4758
 * Address: 0x0043b284  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4758
 * Status: analysis listing
 */

0043b284 <_ZN12SprintButtonD2Ev>:
  43b284:	e59f2030 	ldr	r2, [pc, #48]	; 43b2bc <_ZN12SprintButtonD2Ev+0x38>
  43b288:	e59f3030 	ldr	r3, [pc, #48]	; 43b2c0 <_ZN12SprintButtonD2Ev+0x3c>
  43b28c:	e08f2002 	add	r2, pc, r2
  43b290:	e92d4010 	push	{r4, lr}
  43b294:	e7923003 	ldr	r3, [r2, r3]
  43b298:	e1a04000 	mov	r4, r0
  43b29c:	e2832080 	add	r2, r3, #128	; 0x80
  43b2a0:	e580200c 	str	r2, [r0, #12]
  43b2a4:	e2832008 	add	r2, r3, #8	; 0x8
  43b2a8:	e2833060 	add	r3, r3, #96	; 0x60
  43b2ac:	e880000c 	stm	r0, {r2, r3}
  43b2b0:	ebffdc5d 	bl	43242c <_ZN10HudElementD2Ev>
  43b2b4:	e1a00004 	mov	r0, r4
  43b2b8:	e8bd8010 	pop	{r4, pc}
  43b2bc:	00a4a218 	.word	0x00a4a218
  43b2c0:	000045b4 	.word	0x000045b4
