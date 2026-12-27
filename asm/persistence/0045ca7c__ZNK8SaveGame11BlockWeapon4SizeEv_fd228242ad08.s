/* _ZNK8SaveGame11BlockWeapon4SizeEv
 * SaveGame::BlockWeapon::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8301
 * Address: 0x0045ca7c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8301
 * Status: analysis listing
 */

0045ca7c <_ZNK8SaveGame11BlockWeapon4SizeEv>:
  45ca7c:	e92d4010 	push	{r4, lr}
  45ca80:	ebffd512 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45ca84:	e2800011 	add	r0, r0, #17	; 0x11
  45ca88:	e8bd8010 	pop	{r4, pc}
