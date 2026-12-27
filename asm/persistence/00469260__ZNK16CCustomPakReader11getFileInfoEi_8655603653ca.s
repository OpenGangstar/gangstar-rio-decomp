/* _ZNK16CCustomPakReader11getFileInfoEi
 * CCustomPakReader::getFileInfo(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1361
 * Address: 0x00469260  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 1361
 * Status: analysis listing
 */

00469260 <_ZNK16CCustomPakReader11getFileInfoEi>:
  469260:	e5900020 	ldr	r0, [r0, #32]
  469264:	e0800201 	add	r0, r0, r1, lsl #4
  469268:	e12fff1e 	bx	lr
