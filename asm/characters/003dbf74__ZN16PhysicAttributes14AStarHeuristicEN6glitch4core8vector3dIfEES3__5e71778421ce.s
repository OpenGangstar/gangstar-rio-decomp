/* _ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_
 * PhysicAttributes::AStarHeuristic(glitch::core::vector3d<float>, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15389
 * Address: 0x003dbf74  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 15389
 * Status: analysis listing
 */

003dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>:
  3dbf74:	edd27a01 	flds	s15, [r2, #4]
  3dbf78:	edd16a01 	flds	s13, [r1, #4]
  3dbf7c:	ed917a00 	flds	s14, [r1]
  3dbf80:	ee766ae7 	fsubs	s13, s13, s15
  3dbf84:	edd27a00 	flds	s15, [r2]
  3dbf88:	ee377a67 	fsubs	s14, s14, s15
  3dbf8c:	eef06ae6 	fabss	s13, s13
  3dbf90:	eeb07ac7 	fabss	s14, s14
  3dbf94:	eeb47ae6 	fcmpes	s14, s13
  3dbf98:	eef1fa10 	fmstat
  3dbf9c:	ce777a66 	fsubsgt	s15, s14, s13
  3dbfa0:	cd9f7a04 	fldsgt	s14, [pc, #16]
  3dbfa4:	de767ac7 	fsubsle	s15, s13, s14
  3dbfa8:	dddf6a02 	fldsle	s13, [pc, #8]
  3dbfac:	ee477a26 	fmacs	s15, s14, s13
  3dbfb0:	ee170a90 	fmrs	r0, s15
  3dbfb4:	e12fff1e 	bx	lr
  3dbfb8:	3fb33333 	.word	0x3fb33333
