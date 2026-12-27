/* _ZNK11LevelObject8GetTriIDEv
 * LevelObject::GetTriID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19948
 * Address: 0x003cb974  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 19948
 * Status: analysis listing
 */

003cb974 <_ZNK11LevelObject8GetTriIDEv>:
  3cb974:	e590302c 	ldr	r3, [r0, #44]
  3cb978:	e5933094 	ldr	r3, [r3, #148]
  3cb97c:	e1d300b0 	ldrh	r0, [r3]
  3cb980:	e1a000a0 	lsr	r0, r0, #1
  3cb984:	e12fff1e 	bx	lr
