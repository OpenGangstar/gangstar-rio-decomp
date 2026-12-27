/* _ZN18AchievementManager11recordArmorERK4Item
 * AchievementManager::recordArmor(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7634
 * Address: 0x004601bc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7634
 * Status: analysis listing
 */

004601bc <_ZN18AchievementManager11recordArmorERK4Item>:
  4601bc:	e92d4070 	push	{r4, r5, r6, lr}
  4601c0:	e3a02001 	mov	r2, #1	; 0x1
  4601c4:	e1a05001 	mov	r5, r1
  4601c8:	e3a01019 	mov	r1, #25	; 0x19
  4601cc:	e1a04000 	mov	r4, r0
  4601d0:	ebfffa6d 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4601d4:	e1a00005 	mov	r0, r5
  4601d8:	eb00aff8 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4601dc:	e3a01036 	mov	r1, #54	; 0x36
  4601e0:	e1a02000 	mov	r2, r0
  4601e4:	e1a00004 	mov	r0, r4
  4601e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4601ec:	ea00018b 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
