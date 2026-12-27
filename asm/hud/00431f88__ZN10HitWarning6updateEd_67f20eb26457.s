/* _ZN10HitWarning6updateEd
 * HitWarning::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34628
 * Address: 0x00431f88  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34628
 * Status: analysis listing
 */

00431f88 <_ZN10HitWarning6updateEd>:
  431f88:	ed9f7b14 	vldr	d7, [pc, #80]	; 431fe0 <_ZN10HitWarning6updateEd+0x58>
  431f8c:	ec432b16 	vmov	d6, r2, r3
  431f90:	e5902068 	ldr	r2, [r0, #104]
  431f94:	ee267b07 	fmuld	d7, d6, d7
  431f98:	e3520000 	cmp	r2, #0	; 0x0
  431f9c:	eefd6bc7 	ftosizd	s13, d7
  431fa0:	ee163a90 	fmrs	r3, s13
  431fa4:	c0632002 	rsbgt	r2, r3, r2
  431fa8:	c5802068 	strgt	r2, [r0, #104]
  431fac:	e590206c 	ldr	r2, [r0, #108]
  431fb0:	e3520000 	cmp	r2, #0	; 0x0
  431fb4:	c0632002 	rsbgt	r2, r3, r2
  431fb8:	c580206c 	strgt	r2, [r0, #108]
  431fbc:	e5902070 	ldr	r2, [r0, #112]
  431fc0:	e3520000 	cmp	r2, #0	; 0x0
  431fc4:	c0632002 	rsbgt	r2, r3, r2
  431fc8:	c5802070 	strgt	r2, [r0, #112]
  431fcc:	e5902074 	ldr	r2, [r0, #116]
  431fd0:	e3520000 	cmp	r2, #0	; 0x0
  431fd4:	c0633002 	rsbgt	r3, r3, r2
  431fd8:	c5803074 	strgt	r3, [r0, #116]
  431fdc:	e12fff1e 	bx	lr
  431fe0:	80000000 	.word	0x80000000
  431fe4:	3fe051eb 	.word	0x3fe051eb
