/* _Z20NativeShopPreviewCarRKN7gameswf12FunctionCallE
 * NativeShopPreviewCar(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36287
 * Address: 0x005afa5c  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36287
 * Status: analysis listing
 */

005afa5c <_Z20NativeShopPreviewCarRKN7gameswf12FunctionCallE>:
  5afa5c:	e92d4070 	push	{r4, r5, r6, lr}
  5afa60:	e5903014 	ldr	r3, [r0, #20]
  5afa64:	e590200c 	ldr	r2, [r0, #12]
  5afa68:	e0833083 	add	r3, r3, r3, lsl #1
  5afa6c:	e5922000 	ldr	r2, [r2]
  5afa70:	e0820103 	add	r0, r2, r3, lsl #2
  5afa74:	eb11a20f 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5afa78:	e59f20c8 	ldr	r2, [pc, #200]	; 5afb48 <_Z20NativeShopPreviewCarRKN7gameswf12FunctionCallE+0xec>
  5afa7c:	e3073aec 	movw	r3, #31468	; 0x7aec
  5afa80:	e79f6002 	ldr	r6, [pc, r2]
  5afa84:	e3403001 	movt	r3, #1	; 0x1
  5afa88:	e5962000 	ldr	r2, [r6]
  5afa8c:	e7925003 	ldr	r5, [r2, r3]
  5afa90:	ec410b17 	vmov	d7, r0, r1
  5afa94:	eefd7bc7 	ftosizd	s15, d7
  5afa98:	e1a00005 	mov	r0, r5
  5afa9c:	ee171a90 	fmrs	r1, s15
  5afaa0:	ee174a90 	fmrs	r4, s15
  5afaa4:	ebf8e30d 	bl	3e86e0 <_ZN15ShopItemManager12ClearPreviewEi>
  5afaa8:	e5962000 	ldr	r2, [r6]
  5afaac:	e3073af0 	movw	r3, #31472	; 0x7af0
  5afab0:	e3403001 	movt	r3, #1	; 0x1
  5afab4:	e7923003 	ldr	r3, [r2, r3]
  5afab8:	e5936010 	ldr	r6, [r3, #16]
  5afabc:	e596301c 	ldr	r3, [r6, #28]
  5afac0:	e3530000 	cmp	r3, #0	; 0x0
  5afac4:	0a000004 	beq	5afadc <_Z20NativeShopPreviewCarRKN7gameswf12FunctionCallE+0x80>
  5afac8:	e1a00003 	mov	r0, r3
  5afacc:	e3a01000 	mov	r1, #0	; 0x0
  5afad0:	e5933000 	ldr	r3, [r3]
  5afad4:	e1a0e00f 	mov	lr, pc
  5afad8:	e593f034 	ldr	pc, [r3, #52]
  5afadc:	e3a02000 	mov	r2, #0	; 0x0
  5afae0:	e1a01004 	mov	r1, r4
  5afae4:	e586201c 	str	r2, [r6, #28]
  5afae8:	e1a00005 	mov	r0, r5
  5afaec:	ebf8e2eb 	bl	3e86a0 <_ZN15ShopItemManager7PreviewEiP6Player>
  5afaf0:	ebfac4e9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5afaf4:	e1a01004 	mov	r1, r4
  5afaf8:	e1a06000 	mov	r6, r0
  5afafc:	e1a00005 	mov	r0, r5
  5afb00:	ebf8e69d 	bl	3e957c <_ZN15ShopItemManager7getNameEi>
  5afb04:	e1a01000 	mov	r1, r0
  5afb08:	e1a00006 	mov	r0, r6
  5afb0c:	ebfad04f 	bl	463c50 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi>
  5afb10:	e1a06000 	mov	r6, r0
  5afb14:	ebfac4e0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5afb18:	e1a01006 	mov	r1, r6
  5afb1c:	ebfacd38 	bl	463004 <_ZNK12StoryManager13getReputationEi>
  5afb20:	e1a01004 	mov	r1, r4
  5afb24:	e1a06000 	mov	r6, r0
  5afb28:	e1a00005 	mov	r0, r5
  5afb2c:	ebf8e160 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  5afb30:	e5904008 	ldr	r4, [r0, #8]
  5afb34:	ebf783b4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afb38:	e1a01006 	mov	r1, r6
  5afb3c:	e1a02004 	mov	r2, r4
  5afb40:	e8bd4070 	pop	{r4, r5, r6, lr}
  5afb44:	ea002f4c 	b	5bb87c <_ZN7MenuMgr20SaveDataForBestCheatEii>
  5afb48:	008da204 	.word	0x008da204
