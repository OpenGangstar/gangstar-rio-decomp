/* _ZNK11Persistence9BlockBool4SizeEv
 * Persistence::BlockBool::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28367
 * Address: 0x00452058  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 28367
 * Status: analysis listing
 */

00452058 <_ZNK11Persistence9BlockBool4SizeEv>:
  452058:	e92d4010 	push	{r4, lr}
  45205c:	ebffff9b 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  452060:	e2800001 	add	r0, r0, #1	; 0x1
  452064:	e8bd8010 	pop	{r4, pc}
