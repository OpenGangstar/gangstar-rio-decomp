/* _ZN9EngineCar9AppendCarEP8TrainCarb
 * EngineCar::AppendCar(TrainCar*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30272
 * Address: 0x004fbb74  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30272
 * Status: analysis listing
 */

004fbb74 <_ZN9EngineCar9AppendCarEP8TrainCarb>:
  4fbb74:	e92d4030 	push	{r4, r5, lr}
  4fbb78:	e2513000 	subs	r3, r1, #0	; 0x0
  4fbb7c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4fbb80:	e1a04000 	mov	r4, r0
  4fbb84:	e1a05002 	mov	r5, r2
  4fbb88:	e58d1004 	str	r1, [sp, #4]
  4fbb8c:	0a00000e 	beq	4fbbcc <_ZN9EngineCar9AppendCarEP8TrainCarb+0x58>
  4fbb90:	e1a00003 	mov	r0, r3
  4fbb94:	ebfb4196 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fbb98:	e3500000 	cmp	r0, #0	; 0x0
  4fbb9c:	0a00000c 	beq	4fbbd4 <_ZN9EngineCar9AppendCarEP8TrainCarb+0x60>
  4fbba0:	e3550000 	cmp	r5, #0	; 0x0
  4fbba4:	e2840e17 	add	r0, r4, #368	; 0x170
  4fbba8:	e28d1004 	add	r1, sp, #4	; 0x4
  4fbbac:	159d3004 	ldrne	r3, [sp, #4]
  4fbbb0:	15d32144 	ldrbne	r2, [r3, #324]
  4fbbb4:	12222001 	eorne	r2, r2, #1	; 0x1
  4fbbb8:	15c32144 	strbne	r2, [r3, #324]
  4fbbbc:	eb00645c 	bl	514d34 <_ZNSt6vectorIP8TrainCar13GameAllocatorIS1_EE9push_backERKS1_>
  4fbbc0:	e1a01004 	mov	r1, r4
  4fbbc4:	e59d0004 	ldr	r0, [sp, #4]
  4fbbc8:	ebfff8d6 	bl	4f9f28 <_ZN8TrainCar17setMasterTrainCarEP9EngineCar>
  4fbbcc:	e28dd00c 	add	sp, sp, #12	; 0xc
  4fbbd0:	e8bd8030 	pop	{r4, r5, pc}
  4fbbd4:	e59d3004 	ldr	r3, [sp, #4]
  4fbbd8:	e1a00003 	mov	r0, r3
  4fbbdc:	e5933000 	ldr	r3, [r3]
  4fbbe0:	e1a0e00f 	mov	lr, pc
  4fbbe4:	e593f010 	ldr	pc, [r3, #16]
  4fbbe8:	eaffffec 	b	4fbba0 <_ZN9EngineCar9AppendCarEP8TrainCarb+0x2c>
