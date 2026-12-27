/* _ZN9CarSounds18InterpolateLinearfEfffff
 * CarSounds::InterpolateLinearf(float, float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3204
 * Address: 0x00538e18  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3204
 * Status: analysis listing
 */

00538e18 <_ZN9CarSounds18InterpolateLinearfEfffff>:
  538e18:	eddd7a00 	flds	s15, [sp]
  538e1c:	ee071a10 	fmsr	s14, r1
  538e20:	ee062a10 	fmsr	s12, r2
  538e24:	ee766a47 	fsubs	s13, s12, s14
  538e28:	ed9d6a01 	flds	s12, [sp, #4]
  538e2c:	ee366a67 	fsubs	s12, s12, s15
  538e30:	eec66a26 	fdivs	s13, s12, s13
  538e34:	ee063a10 	fmsr	s12, r3
  538e38:	ee367a47 	fsubs	s14, s12, s14
  538e3c:	ee477a26 	fmacs	s15, s14, s13
  538e40:	ee170a90 	fmrs	r0, s15
  538e44:	e12fff1e 	bx	lr
