/* _ZN12StoryManager26UnlockAllShopItemWithLevelEib
 * StoryManager::UnlockAllShopItemWithLevel(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23237
 * Address: 0x00463710  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 23237
 * Status: analysis listing
 */

00463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>:
  463710:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  463714:	e251b000 	subs	fp, r1, #0	; 0x0
  463718:	e59f5178 	ldr	r5, [pc, #376]	; 463898 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x188>
  46371c:	e1a04000 	mov	r4, r0
  463720:	e1a07002 	mov	r7, r2
  463724:	e08f5005 	add	r5, pc, r5
  463728:	b8bd8ff8 	poplt	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46372c:	e590103c 	ldr	r1, [r0, #60]
  463730:	e5903040 	ldr	r3, [r0, #64]
  463734:	e0613003 	rsb	r3, r1, r3
  463738:	e1a03143 	asr	r3, r3, #2
  46373c:	e0832103 	add	r2, r3, r3, lsl #2
  463740:	e0822202 	add	r2, r2, r2, lsl #4
  463744:	e0822402 	add	r2, r2, r2, lsl #8
  463748:	e0822802 	add	r2, r2, r2, lsl #16
  46374c:	e0833082 	add	r3, r3, r2, lsl #1
  463750:	e15b0003 	cmp	fp, r3
  463754:	2a000012 	bcs	4637a4 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x94>
  463758:	e08ba08b 	add	sl, fp, fp, lsl #1
  46375c:	e3078aec 	movw	r8, #31468	; 0x7aec
  463760:	e3408001 	movt	r8, #1	; 0x1
  463764:	e59f9130 	ldr	r9, [pc, #304]	; 46389c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x18c>
  463768:	e791610a 	ldr	r6, [r1, sl, lsl #2]
  46376c:	e1a0a10a 	lsl	sl, sl, #2
  463770:	ea000005 	b	46378c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x7c>
  463774:	e7950009 	ldr	r0, [r5, r9]
  463778:	e4961004 	ldr	r1, [r6], #4
  46377c:	e5900000 	ldr	r0, [r0]
  463780:	e7900008 	ldr	r0, [r0, r8]
  463784:	ebfe1603 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  463788:	e594103c 	ldr	r1, [r4, #60]
  46378c:	e081100a 	add	r1, r1, sl
  463790:	e1a02007 	mov	r2, r7
  463794:	e3a03000 	mov	r3, #0	; 0x0
  463798:	e5911004 	ldr	r1, [r1, #4]
  46379c:	e1510006 	cmp	r1, r6
  4637a0:	1afffff3 	bne	463774 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x64>
  4637a4:	e5941048 	ldr	r1, [r4, #72]
  4637a8:	e594304c 	ldr	r3, [r4, #76]
  4637ac:	e0613003 	rsb	r3, r1, r3
  4637b0:	e1a03143 	asr	r3, r3, #2
  4637b4:	e0832103 	add	r2, r3, r3, lsl #2
  4637b8:	e0822202 	add	r2, r2, r2, lsl #4
  4637bc:	e0822402 	add	r2, r2, r2, lsl #8
  4637c0:	e0822802 	add	r2, r2, r2, lsl #16
  4637c4:	e0833082 	add	r3, r3, r2, lsl #1
  4637c8:	e15b0003 	cmp	fp, r3
  4637cc:	2a000012 	bcs	46381c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x10c>
  4637d0:	e08ba08b 	add	sl, fp, fp, lsl #1
  4637d4:	e3078aec 	movw	r8, #31468	; 0x7aec
  4637d8:	e3408001 	movt	r8, #1	; 0x1
  4637dc:	e59f90b8 	ldr	r9, [pc, #184]	; 46389c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x18c>
  4637e0:	e791610a 	ldr	r6, [r1, sl, lsl #2]
  4637e4:	e1a0a10a 	lsl	sl, sl, #2
  4637e8:	ea000005 	b	463804 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0xf4>
  4637ec:	e7950009 	ldr	r0, [r5, r9]
  4637f0:	e4961004 	ldr	r1, [r6], #4
  4637f4:	e5900000 	ldr	r0, [r0]
  4637f8:	e7900008 	ldr	r0, [r0, r8]
  4637fc:	ebfe15e5 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  463800:	e5941048 	ldr	r1, [r4, #72]
  463804:	e081100a 	add	r1, r1, sl
  463808:	e1a02007 	mov	r2, r7
  46380c:	e3a03000 	mov	r3, #0	; 0x0
  463810:	e5911004 	ldr	r1, [r1, #4]
  463814:	e1510006 	cmp	r1, r6
  463818:	1afffff3 	bne	4637ec <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0xdc>
  46381c:	e5941054 	ldr	r1, [r4, #84]
  463820:	e5943058 	ldr	r3, [r4, #88]
  463824:	e0613003 	rsb	r3, r1, r3
  463828:	e1a03143 	asr	r3, r3, #2
  46382c:	e0832103 	add	r2, r3, r3, lsl #2
  463830:	e0822202 	add	r2, r2, r2, lsl #4
  463834:	e0822402 	add	r2, r2, r2, lsl #8
  463838:	e0822802 	add	r2, r2, r2, lsl #16
  46383c:	e0833082 	add	r3, r3, r2, lsl #1
  463840:	e15b0003 	cmp	fp, r3
  463844:	28bd8ff8 	popcs	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  463848:	e08bb08b 	add	fp, fp, fp, lsl #1
  46384c:	e307aaec 	movw	sl, #31468	; 0x7aec
  463850:	e340a001 	movt	sl, #1	; 0x1
  463854:	e59f9040 	ldr	r9, [pc, #64]	; 46389c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x18c>
  463858:	e791610b 	ldr	r6, [r1, fp, lsl #2]
  46385c:	e1a0810b 	lsl	r8, fp, #2
  463860:	ea000005 	b	46387c <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x16c>
  463864:	e7950009 	ldr	r0, [r5, r9]
  463868:	e4961004 	ldr	r1, [r6], #4
  46386c:	e5900000 	ldr	r0, [r0]
  463870:	e790000a 	ldr	r0, [r0, sl]
  463874:	ebfe15c7 	bl	3e8f98 <_ZN15ShopItemManager12UnlockByNameEibP6Player>
  463878:	e5941054 	ldr	r1, [r4, #84]
  46387c:	e0811008 	add	r1, r1, r8
  463880:	e1a02007 	mov	r2, r7
  463884:	e3a03000 	mov	r3, #0	; 0x0
  463888:	e5911004 	ldr	r1, [r1, #4]
  46388c:	e1560001 	cmp	r6, r1
  463890:	1afffff3 	bne	463864 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib+0x154>
  463894:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  463898:	00a21d80 	.word	0x00a21d80
  46389c:	000047e0 	.word	0x000047e0
