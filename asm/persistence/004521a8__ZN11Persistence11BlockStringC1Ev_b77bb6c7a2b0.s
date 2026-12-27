/* _ZN11Persistence11BlockStringC1Ev
 * Persistence::BlockString::BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26682
 * Address: 0x004521a8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 26682
 * Status: analysis listing
 */

004521a8 <_ZN11Persistence11BlockStringC1Ev>:
  4521a8:	e59f3024 	ldr	r3, [pc, #36]	; 4521d4 <_ZN11Persistence11BlockStringC1Ev+0x2c>
  4521ac:	e59f1024 	ldr	r1, [pc, #36]	; 4521d8 <_ZN11Persistence11BlockStringC1Ev+0x30>
  4521b0:	e59f2024 	ldr	r2, [pc, #36]	; 4521dc <_ZN11Persistence11BlockStringC1Ev+0x34>
  4521b4:	e08f3003 	add	r3, pc, r3
  4521b8:	e7931001 	ldr	r1, [r3, r1]
  4521bc:	e7932002 	ldr	r2, [r3, r2]
  4521c0:	e2811008 	add	r1, r1, #8	; 0x8
  4521c4:	e5801000 	str	r1, [r0]
  4521c8:	e282200c 	add	r2, r2, #12	; 0xc
  4521cc:	e580200c 	str	r2, [r0, #12]
  4521d0:	e12fff1e 	bx	lr
  4521d4:	00a332f0 	.word	0x00a332f0
  4521d8:	00000adc 	.word	0x00000adc
  4521dc:	000041b8 	.word	0x000041b8
