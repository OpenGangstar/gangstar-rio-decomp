/* _ZNK13CameraManager9getCameraEv
 * CameraManager::getCamera() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28530
 * Address: 0x00503fb8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 28530
 * Status: analysis listing
 */

00503fb8 <_ZNK13CameraManager9getCameraEv>:
  503fb8:	e590202c 	ldr	r2, [r0, #44]
  503fbc:	e590301c 	ldr	r3, [r0, #28]
  503fc0:	e1530002 	cmp	r3, r2
  503fc4:	05930100 	ldreq	r0, [r3, #256]
  503fc8:	15900004 	ldrne	r0, [r0, #4]
  503fcc:	e12fff1e 	bx	lr
