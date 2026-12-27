/* _ZNK8SaveGame9BlockJump4SizeEv
 * SaveGame::BlockJump::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34254
 * Address: 0x0045cbe4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34254
 * Status: analysis listing
 */

0045cbe4 <_ZNK8SaveGame9BlockJump4SizeEv>:
  45cbe4:	e92d4010 	push	{r4, lr}
  45cbe8:	ebffd4b8 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45cbec:	e2800005 	add	r0, r0, #5	; 0x5
  45cbf0:	e8bd8010 	pop	{r4, pc}
