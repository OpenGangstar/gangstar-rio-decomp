/* _ZNK7Vehicle19_accelerateVelocityEffff
 * Vehicle::_accelerateVelocity(float, float, float, float) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17866
 * Address: 0x0062a7f0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 17866
 * Status: analysis listing
 */

0062a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>:
  62a7f0:	ee071a90 	fmsr	s15, r1
  62a7f4:	ee072a10 	fmsr	s14, r2
  62a7f8:	eef47ac7 	fcmpes	s15, s14
  62a7fc:	ee063a10 	fmsr	s12, r3
  62a800:	eddd6a00 	flds	s13, [sp]
  62a804:	eef1fa10 	fmstat
  62a808:	da000005 	ble	62a824 <_ZNK7Vehicle19_accelerateVelocityEffff+0x34>
  62a80c:	ee467a66 	fnmacs	s15, s12, s13
  62a810:	eef47ac7 	fcmpes	s15, s14
  62a814:	eef1fa10 	fmstat
  62a818:	4ef07a47 	fcpysmi	s15, s14
  62a81c:	ee170a90 	fmrs	r0, s15
  62a820:	e12fff1e 	bx	lr
  62a824:	5afffffc 	bpl	62a81c <_ZNK7Vehicle19_accelerateVelocityEffff+0x2c>
  62a828:	ee467a26 	fmacs	s15, s12, s13
  62a82c:	eef47ac7 	fcmpes	s15, s14
  62a830:	eef1fa10 	fmstat
  62a834:	cef07a47 	fcpysgt	s15, s14
  62a838:	eafffff7 	b	62a81c <_ZNK7Vehicle19_accelerateVelocityEffff+0x2c>
