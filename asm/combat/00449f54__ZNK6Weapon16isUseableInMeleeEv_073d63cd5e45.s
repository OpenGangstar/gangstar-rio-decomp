/* _ZNK6Weapon16isUseableInMeleeEv
 * Weapon::isUseableInMelee() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6989
 * Address: 0x00449f54  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6989
 * Status: analysis listing
 */

00449f54 <_ZNK6Weapon16isUseableInMeleeEv>:
  449f54:	e59000d4 	ldr	r0, [r0, #212]
  449f58:	e7e00450 	ubfx	r0, r0, #8, #1
  449f5c:	e12fff1e 	bx	lr
