/* _ZNK6Weapon7isMeleeEv
 * Weapon::isMelee() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6065
 * Address: 0x00449ee0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6065
 * Status: analysis listing
 */

00449ee0 <_ZNK6Weapon7isMeleeEv>:
  449ee0:	e59000d4 	ldr	r0, [r0, #212]
  449ee4:	e7e001d0 	ubfx	r0, r0, #3, #1
  449ee8:	e12fff1e 	bx	lr
