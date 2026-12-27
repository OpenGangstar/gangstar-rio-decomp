/* _ZN10SpecValues9serializeER10DataStream
 * SpecValues::serialize(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13992
 * Address: 0x0050ca1c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13992
 * Status: analysis listing
 */

0050ca1c <_ZN10SpecValues9serializeER10DataStream>:
  50ca1c:	e92d4070 	push	{r4, r5, r6, lr}
  50ca20:	e1a04000 	mov	r4, r0
  50ca24:	e1a05001 	mov	r5, r1
  50ca28:	e1a00001 	mov	r0, r1
  50ca2c:	e5941000 	ldr	r1, [r4]
  50ca30:	eb00a373 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca34:	e1a00005 	mov	r0, r5
  50ca38:	e5941004 	ldr	r1, [r4, #4]
  50ca3c:	eb00a370 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca40:	e1a00005 	mov	r0, r5
  50ca44:	e594100c 	ldr	r1, [r4, #12]
  50ca48:	eb00a36d 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca4c:	e1a00005 	mov	r0, r5
  50ca50:	e5941010 	ldr	r1, [r4, #16]
  50ca54:	eb00a36a 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca58:	e1a00005 	mov	r0, r5
  50ca5c:	e5941014 	ldr	r1, [r4, #20]
  50ca60:	eb00a367 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca64:	e1a00005 	mov	r0, r5
  50ca68:	e5941018 	ldr	r1, [r4, #24]
  50ca6c:	eb00a364 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50ca70:	e1a00005 	mov	r0, r5
  50ca74:	e5d41008 	ldrb	r1, [r4, #8]
  50ca78:	eb00a338 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50ca7c:	e1a00005 	mov	r0, r5
  50ca80:	e5d41009 	ldrb	r1, [r4, #9]
  50ca84:	eb00a335 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50ca88:	e1a00005 	mov	r0, r5
  50ca8c:	e5d4100a 	ldrb	r1, [r4, #10]
  50ca90:	e8bd4070 	pop	{r4, r5, r6, lr}
  50ca94:	ea00a331 	b	535760 <_ZN10DataStream9WriteByteEi>
