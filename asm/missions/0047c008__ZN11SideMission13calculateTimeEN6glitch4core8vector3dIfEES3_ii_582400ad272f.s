/* _ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii
 * SideMission::calculateTime(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10192
 * Address: 0x0047c008  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10192
 * Status: analysis listing
 */

0047c008 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>:
  47c008:	e92d4010 	push	{r4, lr}
  47c00c:	edd17a01 	flds	s15, [r1, #4]
  47c010:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  47c014:	ed907a01 	flds	s14, [r0, #4]
  47c018:	ee777a67 	fsubs	s15, s14, s15
  47c01c:	edd05a00 	flds	s11, [r0]
  47c020:	edd16a00 	flds	s13, [r1]
  47c024:	ed906a02 	flds	s12, [r0, #8]
  47c028:	ed917a02 	flds	s14, [r1, #8]
  47c02c:	ee092a90 	fmsr	s19, r2
  47c030:	ee093a10 	fmsr	s18, r3
  47c034:	eddf8a20 	flds	s17, [pc, #128]
  47c038:	ee677aa7 	fmuls	s15, s15, s15
  47c03c:	ee756ae6 	fsubs	s13, s11, s13
  47c040:	ee467aa6 	fmacs	s15, s13, s13
  47c044:	ee367a47 	fsubs	s14, s12, s14
  47c048:	ee477a07 	fmacs	s15, s14, s14
  47c04c:	eef17ae7 	fsqrts	s15, s15
  47c050:	ee878aa8 	fdivs	s16, s15, s17
  47c054:	ebfed49a 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47c058:	ebfed67d 	bl	431a54 <_ZN10GPSManager20getMissionPathLengthEv>
  47c05c:	ee070a10 	fmsr	s14, r0
  47c060:	eec77a28 	fdivs	s15, s14, s17
  47c064:	eeb87a04 	fconsts	s14, #132
  47c068:	eeb89ac9 	fsitos	s18, s18
  47c06c:	eef47ac8 	fcmpes	s15, s16
  47c070:	eef1fa10 	fmstat
  47c074:	cef06a67 	fcpysgt	s13, s15
  47c078:	dddf7a10 	fldsle	s15, [pc, #64]
  47c07c:	de686a27 	fmulsle	s13, s16, s15
  47c080:	eddf7a0f 	flds	s15, [pc, #60]
  47c084:	ee497a07 	fmacs	s15, s18, s14
  47c088:	ed9f7a0e 	flds	s14, [pc, #56]
  47c08c:	eef89ae9 	fsitos	s19, s19
  47c090:	ee277a87 	fmuls	s14, s15, s14
  47c094:	ee697aa6 	fmuls	s15, s19, s13
  47c098:	ee677a87 	fmuls	s15, s15, s14
  47c09c:	eefd7ae7 	ftosizs	s15, s15
  47c0a0:	ee173a90 	fmrs	r3, s15
  47c0a4:	e353002c 	cmp	r3, #44	; 0x2c
  47c0a8:	c3a00ffa 	movgt	r0, #1000	; 0x3e8
  47c0ac:	d30a0fc8 	movwle	r0, #45000	; 0xafc8
  47c0b0:	c0000390 	mulgt	r0, r0, r3
  47c0b4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  47c0b8:	e8bd8010 	pop	{r4, pc}
  47c0bc:	47c35000 	.word	0x47c35000
  47c0c0:	3fcccccd 	.word	0x3fcccccd
  47c0c4:	42c80000 	.word	0x42c80000
  47c0c8:	3c23d70a 	.word	0x3c23d70a
