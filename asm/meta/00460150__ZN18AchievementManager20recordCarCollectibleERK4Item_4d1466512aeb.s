/* _ZN18AchievementManager20recordCarCollectibleERK4Item
 * AchievementManager::recordCarCollectible(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24155
 * Address: 0x00460150  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24155
 * Status: analysis listing
 */

00460150 <_ZN18AchievementManager20recordCarCollectibleERK4Item>:
  460150:	e92d4010 	push	{r4, lr}
  460154:	e1a04000 	mov	r4, r0
  460158:	e1a00001 	mov	r0, r1
  46015c:	eb00b017 	bl	48c1c0 <_ZNK4Item5getIdEv>
  460160:	e3a01045 	mov	r1, #69	; 0x45
  460164:	e1a02000 	mov	r2, r0
  460168:	e1a00004 	mov	r0, r4
  46016c:	e8bd4010 	pop	{r4, lr}
  460170:	ea0001aa 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
