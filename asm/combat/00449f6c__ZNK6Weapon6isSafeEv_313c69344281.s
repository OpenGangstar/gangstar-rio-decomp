/* _ZNK6Weapon6isSafeEv
 * Weapon::isSafe() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31302
 * Address: 0x00449f6c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31302
 * Status: analysis listing
 */

00449f6c <_ZNK6Weapon6isSafeEv>:
  449f6c:	e59000d4 	ldr	r0, [r0, #212]
  449f70:	e7e00650 	ubfx	r0, r0, #12, #1
  449f74:	e12fff1e 	bx	lr
