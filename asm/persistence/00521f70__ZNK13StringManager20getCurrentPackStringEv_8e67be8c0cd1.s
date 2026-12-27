/* _ZNK13StringManager20getCurrentPackStringEv
 * StringManager::getCurrentPackString() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20596
 * Address: 0x00521f70  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20596
 * Status: analysis listing
 */

00521f70 <_ZNK13StringManager20getCurrentPackStringEv>:
  521f70:	e5903004 	ldr	r3, [r0, #4]
  521f74:	e590201c 	ldr	r2, [r0, #28]
  521f78:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  521f7c:	e12fff1e 	bx	lr
