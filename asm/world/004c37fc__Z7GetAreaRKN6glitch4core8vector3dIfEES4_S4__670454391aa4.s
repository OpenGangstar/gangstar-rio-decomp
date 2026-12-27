/* _Z7GetAreaRKN6glitch4core8vector3dIfEES4_S4_
 * GetArea(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 744
 * Address: 0x004c37fc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetArea
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 744
 * Status: analysis listing
 */

004c37fc <_Z7GetAreaRKN6glitch4core8vector3dIfEES4_S4_>:
  4c37fc:	edd06a02 	flds	s13, [r0, #8]
  4c3800:	ed907a00 	flds	s14, [r0]
  4c3804:	edd24a02 	flds	s9, [r2, #8]
  4c3808:	edd15a00 	flds	s11, [r1]
  4c380c:	ee744ae6 	fsubs	s9, s9, s13
  4c3810:	ed905a01 	flds	s10, [r0, #4]
  4c3814:	edd13a02 	flds	s7, [r1, #8]
  4c3818:	ed923a00 	flds	s6, [r2]
  4c381c:	ed926a01 	flds	s12, [r2, #4]
  4c3820:	ed914a01 	flds	s8, [r1, #4]
  4c3824:	ee755ac7 	fsubs	s11, s11, s14
  4c3828:	ee657aa4 	fmuls	s15, s11, s9
  4c382c:	ee366a45 	fsubs	s12, s12, s10
  4c3830:	ee337a47 	fsubs	s14, s6, s14
  4c3834:	ee736ae6 	fsubs	s13, s7, s13
  4c3838:	ee567a87 	fmscs	s15, s13, s14
  4c383c:	ee666a86 	fmuls	s13, s13, s12
  4c3840:	ee345a45 	fsubs	s10, s8, s10
  4c3844:	ee556a24 	fmscs	s13, s10, s9
  4c3848:	ee257a07 	fmuls	s14, s10, s14
  4c384c:	ee677aa7 	fmuls	s15, s15, s15
  4c3850:	ee157a86 	fmscs	s14, s11, s12
  4c3854:	ee467aa6 	fmacs	s15, s13, s13
  4c3858:	ee477a07 	fmacs	s15, s14, s14
  4c385c:	eef17ae7 	fsqrts	s15, s15
  4c3860:	eeb67a00 	fconsts	s14, #96
  4c3864:	ee676a87 	fmuls	s13, s15, s14
  4c3868:	ee160a90 	fmrs	r0, s13
  4c386c:	e12fff1e 	bx	lr
