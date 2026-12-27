/* _ZNK6Weapon8isDoubleEv
 * Weapon::isDouble() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5098
 * Address: 0x00449dd4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5098
 * Status: analysis listing
 */

00449dd4 <_ZNK6Weapon8isDoubleEv>:
  449dd4:	e59000d4 	ldr	r0, [r0, #212]
  449dd8:	e7e002d0 	ubfx	r0, r0, #5, #1
  449ddc:	e12fff1e 	bx	lr
