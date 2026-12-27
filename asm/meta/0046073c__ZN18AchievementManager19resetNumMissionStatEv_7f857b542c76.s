/* _ZN18AchievementManager19resetNumMissionStatEv
 * AchievementManager::resetNumMissionStat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14096
 * Address: 0x0046073c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14096
 * Status: analysis listing
 */

0046073c <_ZN18AchievementManager19resetNumMissionStatEv>:
  46073c:	e59f3028 	ldr	r3, [pc, #40]	; 46076c <_ZN18AchievementManager19resetNumMissionStatEv+0x30>
  460740:	e3a01000 	mov	r1, #0	; 0x0
  460744:	e92d4010 	push	{r4, lr}
  460748:	e79f3003 	ldr	r3, [pc, r3]
  46074c:	e1a04000 	mov	r4, r0
  460750:	e5930000 	ldr	r0, [r3]
  460754:	e2800d21 	add	r0, r0, #2112	; 0x840
  460758:	e280000c 	add	r0, r0, #12	; 0xc
  46075c:	ebfff4a2 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460760:	e1a00004 	mov	r0, r4
  460764:	e8bd4010 	pop	{r4, lr}
  460768:	ea000000 	b	460770 <_ZN18AchievementManager18updateProgressStatEv>
  46076c:	00a27260 	.word	0x00a27260
