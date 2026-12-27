/* _ZN8TrainCar7disableEv
 * TrainCar::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24454
 * Address: 0x004fad60  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24454
 * Status: analysis listing
 */

004fad60 <_ZN8TrainCar7disableEv>:
  4fad60:	e92d4010 	push	{r4, lr}
  4fad64:	e1a04000 	mov	r4, r0
  4fad68:	ebfb4521 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4fad6c:	e3500000 	cmp	r0, #0	; 0x0
  4fad70:	08bd8010 	popeq	{r4, pc}
  4fad74:	e59430b4 	ldr	r3, [r4, #180]
  4fad78:	e3130801 	tst	r3, #65536	; 0x10000
  4fad7c:	1a00000a 	bne	4fadac <_ZN8TrainCar7disableEv+0x4c>
  4fad80:	e5943000 	ldr	r3, [r4]
  4fad84:	e1a00004 	mov	r0, r4
  4fad88:	e1a0e00f 	mov	lr, pc
  4fad8c:	e593f0c4 	ldr	pc, [r3, #196]
  4fad90:	e1a00004 	mov	r0, r4
  4fad94:	ebfff012 	bl	4f6de4 <_ZN10GameObject7disableEv>
  4fad98:	e1a00004 	mov	r0, r4
  4fad9c:	e5943000 	ldr	r3, [r4]
  4fada0:	e1a0e00f 	mov	lr, pc
  4fada4:	e593f0cc 	ldr	pc, [r3, #204]
  4fada8:	e8bd8010 	pop	{r4, pc}
  4fadac:	e3a01000 	mov	r1, #0	; 0x0
  4fadb0:	e3a02001 	mov	r2, #1	; 0x1
  4fadb4:	e5943000 	ldr	r3, [r4]
  4fadb8:	e1a00004 	mov	r0, r4
  4fadbc:	e1a0e00f 	mov	lr, pc
  4fadc0:	e593f144 	ldr	pc, [r3, #324]
  4fadc4:	ebfa5795 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4fadc8:	eb0168a7 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4fadcc:	eaffffeb 	b	4fad80 <_ZN8TrainCar7disableEv+0x20>
