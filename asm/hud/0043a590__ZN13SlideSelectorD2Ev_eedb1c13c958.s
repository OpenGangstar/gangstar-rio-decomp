/* _ZN13SlideSelectorD2Ev
 * SlideSelector::~SlideSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9698
 * Address: 0x0043a590  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9698
 * Status: analysis listing
 */

0043a590 <_ZN13SlideSelectorD2Ev>:
  43a590:	e59f2030 	ldr	r2, [pc, #48]	; 43a5c8 <_ZN13SlideSelectorD2Ev+0x38>
  43a594:	e59f3030 	ldr	r3, [pc, #48]	; 43a5cc <_ZN13SlideSelectorD2Ev+0x3c>
  43a598:	e08f2002 	add	r2, pc, r2
  43a59c:	e92d4010 	push	{r4, lr}
  43a5a0:	e7923003 	ldr	r3, [r2, r3]
  43a5a4:	e1a04000 	mov	r4, r0
  43a5a8:	e283208c 	add	r2, r3, #140	; 0x8c
  43a5ac:	e580200c 	str	r2, [r0, #12]
  43a5b0:	e2832008 	add	r2, r3, #8	; 0x8
  43a5b4:	e283306c 	add	r3, r3, #108	; 0x6c
  43a5b8:	e880000c 	stm	r0, {r2, r3}
  43a5bc:	ebffdf9a 	bl	43242c <_ZN10HudElementD2Ev>
  43a5c0:	e1a00004 	mov	r0, r4
  43a5c4:	e8bd8010 	pop	{r4, pc}
  43a5c8:	00a4af0c 	.word	0x00a4af0c
  43a5cc:	000021f4 	.word	0x000021f4
