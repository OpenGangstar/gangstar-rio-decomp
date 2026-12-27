/* _ZN12ExplosiveCar6enableEv
 * ExplosiveCar::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9887
 * Address: 0x004fe14c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9887
 * Status: analysis listing
 */

004fe14c <_ZN12ExplosiveCar6enableEv>:
  4fe14c:	e92d4070 	push	{r4, r5, r6, lr}
  4fe150:	e1a04000 	mov	r4, r0
  4fe154:	ebfb3826 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fe158:	e2505000 	subs	r5, r0, #0	; 0x0
  4fe15c:	1a000006 	bne	4fe17c <_ZN12ExplosiveCar6enableEv+0x30>
  4fe160:	e1a00004 	mov	r0, r4
  4fe164:	ebfff2f1 	bl	4fad30 <_ZN8TrainCar6enableEv>
  4fe168:	e1a01005 	mov	r1, r5
  4fe16c:	e5943000 	ldr	r3, [r4]
  4fe170:	e1a00004 	mov	r0, r4
  4fe174:	e1a0e00f 	mov	lr, pc
  4fe178:	e593f0f0 	ldr	pc, [r3, #240]
  4fe17c:	e1a00004 	mov	r0, r4
  4fe180:	e5943000 	ldr	r3, [r4]
  4fe184:	e3a01000 	mov	r1, #0	; 0x0
  4fe188:	e1a0e00f 	mov	lr, pc
  4fe18c:	e593f13c 	ldr	pc, [r3, #316]
  4fe190:	e8bd8070 	pop	{r4, r5, r6, pc}
