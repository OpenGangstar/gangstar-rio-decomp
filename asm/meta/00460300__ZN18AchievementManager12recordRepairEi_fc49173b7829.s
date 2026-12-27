/* _ZN18AchievementManager12recordRepairEi
 * AchievementManager::recordRepair(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33246
 * Address: 0x00460300  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33246
 * Status: analysis listing
 */

00460300 <_ZN18AchievementManager12recordRepairEi>:
  460300:	e92d4070 	push	{r4, r5, r6, lr}
  460304:	e3a02001 	mov	r2, #1	; 0x1
  460308:	e1a04001 	mov	r4, r1
  46030c:	e3a0101d 	mov	r1, #29	; 0x1d
  460310:	e1a05000 	mov	r5, r0
  460314:	ebfffa1c 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460318:	e1a00005 	mov	r0, r5
  46031c:	e1a02004 	mov	r2, r4
  460320:	e3a0101c 	mov	r1, #28	; 0x1c
  460324:	e8bd4070 	pop	{r4, r5, r6, lr}
  460328:	ea000151 	b	460874 <_ZN18AchievementManager10setMaxStatEii>
