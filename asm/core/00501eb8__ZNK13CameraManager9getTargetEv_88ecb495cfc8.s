/* _ZNK13CameraManager9getTargetEv
 * CameraManager::getTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33200
 * Address: 0x00501eb8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 33200
 * Status: analysis listing
 */

00501eb8 <_ZNK13CameraManager9getTargetEv>:
  501eb8:	e590001c 	ldr	r0, [r0, #28]
  501ebc:	e3500000 	cmp	r0, #0	; 0x0
  501ec0:	15900004 	ldrne	r0, [r0, #4]
  501ec4:	e12fff1e 	bx	lr
