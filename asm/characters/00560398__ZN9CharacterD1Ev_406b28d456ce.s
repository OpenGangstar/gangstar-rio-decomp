/* _ZN9CharacterD1Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25840
 * Address: 0x00560398  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25840
 * Status: analysis listing
 */

00560398 <_ZN9CharacterD1Ev>:
  560398:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  56039c:	e59f51a8 	ldr	r5, [pc, #424]	; 56054c <_ZN9CharacterD1Ev+0x1b4>
  5603a0:	e59f31a8 	ldr	r3, [pc, #424]	; 560550 <_ZN9CharacterD1Ev+0x1b8>
  5603a4:	e1a06000 	mov	r6, r0
  5603a8:	e08f5005 	add	r5, pc, r5
  5603ac:	e5900ad4 	ldr	r0, [r0, #2772]
  5603b0:	e7953003 	ldr	r3, [r5, r3]
  5603b4:	e3500000 	cmp	r0, #0	; 0x0
  5603b8:	e2832f86 	add	r2, r3, #536	; 0x218
  5603bc:	e2833008 	add	r3, r3, #8	; 0x8
  5603c0:	e5862004 	str	r2, [r6, #4]
  5603c4:	e5863000 	str	r3, [r6]
  5603c8:	0a000001 	beq	5603d4 <_ZN9CharacterD1Ev+0x3c>
  5603cc:	e3a01000 	mov	r1, #0	; 0x0
  5603d0:	ebf8afea 	bl	38c380 <_Z10CustomFreePvi>
  5603d4:	e5960ac4 	ldr	r0, [r6, #2756]
  5603d8:	e3500000 	cmp	r0, #0	; 0x0
  5603dc:	0a000001 	beq	5603e8 <_ZN9CharacterD1Ev+0x50>
  5603e0:	e3a01000 	mov	r1, #0	; 0x0
  5603e4:	ebf8afe5 	bl	38c380 <_Z10CustomFreePvi>
  5603e8:	e2860ea7 	add	r0, r6, #2672	; 0xa70
  5603ec:	e2800008 	add	r0, r0, #8	; 0x8
  5603f0:	eb0ee100 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5603f4:	e5963930 	ldr	r3, [r6, #2352]
  5603f8:	e1a00003 	mov	r0, r3
  5603fc:	e5933000 	ldr	r3, [r3]
  560400:	e1a0e00f 	mov	lr, pc
  560404:	e593f020 	ldr	pc, [r3, #32]
  560408:	e5964758 	ldr	r4, [r6, #1880]
  56040c:	e596775c 	ldr	r7, [r6, #1884]
  560410:	e1540007 	cmp	r4, r7
  560414:	0a000007 	beq	560438 <_ZN9CharacterD1Ev+0xa0>
  560418:	e59f3134 	ldr	r3, [pc, #308]	; 560554 <_ZN9CharacterD1Ev+0x1bc>
  56041c:	e7958003 	ldr	r8, [r5, r3]
  560420:	e4945004 	ldr	r5, [r4], #4
  560424:	e245500c 	sub	r5, r5, #12	; 0xc
  560428:	e1550008 	cmp	r5, r8
  56042c:	1a00003e 	bne	56052c <_ZN9CharacterD1Ev+0x194>
  560430:	e1570004 	cmp	r7, r4
  560434:	1afffff9 	bne	560420 <_ZN9CharacterD1Ev+0x88>
  560438:	e5960758 	ldr	r0, [r6, #1880]
  56043c:	e3500000 	cmp	r0, #0	; 0x0
  560440:	0a000001 	beq	56044c <_ZN9CharacterD1Ev+0xb4>
  560444:	e3a01000 	mov	r1, #0	; 0x0
  560448:	ebf8afcc 	bl	38c380 <_Z10CustomFreePvi>
  56044c:	e5960724 	ldr	r0, [r6, #1828]
  560450:	e3500000 	cmp	r0, #0	; 0x0
  560454:	0a000001 	beq	560460 <_ZN9CharacterD1Ev+0xc8>
  560458:	e3a01000 	mov	r1, #0	; 0x0
  56045c:	ebf8afc7 	bl	38c380 <_Z10CustomFreePvi>
  560460:	e5960718 	ldr	r0, [r6, #1816]
  560464:	e3500000 	cmp	r0, #0	; 0x0
  560468:	0a000001 	beq	560474 <_ZN9CharacterD1Ev+0xdc>
  56046c:	e3a01000 	mov	r1, #0	; 0x0
  560470:	ebf8afc2 	bl	38c380 <_Z10CustomFreePvi>
  560474:	e596070c 	ldr	r0, [r6, #1804]
  560478:	e3500000 	cmp	r0, #0	; 0x0
  56047c:	0a000001 	beq	560488 <_ZN9CharacterD1Ev+0xf0>
  560480:	e3a01000 	mov	r1, #0	; 0x0
  560484:	ebf8afbd 	bl	38c380 <_Z10CustomFreePvi>
  560488:	e59605c0 	ldr	r0, [r6, #1472]
  56048c:	e3500000 	cmp	r0, #0	; 0x0
  560490:	0a000001 	beq	56049c <_ZN9CharacterD1Ev+0x104>
  560494:	e3a01000 	mov	r1, #0	; 0x0
  560498:	ebf8afb8 	bl	38c380 <_Z10CustomFreePvi>
  56049c:	e59655b4 	ldr	r5, [r6, #1460]
  5604a0:	e59675b8 	ldr	r7, [r6, #1464]
  5604a4:	e1550007 	cmp	r5, r7
  5604a8:	1a00000b 	bne	5604dc <_ZN9CharacterD1Ev+0x144>
  5604ac:	ea000013 	b	560500 <_ZN9CharacterD1Ev+0x168>
  5604b0:	e3a01001 	mov	r1, #1	; 0x1
  5604b4:	e1a00004 	mov	r0, r4
  5604b8:	ebf899ee 	bl	386c78 <__aeabi_uwrite8+0x648>
  5604bc:	e3500000 	cmp	r0, #0	; 0x0
  5604c0:	1a000003 	bne	5604d4 <_ZN9CharacterD1Ev+0x13c>
  5604c4:	e1a00004 	mov	r0, r4
  5604c8:	eb07abbd 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5604cc:	e1a00004 	mov	r0, r4
  5604d0:	ebf8b063 	bl	38c664 <_ZdlPv>
  5604d4:	e1570005 	cmp	r7, r5
  5604d8:	0a000008 	beq	560500 <_ZN9CharacterD1Ev+0x168>
  5604dc:	e4954004 	ldr	r4, [r5], #4
  5604e0:	e3540000 	cmp	r4, #0	; 0x0
  5604e4:	0afffffa 	beq	5604d4 <_ZN9CharacterD1Ev+0x13c>
  5604e8:	e5943000 	ldr	r3, [r4]
  5604ec:	e3530002 	cmp	r3, #2	; 0x2
  5604f0:	1affffee 	bne	5604b0 <_ZN9CharacterD1Ev+0x118>
  5604f4:	e1a00004 	mov	r0, r4
  5604f8:	eb07b23c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5604fc:	eaffffeb 	b	5604b0 <_ZN9CharacterD1Ev+0x118>
  560500:	e59605b4 	ldr	r0, [r6, #1460]
  560504:	e3500000 	cmp	r0, #0	; 0x0
  560508:	0a000001 	beq	560514 <_ZN9CharacterD1Ev+0x17c>
  56050c:	e3a01000 	mov	r1, #0	; 0x0
  560510:	ebf8af9a 	bl	38c380 <_Z10CustomFreePvi>
  560514:	e286006c 	add	r0, r6, #108	; 0x6c
  560518:	ebfdb382 	bl	4cd328 <_ZN17CharacterAnimatorD2Ev>
  56051c:	e1a00006 	mov	r0, r6
  560520:	ebf9a90f 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  560524:	e1a00006 	mov	r0, r6
  560528:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  56052c:	e3e01000 	mvn	r1, #0	; 0x0
  560530:	e2850008 	add	r0, r5, #8	; 0x8
  560534:	eb1c8e69 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  560538:	e3500000 	cmp	r0, #0	; 0x0
  56053c:	caffffbb 	bgt	560430 <_ZN9CharacterD1Ev+0x98>
  560540:	e1a00005 	mov	r0, r5
  560544:	ebf8afec 	bl	38c4fc <_Z10GlitchFreePv>
  560548:	eaffffb8 	b	560430 <_ZN9CharacterD1Ev+0x98>
  56054c:	009250fc 	.word	0x009250fc
  560550:	00002dfc 	.word	0x00002dfc
  560554:	00002a74 	.word	0x00002a74
