/* _ZN11SwipeButtonD1Ev
 * SwipeButton::~SwipeButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1466
 * Address: 0x0043b750  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1466
 * Status: analysis listing
 */

0043b750 <_ZN11SwipeButtonD1Ev>:
  43b750:	e59f2030 	ldr	r2, [pc, #48]	; 43b788 <_ZN11SwipeButtonD1Ev+0x38>
  43b754:	e59f3030 	ldr	r3, [pc, #48]	; 43b78c <_ZN11SwipeButtonD1Ev+0x3c>
  43b758:	e08f2002 	add	r2, pc, r2
  43b75c:	e92d4010 	push	{r4, lr}
  43b760:	e7923003 	ldr	r3, [r2, r3]
  43b764:	e1a04000 	mov	r4, r0
  43b768:	e2832080 	add	r2, r3, #128	; 0x80
  43b76c:	e580200c 	str	r2, [r0, #12]
  43b770:	e2832008 	add	r2, r3, #8	; 0x8
  43b774:	e2833060 	add	r3, r3, #96	; 0x60
  43b778:	e880000c 	stm	r0, {r2, r3}
  43b77c:	ebffdb2a 	bl	43242c <_ZN10HudElementD2Ev>
  43b780:	e1a00004 	mov	r0, r4
  43b784:	e8bd8010 	pop	{r4, pc}
  43b788:	00a49d4c 	.word	0x00a49d4c
  43b78c:	00001e08 	.word	0x00001e08
