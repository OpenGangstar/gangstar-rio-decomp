/* _ZN9Character12isTargetableEv
 * Character::isTargetable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18159
 * Address: 0x005605e0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 18159
 * Status: analysis listing
 */

005605e0 <_ZN9Character12isTargetableEv>:
  5605e0:	e5900008 	ldr	r0, [r0, #8]
  5605e4:	e7e00150 	ubfx	r0, r0, #2, #1
  5605e8:	e12fff1e 	bx	lr
