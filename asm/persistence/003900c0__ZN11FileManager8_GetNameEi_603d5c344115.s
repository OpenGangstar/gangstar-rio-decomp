/* _ZN11FileManager8_GetNameEi
 * FileManager::_GetName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23310
 * Address: 0x003900c0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 23310
 * Status: analysis listing
 */

003900c0 <_ZN11FileManager8_GetNameEi>:
  3900c0:	e5903000 	ldr	r3, [r0]
  3900c4:	e5933004 	ldr	r3, [r3, #4]
  3900c8:	e0833181 	add	r3, r3, r1, lsl #3
  3900cc:	e5930004 	ldr	r0, [r3, #4]
  3900d0:	e12fff1e 	bx	lr
