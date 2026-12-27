/* _ZN18AchievementManager19recordBloodlustPackERK4Item
 * AchievementManager::recordBloodlustPack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15344
 * Address: 0x004600b4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15344
 * Status: analysis listing
 */

004600b4 <_ZN18AchievementManager19recordBloodlustPackERK4Item>:
  4600b4:	e92d4070 	push	{r4, r5, r6, lr}
  4600b8:	e3a02001 	mov	r2, #1	; 0x1
  4600bc:	e1a05001 	mov	r5, r1
  4600c0:	e3a0102d 	mov	r1, #45	; 0x2d
  4600c4:	e1a04000 	mov	r4, r0
  4600c8:	ebfffaaf 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4600cc:	e1a00005 	mov	r0, r5
  4600d0:	eb00b03a 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4600d4:	e3a0104a 	mov	r1, #74	; 0x4a
  4600d8:	e1a02000 	mov	r2, r0
  4600dc:	e1a00004 	mov	r0, r4
  4600e0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4600e4:	ea0001cd 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
