/* _ZN11FileManager12_GetFileSizeEi
 * FileManager::_GetFileSize(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14639
 * Address: 0x003900a0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 14639
 * Status: analysis listing
 */

003900a0 <_ZN11FileManager12_GetFileSizeEi>:
  3900a0:	e5903008 	ldr	r3, [r0, #8]
  3900a4:	e0833201 	add	r3, r3, r1, lsl #4
  3900a8:	e5930008 	ldr	r0, [r3, #8]
  3900ac:	e12fff1e 	bx	lr
