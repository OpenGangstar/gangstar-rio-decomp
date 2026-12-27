/* _ZNK11Persistence11BlockDouble4SizeEv
 * Persistence::BlockDouble::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8665
 * Address: 0x00451fb8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 8665
 * Status: analysis listing
 */

00451fb8 <_ZNK11Persistence11BlockDouble4SizeEv>:
  451fb8:	e92d4010 	push	{r4, lr}
  451fbc:	ebffffc3 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  451fc0:	e2800008 	add	r0, r0, #8	; 0x8
  451fc4:	e8bd8010 	pop	{r4, pc}
