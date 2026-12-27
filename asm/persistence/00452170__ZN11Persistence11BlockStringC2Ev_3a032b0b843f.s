/* _ZN11Persistence11BlockStringC2Ev
 * Persistence::BlockString::BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33905
 * Address: 0x00452170  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 33905
 * Status: analysis listing
 */

00452170 <_ZN11Persistence11BlockStringC2Ev>:
  452170:	e59f3024 	ldr	r3, [pc, #36]	; 45219c <_ZN11Persistence11BlockStringC2Ev+0x2c>
  452174:	e59f1024 	ldr	r1, [pc, #36]	; 4521a0 <_ZN11Persistence11BlockStringC2Ev+0x30>
  452178:	e59f2024 	ldr	r2, [pc, #36]	; 4521a4 <_ZN11Persistence11BlockStringC2Ev+0x34>
  45217c:	e08f3003 	add	r3, pc, r3
  452180:	e7931001 	ldr	r1, [r3, r1]
  452184:	e7932002 	ldr	r2, [r3, r2]
  452188:	e2811008 	add	r1, r1, #8	; 0x8
  45218c:	e5801000 	str	r1, [r0]
  452190:	e282200c 	add	r2, r2, #12	; 0xc
  452194:	e580200c 	str	r2, [r0, #12]
  452198:	e12fff1e 	bx	lr
  45219c:	00a33328 	.word	0x00a33328
  4521a0:	00000adc 	.word	0x00000adc
  4521a4:	000041b8 	.word	0x000041b8
