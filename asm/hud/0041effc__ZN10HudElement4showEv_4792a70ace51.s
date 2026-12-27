/* _ZN10HudElement4showEv
 * HudElement::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15932
 * Address: 0x0041effc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15932
 * Status: analysis listing
 */

0041effc <_ZN10HudElement4showEv>:
  41effc:	e5903024 	ldr	r3, [r0, #36]
  41f000:	e3833001 	orr	r3, r3, #1	; 0x1
  41f004:	e5803024 	str	r3, [r0, #36]
  41f008:	e12fff1e 	bx	lr
