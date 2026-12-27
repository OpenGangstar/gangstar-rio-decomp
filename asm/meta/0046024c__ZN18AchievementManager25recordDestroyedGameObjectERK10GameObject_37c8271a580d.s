/* _ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject
 * AchievementManager::recordDestroyedGameObject(GameObject const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18922
 * Address: 0x0046024c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18922
 * Status: analysis listing
 */

0046024c <_ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject>:
  46024c:	e92d4010 	push	{r4, lr}
  460250:	e5912050 	ldr	r2, [r1, #80]
  460254:	e3003157 	movw	r3, #343	; 0x157
  460258:	e1520003 	cmp	r2, r3
  46025c:	0a000002 	beq	46026c <_ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject+0x20>
  460260:	e3a01012 	mov	r1, #18	; 0x12
  460264:	e3a02001 	mov	r2, #1	; 0x1
  460268:	ebfffa47 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  46026c:	e59f3020 	ldr	r3, [pc, #32]	; 460294 <_ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject+0x48>
  460270:	e79f3003 	ldr	r3, [pc, r3]
  460274:	e5930000 	ldr	r0, [r3]
  460278:	e2800fa2 	add	r0, r0, #648	; 0x288
  46027c:	ebfff5d5 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  460280:	e1a01000 	mov	r1, r0
  460284:	e59f000c 	ldr	r0, [pc, #12]	; 460298 <_ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject+0x4c>
  460288:	e08f0000 	add	r0, pc, r0
  46028c:	e8bd4010 	pop	{r4, lr}
  460290:	ea12931c 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  460294:	00a27738 	.word	0x00a27738
  460298:	008d77b0 	.word	0x008d77b0
