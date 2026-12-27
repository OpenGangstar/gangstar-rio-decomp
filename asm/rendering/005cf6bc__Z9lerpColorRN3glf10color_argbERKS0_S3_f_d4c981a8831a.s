/* _Z9lerpColorRN3glf10color_argbERKS0_S3_f
 * lerpColor(glf::color_argb&, glf::color_argb const&, glf::color_argb const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17161
 * Address: 0x005cf6bc  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17161
 * Status: analysis listing
 */

005cf6bc <_Z9lerpColorRN3glf10color_argbERKS0_S3_f>:
  5cf6bc:	e5d2c000 	ldrb	ip, [r2]
  5cf6c0:	ee073a90 	fmsr	s15, r3
  5cf6c4:	e5d13000 	ldrb	r3, [r1]
  5cf6c8:	ee063a10 	fmsr	s12, r3
  5cf6cc:	eeb87ac6 	fsitos	s14, s12
  5cf6d0:	e063c00c 	rsb	ip, r3, ip
  5cf6d4:	ee06ca90 	fmsr	s13, ip
  5cf6d8:	eef86ae6 	fsitos	s13, s13
  5cf6dc:	ee077aa6 	fmacs	s14, s15, s13
  5cf6e0:	eebc7ac7 	ftouizs	s14, s14
  5cf6e4:	ee173a10 	fmrs	r3, s14
  5cf6e8:	e5c03000 	strb	r3, [r0]
  5cf6ec:	e5d13001 	ldrb	r3, [r1, #1]
  5cf6f0:	ee063a10 	fmsr	s12, r3
  5cf6f4:	e5d2c001 	ldrb	ip, [r2, #1]
  5cf6f8:	eeb87ac6 	fsitos	s14, s12
  5cf6fc:	e063c00c 	rsb	ip, r3, ip
  5cf700:	ee06ca90 	fmsr	s13, ip
  5cf704:	eef86ae6 	fsitos	s13, s13
  5cf708:	ee077aa6 	fmacs	s14, s15, s13
  5cf70c:	eebc7ac7 	ftouizs	s14, s14
  5cf710:	ee173a10 	fmrs	r3, s14
  5cf714:	e5c03001 	strb	r3, [r0, #1]
  5cf718:	e5d13002 	ldrb	r3, [r1, #2]
  5cf71c:	ee063a10 	fmsr	s12, r3
  5cf720:	e5d2c002 	ldrb	ip, [r2, #2]
  5cf724:	eeb87ac6 	fsitos	s14, s12
  5cf728:	e063c00c 	rsb	ip, r3, ip
  5cf72c:	ee06ca90 	fmsr	s13, ip
  5cf730:	eef86ae6 	fsitos	s13, s13
  5cf734:	ee077aa6 	fmacs	s14, s15, s13
  5cf738:	eebc7ac7 	ftouizs	s14, s14
  5cf73c:	ee173a10 	fmrs	r3, s14
  5cf740:	e5c03002 	strb	r3, [r0, #2]
  5cf744:	e5d13003 	ldrb	r3, [r1, #3]
  5cf748:	ee063a10 	fmsr	s12, r3
  5cf74c:	e5d22003 	ldrb	r2, [r2, #3]
  5cf750:	eeb87ac6 	fsitos	s14, s12
  5cf754:	e0632002 	rsb	r2, r3, r2
  5cf758:	ee062a90 	fmsr	s13, r2
  5cf75c:	eef86ae6 	fsitos	s13, s13
  5cf760:	ee077aa6 	fmacs	s14, s15, s13
  5cf764:	eebc7ac7 	ftouizs	s14, s14
  5cf768:	ee173a10 	fmrs	r3, s14
  5cf76c:	e5c03003 	strb	r3, [r0, #3]
  5cf770:	e12fff1e 	bx	lr
