/* _ZN18AchievementManager21recordBallCollectibleERK4Item
 * AchievementManager::recordBallCollectible(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22646
 * Address: 0x00460174  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22646
 * Status: analysis listing
 */

00460174 <_ZN18AchievementManager21recordBallCollectibleERK4Item>:
  460174:	e92d4010 	push	{r4, lr}
  460178:	e1a04000 	mov	r4, r0
  46017c:	e1a00001 	mov	r0, r1
  460180:	eb00b00e 	bl	48c1c0 <_ZNK4Item5getIdEv>
  460184:	e3a01046 	mov	r1, #70	; 0x46
  460188:	e1a02000 	mov	r2, r0
  46018c:	e1a00004 	mov	r0, r4
  460190:	e8bd4010 	pop	{r4, lr}
  460194:	ea0001a1 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
