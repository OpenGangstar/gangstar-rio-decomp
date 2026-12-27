/* _ZN15ShopItemManager19getWeaponItemByNameEi
 * ShopItemManager::getWeaponItemByName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28433
 * Address: 0x003e82cc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28433
 * Status: analysis listing
 */

003e82cc <_ZN15ShopItemManager19getWeaponItemByNameEi>:
  3e82cc:	e8901008 	ldm	r0, {r3, ip}
  3e82d0:	ea000002 	b	3e82e0 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x14>
  3e82d4:	e513204c 	ldr	r2, [r3, #-76]
  3e82d8:	e1510002 	cmp	r1, r2
  3e82dc:	0a00000d 	beq	3e8318 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x4c>
  3e82e0:	e15c0003 	cmp	ip, r3
  3e82e4:	e2833050 	add	r3, r3, #80	; 0x50
  3e82e8:	1afffff9 	bne	3e82d4 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x8>
  3e82ec:	e590300c 	ldr	r3, [r0, #12]
  3e82f0:	e5900010 	ldr	r0, [r0, #16]
  3e82f4:	ea000002 	b	3e8304 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x38>
  3e82f8:	e513204c 	ldr	r2, [r3, #-76]
  3e82fc:	e1510002 	cmp	r1, r2
  3e8300:	0a000004 	beq	3e8318 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x4c>
  3e8304:	e1500003 	cmp	r0, r3
  3e8308:	e2833050 	add	r3, r3, #80	; 0x50
  3e830c:	1afffff9 	bne	3e82f8 <_ZN15ShopItemManager19getWeaponItemByNameEi+0x2c>
  3e8310:	e3a00000 	mov	r0, #0	; 0x0
  3e8314:	e12fff1e 	bx	lr
  3e8318:	e2430050 	sub	r0, r3, #80	; 0x50
  3e831c:	e12fff1e 	bx	lr
