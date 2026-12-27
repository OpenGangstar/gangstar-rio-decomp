/* _ZNK6Weapon11isAutomaticEv
 * Weapon::isAutomatic() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14858
 * Address: 0x00449e88  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14858
 * Status: analysis listing
 */

00449e88 <_ZNK6Weapon11isAutomaticEv>:
  449e88:	e59000d4 	ldr	r0, [r0, #212]
  449e8c:	e7e000d0 	ubfx	r0, r0, #1, #1
  449e90:	e12fff1e 	bx	lr
