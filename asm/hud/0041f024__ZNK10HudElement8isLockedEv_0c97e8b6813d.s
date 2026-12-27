/* _ZNK10HudElement8isLockedEv
 * HudElement::isLocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8760
 * Address: 0x0041f024  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8760
 * Status: analysis listing
 */

0041f024 <_ZNK10HudElement8isLockedEv>:
  41f024:	e5900024 	ldr	r0, [r0, #36]
  41f028:	e7e00350 	ubfx	r0, r0, #6, #1
  41f02c:	e12fff1e 	bx	lr
