/* _ZN18AchievementManager12recordDamageEi
 * AchievementManager::recordDamage(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16548
 * Address: 0x00460338  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16548
 * Status: analysis listing
 */

00460338 <_ZN18AchievementManager12recordDamageEi>:
  460338:	e59f3040 	ldr	r3, [pc, #64]	; 460380 <_ZN18AchievementManager12recordDamageEi+0x48>
  46033c:	e92d4070 	push	{r4, r5, r6, lr}
  460340:	e79f4003 	ldr	r4, [pc, r3]
  460344:	e1a05000 	mov	r5, r0
  460348:	e1a06001 	mov	r6, r1
  46034c:	e5940000 	ldr	r0, [r4]
  460350:	e2800d17 	add	r0, r0, #1472	; 0x5c0
  460354:	e2800004 	add	r0, r0, #4	; 0x4
  460358:	ebfff59e 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  46035c:	e1a00005 	mov	r0, r5
  460360:	e1a02006 	mov	r2, r6
  460364:	e3a01029 	mov	r1, #41	; 0x29
  460368:	eb000141 	bl	460874 <_ZN18AchievementManager10setMaxStatEii>
  46036c:	e5940000 	ldr	r0, [r4]
  460370:	e2800d17 	add	r0, r0, #1472	; 0x5c0
  460374:	e2800004 	add	r0, r0, #4	; 0x4
  460378:	e8bd4070 	pop	{r4, r5, r6, lr}
  46037c:	eafff595 	b	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  460380:	00a27668 	.word	0x00a27668
