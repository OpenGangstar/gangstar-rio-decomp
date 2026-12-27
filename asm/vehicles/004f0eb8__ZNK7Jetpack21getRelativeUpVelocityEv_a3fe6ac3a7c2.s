/* _ZNK7Jetpack21getRelativeUpVelocityEv
 * Jetpack::getRelativeUpVelocity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32519
 * Address: 0x004f0eb8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 32519
 * Status: analysis listing
 */

004f0eb8 <_ZNK7Jetpack21getRelativeUpVelocityEv>:
  4f0eb8:	e59032e0 	ldr	r3, [r0, #736]
  4f0ebc:	edd37a0c 	flds	s15, [r3, #48]
  4f0ec0:	eef57ac0 	fcmpezs	s15
  4f0ec4:	eef1fa10 	fmstat
  4f0ec8:	ca000006 	bgt	4f0ee8 <_ZNK7Jetpack21getRelativeUpVelocityEv+0x30>
  4f0ecc:	e59f302c 	ldr	r3, [pc, #44]	; 4f0f00 <_ZNK7Jetpack21getRelativeUpVelocityEv+0x48>
  4f0ed0:	e79f3003 	ldr	r3, [pc, r3]
  4f0ed4:	ed937a00 	flds	s14, [r3]
  4f0ed8:	eeb17a47 	fnegs	s14, s14
  4f0edc:	eec77a87 	fdivs	s15, s15, s14
  4f0ee0:	ee170a90 	fmrs	r0, s15
  4f0ee4:	e12fff1e 	bx	lr
  4f0ee8:	e59f3014 	ldr	r3, [pc, #20]	; 4f0f04 <_ZNK7Jetpack21getRelativeUpVelocityEv+0x4c>
  4f0eec:	e79f3003 	ldr	r3, [pc, r3]
  4f0ef0:	ed937a00 	flds	s14, [r3]
  4f0ef4:	eec77a87 	fdivs	s15, s15, s14
  4f0ef8:	ee170a90 	fmrs	r0, s15
  4f0efc:	e12fff1e 	bx	lr
  4f0f00:	00998c90 	.word	0x00998c90
  4f0f04:	00995a90 	.word	0x00995a90
