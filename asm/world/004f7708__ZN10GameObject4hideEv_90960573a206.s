/* _ZN10GameObject4hideEv
 * GameObject::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5368
 * Address: 0x004f7708  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 5368
 * Status: analysis listing
 */

004f7708 <_ZN10GameObject4hideEv>:
  4f7708:	e92d4010 	push	{r4, lr}
  4f770c:	e59010f0 	ldr	r1, [r0, #240]
  4f7710:	e1a04000 	mov	r4, r0
  4f7714:	e3510000 	cmp	r1, #0	; 0x0
  4f7718:	d8bd8010 	pople	{r4, pc}
  4f771c:	e2411001 	sub	r1, r1, #1	; 0x1
  4f7720:	e58010f0 	str	r1, [r0, #240]
  4f7724:	e3510000 	cmp	r1, #0	; 0x0
  4f7728:	18bd8010 	popne	{r4, pc}
  4f772c:	ebfa4c41 	bl	38a838 <_ZN11LevelObject4hideEb>
  4f7730:	e5943000 	ldr	r3, [r4]
  4f7734:	e1a00004 	mov	r0, r4
  4f7738:	e1a0e00f 	mov	lr, pc
  4f773c:	e593f008 	ldr	pc, [r3, #8]
  4f7740:	e5943024 	ldr	r3, [r4, #36]
  4f7744:	e3530000 	cmp	r3, #0	; 0x0
  4f7748:	0a000003 	beq	4f775c <_ZN10GameObject4hideEv+0x54>
  4f774c:	e1a00003 	mov	r0, r3
  4f7750:	e5933000 	ldr	r3, [r3]
  4f7754:	e1a0e00f 	mov	lr, pc
  4f7758:	e593f07c 	ldr	pc, [r3, #124]
  4f775c:	e5943034 	ldr	r3, [r4, #52]
  4f7760:	e1a01004 	mov	r1, r4
  4f7764:	e5942008 	ldr	r2, [r4, #8]
  4f7768:	e1a00003 	mov	r0, r3
  4f776c:	e3c22002 	bic	r2, r2, #2	; 0x2
  4f7770:	e5842008 	str	r2, [r4, #8]
  4f7774:	e5933000 	ldr	r3, [r3]
  4f7778:	e1a0e00f 	mov	lr, pc
  4f777c:	e593f00c 	ldr	pc, [r3, #12]
  4f7780:	e594000c 	ldr	r0, [r4, #12]
  4f7784:	e1a01004 	mov	r1, r4
  4f7788:	e3a02001 	mov	r2, #1	; 0x1
  4f778c:	eb039931 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4f7790:	e5d430ee 	ldrb	r3, [r4, #238]
  4f7794:	e3530000 	cmp	r3, #0	; 0x0
  4f7798:	08bd8010 	popeq	{r4, pc}
  4f779c:	e59400b0 	ldr	r0, [r4, #176]
  4f77a0:	e3500000 	cmp	r0, #0	; 0x0
  4f77a4:	08bd8010 	popeq	{r4, pc}
  4f77a8:	e1d030b4 	ldrh	r3, [r0, #4]
  4f77ac:	e3130901 	tst	r3, #16384	; 0x4000
  4f77b0:	08bd8010 	popeq	{r4, pc}
  4f77b4:	e3a01000 	mov	r1, #0	; 0x0
  4f77b8:	e8bd4010 	pop	{r4, lr}
  4f77bc:	ea11cb24 	b	96a454 <_ZN6b2Body9SetActiveEb>
