/* _ZN12TrainManager15createAllTrainsEv
 * TrainManager::createAllTrains()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28512
 * Address: 0x004ffa90  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28512
 * Status: analysis listing
 */

004ffa90 <_ZN12TrainManager15createAllTrainsEv>:
  4ffa90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ffa94:	e1a05000 	mov	r5, r0
  4ffa98:	eb000030 	bl	4ffb60 <_ZN12TrainManager16destroyAllTrainsEv>
  4ffa9c:	e5952004 	ldr	r2, [r5, #4]
  4ffaa0:	e5953000 	ldr	r3, [r5]
  4ffaa4:	e0633002 	rsb	r3, r3, r2
  4ffaa8:	e1b03123 	lsrs	r3, r3, #2
  4ffaac:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ffab0:	e59f30a4 	ldr	r3, [pc, #164]	; 4ffb5c <_ZN12TrainManager15createAllTrainsEv+0xcc>
  4ffab4:	e3a07000 	mov	r7, #0	; 0x0
  4ffab8:	e1a06007 	mov	r6, r7
  4ffabc:	e1a0a007 	mov	sl, r7
  4ffac0:	e79f8003 	ldr	r8, [pc, r3]
  4ffac4:	e3a010d6 	mov	r1, #214	; 0xd6
  4ffac8:	e1a00008 	mov	r0, r8
  4ffacc:	eb03767a 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4ffad0:	e2866001 	add	r6, r6, #1	; 0x1
  4ffad4:	e1a01000 	mov	r1, r0
  4ffad8:	e1a04000 	mov	r4, r0
  4ffadc:	ebffe911 	bl	4f9f28 <_ZN8TrainCar17setMasterTrainCarEP9EngineCar>
  4ffae0:	e5953000 	ldr	r3, [r5]
  4ffae4:	e1a00004 	mov	r0, r4
  4ffae8:	e7931107 	ldr	r1, [r3, r7, lsl #2]
  4ffaec:	e1a07006 	mov	r7, r6
  4ffaf0:	ebffef85 	bl	4fb90c <_ZN9EngineCar7SetPathEP4Path>
  4ffaf4:	e3001000 	movw	r1, #0	; 0x0
  4ffaf8:	e34411a0 	movt	r1, #16800	; 0x41a0
  4ffafc:	e1a00004 	mov	r0, r4
  4ffb00:	ebffee95 	bl	4fb55c <_ZN9EngineCar8SetSpeedEf>
  4ffb04:	e5943000 	ldr	r3, [r4]
  4ffb08:	e1a00004 	mov	r0, r4
  4ffb0c:	e1a0e00f 	mov	lr, pc
  4ffb10:	e593f010 	ldr	pc, [r3, #16]
  4ffb14:	e1a00004 	mov	r0, r4
  4ffb18:	e3a01000 	mov	r1, #0	; 0x0
  4ffb1c:	ebffeff5 	bl	4fbaf8 <_ZN9EngineCar18AppendExplosiveCarEb>
  4ffb20:	e1a00004 	mov	r0, r4
  4ffb24:	e3a01000 	mov	r1, #0	; 0x0
  4ffb28:	ebffeff2 	bl	4fbaf8 <_ZN9EngineCar18AppendExplosiveCarEb>
  4ffb2c:	e1a00004 	mov	r0, r4
  4ffb30:	e3a01001 	mov	r1, #1	; 0x1
  4ffb34:	ebffef92 	bl	4fb984 <_ZN9EngineCar15AppendEngineCarEb>
  4ffb38:	e1a00004 	mov	r0, r4
  4ffb3c:	ebfff02a 	bl	4fbbec <_ZN9EngineCar13resetPositionEv>
  4ffb40:	e5952004 	ldr	r2, [r5, #4]
  4ffb44:	e5953000 	ldr	r3, [r5]
  4ffb48:	e585a028 	str	sl, [r5, #40]
  4ffb4c:	e0633002 	rsb	r3, r3, r2
  4ffb50:	e1560143 	cmp	r6, r3, asr #2
  4ffb54:	3affffda 	bcc	4ffac4 <_ZN12TrainManager15createAllTrainsEv+0x34>
  4ffb58:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ffb5c:	00988fe4 	.word	0x00988fe4
