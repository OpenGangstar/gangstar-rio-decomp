/* _ZN18AchievementManager10updateStatEi
 * AchievementManager::updateStat(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33240
 * Address: 0x0045ec18  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33240
 * Status: analysis listing
 */

0045ec18 <_ZN18AchievementManager10updateStatEi>:
  45ec18:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  45ec1c:	e59f507c 	ldr	r5, [pc, #124]	; 45eca0 <_ZN18AchievementManager10updateStatEi+0x88>
  45ec20:	e59f807c 	ldr	r8, [pc, #124]	; 45eca4 <_ZN18AchievementManager10updateStatEi+0x8c>
  45ec24:	e0811181 	add	r1, r1, r1, lsl #3
  45ec28:	e08f5005 	add	r5, pc, r5
  45ec2c:	e1a0a000 	mov	sl, r0
  45ec30:	e1a07101 	lsl	r7, r1, #2
  45ec34:	e7953008 	ldr	r3, [r5, r8]
  45ec38:	e5933000 	ldr	r3, [r3]
  45ec3c:	e0833007 	add	r3, r3, r7
  45ec40:	e593601c 	ldr	r6, [r3, #28]
  45ec44:	e5933018 	ldr	r3, [r3, #24]
  45ec48:	e0636006 	rsb	r6, r3, r6
  45ec4c:	e1a06146 	asr	r6, r6, #2
  45ec50:	e3560000 	cmp	r6, #0	; 0x0
  45ec54:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  45ec58:	e3a04000 	mov	r4, #0	; 0x0
  45ec5c:	e1a0000a 	mov	r0, sl
  45ec60:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  45ec64:	e2844001 	add	r4, r4, #1	; 0x1
  45ec68:	eb00000e 	bl	45eca8 <_ZN18AchievementManager10updateRuleEi>
  45ec6c:	e1540006 	cmp	r4, r6
  45ec70:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  45ec74:	e7953008 	ldr	r3, [r5, r8]
  45ec78:	e1a0000a 	mov	r0, sl
  45ec7c:	e5933000 	ldr	r3, [r3]
  45ec80:	e0833007 	add	r3, r3, r7
  45ec84:	e5933018 	ldr	r3, [r3, #24]
  45ec88:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  45ec8c:	e2844001 	add	r4, r4, #1	; 0x1
  45ec90:	eb000004 	bl	45eca8 <_ZN18AchievementManager10updateRuleEi>
  45ec94:	e1540006 	cmp	r4, r6
  45ec98:	1afffff5 	bne	45ec74 <_ZN18AchievementManager10updateStatEi+0x5c>
  45ec9c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  45eca0:	00a2687c 	.word	0x00a2687c
  45eca4:	00002504 	.word	0x00002504
