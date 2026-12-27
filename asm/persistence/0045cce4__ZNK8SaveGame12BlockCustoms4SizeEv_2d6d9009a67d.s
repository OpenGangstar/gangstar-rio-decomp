/* _ZNK8SaveGame12BlockCustoms4SizeEv
 * SaveGame::BlockCustoms::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 830
 * Address: 0x0045cce4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 830
 * Status: analysis listing
 */

0045cce4 <_ZNK8SaveGame12BlockCustoms4SizeEv>:
  45cce4:	e92d4010 	push	{r4, lr}
  45cce8:	ebffd478 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45ccec:	e280000c 	add	r0, r0, #12	; 0xc
  45ccf0:	e8bd8010 	pop	{r4, pc}
