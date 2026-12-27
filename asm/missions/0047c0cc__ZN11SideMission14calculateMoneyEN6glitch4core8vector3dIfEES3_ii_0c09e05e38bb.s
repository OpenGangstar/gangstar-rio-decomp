/* _ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii
 * SideMission::calculateMoney(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6471
 * Address: 0x0047c0cc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6471
 * Status: analysis listing
 */

0047c0cc <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>:
  47c0cc:	ed907a01 	flds	s14, [r0, #4]
  47c0d0:	edd17a01 	flds	s15, [r1, #4]
  47c0d4:	ee777a67 	fsubs	s15, s14, s15
  47c0d8:	edd05a00 	flds	s11, [r0]
  47c0dc:	edd16a00 	flds	s13, [r1]
  47c0e0:	ed906a02 	flds	s12, [r0, #8]
  47c0e4:	ed917a02 	flds	s14, [r1, #8]
  47c0e8:	ee677aa7 	fmuls	s15, s15, s15
  47c0ec:	ee756ae6 	fsubs	s13, s11, s13
  47c0f0:	ee467aa6 	fmacs	s15, s13, s13
  47c0f4:	ee062a90 	fmsr	s13, r2
  47c0f8:	ee367a47 	fsubs	s14, s12, s14
  47c0fc:	ee477a07 	fmacs	s15, s14, s14
  47c100:	ed9f7a08 	flds	s14, [pc, #32]
  47c104:	eef17ae7 	fsqrts	s15, s15
  47c108:	eec77a87 	fdivs	s15, s15, s14
  47c10c:	eeb87ae6 	fsitos	s14, s13
  47c110:	ee063a90 	fmsr	s13, r3
  47c114:	ee277a27 	fmuls	s14, s14, s15
  47c118:	eef87ae6 	fsitos	s15, s13
  47c11c:	ee676a27 	fmuls	s13, s14, s15
  47c120:	ee160a90 	fmrs	r0, s13
  47c124:	e12fff1e 	bx	lr
  47c128:	47c35000 	.word	0x47c35000
