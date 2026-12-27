/* _ZNK10HudElement9isVisibleEv
 * HudElement::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33766
 * Address: 0x0041f00c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33766
 * Status: analysis listing
 */

0041f00c <_ZNK10HudElement9isVisibleEv>:
  41f00c:	e5900024 	ldr	r0, [r0, #36]
  41f010:	e2000001 	and	r0, r0, #1	; 0x1
  41f014:	e12fff1e 	bx	lr
