/* _ZNK11LevelObject9GetMeshIDEv
 * LevelObject::GetMeshID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22517
 * Address: 0x003cb94c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 22517
 * Status: analysis listing
 */

003cb94c <_ZNK11LevelObject9GetMeshIDEv>:
  3cb94c:	e590302c 	ldr	r3, [r0, #44]
  3cb950:	e5933094 	ldr	r3, [r3, #148]
  3cb954:	e1d300b2 	ldrh	r0, [r3, #2]
  3cb958:	e1a001a0 	lsr	r0, r0, #3
  3cb95c:	e12fff1e 	bx	lr
