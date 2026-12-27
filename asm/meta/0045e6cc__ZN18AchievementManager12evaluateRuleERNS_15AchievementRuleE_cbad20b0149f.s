/* _ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE
 * AchievementManager::evaluateRule(AchievementManager::AchievementRule&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34939
 * Address: 0x0045e6cc  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34939
 * Status: analysis listing
 */

0045e6cc <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE>:
  45e6cc:	e92d4010 	push	{r4, lr}
  45e6d0:	e591300c 	ldr	r3, [r1, #12]
  45e6d4:	e1a04001 	mov	r4, r1
  45e6d8:	e3130002 	tst	r3, #2	; 0x2
  45e6dc:	0a000003 	beq	45e6f0 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x24>
  45e6e0:	e5913000 	ldr	r3, [r1]
  45e6e4:	e3130004 	tst	r3, #4	; 0x4
  45e6e8:	03a00001 	moveq	r0, #1	; 0x1
  45e6ec:	08bd8010 	popeq	{r4, pc}
  45e6f0:	e5941004 	ldr	r1, [r4, #4]
  45e6f4:	ebffff3e 	bl	45e3f4 <_ZN18AchievementManager18getConstStatFromIDEi>
  45e6f8:	e5941000 	ldr	r1, [r4]
  45e6fc:	e2413001 	sub	r3, r1, #1	; 0x1
  45e700:	e3530007 	cmp	r3, #7	; 0x7
  45e704:	908ff103 	addls	pc, pc, r3, lsl #2
  45e708:	ea000012 	b	45e758 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x8c>
  45e70c:	ea000016 	b	45e76c <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0xa0>
  45e710:	ea00001f 	b	45e794 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0xc8>
  45e714:	ea000028 	b	45e7bc <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0xf0>
  45e718:	ea000031 	b	45e7e4 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x118>
  45e71c:	ea00003a 	b	45e80c <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x140>
  45e720:	ea00000c 	b	45e758 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x8c>
  45e724:	ea00000b 	b	45e758 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x8c>
  45e728:	eaffffff 	b	45e72c <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x60>
  45e72c:	ebfffca9 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e730:	e5943008 	ldr	r3, [r4, #8]
  45e734:	e0000003 	and	r0, r0, r3
  45e738:	e1530000 	cmp	r3, r0
  45e73c:	13a00000 	movne	r0, #0	; 0x0
  45e740:	03a00001 	moveq	r0, #1	; 0x1
  45e744:	e3500000 	cmp	r0, #0	; 0x0
  45e748:	1594300c 	ldrne	r3, [r4, #12]
  45e74c:	13833002 	orrne	r3, r3, #2	; 0x2
  45e750:	1584300c 	strne	r3, [r4, #12]
  45e754:	e8bd8010 	pop	{r4, pc}
  45e758:	e59f00d4 	ldr	r0, [pc, #212]	; 45e834 <_ZN18AchievementManager12evaluateRuleERNS_15AchievementRuleE+0x168>
  45e75c:	e08f0000 	add	r0, pc, r0
  45e760:	eb1299e8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45e764:	e3a00000 	mov	r0, #0	; 0x0
  45e768:	e8bd8010 	pop	{r4, pc}
  45e76c:	ebfffc99 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e770:	e5943008 	ldr	r3, [r4, #8]
  45e774:	e1500003 	cmp	r0, r3
  45e778:	13a00000 	movne	r0, #0	; 0x0
  45e77c:	03a00001 	moveq	r0, #1	; 0x1
  45e780:	e3500000 	cmp	r0, #0	; 0x0
  45e784:	1594300c 	ldrne	r3, [r4, #12]
  45e788:	13833002 	orrne	r3, r3, #2	; 0x2
  45e78c:	1584300c 	strne	r3, [r4, #12]
  45e790:	e8bd8010 	pop	{r4, pc}
  45e794:	ebfffc8f 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e798:	e5943008 	ldr	r3, [r4, #8]
  45e79c:	e1500003 	cmp	r0, r3
  45e7a0:	d3a00000 	movle	r0, #0	; 0x0
  45e7a4:	c3a00001 	movgt	r0, #1	; 0x1
  45e7a8:	e3500000 	cmp	r0, #0	; 0x0
  45e7ac:	1594300c 	ldrne	r3, [r4, #12]
  45e7b0:	13833002 	orrne	r3, r3, #2	; 0x2
  45e7b4:	1584300c 	strne	r3, [r4, #12]
  45e7b8:	e8bd8010 	pop	{r4, pc}
  45e7bc:	ebfffc85 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e7c0:	e5943008 	ldr	r3, [r4, #8]
  45e7c4:	e1500003 	cmp	r0, r3
  45e7c8:	b3a00000 	movlt	r0, #0	; 0x0
  45e7cc:	a3a00001 	movge	r0, #1	; 0x1
  45e7d0:	e3500000 	cmp	r0, #0	; 0x0
  45e7d4:	1594300c 	ldrne	r3, [r4, #12]
  45e7d8:	13833002 	orrne	r3, r3, #2	; 0x2
  45e7dc:	1584300c 	strne	r3, [r4, #12]
  45e7e0:	e8bd8010 	pop	{r4, pc}
  45e7e4:	ebfffc7b 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e7e8:	e5943008 	ldr	r3, [r4, #8]
  45e7ec:	e1500003 	cmp	r0, r3
  45e7f0:	a3a00000 	movge	r0, #0	; 0x0
  45e7f4:	b3a00001 	movlt	r0, #1	; 0x1
  45e7f8:	e3500000 	cmp	r0, #0	; 0x0
  45e7fc:	1594300c 	ldrne	r3, [r4, #12]
  45e800:	13833002 	orrne	r3, r3, #2	; 0x2
  45e804:	1584300c 	strne	r3, [r4, #12]
  45e808:	e8bd8010 	pop	{r4, pc}
  45e80c:	ebfffc71 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45e810:	e5943008 	ldr	r3, [r4, #8]
  45e814:	e1500003 	cmp	r0, r3
  45e818:	c3a00000 	movgt	r0, #0	; 0x0
  45e81c:	d3a00001 	movle	r0, #1	; 0x1
  45e820:	e3500000 	cmp	r0, #0	; 0x0
  45e824:	1594300c 	ldrne	r3, [r4, #12]
  45e828:	13833002 	orrne	r3, r3, #2	; 0x2
  45e82c:	1584300c 	strne	r3, [r4, #12]
  45e830:	e8bd8010 	pop	{r4, pc}
  45e834:	008d92b8 	.word	0x008d92b8
