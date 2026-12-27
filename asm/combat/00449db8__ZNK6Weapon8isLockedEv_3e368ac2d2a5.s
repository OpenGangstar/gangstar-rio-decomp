/* _ZNK6Weapon8isLockedEv
 * Weapon::isLocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20391
 * Address: 0x00449db8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20391
 * Status: analysis listing
 */

00449db8 <_ZNK6Weapon8isLockedEv>:
  449db8:	e59000d4 	ldr	r0, [r0, #212]
  449dbc:	e2000001 	and	r0, r0, #1	; 0x1
  449dc0:	e12fff1e 	bx	lr
