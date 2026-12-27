/* _ZN18AchievementManager21recordReputationLevelEi
 * AchievementManager::recordReputationLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5172
 * Address: 0x00460540  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5172
 * Status: analysis listing
 */

00460540 <_ZN18AchievementManager21recordReputationLevelEi>:
  460540:	e59f302c 	ldr	r3, [pc, #44]	; 460574 <_ZN18AchievementManager21recordReputationLevelEi+0x34>
  460544:	e2811001 	add	r1, r1, #1	; 0x1
  460548:	e92d4010 	push	{r4, lr}
  46054c:	e79f3003 	ldr	r3, [pc, r3]
  460550:	e1a04000 	mov	r4, r0
  460554:	e5930000 	ldr	r0, [r3]
  460558:	e2800e8d 	add	r0, r0, #2256	; 0x8d0
  46055c:	e280000c 	add	r0, r0, #12	; 0xc
  460560:	ebfff521 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460564:	e1a00004 	mov	r0, r4
  460568:	e3a0103f 	mov	r1, #63	; 0x3f
  46056c:	e8bd4010 	pop	{r4, lr}
  460570:	eafff9a8 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  460574:	00a2745c 	.word	0x00a2745c
