/* _ZN9CarSounds15FilterRPMValuesEi
 * CarSounds::FilterRPMValues(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8240
 * Address: 0x0053816c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8240
 * Status: analysis listing
 */

0053816c <_ZN9CarSounds15FilterRPMValuesEi>:
  53816c:	edd07a21 	flds	s15, [r0, #132]
  538170:	ed907a23 	flds	s14, [r0, #140]
  538174:	ee677a27 	fmuls	s15, s14, s15
  538178:	ee061a10 	fmsr	s12, r1
  53817c:	ed907a22 	flds	s14, [r0, #136]
  538180:	eef86ac6 	fsitos	s13, s12
  538184:	ee567a87 	fmscs	s15, s13, s14
  538188:	edc07a21 	fsts	s15, [r0, #132]
  53818c:	eefd7ae7 	ftosizs	s15, s15
  538190:	ee170a90 	fmrs	r0, s15
  538194:	e12fff1e 	bx	lr
