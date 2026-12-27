/* _ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE
 * TouchScreenBase::isRegionPressed(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4157
 * Address: 0x005306b4  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4157
 * Status: analysis listing
 */

005306b4 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE>:
  5306b4:	e590c1d4 	ldr	ip, [r0, #468]
  5306b8:	e35c0000 	cmp	ip, #0	; 0x0
  5306bc:	da000023 	ble	530750 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x9c>
  5306c0:	e3a03000 	mov	r3, #0	; 0x0
  5306c4:	edd16a00 	flds	s13, [r1]
  5306c8:	e1d020fc 	ldrsh	r2, [r0, #12]
  5306cc:	ee072a90 	fmsr	s15, r2
  5306d0:	eef87ae7 	fsitos	s15, s15
  5306d4:	e1d020be 	ldrh	r2, [r0, #14]
  5306d8:	e2833001 	add	r3, r3, #1	; 0x1
  5306dc:	e6bf2072 	sxth	r2, r2
  5306e0:	eef47ae6 	fcmpes	s15, s13
  5306e4:	eef1fa10 	fmstat
  5306e8:	ba000015 	blt	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  5306ec:	ee062a10 	fmsr	s12, r2
  5306f0:	eeb87ac6 	fsitos	s14, s12
  5306f4:	ed916a01 	flds	s12, [r1, #4]
  5306f8:	eeb47ac6 	fcmpes	s14, s12
  5306fc:	eef1fa10 	fmstat
  530700:	ba00000f 	blt	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  530704:	ed916a02 	flds	s12, [r1, #8]
  530708:	eef47ac6 	fcmpes	s15, s12
  53070c:	eef1fa10 	fmstat
  530710:	8a00000b 	bhi	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  530714:	edd17a03 	flds	s15, [r1, #12]
  530718:	eeb47ae7 	fcmpes	s14, s15
  53071c:	eef1fa10 	fmstat
  530720:	8a000007 	bhi	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  530724:	e5d02028 	ldrb	r2, [r0, #40]
  530728:	e3520000 	cmp	r2, #0	; 0x0
  53072c:	0a000004 	beq	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  530730:	e5d02034 	ldrb	r2, [r0, #52]
  530734:	e3520000 	cmp	r2, #0	; 0x0
  530738:	0a000001 	beq	530744 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x90>
  53073c:	e3a00001 	mov	r0, #1	; 0x1
  530740:	e12fff1e 	bx	lr
  530744:	e153000c 	cmp	r3, ip
  530748:	e2800038 	add	r0, r0, #56	; 0x38
  53074c:	1affffdd 	bne	5306c8 <_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE+0x14>
  530750:	e3a00000 	mov	r0, #0	; 0x0
  530754:	e12fff1e 	bx	lr
