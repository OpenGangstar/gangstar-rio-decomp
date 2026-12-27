/* _ZN10Background6updateEd
 * Background::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 950
 * Address: 0x00428504  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 950
 * Status: analysis listing
 */

00428504 <_ZN10Background6updateEd>:
  428504:	ec432b17 	vmov	d7, r2, r3
  428508:	e5d03068 	ldrb	r3, [r0, #104]
  42850c:	e3530000 	cmp	r3, #0	; 0x0
  428510:	012fff1e 	bxeq	lr
  428514:	ed906a1b 	flds	s12, [r0, #108]
  428518:	eeb86bc6 	fsitod	d6, s12
  42851c:	ee367b07 	faddd	d7, d6, d7
  428520:	eefd6bc7 	ftosizd	s13, d7
  428524:	ee163a90 	fmrs	r3, s13
  428528:	e35300fa 	cmp	r3, #250	; 0xfa
  42852c:	c3a03000 	movgt	r3, #0	; 0x0
  428530:	edc06a1b 	fsts	s13, [r0, #108]
  428534:	c5c03068 	strbgt	r3, [r0, #104]
  428538:	c580306c 	strgt	r3, [r0, #108]
  42853c:	e12fff1e 	bx	lr
