/* _ZN8TrainCar5cleanEv
 * TrainCar::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29083
 * Address: 0x004fadd0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29083
 * Status: analysis listing
 */

004fadd0 <_ZN8TrainCar5cleanEv>:
  4fadd0:	e92d4010 	push	{r4, lr}
  4fadd4:	e1a04000 	mov	r4, r0
  4fadd8:	ebfffc56 	bl	4f9f38 <_ZN8TrainCar19resetMasterTrainCarEv>
  4faddc:	e1a00004 	mov	r0, r4
  4fade0:	e5943000 	ldr	r3, [r4]
  4fade4:	e1a0e00f 	mov	lr, pc
  4fade8:	e593f100 	ldr	pc, [r3, #256]
  4fadec:	e59f3014 	ldr	r3, [pc, #20]	; 4fae08 <_ZN8TrainCar5cleanEv+0x38>
  4fadf0:	e28410b0 	add	r1, r4, #176	; 0xb0
  4fadf4:	e3a02001 	mov	r2, #1	; 0x1
  4fadf8:	e79f3003 	ldr	r3, [pc, r3]
  4fadfc:	e5930000 	ldr	r0, [r3]
  4fae00:	e8bd4010 	pop	{r4, lr}
  4fae04:	eafb527d 	b	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4fae08:	0098bfd8 	.word	0x0098bfd8
