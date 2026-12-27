/* _ZN11SwipeButtonD0Ev
 * SwipeButton::~SwipeButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24511
 * Address: 0x0043b798  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24511
 * Status: analysis listing
 */

0043b798 <_ZN11SwipeButtonD0Ev>:
  43b798:	e59f2038 	ldr	r2, [pc, #56]	; 43b7d8 <_ZN11SwipeButtonD0Ev+0x40>
  43b79c:	e59f3038 	ldr	r3, [pc, #56]	; 43b7dc <_ZN11SwipeButtonD0Ev+0x44>
  43b7a0:	e08f2002 	add	r2, pc, r2
  43b7a4:	e92d4010 	push	{r4, lr}
  43b7a8:	e7923003 	ldr	r3, [r2, r3]
  43b7ac:	e1a04000 	mov	r4, r0
  43b7b0:	e2832080 	add	r2, r3, #128	; 0x80
  43b7b4:	e580200c 	str	r2, [r0, #12]
  43b7b8:	e2832008 	add	r2, r3, #8	; 0x8
  43b7bc:	e2833060 	add	r3, r3, #96	; 0x60
  43b7c0:	e880000c 	stm	r0, {r2, r3}
  43b7c4:	ebffdb18 	bl	43242c <_ZN10HudElementD2Ev>
  43b7c8:	e1a00004 	mov	r0, r4
  43b7cc:	ebfd43a4 	bl	38c664 <_ZdlPv>
  43b7d0:	e1a00004 	mov	r0, r4
  43b7d4:	e8bd8010 	pop	{r4, pc}
  43b7d8:	00a49d04 	.word	0x00a49d04
  43b7dc:	00001e08 	.word	0x00001e08
