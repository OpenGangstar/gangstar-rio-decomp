/* _ZN13CameraManager9setTargetEP11LevelObject
 * CameraManager::setTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21035
 * Address: 0x00501ea8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 21035
 * Status: analysis listing
 */

00501ea8 <_ZN13CameraManager9setTargetEP11LevelObject>:
  501ea8:	e590301c 	ldr	r3, [r0, #28]
  501eac:	e3530000 	cmp	r3, #0	; 0x0
  501eb0:	15831004 	strne	r1, [r3, #4]
  501eb4:	e12fff1e 	bx	lr
