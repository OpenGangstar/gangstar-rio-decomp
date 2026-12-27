/* _Z24NormalizeDiscountPercentd
 * NormalizeDiscountPercent(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4406
 * Address: 0x005992e0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:NormalizeDiscountPercent
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4406
 * Status: analysis listing
 */

005992e0 <_Z24NormalizeDiscountPercentd>:
  5992e0:	ec410b17 	vmov	d7, r0, r1
  5992e4:	eefd6bc7 	ftosizd	s13, d7
  5992e8:	e3063667 	movw	r3, #26215	; 0x6667
  5992ec:	e3463666 	movt	r3, #26214	; 0x6666
  5992f0:	ee162a90 	fmrs	r2, s13
  5992f4:	e0c01293 	smull	r1, r0, r3, r2
  5992f8:	e1a02fc2 	asr	r2, r2, #31
  5992fc:	e06200c0 	rsb	r0, r2, r0, asr #1
  599300:	e0800100 	add	r0, r0, r0, lsl #2
  599304:	e2803002 	add	r3, r0, #2	; 0x2
  599308:	ee063a10 	fmsr	s12, r3
  59930c:	eeb86bc6 	fsitod	d6, s12
  599310:	eeb46bc7 	fcmped	d6, d7
  599314:	eef1fa10 	fmstat
  599318:	b2800005 	addlt	r0, r0, #5	; 0x5
  59931c:	e12fff1e 	bx	lr
