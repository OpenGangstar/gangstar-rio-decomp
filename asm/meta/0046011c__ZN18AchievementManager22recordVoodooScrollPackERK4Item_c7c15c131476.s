/* _ZN18AchievementManager22recordVoodooScrollPackERK4Item
 * AchievementManager::recordVoodooScrollPack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33273
 * Address: 0x0046011c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33273
 * Status: analysis listing
 */

0046011c <_ZN18AchievementManager22recordVoodooScrollPackERK4Item>:
  46011c:	e92d4070 	push	{r4, r5, r6, lr}
  460120:	e3a02001 	mov	r2, #1	; 0x1
  460124:	e1a05001 	mov	r5, r1
  460128:	e3a0102f 	mov	r1, #47	; 0x2f
  46012c:	e1a04000 	mov	r4, r0
  460130:	ebfffa95 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460134:	e1a00005 	mov	r0, r5
  460138:	eb00b020 	bl	48c1c0 <_ZNK4Item5getIdEv>
  46013c:	e3a0104c 	mov	r1, #76	; 0x4c
  460140:	e1a02000 	mov	r2, r0
  460144:	e1a00004 	mov	r0, r4
  460148:	e8bd4070 	pop	{r4, r5, r6, lr}
  46014c:	ea0001b3 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
