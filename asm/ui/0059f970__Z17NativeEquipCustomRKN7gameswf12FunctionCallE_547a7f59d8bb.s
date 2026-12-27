/* _Z17NativeEquipCustomRKN7gameswf12FunctionCallE
 * NativeEquipCustom(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28535
 * Address: 0x0059f970  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28535
 * Status: analysis listing
 */

0059f970 <_Z17NativeEquipCustomRKN7gameswf12FunctionCallE>:
  59f970:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  59f974:	e5903014 	ldr	r3, [r0, #20]
  59f978:	e590200c 	ldr	r2, [r0, #12]
  59f97c:	e0833083 	add	r3, r3, r3, lsl #1
  59f980:	e5922000 	ldr	r2, [r2]
  59f984:	e0820103 	add	r0, r2, r3, lsl #2
  59f988:	eb11e24a 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  59f98c:	e59f20c4 	ldr	r2, [pc, #196]	; 59fa58 <_Z17NativeEquipCustomRKN7gameswf12FunctionCallE+0xe8>
  59f990:	e3073aec 	movw	r3, #31468	; 0x7aec
  59f994:	e79f6002 	ldr	r6, [pc, r2]
  59f998:	e3403001 	movt	r3, #1	; 0x1
  59f99c:	e5962000 	ldr	r2, [r6]
  59f9a0:	e7925003 	ldr	r5, [r2, r3]
  59f9a4:	ec410b17 	vmov	d7, r0, r1
  59f9a8:	eefd7bc7 	ftosizd	s15, d7
  59f9ac:	ee174a90 	fmrs	r4, s15
  59f9b0:	ebf7c415 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59f9b4:	e1a01004 	mov	r1, r4
  59f9b8:	e5903014 	ldr	r3, [r0, #20]
  59f9bc:	e1a00005 	mov	r0, r5
  59f9c0:	e593700c 	ldr	r7, [r3, #12]
  59f9c4:	e1a02007 	mov	r2, r7
  59f9c8:	ebf92499 	bl	3e8c34 <_ZN15ShopItemManager5EquipEiP6Player>
  59f9cc:	e1a01004 	mov	r1, r4
  59f9d0:	e1a00005 	mov	r0, r5
  59f9d4:	ebf9264c 	bl	3e930c <_ZN15ShopItemManager11getBodyPartEi>
  59f9d8:	e5961000 	ldr	r1, [r6]
  59f9dc:	e3073af0 	movw	r3, #31472	; 0x7af0
  59f9e0:	e3403001 	movt	r3, #1	; 0x1
  59f9e4:	e7913003 	ldr	r3, [r1, r3]
  59f9e8:	e1a02000 	mov	r2, r0
  59f9ec:	e5930010 	ldr	r0, [r3, #16]
  59f9f0:	e3500000 	cmp	r0, #0	; 0x0
  59f9f4:	0a000001 	beq	59fa00 <_Z17NativeEquipCustomRKN7gameswf12FunctionCallE+0x90>
  59f9f8:	e1a01007 	mov	r1, r7
  59f9fc:	eb02468e 	bl	63143c <_ZN10CustomShop13playAnimationEP6PlayerN15ShopItemManager8BodyPartE>
  59fa00:	ebfb0525 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59fa04:	e1a01004 	mov	r1, r4
  59fa08:	e1a06000 	mov	r6, r0
  59fa0c:	e1a00005 	mov	r0, r5
  59fa10:	ebf926d9 	bl	3e957c <_ZN15ShopItemManager7getNameEi>
  59fa14:	e1a01000 	mov	r1, r0
  59fa18:	e1a00006 	mov	r0, r6
  59fa1c:	ebfb106d 	bl	463bd8 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi>
  59fa20:	e1a06000 	mov	r6, r0
  59fa24:	ebfb051c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59fa28:	e1a01006 	mov	r1, r6
  59fa2c:	ebfb0d74 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  59fa30:	e1a01004 	mov	r1, r4
  59fa34:	e1a06000 	mov	r6, r0
  59fa38:	e1a00005 	mov	r0, r5
  59fa3c:	ebf9219c 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  59fa40:	e5904008 	ldr	r4, [r0, #8]
  59fa44:	ebf7c3f0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fa48:	e1a01006 	mov	r1, r6
  59fa4c:	e1a02004 	mov	r2, r4
  59fa50:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  59fa54:	ea006f88 	b	5bb87c <_ZN7MenuMgr20SaveDataForBestCheatEii>
  59fa58:	008ea2f0 	.word	0x008ea2f0
