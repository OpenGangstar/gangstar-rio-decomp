/* _ZN18WantedLevelManager18restoreWantedLevelEv
 * WantedLevelManager::restoreWantedLevel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7935
 * Address: 0x00451684  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 7935
 * Status: analysis listing
 */

00451684 <_ZN18WantedLevelManager18restoreWantedLevelEv>:
  451684:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  451688:	e308251f 	movw	r2, #34079	; 0x851f
  45168c:	e5903018 	ldr	r3, [r0, #24]
  451690:	e34521eb 	movt	r2, #20971	; 0x51eb
  451694:	e59f40a0 	ldr	r4, [pc, #160]	; 45173c <_ZN18WantedLevelManager18restoreWantedLevelEv+0xb8>
  451698:	e1a05000 	mov	r5, r0
  45169c:	e0c21392 	smull	r1, r2, r2, r3
  4516a0:	e08f4004 	add	r4, pc, r4
  4516a4:	e59f1094 	ldr	r1, [pc, #148]	; 451740 <_ZN18WantedLevelManager18restoreWantedLevelEv+0xbc>
  4516a8:	e580300c 	str	r3, [r0, #12]
  4516ac:	e7947001 	ldr	r7, [r4, r1]
  4516b0:	e1a01fc3 	asr	r1, r3, #31
  4516b4:	e06122c2 	rsb	r2, r1, r2, asr #5
  4516b8:	e5802004 	str	r2, [r0, #4]
  4516bc:	e5973000 	ldr	r3, [r7]
  4516c0:	e3130001 	tst	r3, #1	; 0x1
  4516c4:	0a000005 	beq	4516e0 <_ZN18WantedLevelManager18restoreWantedLevelEv+0x5c>
  4516c8:	e59f6074 	ldr	r6, [pc, #116]	; 451744 <_ZN18WantedLevelManager18restoreWantedLevelEv+0xc0>
  4516cc:	e3520005 	cmp	r2, #5	; 0x5
  4516d0:	e7943006 	ldr	r3, [r4, r6]
  4516d4:	e59330f0 	ldr	r3, [r3, #240]
  4516d8:	9583206c 	strls	r2, [r3, #108]
  4516dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4516e0:	e1a00007 	mov	r0, r7
  4516e4:	ebfc7df3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4516e8:	e3500000 	cmp	r0, #0	; 0x0
  4516ec:	05952004 	ldreq	r2, [r5, #4]
  4516f0:	0afffff4 	beq	4516c8 <_ZN18WantedLevelManager18restoreWantedLevelEv+0x44>
  4516f4:	e59f6048 	ldr	r6, [pc, #72]	; 451744 <_ZN18WantedLevelManager18restoreWantedLevelEv+0xc0>
  4516f8:	e7948006 	ldr	r8, [r4, r6]
  4516fc:	e1a00008 	mov	r0, r8
  451700:	ebff3afc 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  451704:	e1a00007 	mov	r0, r7
  451708:	ebfc7e98 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  45170c:	e59f3034 	ldr	r3, [pc, #52]	; 451748 <_ZN18WantedLevelManager18restoreWantedLevelEv+0xc4>
  451710:	e1a00008 	mov	r0, r8
  451714:	e7941003 	ldr	r1, [r4, r3]
  451718:	e59f302c 	ldr	r3, [pc, #44]	; 45174c <_ZN18WantedLevelManager18restoreWantedLevelEv+0xc8>
  45171c:	e7942003 	ldr	r2, [r4, r3]
  451720:	ebfc7cbe 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  451724:	e7943006 	ldr	r3, [r4, r6]
  451728:	e5952004 	ldr	r2, [r5, #4]
  45172c:	e59330f0 	ldr	r3, [r3, #240]
  451730:	e3520005 	cmp	r2, #5	; 0x5
  451734:	9583206c 	strls	r2, [r3, #108]
  451738:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45173c:	00a33e04 	.word	0x00a33e04
  451740:	00002200 	.word	0x00002200
  451744:	00002558 	.word	0x00002558
  451748:	00002714 	.word	0x00002714
  45174c:	00001838 	.word	0x00001838
