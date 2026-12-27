/* _ZN10GameObject4showEv
 * GameObject::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15194
 * Address: 0x004f7608  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 15194
 * Status: analysis listing
 */

004f7608 <_ZN10GameObject4showEv>:
  4f7608:	e92d4010 	push	{r4, lr}
  4f760c:	e59010f0 	ldr	r1, [r0, #240]
  4f7610:	e1a04000 	mov	r4, r0
  4f7614:	e3510000 	cmp	r1, #0	; 0x0
  4f7618:	0a000002 	beq	4f7628 <_ZN10GameObject4showEv+0x20>
  4f761c:	e2811001 	add	r1, r1, #1	; 0x1
  4f7620:	e58410f0 	str	r1, [r4, #240]
  4f7624:	e8bd8010 	pop	{r4, pc}
  4f7628:	ebfa4c9a 	bl	38a898 <_ZN11LevelObject4showEb>
  4f762c:	e5943030 	ldr	r3, [r4, #48]
  4f7630:	e513100c 	ldr	r1, [r3, #-12]
  4f7634:	e3510000 	cmp	r1, #0	; 0x0
  4f7638:	0a00002c 	beq	4f76f0 <_ZN10GameObject4showEv+0xe8>
  4f763c:	e3a01000 	mov	r1, #0	; 0x0
  4f7640:	e3a03001 	mov	r3, #1	; 0x1
  4f7644:	e594c000 	ldr	ip, [r4]
  4f7648:	e1a00004 	mov	r0, r4
  4f764c:	e1a02001 	mov	r2, r1
  4f7650:	e1a0e00f 	mov	lr, pc
  4f7654:	e59cf004 	ldr	pc, [ip, #4]
  4f7658:	e5943024 	ldr	r3, [r4, #36]
  4f765c:	e3530000 	cmp	r3, #0	; 0x0
  4f7660:	0a000006 	beq	4f7680 <_ZN10GameObject4showEv+0x78>
  4f7664:	e59f3098 	ldr	r3, [pc, #152]	; 4f7704 <_ZN10GameObject4showEv+0xfc>
  4f7668:	e79f0003 	ldr	r0, [pc, r3]
  4f766c:	ebfbdae1 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4f7670:	e2841024 	add	r1, r4, #36	; 0x24
  4f7674:	e5903000 	ldr	r3, [r0]
  4f7678:	e1a0e00f 	mov	lr, pc
  4f767c:	e593f070 	ldr	pc, [r3, #112]
  4f7680:	e5943034 	ldr	r3, [r4, #52]
  4f7684:	e1a01004 	mov	r1, r4
  4f7688:	e5942008 	ldr	r2, [r4, #8]
  4f768c:	e1a00003 	mov	r0, r3
  4f7690:	e3822002 	orr	r2, r2, #2	; 0x2
  4f7694:	e5842008 	str	r2, [r4, #8]
  4f7698:	e5933000 	ldr	r3, [r3]
  4f769c:	e1a0e00f 	mov	lr, pc
  4f76a0:	e593f00c 	ldr	pc, [r3, #12]
  4f76a4:	e594000c 	ldr	r0, [r4, #12]
  4f76a8:	e1a01004 	mov	r1, r4
  4f76ac:	e3a02000 	mov	r2, #0	; 0x0
  4f76b0:	eb039968 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4f76b4:	e5d430ee 	ldrb	r3, [r4, #238]
  4f76b8:	e3530000 	cmp	r3, #0	; 0x0
  4f76bc:	0a000007 	beq	4f76e0 <_ZN10GameObject4showEv+0xd8>
  4f76c0:	e59400b0 	ldr	r0, [r4, #176]
  4f76c4:	e3500000 	cmp	r0, #0	; 0x0
  4f76c8:	0a000004 	beq	4f76e0 <_ZN10GameObject4showEv+0xd8>
  4f76cc:	e1d030b4 	ldrh	r3, [r0, #4]
  4f76d0:	e3130901 	tst	r3, #16384	; 0x4000
  4f76d4:	1a000001 	bne	4f76e0 <_ZN10GameObject4showEv+0xd8>
  4f76d8:	e3a01001 	mov	r1, #1	; 0x1
  4f76dc:	eb11cb5c 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f76e0:	e59410f0 	ldr	r1, [r4, #240]
  4f76e4:	e2811001 	add	r1, r1, #1	; 0x1
  4f76e8:	e58410f0 	str	r1, [r4, #240]
  4f76ec:	e8bd8010 	pop	{r4, pc}
  4f76f0:	e5943000 	ldr	r3, [r4]
  4f76f4:	e1a00004 	mov	r0, r4
  4f76f8:	e1a0e00f 	mov	lr, pc
  4f76fc:	e593f13c 	ldr	pc, [r3, #316]
  4f7700:	eaffffcd 	b	4f763c <_ZN10GameObject4showEv+0x34>
  4f7704:	009903f0 	.word	0x009903f0
