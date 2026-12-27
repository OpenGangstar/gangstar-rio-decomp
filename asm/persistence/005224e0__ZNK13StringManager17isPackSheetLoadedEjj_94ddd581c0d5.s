/* _ZNK13StringManager17isPackSheetLoadedEjj
 * StringManager::isPackSheetLoaded(unsigned int, unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8475
 * Address: 0x005224e0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8475
 * Status: analysis listing
 */

005224e0 <_ZNK13StringManager17isPackSheetLoadedEjj>:
  5224e0:	e5903010 	ldr	r3, [r0, #16]
  5224e4:	e0822102 	add	r2, r2, r2, lsl #2
  5224e8:	e7d30102 	ldrb	r0, [r3, r2, lsl #2]
  5224ec:	e12fff1e 	bx	lr
