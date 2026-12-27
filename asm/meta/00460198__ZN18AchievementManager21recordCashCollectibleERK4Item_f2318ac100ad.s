/* _ZN18AchievementManager21recordCashCollectibleERK4Item
 * AchievementManager::recordCashCollectible(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19238
 * Address: 0x00460198  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19238
 * Status: analysis listing
 */

00460198 <_ZN18AchievementManager21recordCashCollectibleERK4Item>:
  460198:	e92d4010 	push	{r4, lr}
  46019c:	e1a04000 	mov	r4, r0
  4601a0:	e1a00001 	mov	r0, r1
  4601a4:	eb00b005 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4601a8:	e3a01047 	mov	r1, #71	; 0x47
  4601ac:	e1a02000 	mov	r2, r0
  4601b0:	e1a00004 	mov	r0, r4
  4601b4:	e8bd4010 	pop	{r4, lr}
  4601b8:	ea000198 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
