/* _ZN7Structs12ParentMarker4ReadER10DataStream
 * Structs::ParentMarker::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28908
 * Address: 0x005d8d14  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28908
 * Status: analysis listing
 */

005d8d14 <_ZN7Structs12ParentMarker4ReadER10DataStream>:
  5d8d14:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5d8d18:	e1a05001 	mov	r5, r1
  5d8d1c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5d8d20:	e1a04000 	mov	r4, r0
  5d8d24:	ebf91b84 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5d8d28:	e1a00005 	mov	r0, r5
  5d8d2c:	ebfd71ad 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8d30:	e5946068 	ldr	r6, [r4, #104]
  5d8d34:	e5949064 	ldr	r9, [r4, #100]
  5d8d38:	e59f30e4 	ldr	r3, [pc, #228]	; 5d8e24 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x110>
  5d8d3c:	e59fa0e4 	ldr	sl, [pc, #228]	; 5d8e28 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x114>
  5d8d40:	e0692006 	rsb	r2, r9, r6
  5d8d44:	e08f3003 	add	r3, pc, r3
  5d8d48:	e1a02142 	asr	r2, r2, #2
  5d8d4c:	e793a00a 	ldr	sl, [r3, sl]
  5d8d50:	e28a300c 	add	r3, sl, #12	; 0xc
  5d8d54:	e58d3000 	str	r3, [sp]
  5d8d58:	e1500002 	cmp	r0, r2
  5d8d5c:	2a000021 	bcs	5d8de8 <_ZN7Structs12ParentMarker4ReadER10DataStream+0xd4>
  5d8d60:	e0899100 	add	r9, r9, r0, lsl #2
  5d8d64:	e1590006 	cmp	r9, r6
  5d8d68:	0a000006 	beq	5d8d88 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x74>
  5d8d6c:	e1a07009 	mov	r7, r9
  5d8d70:	e4978004 	ldr	r8, [r7], #4
  5d8d74:	e248800c 	sub	r8, r8, #12	; 0xc
  5d8d78:	e158000a 	cmp	r8, sl
  5d8d7c:	1a00001f 	bne	5d8e00 <_ZN7Structs12ParentMarker4ReadER10DataStream+0xec>
  5d8d80:	e1560007 	cmp	r6, r7
  5d8d84:	1afffff9 	bne	5d8d70 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x5c>
  5d8d88:	e5849068 	str	r9, [r4, #104]
  5d8d8c:	e59d0000 	ldr	r0, [sp]
  5d8d90:	e28d1004 	add	r1, sp, #4	; 0x4
  5d8d94:	e240000c 	sub	r0, r0, #12	; 0xc
  5d8d98:	ebf8b0b0 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5d8d9c:	e5943064 	ldr	r3, [r4, #100]
  5d8da0:	e5942068 	ldr	r2, [r4, #104]
  5d8da4:	e0632002 	rsb	r2, r3, r2
  5d8da8:	e1b02122 	lsrs	r2, r2, #2
  5d8dac:	0a00000b 	beq	5d8de0 <_ZN7Structs12ParentMarker4ReadER10DataStream+0xcc>
  5d8db0:	e3a01000 	mov	r1, #0	; 0x0
  5d8db4:	e1a06001 	mov	r6, r1
  5d8db8:	e0831101 	add	r1, r3, r1, lsl #2
  5d8dbc:	e1a00005 	mov	r0, r5
  5d8dc0:	ebfd7223 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5d8dc4:	e5943064 	ldr	r3, [r4, #100]
  5d8dc8:	e5942068 	ldr	r2, [r4, #104]
  5d8dcc:	e2866001 	add	r6, r6, #1	; 0x1
  5d8dd0:	e1a01006 	mov	r1, r6
  5d8dd4:	e0632002 	rsb	r2, r3, r2
  5d8dd8:	e1560142 	cmp	r6, r2, asr #2
  5d8ddc:	3afffff5 	bcc	5d8db8 <_ZN7Structs12ParentMarker4ReadER10DataStream+0xa4>
  5d8de0:	e28dd008 	add	sp, sp, #8	; 0x8
  5d8de4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5d8de8:	e0622000 	rsb	r2, r2, r0
  5d8dec:	e1a01006 	mov	r1, r6
  5d8df0:	e2840064 	add	r0, r4, #100	; 0x64
  5d8df4:	e1a0300d 	mov	r3, sp
  5d8df8:	ebfae5da 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  5d8dfc:	eaffffe2 	b	5d8d8c <_ZN7Structs12ParentMarker4ReadER10DataStream+0x78>
  5d8e00:	e3e01000 	mvn	r1, #0	; 0x0
  5d8e04:	e2880008 	add	r0, r8, #8	; 0x8
  5d8e08:	eb1aac34 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5d8e0c:	e3500000 	cmp	r0, #0	; 0x0
  5d8e10:	caffffda 	bgt	5d8d80 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x6c>
  5d8e14:	e1a00008 	mov	r0, r8
  5d8e18:	e3a01000 	mov	r1, #0	; 0x0
  5d8e1c:	ebf6cd57 	bl	38c380 <_Z10CustomFreePvi>
  5d8e20:	eaffffd6 	b	5d8d80 <_ZN7Structs12ParentMarker4ReadER10DataStream+0x6c>
  5d8e24:	008ac760 	.word	0x008ac760
  5d8e28:	000041b8 	.word	0x000041b8
