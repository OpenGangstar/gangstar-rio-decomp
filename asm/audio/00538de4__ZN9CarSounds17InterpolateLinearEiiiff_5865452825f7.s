/* _ZN9CarSounds17InterpolateLinearEiiiff
 * CarSounds::InterpolateLinear(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15531
 * Address: 0x00538de4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15531
 * Status: analysis listing
 */

00538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>:
  538de4:	eddd7a00 	flds	s15, [sp]
  538de8:	ed9d6a01 	flds	s12, [sp, #4]
  538dec:	ee366a67 	fsubs	s12, s12, s15
  538df0:	e0612002 	rsb	r2, r1, r2
  538df4:	ee072a10 	fmsr	s14, r2
  538df8:	e0611003 	rsb	r1, r1, r3
  538dfc:	ee061a90 	fmsr	s13, r1
  538e00:	eeb87ac7 	fsitos	s14, s14
  538e04:	ee867a07 	fdivs	s14, s12, s14
  538e08:	eef86ae6 	fsitos	s13, s13
  538e0c:	ee467a87 	fmacs	s15, s13, s14
  538e10:	ee170a90 	fmrs	r0, s15
  538e14:	e12fff1e 	bx	lr
