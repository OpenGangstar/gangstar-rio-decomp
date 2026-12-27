/* _ZNK6Weapon20isNotUseableByPlayerEv
 * Weapon::isNotUseableByPlayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10535
 * Address: 0x00449f60  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10535
 * Status: analysis listing
 */

00449f60 <_ZNK6Weapon20isNotUseableByPlayerEv>:
  449f60:	e59000d4 	ldr	r0, [r0, #212]
  449f64:	e7e005d0 	ubfx	r0, r0, #11, #1
  449f68:	e12fff1e 	bx	lr
