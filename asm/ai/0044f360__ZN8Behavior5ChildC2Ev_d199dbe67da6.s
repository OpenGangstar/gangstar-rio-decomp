/* _ZN8Behavior5ChildC2Ev
 * Behavior::Child::Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21008
 * Address: 0x0044f360  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 21008
 * Status: analysis listing
 */

0044f360 <_ZN8Behavior5ChildC2Ev>:
  44f360:	e3a02000 	mov	r2, #0	; 0x0
  44f364:	e3e01000 	mvn	r1, #0	; 0x0
  44f368:	e5802010 	str	r2, [r0, #16]
  44f36c:	e5801004 	str	r1, [r0, #4]
  44f370:	e5801000 	str	r1, [r0]
  44f374:	e5802008 	str	r2, [r0, #8]
  44f378:	e580200c 	str	r2, [r0, #12]
  44f37c:	e12fff1e 	bx	lr
