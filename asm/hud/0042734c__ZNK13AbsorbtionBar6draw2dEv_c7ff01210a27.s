/* _ZNK13AbsorbtionBar6draw2dEv
 * AbsorbtionBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2260
 * Address: 0x0042734c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2260
 * Status: analysis listing
 */

0042734c <_ZNK13AbsorbtionBar6draw2dEv>:
  42734c:	e5903024 	ldr	r3, [r0, #36]
  427350:	e3130001 	tst	r3, #1	; 0x1
  427354:	012fff1e 	bxeq	lr
  427358:	ea000c21 	b	42a3e4 <_ZNK5Gauge6draw2dEv>
