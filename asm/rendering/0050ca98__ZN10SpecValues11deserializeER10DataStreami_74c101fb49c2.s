/* _ZN10SpecValues11deserializeER10DataStreami
 * SpecValues::deserialize(DataStream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23127
 * Address: 0x0050ca98  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23127
 * Status: analysis listing
 */

0050ca98 <_ZN10SpecValues11deserializeER10DataStreami>:
  50ca98:	e92d4070 	push	{r4, r5, r6, lr}
  50ca9c:	e1a04000 	mov	r4, r0
  50caa0:	e1a00001 	mov	r0, r1
  50caa4:	e1a05001 	mov	r5, r1
  50caa8:	eb00a272 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50caac:	e5840000 	str	r0, [r4]
  50cab0:	e1a00005 	mov	r0, r5
  50cab4:	eb00a26f 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cab8:	e5840004 	str	r0, [r4, #4]
  50cabc:	e1a00005 	mov	r0, r5
  50cac0:	eb00a26c 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cac4:	e584000c 	str	r0, [r4, #12]
  50cac8:	e1a00005 	mov	r0, r5
  50cacc:	eb00a269 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cad0:	e5840010 	str	r0, [r4, #16]
  50cad4:	e1a00005 	mov	r0, r5
  50cad8:	eb00a266 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cadc:	e5840014 	str	r0, [r4, #20]
  50cae0:	e1a00005 	mov	r0, r5
  50cae4:	eb00a263 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50cae8:	e5840018 	str	r0, [r4, #24]
  50caec:	e1a00005 	mov	r0, r5
  50caf0:	eb00a21e 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50caf4:	e5c40008 	strb	r0, [r4, #8]
  50caf8:	e1a00005 	mov	r0, r5
  50cafc:	eb00a21b 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cb00:	e5c40009 	strb	r0, [r4, #9]
  50cb04:	e1a00005 	mov	r0, r5
  50cb08:	eb00a218 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50cb0c:	e5c4000a 	strb	r0, [r4, #10]
  50cb10:	e8bd8070 	pop	{r4, r5, r6, pc}
