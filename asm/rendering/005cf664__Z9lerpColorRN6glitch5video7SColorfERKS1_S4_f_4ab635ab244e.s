/* _Z9lerpColorRN6glitch5video7SColorfERKS1_S4_f
 * lerpColor(glitch::video::SColorf&, glitch::video::SColorf const&, glitch::video::SColorf const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5679
 * Address: 0x005cf664  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5679
 * Status: analysis listing
 */

005cf664 <_Z9lerpColorRN6glitch5video7SColorfERKS1_S4_f>:
  5cf664:	ed917a03 	flds	s14, [r1, #12]
  5cf668:	edd26a03 	flds	s13, [r2, #12]
  5cf66c:	ee766ac7 	fsubs	s13, s13, s14
  5cf670:	ee073a90 	fmsr	s15, r3
  5cf674:	ee077aa6 	fmacs	s14, s15, s13
  5cf678:	ed807a03 	fsts	s14, [r0, #12]
  5cf67c:	ed917a00 	flds	s14, [r1]
  5cf680:	edd26a00 	flds	s13, [r2]
  5cf684:	ee766ac7 	fsubs	s13, s13, s14
  5cf688:	ee077aa6 	fmacs	s14, s15, s13
  5cf68c:	ed807a00 	fsts	s14, [r0]
  5cf690:	ed917a01 	flds	s14, [r1, #4]
  5cf694:	edd26a01 	flds	s13, [r2, #4]
  5cf698:	ee766ac7 	fsubs	s13, s13, s14
  5cf69c:	ee077aa6 	fmacs	s14, s15, s13
  5cf6a0:	ed807a01 	fsts	s14, [r0, #4]
  5cf6a4:	ed917a02 	flds	s14, [r1, #8]
  5cf6a8:	edd26a02 	flds	s13, [r2, #8]
  5cf6ac:	ee766ac7 	fsubs	s13, s13, s14
  5cf6b0:	ee077aa6 	fmacs	s14, s15, s13
  5cf6b4:	ed807a02 	fsts	s14, [r0, #8]
  5cf6b8:	e12fff1e 	bx	lr
