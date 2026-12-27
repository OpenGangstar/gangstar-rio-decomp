/* _ZN5Radio9hideRadioEv
 * Radio::hideRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34938
 * Address: 0x00437040  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34938
 * Status: analysis listing
 */

00437040 <_ZN5Radio9hideRadioEv>:
  437040:	e92d40d0 	push	{r4, r6, r7, lr}
  437044:	e59030c0 	ldr	r3, [r0, #192]
  437048:	e59010c4 	ldr	r1, [r0, #196]
  43704c:	e1a04000 	mov	r4, r0
  437050:	e3c33080 	bic	r3, r3, #128	; 0x80
  437054:	e3833040 	orr	r3, r3, #64	; 0x40
  437058:	e58030c0 	str	r3, [r0, #192]
  43705c:	eb000ffb 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  437060:	edd47a3d 	flds	s15, [r4, #244]
  437064:	edc47a17 	fsts	s15, [r4, #92]
  437068:	edd47a3f 	flds	s15, [r4, #252]
  43706c:	edc47a19 	fsts	s15, [r4, #100]
  437070:	edd46a3c 	flds	s13, [r4, #240]
  437074:	ed947a3e 	flds	s14, [r4, #248]
  437078:	e59430c0 	ldr	r3, [r4, #192]
  43707c:	ed9f5b0d 	vldr	d5, [pc, #52]	; 4370b8 <_ZN5Radio9hideRadioEv+0x78>
  437080:	ec576b15 	vmov	r6, r7, d5
  437084:	e3c33030 	bic	r3, r3, #48	; 0x30
  437088:	e58430c0 	str	r3, [r4, #192]
  43708c:	e3a03e11 	mov	r3, #272	; 0x110
  437090:	e18460f3 	strd	r6, [r4, r3]
  437094:	e6bf0070 	sxth	r0, r0
  437098:	ee070a90 	fmsr	s15, r0
  43709c:	eef87ae7 	fsitos	s15, s15
  4370a0:	ee377a67 	fsubs	s14, s14, s15
  4370a4:	ee767ae7 	fsubs	s15, s13, s15
  4370a8:	ed847a18 	fsts	s14, [r4, #96]
  4370ac:	edc47a16 	fsts	s15, [r4, #88]
  4370b0:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4370b4:	e320f000 	nop	{0}
  4370b8:	00000000 	.word	0x00000000
  4370bc:	00000000 	.word	0x00000000
