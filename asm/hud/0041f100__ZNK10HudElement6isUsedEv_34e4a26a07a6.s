/* _ZNK10HudElement6isUsedEv
 * HudElement::isUsed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17377
 * Address: 0x0041f100  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17377
 * Status: analysis listing
 */

0041f100 <_ZNK10HudElement6isUsedEv>:
  41f100:	e5900024 	ldr	r0, [r0, #36]
  41f104:	e7e000d0 	ubfx	r0, r0, #1, #1
  41f108:	e12fff1e 	bx	lr
