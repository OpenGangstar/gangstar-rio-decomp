/* _ZN9Character14calculateScaleEf
 * Character::calculateScale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25538
 * Address: 0x0057ab50  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25538
 * Status: analysis listing
 */

0057ab50 <_ZN9Character14calculateScaleEf>:
  57ab50:	eddf7a0d 	flds	s15, [pc, #52]
  57ab54:	ee071a10 	fmsr	s14, r1
  57ab58:	eeb47ae7 	fcmpes	s14, s15
  57ab5c:	eef1fa10 	fmstat
  57ab60:	ce777a67 	fsubsgt	s15, s14, s15
  57ab64:	cddf6a09 	fldsgt	s13, [pc, #36]
  57ab68:	dec76a27 	fdivsle	s13, s14, s15
  57ab6c:	dd9f7a08 	fldsle	s14, [pc, #32]
  57ab70:	ce877aa6 	fdivsgt	s14, s15, s13
  57ab74:	def57a00 	fconstsle	s15, #80
  57ab78:	cef67a00 	fconstsgt	s15, #96
  57ab7c:	de467a87 	fmacsle	s15, s13, s14
  57ab80:	ce477a27 	fmacsgt	s15, s14, s15
  57ab84:	ee170a90 	fmrs	r0, s15
  57ab88:	e12fff1e 	bx	lr
  57ab8c:	3eb33334 	.word	0x3eb33334
  57ab90:	3f266666 	.word	0x3f266666
  57ab94:	3fc00001 	.word	0x3fc00001
