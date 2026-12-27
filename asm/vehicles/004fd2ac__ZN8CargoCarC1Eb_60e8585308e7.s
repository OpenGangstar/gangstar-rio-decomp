/* _ZN8CargoCarC1Eb
 * CargoCar::CargoCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14169
 * Address: 0x004fd2ac  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14169
 * Status: analysis listing
 */

004fd2ac <_ZN8CargoCarC1Eb>:
  4fd2ac:	e92d4070 	push	{r4, r5, r6, lr}
  4fd2b0:	e59f4028 	ldr	r4, [pc, #40]	; 4fd2e0 <_ZN8CargoCarC1Eb+0x34>
  4fd2b4:	e1a05000 	mov	r5, r0
  4fd2b8:	ebfff2ac 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd2bc:	e59f3020 	ldr	r3, [pc, #32]	; 4fd2e4 <_ZN8CargoCarC1Eb+0x38>
  4fd2c0:	e08f4004 	add	r4, pc, r4
  4fd2c4:	e1a00005 	mov	r0, r5
  4fd2c8:	e7943003 	ldr	r3, [r4, r3]
  4fd2cc:	e2832e17 	add	r2, r3, #368	; 0x170
  4fd2d0:	e2833008 	add	r3, r3, #8	; 0x8
  4fd2d4:	e5852004 	str	r2, [r5, #4]
  4fd2d8:	e5853000 	str	r3, [r5]
  4fd2dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd2e0:	009881e4 	.word	0x009881e4
  4fd2e4:	00003f70 	.word	0x00003f70
