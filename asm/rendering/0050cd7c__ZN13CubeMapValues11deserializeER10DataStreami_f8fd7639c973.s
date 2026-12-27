/* _ZN13CubeMapValues11deserializeER10DataStreami
 * CubeMapValues::deserialize(DataStream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27845
 * Address: 0x0050cd7c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27845
 * Status: analysis listing
 */

0050cd7c <_ZN13CubeMapValues11deserializeER10DataStreami>:
  50cd7c:	e92d4070 	push	{r4, r5, r6, lr}
  50cd80:	e1a04000 	mov	r4, r0
  50cd84:	e1a00001 	mov	r0, r1
  50cd88:	e1a05001 	mov	r5, r1
  50cd8c:	eb00a170 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  50cd90:	e5c40000 	strb	r0, [r4]
  50cd94:	e1a00005 	mov	r0, r5
  50cd98:	eb00a174 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cd9c:	e5c40004 	strb	r0, [r4, #4]
  50cda0:	e1a00005 	mov	r0, r5
  50cda4:	eb00a171 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cda8:	e5c40005 	strb	r0, [r4, #5]
  50cdac:	e1a00005 	mov	r0, r5
  50cdb0:	eb00a16e 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cdb4:	e5c40006 	strb	r0, [r4, #6]
  50cdb8:	e1a00005 	mov	r0, r5
  50cdbc:	eb00a16b 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cdc0:	e5c40008 	strb	r0, [r4, #8]
  50cdc4:	e1a00005 	mov	r0, r5
  50cdc8:	eb00a168 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cdcc:	e5c40009 	strb	r0, [r4, #9]
  50cdd0:	e1a00005 	mov	r0, r5
  50cdd4:	eb00a165 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cdd8:	e5c4000a 	strb	r0, [r4, #10]
  50cddc:	e1a00005 	mov	r0, r5
  50cde0:	eb00a1a4 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cde4:	e584000c 	str	r0, [r4, #12]
  50cde8:	e1a00005 	mov	r0, r5
  50cdec:	eb00a1a1 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cdf0:	e5840010 	str	r0, [r4, #16]
  50cdf4:	e8bd8070 	pop	{r4, r5, r6, pc}
