/* _ZN18AchievementManager15recordNitroPackERK4Item
 * AchievementManager::recordNitroPack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31653
 * Address: 0x00460080  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31653
 * Status: analysis listing
 */

00460080 <_ZN18AchievementManager15recordNitroPackERK4Item>:
  460080:	e92d4070 	push	{r4, r5, r6, lr}
  460084:	e3a02001 	mov	r2, #1	; 0x1
  460088:	e1a05001 	mov	r5, r1
  46008c:	e3a0102c 	mov	r1, #44	; 0x2c
  460090:	e1a04000 	mov	r4, r0
  460094:	ebfffabc 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460098:	e1a00005 	mov	r0, r5
  46009c:	eb00b047 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4600a0:	e3a01049 	mov	r1, #73	; 0x49
  4600a4:	e1a02000 	mov	r2, r0
  4600a8:	e1a00004 	mov	r0, r4
  4600ac:	e8bd4070 	pop	{r4, r5, r6, lr}
  4600b0:	ea0001da 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
