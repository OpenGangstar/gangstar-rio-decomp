/* _ZN6MyMath7GetSignEf
 * MyMath::GetSign(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25782
 * Address: 0x0038f034  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25782
 * Status: analysis listing
 */

0038f034 <_ZN6MyMath7GetSignEf>:
  38f034:	ee070a90 	fmsr	s15, r0
  38f038:	eeb77a00 	fconsts	s14, #112
  38f03c:	eef57ac0 	fcmpezs	s15
  38f040:	eeff7a00 	fconsts	s15, #240
  38f044:	eef1fa10 	fmstat
  38f048:	de170a90 	fmrsle	r0, s15
  38f04c:	ce170a10 	fmrsgt	r0, s14
  38f050:	e12fff1e 	bx	lr
