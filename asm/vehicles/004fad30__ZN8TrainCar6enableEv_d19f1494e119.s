/* _ZN8TrainCar6enableEv
 * TrainCar::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15058
 * Address: 0x004fad30  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15058
 * Status: analysis listing
 */

004fad30 <_ZN8TrainCar6enableEv>:
  4fad30:	e92d4010 	push	{r4, lr}
  4fad34:	e1a04000 	mov	r4, r0
  4fad38:	ebfb452d 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fad3c:	e3500000 	cmp	r0, #0	; 0x0
  4fad40:	18bd8010 	popne	{r4, pc}
  4fad44:	e1a00004 	mov	r0, r4
  4fad48:	ebfff007 	bl	4f6d6c <_ZN10GameObject6enableEv>
  4fad4c:	e1a00004 	mov	r0, r4
  4fad50:	e5943000 	ldr	r3, [r4]
  4fad54:	e1a0e00f 	mov	lr, pc
  4fad58:	e593f0c8 	ldr	pc, [r3, #200]
  4fad5c:	e8bd8010 	pop	{r4, pc}
