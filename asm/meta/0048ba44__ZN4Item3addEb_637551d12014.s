/* _ZN4Item3addEb
 * Item::add(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6556
 * Address: 0x0048ba44  Size: 0x3f0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6556
 * Status: analysis listing
 */

0048ba44 <_ZN4Item3addEb>:
  48ba44:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  48ba48:	e1a07001 	mov	r7, r1
  48ba4c:	e1a06000 	mov	r6, r0
  48ba50:	eb0000f7 	bl	48be34 <_ZNK4Item13getWeaponTypeEv>
  48ba54:	e59f43cc 	ldr	r4, [pc, #972]	; 48be28 <_ZN4Item3addEb+0x3e4>
  48ba58:	e08f4004 	add	r4, pc, r4
  48ba5c:	e3700001 	cmn	r0, #1	; 0x1
  48ba60:	e1a05000 	mov	r5, r0
  48ba64:	0a000015 	beq	48bac0 <_ZN4Item3addEb+0x7c>
  48ba68:	e59f33bc 	ldr	r3, [pc, #956]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48ba6c:	e7943003 	ldr	r3, [r4, r3]
  48ba70:	e5933000 	ldr	r3, [r3]
  48ba74:	e5934700 	ldr	r4, [r3, #1792]
  48ba78:	ebfc14e9 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  48ba7c:	e1a01005 	mov	r1, r5
  48ba80:	e1a02004 	mov	r2, r4
  48ba84:	ebff0177 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  48ba88:	e3002146 	movw	r2, #326	; 0x146
  48ba8c:	e5903050 	ldr	r3, [r0, #80]
  48ba90:	e1530002 	cmp	r3, r2
  48ba94:	0a000003 	beq	48baa8 <_ZN4Item3addEb+0x64>
  48ba98:	e3530f43 	cmp	r3, #268	; 0x10c
  48ba9c:	0a000001 	beq	48baa8 <_ZN4Item3addEb+0x64>
  48baa0:	e35300f8 	cmp	r3, #248	; 0xf8
  48baa4:	13a07000 	movne	r7, #0	; 0x0
  48baa8:	e1a00006 	mov	r0, r6
  48baac:	e1a01005 	mov	r1, r5
  48bab0:	e1a03007 	mov	r3, r7
  48bab4:	e1d629f8 	ldrsh	r2, [r6, #152]
  48bab8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48babc:	ea0000de 	b	48be3c <_ZN4Item9addWeaponEiib>
  48bac0:	e5963050 	ldr	r3, [r6, #80]
  48bac4:	e35300b5 	cmp	r3, #181	; 0xb5
  48bac8:	0a0000b6 	beq	48bda8 <_ZN4Item3addEb+0x364>
  48bacc:	da000023 	ble	48bb60 <_ZN4Item3addEb+0x11c>
  48bad0:	e3530d05 	cmp	r3, #320	; 0x140
  48bad4:	0a00009c 	beq	48bd4c <_ZN4Item3addEb+0x308>
  48bad8:	ca00003e 	bgt	48bbd8 <_ZN4Item3addEb+0x194>
  48badc:	e35300f7 	cmp	r3, #247	; 0xf7
  48bae0:	0a000053 	beq	48bc34 <_ZN4Item3addEb+0x1f0>
  48bae4:	e3002111 	movw	r2, #273	; 0x111
  48bae8:	e1530002 	cmp	r3, r2
  48baec:	0a0000b7 	beq	48bdd0 <_ZN4Item3addEb+0x38c>
  48baf0:	e35300ce 	cmp	r3, #206	; 0xce
  48baf4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  48baf8:	e59f332c 	ldr	r3, [pc, #812]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bafc:	e7945003 	ldr	r5, [r4, r3]
  48bb00:	e5953000 	ldr	r3, [r5]
  48bb04:	e1a00003 	mov	r0, r3
  48bb08:	e5933000 	ldr	r3, [r3]
  48bb0c:	e1a0e00f 	mov	lr, pc
  48bb10:	e593f094 	ldr	pc, [r3, #148]
  48bb14:	e5953000 	ldr	r3, [r5]
  48bb18:	e1a07000 	mov	r7, r0
  48bb1c:	e1a00003 	mov	r0, r3
  48bb20:	e5933000 	ldr	r3, [r3]
  48bb24:	e1a0e00f 	mov	lr, pc
  48bb28:	e593f090 	ldr	pc, [r3, #144]
  48bb2c:	e1570000 	cmp	r7, r0
  48bb30:	aa000006 	bge	48bb50 <_ZN4Item3addEb+0x10c>
  48bb34:	e5953000 	ldr	r3, [r5]
  48bb38:	e3a02000 	mov	r2, #0	; 0x0
  48bb3c:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bb40:	e1a00003 	mov	r0, r3
  48bb44:	e5933000 	ldr	r3, [r3]
  48bb48:	e1a0e00f 	mov	lr, pc
  48bb4c:	e593f178 	ldr	pc, [r3, #376]
  48bb50:	e59f32d8 	ldr	r3, [pc, #728]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bb54:	e7940003 	ldr	r0, [r4, r3]
  48bb58:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bb5c:	eaff4baa 	b	45ea0c <_ZN18AchievementManager11recordDrinkEv>
  48bb60:	e353004e 	cmp	r3, #78	; 0x4e
  48bb64:	0a000078 	beq	48bd4c <_ZN4Item3addEb+0x308>
  48bb68:	ca00000f 	bgt	48bbac <_ZN4Item3addEb+0x168>
  48bb6c:	e3530011 	cmp	r3, #17	; 0x11
  48bb70:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  48bb74:	e3530013 	cmp	r3, #19	; 0x13
  48bb78:	da00009d 	ble	48bdf4 <_ZN4Item3addEb+0x3b0>
  48bb7c:	e3530035 	cmp	r3, #53	; 0x35
  48bb80:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  48bb84:	e59f32a0 	ldr	r3, [pc, #672]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bb88:	e7943003 	ldr	r3, [r4, r3]
  48bb8c:	e5933000 	ldr	r3, [r3]
  48bb90:	e5930b58 	ldr	r0, [r3, #2904]
  48bb94:	ebffec77 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  48bb98:	e59f3290 	ldr	r3, [pc, #656]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bb9c:	e1a01006 	mov	r1, r6
  48bba0:	e7940003 	ldr	r0, [r4, r3]
  48bba4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bba8:	eaff5141 	b	4600b4 <_ZN18AchievementManager19recordBloodlustPackERK4Item>
  48bbac:	e353009e 	cmp	r3, #158	; 0x9e
  48bbb0:	0a00004b 	beq	48bce4 <_ZN4Item3addEb+0x2a0>
  48bbb4:	e353009f 	cmp	r3, #159	; 0x9f
  48bbb8:	0a000058 	beq	48bd20 <_ZN4Item3addEb+0x2dc>
  48bbbc:	e353009d 	cmp	r3, #157	; 0x9d
  48bbc0:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  48bbc4:	e59f3264 	ldr	r3, [pc, #612]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bbc8:	e1a01006 	mov	r1, r6
  48bbcc:	e7940003 	ldr	r0, [r4, r3]
  48bbd0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bbd4:	eaff5166 	b	460174 <_ZN18AchievementManager21recordBallCollectibleERK4Item>
  48bbd8:	e300216f 	movw	r2, #367	; 0x16f
  48bbdc:	e1530002 	cmp	r3, r2
  48bbe0:	0a00002e 	beq	48bca0 <_ZN4Item3addEb+0x25c>
  48bbe4:	e300220a 	movw	r2, #522	; 0x20a
  48bbe8:	e1530002 	cmp	r3, r2
  48bbec:	0a000041 	beq	48bcf8 <_ZN4Item3addEb+0x2b4>
  48bbf0:	e3530e15 	cmp	r3, #336	; 0x150
  48bbf4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  48bbf8:	e59f322c 	ldr	r3, [pc, #556]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bbfc:	e7943003 	ldr	r3, [r4, r3]
  48bc00:	e5935000 	ldr	r5, [r3]
  48bc04:	e1a00005 	mov	r0, r5
  48bc08:	eb00a5f1 	bl	4b53d4 <_ZN6Player6decodeEv>
  48bc0c:	e5953b3c 	ldr	r3, [r5, #2876]
  48bc10:	e1a00005 	mov	r0, r5
  48bc14:	e2833001 	add	r3, r3, #1	; 0x1
  48bc18:	e5853b3c 	str	r3, [r5, #2876]
  48bc1c:	eb00a5c9 	bl	4b5348 <_ZN6Player6encodeEv>
  48bc20:	e59f3208 	ldr	r3, [pc, #520]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bc24:	e1a01006 	mov	r1, r6
  48bc28:	e7940003 	ldr	r0, [r4, r3]
  48bc2c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bc30:	eaff5112 	b	460080 <_ZN18AchievementManager15recordNitroPackERK4Item>
  48bc34:	e59f31f0 	ldr	r3, [pc, #496]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bc38:	e7945003 	ldr	r5, [r4, r3]
  48bc3c:	e5953000 	ldr	r3, [r5]
  48bc40:	e1a00003 	mov	r0, r3
  48bc44:	e5933000 	ldr	r3, [r3]
  48bc48:	e1a0e00f 	mov	lr, pc
  48bc4c:	e593f094 	ldr	pc, [r3, #148]
  48bc50:	e5953000 	ldr	r3, [r5]
  48bc54:	e1a07000 	mov	r7, r0
  48bc58:	e1a00003 	mov	r0, r3
  48bc5c:	e5933000 	ldr	r3, [r3]
  48bc60:	e1a0e00f 	mov	lr, pc
  48bc64:	e593f090 	ldr	pc, [r3, #144]
  48bc68:	e1570000 	cmp	r7, r0
  48bc6c:	aa000006 	bge	48bc8c <_ZN4Item3addEb+0x248>
  48bc70:	e5953000 	ldr	r3, [r5]
  48bc74:	e3a02000 	mov	r2, #0	; 0x0
  48bc78:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bc7c:	e1a00003 	mov	r0, r3
  48bc80:	e5933000 	ldr	r3, [r3]
  48bc84:	e1a0e00f 	mov	lr, pc
  48bc88:	e593f178 	ldr	pc, [r3, #376]
  48bc8c:	e59f319c 	ldr	r3, [pc, #412]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bc90:	e1a01006 	mov	r1, r6
  48bc94:	e7940003 	ldr	r0, [r4, r3]
  48bc98:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bc9c:	eaff50ea 	b	46004c <_ZN18AchievementManager16recordHealthPackERK4Item>
  48bca0:	ebfc14af 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  48bca4:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bca8:	ebff162e 	bl	451568 <_ZN18WantedLevelManager17reduceWantedLevelEi>
  48bcac:	e59f317c 	ldr	r3, [pc, #380]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bcb0:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bcb4:	e7940003 	ldr	r0, [r4, r3]
  48bcb8:	ebff51cd 	bl	4603f4 <_ZN18AchievementManager19recordBadgesEscapedEi>
  48bcbc:	ebfbfb8d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  48bcc0:	e59000c8 	ldr	r0, [r0, #200]
  48bcc4:	e3500000 	cmp	r0, #0	; 0x0
  48bcc8:	0a000001 	beq	48bcd4 <_ZN4Item3addEb+0x290>
  48bccc:	e1a01006 	mov	r1, r6
  48bcd0:	ebfea464 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  48bcd4:	ebfc134c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48bcd8:	e1a01006 	mov	r1, r6
  48bcdc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bce0:	eaff272d 	b	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  48bce4:	e59f3144 	ldr	r3, [pc, #324]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bce8:	e1a01006 	mov	r1, r6
  48bcec:	e7940003 	ldr	r0, [r4, r3]
  48bcf0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bcf4:	eaff5115 	b	460150 <_ZN18AchievementManager20recordCarCollectibleERK4Item>
  48bcf8:	e59f312c 	ldr	r3, [pc, #300]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bcfc:	e7943003 	ldr	r3, [r4, r3]
  48bd00:	e5933000 	ldr	r3, [r3]
  48bd04:	e5930b5c 	ldr	r0, [r3, #2908]
  48bd08:	ebffec1a 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  48bd0c:	e59f311c 	ldr	r3, [pc, #284]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bd10:	e1a01006 	mov	r1, r6
  48bd14:	e7940003 	ldr	r0, [r4, r3]
  48bd18:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bd1c:	eaff50fe 	b	46011c <_ZN18AchievementManager22recordVoodooScrollPackERK4Item>
  48bd20:	e59f3104 	ldr	r3, [pc, #260]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bd24:	e3002bb8 	movw	r2, #3000	; 0xbb8
  48bd28:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bd2c:	e7943003 	ldr	r3, [r4, r3]
  48bd30:	e5930000 	ldr	r0, [r3]
  48bd34:	eb00a4d3 	bl	4b5088 <_ZN6Player7addCashEii>
  48bd38:	e59f30f0 	ldr	r3, [pc, #240]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bd3c:	e1a01006 	mov	r1, r6
  48bd40:	e7940003 	ldr	r0, [r4, r3]
  48bd44:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bd48:	eaff5112 	b	460198 <_ZN18AchievementManager21recordCashCollectibleERK4Item>
  48bd4c:	e59f30d8 	ldr	r3, [pc, #216]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bd50:	e3002bb8 	movw	r2, #3000	; 0xbb8
  48bd54:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bd58:	e7943003 	ldr	r3, [r4, r3]
  48bd5c:	e5930000 	ldr	r0, [r3]
  48bd60:	eb00a4c8 	bl	4b5088 <_ZN6Player7addCashEii>
  48bd64:	e59f30c4 	ldr	r3, [pc, #196]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bd68:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bd6c:	e7940003 	ldr	r0, [r4, r3]
  48bd70:	ebff509f 	bl	45fff4 <_ZN18AchievementManager17recordDroppedCashEi>
  48bd74:	ebff5448 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  48bd78:	ebff573c 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  48bd7c:	e3500000 	cmp	r0, #0	; 0x0
  48bd80:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  48bd84:	ebff5444 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  48bd88:	e1d669f8 	ldrsh	r6, [r6, #152]
  48bd8c:	ee076a90 	fmsr	s15, r6
  48bd90:	eef87ae7 	fsitos	s15, s15
  48bd94:	e5903004 	ldr	r3, [r0, #4]
  48bd98:	ed937a2f 	flds	s14, [r3, #188]
  48bd9c:	ee777a27 	fadds	s15, s14, s15
  48bda0:	edc37a2f 	fsts	s15, [r3, #188]
  48bda4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  48bda8:	e59f307c 	ldr	r3, [pc, #124]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bdac:	e7943003 	ldr	r3, [r4, r3]
  48bdb0:	e5933000 	ldr	r3, [r3]
  48bdb4:	e5930b60 	ldr	r0, [r3, #2912]
  48bdb8:	ebffebee 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  48bdbc:	e59f306c 	ldr	r3, [pc, #108]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48bdc0:	e1a01006 	mov	r1, r6
  48bdc4:	e7940003 	ldr	r0, [r4, r3]
  48bdc8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48bdcc:	eaff50c5 	b	4600e8 <_ZN18AchievementManager17recordDefensePackERK4Item>
  48bdd0:	e59f3054 	ldr	r3, [pc, #84]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bdd4:	e7943003 	ldr	r3, [r4, r3]
  48bdd8:	e5933000 	ldr	r3, [r3]
  48bddc:	e5930b54 	ldr	r0, [r3, #2900]
  48bde0:	ebffebe4 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  48bde4:	ebfbfb43 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  48bde8:	e3a01000 	mov	r1, #0	; 0x0
  48bdec:	ebfe626a 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  48bdf0:	eaffffa5 	b	48bc8c <_ZN4Item3addEb+0x248>
  48bdf4:	e59f3030 	ldr	r3, [pc, #48]	; 48be2c <_ZN4Item3addEb+0x3e8>
  48bdf8:	e1d619f8 	ldrsh	r1, [r6, #152]
  48bdfc:	e7945003 	ldr	r5, [r4, r3]
  48be00:	e5950000 	ldr	r0, [r5]
  48be04:	eb00a5af 	bl	4b54c8 <_ZN6Player8setArmorEi>
  48be08:	e5953000 	ldr	r3, [r5]
  48be0c:	e1d629fa 	ldrsh	r2, [r6, #154]
  48be10:	e1a01006 	mov	r1, r6
  48be14:	e583260c 	str	r2, [r3, #1548]
  48be18:	e59f3010 	ldr	r3, [pc, #16]	; 48be30 <_ZN4Item3addEb+0x3ec>
  48be1c:	e7940003 	ldr	r0, [r4, r3]
  48be20:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48be24:	eaff50e4 	b	4601bc <_ZN18AchievementManager11recordArmorERK4Item>
  48be28:	009f9a4c 	.word	0x009f9a4c
  48be2c:	00003748 	.word	0x00003748
  48be30:	00001670 	.word	0x00001670
