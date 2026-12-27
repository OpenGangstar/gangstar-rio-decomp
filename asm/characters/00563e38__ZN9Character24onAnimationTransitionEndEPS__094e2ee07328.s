/* _ZN9Character24onAnimationTransitionEndEPS_
 * Character::onAnimationTransitionEnd(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31561
 * Address: 0x00563e38  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31561
 * Status: analysis listing
 */

00563e38 <_ZN9Character24onAnimationTransitionEndEPS_>:
  563e38:	e5903494 	ldr	r3, [r0, #1172]
  563e3c:	e35300b2 	cmp	r3, #178	; 0xb2
  563e40:	0a000002 	beq	563e50 <_ZN9Character24onAnimationTransitionEndEPS_+0x18>
  563e44:	da000004 	ble	563e5c <_ZN9Character24onAnimationTransitionEndEPS_+0x24>
  563e48:	e35300cd 	cmp	r3, #205	; 0xcd
  563e4c:	112fff1e 	bxne	lr
  563e50:	e3a03001 	mov	r3, #1	; 0x1
  563e54:	e5c03ab8 	strb	r3, [r0, #2744]
  563e58:	e12fff1e 	bx	lr
  563e5c:	e2433002 	sub	r3, r3, #2	; 0x2
  563e60:	e3530004 	cmp	r3, #4	; 0x4
  563e64:	93a03001 	movls	r3, #1	; 0x1
  563e68:	95c03ab8 	strbls	r3, [r0, #2744]
  563e6c:	e12fff1e 	bx	lr
