/* _ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEE
 * SunOcclusionManager::GetVolume(glitch::core::vector3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12756
 * Address: 0x00512d30  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 12756
 * Status: analysis listing
 */

00512d30 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEE>:
  512d30:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  512d34:	e24dd00c 	sub	sp, sp, #12	; 0xc
  512d38:	e28d2004 	add	r2, sp, #4	; 0x4
  512d3c:	e3a03000 	mov	r3, #0	; 0x0
  512d40:	eb000001 	bl	512d4c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume>
  512d44:	e28dd00c 	add	sp, sp, #12	; 0xc
  512d48:	e8bd8000 	pop	{pc}
