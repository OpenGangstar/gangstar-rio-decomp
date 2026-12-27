/* _ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE
 * TouchScreenBase::getTouchIDInitiatedInRegion(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35724
 * Address: 0x00530758  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35724
 * Status: analysis listing
 */

00530758 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE>:
  530758:	e590c1d4 	ldr	ip, [r0, #468]
  53075c:	e35c0000 	cmp	ip, #0	; 0x0
  530760:	da000022 	ble	5307f0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x98>
  530764:	e1a03000 	mov	r3, r0
  530768:	e3a00000 	mov	r0, #0	; 0x0
  53076c:	edd16a00 	flds	s13, [r1]
  530770:	e1d320f8 	ldrsh	r2, [r3, #8]
  530774:	ee072a90 	fmsr	s15, r2
  530778:	eef87ae7 	fsitos	s15, s15
  53077c:	e1d320ba 	ldrh	r2, [r3, #10]
  530780:	e6bf2072 	sxth	r2, r2
  530784:	eef47ae6 	fcmpes	s15, s13
  530788:	eef1fa10 	fmstat
  53078c:	ba000013 	blt	5307e0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  530790:	ee062a10 	fmsr	s12, r2
  530794:	eeb87ac6 	fsitos	s14, s12
  530798:	ed916a01 	flds	s12, [r1, #4]
  53079c:	eeb47ac6 	fcmpes	s14, s12
  5307a0:	eef1fa10 	fmstat
  5307a4:	ba00000d 	blt	5307e0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  5307a8:	ed916a02 	flds	s12, [r1, #8]
  5307ac:	eef47ac6 	fcmpes	s15, s12
  5307b0:	eef1fa10 	fmstat
  5307b4:	8a000009 	bhi	5307e0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  5307b8:	edd17a03 	flds	s15, [r1, #12]
  5307bc:	eeb47ae7 	fcmpes	s14, s15
  5307c0:	eef1fa10 	fmstat
  5307c4:	8a000005 	bhi	5307e0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  5307c8:	e5d32028 	ldrb	r2, [r3, #40]
  5307cc:	e3520000 	cmp	r2, #0	; 0x0
  5307d0:	0a000002 	beq	5307e0 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x88>
  5307d4:	e5d32034 	ldrb	r2, [r3, #52]
  5307d8:	e3520000 	cmp	r2, #0	; 0x0
  5307dc:	112fff1e 	bxne	lr
  5307e0:	e2800001 	add	r0, r0, #1	; 0x1
  5307e4:	e2833038 	add	r3, r3, #56	; 0x38
  5307e8:	e150000c 	cmp	r0, ip
  5307ec:	1affffdf 	bne	530770 <_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE+0x18>
  5307f0:	e3e00000 	mvn	r0, #0	; 0x0
  5307f4:	e12fff1e 	bx	lr
