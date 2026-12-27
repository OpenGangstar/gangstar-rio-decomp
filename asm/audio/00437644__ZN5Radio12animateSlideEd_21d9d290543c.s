/* _ZN5Radio12animateSlideEd
 * Radio::animateSlide(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30615
 * Address: 0x00437644  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30615
 * Status: analysis listing
 */

00437644 <_ZN5Radio12animateSlideEd>:
  437644:	e3a0cf46 	mov	ip, #280	; 0x118
  437648:	e3a01e11 	mov	r1, #272	; 0x110
  43764c:	e08cc000 	add	ip, ip, r0
  437650:	ec432b15 	vmov	d5, r2, r3
  437654:	e92d4010 	push	{r4, lr}
  437658:	ed2d8b02 	vstmdb	sp!, {d8}
  43765c:	ed9c6b00 	vldr	d6, [ip]
  437660:	e080c001 	add	ip, r0, r1
  437664:	e3a03e12 	mov	r3, #288	; 0x120
  437668:	e0833000 	add	r3, r3, r0
  43766c:	e1a04000 	mov	r4, r0
  437670:	ed9c7b00 	vldr	d7, [ip]
  437674:	ee057b06 	fmacd	d7, d5, d6
  437678:	ed936b00 	vldr	d6, [r3]
  43767c:	eeb47bc6 	fcmped	d7, d6
  437680:	ec532b17 	vmov	r2, r3, d7
  437684:	e18020f1 	strd	r2, [r0, r1]
  437688:	eef1fa10 	fmstat
  43768c:	4a000007 	bmi	4376b0 <_ZN5Radio12animateSlideEd+0x6c>
  437690:	e59030c0 	ldr	r3, [r0, #192]
  437694:	e2132040 	ands	r2, r3, #64	; 0x40
  437698:	05802128 	streq	r2, [r0, #296]
  43769c:	1a000018 	bne	437704 <_ZN5Radio12animateSlideEd+0xc0>
  4376a0:	e3c330c0 	bic	r3, r3, #192	; 0xc0
  4376a4:	e58430c0 	str	r3, [r4, #192]
  4376a8:	ecbd8b02 	vldmia	sp!, {d8}
  4376ac:	e8bd8010 	pop	{r4, pc}
  4376b0:	ee878b06 	fdivd	d8, d7, d6
  4376b4:	e59010c4 	ldr	r1, [r0, #196]
  4376b8:	eb000e64 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  4376bc:	e59430c0 	ldr	r3, [r4, #192]
  4376c0:	e3130040 	tst	r3, #64	; 0x40
  4376c4:	e6bf0070 	sxth	r0, r0
  4376c8:	ee070a90 	fmsr	s15, r0
  4376cc:	0eb77a00 	fconstseq	s14, #112
  4376d0:	eeb78bc8 	fcvtsd	s16, d8
  4376d4:	0e378a48 	fsubseq	s16, s14, s16
  4376d8:	eef87ae7 	fsitos	s15, s15
  4376dc:	1e677a88 	fmulsne	s15, s15, s16
  4376e0:	0e687a27 	fmulseq	s15, s16, s15
  4376e4:	1efd7ae7 	ftosizsne	s15, s15
  4376e8:	0efd7ae7 	ftosizseq	s15, s15
  4376ec:	1e17ca90 	fmrsne	ip, s15
  4376f0:	126c3000 	rsbne	r3, ip, #0	; 0x0
  4376f4:	0e172a90 	fmrseq	r2, s15
  4376f8:	02623000 	rsbeq	r3, r2, #0	; 0x0
  4376fc:	e5843128 	str	r3, [r4, #296]
  437700:	eaffffe8 	b	4376a8 <_ZN5Radio12animateSlideEd+0x64>
  437704:	e3833c01 	orr	r3, r3, #256	; 0x100
  437708:	e59010c4 	ldr	r1, [r0, #196]
  43770c:	e58030c0 	str	r3, [r0, #192]
  437710:	eb000e4e 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  437714:	e59430c0 	ldr	r3, [r4, #192]
  437718:	e6bf2070 	sxth	r2, r0
  43771c:	e2622000 	rsb	r2, r2, #0	; 0x0
  437720:	e5842128 	str	r2, [r4, #296]
  437724:	eaffffdd 	b	4376a0 <_ZN5Radio12animateSlideEd+0x5c>
