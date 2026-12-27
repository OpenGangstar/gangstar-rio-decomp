/* _ZN15ShopItemManager13getCustomItemEi
 * ShopItemManager::getCustomItem(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7639
 * Address: 0x003e8320  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7639
 * Status: analysis listing
 */

003e8320 <_ZN15ShopItemManager13getCustomItemEi>:
  3e8320:	e590c01c 	ldr	ip, [r0, #28]
  3e8324:	e5903018 	ldr	r3, [r0, #24]
  3e8328:	ea000002 	b	3e8338 <_ZN15ShopItemManager13getCustomItemEi+0x18>
  3e832c:	e5132044 	ldr	r2, [r3, #-68]
  3e8330:	e1510002 	cmp	r1, r2
  3e8334:	0a000016 	beq	3e8394 <_ZN15ShopItemManager13getCustomItemEi+0x74>
  3e8338:	e15c0003 	cmp	ip, r3
  3e833c:	e2833050 	add	r3, r3, #80	; 0x50
  3e8340:	1afffff9 	bne	3e832c <_ZN15ShopItemManager13getCustomItemEi+0xc>
  3e8344:	e590c028 	ldr	ip, [r0, #40]
  3e8348:	e5903024 	ldr	r3, [r0, #36]
  3e834c:	ea000002 	b	3e835c <_ZN15ShopItemManager13getCustomItemEi+0x3c>
  3e8350:	e5132044 	ldr	r2, [r3, #-68]
  3e8354:	e1510002 	cmp	r1, r2
  3e8358:	0a00000d 	beq	3e8394 <_ZN15ShopItemManager13getCustomItemEi+0x74>
  3e835c:	e15c0003 	cmp	ip, r3
  3e8360:	e2833050 	add	r3, r3, #80	; 0x50
  3e8364:	1afffff9 	bne	3e8350 <_ZN15ShopItemManager13getCustomItemEi+0x30>
  3e8368:	e5903030 	ldr	r3, [r0, #48]
  3e836c:	e5900034 	ldr	r0, [r0, #52]
  3e8370:	ea000002 	b	3e8380 <_ZN15ShopItemManager13getCustomItemEi+0x60>
  3e8374:	e5132044 	ldr	r2, [r3, #-68]
  3e8378:	e1510002 	cmp	r1, r2
  3e837c:	0a000004 	beq	3e8394 <_ZN15ShopItemManager13getCustomItemEi+0x74>
  3e8380:	e1500003 	cmp	r0, r3
  3e8384:	e2833050 	add	r3, r3, #80	; 0x50
  3e8388:	1afffff9 	bne	3e8374 <_ZN15ShopItemManager13getCustomItemEi+0x54>
  3e838c:	e3a00000 	mov	r0, #0	; 0x0
  3e8390:	e12fff1e 	bx	lr
  3e8394:	e2430050 	sub	r0, r3, #80	; 0x50
  3e8398:	e12fff1e 	bx	lr
