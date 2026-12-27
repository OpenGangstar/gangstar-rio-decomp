/* _ZN11FileManager11_GetDvdNameEi
 * FileManager::_GetDvdName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7054
 * Address: 0x003900b0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 7054
 * Status: analysis listing
 */

003900b0 <_ZN11FileManager11_GetDvdNameEi>:
  3900b0:	e5903000 	ldr	r3, [r0]
  3900b4:	e5933004 	ldr	r3, [r3, #4]
  3900b8:	e7930181 	ldr	r0, [r3, r1, lsl #3]
  3900bc:	e12fff1e 	bx	lr
