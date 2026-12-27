/* _ZN13CubeMapValues9serializeER10DataStream
 * CubeMapValues::serialize(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24965
 * Address: 0x0050cd00  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24965
 * Status: analysis listing
 */

0050cd00 <_ZN13CubeMapValues9serializeER10DataStream>:
  50cd00:	e92d4070 	push	{r4, r5, r6, lr}
  50cd04:	e1a04000 	mov	r4, r0
  50cd08:	e1a05001 	mov	r5, r1
  50cd0c:	e1a00001 	mov	r0, r1
  50cd10:	e5d41000 	ldrb	r1, [r4]
  50cd14:	eb00a28e 	bl	535754 <_ZN10DataStream12WriteBooleanEb>
  50cd18:	e1a00005 	mov	r0, r5
  50cd1c:	e5d41004 	ldrb	r1, [r4, #4]
  50cd20:	eb00a28e 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd24:	e1a00005 	mov	r0, r5
  50cd28:	e5d41005 	ldrb	r1, [r4, #5]
  50cd2c:	eb00a28b 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd30:	e1a00005 	mov	r0, r5
  50cd34:	e5d41006 	ldrb	r1, [r4, #6]
  50cd38:	eb00a288 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd3c:	e1a00005 	mov	r0, r5
  50cd40:	e5d41008 	ldrb	r1, [r4, #8]
  50cd44:	eb00a285 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd48:	e1a00005 	mov	r0, r5
  50cd4c:	e5d41009 	ldrb	r1, [r4, #9]
  50cd50:	eb00a282 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd54:	e1a00005 	mov	r0, r5
  50cd58:	e5d4100a 	ldrb	r1, [r4, #10]
  50cd5c:	eb00a27f 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50cd60:	e1a00005 	mov	r0, r5
  50cd64:	e594100c 	ldr	r1, [r4, #12]
  50cd68:	eb00a2a5 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50cd6c:	e1a00005 	mov	r0, r5
  50cd70:	e5941010 	ldr	r1, [r4, #16]
  50cd74:	e8bd4070 	pop	{r4, r5, r6, lr}
  50cd78:	ea00a2a1 	b	535804 <_ZN10DataStream10WriteFloatEf>
