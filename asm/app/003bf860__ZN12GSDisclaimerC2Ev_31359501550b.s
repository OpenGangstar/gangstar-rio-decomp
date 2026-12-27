/* _ZN12GSDisclaimerC2Ev
 * GSDisclaimer::GSDisclaimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13482
 * Address: 0x003bf860  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSDisclaimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13482
 * Status: analysis listing
 */

003bf860 <_ZN12GSDisclaimerC2Ev>:
  3bf860:	e59f3024 	ldr	r3, [pc, #36]	; 3bf88c <_ZN12GSDisclaimerC2Ev+0x2c>
  3bf864:	e3a0c000 	mov	ip, #0	; 0x0
  3bf868:	e59f1020 	ldr	r1, [pc, #32]	; 3bf890 <_ZN12GSDisclaimerC2Ev+0x30>
  3bf86c:	e08f3003 	add	r3, pc, r3
  3bf870:	e580c004 	str	ip, [r0, #4]
  3bf874:	e3a0c001 	mov	ip, #1	; 0x1
  3bf878:	e5c0c008 	strb	ip, [r0, #8]
  3bf87c:	e7931001 	ldr	r1, [r3, r1]
  3bf880:	e2811008 	add	r1, r1, #8	; 0x8
  3bf884:	e5801000 	str	r1, [r0]
  3bf888:	e12fff1e 	bx	lr
  3bf88c:	00ac5c38 	.word	0x00ac5c38
  3bf890:	000013cc 	.word	0x000013cc
