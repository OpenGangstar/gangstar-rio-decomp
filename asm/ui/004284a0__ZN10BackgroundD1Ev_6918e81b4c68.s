/* _ZN10BackgroundD1Ev
 * Background::~Background()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17130
 * Address: 0x004284a0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17130
 * Status: analysis listing
 */

004284a0 <_ZN10BackgroundD1Ev>:
  4284a0:	e59f2030 	ldr	r2, [pc, #48]	; 4284d8 <_ZN10BackgroundD1Ev+0x38>
  4284a4:	e59f3030 	ldr	r3, [pc, #48]	; 4284dc <_ZN10BackgroundD1Ev+0x3c>
  4284a8:	e08f2002 	add	r2, pc, r2
  4284ac:	e92d4010 	push	{r4, lr}
  4284b0:	e7923003 	ldr	r3, [r2, r3]
  4284b4:	e1a04000 	mov	r4, r0
  4284b8:	e2832080 	add	r2, r3, #128	; 0x80
  4284bc:	e580200c 	str	r2, [r0, #12]
  4284c0:	e2832008 	add	r2, r3, #8	; 0x8
  4284c4:	e2833060 	add	r3, r3, #96	; 0x60
  4284c8:	e880000c 	stm	r0, {r2, r3}
  4284cc:	eb0027d6 	bl	43242c <_ZN10HudElementD2Ev>
  4284d0:	e1a00004 	mov	r0, r4
  4284d4:	e8bd8010 	pop	{r4, pc}
  4284d8:	00a5cffc 	.word	0x00a5cffc
  4284dc:	00003c98 	.word	0x00003c98
