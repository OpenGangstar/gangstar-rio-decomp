/* _ZN9Character10resetBurstEv
 * Character::resetBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28717
 * Address: 0x00579728  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28717
 * Status: analysis listing
 */

00579728 <_ZN9Character10resetBurstEv>:
  579728:	e3a03000 	mov	r3, #0	; 0x0
  57972c:	e5803a20 	str	r3, [r0, #2592]
  579730:	e58039d8 	str	r3, [r0, #2520]
  579734:	e58039dc 	str	r3, [r0, #2524]
  579738:	e58039e0 	str	r3, [r0, #2528]
  57973c:	e12fff1e 	bx	lr
