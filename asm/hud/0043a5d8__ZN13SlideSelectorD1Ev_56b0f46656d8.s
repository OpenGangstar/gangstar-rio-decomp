/* _ZN13SlideSelectorD1Ev
 * SlideSelector::~SlideSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21455
 * Address: 0x0043a5d8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21455
 * Status: analysis listing
 */

0043a5d8 <_ZN13SlideSelectorD1Ev>:
  43a5d8:	e59f2030 	ldr	r2, [pc, #48]	; 43a610 <_ZN13SlideSelectorD1Ev+0x38>
  43a5dc:	e59f3030 	ldr	r3, [pc, #48]	; 43a614 <_ZN13SlideSelectorD1Ev+0x3c>
  43a5e0:	e08f2002 	add	r2, pc, r2
  43a5e4:	e92d4010 	push	{r4, lr}
  43a5e8:	e7923003 	ldr	r3, [r2, r3]
  43a5ec:	e1a04000 	mov	r4, r0
  43a5f0:	e283208c 	add	r2, r3, #140	; 0x8c
  43a5f4:	e580200c 	str	r2, [r0, #12]
  43a5f8:	e2832008 	add	r2, r3, #8	; 0x8
  43a5fc:	e283306c 	add	r3, r3, #108	; 0x6c
  43a600:	e880000c 	stm	r0, {r2, r3}
  43a604:	ebffdf88 	bl	43242c <_ZN10HudElementD2Ev>
  43a608:	e1a00004 	mov	r0, r4
  43a60c:	e8bd8010 	pop	{r4, pc}
  43a610:	00a4aec4 	.word	0x00a4aec4
  43a614:	000021f4 	.word	0x000021f4
