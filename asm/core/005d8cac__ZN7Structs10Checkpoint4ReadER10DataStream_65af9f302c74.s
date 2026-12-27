/* _ZN7Structs10Checkpoint4ReadER10DataStream
 * Structs::Checkpoint::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25200
 * Address: 0x005d8cac  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25200
 * Status: analysis listing
 */

005d8cac <_ZN7Structs10Checkpoint4ReadER10DataStream>:
  5d8cac:	e92d4070 	push	{r4, r5, r6, lr}
  5d8cb0:	e1a05001 	mov	r5, r1
  5d8cb4:	e1a04000 	mov	r4, r0
  5d8cb8:	ebf91b9f 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5d8cbc:	e1a00005 	mov	r0, r5
  5d8cc0:	ebfd71c8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8cc4:	e5840064 	str	r0, [r4, #100]
  5d8cc8:	e1a00005 	mov	r0, r5
  5d8ccc:	ebfd71c5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8cd0:	e5840068 	str	r0, [r4, #104]
  5d8cd4:	e1a00005 	mov	r0, r5
  5d8cd8:	ebfd719d 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d8cdc:	e5c4006c 	strb	r0, [r4, #108]
  5d8ce0:	e1a00005 	mov	r0, r5
  5d8ce4:	ebfd719a 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d8ce8:	e5c4006d 	strb	r0, [r4, #109]
  5d8cec:	e1a00005 	mov	r0, r5
  5d8cf0:	ebfd71bc 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8cf4:	e5840070 	str	r0, [r4, #112]
  5d8cf8:	e1a00005 	mov	r0, r5
  5d8cfc:	ebfd71b9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8d00:	e5840074 	str	r0, [r4, #116]
  5d8d04:	e1a00005 	mov	r0, r5
  5d8d08:	ebfd7191 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d8d0c:	e5c40078 	strb	r0, [r4, #120]
  5d8d10:	e8bd8070 	pop	{r4, r5, r6, pc}
