/* _ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE
 * TouchScreenBase::getTouchIDInRegion(glitch::core::rect<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2833
 * Address: 0x005307f8  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2833
 * Status: analysis listing
 */

005307f8 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE>:
  5307f8:	e590c1d4 	ldr	ip, [r0, #468]
  5307fc:	e35c0000 	cmp	ip, #0	; 0x0
  530800:	da000022 	ble	530890 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x98>
  530804:	e1a03000 	mov	r3, r0
  530808:	e3a00000 	mov	r0, #0	; 0x0
  53080c:	edd16a00 	flds	s13, [r1]
  530810:	e1d320fc 	ldrsh	r2, [r3, #12]
  530814:	ee072a90 	fmsr	s15, r2
  530818:	eef87ae7 	fsitos	s15, s15
  53081c:	e1d320be 	ldrh	r2, [r3, #14]
  530820:	e6bf2072 	sxth	r2, r2
  530824:	eef47ae6 	fcmpes	s15, s13
  530828:	eef1fa10 	fmstat
  53082c:	ba000013 	blt	530880 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  530830:	ee062a10 	fmsr	s12, r2
  530834:	eeb87ac6 	fsitos	s14, s12
  530838:	ed916a01 	flds	s12, [r1, #4]
  53083c:	eeb47ac6 	fcmpes	s14, s12
  530840:	eef1fa10 	fmstat
  530844:	ba00000d 	blt	530880 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  530848:	ed916a02 	flds	s12, [r1, #8]
  53084c:	eef47ac6 	fcmpes	s15, s12
  530850:	eef1fa10 	fmstat
  530854:	8a000009 	bhi	530880 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  530858:	edd17a03 	flds	s15, [r1, #12]
  53085c:	eeb47ae7 	fcmpes	s14, s15
  530860:	eef1fa10 	fmstat
  530864:	8a000005 	bhi	530880 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  530868:	e5d32028 	ldrb	r2, [r3, #40]
  53086c:	e3520000 	cmp	r2, #0	; 0x0
  530870:	0a000002 	beq	530880 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x88>
  530874:	e5d32034 	ldrb	r2, [r3, #52]
  530878:	e3520000 	cmp	r2, #0	; 0x0
  53087c:	112fff1e 	bxne	lr
  530880:	e2800001 	add	r0, r0, #1	; 0x1
  530884:	e2833038 	add	r3, r3, #56	; 0x38
  530888:	e150000c 	cmp	r0, ip
  53088c:	1affffdf 	bne	530810 <_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE+0x18>
  530890:	e3e00000 	mvn	r0, #0	; 0x0
  530894:	e12fff1e 	bx	lr
