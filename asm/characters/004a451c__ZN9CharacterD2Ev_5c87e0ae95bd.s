/* _ZN9CharacterD2Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23389
 * Address: 0x004a451c  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23389
 * Status: analysis listing
 */

004a451c <_ZN9CharacterD2Ev>:
  4a451c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a4520:	e59f51a8 	ldr	r5, [pc, #424]	; 4a46d0 <_ZN9CharacterD2Ev+0x1b4>
  4a4524:	e59f31a8 	ldr	r3, [pc, #424]	; 4a46d4 <_ZN9CharacterD2Ev+0x1b8>
  4a4528:	e1a06000 	mov	r6, r0
  4a452c:	e08f5005 	add	r5, pc, r5
  4a4530:	e5900ad4 	ldr	r0, [r0, #2772]
  4a4534:	e7953003 	ldr	r3, [r5, r3]
  4a4538:	e3500000 	cmp	r0, #0	; 0x0
  4a453c:	e2832f86 	add	r2, r3, #536	; 0x218
  4a4540:	e2833008 	add	r3, r3, #8	; 0x8
  4a4544:	e5862004 	str	r2, [r6, #4]
  4a4548:	e5863000 	str	r3, [r6]
  4a454c:	0a000001 	beq	4a4558 <_ZN9CharacterD2Ev+0x3c>
  4a4550:	e3a01000 	mov	r1, #0	; 0x0
  4a4554:	ebfb9f89 	bl	38c380 <_Z10CustomFreePvi>
  4a4558:	e5960ac4 	ldr	r0, [r6, #2756]
  4a455c:	e3500000 	cmp	r0, #0	; 0x0
  4a4560:	0a000001 	beq	4a456c <_ZN9CharacterD2Ev+0x50>
  4a4564:	e3a01000 	mov	r1, #0	; 0x0
  4a4568:	ebfb9f84 	bl	38c380 <_Z10CustomFreePvi>
  4a456c:	e2860ea7 	add	r0, r6, #2672	; 0xa70
  4a4570:	e2800008 	add	r0, r0, #8	; 0x8
  4a4574:	eb11d09f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4578:	e5963930 	ldr	r3, [r6, #2352]
  4a457c:	e1a00003 	mov	r0, r3
  4a4580:	e5933000 	ldr	r3, [r3]
  4a4584:	e1a0e00f 	mov	lr, pc
  4a4588:	e593f020 	ldr	pc, [r3, #32]
  4a458c:	e5964758 	ldr	r4, [r6, #1880]
  4a4590:	e596775c 	ldr	r7, [r6, #1884]
  4a4594:	e1540007 	cmp	r4, r7
  4a4598:	0a000007 	beq	4a45bc <_ZN9CharacterD2Ev+0xa0>
  4a459c:	e59f3134 	ldr	r3, [pc, #308]	; 4a46d8 <_ZN9CharacterD2Ev+0x1bc>
  4a45a0:	e7958003 	ldr	r8, [r5, r3]
  4a45a4:	e4945004 	ldr	r5, [r4], #4
  4a45a8:	e245500c 	sub	r5, r5, #12	; 0xc
  4a45ac:	e1550008 	cmp	r5, r8
  4a45b0:	1a00003e 	bne	4a46b0 <_ZN9CharacterD2Ev+0x194>
  4a45b4:	e1570004 	cmp	r7, r4
  4a45b8:	1afffff9 	bne	4a45a4 <_ZN9CharacterD2Ev+0x88>
  4a45bc:	e5960758 	ldr	r0, [r6, #1880]
  4a45c0:	e3500000 	cmp	r0, #0	; 0x0
  4a45c4:	0a000001 	beq	4a45d0 <_ZN9CharacterD2Ev+0xb4>
  4a45c8:	e3a01000 	mov	r1, #0	; 0x0
  4a45cc:	ebfb9f6b 	bl	38c380 <_Z10CustomFreePvi>
  4a45d0:	e5960724 	ldr	r0, [r6, #1828]
  4a45d4:	e3500000 	cmp	r0, #0	; 0x0
  4a45d8:	0a000001 	beq	4a45e4 <_ZN9CharacterD2Ev+0xc8>
  4a45dc:	e3a01000 	mov	r1, #0	; 0x0
  4a45e0:	ebfb9f66 	bl	38c380 <_Z10CustomFreePvi>
  4a45e4:	e5960718 	ldr	r0, [r6, #1816]
  4a45e8:	e3500000 	cmp	r0, #0	; 0x0
  4a45ec:	0a000001 	beq	4a45f8 <_ZN9CharacterD2Ev+0xdc>
  4a45f0:	e3a01000 	mov	r1, #0	; 0x0
  4a45f4:	ebfb9f61 	bl	38c380 <_Z10CustomFreePvi>
  4a45f8:	e596070c 	ldr	r0, [r6, #1804]
  4a45fc:	e3500000 	cmp	r0, #0	; 0x0
  4a4600:	0a000001 	beq	4a460c <_ZN9CharacterD2Ev+0xf0>
  4a4604:	e3a01000 	mov	r1, #0	; 0x0
  4a4608:	ebfb9f5c 	bl	38c380 <_Z10CustomFreePvi>
  4a460c:	e59605c0 	ldr	r0, [r6, #1472]
  4a4610:	e3500000 	cmp	r0, #0	; 0x0
  4a4614:	0a000001 	beq	4a4620 <_ZN9CharacterD2Ev+0x104>
  4a4618:	e3a01000 	mov	r1, #0	; 0x0
  4a461c:	ebfb9f57 	bl	38c380 <_Z10CustomFreePvi>
  4a4620:	e59655b4 	ldr	r5, [r6, #1460]
  4a4624:	e59675b8 	ldr	r7, [r6, #1464]
  4a4628:	e1550007 	cmp	r5, r7
  4a462c:	1a00000b 	bne	4a4660 <_ZN9CharacterD2Ev+0x144>
  4a4630:	ea000013 	b	4a4684 <_ZN9CharacterD2Ev+0x168>
  4a4634:	e3a01001 	mov	r1, #1	; 0x1
  4a4638:	e1a00004 	mov	r0, r4
  4a463c:	ebfb898d 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a4640:	e3500000 	cmp	r0, #0	; 0x0
  4a4644:	1a000003 	bne	4a4658 <_ZN9CharacterD2Ev+0x13c>
  4a4648:	e1a00004 	mov	r0, r4
  4a464c:	eb0a9b5c 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a4650:	e1a00004 	mov	r0, r4
  4a4654:	ebfba002 	bl	38c664 <_ZdlPv>
  4a4658:	e1570005 	cmp	r7, r5
  4a465c:	0a000008 	beq	4a4684 <_ZN9CharacterD2Ev+0x168>
  4a4660:	e4954004 	ldr	r4, [r5], #4
  4a4664:	e3540000 	cmp	r4, #0	; 0x0
  4a4668:	0afffffa 	beq	4a4658 <_ZN9CharacterD2Ev+0x13c>
  4a466c:	e5943000 	ldr	r3, [r4]
  4a4670:	e3530002 	cmp	r3, #2	; 0x2
  4a4674:	1affffee 	bne	4a4634 <_ZN9CharacterD2Ev+0x118>
  4a4678:	e1a00004 	mov	r0, r4
  4a467c:	eb0aa1db 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a4680:	eaffffeb 	b	4a4634 <_ZN9CharacterD2Ev+0x118>
  4a4684:	e59605b4 	ldr	r0, [r6, #1460]
  4a4688:	e3500000 	cmp	r0, #0	; 0x0
  4a468c:	0a000001 	beq	4a4698 <_ZN9CharacterD2Ev+0x17c>
  4a4690:	e3a01000 	mov	r1, #0	; 0x0
  4a4694:	ebfb9f39 	bl	38c380 <_Z10CustomFreePvi>
  4a4698:	e286006c 	add	r0, r6, #108	; 0x6c
  4a469c:	eb00a321 	bl	4cd328 <_ZN17CharacterAnimatorD2Ev>
  4a46a0:	e1a00006 	mov	r0, r6
  4a46a4:	ebfc98ae 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a46a8:	e1a00006 	mov	r0, r6
  4a46ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a46b0:	e3e01000 	mvn	r1, #0	; 0x0
  4a46b4:	e2850008 	add	r0, r5, #8	; 0x8
  4a46b8:	eb1f7e08 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a46bc:	e3500000 	cmp	r0, #0	; 0x0
  4a46c0:	caffffbb 	bgt	4a45b4 <_ZN9CharacterD2Ev+0x98>
  4a46c4:	e1a00005 	mov	r0, r5
  4a46c8:	ebfb9f8b 	bl	38c4fc <_Z10GlitchFreePv>
  4a46cc:	eaffffb8 	b	4a45b4 <_ZN9CharacterD2Ev+0x98>
  4a46d0:	009e0f78 	.word	0x009e0f78
  4a46d4:	00002dfc 	.word	0x00002dfc
  4a46d8:	00002a74 	.word	0x00002a74
