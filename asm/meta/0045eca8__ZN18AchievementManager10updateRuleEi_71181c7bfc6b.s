/* _ZN18AchievementManager10updateRuleEi
 * AchievementManager::updateRule(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12615
 * Address: 0x0045eca8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12615
 * Status: analysis listing
 */

0045eca8 <_ZN18AchievementManager10updateRuleEi>:
  45eca8:	e59f3070 	ldr	r3, [pc, #112]	; 45ed20 <_ZN18AchievementManager10updateRuleEi+0x78>
  45ecac:	e59f2070 	ldr	r2, [pc, #112]	; 45ed24 <_ZN18AchievementManager10updateRuleEi+0x7c>
  45ecb0:	e08f3003 	add	r3, pc, r3
  45ecb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45ecb8:	e7938002 	ldr	r8, [r3, r2]
  45ecbc:	e1a05101 	lsl	r5, r1, #2
  45ecc0:	e1a06000 	mov	r6, r0
  45ecc4:	e0655281 	rsb	r5, r5, r1, lsl #5
  45ecc8:	e5981000 	ldr	r1, [r8]
  45eccc:	e0811005 	add	r1, r1, r5
  45ecd0:	ebfffe7d 	bl	45e6cc <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE>
  45ecd4:	e3500000 	cmp	r0, #0	; 0x0
  45ecd8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  45ecdc:	e5980000 	ldr	r0, [r8]
  45ece0:	e0800005 	add	r0, r0, r5
  45ece4:	e2800010 	add	r0, r0, #16	; 0x10
  45ece8:	ebfe5bb5 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  45ecec:	e2507000 	subs	r7, r0, #0	; 0x0
  45ecf0:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  45ecf4:	e3a04000 	mov	r4, #0	; 0x0
  45ecf8:	e5983000 	ldr	r3, [r8]
  45ecfc:	e1a00006 	mov	r0, r6
  45ed00:	e0833005 	add	r3, r3, r5
  45ed04:	e5933010 	ldr	r3, [r3, #16]
  45ed08:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  45ed0c:	e2844001 	add	r4, r4, #1	; 0x1
  45ed10:	eb000004 	bl	45ed28 <_ZN18AchievementManager16checkAchievementEi>
  45ed14:	e1570004 	cmp	r7, r4
  45ed18:	1afffff6 	bne	45ecf8 <_ZN18AchievementManager10updateRuleEi+0x50>
  45ed1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45ed20:	00a267f4 	.word	0x00a267f4
  45ed24:	00002620 	.word	0x00002620
