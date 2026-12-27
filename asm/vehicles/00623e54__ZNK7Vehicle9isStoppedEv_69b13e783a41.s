/* _ZNK7Vehicle9isStoppedEv
 * Vehicle::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27460
 * Address: 0x00623e54  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 27460
 * Status: analysis listing
 */

00623e54 <_ZNK7Vehicle9isStoppedEv>:
  623e54:	eddf7a1d 	flds	s15, [pc, #116]
  623e58:	ed907a51 	flds	s14, [r0, #324]
  623e5c:	ee776a27 	fadds	s13, s14, s15
  623e60:	eef56ac0 	fcmpezs	s13
  623e64:	eef1fa10 	fmstat
  623e68:	ba000017 	blt	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623e6c:	ee377a67 	fsubs	s14, s14, s15
  623e70:	eeb57ac0 	fcmpezs	s14
  623e74:	eef1fa10 	fmstat
  623e78:	8a000013 	bhi	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623e7c:	ed907a52 	flds	s14, [r0, #328]
  623e80:	ee776a27 	fadds	s13, s14, s15
  623e84:	eef56ac0 	fcmpezs	s13
  623e88:	eef1fa10 	fmstat
  623e8c:	ba00000e 	blt	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623e90:	ee377a67 	fsubs	s14, s14, s15
  623e94:	eeb57ac0 	fcmpezs	s14
  623e98:	eef1fa10 	fmstat
  623e9c:	8a00000a 	bhi	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623ea0:	ed907a53 	flds	s14, [r0, #332]
  623ea4:	ee776a27 	fadds	s13, s14, s15
  623ea8:	eef56ac0 	fcmpezs	s13
  623eac:	eef1fa10 	fmstat
  623eb0:	ba000005 	blt	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623eb4:	ee777a67 	fsubs	s15, s14, s15
  623eb8:	eef57ac0 	fcmpezs	s15
  623ebc:	eef1fa10 	fmstat
  623ec0:	8a000001 	bhi	623ecc <_ZNK7Vehicle9isStoppedEv+0x78>
  623ec4:	e3a00001 	mov	r0, #1	; 0x1
  623ec8:	e12fff1e 	bx	lr
  623ecc:	ea0014e8 	b	629274 <_ZNK7Vehicle9isInWaterEv>
  623ed0:	358637bd 	.word	0x358637bd
