/* _ZN5Radio9showRadioEv
 * Radio::showRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2395
 * Address: 0x004370c0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2395
 * Status: analysis listing
 */

004370c0 <_ZN5Radio9showRadioEv>:
  4370c0:	e92d4010 	push	{r4, lr}
  4370c4:	e59030c0 	ldr	r3, [r0, #192]
  4370c8:	e1a04000 	mov	r4, r0
  4370cc:	e2801058 	add	r1, r0, #88	; 0x58
  4370d0:	e3c33d05 	bic	r3, r3, #320	; 0x140
  4370d4:	e59020c4 	ldr	r2, [r0, #196]
  4370d8:	e3833080 	orr	r3, r3, #128	; 0x80
  4370dc:	e58030c0 	str	r3, [r0, #192]
  4370e0:	ebffecfc 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  4370e4:	e59430c0 	ldr	r3, [r4, #192]
  4370e8:	edd47a3e 	flds	s15, [r4, #248]
  4370ec:	edc47a18 	fsts	s15, [r4, #96]
  4370f0:	e3c33030 	bic	r3, r3, #48	; 0x30
  4370f4:	edd47a3f 	flds	s15, [r4, #252]
  4370f8:	e58430c0 	str	r3, [r4, #192]
  4370fc:	edc47a19 	fsts	s15, [r4, #100]
  437100:	e3a03e11 	mov	r3, #272	; 0x110
  437104:	ed9f7b03 	vldr	d7, [pc, #12]	; 437118 <_ZN5Radio9showRadioEv+0x58>
  437108:	ec510b17 	vmov	r0, r1, d7
  43710c:	e18400f3 	strd	r0, [r4, r3]
  437110:	e8bd8010 	pop	{r4, pc}
  437114:	e320f000 	nop	{0}
  437118:	00000000 	.word	0x00000000
  43711c:	00000000 	.word	0x00000000
