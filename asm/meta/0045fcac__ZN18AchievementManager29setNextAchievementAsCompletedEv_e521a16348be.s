/* _ZN18AchievementManager29setNextAchievementAsCompletedEv
 * AchievementManager::setNextAchievementAsCompleted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 465
 * Address: 0x0045fcac  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 465
 * Status: analysis listing
 */

0045fcac <_ZN18AchievementManager29setNextAchievementAsCompletedEv>:
  45fcac:	e59f3054 	ldr	r3, [pc, #84]	; 45fd08 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x5c>
  45fcb0:	e79f3003 	ldr	r3, [pc, r3]
  45fcb4:	e593c000 	ldr	ip, [r3]
  45fcb8:	e35c0000 	cmp	ip, #0	; 0x0
  45fcbc:	d12fff1e 	bxle	lr
  45fcc0:	e59f3044 	ldr	r3, [pc, #68]	; 45fd0c <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x60>
  45fcc4:	e79f3003 	ldr	r3, [pc, r3]
  45fcc8:	e5933000 	ldr	r3, [r3]
  45fccc:	e5931024 	ldr	r1, [r3, #36]
  45fcd0:	e2111002 	ands	r1, r1, #2	; 0x2
  45fcd4:	13a01000 	movne	r1, #0	; 0x0
  45fcd8:	1a000004 	bne	45fcf0 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x44>
  45fcdc:	ea000007 	b	45fd00 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x54>
  45fce0:	e593204c 	ldr	r2, [r3, #76]
  45fce4:	e2833028 	add	r3, r3, #40	; 0x28
  45fce8:	e3120002 	tst	r2, #2	; 0x2
  45fcec:	0a000003 	beq	45fd00 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x54>
  45fcf0:	e2811001 	add	r1, r1, #1	; 0x1
  45fcf4:	e151000c 	cmp	r1, ip
  45fcf8:	1afffff8 	bne	45fce0 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x34>
  45fcfc:	e12fff1e 	bx	lr
  45fd00:	e3a02001 	mov	r2, #1	; 0x1
  45fd04:	eaffffd7 	b	45fc68 <_ZN18AchievementManager19completeAchievementEib>
  45fd08:	00a27cac 	.word	0x00a27cac
  45fd0c:	00a293f4 	.word	0x00a293f4
