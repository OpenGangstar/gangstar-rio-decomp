/* _ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton
 * SniperControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18517
 * Address: 0x004428f4  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18517
 * Status: analysis listing
 */

004428f4 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  4428f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4428f8:	e5913008 	ldr	r3, [r1, #8]
  4428fc:	e59f4120 	ldr	r4, [pc, #288]	; 442a24 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x130>
  442900:	e1a06000 	mov	r6, r0
  442904:	e3530002 	cmp	r3, #2	; 0x2
  442908:	e08f4004 	add	r4, pc, r4
  44290c:	0a00001f 	beq	442990 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x9c>
  442910:	e3530003 	cmp	r3, #3	; 0x3
  442914:	0a000018 	beq	44297c <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x88>
  442918:	e3530001 	cmp	r3, #1	; 0x1
  44291c:	0a000022 	beq	4429ac <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0xb8>
  442920:	e59f7100 	ldr	r7, [pc, #256]	; 442a28 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x134>
  442924:	e3a08001 	mov	r8, #1	; 0x1
  442928:	e7943007 	ldr	r3, [r4, r7]
  44292c:	e5c38000 	strb	r8, [r3]
  442930:	e5903004 	ldr	r3, [r0, #4]
  442934:	e1a00003 	mov	r0, r3
  442938:	e5933000 	ldr	r3, [r3]
  44293c:	e1a0e00f 	mov	lr, pc
  442940:	e593f164 	ldr	pc, [r3, #356]
  442944:	e5961004 	ldr	r1, [r6, #4]
  442948:	eb001fad 	bl	44a804 <_ZN6Weapon10checkSoundEP9Character>
  44294c:	e59f20d8 	ldr	r2, [pc, #216]	; 442a2c <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x138>
  442950:	e5963004 	ldr	r3, [r6, #4]
  442954:	e7945002 	ldr	r5, [r4, r2]
  442958:	e5952000 	ldr	r2, [r5]
  44295c:	e1530002 	cmp	r3, r2
  442960:	0a000013 	beq	4429b4 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0xc0>
  442964:	e7943007 	ldr	r3, [r4, r7]
  442968:	e3a02001 	mov	r2, #1	; 0x1
  44296c:	e5c32000 	strb	r2, [r3]
  442970:	e5960004 	ldr	r0, [r6, #4]
  442974:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  442978:	ea04dbb5 	b	579854 <_ZN9Character9useWeaponEv>
  44297c:	e59f30a4 	ldr	r3, [pc, #164]	; 442a28 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x134>
  442980:	e3a02000 	mov	r2, #0	; 0x0
  442984:	e7943003 	ldr	r3, [r4, r3]
  442988:	e5c32000 	strb	r2, [r3]
  44298c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  442990:	e59f3090 	ldr	r3, [pc, #144]	; 442a28 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x134>
  442994:	e3a02000 	mov	r2, #0	; 0x0
  442998:	e7943003 	ldr	r3, [r4, r3]
  44299c:	e5c32000 	strb	r2, [r3]
  4429a0:	e5900004 	ldr	r0, [r0, #4]
  4429a4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4429a8:	ea04dba9 	b	579854 <_ZN9Character9useWeaponEv>
  4429ac:	e59f7074 	ldr	r7, [pc, #116]	; 442a28 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x134>
  4429b0:	eaffffeb 	b	442964 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x70>
  4429b4:	e1a00003 	mov	r0, r3
  4429b8:	e5933000 	ldr	r3, [r3]
  4429bc:	e1a0e00f 	mov	lr, pc
  4429c0:	e593f164 	ldr	pc, [r3, #356]
  4429c4:	e590309c 	ldr	r3, [r0, #156]
  4429c8:	e3530000 	cmp	r3, #0	; 0x0
  4429cc:	1affffe4 	bne	442964 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x70>
  4429d0:	e5953000 	ldr	r3, [r5]
  4429d4:	e1a00003 	mov	r0, r3
  4429d8:	e5933000 	ldr	r3, [r3]
  4429dc:	e1a0e00f 	mov	lr, pc
  4429e0:	e593f164 	ldr	pc, [r3, #356]
  4429e4:	e5953000 	ldr	r3, [r5]
  4429e8:	e5931700 	ldr	r1, [r3, #1792]
  4429ec:	eb001b69 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4429f0:	e2502000 	subs	r2, r0, #0	; 0x0
  4429f4:	1affffda 	bne	442964 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x70>
  4429f8:	e59f0030 	ldr	r0, [pc, #48]	; 442a30 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x13c>
  4429fc:	e3073af4 	movw	r3, #31476	; 0x7af4
  442a00:	e3403001 	movt	r3, #1	; 0x1
  442a04:	e1a01008 	mov	r1, r8
  442a08:	e7940000 	ldr	r0, [r4, r0]
  442a0c:	e5900000 	ldr	r0, [r0]
  442a10:	e7900003 	ldr	r0, [r0, r3]
  442a14:	ebffee32 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  442a18:	e5950000 	ldr	r0, [r5]
  442a1c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  442a20:	ea01c6bb 	b	4b4514 <_ZN6Player22switchToBestSafeWeaponEv>
  442a24:	00a42b9c 	.word	0x00a42b9c
  442a28:	00004260 	.word	0x00004260
  442a2c:	00003748 	.word	0x00003748
  442a30:	000047e0 	.word	0x000047e0
