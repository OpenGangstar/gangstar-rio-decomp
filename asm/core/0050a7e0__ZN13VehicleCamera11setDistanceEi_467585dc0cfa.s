/* _ZN13VehicleCamera11setDistanceEi
 * VehicleCamera::setDistance(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29881
 * Address: 0x0050a7e0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29881
 * Status: analysis listing
 */

0050a7e0 <_ZN13VehicleCamera11setDistanceEi>:
  50a7e0:	ee071a10 	fmsr	s14, r1
  50a7e4:	eef87ac7 	fsitos	s15, s14
  50a7e8:	e59f3008 	ldr	r3, [pc, #8]	; 50a7f8 <_ZN13VehicleCamera11setDistanceEi+0x18>
  50a7ec:	e79f3003 	ldr	r3, [pc, r3]
  50a7f0:	edc37a00 	fsts	s15, [r3]
  50a7f4:	e12fff1e 	bx	lr
  50a7f8:	0097b868 	.word	0x0097b868
