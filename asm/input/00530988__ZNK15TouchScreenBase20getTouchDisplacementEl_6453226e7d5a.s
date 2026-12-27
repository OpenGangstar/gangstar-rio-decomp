/* _ZNK15TouchScreenBase20getTouchDisplacementEl
 * TouchScreenBase::getTouchDisplacement(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8643
 * Address: 0x00530988  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8643
 * Status: analysis listing
 */

00530988 <_ZNK15TouchScreenBase20getTouchDisplacementEl>:
  530988:	e1a0c182 	lsl	ip, r2, #3
  53098c:	e1a03000 	mov	r3, r0
  530990:	e06c0302 	rsb	r0, ip, r2, lsl #6
  530994:	e0810000 	add	r0, r1, r0
  530998:	e92d0030 	push	{r4, r5}
  53099c:	e5d04034 	ldrb	r4, [r0, #52]
  5309a0:	e3540000 	cmp	r4, #0	; 0x0
  5309a4:	0a000002 	beq	5309b4 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x2c>
  5309a8:	e5d04028 	ldrb	r4, [r0, #40]
  5309ac:	e3540000 	cmp	r4, #0	; 0x0
  5309b0:	1a000006 	bne	5309d0 <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x48>
  5309b4:	e3a01000 	mov	r1, #0	; 0x0
  5309b8:	e1a02001 	mov	r2, r1
  5309bc:	e1c310b0 	strh	r1, [r3]
  5309c0:	e1a00003 	mov	r0, r3
  5309c4:	e1c320b2 	strh	r2, [r3, #2]
  5309c8:	e8bd0030 	pop	{r4, r5}
  5309cc:	e12fff1e 	bx	lr
  5309d0:	e062200c 	rsb	r2, r2, ip
  5309d4:	e2822001 	add	r2, r2, #1	; 0x1
  5309d8:	e1a04182 	lsl	r4, r2, #3
  5309dc:	e7912182 	ldr	r2, [r1, r2, lsl #3]
  5309e0:	e081c004 	add	ip, r1, r4
  5309e4:	e59c5004 	ldr	r5, [ip, #4]
  5309e8:	e1550002 	cmp	r5, r2
  5309ec:	12800010 	addne	r0, r0, #16	; 0x10
  5309f0:	11d010b4 	ldrhne	r1, [r0, #4]
  5309f4:	11d020b6 	ldrhne	r2, [r0, #6]
  5309f8:	1affffef 	bne	5309bc <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x34>
  5309fc:	e19110b4 	ldrh	r1, [r1, r4]
  530a00:	e1dc20b2 	ldrh	r2, [ip, #2]
  530a04:	e1dc40b4 	ldrh	r4, [ip, #4]
  530a08:	e1dc00b6 	ldrh	r0, [ip, #6]
  530a0c:	e0611004 	rsb	r1, r1, r4
  530a10:	e0622000 	rsb	r2, r2, r0
  530a14:	e6ff1071 	uxth	r1, r1
  530a18:	e6ff2072 	uxth	r2, r2
  530a1c:	eaffffe6 	b	5309bc <_ZNK15TouchScreenBase20getTouchDisplacementEl+0x34>
