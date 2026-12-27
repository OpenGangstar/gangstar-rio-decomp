/* _ZN13CameraManager9setLookAtERKN6glitch4core8vector3dIfEE
 * CameraManager::setLookAt(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7126
 * Address: 0x005021a0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 7126
 * Status: analysis listing
 */

005021a0 <_ZN13CameraManager9setLookAtERKN6glitch4core8vector3dIfEE>:
  5021a0:	e590001c 	ldr	r0, [r0, #28]
  5021a4:	e3500000 	cmp	r0, #0	; 0x0
  5021a8:	012fff1e 	bxeq	lr
  5021ac:	eafffbc5 	b	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
