/* _ZNK12BufferStream6GetPtrEv
 * BufferStream::GetPtr() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19318
 * Address: 0x00532964  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 19318
 * Status: analysis listing
 */

00532964 <_ZNK12BufferStream6GetPtrEv>:
  532964:	e5903418 	ldr	r3, [r0, #1048]
  532968:	e590040c 	ldr	r0, [r0, #1036]
  53296c:	e0800003 	add	r0, r0, r3
  532970:	e12fff1e 	bx	lr
