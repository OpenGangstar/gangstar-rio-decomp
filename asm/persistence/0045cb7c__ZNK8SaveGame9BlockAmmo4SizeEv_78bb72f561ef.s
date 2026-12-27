/* _ZNK8SaveGame9BlockAmmo4SizeEv
 * SaveGame::BlockAmmo::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17209
 * Address: 0x0045cb7c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17209
 * Status: analysis listing
 */

0045cb7c <_ZNK8SaveGame9BlockAmmo4SizeEv>:
  45cb7c:	e92d4010 	push	{r4, lr}
  45cb80:	ebffd4d2 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  45cb84:	e280000c 	add	r0, r0, #12	; 0xc
  45cb88:	e8bd8010 	pop	{r4, pc}
