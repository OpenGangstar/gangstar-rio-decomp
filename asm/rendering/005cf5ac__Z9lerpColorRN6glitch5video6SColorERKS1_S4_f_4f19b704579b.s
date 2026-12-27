/* _Z9lerpColorRN6glitch5video6SColorERKS1_S4_f
 * lerpColor(glitch::video::SColor&, glitch::video::SColor const&, glitch::video::SColor const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2022
 * Address: 0x005cf5ac  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2022
 * Status: analysis listing
 */

005cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>:
  5cf5ac:	e5d2c003 	ldrb	ip, [r2, #3]
  5cf5b0:	ee073a90 	fmsr	s15, r3
  5cf5b4:	e5d13003 	ldrb	r3, [r1, #3]
  5cf5b8:	ee063a10 	fmsr	s12, r3
  5cf5bc:	eeb87ac6 	fsitos	s14, s12
  5cf5c0:	e063c00c 	rsb	ip, r3, ip
  5cf5c4:	ee06ca90 	fmsr	s13, ip
  5cf5c8:	eef86ae6 	fsitos	s13, s13
  5cf5cc:	ee077aa6 	fmacs	s14, s15, s13
  5cf5d0:	eebc7ac7 	ftouizs	s14, s14
  5cf5d4:	ee173a10 	fmrs	r3, s14
  5cf5d8:	e5c03003 	strb	r3, [r0, #3]
  5cf5dc:	e5d13000 	ldrb	r3, [r1]
  5cf5e0:	ee063a10 	fmsr	s12, r3
  5cf5e4:	e5d2c000 	ldrb	ip, [r2]
  5cf5e8:	eeb87ac6 	fsitos	s14, s12
  5cf5ec:	e063c00c 	rsb	ip, r3, ip
  5cf5f0:	ee06ca90 	fmsr	s13, ip
  5cf5f4:	eef86ae6 	fsitos	s13, s13
  5cf5f8:	ee077aa6 	fmacs	s14, s15, s13
  5cf5fc:	eebc7ac7 	ftouizs	s14, s14
  5cf600:	ee173a10 	fmrs	r3, s14
  5cf604:	e5c03000 	strb	r3, [r0]
  5cf608:	e5d13001 	ldrb	r3, [r1, #1]
  5cf60c:	ee063a10 	fmsr	s12, r3
  5cf610:	e5d2c001 	ldrb	ip, [r2, #1]
  5cf614:	eeb87ac6 	fsitos	s14, s12
  5cf618:	e063c00c 	rsb	ip, r3, ip
  5cf61c:	ee06ca90 	fmsr	s13, ip
  5cf620:	eef86ae6 	fsitos	s13, s13
  5cf624:	ee077aa6 	fmacs	s14, s15, s13
  5cf628:	eebc7ac7 	ftouizs	s14, s14
  5cf62c:	ee173a10 	fmrs	r3, s14
  5cf630:	e5c03001 	strb	r3, [r0, #1]
  5cf634:	e5d13002 	ldrb	r3, [r1, #2]
  5cf638:	ee063a10 	fmsr	s12, r3
  5cf63c:	e5d22002 	ldrb	r2, [r2, #2]
  5cf640:	eeb87ac6 	fsitos	s14, s12
  5cf644:	e0632002 	rsb	r2, r3, r2
  5cf648:	ee062a90 	fmsr	s13, r2
  5cf64c:	eef86ae6 	fsitos	s13, s13
  5cf650:	ee077aa6 	fmacs	s14, s15, s13
  5cf654:	eebc7ac7 	ftouizs	s14, s14
  5cf658:	ee173a10 	fmrs	r3, s14
  5cf65c:	e5c03002 	strb	r3, [r0, #2]
  5cf660:	e12fff1e 	bx	lr
