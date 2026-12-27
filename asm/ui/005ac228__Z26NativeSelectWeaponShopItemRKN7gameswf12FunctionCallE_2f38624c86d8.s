/* _Z26NativeSelectWeaponShopItemRKN7gameswf12FunctionCallE
 * NativeSelectWeaponShopItem(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24088
 * Address: 0x005ac228  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24088
 * Status: analysis listing
 */

005ac228 <_Z26NativeSelectWeaponShopItemRKN7gameswf12FunctionCallE>:
  5ac228:	e92d4070 	push	{r4, r5, r6, lr}
  5ac22c:	e5903014 	ldr	r3, [r0, #20]
  5ac230:	e590200c 	ldr	r2, [r0, #12]
  5ac234:	e0833083 	add	r3, r3, r3, lsl #1
  5ac238:	e5922000 	ldr	r2, [r2]
  5ac23c:	e0820103 	add	r0, r2, r3, lsl #2
  5ac240:	eb11b01c 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5ac244:	e59fc0a8 	ldr	ip, [pc, #168]	; 5ac2f4 <_Z26NativeSelectWeaponShopItemRKN7gameswf12FunctionCallE+0xcc>
  5ac248:	e3073aec 	movw	r3, #31468	; 0x7aec
  5ac24c:	e3a02000 	mov	r2, #0	; 0x0
  5ac250:	e79fc00c 	ldr	ip, [pc, ip]
  5ac254:	e3403001 	movt	r3, #1	; 0x1
  5ac258:	e59cc000 	ldr	ip, [ip]
  5ac25c:	e79c5003 	ldr	r5, [ip, r3]
  5ac260:	ec410b17 	vmov	d7, r0, r1
  5ac264:	eefd7bc7 	ftosizd	s15, d7
  5ac268:	e1a00005 	mov	r0, r5
  5ac26c:	ee171a90 	fmrs	r1, s15
  5ac270:	ee174a90 	fmrs	r4, s15
  5ac274:	ebf8f362 	bl	3e9004 <_ZN15ShopItemManager8IsLockedEiP6Player>
  5ac278:	e2502000 	subs	r2, r0, #0	; 0x0
  5ac27c:	1a000002 	bne	5ac28c <_Z26NativeSelectWeaponShopItemRKN7gameswf12FunctionCallE+0x64>
  5ac280:	e1a00005 	mov	r0, r5
  5ac284:	e1a01004 	mov	r1, r4
  5ac288:	ebf8f403 	bl	3e929c <_ZN15ShopItemManager3OldEiP6Player>
  5ac28c:	e3a02000 	mov	r2, #0	; 0x0
  5ac290:	e1a01004 	mov	r1, r4
  5ac294:	e1a00005 	mov	r0, r5
  5ac298:	ebf8f100 	bl	3e86a0 <_ZN15ShopItemManager7PreviewEiP6Player>
  5ac29c:	ebfad2fe 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ac2a0:	e1a01004 	mov	r1, r4
  5ac2a4:	e1a06000 	mov	r6, r0
  5ac2a8:	e1a00005 	mov	r0, r5
  5ac2ac:	ebf8f4b2 	bl	3e957c <_ZN15ShopItemManager7getNameEi>
  5ac2b0:	e1a01000 	mov	r1, r0
  5ac2b4:	e1a00006 	mov	r0, r6
  5ac2b8:	ebfade28 	bl	463b60 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi>
  5ac2bc:	e1a06000 	mov	r6, r0
  5ac2c0:	ebfad2f5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ac2c4:	e1a01006 	mov	r1, r6
  5ac2c8:	ebfadb4d 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  5ac2cc:	e1a01004 	mov	r1, r4
  5ac2d0:	e1a06000 	mov	r6, r0
  5ac2d4:	e1a00005 	mov	r0, r5
  5ac2d8:	ebf8ef75 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  5ac2dc:	e5904008 	ldr	r4, [r0, #8]
  5ac2e0:	ebf791c9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ac2e4:	e1a01006 	mov	r1, r6
  5ac2e8:	e1a02004 	mov	r2, r4
  5ac2ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  5ac2f0:	ea003d61 	b	5bb87c <_ZN7MenuMgr20SaveDataForBestCheatEii>
  5ac2f4:	008dda34 	.word	0x008dda34
