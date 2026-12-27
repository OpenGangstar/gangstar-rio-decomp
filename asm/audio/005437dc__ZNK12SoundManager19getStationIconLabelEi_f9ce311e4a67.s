/* _ZNK12SoundManager19getStationIconLabelEi
 * SoundManager::getStationIconLabel(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6081
 * Address: 0x005437dc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 6081
 * Status: analysis listing
 */

005437dc <_ZNK12SoundManager19getStationIconLabelEi>:
  5437dc:	e1a03000 	mov	r3, r0
  5437e0:	e3710001 	cmn	r1, #1	; 0x1
  5437e4:	e28000ec 	add	r0, r0, #236	; 0xec
  5437e8:	059310c0 	ldreq	r1, [r3, #192]
  5437ec:	eaffef2c 	b	53f4a4 <_ZNK22RadioStationController13getIconAnimIdEi>
