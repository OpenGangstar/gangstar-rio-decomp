/* _ZN12StoryManager24LockAllShopItemWithLevelEi
 * StoryManager::LockAllShopItemWithLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17237
 * Address: 0x004638a0  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 17237
 * Status: analysis listing
 */

004638a0 <_ZN12StoryManager24LockAllShopItemWithLevelEi>:
  4638a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4638a4:	e2519000 	subs	r9, r1, #0	; 0x0
  4638a8:	e59f5168 	ldr	r5, [pc, #360]	; 463a18 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x178>
  4638ac:	e1a04000 	mov	r4, r0
  4638b0:	e08f5005 	add	r5, pc, r5
  4638b4:	b8bd87f0 	poplt	{r4, r5, r6, r7, r8, r9, sl, pc}
  4638b8:	e590303c 	ldr	r3, [r0, #60]
  4638bc:	e5902040 	ldr	r2, [r0, #64]
  4638c0:	e0632002 	rsb	r2, r3, r2
  4638c4:	e1a02142 	asr	r2, r2, #2
  4638c8:	e0821102 	add	r1, r2, r2, lsl #2
  4638cc:	e0811201 	add	r1, r1, r1, lsl #4
  4638d0:	e0811401 	add	r1, r1, r1, lsl #8
  4638d4:	e0811801 	add	r1, r1, r1, lsl #16
  4638d8:	e0822081 	add	r2, r2, r1, lsl #1
  4638dc:	e1590002 	cmp	r9, r2
  4638e0:	2a000011 	bcs	46392c <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x8c>
  4638e4:	e0898089 	add	r8, r9, r9, lsl #1
  4638e8:	e3077aec 	movw	r7, #31468	; 0x7aec
  4638ec:	e3407001 	movt	r7, #1	; 0x1
  4638f0:	e59fa124 	ldr	sl, [pc, #292]	; 463a1c <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x17c>
  4638f4:	e7936108 	ldr	r6, [r3, r8, lsl #2]
  4638f8:	e1a08108 	lsl	r8, r8, #2
  4638fc:	ea000005 	b	463918 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x78>
  463900:	e795300a 	ldr	r3, [r5, sl]
  463904:	e4961004 	ldr	r1, [r6], #4
  463908:	e5933000 	ldr	r3, [r3]
  46390c:	e7930007 	ldr	r0, [r3, r7]
  463910:	ebfe14e3 	bl	3e8ca4 <_ZN15ShopItemManager4LockEiP6Player>
  463914:	e594303c 	ldr	r3, [r4, #60]
  463918:	e0833008 	add	r3, r3, r8
  46391c:	e3a02000 	mov	r2, #0	; 0x0
  463920:	e5933004 	ldr	r3, [r3, #4]
  463924:	e1530006 	cmp	r3, r6
  463928:	1afffff4 	bne	463900 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x60>
  46392c:	e5943048 	ldr	r3, [r4, #72]
  463930:	e594204c 	ldr	r2, [r4, #76]
  463934:	e0632002 	rsb	r2, r3, r2
  463938:	e1a02142 	asr	r2, r2, #2
  46393c:	e0821102 	add	r1, r2, r2, lsl #2
  463940:	e0811201 	add	r1, r1, r1, lsl #4
  463944:	e0811401 	add	r1, r1, r1, lsl #8
  463948:	e0811801 	add	r1, r1, r1, lsl #16
  46394c:	e0822081 	add	r2, r2, r1, lsl #1
  463950:	e1590002 	cmp	r9, r2
  463954:	2a000011 	bcs	4639a0 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x100>
  463958:	e0898089 	add	r8, r9, r9, lsl #1
  46395c:	e3077aec 	movw	r7, #31468	; 0x7aec
  463960:	e3407001 	movt	r7, #1	; 0x1
  463964:	e59fa0b0 	ldr	sl, [pc, #176]	; 463a1c <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x17c>
  463968:	e7936108 	ldr	r6, [r3, r8, lsl #2]
  46396c:	e1a08108 	lsl	r8, r8, #2
  463970:	ea000005 	b	46398c <_ZN12StoryManager24LockAllShopItemWithLevelEi+0xec>
  463974:	e795300a 	ldr	r3, [r5, sl]
  463978:	e4961004 	ldr	r1, [r6], #4
  46397c:	e5933000 	ldr	r3, [r3]
  463980:	e7930007 	ldr	r0, [r3, r7]
  463984:	ebfe14c6 	bl	3e8ca4 <_ZN15ShopItemManager4LockEiP6Player>
  463988:	e5943048 	ldr	r3, [r4, #72]
  46398c:	e0833008 	add	r3, r3, r8
  463990:	e3a02000 	mov	r2, #0	; 0x0
  463994:	e5933004 	ldr	r3, [r3, #4]
  463998:	e1530006 	cmp	r3, r6
  46399c:	1afffff4 	bne	463974 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0xd4>
  4639a0:	e5943054 	ldr	r3, [r4, #84]
  4639a4:	e5942058 	ldr	r2, [r4, #88]
  4639a8:	e0632002 	rsb	r2, r3, r2
  4639ac:	e1a02142 	asr	r2, r2, #2
  4639b0:	e0821102 	add	r1, r2, r2, lsl #2
  4639b4:	e0811201 	add	r1, r1, r1, lsl #4
  4639b8:	e0811401 	add	r1, r1, r1, lsl #8
  4639bc:	e0811801 	add	r1, r1, r1, lsl #16
  4639c0:	e0822081 	add	r2, r2, r1, lsl #1
  4639c4:	e1590002 	cmp	r9, r2
  4639c8:	28bd87f0 	popcs	{r4, r5, r6, r7, r8, r9, sl, pc}
  4639cc:	e0899089 	add	r9, r9, r9, lsl #1
  4639d0:	e3077aec 	movw	r7, #31468	; 0x7aec
  4639d4:	e3407001 	movt	r7, #1	; 0x1
  4639d8:	e59f803c 	ldr	r8, [pc, #60]	; 463a1c <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x17c>
  4639dc:	e7936109 	ldr	r6, [r3, r9, lsl #2]
  4639e0:	e1a09109 	lsl	r9, r9, #2
  4639e4:	ea000005 	b	463a00 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x160>
  4639e8:	e7953008 	ldr	r3, [r5, r8]
  4639ec:	e4961004 	ldr	r1, [r6], #4
  4639f0:	e5933000 	ldr	r3, [r3]
  4639f4:	e7930007 	ldr	r0, [r3, r7]
  4639f8:	ebfe14a9 	bl	3e8ca4 <_ZN15ShopItemManager4LockEiP6Player>
  4639fc:	e5943054 	ldr	r3, [r4, #84]
  463a00:	e0833009 	add	r3, r3, r9
  463a04:	e3a02000 	mov	r2, #0	; 0x0
  463a08:	e5933004 	ldr	r3, [r3, #4]
  463a0c:	e1560003 	cmp	r6, r3
  463a10:	1afffff4 	bne	4639e8 <_ZN12StoryManager24LockAllShopItemWithLevelEi+0x148>
  463a14:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  463a18:	00a21bf4 	.word	0x00a21bf4
  463a1c:	000047e0 	.word	0x000047e0
