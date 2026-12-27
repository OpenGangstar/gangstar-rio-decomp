/* _ZN3NPC10tagForKillEbb
 * NPC::tagForKill(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30588
 * Address: 0x004a967c  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30588
 * Status: analysis listing
 */

004a967c <_ZN3NPC10tagForKillEbb>:
  4a967c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a9680:	e59f310c 	ldr	r3, [pc, #268]	; 4a9794 <_ZN3NPC10tagForKillEbb+0x118>
  4a9684:	e1a06002 	mov	r6, r2
  4a9688:	e5902050 	ldr	r2, [r0, #80]
  4a968c:	e79f3003 	ldr	r3, [pc, r3]
  4a9690:	e1a05001 	mov	r5, r1
  4a9694:	e1a04000 	mov	r4, r0
  4a9698:	e1a01302 	lsl	r1, r2, #6
  4a969c:	e5933010 	ldr	r3, [r3, #16]
  4a96a0:	e0412182 	sub	r2, r1, r2, lsl #3
  4a96a4:	e0833002 	add	r3, r3, r2
  4a96a8:	e5932028 	ldr	r2, [r3, #40]
  4a96ac:	e5933024 	ldr	r3, [r3, #36]
  4a96b0:	e1530002 	cmp	r3, r2
  4a96b4:	0a000004 	beq	4a96cc <_ZN3NPC10tagForKillEbb+0x50>
  4a96b8:	e5933000 	ldr	r3, [r3]
  4a96bc:	e3530000 	cmp	r3, #0	; 0x0
  4a96c0:	ba000001 	blt	4a96cc <_ZN3NPC10tagForKillEbb+0x50>
  4a96c4:	e3a01026 	mov	r1, #38	; 0x26
  4a96c8:	ebfc8575 	bl	3caca4 <_ZN11LevelObject10setMapIconEi>
  4a96cc:	e3550000 	cmp	r5, #0	; 0x0
  4a96d0:	0a000012 	beq	4a9720 <_ZN3NPC10tagForKillEbb+0xa4>
  4a96d4:	e5942b0c 	ldr	r2, [r4, #2828]
  4a96d8:	e3560000 	cmp	r6, #0	; 0x0
  4a96dc:	e5943008 	ldr	r3, [r4, #8]
  4a96e0:	e3822602 	orr	r2, r2, #2097152	; 0x200000
  4a96e4:	e5842b0c 	str	r2, [r4, #2828]
  4a96e8:	e3833004 	orr	r3, r3, #4	; 0x4
  4a96ec:	e5843008 	str	r3, [r4, #8]
  4a96f0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4a96f4:	e1a00004 	mov	r0, r4
  4a96f8:	e3a01000 	mov	r1, #0	; 0x0
  4a96fc:	ebfc87bf 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4a9700:	e3a01001 	mov	r1, #1	; 0x1
  4a9704:	e1a02001 	mov	r2, r1
  4a9708:	e1a00004 	mov	r0, r4
  4a970c:	ebfddb7d 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4a9710:	ebfb9cbd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4a9714:	e1a01004 	mov	r1, r4
  4a9718:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4a971c:	eafeb078 	b	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  4a9720:	e5943b0c 	ldr	r3, [r4, #2828]
  4a9724:	e1a01005 	mov	r1, r5
  4a9728:	e1a00004 	mov	r0, r4
  4a972c:	e3a02001 	mov	r2, #1	; 0x1
  4a9730:	e3c33602 	bic	r3, r3, #2097152	; 0x200000
  4a9734:	e5843b0c 	str	r3, [r4, #2828]
  4a9738:	ebfddb72 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4a973c:	ebfb9cb2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4a9740:	e1a06000 	mov	r6, r0
  4a9744:	e5b670fc 	ldr	r7, [r6, #252]!
  4a9748:	e1570006 	cmp	r7, r6
  4a974c:	0a000006 	beq	4a976c <_ZN3NPC10tagForKillEbb+0xf0>
  4a9750:	e5973008 	ldr	r3, [r7, #8]
  4a9754:	e5975000 	ldr	r5, [r7]
  4a9758:	e1540003 	cmp	r4, r3
  4a975c:	0a000006 	beq	4a977c <_ZN3NPC10tagForKillEbb+0x100>
  4a9760:	e1560005 	cmp	r6, r5
  4a9764:	e1a07005 	mov	r7, r5
  4a9768:	1afffff8 	bne	4a9750 <_ZN3NPC10tagForKillEbb+0xd4>
  4a976c:	e1a00004 	mov	r0, r4
  4a9770:	e3e01000 	mvn	r1, #0	; 0x0
  4a9774:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4a9778:	eafc87a0 	b	3cb600 <_ZN11LevelObject13showHighlightEi>
  4a977c:	e1a00007 	mov	r0, r7
  4a9780:	eb1e472c 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4a9784:	e1a00007 	mov	r0, r7
  4a9788:	e3a01000 	mov	r1, #0	; 0x0
  4a978c:	ebfb8afb 	bl	38c380 <_Z10CustomFreePvi>
  4a9790:	eafffff2 	b	4a9760 <_ZN3NPC10tagForKillEbb+0xe4>
  4a9794:	009df418 	.word	0x009df418
