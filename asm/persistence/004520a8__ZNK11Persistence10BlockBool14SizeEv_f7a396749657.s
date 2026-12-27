/* _ZNK11Persistence10BlockBool14SizeEv
 * Persistence::BlockBool1::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2289
 * Address: 0x004520a8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 2289
 * Status: analysis listing
 */

004520a8 <_ZNK11Persistence10BlockBool14SizeEv>:
  4520a8:	e92d4010 	push	{r4, lr}
  4520ac:	ebffff87 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  4520b0:	e2800001 	add	r0, r0, #1	; 0x1
  4520b4:	e8bd8010 	pop	{r4, pc}
