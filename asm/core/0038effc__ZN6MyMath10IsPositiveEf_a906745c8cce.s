/* _ZN6MyMath10IsPositiveEf
 * MyMath::IsPositive(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16304
 * Address: 0x0038effc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16304
 * Status: analysis listing
 */

0038effc <_ZN6MyMath10IsPositiveEf>:
  38effc:	ee070a90 	fmsr	s15, r0
  38f000:	eef57ac0 	fcmpezs	s15
  38f004:	eef1fa10 	fmstat
  38f008:	d3a00000 	movle	r0, #0	; 0x0
  38f00c:	c3a00001 	movgt	r0, #1	; 0x1
  38f010:	e12fff1e 	bx	lr
