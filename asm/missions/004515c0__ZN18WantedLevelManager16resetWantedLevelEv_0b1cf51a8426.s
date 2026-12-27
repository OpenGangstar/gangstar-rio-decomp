/* _ZN18WantedLevelManager16resetWantedLevelEv
 * WantedLevelManager::resetWantedLevel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32563
 * Address: 0x004515c0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 32563
 * Status: analysis listing
 */

004515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>:
  4515c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4515c4:	e59f40a0 	ldr	r4, [pc, #160]	; 45166c <_ZN18WantedLevelManager16resetWantedLevelEv+0xac>
  4515c8:	e59f20a0 	ldr	r2, [pc, #160]	; 451670 <_ZN18WantedLevelManager16resetWantedLevelEv+0xb0>
  4515cc:	e3a03000 	mov	r3, #0	; 0x0
  4515d0:	e59f109c 	ldr	r1, [pc, #156]	; 451674 <_ZN18WantedLevelManager16resetWantedLevelEv+0xb4>
  4515d4:	e08f4004 	add	r4, pc, r4
  4515d8:	e5803004 	str	r3, [r0, #4]
  4515dc:	e1a05000 	mov	r5, r0
  4515e0:	e7942002 	ldr	r2, [r4, r2]
  4515e4:	e7947001 	ldr	r7, [r4, r1]
  4515e8:	e5c23000 	strb	r3, [r2]
  4515ec:	e580300c 	str	r3, [r0, #12]
  4515f0:	e5973000 	ldr	r3, [r7]
  4515f4:	e3130001 	tst	r3, #1	; 0x1
  4515f8:	0a00000a 	beq	451628 <_ZN18WantedLevelManager16resetWantedLevelEv+0x68>
  4515fc:	e59f6074 	ldr	r6, [pc, #116]	; 451678 <_ZN18WantedLevelManager16resetWantedLevelEv+0xb8>
  451600:	e7942006 	ldr	r2, [r4, r6]
  451604:	e5953004 	ldr	r3, [r5, #4]
  451608:	e59220f0 	ldr	r2, [r2, #240]
  45160c:	e3530005 	cmp	r3, #5	; 0x5
  451610:	9582306c 	strls	r3, [r2, #108]
  451614:	e3a03000 	mov	r3, #0	; 0x0
  451618:	e5853020 	str	r3, [r5, #32]
  45161c:	e5853008 	str	r3, [r5, #8]
  451620:	e585301c 	str	r3, [r5, #28]
  451624:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  451628:	e1a00007 	mov	r0, r7
  45162c:	ebfc7e21 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  451630:	e3500000 	cmp	r0, #0	; 0x0
  451634:	0afffff0 	beq	4515fc <_ZN18WantedLevelManager16resetWantedLevelEv+0x3c>
  451638:	e59f6038 	ldr	r6, [pc, #56]	; 451678 <_ZN18WantedLevelManager16resetWantedLevelEv+0xb8>
  45163c:	e7948006 	ldr	r8, [r4, r6]
  451640:	e1a00008 	mov	r0, r8
  451644:	ebff3b2b 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  451648:	e1a00007 	mov	r0, r7
  45164c:	ebfc7ec7 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  451650:	e59f3024 	ldr	r3, [pc, #36]	; 45167c <_ZN18WantedLevelManager16resetWantedLevelEv+0xbc>
  451654:	e1a00008 	mov	r0, r8
  451658:	e7941003 	ldr	r1, [r4, r3]
  45165c:	e59f301c 	ldr	r3, [pc, #28]	; 451680 <_ZN18WantedLevelManager16resetWantedLevelEv+0xc0>
  451660:	e7942003 	ldr	r2, [r4, r3]
  451664:	ebfc7ced 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  451668:	eaffffe4 	b	451600 <_ZN18WantedLevelManager16resetWantedLevelEv+0x40>
  45166c:	00a33ed0 	.word	0x00a33ed0
  451670:	00001d38 	.word	0x00001d38
  451674:	00002200 	.word	0x00002200
  451678:	00002558 	.word	0x00002558
  45167c:	00002714 	.word	0x00002714
  451680:	00001838 	.word	0x00001838
