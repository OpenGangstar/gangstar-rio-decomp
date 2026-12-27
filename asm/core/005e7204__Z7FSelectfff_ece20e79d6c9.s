/* _Z7FSelectfff
 * FSelect(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34886
 * Address: 0x005e7204  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FSelect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34886
 * Status: analysis listing
 */

005e7204 <_Z7FSelectfff>:
  5e7204:	ee070a90 	fmsr	s15, r0
  5e7208:	eef57ac0 	fcmpezs	s15
  5e720c:	eef1fa10 	fmstat
  5e7210:	be072a90 	fmsrlt	s15, r2
  5e7214:	ae071a90 	fmsrge	s15, r1
  5e7218:	ee170a90 	fmrs	r0, s15
  5e721c:	e12fff1e 	bx	lr
