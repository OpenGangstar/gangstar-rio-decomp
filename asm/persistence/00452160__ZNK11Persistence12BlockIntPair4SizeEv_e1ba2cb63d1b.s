/* _ZNK11Persistence12BlockIntPair4SizeEv
 * Persistence::BlockIntPair::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4671
 * Address: 0x00452160  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 4671
 * Status: analysis listing
 */

00452160 <_ZNK11Persistence12BlockIntPair4SizeEv>:
  452160:	e92d4010 	push	{r4, lr}
  452164:	ebffff59 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  452168:	e2800008 	add	r0, r0, #8	; 0x8
  45216c:	e8bd8010 	pop	{r4, pc}
