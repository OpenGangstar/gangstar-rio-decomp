/* _ZN9EngineCar14getTrainLengthEv
 * EngineCar::getTrainLength()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8684
 * Address: 0x004fcd94  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8684
 * Status: analysis listing
 */

004fcd94 <_ZN9EngineCar14getTrainLengthEv>:
  4fcd94:	eddf6a0b 	flds	s13, [pc, #44]
  4fcd98:	edd07a46 	flds	s15, [r0, #280]
  4fcd9c:	e5901174 	ldr	r1, [r0, #372]
  4fcda0:	e5903170 	ldr	r3, [r0, #368]
  4fcda4:	ea000003 	b	4fcdb8 <_ZN9EngineCar14getTrainLengthEv+0x24>
  4fcda8:	e4932004 	ldr	r2, [r3], #4
  4fcdac:	ed927a46 	flds	s14, [r2, #280]
  4fcdb0:	ee377a26 	fadds	s14, s14, s13
  4fcdb4:	ee777a87 	fadds	s15, s15, s14
  4fcdb8:	e1530001 	cmp	r3, r1
  4fcdbc:	1afffff9 	bne	4fcda8 <_ZN9EngineCar14getTrainLengthEv+0x14>
  4fcdc0:	ee170a90 	fmrs	r0, s15
  4fcdc4:	e12fff1e 	bx	lr
  4fcdc8:	42700000 	.word	0x42700000
