/* _ZNK11LevelObject9isEnabledEv
 * LevelObject::isEnabled() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6887
 * Address: 0x003cc1f4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 6887
 * Status: analysis listing
 */

003cc1f4 <_ZNK11LevelObject9isEnabledEv>:
  3cc1f4:	e5900008 	ldr	r0, [r0, #8]
  3cc1f8:	e2000001 	and	r0, r0, #1	; 0x1
  3cc1fc:	e12fff1e 	bx	lr
