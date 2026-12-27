/* _ZN6MyMath8SameSignEff
 * MyMath::SameSign(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24012
 * Address: 0x0038f014  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24012
 * Status: analysis listing
 */

0038f014 <_ZN6MyMath8SameSignEff>:
  38f014:	ee060a90 	fmsr	s13, r0
  38f018:	ee071a10 	fmsr	s14, r1
  38f01c:	ee667a87 	fmuls	s15, s13, s14
  38f020:	eef57ac0 	fcmpezs	s15
  38f024:	eef1fa10 	fmstat
  38f028:	d3a00000 	movle	r0, #0	; 0x0
  38f02c:	c3a00001 	movgt	r0, #1	; 0x1
  38f030:	e12fff1e 	bx	lr
