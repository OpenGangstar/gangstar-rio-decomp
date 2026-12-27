/* _ZN14GSFailSkipMenu6updateEP12StateMachine
 * GSFailSkipMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8401
 * Address: 0x003bfe48  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8401
 * Status: analysis listing
 */

003bfe48 <_ZN14GSFailSkipMenu6updateEP12StateMachine>:
  3bfe48:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3bfe4c:	e24dd058 	sub	sp, sp, #88	; 0x58
  3bfe50:	e1a05000 	mov	r5, r0
  3bfe54:	ebff42ec 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfe58:	e59f41b0 	ldr	r4, [pc, #432]	; 3c0010 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1c8>
  3bfe5c:	e08f4004 	add	r4, pc, r4
  3bfe60:	e5d030bc 	ldrb	r3, [r0, #188]
  3bfe64:	e3530000 	cmp	r3, #0	; 0x0
  3bfe68:	1a000001 	bne	3bfe74 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x2c>
  3bfe6c:	e28dd058 	add	sp, sp, #88	; 0x58
  3bfe70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3bfe74:	ebff42e4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfe78:	e59030c0 	ldr	r3, [r0, #192]
  3bfe7c:	e3530002 	cmp	r3, #2	; 0x2
  3bfe80:	0a000017 	beq	3bfee4 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x9c>
  3bfe84:	e59f3188 	ldr	r3, [pc, #392]	; 3c0014 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1cc>
  3bfe88:	e3a06000 	mov	r6, #0	; 0x0
  3bfe8c:	e28d5008 	add	r5, sp, #8	; 0x8
  3bfe90:	e7943003 	ldr	r3, [r4, r3]
  3bfe94:	e5836000 	str	r6, [r3]
  3bfe98:	ebff43a4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bfe9c:	e59f2174 	ldr	r2, [pc, #372]	; 3c0018 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1d0>
  3bfea0:	e1a03006 	mov	r3, r6
  3bfea4:	e08f2002 	add	r2, pc, r2
  3bfea8:	e1a01000 	mov	r1, r0
  3bfeac:	e1a00005 	mov	r0, r5
  3bfeb0:	eb0168ba 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bfeb4:	e1a00005 	mov	r0, r5
  3bfeb8:	eb15624e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bfebc:	e3a00000 	mov	r0, #0	; 0x0
  3bfec0:	eb0000ee 	bl	3c0280 <_ZN14GSFailSkipMenu23resetMissionFailedCountEb>
  3bfec4:	ebff42d0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfec8:	e3a03000 	mov	r3, #0	; 0x0
  3bfecc:	e5c030f8 	strb	r3, [r0, #248]
  3bfed0:	e5c030bc 	strb	r3, [r0, #188]
  3bfed4:	e58030c0 	str	r3, [r0, #192]
  3bfed8:	ebff43ff 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bfedc:	ebff9947 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3bfee0:	eaffffe1 	b	3bfe6c <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x24>
  3bfee4:	e5953004 	ldr	r3, [r5, #4]
  3bfee8:	e3530001 	cmp	r3, #1	; 0x1
  3bfeec:	0a00001c 	beq	3bff64 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x11c>
  3bfef0:	e3530002 	cmp	r3, #2	; 0x2
  3bfef4:	0a000011 	beq	3bff40 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0xf8>
  3bfef8:	e3530000 	cmp	r3, #0	; 0x0
  3bfefc:	1a000004 	bne	3bff14 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0xcc>
  3bff00:	e59f310c 	ldr	r3, [pc, #268]	; 3c0014 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1cc>
  3bff04:	e7943003 	ldr	r3, [r4, r3]
  3bff08:	e5932000 	ldr	r2, [r3]
  3bff0c:	e2822001 	add	r2, r2, #1	; 0x1
  3bff10:	e5832000 	str	r2, [r3]
  3bff14:	ebff4385 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3bff18:	e59f20fc 	ldr	r2, [pc, #252]	; 3c001c <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1d4>
  3bff1c:	e28d4030 	add	r4, sp, #48	; 0x30
  3bff20:	e3a03000 	mov	r3, #0	; 0x0
  3bff24:	e08f2002 	add	r2, pc, r2
  3bff28:	e1a01000 	mov	r1, r0
  3bff2c:	e1a00004 	mov	r0, r4
  3bff30:	eb01689a 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3bff34:	e1a00004 	mov	r0, r4
  3bff38:	eb15622e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3bff3c:	eaffffde 	b	3bfebc <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x74>
  3bff40:	e59f30cc 	ldr	r3, [pc, #204]	; 3c0014 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1cc>
  3bff44:	e3a01000 	mov	r1, #0	; 0x0
  3bff48:	e7942003 	ldr	r2, [r4, r3]
  3bff4c:	e59f30cc 	ldr	r3, [pc, #204]	; 3c0020 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1d8>
  3bff50:	e5821000 	str	r1, [r2]
  3bff54:	e3a02001 	mov	r2, #1	; 0x1
  3bff58:	e7943003 	ldr	r3, [r4, r3]
  3bff5c:	e5c32000 	strb	r2, [r3]
  3bff60:	eaffffeb 	b	3bff14 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0xcc>
  3bff64:	e59f30b8 	ldr	r3, [pc, #184]	; 3c0024 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1dc>
  3bff68:	e3076aec 	movw	r6, #31468	; 0x7aec
  3bff6c:	e3406001 	movt	r6, #1	; 0x1
  3bff70:	e3031091 	movw	r1, #12433	; 0x3091
  3bff74:	e7945003 	ldr	r5, [r4, r3]
  3bff78:	e5953000 	ldr	r3, [r5]
  3bff7c:	e7930006 	ldr	r0, [r3, r6]
  3bff80:	eb00a069 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3bff84:	e5953000 	ldr	r3, [r5]
  3bff88:	e3031091 	movw	r1, #12433	; 0x3091
  3bff8c:	e5905008 	ldr	r5, [r0, #8]
  3bff90:	e7930006 	ldr	r0, [r3, r6]
  3bff94:	eb00a064 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3bff98:	e59f3088 	ldr	r3, [pc, #136]	; 3c0028 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1e0>
  3bff9c:	e1a01005 	mov	r1, r5
  3bffa0:	e7947003 	ldr	r7, [r4, r3]
  3bffa4:	e5908018 	ldr	r8, [r0, #24]
  3bffa8:	e5970000 	ldr	r0, [r7]
  3bffac:	eb03d4a1 	bl	4b5238 <_ZN6Player7subCashEi>
  3bffb0:	eb21c31a 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3bffb4:	e5973000 	ldr	r3, [r7]
  3bffb8:	e593767c 	ldr	r7, [r3, #1660]
  3bffbc:	e2877001 	add	r7, r7, #1	; 0x1
  3bffc0:	e1a06000 	mov	r6, r0
  3bffc4:	e1a00003 	mov	r0, r3
  3bffc8:	eb03d4d9 	bl	4b5334 <_ZN6Player7getCashEv>
  3bffcc:	e1a02008 	mov	r2, r8
  3bffd0:	e1a03007 	mov	r3, r7
  3bffd4:	e3021334 	movw	r1, #9012	; 0x2334
  3bffd8:	e58d5000 	str	r5, [sp]
  3bffdc:	e58d0004 	str	r0, [sp, #4]
  3bffe0:	e1a00006 	mov	r0, r6
  3bffe4:	eb01769a 	bl	41da54 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x523c>
  3bffe8:	ebff2ae4 	bl	38ab80 <_ZN11Application7getTimeEv>
  3bffec:	e59f3020 	ldr	r3, [pc, #32]	; 3c0014 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1cc>
  3bfff0:	e59f2034 	ldr	r2, [pc, #52]	; 3c002c <_ZN14GSFailSkipMenu6updateEP12StateMachine+0x1e4>
  3bfff4:	e7943003 	ldr	r3, [r4, r3]
  3bfff8:	e7942002 	ldr	r2, [r4, r2]
  3bfffc:	e5931000 	ldr	r1, [r3]
  3c0000:	e2811001 	add	r1, r1, #1	; 0x1
  3c0004:	e5831000 	str	r1, [r3]
  3c0008:	e5820000 	str	r0, [r2]
  3c000c:	eaffffc0 	b	3bff14 <_ZN14GSFailSkipMenu6updateEP12StateMachine+0xcc>
  3c0010:	00ac5648 	.word	0x00ac5648
  3c0014:	000015d0 	.word	0x000015d0
  3c0018:	0096d468 	.word	0x0096d468
  3c001c:	0096d3e0 	.word	0x0096d3e0
  3c0020:	00002930 	.word	0x00002930
  3c0024:	000047e0 	.word	0x000047e0
  3c0028:	00003748 	.word	0x00003748
  3c002c:	000030f0 	.word	0x000030f0
