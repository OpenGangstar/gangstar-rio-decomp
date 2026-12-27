/* _ZN6Player8setLevelEib
 * Player::setLevel(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28556
 * Address: 0x004b792c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28556
 * Status: analysis listing
 */

004b792c <_ZN6Player8setLevelEib>:
  4b792c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b7930:	e1a06002 	mov	r6, r2
  4b7934:	e59f40a0 	ldr	r4, [pc, #160]	; 4b79dc <_ZN6Player8setLevelEib+0xb0>
  4b7938:	e1a05000 	mov	r5, r0
  4b793c:	eb03716a 	bl	593eec <_ZN9Character8setLevelEi>
  4b7940:	e3560000 	cmp	r6, #0	; 0x0
  4b7944:	e08f4004 	add	r4, pc, r4
  4b7948:	1a000004 	bne	4b7960 <_ZN6Player8setLevelEib+0x34>
  4b794c:	e59f308c 	ldr	r3, [pc, #140]	; 4b79e0 <_ZN6Player8setLevelEib+0xb4>
  4b7950:	e595167c 	ldr	r1, [r5, #1660]
  4b7954:	e7940003 	ldr	r0, [r4, r3]
  4b7958:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b795c:	eafea2f7 	b	460540 <_ZN18AchievementManager21recordReputationLevelEi>
  4b7960:	e59f307c 	ldr	r3, [pc, #124]	; 4b79e4 <_ZN6Player8setLevelEib+0xb8>
  4b7964:	e595167c 	ldr	r1, [r5, #1660]
  4b7968:	e7947003 	ldr	r7, [r4, r3]
  4b796c:	e2811001 	add	r1, r1, #1	; 0x1
  4b7970:	e59f3070 	ldr	r3, [pc, #112]	; 4b79e8 <_ZN6Player8setLevelEib+0xbc>
  4b7974:	e7942003 	ldr	r2, [r4, r3]
  4b7978:	e5973000 	ldr	r3, [r7]
  4b797c:	e3130001 	tst	r3, #1	; 0x1
  4b7980:	e5821000 	str	r1, [r2]
  4b7984:	0a000003 	beq	4b7998 <_ZN6Player8setLevelEib+0x6c>
  4b7988:	e59f605c 	ldr	r6, [pc, #92]	; 4b79ec <_ZN6Player8setLevelEib+0xc0>
  4b798c:	e7940006 	ldr	r0, [r4, r6]
  4b7990:	ebfe962b 	bl	45d244 <_ZN8Tracking13sampleAndSaveEv>
  4b7994:	eaffffec 	b	4b794c <_ZN6Player8setLevelEib+0x20>
  4b7998:	e1a00007 	mov	r0, r7
  4b799c:	ebfae545 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4b79a0:	e3500000 	cmp	r0, #0	; 0x0
  4b79a4:	0afffff7 	beq	4b7988 <_ZN6Player8setLevelEib+0x5c>
  4b79a8:	e59f603c 	ldr	r6, [pc, #60]	; 4b79ec <_ZN6Player8setLevelEib+0xc0>
  4b79ac:	e7948006 	ldr	r8, [r4, r6]
  4b79b0:	e1a00008 	mov	r0, r8
  4b79b4:	ebfe95f4 	bl	45d18c <_ZN8TrackingC1Ev>
  4b79b8:	e1a00007 	mov	r0, r7
  4b79bc:	ebfae5eb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4b79c0:	e59f3028 	ldr	r3, [pc, #40]	; 4b79f0 <_ZN6Player8setLevelEib+0xc4>
  4b79c4:	e1a00008 	mov	r0, r8
  4b79c8:	e7941003 	ldr	r1, [r4, r3]
  4b79cc:	e59f3020 	ldr	r3, [pc, #32]	; 4b79f4 <_ZN6Player8setLevelEib+0xc8>
  4b79d0:	e7942003 	ldr	r2, [r4, r3]
  4b79d4:	ebfae411 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4b79d8:	eaffffeb 	b	4b798c <_ZN6Player8setLevelEib+0x60>
  4b79dc:	009cdb60 	.word	0x009cdb60
  4b79e0:	00001670 	.word	0x00001670
  4b79e4:	00003bb8 	.word	0x00003bb8
  4b79e8:	00001304 	.word	0x00001304
  4b79ec:	000034a8 	.word	0x000034a8
  4b79f0:	00002870 	.word	0x00002870
  4b79f4:	00001838 	.word	0x00001838
