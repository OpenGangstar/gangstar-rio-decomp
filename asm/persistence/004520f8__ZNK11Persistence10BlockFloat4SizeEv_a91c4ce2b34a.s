/* _ZNK11Persistence10BlockFloat4SizeEv
 * Persistence::BlockFloat::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17580
 * Address: 0x004520f8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 17580
 * Status: analysis listing
 */

004520f8 <_ZNK11Persistence10BlockFloat4SizeEv>:
  4520f8:	e92d4010 	push	{r4, lr}
  4520fc:	ebffff73 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  452100:	e2800004 	add	r0, r0, #4	; 0x4
  452104:	e8bd8010 	pop	{r4, pc}
