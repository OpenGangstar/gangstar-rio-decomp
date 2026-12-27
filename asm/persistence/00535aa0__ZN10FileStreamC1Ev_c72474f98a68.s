/* _ZN10FileStreamC1Ev
 * FileStream::FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14362
 * Address: 0x00535aa0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14362
 * Status: analysis listing
 */

00535aa0 <_ZN10FileStreamC1Ev>:
  535aa0:	e92d4070 	push	{r4, r5, r6, lr}
  535aa4:	e59f4030 	ldr	r4, [pc, #48]	; 535adc <_ZN10FileStreamC1Ev+0x3c>
  535aa8:	e1a05000 	mov	r5, r0
  535aac:	eb00022e 	bl	53636c <_ZN6StreamC2Ev>
  535ab0:	e59f3028 	ldr	r3, [pc, #40]	; 535ae0 <_ZN10FileStreamC1Ev+0x40>
  535ab4:	e08f4004 	add	r4, pc, r4
  535ab8:	e1a00005 	mov	r0, r5
  535abc:	e7943003 	ldr	r3, [r4, r3]
  535ac0:	e2833008 	add	r3, r3, #8	; 0x8
  535ac4:	e4803008 	str	r3, [r0], #8
  535ac8:	eb0f5d7e 	bl	90d0c8 <_ZN3glf10FileStreamC1Ev>
  535acc:	e3a03000 	mov	r3, #0	; 0x0
  535ad0:	e1a00005 	mov	r0, r5
  535ad4:	e5853578 	str	r3, [r5, #1400]
  535ad8:	e8bd8070 	pop	{r4, r5, r6, pc}
  535adc:	0094f9f0 	.word	0x0094f9f0
  535ae0:	00004374 	.word	0x00004374
