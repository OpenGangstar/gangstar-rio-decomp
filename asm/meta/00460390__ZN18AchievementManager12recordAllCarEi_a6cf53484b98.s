/* _ZN18AchievementManager12recordAllCarEi
 * AchievementManager::recordAllCar(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19960
 * Address: 0x00460390  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19960
 * Status: analysis listing
 */

00460390 <_ZN18AchievementManager12recordAllCarEi>:
  460390:	e3710001 	cmn	r1, #1	; 0x1
  460394:	e92d4070 	push	{r4, r5, r6, lr}
  460398:	e1a05001 	mov	r5, r1
  46039c:	e1a04000 	mov	r4, r0
  4603a0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4603a4:	e59f3038 	ldr	r3, [pc, #56]	; 4603e4 <_ZN18AchievementManager12recordAllCarEi+0x54>
  4603a8:	e79f6003 	ldr	r6, [pc, r3]
  4603ac:	e5960000 	ldr	r0, [r6]
  4603b0:	e2800c07 	add	r0, r0, #1792	; 0x700
  4603b4:	e2800008 	add	r0, r0, #8	; 0x8
  4603b8:	ebfff586 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4603bc:	e5963000 	ldr	r3, [r6]
  4603c0:	e3a01001 	mov	r1, #1	; 0x1
  4603c4:	e1801511 	orr	r1, r0, r1, lsl r5
  4603c8:	e2830c07 	add	r0, r3, #1792	; 0x700
  4603cc:	e2800008 	add	r0, r0, #8	; 0x8
  4603d0:	ebfff585 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  4603d4:	e1a00004 	mov	r0, r4
  4603d8:	e3a01032 	mov	r1, #50	; 0x32
  4603dc:	e8bd4070 	pop	{r4, r5, r6, lr}
  4603e0:	eafffa0c 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  4603e4:	00a27600 	.word	0x00a27600
