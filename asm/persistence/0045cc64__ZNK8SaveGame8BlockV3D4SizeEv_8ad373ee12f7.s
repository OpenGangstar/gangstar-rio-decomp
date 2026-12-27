/* _ZNK8SaveGame8BlockV3D4SizeEv
 * SaveGame::BlockV3D::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21593
 * Address: 0x0045cc64  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21593
 * Status: analysis listing
 */

0045cc64 <_ZNK8SaveGame8BlockV3D4SizeEv>:
  45cc64:	e92d4010 	push	{r4, lr}
  45cc68:	ebffd498 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45cc6c:	e280000c 	add	r0, r0, #12	; 0xc
  45cc70:	e8bd8010 	pop	{r4, pc}
