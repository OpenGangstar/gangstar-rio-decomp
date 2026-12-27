/* _ZNK20MemoryMappedFileRead8isOpenedEv
 * MemoryMappedFileRead::isOpened() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5713
 * Address: 0x0038cbc0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFileRead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5713
 * Status: analysis listing
 */

0038cbc0 <_ZNK20MemoryMappedFileRead8isOpenedEv>:
  38cbc0:	e5900000 	ldr	r0, [r0]
  38cbc4:	e2500000 	subs	r0, r0, #0	; 0x0
  38cbc8:	13a00001 	movne	r0, #1	; 0x1
  38cbcc:	e12fff1e 	bx	lr
