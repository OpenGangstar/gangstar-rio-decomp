/* _ZNK11Persistence8BlockInt4SizeEv
 * Persistence::BlockInt::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10460
 * Address: 0x00451f18  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 10460
 * Status: analysis listing
 */

00451f18 <_ZNK11Persistence8BlockInt4SizeEv>:
  451f18:	e92d4010 	push	{r4, lr}
  451f1c:	ebffffeb 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  451f20:	e2800004 	add	r0, r0, #4	; 0x4
  451f24:	e8bd8010 	pop	{r4, pc}
