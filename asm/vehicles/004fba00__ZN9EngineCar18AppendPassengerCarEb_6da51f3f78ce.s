/* _ZN9EngineCar18AppendPassengerCarEb
 * EngineCar::AppendPassengerCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35138
 * Address: 0x004fba00  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35138
 * Status: analysis listing
 */

004fba00 <_ZN9EngineCar18AppendPassengerCarEb>:
  4fba00:	e59f3070 	ldr	r3, [pc, #112]	; 4fba78 <_ZN9EngineCar18AppendPassengerCarEb+0x78>
  4fba04:	e92d4070 	push	{r4, r5, r6, lr}
  4fba08:	e1a05000 	mov	r5, r0
  4fba0c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4fba10:	e79f0003 	ldr	r0, [pc, r3]
  4fba14:	e1a06001 	mov	r6, r1
  4fba18:	e3a01f56 	mov	r1, #344	; 0x158
  4fba1c:	eb0386a6 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4fba20:	e1a04000 	mov	r4, r0
  4fba24:	ebfb41f2 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fba28:	e3500000 	cmp	r0, #0	; 0x0
  4fba2c:	0a00000c 	beq	4fba64 <_ZN9EngineCar18AppendPassengerCarEb+0x64>
  4fba30:	e3560000 	cmp	r6, #0	; 0x0
  4fba34:	e28d1008 	add	r1, sp, #8	; 0x8
  4fba38:	e2850e17 	add	r0, r5, #368	; 0x170
  4fba3c:	15d43144 	ldrbne	r3, [r4, #324]
  4fba40:	12233001 	eorne	r3, r3, #1	; 0x1
  4fba44:	15c43144 	strbne	r3, [r4, #324]
  4fba48:	e5214004 	str	r4, [r1, #-4]!
  4fba4c:	eb0064b8 	bl	514d34 <_ZNSt6vectorIP8TrainCar13GameAllocatorIS1_EE9push_backERKS1_>
  4fba50:	e1a00004 	mov	r0, r4
  4fba54:	e1a01005 	mov	r1, r5
  4fba58:	ebfff932 	bl	4f9f28 <_ZN8TrainCar17setMasterTrainCarEP9EngineCar>
  4fba5c:	e28dd008 	add	sp, sp, #8	; 0x8
  4fba60:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fba64:	e5943000 	ldr	r3, [r4]
  4fba68:	e1a00004 	mov	r0, r4
  4fba6c:	e1a0e00f 	mov	lr, pc
  4fba70:	e593f010 	ldr	pc, [r3, #16]
  4fba74:	eaffffed 	b	4fba30 <_ZN9EngineCar18AppendPassengerCarEb+0x30>
  4fba78:	0098d094 	.word	0x0098d094
