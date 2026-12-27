/* _ZN10HudElement8SetFrameEi
 * HudElement::SetFrame(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14701
 * Address: 0x00432cac  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14701
 * Status: analysis listing
 */

00432cac <_ZN10HudElement8SetFrameEi>:
  432cac:	e1a0c001 	mov	ip, r1
  432cb0:	e1a02001 	mov	r2, r1
  432cb4:	e580c030 	str	ip, [r0, #48]
  432cb8:	e2801058 	add	r1, r0, #88	; 0x58
  432cbc:	eafffe05 	b	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
