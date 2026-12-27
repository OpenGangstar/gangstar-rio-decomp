/* _ZNK8ThrowBar6draw2dEv
 * ThrowBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3228
 * Address: 0x0043bf6c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3228
 * Status: analysis listing
 */

0043bf6c <_ZNK8ThrowBar6draw2dEv>:
  43bf6c:	e5903024 	ldr	r3, [r0, #36]
  43bf70:	e3130001 	tst	r3, #1	; 0x1
  43bf74:	012fff1e 	bxeq	lr
  43bf78:	eaffb919 	b	42a3e4 <_ZNK5Gauge6draw2dEv>
