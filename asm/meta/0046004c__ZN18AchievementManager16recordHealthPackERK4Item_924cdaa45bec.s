/* _ZN18AchievementManager16recordHealthPackERK4Item
 * AchievementManager::recordHealthPack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3442
 * Address: 0x0046004c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3442
 * Status: analysis listing
 */

0046004c <_ZN18AchievementManager16recordHealthPackERK4Item>:
  46004c:	e92d4070 	push	{r4, r5, r6, lr}
  460050:	e3a02001 	mov	r2, #1	; 0x1
  460054:	e1a05001 	mov	r5, r1
  460058:	e3a01018 	mov	r1, #24	; 0x18
  46005c:	e1a04000 	mov	r4, r0
  460060:	ebfffac9 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460064:	e1a00005 	mov	r0, r5
  460068:	eb00b054 	bl	48c1c0 <_ZNK4Item5getIdEv>
  46006c:	e3a01035 	mov	r1, #53	; 0x35
  460070:	e1a02000 	mov	r2, r0
  460074:	e1a00004 	mov	r0, r4
  460078:	e8bd4070 	pop	{r4, r5, r6, lr}
  46007c:	ea0001e7 	b	460820 <_ZN18AchievementManager14updateMaskStatEii>
