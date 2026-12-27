/* _ZN8CargoCarC2Eb
 * CargoCar::CargoCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3171
 * Address: 0x004fd270  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3171
 * Status: analysis listing
 */

004fd270 <_ZN8CargoCarC2Eb>:
  4fd270:	e92d4070 	push	{r4, r5, r6, lr}
  4fd274:	e59f4028 	ldr	r4, [pc, #40]	; 4fd2a4 <_ZN8CargoCarC2Eb+0x34>
  4fd278:	e1a05000 	mov	r5, r0
  4fd27c:	ebfff2bb 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd280:	e59f3020 	ldr	r3, [pc, #32]	; 4fd2a8 <_ZN8CargoCarC2Eb+0x38>
  4fd284:	e08f4004 	add	r4, pc, r4
  4fd288:	e1a00005 	mov	r0, r5
  4fd28c:	e7943003 	ldr	r3, [r4, r3]
  4fd290:	e2832e17 	add	r2, r3, #368	; 0x170
  4fd294:	e2833008 	add	r3, r3, #8	; 0x8
  4fd298:	e5852004 	str	r2, [r5, #4]
  4fd29c:	e5853000 	str	r3, [r5]
  4fd2a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd2a4:	00988220 	.word	0x00988220
  4fd2a8:	00003f70 	.word	0x00003f70
