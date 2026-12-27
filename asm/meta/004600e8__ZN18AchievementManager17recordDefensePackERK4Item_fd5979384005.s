/* _ZN18AchievementManager17recordDefensePackERK4Item
 * AchievementManager::recordDefensePack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4752
 * Address: 0x004600e8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4752
 * Status: analysis listing
 */

004600e8 <_ZN18AchievementManager17recordDefensePackERK4Item>:
  4600e8:	e92d4070 	push	{r4, r5, r6, lr}
  4600ec:	e3a02001 	mov	r2, #1	; 0x1
  4600f0:	e1a05001 	mov	r5, r1
  4600f4:	e3a0102e 	mov	r1, #46	; 0x2e
  4600f8:	e1a04000 	mov	r4, r0
  4600fc:	ebfffaa2 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460100:	e1a00005 	mov	r0, r5
  460104:	eb00b02d 	bl	48c1c0 <_ZNK4Item5getIdEv>
  460108:	e3a0104b 	mov	r1, #75	; 0x4b
  46010c:	e1a02000 	mov	r2, r0
  460110:	e1a00004 	mov	r0, r4
  460114:	e8bd4070 	pop	{r4, r5, r6, lr}
  460118:	ea0001c0 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
