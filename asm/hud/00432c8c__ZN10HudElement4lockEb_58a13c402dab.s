/* _ZN10HudElement4lockEb
 * HudElement::lock(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1007
 * Address: 0x00432c8c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1007
 * Status: analysis listing
 */

00432c8c <_ZN10HudElement4lockEb>:
  432c8c:	e5903024 	ldr	r3, [r0, #36]
  432c90:	e3510000 	cmp	r1, #0	; 0x0
  432c94:	13833040 	orrne	r3, r3, #64	; 0x40
  432c98:	03c33040 	biceq	r3, r3, #64	; 0x40
  432c9c:	e5803024 	str	r3, [r0, #36]
  432ca0:	e12fff1e 	bx	lr
