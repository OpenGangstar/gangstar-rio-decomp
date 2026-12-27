/* _ZN11CByteStream5WriteEs
 * CByteStream::Write(short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4932
 * Address: 0x00533138  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4932
 * Status: analysis listing
 */

00533138 <_ZN11CByteStream5WriteEs>:
  533138:	e92d4070 	push	{r4, r5, r6, lr}
  53313c:	e1a05001 	mov	r5, r1
  533140:	e3a01002 	mov	r1, #2	; 0x2
  533144:	e1a04000 	mov	r4, r0
  533148:	ebffff1d 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  53314c:	e3500000 	cmp	r0, #0	; 0x0
  533150:	08bd8070 	popeq	{r4, r5, r6, pc}
  533154:	e594100c 	ldr	r1, [r4, #12]
  533158:	e1a0c445 	asr	ip, r5, #8
  53315c:	e5940000 	ldr	r0, [r4]
  533160:	e2812001 	add	r2, r1, #1	; 0x1
  533164:	e2823001 	add	r3, r2, #1	; 0x1
  533168:	e7c0c001 	strb	ip, [r0, r1]
  53316c:	e5941000 	ldr	r1, [r4]
  533170:	e7c15002 	strb	r5, [r1, r2]
  533174:	e5942008 	ldr	r2, [r4, #8]
  533178:	e584300c 	str	r3, [r4, #12]
  53317c:	e1530002 	cmp	r3, r2
  533180:	c5843008 	strgt	r3, [r4, #8]
  533184:	e8bd8070 	pop	{r4, r5, r6, pc}
