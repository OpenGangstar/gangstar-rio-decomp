/* _ZNK11Persistence9BlockTime4SizeEv
 * Persistence::BlockTime::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19339
 * Address: 0x00452008  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 19339
 * Status: analysis listing
 */

00452008 <_ZNK11Persistence9BlockTime4SizeEv>:
  452008:	e92d4010 	push	{r4, lr}
  45200c:	ebffffaf 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  452010:	e2800004 	add	r0, r0, #4	; 0x4
  452014:	e8bd8010 	pop	{r4, pc}
