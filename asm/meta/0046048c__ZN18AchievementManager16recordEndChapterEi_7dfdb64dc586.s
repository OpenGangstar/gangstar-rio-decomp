/* _ZN18AchievementManager16recordEndChapterEi
 * AchievementManager::recordEndChapter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2857
 * Address: 0x0046048c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2857
 * Status: analysis listing
 */

0046048c <_ZN18AchievementManager16recordEndChapterEi>:
  46048c:	e2512000 	subs	r2, r1, #0	; 0x0
  460490:	0a00000a 	beq	4604c0 <_ZN18AchievementManager16recordEndChapterEi+0x34>
  460494:	e3520001 	cmp	r2, #1	; 0x1
  460498:	0a00000b 	beq	4604cc <_ZN18AchievementManager16recordEndChapterEi+0x40>
  46049c:	e3520002 	cmp	r2, #2	; 0x2
  4604a0:	0a00000b 	beq	4604d4 <_ZN18AchievementManager16recordEndChapterEi+0x48>
  4604a4:	e3520003 	cmp	r2, #3	; 0x3
  4604a8:	0a00000c 	beq	4604e0 <_ZN18AchievementManager16recordEndChapterEi+0x54>
  4604ac:	e3520004 	cmp	r2, #4	; 0x4
  4604b0:	112fff1e 	bxne	lr
  4604b4:	e3a01044 	mov	r1, #68	; 0x44
  4604b8:	e3a02001 	mov	r2, #1	; 0x1
  4604bc:	eafff9b2 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4604c0:	e3a01040 	mov	r1, #64	; 0x40
  4604c4:	e3a02001 	mov	r2, #1	; 0x1
  4604c8:	eafff9af 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4604cc:	e3a01041 	mov	r1, #65	; 0x41
  4604d0:	eafff9ad 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4604d4:	e3a01042 	mov	r1, #66	; 0x42
  4604d8:	e3a02001 	mov	r2, #1	; 0x1
  4604dc:	eafff9aa 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4604e0:	e3a01043 	mov	r1, #67	; 0x43
  4604e4:	e3a02001 	mov	r2, #1	; 0x1
  4604e8:	eafff9a7 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
