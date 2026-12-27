/* _ZN10FileStreamC2Ev
 * FileStream::FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12707
 * Address: 0x00535a5c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12707
 * Status: analysis listing
 */

00535a5c <_ZN10FileStreamC2Ev>:
  535a5c:	e92d4070 	push	{r4, r5, r6, lr}
  535a60:	e59f4030 	ldr	r4, [pc, #48]	; 535a98 <_ZN10FileStreamC2Ev+0x3c>
  535a64:	e1a05000 	mov	r5, r0
  535a68:	eb00023f 	bl	53636c <_ZN6StreamC2Ev>
  535a6c:	e59f3028 	ldr	r3, [pc, #40]	; 535a9c <_ZN10FileStreamC2Ev+0x40>
  535a70:	e08f4004 	add	r4, pc, r4
  535a74:	e1a00005 	mov	r0, r5
  535a78:	e7943003 	ldr	r3, [r4, r3]
  535a7c:	e2833008 	add	r3, r3, #8	; 0x8
  535a80:	e4803008 	str	r3, [r0], #8
  535a84:	eb0f5d8f 	bl	90d0c8 <_ZN3glf10FileStreamC1Ev>
  535a88:	e3a03000 	mov	r3, #0	; 0x0
  535a8c:	e1a00005 	mov	r0, r5
  535a90:	e5853578 	str	r3, [r5, #1400]
  535a94:	e8bd8070 	pop	{r4, r5, r6, pc}
  535a98:	0094fa34 	.word	0x0094fa34
  535a9c:	00004374 	.word	0x00004374
