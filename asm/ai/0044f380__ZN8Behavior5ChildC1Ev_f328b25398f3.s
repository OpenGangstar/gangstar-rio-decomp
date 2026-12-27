/* _ZN8Behavior5ChildC1Ev
 * Behavior::Child::Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18578
 * Address: 0x0044f380  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 18578
 * Status: analysis listing
 */

0044f380 <_ZN8Behavior5ChildC1Ev>:
  44f380:	e3a02000 	mov	r2, #0	; 0x0
  44f384:	e3e01000 	mvn	r1, #0	; 0x0
  44f388:	e5802010 	str	r2, [r0, #16]
  44f38c:	e5801004 	str	r1, [r0, #4]
  44f390:	e5801000 	str	r1, [r0]
  44f394:	e5802008 	str	r2, [r0, #8]
  44f398:	e580200c 	str	r2, [r0, #12]
  44f39c:	e12fff1e 	bx	lr
