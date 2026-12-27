/* _ZNK13StringManager13getPackStringEi
 * StringManager::getPackString(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4957
 * Address: 0x00521f80  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4957
 * Status: analysis listing
 */

00521f80 <_ZNK13StringManager13getPackStringEi>:
  521f80:	e5903004 	ldr	r3, [r0, #4]
  521f84:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  521f88:	e12fff1e 	bx	lr
