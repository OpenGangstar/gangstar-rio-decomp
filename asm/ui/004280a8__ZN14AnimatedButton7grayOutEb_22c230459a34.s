/* _ZN14AnimatedButton7grayOutEb
 * AnimatedButton::grayOut(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23664
 * Address: 0x004280a8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 23664
 * Status: analysis listing
 */

004280a8 <_ZN14AnimatedButton7grayOutEb>:
  4280a8:	e5903024 	ldr	r3, [r0, #36]
  4280ac:	e3510000 	cmp	r1, #0	; 0x0
  4280b0:	13833020 	orrne	r3, r3, #32	; 0x20
  4280b4:	03c33020 	biceq	r3, r3, #32	; 0x20
  4280b8:	e5803024 	str	r3, [r0, #36]
  4280bc:	e12fff1e 	bx	lr
