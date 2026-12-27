/* _Z16buyUnlockWeaponsb
 * buyUnlockWeapons(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33667
 * Address: 0x003ba984  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buyUnlockWeapons
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33667
 * Status: analysis listing
 */

003ba984 <_Z16buyUnlockWeaponsb>:
  3ba984:	e59f2034 	ldr	r2, [pc, #52]	; 3ba9c0 <_Z16buyUnlockWeaponsb+0x3c>
  3ba988:	e3073aec 	movw	r3, #31468	; 0x7aec
  3ba98c:	e92d4010 	push	{r4, lr}
  3ba990:	e79f2002 	ldr	r2, [pc, r2]
  3ba994:	e3403001 	movt	r3, #1	; 0x1
  3ba998:	e5922000 	ldr	r2, [r2]
  3ba99c:	e7920003 	ldr	r0, [r2, r3]
  3ba9a0:	eb00ba65 	bl	3e933c <_ZN15ShopItemManager16UnlockAllWeaponsEv>
  3ba9a4:	ebff591e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3ba9a8:	e59f3014 	ldr	r3, [pc, #20]	; 3ba9c4 <_Z16buyUnlockWeaponsb+0x40>
  3ba9ac:	e79f3003 	ldr	r3, [pc, r3]
  3ba9b0:	e5933000 	ldr	r3, [r3]
  3ba9b4:	e5931700 	ldr	r1, [r3, #1792]
  3ba9b8:	e8bd4010 	pop	{r4, lr}
  3ba9bc:	ea0242bf 	b	44b4c0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>
  3ba9c0:	00acf2f4 	.word	0x00acf2f4
  3ba9c4:	00ace240 	.word	0x00ace240
