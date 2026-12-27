/* _Z10allWeaponsb
 * allWeapons(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9423
 * Address: 0x003bac54  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:allWeapons
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9423
 * Status: analysis listing
 */

003bac54 <_Z10allWeaponsb>:
  3bac54:	e59f305c 	ldr	r3, [pc, #92]	; 3bacb8 <_Z10allWeaponsb+0x64>
  3bac58:	e92d4070 	push	{r4, r5, r6, lr}
  3bac5c:	e79f5003 	ldr	r5, [pc, r3]
  3bac60:	e3074aec 	movw	r4, #31468	; 0x7aec
  3bac64:	e5953000 	ldr	r3, [r5]
  3bac68:	e3404001 	movt	r4, #1	; 0x1
  3bac6c:	e7930004 	ldr	r0, [r3, r4]
  3bac70:	eb00b9b1 	bl	3e933c <_ZN15ShopItemManager16UnlockAllWeaponsEv>
  3bac74:	e5953000 	ldr	r3, [r5]
  3bac78:	e7930004 	ldr	r0, [r3, r4]
  3bac7c:	eb00b9f4 	bl	3e9454 <_ZN15ShopItemManager13BuyAllWeaponsEv>
  3bac80:	ebff5867 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3bac84:	e59f3030 	ldr	r3, [pc, #48]	; 3bacbc <_Z10allWeaponsb+0x68>
  3bac88:	e79f3003 	ldr	r3, [pc, r3]
  3bac8c:	e5933000 	ldr	r3, [r3]
  3bac90:	e5931700 	ldr	r1, [r3, #1792]
  3bac94:	eb024209 	bl	44b4c0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>
  3bac98:	ebff588f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3bac9c:	eb00f0db 	bl	3f7010 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v>
  3baca0:	eb00100f 	bl	3bece4 <_ZN14GSCashShopMenu13askForClosingEv>
  3baca4:	ebff588c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3baca8:	eb00f0d8 	bl	3f7010 <_ZN12StateMachine9getStateTI14GSCashShopMenuEEPT_v>
  3bacac:	e3a03001 	mov	r3, #1	; 0x1
  3bacb0:	e5c03011 	strb	r3, [r0, #17]
  3bacb4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bacb8:	00acf028 	.word	0x00acf028
  3bacbc:	00acdf64 	.word	0x00acdf64
