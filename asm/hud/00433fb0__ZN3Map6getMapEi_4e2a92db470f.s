/* _ZN3Map6getMapEi
 * Map::getMap(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12962
 * Address: 0x00433fb0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12962
 * Status: analysis listing
 */

00433fb0 <_ZN3Map6getMapEi>:
  433fb0:	e59f300c 	ldr	r3, [pc, #12]	; 433fc4 <_ZN3Map6getMapEi+0x14>
  433fb4:	e79f3003 	ldr	r3, [pc, r3]
  433fb8:	e5933000 	ldr	r3, [r3]
  433fbc:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  433fc0:	e12fff1e 	bx	lr
  433fc4:	00a537f8 	.word	0x00a537f8
