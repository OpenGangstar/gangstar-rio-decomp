/* _ZNK8ArmorBar6draw2dEv
 * ArmorBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21476
 * Address: 0x004283a8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21476
 * Status: analysis listing
 */

004283a8 <_ZNK8ArmorBar6draw2dEv>:
  4283a8:	e5903024 	ldr	r3, [r0, #36]
  4283ac:	e3130001 	tst	r3, #1	; 0x1
  4283b0:	012fff1e 	bxeq	lr
  4283b4:	ea00080a 	b	42a3e4 <_ZNK5Gauge6draw2dEv>
