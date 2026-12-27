/* _ZN8TrainCar14setSoundVolumeEf
 * TrainCar::setSoundVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26245
 * Address: 0x004fad00  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26245
 * Status: analysis listing
 */

004fad00 <_ZN8TrainCar14setSoundVolumeEf>:
  4fad00:	eef76a00 	fconsts	s13, #112
  4fad04:	ee071a90 	fmsr	s15, r1
  4fad08:	ed9f7a07 	flds	s14, [pc, #28]
  4fad0c:	eef47ae6 	fcmpes	s15, s13
  4fad10:	eef1fa10 	fmstat
  4fad14:	eef47a47 	fcmps	s15, s14
  4fad18:	cef07a66 	fcpysgt	s15, s13
  4fad1c:	eef1fa10 	fmstat
  4fad20:	4ef07a47 	fcpysmi	s15, s14
  4fad24:	edc07a52 	fsts	s15, [r0, #328]
  4fad28:	e12fff1e 	bx	lr
  4fad2c:	00000000 	.word	0x00000000
