/* _ZN9EngineCar6enableEv
 * EngineCar::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16473
 * Address: 0x004fb2c0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16473
 * Status: analysis listing
 */

004fb2c0 <_ZN9EngineCar6enableEv>:
  4fb2c0:	e92d4010 	push	{r4, lr}
  4fb2c4:	e1a04000 	mov	r4, r0
  4fb2c8:	ebfffe98 	bl	4fad30 <_ZN8TrainCar6enableEv>
  4fb2cc:	e5943158 	ldr	r3, [r4, #344]
  4fb2d0:	e3530000 	cmp	r3, #0	; 0x0
  4fb2d4:	08bd8010 	popeq	{r4, pc}
  4fb2d8:	eb000f8b 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  4fb2dc:	e1a01004 	mov	r1, r4
  4fb2e0:	e8bd4010 	pop	{r4, lr}
  4fb2e4:	ea0012b5 	b	4ffdc0 <_ZN12TrainManager13registerTrainEP9EngineCar>
