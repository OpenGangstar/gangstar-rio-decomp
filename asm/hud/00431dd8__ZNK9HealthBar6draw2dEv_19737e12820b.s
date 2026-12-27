/* _ZNK9HealthBar6draw2dEv
 * HealthBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25055
 * Address: 0x00431dd8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25055
 * Status: analysis listing
 */

00431dd8 <_ZNK9HealthBar6draw2dEv>:
  431dd8:	e5903024 	ldr	r3, [r0, #36]
  431ddc:	e3130001 	tst	r3, #1	; 0x1
  431de0:	012fff1e 	bxeq	lr
  431de4:	eaffe17e 	b	42a3e4 <_ZNK5Gauge6draw2dEv>
