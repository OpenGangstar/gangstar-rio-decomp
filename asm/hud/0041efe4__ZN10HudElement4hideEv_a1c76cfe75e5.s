/* _ZN10HudElement4hideEv
 * HudElement::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13132
 * Address: 0x0041efe4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13132
 * Status: analysis listing
 */

0041efe4 <_ZN10HudElement4hideEv>:
  41efe4:	e5903024 	ldr	r3, [r0, #36]
  41efe8:	e3a02000 	mov	r2, #0	; 0x0
  41efec:	e5c02028 	strb	r2, [r0, #40]
  41eff0:	e3c33003 	bic	r3, r3, #3	; 0x3
  41eff4:	e5803024 	str	r3, [r0, #36]
  41eff8:	e12fff1e 	bx	lr
