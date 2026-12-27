/* _ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi
 * LightZoneInfo::getTimedValues(long long, glitch::video::SColor&, glitch::core::vector4d<float>&, ZonePostEffectsParam&, SpecValues&, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5252
 * Address: 0x0050f74c  Size: 0x810
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5252
 * Status: analysis listing
 */

0050f74c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi>:
  50f74c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50f750:	ed2d8b02 	vstmdb	sp!, {d8}
  50f754:	e24dd094 	sub	sp, sp, #148	; 0x94
  50f758:	eddd8a34 	flds	s17, [sp, #208]
  50f75c:	e59fc404 	ldr	ip, [pc, #1028]	; 50fb68 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x41c>
  50f760:	e1a07000 	mov	r7, r0
  50f764:	e1cd21f0 	strd	r2, [sp, #16]
  50f768:	e590a018 	ldr	sl, [r0, #24]
  50f76c:	e08fc00c 	add	ip, pc, ip
  50f770:	e590301c 	ldr	r3, [r0, #28]
  50f774:	e59d80c4 	ldr	r8, [sp, #196]
  50f778:	e06a3003 	rsb	r3, sl, r3
  50f77c:	e59d40c8 	ldr	r4, [sp, #200]
  50f780:	e59d20d4 	ldr	r2, [sp, #212]
  50f784:	e1a031c3 	asr	r3, r3, #3
  50f788:	e083b183 	add	fp, r3, r3, lsl #3
  50f78c:	e083b08b 	add	fp, r3, fp, lsl #1
  50f790:	e06bb48b 	rsb	fp, fp, fp, lsl #9
  50f794:	e08bb90b 	add	fp, fp, fp, lsl #18
  50f798:	e26bb000 	rsb	fp, fp, #0	; 0x0
  50f79c:	e35b0000 	cmp	fp, #0	; 0x0
  50f7a0:	1a000018 	bne	50f808 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0xbc>
  50f7a4:	eef76a00 	fconsts	s13, #112
  50f7a8:	e59d00c0 	ldr	r0, [sp, #192]
  50f7ac:	ed9f7ae9 	flds	s14, [pc, #932]
  50f7b0:	eddf7ae9 	flds	s15, [pc, #932]
  50f7b4:	e3e03000 	mvn	r3, #0	; 0x0
  50f7b8:	e5803000 	str	r3, [r0]
  50f7bc:	eeb66a00 	fconsts	s12, #96
  50f7c0:	edc86a02 	fsts	s13, [r8, #8]
  50f7c4:	edc86a00 	fsts	s13, [r8]
  50f7c8:	edc86a01 	fsts	s13, [r8, #4]
  50f7cc:	eddf6ae3 	flds	s13, [pc, #908]
  50f7d0:	edc47a09 	fsts	s15, [r4, #36]
  50f7d4:	edc46a04 	fsts	s13, [r4, #16]
  50f7d8:	ed847a03 	fsts	s14, [r4, #12]
  50f7dc:	eddf6ae0 	flds	s13, [pc, #896]
  50f7e0:	ed847a01 	fsts	s14, [r4, #4]
  50f7e4:	edc46a05 	fsts	s13, [r4, #20]
  50f7e8:	ed847a02 	fsts	s14, [r4, #8]
  50f7ec:	edc47a07 	fsts	s15, [r4, #28]
  50f7f0:	edc47a08 	fsts	s15, [r4, #32]
  50f7f4:	ed846a06 	fsts	s12, [r4, #24]
  50f7f8:	ed846a00 	fsts	s12, [r4]
  50f7fc:	e28dd094 	add	sp, sp, #148	; 0x94
  50f800:	ecbd8b02 	vldmia	sp!, {d8}
  50f804:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50f808:	e35b0001 	cmp	fp, #1	; 0x1
  50f80c:	0a00003b 	beq	50f900 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x1b4>
  50f810:	e3720001 	cmn	r2, #1	; 0x1
  50f814:	0a00006a 	beq	50f9c4 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x278>
  50f818:	e3a050d8 	mov	r5, #216	; 0xd8
  50f81c:	ee183a90 	fmrs	r3, s17
  50f820:	e28d0078 	add	r0, sp, #120	; 0x78
  50f824:	e0050295 	mul	r5, r5, r2
  50f828:	e08aa005 	add	sl, sl, r5
  50f82c:	e59a2020 	ldr	r2, [sl, #32]
  50f830:	e59da0c0 	ldr	sl, [sp, #192]
  50f834:	e58a2000 	str	r2, [sl]
  50f838:	e5972018 	ldr	r2, [r7, #24]
  50f83c:	e0822005 	add	r2, r2, r5
  50f840:	edd27a09 	flds	s15, [r2, #36]
  50f844:	edc87a00 	fsts	s15, [r8]
  50f848:	edd27a0a 	flds	s15, [r2, #40]
  50f84c:	edc87a01 	fsts	s15, [r8, #4]
  50f850:	edd27a0b 	flds	s15, [r2, #44]
  50f854:	edc87a02 	fsts	s15, [r8, #8]
  50f858:	edd27a0c 	flds	s15, [r2, #48]
  50f85c:	edc87a03 	fsts	s15, [r8, #12]
  50f860:	e5972018 	ldr	r2, [r7, #24]
  50f864:	e0822005 	add	r2, r2, r5
  50f868:	edd27a0e 	flds	s15, [r2, #56]
  50f86c:	ed927a0d 	flds	s14, [r2, #52]
  50f870:	ee377a67 	fsubs	s14, s14, s15
  50f874:	ee487a87 	fmacs	s15, s17, s14
  50f878:	edc47a00 	fsts	s15, [r4]
  50f87c:	e5971018 	ldr	r1, [r7, #24]
  50f880:	e0811005 	add	r1, r1, r5
  50f884:	e2812048 	add	r2, r1, #72	; 0x48
  50f888:	e281103c 	add	r1, r1, #60	; 0x3c
  50f88c:	eb0010fe 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50f890:	eddd7a1e 	flds	s15, [sp, #120]
  50f894:	edc47a01 	fsts	s15, [r4, #4]
  50f898:	eddd7a1f 	flds	s15, [sp, #124]
  50f89c:	edc47a02 	fsts	s15, [r4, #8]
  50f8a0:	eddd7a20 	flds	s15, [sp, #128]
  50f8a4:	edc47a03 	fsts	s15, [r4, #12]
  50f8a8:	e5973018 	ldr	r3, [r7, #24]
  50f8ac:	e59d00cc 	ldr	r0, [sp, #204]
  50f8b0:	e0833005 	add	r3, r3, r5
  50f8b4:	edd37a15 	flds	s15, [r3, #84]
  50f8b8:	edc47a04 	fsts	s15, [r4, #16]
  50f8bc:	edd37a16 	flds	s15, [r3, #88]
  50f8c0:	edc47a05 	fsts	s15, [r4, #20]
  50f8c4:	edd37a17 	flds	s15, [r3, #92]
  50f8c8:	edc47a06 	fsts	s15, [r4, #24]
  50f8cc:	e5973018 	ldr	r3, [r7, #24]
  50f8d0:	e0833005 	add	r3, r3, r5
  50f8d4:	edd37a18 	flds	s15, [r3, #96]
  50f8d8:	edc47a07 	fsts	s15, [r4, #28]
  50f8dc:	edd37a19 	flds	s15, [r3, #100]
  50f8e0:	edc47a08 	fsts	s15, [r4, #32]
  50f8e4:	edd37a1a 	flds	s15, [r3, #104]
  50f8e8:	edc47a09 	fsts	s15, [r4, #36]
  50f8ec:	e5973018 	ldr	r3, [r7, #24]
  50f8f0:	e0835005 	add	r5, r3, r5
  50f8f4:	e28510b8 	add	r1, r5, #184	; 0xb8
  50f8f8:	ebfff485 	bl	50cb14 <_ZN10SpecValuesaSERKS_>
  50f8fc:	eaffffbe 	b	50f7fc <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0xb0>
  50f900:	e59a2020 	ldr	r2, [sl, #32]
  50f904:	ee183a90 	fmrs	r3, s17
  50f908:	e59d10c0 	ldr	r1, [sp, #192]
  50f90c:	e28d0084 	add	r0, sp, #132	; 0x84
  50f910:	e5812000 	str	r2, [r1]
  50f914:	e5972018 	ldr	r2, [r7, #24]
  50f918:	edd27a09 	flds	s15, [r2, #36]
  50f91c:	edc87a00 	fsts	s15, [r8]
  50f920:	edd27a0a 	flds	s15, [r2, #40]
  50f924:	edc87a01 	fsts	s15, [r8, #4]
  50f928:	edd27a0b 	flds	s15, [r2, #44]
  50f92c:	edc87a02 	fsts	s15, [r8, #8]
  50f930:	edd27a0c 	flds	s15, [r2, #48]
  50f934:	edc87a03 	fsts	s15, [r8, #12]
  50f938:	e5972018 	ldr	r2, [r7, #24]
  50f93c:	edd27a0e 	flds	s15, [r2, #56]
  50f940:	ed927a0d 	flds	s14, [r2, #52]
  50f944:	ee377a67 	fsubs	s14, s14, s15
  50f948:	ee487a87 	fmacs	s15, s17, s14
  50f94c:	edc47a00 	fsts	s15, [r4]
  50f950:	e5971018 	ldr	r1, [r7, #24]
  50f954:	e2812048 	add	r2, r1, #72	; 0x48
  50f958:	e281103c 	add	r1, r1, #60	; 0x3c
  50f95c:	eb0010ca 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50f960:	eddd7a21 	flds	s15, [sp, #132]
  50f964:	edc47a01 	fsts	s15, [r4, #4]
  50f968:	eddd7a22 	flds	s15, [sp, #136]
  50f96c:	edc47a02 	fsts	s15, [r4, #8]
  50f970:	eddd7a23 	flds	s15, [sp, #140]
  50f974:	edc47a03 	fsts	s15, [r4, #12]
  50f978:	e5973018 	ldr	r3, [r7, #24]
  50f97c:	edd37a15 	flds	s15, [r3, #84]
  50f980:	edc47a04 	fsts	s15, [r4, #16]
  50f984:	edd37a16 	flds	s15, [r3, #88]
  50f988:	edc47a05 	fsts	s15, [r4, #20]
  50f98c:	edd37a17 	flds	s15, [r3, #92]
  50f990:	edc47a06 	fsts	s15, [r4, #24]
  50f994:	e5973018 	ldr	r3, [r7, #24]
  50f998:	edd37a18 	flds	s15, [r3, #96]
  50f99c:	edc47a07 	fsts	s15, [r4, #28]
  50f9a0:	edd37a19 	flds	s15, [r3, #100]
  50f9a4:	edc47a08 	fsts	s15, [r4, #32]
  50f9a8:	edd37a1a 	flds	s15, [r3, #104]
  50f9ac:	edc47a09 	fsts	s15, [r4, #36]
  50f9b0:	e5971018 	ldr	r1, [r7, #24]
  50f9b4:	e59d00cc 	ldr	r0, [sp, #204]
  50f9b8:	e28110b8 	add	r1, r1, #184	; 0xb8
  50f9bc:	ebfff454 	bl	50cb14 <_ZN10SpecValuesaSERKS_>
  50f9c0:	eaffff8d 	b	50f7fc <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0xb0>
  50f9c4:	e35b0000 	cmp	fp, #0	; 0x0
  50f9c8:	da000010 	ble	50fa10 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2c4>
  50f9cc:	e3a02000 	mov	r2, #0	; 0x0
  50f9d0:	e1cd61d0 	ldrd	r6, [sp, #16]
  50f9d4:	e24be001 	sub	lr, fp, #1	; 0x1
  50f9d8:	e1a03002 	mov	r3, r2
  50f9dc:	e1a09000 	mov	r9, r0
  50f9e0:	e08a1002 	add	r1, sl, r2
  50f9e4:	e28220d8 	add	r2, r2, #216	; 0xd8
  50f9e8:	e5d1001c 	ldrb	r0, [r1, #28]
  50f9ec:	e3500000 	cmp	r0, #0	; 0x0
  50f9f0:	0a000017 	beq	50fa54 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x308>
  50f9f4:	e591000c 	ldr	r0, [r1, #12]
  50f9f8:	e1500007 	cmp	r0, r7
  50f9fc:	da000010 	ble	50fa44 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2f8>
  50fa00:	e3530000 	cmp	r3, #0	; 0x0
  50fa04:	e1a07009 	mov	r7, r9
  50fa08:	024b5001 	subeq	r5, fp, #1	; 0x1
  50fa0c:	12435001 	subne	r5, r3, #1	; 0x1
  50fa10:	e3a020d8 	mov	r2, #216	; 0xd8
  50fa14:	e24b1001 	sub	r1, fp, #1	; 0x1
  50fa18:	e0060592 	mul	r6, r2, r5
  50fa1c:	e08a9006 	add	r9, sl, r6
  50fa20:	e5d9301c 	ldrb	r3, [r9, #28]
  50fa24:	e3530000 	cmp	r3, #0	; 0x0
  50fa28:	1a000010 	bne	50fa70 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x324>
  50fa2c:	e2455001 	sub	r5, r5, #1	; 0x1
  50fa30:	e24660d8 	sub	r6, r6, #216	; 0xd8
  50fa34:	e3750001 	cmn	r5, #1	; 0x1
  50fa38:	1afffff7 	bne	50fa1c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2d0>
  50fa3c:	e1a05001 	mov	r5, r1
  50fa40:	eafffff4 	b	50fa18 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2cc>
  50fa44:	1a000002 	bne	50fa54 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x308>
  50fa48:	e5911008 	ldr	r1, [r1, #8]
  50fa4c:	e1510006 	cmp	r1, r6
  50fa50:	8affffea 	bhi	50fa00 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2b4>
  50fa54:	e15e0003 	cmp	lr, r3
  50fa58:	01a05003 	moveq	r5, r3
  50fa5c:	e2833001 	add	r3, r3, #1	; 0x1
  50fa60:	e153000b 	cmp	r3, fp
  50fa64:	1affffdd 	bne	50f9e0 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x294>
  50fa68:	e1a07009 	mov	r7, r9
  50fa6c:	eaffffe7 	b	50fa10 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x2c4>
  50fa70:	e5d73008 	ldrb	r3, [r7, #8]
  50fa74:	e3530000 	cmp	r3, #0	; 0x0
  50fa78:	0a00003d 	beq	50fb74 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x428>
  50fa7c:	e5992020 	ldr	r2, [r9, #32]
  50fa80:	ee183a90 	fmrs	r3, s17
  50fa84:	e59db0c0 	ldr	fp, [sp, #192]
  50fa88:	e28d006c 	add	r0, sp, #108	; 0x6c
  50fa8c:	e58b2000 	str	r2, [fp]
  50fa90:	e5972018 	ldr	r2, [r7, #24]
  50fa94:	e0822006 	add	r2, r2, r6
  50fa98:	edd27a09 	flds	s15, [r2, #36]
  50fa9c:	edc87a00 	fsts	s15, [r8]
  50faa0:	edd27a0a 	flds	s15, [r2, #40]
  50faa4:	edc87a01 	fsts	s15, [r8, #4]
  50faa8:	edd27a0b 	flds	s15, [r2, #44]
  50faac:	edc87a02 	fsts	s15, [r8, #8]
  50fab0:	edd27a0c 	flds	s15, [r2, #48]
  50fab4:	edc87a03 	fsts	s15, [r8, #12]
  50fab8:	e5972018 	ldr	r2, [r7, #24]
  50fabc:	e0822006 	add	r2, r2, r6
  50fac0:	edd27a0e 	flds	s15, [r2, #56]
  50fac4:	ed927a0d 	flds	s14, [r2, #52]
  50fac8:	ee377a67 	fsubs	s14, s14, s15
  50facc:	ee487a87 	fmacs	s15, s17, s14
  50fad0:	edc47a00 	fsts	s15, [r4]
  50fad4:	e5971018 	ldr	r1, [r7, #24]
  50fad8:	e0811006 	add	r1, r1, r6
  50fadc:	e2812048 	add	r2, r1, #72	; 0x48
  50fae0:	e281103c 	add	r1, r1, #60	; 0x3c
  50fae4:	eb001068 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fae8:	eddd7a1b 	flds	s15, [sp, #108]
  50faec:	edc47a01 	fsts	s15, [r4, #4]
  50faf0:	eddd7a1c 	flds	s15, [sp, #112]
  50faf4:	edc47a02 	fsts	s15, [r4, #8]
  50faf8:	eddd7a1d 	flds	s15, [sp, #116]
  50fafc:	edc47a03 	fsts	s15, [r4, #12]
  50fb00:	e5973018 	ldr	r3, [r7, #24]
  50fb04:	e59d00cc 	ldr	r0, [sp, #204]
  50fb08:	e0833006 	add	r3, r3, r6
  50fb0c:	edd37a15 	flds	s15, [r3, #84]
  50fb10:	edc47a04 	fsts	s15, [r4, #16]
  50fb14:	edd37a16 	flds	s15, [r3, #88]
  50fb18:	edc47a05 	fsts	s15, [r4, #20]
  50fb1c:	edd37a17 	flds	s15, [r3, #92]
  50fb20:	edc47a06 	fsts	s15, [r4, #24]
  50fb24:	e5973018 	ldr	r3, [r7, #24]
  50fb28:	e0833006 	add	r3, r3, r6
  50fb2c:	edd37a18 	flds	s15, [r3, #96]
  50fb30:	edc47a07 	fsts	s15, [r4, #28]
  50fb34:	edd37a19 	flds	s15, [r3, #100]
  50fb38:	edc47a08 	fsts	s15, [r4, #32]
  50fb3c:	edd37a1a 	flds	s15, [r3, #104]
  50fb40:	edc47a09 	fsts	s15, [r4, #36]
  50fb44:	e5971018 	ldr	r1, [r7, #24]
  50fb48:	e0811006 	add	r1, r1, r6
  50fb4c:	e28110b8 	add	r1, r1, #184	; 0xb8
  50fb50:	ebfff3ef 	bl	50cb14 <_ZN10SpecValuesaSERKS_>
  50fb54:	eaffff28 	b	50f7fc <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0xb0>
  50fb58:	3e4ccccd 	.word	0x3e4ccccd
  50fb5c:	3f4ccccd 	.word	0x3f4ccccd
  50fb60:	3f333333 	.word	0x3f333333
  50fb64:	3f0ccccd 	.word	0x3f0ccccd
  50fb68:	00975d38 	.word	0x00975d38
  50fb6c:	0000276c 	.word	0x0000276c
  50fb70:	00001610 	.word	0x00001610
  50fb74:	e2850001 	add	r0, r5, #1	; 0x1
  50fb78:	e1a0100b 	mov	r1, fp
  50fb7c:	e58dc00c 	str	ip, [sp, #12]
  50fb80:	ebf9c6a1 	bl	38160c <__aeabi_idivmod>
  50fb84:	e59dc00c 	ldr	ip, [sp, #12]
  50fb88:	e1510005 	cmp	r1, r5
  50fb8c:	0a00009e 	beq	50fe0c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x6c0>
  50fb90:	e3a000d8 	mov	r0, #216	; 0xd8
  50fb94:	e0020190 	mul	r2, r0, r1
  50fb98:	e58d201c 	str	r2, [sp, #28]
  50fb9c:	e08a2002 	add	r2, sl, r2
  50fba0:	e5d2301c 	ldrb	r3, [r2, #28]
  50fba4:	e3530000 	cmp	r3, #0	; 0x0
  50fba8:	058db01c 	streq	fp, [sp, #28]
  50fbac:	01a0b00c 	moveq	fp, ip
  50fbb0:	0a000087 	beq	50fdd4 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x688>
  50fbb4:	e1550001 	cmp	r5, r1
  50fbb8:	aa0000b4 	bge	50fe90 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x744>
  50fbbc:	e1c9a0d8 	ldrd	sl, [r9, #8]
  50fbc0:	e1cd01d0 	ldrd	r0, [sp, #16]
  50fbc4:	e58d200c 	str	r2, [sp, #12]
  50fbc8:	e050000a 	subs	r0, r0, sl
  50fbcc:	e0c1100b 	sbc	r1, r1, fp
  50fbd0:	ebf9cb23 	bl	382864 <__aeabi_l2f>
  50fbd4:	e59d200c 	ldr	r2, [sp, #12]
  50fbd8:	ee080a10 	fmsr	s16, r0
  50fbdc:	e1c200d8 	ldrd	r0, [r2, #8]
  50fbe0:	e050000a 	subs	r0, r0, sl
  50fbe4:	e0c1100b 	sbc	r1, r1, fp
  50fbe8:	ebf9cb1d 	bl	382864 <__aeabi_l2f>
  50fbec:	e59d200c 	ldr	r2, [sp, #12]
  50fbf0:	ee070a90 	fmsr	s15, r0
  50fbf4:	ee888a27 	fdivs	s16, s16, s15
  50fbf8:	e59d00c0 	ldr	r0, [sp, #192]
  50fbfc:	e2891020 	add	r1, r9, #32	; 0x20
  50fc00:	ee183a10 	fmrs	r3, s16
  50fc04:	e2822020 	add	r2, r2, #32	; 0x20
  50fc08:	eb02fe67 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50fc0c:	e5972018 	ldr	r2, [r7, #24]
  50fc10:	e59d001c 	ldr	r0, [sp, #28]
  50fc14:	e28d5054 	add	r5, sp, #84	; 0x54
  50fc18:	ee183a10 	fmrs	r3, s16
  50fc1c:	e28da048 	add	sl, sp, #72	; 0x48
  50fc20:	e0821000 	add	r1, r2, r0
  50fc24:	e0822006 	add	r2, r2, r6
  50fc28:	ed917a09 	flds	s14, [r1, #36]
  50fc2c:	edd27a09 	flds	s15, [r2, #36]
  50fc30:	ee377a67 	fsubs	s14, s14, s15
  50fc34:	e1a00005 	mov	r0, r5
  50fc38:	ee487a07 	fmacs	s15, s16, s14
  50fc3c:	edc87a00 	fsts	s15, [r8]
  50fc40:	e5972018 	ldr	r2, [r7, #24]
  50fc44:	e59db01c 	ldr	fp, [sp, #28]
  50fc48:	e082100b 	add	r1, r2, fp
  50fc4c:	e0822006 	add	r2, r2, r6
  50fc50:	ed917a0a 	flds	s14, [r1, #40]
  50fc54:	edd27a0a 	flds	s15, [r2, #40]
  50fc58:	ee377a67 	fsubs	s14, s14, s15
  50fc5c:	ee487a07 	fmacs	s15, s16, s14
  50fc60:	edc87a01 	fsts	s15, [r8, #4]
  50fc64:	e5972018 	ldr	r2, [r7, #24]
  50fc68:	e082100b 	add	r1, r2, fp
  50fc6c:	e0822006 	add	r2, r2, r6
  50fc70:	ed917a0b 	flds	s14, [r1, #44]
  50fc74:	edd27a0b 	flds	s15, [r2, #44]
  50fc78:	ee377a67 	fsubs	s14, s14, s15
  50fc7c:	ee487a07 	fmacs	s15, s16, s14
  50fc80:	edc87a02 	fsts	s15, [r8, #8]
  50fc84:	e5972018 	ldr	r2, [r7, #24]
  50fc88:	e082100b 	add	r1, r2, fp
  50fc8c:	e0822006 	add	r2, r2, r6
  50fc90:	ed917a0c 	flds	s14, [r1, #48]
  50fc94:	edd27a0c 	flds	s15, [r2, #48]
  50fc98:	ee377a67 	fsubs	s14, s14, s15
  50fc9c:	ee487a07 	fmacs	s15, s16, s14
  50fca0:	edc87a03 	fsts	s15, [r8, #12]
  50fca4:	e5971018 	ldr	r1, [r7, #24]
  50fca8:	e081200b 	add	r2, r1, fp
  50fcac:	e0811006 	add	r1, r1, r6
  50fcb0:	ed926a0d 	flds	s12, [r2, #52]
  50fcb4:	ed917a0d 	flds	s14, [r1, #52]
  50fcb8:	edd17a0e 	flds	s15, [r1, #56]
  50fcbc:	ee366a47 	fsubs	s12, s12, s14
  50fcc0:	edd26a0e 	flds	s13, [r2, #56]
  50fcc4:	ee766ae7 	fsubs	s13, s13, s15
  50fcc8:	ee087a06 	fmacs	s14, s16, s12
  50fccc:	ee487a26 	fmacs	s15, s16, s13
  50fcd0:	ee377a67 	fsubs	s14, s14, s15
  50fcd4:	ee487a87 	fmacs	s15, s17, s14
  50fcd8:	edc47a00 	fsts	s15, [r4]
  50fcdc:	e5971018 	ldr	r1, [r7, #24]
  50fce0:	e081200b 	add	r2, r1, fp
  50fce4:	e0811006 	add	r1, r1, r6
  50fce8:	e281103c 	add	r1, r1, #60	; 0x3c
  50fcec:	e282203c 	add	r2, r2, #60	; 0x3c
  50fcf0:	eb000fe5 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fcf4:	e5971018 	ldr	r1, [r7, #24]
  50fcf8:	e1a0000a 	mov	r0, sl
  50fcfc:	ee183a10 	fmrs	r3, s16
  50fd00:	e081200b 	add	r2, r1, fp
  50fd04:	e0811006 	add	r1, r1, r6
  50fd08:	e2811048 	add	r1, r1, #72	; 0x48
  50fd0c:	e2822048 	add	r2, r2, #72	; 0x48
  50fd10:	eb000fdd 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fd14:	e1a01005 	mov	r1, r5
  50fd18:	e1a0200a 	mov	r2, sl
  50fd1c:	ee183a90 	fmrs	r3, s17
  50fd20:	e28d003c 	add	r0, sp, #60	; 0x3c
  50fd24:	eb000fd8 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fd28:	eddd7a0f 	flds	s15, [sp, #60]
  50fd2c:	edc47a01 	fsts	s15, [r4, #4]
  50fd30:	e28d0030 	add	r0, sp, #48	; 0x30
  50fd34:	eddd7a10 	flds	s15, [sp, #64]
  50fd38:	edc47a02 	fsts	s15, [r4, #8]
  50fd3c:	eddd7a11 	flds	s15, [sp, #68]
  50fd40:	edc47a03 	fsts	s15, [r4, #12]
  50fd44:	e5971018 	ldr	r1, [r7, #24]
  50fd48:	ee183a10 	fmrs	r3, s16
  50fd4c:	e081200b 	add	r2, r1, fp
  50fd50:	e0811006 	add	r1, r1, r6
  50fd54:	e2811054 	add	r1, r1, #84	; 0x54
  50fd58:	e2822054 	add	r2, r2, #84	; 0x54
  50fd5c:	eb000fca 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fd60:	eddd7a0c 	flds	s15, [sp, #48]
  50fd64:	edc47a04 	fsts	s15, [r4, #16]
  50fd68:	e28d0024 	add	r0, sp, #36	; 0x24
  50fd6c:	eddd7a0d 	flds	s15, [sp, #52]
  50fd70:	edc47a05 	fsts	s15, [r4, #20]
  50fd74:	eddd7a0e 	flds	s15, [sp, #56]
  50fd78:	edc47a06 	fsts	s15, [r4, #24]
  50fd7c:	e5971018 	ldr	r1, [r7, #24]
  50fd80:	ee183a10 	fmrs	r3, s16
  50fd84:	e081200b 	add	r2, r1, fp
  50fd88:	e0811006 	add	r1, r1, r6
  50fd8c:	e2811060 	add	r1, r1, #96	; 0x60
  50fd90:	e2822060 	add	r2, r2, #96	; 0x60
  50fd94:	eb000fbc 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fd98:	eddd7a09 	flds	s15, [sp, #36]
  50fd9c:	edc47a07 	fsts	s15, [r4, #28]
  50fda0:	ee183a10 	fmrs	r3, s16
  50fda4:	eddd7a0a 	flds	s15, [sp, #40]
  50fda8:	edc47a08 	fsts	s15, [r4, #32]
  50fdac:	eddd7a0b 	flds	s15, [sp, #44]
  50fdb0:	edc47a09 	fsts	s15, [r4, #36]
  50fdb4:	e5971018 	ldr	r1, [r7, #24]
  50fdb8:	e59d00cc 	ldr	r0, [sp, #204]
  50fdbc:	e081200b 	add	r2, r1, fp
  50fdc0:	e0811006 	add	r1, r1, r6
  50fdc4:	e28110b8 	add	r1, r1, #184	; 0xb8
  50fdc8:	e28220b8 	add	r2, r2, #184	; 0xb8
  50fdcc:	ebfff35f 	bl	50cb50 <_ZN10SpecValues4lerpERS_S0_S0_f>
  50fdd0:	eafffe89 	b	50f7fc <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0xb0>
  50fdd4:	e2810001 	add	r0, r1, #1	; 0x1
  50fdd8:	e59d101c 	ldr	r1, [sp, #28]
  50fddc:	ebf9c60a 	bl	38160c <__aeabi_idivmod>
  50fde0:	e3a030d8 	mov	r3, #216	; 0xd8
  50fde4:	e1510005 	cmp	r1, r5
  50fde8:	e0000193 	mul	r0, r3, r1
  50fdec:	0a000006 	beq	50fe0c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x6c0>
  50fdf0:	e08a2000 	add	r2, sl, r0
  50fdf4:	e5d2301c 	ldrb	r3, [r2, #28]
  50fdf8:	e3530000 	cmp	r3, #0	; 0x0
  50fdfc:	0afffff4 	beq	50fdd4 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x688>
  50fe00:	e58d001c 	str	r0, [sp, #28]
  50fe04:	e1a0c00b 	mov	ip, fp
  50fe08:	eaffff69 	b	50fbb4 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x468>
  50fe0c:	e5992020 	ldr	r2, [r9, #32]
  50fe10:	ee183a90 	fmrs	r3, s17
  50fe14:	e59da0c0 	ldr	sl, [sp, #192]
  50fe18:	e28d0060 	add	r0, sp, #96	; 0x60
  50fe1c:	e58a2000 	str	r2, [sl]
  50fe20:	e5972018 	ldr	r2, [r7, #24]
  50fe24:	e0822006 	add	r2, r2, r6
  50fe28:	edd27a09 	flds	s15, [r2, #36]
  50fe2c:	edc87a00 	fsts	s15, [r8]
  50fe30:	edd27a0a 	flds	s15, [r2, #40]
  50fe34:	edc87a01 	fsts	s15, [r8, #4]
  50fe38:	edd27a0b 	flds	s15, [r2, #44]
  50fe3c:	edc87a02 	fsts	s15, [r8, #8]
  50fe40:	edd27a0c 	flds	s15, [r2, #48]
  50fe44:	edc87a03 	fsts	s15, [r8, #12]
  50fe48:	e5972018 	ldr	r2, [r7, #24]
  50fe4c:	e0822006 	add	r2, r2, r6
  50fe50:	edd27a0e 	flds	s15, [r2, #56]
  50fe54:	ed927a0d 	flds	s14, [r2, #52]
  50fe58:	ee377a67 	fsubs	s14, s14, s15
  50fe5c:	ee487a87 	fmacs	s15, s17, s14
  50fe60:	edc47a00 	fsts	s15, [r4]
  50fe64:	e5971018 	ldr	r1, [r7, #24]
  50fe68:	e0811006 	add	r1, r1, r6
  50fe6c:	e2812048 	add	r2, r1, #72	; 0x48
  50fe70:	e281103c 	add	r1, r1, #60	; 0x3c
  50fe74:	eb000f84 	bl	513c8c <_ZN6glitch4core4lerpINS0_8vector3dIfEEEET_RKS4_S6_f>
  50fe78:	eddd7a18 	flds	s15, [sp, #96]
  50fe7c:	edc47a01 	fsts	s15, [r4, #4]
  50fe80:	eddd7a19 	flds	s15, [sp, #100]
  50fe84:	edc47a02 	fsts	s15, [r4, #8]
  50fe88:	eddd7a1a 	flds	s15, [sp, #104]
  50fe8c:	eaffff1a 	b	50fafc <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x3b0>
  50fe90:	e51f332c 	ldr	r3, [pc, #-812]	; 50fb6c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x420>
  50fe94:	e5920000 	ldr	r0, [r2]
  50fe98:	e79c3003 	ldr	r3, [ip, r3]
  50fe9c:	e5933000 	ldr	r3, [r3]
  50fea0:	e0000390 	mul	r0, r0, r3
  50fea4:	e59d3014 	ldr	r3, [sp, #20]
  50fea8:	e1a01fc0 	asr	r1, r0, #31
  50feac:	e1510003 	cmp	r1, r3
  50feb0:	ca00001c 	bgt	50ff28 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x7dc>
  50feb4:	0a000018 	beq	50ff1c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x7d0>
  50feb8:	e51f3350 	ldr	r3, [pc, #-848]	; 50fb70 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x424>
  50febc:	e79c3003 	ldr	r3, [ip, r3]
  50fec0:	e593a000 	ldr	sl, [r3]
  50fec4:	e1a0000a 	mov	r0, sl
  50fec8:	e1a01fc0 	asr	r1, r0, #31
  50fecc:	e1cd00f0 	strd	r0, [sp]
  50fed0:	e1cd01d0 	ldrd	r0, [sp, #16]
  50fed4:	e1c9a0d8 	ldrd	sl, [r9, #8]
  50fed8:	e58d200c 	str	r2, [sp, #12]
  50fedc:	e050000a 	subs	r0, r0, sl
  50fee0:	e0c1100b 	sbc	r1, r1, fp
  50fee4:	ebf9ca5e 	bl	382864 <__aeabi_l2f>
  50fee8:	e59d200c 	ldr	r2, [sp, #12]
  50feec:	ee080a10 	fmsr	s16, r0
  50fef0:	e1c200d8 	ldrd	r0, [r2, #8]
  50fef4:	e050000a 	subs	r0, r0, sl
  50fef8:	e0c1100b 	sbc	r1, r1, fp
  50fefc:	e1cda0d0 	ldrd	sl, [sp]
  50ff00:	e090000a 	adds	r0, r0, sl
  50ff04:	e0a1100b 	adc	r1, r1, fp
  50ff08:	ebf9ca55 	bl	382864 <__aeabi_l2f>
  50ff0c:	e59d200c 	ldr	r2, [sp, #12]
  50ff10:	ee070a90 	fmsr	s15, r0
  50ff14:	ee888a27 	fdivs	s16, s16, s15
  50ff18:	eaffff36 	b	50fbf8 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x4ac>
  50ff1c:	e59da010 	ldr	sl, [sp, #16]
  50ff20:	e150000a 	cmp	r0, sl
  50ff24:	9affffe3 	bls	50feb8 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x76c>
  50ff28:	e51f33c0 	ldr	r3, [pc, #-960]	; 50fb70 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x424>
  50ff2c:	e79c3003 	ldr	r3, [ip, r3]
  50ff30:	e593a000 	ldr	sl, [r3]
  50ff34:	e1a0000a 	mov	r0, sl
  50ff38:	e1a01fc0 	asr	r1, r0, #31
  50ff3c:	e1cda1d0 	ldrd	sl, [sp, #16]
  50ff40:	e1cd00f0 	strd	r0, [sp]
  50ff44:	e09aa000 	adds	sl, sl, r0
  50ff48:	e0abb001 	adc	fp, fp, r1
  50ff4c:	e1a0000a 	mov	r0, sl
  50ff50:	e1cda1f0 	strd	sl, [sp, #16]
  50ff54:	e1a0100b 	mov	r1, fp
  50ff58:	eaffffdd 	b	50fed4 <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi+0x788>
