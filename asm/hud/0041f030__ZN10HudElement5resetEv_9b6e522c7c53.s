/* _ZN10HudElement5resetEv
 * HudElement::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33030
 * Address: 0x0041f030  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33030
 * Status: analysis listing
 */

0041f030 <_ZN10HudElement5resetEv>:
  41f030:	e5903024 	ldr	r3, [r0, #36]
  41f034:	e3c33002 	bic	r3, r3, #2	; 0x2
  41f038:	e5803024 	str	r3, [r0, #36]
  41f03c:	e12fff1e 	bx	lr
