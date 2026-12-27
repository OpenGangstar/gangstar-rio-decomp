/* _ZN12GSDisclaimerC1Ev
 * GSDisclaimer::GSDisclaimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19775
 * Address: 0x003bf894  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSDisclaimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19775
 * Status: analysis listing
 */

003bf894 <_ZN12GSDisclaimerC1Ev>:
  3bf894:	e59f3024 	ldr	r3, [pc, #36]	; 3bf8c0 <_ZN12GSDisclaimerC1Ev+0x2c>
  3bf898:	e3a0c000 	mov	ip, #0	; 0x0
  3bf89c:	e59f1020 	ldr	r1, [pc, #32]	; 3bf8c4 <_ZN12GSDisclaimerC1Ev+0x30>
  3bf8a0:	e08f3003 	add	r3, pc, r3
  3bf8a4:	e580c004 	str	ip, [r0, #4]
  3bf8a8:	e3a0c001 	mov	ip, #1	; 0x1
  3bf8ac:	e5c0c008 	strb	ip, [r0, #8]
  3bf8b0:	e7931001 	ldr	r1, [r3, r1]
  3bf8b4:	e2811008 	add	r1, r1, #8	; 0x8
  3bf8b8:	e5801000 	str	r1, [r0]
  3bf8bc:	e12fff1e 	bx	lr
  3bf8c0:	00ac5c04 	.word	0x00ac5c04
  3bf8c4:	000013cc 	.word	0x000013cc
