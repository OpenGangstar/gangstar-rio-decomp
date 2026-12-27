/* _ZN9FPSCamera6scrollEff
 * FPSCamera::scroll(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3993
 * Address: 0x00507d28  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3993
 * Status: analysis listing
 */

00507d28 <_ZN9FPSCamera6scrollEff>:
  507d28:	ee061a90 	fmsr	s13, r1
  507d2c:	eebd7ae6 	ftosizs	s14, s13
  507d30:	ee062a90 	fmsr	s13, r2
  507d34:	eefd7ae6 	ftosizs	s15, s13
  507d38:	ed807a17 	fsts	s14, [r0, #92]
  507d3c:	edc07a18 	fsts	s15, [r0, #96]
  507d40:	e12fff1e 	bx	lr
