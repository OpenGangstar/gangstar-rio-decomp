/* _ZN7Structs8SVector34ReadER10DataStream
 * Structs::SVector3::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34302
 * Address: 0x005d8e6c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34302
 * Status: analysis listing
 */

005d8e6c <_ZN7Structs8SVector34ReadER10DataStream>:
  5d8e6c:	e92d4070 	push	{r4, r5, r6, lr}
  5d8e70:	e1a04000 	mov	r4, r0
  5d8e74:	e1a00001 	mov	r0, r1
  5d8e78:	e1a05001 	mov	r5, r1
  5d8e7c:	ebfd7159 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e80:	e5840000 	str	r0, [r4]
  5d8e84:	e1a00005 	mov	r0, r5
  5d8e88:	ebfd7156 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e8c:	e5840004 	str	r0, [r4, #4]
  5d8e90:	e1a00005 	mov	r0, r5
  5d8e94:	ebfd7153 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e98:	e5840008 	str	r0, [r4, #8]
  5d8e9c:	e8bd8070 	pop	{r4, r5, r6, pc}
