/* _ZN20OnFootControlHandler18handleReloadWeaponEPK15EvVirtualButton
 * OnFootControlHandler::handleReloadWeapon(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32292
 * Address: 0x00441c08  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32292
 * Status: analysis listing
 */

00441c08 <_ZN20OnFootControlHandler18handleReloadWeaponEPK15EvVirtualButton>:
  441c08:	e59f3078 	ldr	r3, [pc, #120]	; 441c88 <_ZN20OnFootControlHandler18handleReloadWeaponEPK15EvVirtualButton+0x80>
  441c0c:	e92d4070 	push	{r4, r5, r6, lr}
  441c10:	e79f4003 	ldr	r4, [pc, r3]
  441c14:	e5940000 	ldr	r0, [r4]
  441c18:	eb04e2a3 	bl	57a6ac <_ZNK9Character16isWeaponClipFullEv>
  441c1c:	e3500000 	cmp	r0, #0	; 0x0
  441c20:	18bd8070 	popne	{r4, r5, r6, pc}
  441c24:	ebfd3c7e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  441c28:	e5943000 	ldr	r3, [r4]
  441c2c:	e1a05000 	mov	r5, r0
  441c30:	e1a00003 	mov	r0, r3
  441c34:	e5933000 	ldr	r3, [r3]
  441c38:	e1a0e00f 	mov	lr, pc
  441c3c:	e593f164 	ldr	pc, [r3, #356]
  441c40:	eb002039 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  441c44:	e5943000 	ldr	r3, [r4]
  441c48:	e5932700 	ldr	r2, [r3, #1792]
  441c4c:	e1a01000 	mov	r1, r0
  441c50:	e1a00005 	mov	r0, r5
  441c54:	eb002743 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  441c58:	e5943000 	ldr	r3, [r4]
  441c5c:	e1a05000 	mov	r5, r0
  441c60:	e1a00003 	mov	r0, r3
  441c64:	e5933000 	ldr	r3, [r3]
  441c68:	e1a0e00f 	mov	lr, pc
  441c6c:	e593f164 	ldr	pc, [r3, #356]
  441c70:	e590309c 	ldr	r3, [r0, #156]
  441c74:	e1550003 	cmp	r5, r3
  441c78:	d8bd8070 	pople	{r4, r5, r6, pc}
  441c7c:	e5940000 	ldr	r0, [r4]
  441c80:	e8bd4070 	pop	{r4, r5, r6, lr}
  441c84:	ea04e181 	b	57a290 <_ZN9Character12reloadWeaponEv>
  441c88:	00a46fdc 	.word	0x00a46fdc
