/* _ZN10HudElement7setHandEb
 * HudElement::setHand(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20045
 * Address: 0x0041f040  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20045
 * Status: analysis listing
 */

0041f040 <_ZN10HudElement7setHandEb>:
  41f040:	e5903024 	ldr	r3, [r0, #36]
  41f044:	e3510000 	cmp	r1, #0	; 0x0
  41f048:	13833008 	orrne	r3, r3, #8	; 0x8
  41f04c:	03c33008 	biceq	r3, r3, #8	; 0x8
  41f050:	e5803024 	str	r3, [r0, #36]
  41f054:	e12fff1e 	bx	lr
