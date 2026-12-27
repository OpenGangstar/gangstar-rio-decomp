/* _ZN7Vehicle14enableSkinningEb
 * Vehicle::enableSkinning(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6821
 * Address: 0x006251c8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6821
 * Status: analysis listing
 */

006251c8 <_ZN7Vehicle14enableSkinningEb>:
  6251c8:	e5900150 	ldr	r0, [r0, #336]
  6251cc:	e3500000 	cmp	r0, #0	; 0x0
  6251d0:	012fff1e 	bxeq	lr
  6251d4:	ea06aa6f 	b	7cfb98 <_ZN6glitch7collada21CSkinnedMeshSceneNode20setIsSkinningEnabledEb>
