/* _ZNK11Persistence10BlockInt644SizeEv
 * Persistence::BlockInt64::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15107
 * Address: 0x00451f68  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 15107
 * Status: analysis listing
 */

00451f68 <_ZNK11Persistence10BlockInt644SizeEv>:
  451f68:	e92d4010 	push	{r4, lr}
  451f6c:	ebffffd7 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  451f70:	e2800008 	add	r0, r0, #8	; 0x8
  451f74:	e8bd8010 	pop	{r4, pc}
