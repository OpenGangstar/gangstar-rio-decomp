/* _ZN9CarSounds29UpdateOnOffCrossFadeParameterEP18CSUpdateParameters
 * CarSounds::UpdateOnOffCrossFadeParameter(CSUpdateParameters*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32714
 * Address: 0x0053a104  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32714
 * Status: analysis listing
 */

0053a104 <_ZN9CarSounds29UpdateOnOffCrossFadeParameterEP18CSUpdateParameters>:
  53a104:	e5d03724 	ldrb	r3, [r0, #1828]
  53a108:	e5912020 	ldr	r2, [r1, #32]
  53a10c:	e3530000 	cmp	r3, #0	; 0x0
  53a110:	e5802054 	str	r2, [r0, #84]
  53a114:	012fff1e 	bxeq	lr
  53a118:	edd05a12 	flds	s11, [r0, #72]
  53a11c:	ed906a13 	flds	s12, [r0, #76]
  53a120:	eef85ae5 	fsitos	s11, s11
  53a124:	edd06a1a 	flds	s13, [r0, #104]
  53a128:	ed907a1b 	flds	s14, [r0, #108]
  53a12c:	edd07a19 	flds	s15, [r0, #100]
  53a130:	eeb86ac6 	fsitos	s12, s12
  53a134:	ee356ac6 	fsubs	s12, s11, s12
  53a138:	eec66a26 	fdivs	s13, s12, s13
  53a13c:	ee367a87 	fadds	s14, s13, s14
  53a140:	ee277a27 	fmuls	s14, s14, s15
  53a144:	eef67a00 	fconsts	s15, #96
  53a148:	ed807a1b 	fsts	s14, [r0, #108]
  53a14c:	ee777a27 	fadds	s15, s14, s15
  53a150:	eef57ac0 	fcmpezs	s15
  53a154:	edc07a17 	fsts	s15, [r0, #92]
  53a158:	eef1fa10 	fmstat
  53a15c:	4a000004 	bmi	53a174 <_ZN9CarSounds29UpdateOnOffCrossFadeParameterEP18CSUpdateParameters+0x70>
  53a160:	eeb77a00 	fconsts	s14, #112
  53a164:	eef47ac7 	fcmpes	s15, s14
  53a168:	eef1fa10 	fmstat
  53a16c:	cd807a17 	fstsgt	s14, [r0, #92]
  53a170:	e12fff1e 	bx	lr
  53a174:	eddf7a01 	flds	s15, [pc, #4]
  53a178:	edc07a17 	fsts	s15, [r0, #92]
  53a17c:	e12fff1e 	bx	lr
  53a180:	00000000 	.word	0x00000000
