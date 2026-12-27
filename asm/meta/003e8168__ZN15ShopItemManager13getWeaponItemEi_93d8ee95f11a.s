/* _ZN15ShopItemManager13getWeaponItemEi
 * ShopItemManager::getWeaponItem(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27188
 * Address: 0x003e8168  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27188
 * Status: analysis listing
 */

003e8168 <_ZN15ShopItemManager13getWeaponItemEi>:
  3e8168:	e8901008 	ldm	r0, {r3, ip}
  3e816c:	ea000002 	b	3e817c <_ZN15ShopItemManager13getWeaponItemEi+0x14>
  3e8170:	e5132044 	ldr	r2, [r3, #-68]
  3e8174:	e1510002 	cmp	r1, r2
  3e8178:	0a00000d 	beq	3e81b4 <_ZN15ShopItemManager13getWeaponItemEi+0x4c>
  3e817c:	e15c0003 	cmp	ip, r3
  3e8180:	e2833050 	add	r3, r3, #80	; 0x50
  3e8184:	1afffff9 	bne	3e8170 <_ZN15ShopItemManager13getWeaponItemEi+0x8>
  3e8188:	e590300c 	ldr	r3, [r0, #12]
  3e818c:	e5900010 	ldr	r0, [r0, #16]
  3e8190:	ea000002 	b	3e81a0 <_ZN15ShopItemManager13getWeaponItemEi+0x38>
  3e8194:	e5132044 	ldr	r2, [r3, #-68]
  3e8198:	e1510002 	cmp	r1, r2
  3e819c:	0a000004 	beq	3e81b4 <_ZN15ShopItemManager13getWeaponItemEi+0x4c>
  3e81a0:	e1500003 	cmp	r0, r3
  3e81a4:	e2833050 	add	r3, r3, #80	; 0x50
  3e81a8:	1afffff9 	bne	3e8194 <_ZN15ShopItemManager13getWeaponItemEi+0x2c>
  3e81ac:	e3a00000 	mov	r0, #0	; 0x0
  3e81b0:	e12fff1e 	bx	lr
  3e81b4:	e2430050 	sub	r0, r3, #80	; 0x50
  3e81b8:	e12fff1e 	bx	lr
