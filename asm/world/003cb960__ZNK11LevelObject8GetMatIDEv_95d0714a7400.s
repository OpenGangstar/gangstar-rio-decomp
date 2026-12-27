/* _ZNK11LevelObject8GetMatIDEv
 * LevelObject::GetMatID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33168
 * Address: 0x003cb960  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 33168
 * Status: analysis listing
 */

003cb960 <_ZNK11LevelObject8GetMatIDEv>:
  3cb960:	e590302c 	ldr	r3, [r0, #44]
  3cb964:	e5933094 	ldr	r3, [r3, #148]
  3cb968:	e5d30002 	ldrb	r0, [r3, #2]
  3cb96c:	e2000007 	and	r0, r0, #7	; 0x7
  3cb970:	e12fff1e 	bx	lr
