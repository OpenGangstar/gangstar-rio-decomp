/* _ZN9Character10meleeResetEv
 * Character::meleeReset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20234
 * Address: 0x0057db7c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20234
 * Status: analysis listing
 */

0057db7c <_ZN9Character10meleeResetEv>:
  57db7c:	e3a03000 	mov	r3, #0	; 0x0
  57db80:	e3e02000 	mvn	r2, #0	; 0x0
  57db84:	e5c035ec 	strb	r3, [r0, #1516]
  57db88:	e58025f4 	str	r2, [r0, #1524]
  57db8c:	e58035f0 	str	r3, [r0, #1520]
  57db90:	e12fff1e 	bx	lr
