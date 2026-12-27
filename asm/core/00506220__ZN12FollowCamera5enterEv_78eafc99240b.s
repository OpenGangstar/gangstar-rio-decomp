/* _ZN12FollowCamera5enterEv
 * FollowCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11693
 * Address: 0x00506220  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 11693
 * Status: analysis listing
 */

00506220 <_ZN12FollowCamera5enterEv>:
  506220:	e5903004 	ldr	r3, [r0, #4]
  506224:	e3530000 	cmp	r3, #0	; 0x0
  506228:	13a02001 	movne	r2, #1	; 0x1
  50622c:	15c32557 	strbne	r2, [r3, #1367]
  506230:	e3a03001 	mov	r3, #1	; 0x1
  506234:	e5c03020 	strb	r3, [r0, #32]
  506238:	e12fff1e 	bx	lr
