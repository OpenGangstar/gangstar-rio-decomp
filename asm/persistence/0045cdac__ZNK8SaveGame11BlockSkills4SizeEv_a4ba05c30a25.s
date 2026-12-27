/* _ZNK8SaveGame11BlockSkills4SizeEv
 * SaveGame::BlockSkills::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1201
 * Address: 0x0045cdac  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1201
 * Status: analysis listing
 */

0045cdac <_ZNK8SaveGame11BlockSkills4SizeEv>:
  45cdac:	e92d4010 	push	{r4, lr}
  45cdb0:	ebffd446 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45cdb4:	e2800018 	add	r0, r0, #24	; 0x18
  45cdb8:	e8bd8010 	pop	{r4, pc}
