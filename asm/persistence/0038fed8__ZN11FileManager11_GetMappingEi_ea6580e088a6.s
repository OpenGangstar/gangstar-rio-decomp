/* _ZN11FileManager11_GetMappingEi
 * FileManager::_GetMapping(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22691
 * Address: 0x0038fed8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 22691
 * Status: analysis listing
 */

0038fed8 <_ZN11FileManager11_GetMappingEi>:
  38fed8:	e5903000 	ldr	r3, [r0]
  38fedc:	e5930004 	ldr	r0, [r3, #4]
  38fee0:	e0800181 	add	r0, r0, r1, lsl #3
  38fee4:	e12fff1e 	bx	lr
