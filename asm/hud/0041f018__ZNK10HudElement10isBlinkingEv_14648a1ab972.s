/* _ZNK10HudElement10isBlinkingEv
 * HudElement::isBlinking() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5988
 * Address: 0x0041f018  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5988
 * Status: analysis listing
 */

0041f018 <_ZNK10HudElement10isBlinkingEv>:
  41f018:	e5900024 	ldr	r0, [r0, #36]
  41f01c:	e7e00250 	ubfx	r0, r0, #4, #1
  41f020:	e12fff1e 	bx	lr
