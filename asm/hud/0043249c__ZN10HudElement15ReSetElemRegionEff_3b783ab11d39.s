/* _ZN10HudElement15ReSetElemRegionEff
 * HudElement::ReSetElemRegion(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25140
 * Address: 0x0043249c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25140
 * Status: analysis listing
 */

0043249c <_ZN10HudElement15ReSetElemRegionEff>:
  43249c:	ee071a10 	fmsr	s14, r1
  4324a0:	edd06a16 	flds	s13, [r0, #88]
  4324a4:	ee072a90 	fmsr	s15, r2
  4324a8:	ee265a87 	fmuls	s10, s13, s14
  4324ac:	ed906a18 	flds	s12, [r0, #96]
  4324b0:	edd06a17 	flds	s13, [r0, #92]
  4324b4:	edd05a19 	flds	s11, [r0, #100]
  4324b8:	ee266a07 	fmuls	s12, s12, s14
  4324bc:	ed805a16 	fsts	s10, [r0, #88]
  4324c0:	ee257aa7 	fmuls	s14, s11, s15
  4324c4:	ed806a18 	fsts	s12, [r0, #96]
  4324c8:	ee667aa7 	fmuls	s15, s13, s15
  4324cc:	ed807a19 	fsts	s14, [r0, #100]
  4324d0:	edc07a17 	fsts	s15, [r0, #92]
  4324d4:	e12fff1e 	bx	lr
