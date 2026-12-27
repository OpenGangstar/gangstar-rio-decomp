/* _ZNK10HudElement5getXYERiS0_
 * HudElement::getXY(int&, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11421
 * Address: 0x00432d3c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11421
 * Status: analysis listing
 */

00432d3c <_ZNK10HudElement5getXYERiS0_>:
  432d3c:	e590c01c 	ldr	ip, [r0, #28]
  432d40:	e5903014 	ldr	r3, [r0, #20]
  432d44:	e08c3003 	add	r3, ip, r3
  432d48:	e5813000 	str	r3, [r1]
  432d4c:	e5903018 	ldr	r3, [r0, #24]
  432d50:	e5901020 	ldr	r1, [r0, #32]
  432d54:	e0813003 	add	r3, r1, r3
  432d58:	e5823000 	str	r3, [r2]
  432d5c:	e12fff1e 	bx	lr
