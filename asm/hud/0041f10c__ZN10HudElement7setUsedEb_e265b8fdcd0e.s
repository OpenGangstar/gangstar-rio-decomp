/* _ZN10HudElement7setUsedEb
 * HudElement::setUsed(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 125
 * Address: 0x0041f10c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 125
 * Status: analysis listing
 */

0041f10c <_ZN10HudElement7setUsedEb>:
  41f10c:	e5903024 	ldr	r3, [r0, #36]
  41f110:	e3510000 	cmp	r1, #0	; 0x0
  41f114:	13833002 	orrne	r3, r3, #2	; 0x2
  41f118:	03c33002 	biceq	r3, r3, #2	; 0x2
  41f11c:	e5803024 	str	r3, [r0, #36]
  41f120:	e12fff1e 	bx	lr
