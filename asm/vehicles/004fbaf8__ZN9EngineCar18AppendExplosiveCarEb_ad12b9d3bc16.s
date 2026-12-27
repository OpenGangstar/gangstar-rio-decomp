/* _ZN9EngineCar18AppendExplosiveCarEb
 * EngineCar::AppendExplosiveCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10999
 * Address: 0x004fbaf8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10999
 * Status: analysis listing
 */

004fbaf8 <_ZN9EngineCar18AppendExplosiveCarEb>:
  4fbaf8:	e59f3070 	ldr	r3, [pc, #112]	; 4fbb70 <_ZN9EngineCar18AppendExplosiveCarEb+0x78>
  4fbafc:	e92d4070 	push	{r4, r5, r6, lr}
  4fbb00:	e1a05000 	mov	r5, r0
  4fbb04:	e24dd008 	sub	sp, sp, #8	; 0x8
  4fbb08:	e79f0003 	ldr	r0, [pc, r3]
  4fbb0c:	e1a06001 	mov	r6, r1
  4fbb10:	e3a010ec 	mov	r1, #236	; 0xec
  4fbb14:	eb038668 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4fbb18:	e1a04000 	mov	r4, r0
  4fbb1c:	ebfb41b4 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fbb20:	e3500000 	cmp	r0, #0	; 0x0
  4fbb24:	0a00000c 	beq	4fbb5c <_ZN9EngineCar18AppendExplosiveCarEb+0x64>
  4fbb28:	e3560000 	cmp	r6, #0	; 0x0
  4fbb2c:	e28d1008 	add	r1, sp, #8	; 0x8
  4fbb30:	e2850e17 	add	r0, r5, #368	; 0x170
  4fbb34:	15d43144 	ldrbne	r3, [r4, #324]
  4fbb38:	12233001 	eorne	r3, r3, #1	; 0x1
  4fbb3c:	15c43144 	strbne	r3, [r4, #324]
  4fbb40:	e5214004 	str	r4, [r1, #-4]!
  4fbb44:	eb00647a 	bl	514d34 <_ZNSt6vectorIP8TrainCar13GameAllocatorIS1_EE9push_backERKS1_>
  4fbb48:	e1a00004 	mov	r0, r4
  4fbb4c:	e1a01005 	mov	r1, r5
  4fbb50:	ebfff8f4 	bl	4f9f28 <_ZN8TrainCar17setMasterTrainCarEP9EngineCar>
  4fbb54:	e28dd008 	add	sp, sp, #8	; 0x8
  4fbb58:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fbb5c:	e5943000 	ldr	r3, [r4]
  4fbb60:	e1a00004 	mov	r0, r4
  4fbb64:	e1a0e00f 	mov	lr, pc
  4fbb68:	e593f010 	ldr	pc, [r3, #16]
  4fbb6c:	eaffffed 	b	4fbb28 <_ZN9EngineCar18AppendExplosiveCarEb+0x30>
  4fbb70:	0098cf9c 	.word	0x0098cf9c
