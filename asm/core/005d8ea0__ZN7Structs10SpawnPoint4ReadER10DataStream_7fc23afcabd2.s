/* _ZN7Structs10SpawnPoint4ReadER10DataStream
 * Structs::SpawnPoint::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26791
 * Address: 0x005d8ea0  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26791
 * Status: analysis listing
 */

005d8ea0 <_ZN7Structs10SpawnPoint4ReadER10DataStream>:
  5d8ea0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d8ea4:	e1a05001 	mov	r5, r1
  5d8ea8:	e1a04000 	mov	r4, r0
  5d8eac:	ebf91b22 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5d8eb0:	e1a00005 	mov	r0, r5
  5d8eb4:	ebfd714b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8eb8:	e5840064 	str	r0, [r4, #100]
  5d8ebc:	e1a00005 	mov	r0, r5
  5d8ec0:	ebfd7148 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8ec4:	e1a01000 	mov	r1, r0
  5d8ec8:	e2840068 	add	r0, r4, #104	; 0x68
  5d8ecc:	eb0026c4 	bl	5e29e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0xbc>
  5d8ed0:	e5947068 	ldr	r7, [r4, #104]
  5d8ed4:	e594306c 	ldr	r3, [r4, #108]
  5d8ed8:	e0673003 	rsb	r3, r7, r3
  5d8edc:	e1b03123 	lsrs	r3, r3, #2
  5d8ee0:	0a00000b 	beq	5d8f14 <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x74>
  5d8ee4:	e3a08000 	mov	r8, #0	; 0x0
  5d8ee8:	e1a06008 	mov	r6, r8
  5d8eec:	e1a00005 	mov	r0, r5
  5d8ef0:	e2866001 	add	r6, r6, #1	; 0x1
  5d8ef4:	ebfd713b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8ef8:	e7870108 	str	r0, [r7, r8, lsl #2]
  5d8efc:	e1a08006 	mov	r8, r6
  5d8f00:	e5947068 	ldr	r7, [r4, #104]
  5d8f04:	e594306c 	ldr	r3, [r4, #108]
  5d8f08:	e0673003 	rsb	r3, r7, r3
  5d8f0c:	e1560143 	cmp	r6, r3, asr #2
  5d8f10:	3afffff5 	bcc	5d8eec <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x4c>
  5d8f14:	e1a00005 	mov	r0, r5
  5d8f18:	ebfd7132 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8f1c:	e5840074 	str	r0, [r4, #116]
  5d8f20:	e1a00005 	mov	r0, r5
  5d8f24:	ebfd712f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8f28:	e5840078 	str	r0, [r4, #120]
  5d8f2c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
