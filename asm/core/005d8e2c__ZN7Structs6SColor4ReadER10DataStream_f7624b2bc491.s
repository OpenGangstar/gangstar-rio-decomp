/* _ZN7Structs6SColor4ReadER10DataStream
 * Structs::SColor::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14850
 * Address: 0x005d8e2c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14850
 * Status: analysis listing
 */

005d8e2c <_ZN7Structs6SColor4ReadER10DataStream>:
  5d8e2c:	e92d4070 	push	{r4, r5, r6, lr}
  5d8e30:	e1a04000 	mov	r4, r0
  5d8e34:	e1a00001 	mov	r0, r1
  5d8e38:	e1a05001 	mov	r5, r1
  5d8e3c:	ebfd7169 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e40:	e5840000 	str	r0, [r4]
  5d8e44:	e1a00005 	mov	r0, r5
  5d8e48:	ebfd7166 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e4c:	e5840004 	str	r0, [r4, #4]
  5d8e50:	e1a00005 	mov	r0, r5
  5d8e54:	ebfd7163 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e58:	e5840008 	str	r0, [r4, #8]
  5d8e5c:	e1a00005 	mov	r0, r5
  5d8e60:	ebfd7160 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8e64:	e584000c 	str	r0, [r4, #12]
  5d8e68:	e8bd8070 	pop	{r4, r5, r6, pc}
