/* _ZN6Player25showCurrentLvlupAnimationEv
 * Player::showCurrentLvlupAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18365
 * Address: 0x004b7404  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18365
 * Status: analysis listing
 */

004b7404 <_ZN6Player25showCurrentLvlupAnimationEv>:
  4b7404:	e92d4010 	push	{r4, lr}
  4b7408:	e5903cd4 	ldr	r3, [r0, #3284]
  4b740c:	e1a04000 	mov	r4, r0
  4b7410:	e3530001 	cmp	r3, #1	; 0x1
  4b7414:	0a00000d 	beq	4b7450 <_ZN6Player25showCurrentLvlupAnimationEv+0x4c>
  4b7418:	e3530002 	cmp	r3, #2	; 0x2
  4b741c:	18bd8010 	popne	{r4, pc}
  4b7420:	ebfb6579 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7424:	e5d030e1 	ldrb	r3, [r0, #225]
  4b7428:	e3530000 	cmp	r3, #0	; 0x0
  4b742c:	08bd8010 	popeq	{r4, pc}
  4b7430:	e1a00004 	mov	r0, r4
  4b7434:	ebffffd5 	bl	4b7390 <_ZNK6Player20showUnlockedItemAnimEv>
  4b7438:	e1a00004 	mov	r0, r4
  4b743c:	ebffffcc 	bl	4b7374 <_ZN6Player18nextLvlupAnimationEv>
  4b7440:	ebfb6571 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7444:	e3a03000 	mov	r3, #0	; 0x0
  4b7448:	e5c030e1 	strb	r3, [r0, #225]
  4b744c:	e8bd8010 	pop	{r4, pc}
  4b7450:	ebffffdf 	bl	4b73d4 <_ZNK6Player15showLevelUpAnimEv>
  4b7454:	e1a00004 	mov	r0, r4
  4b7458:	e8bd4010 	pop	{r4, lr}
  4b745c:	eaffffc4 	b	4b7374 <_ZN6Player18nextLvlupAnimationEv>
