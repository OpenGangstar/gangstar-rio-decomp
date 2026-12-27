/* _ZN15ShopItemManager19getCustomItemByNameEi
 * ShopItemManager::getCustomItemByName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34180
 * Address: 0x003e8520  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34180
 * Status: analysis listing
 */

003e8520 <_ZN15ShopItemManager19getCustomItemByNameEi>:
  3e8520:	e590c01c 	ldr	ip, [r0, #28]
  3e8524:	e5903018 	ldr	r3, [r0, #24]
  3e8528:	ea000002 	b	3e8538 <_ZN15ShopItemManager19getCustomItemByNameEi+0x18>
  3e852c:	e513204c 	ldr	r2, [r3, #-76]
  3e8530:	e1510002 	cmp	r1, r2
  3e8534:	0a000016 	beq	3e8594 <_ZN15ShopItemManager19getCustomItemByNameEi+0x74>
  3e8538:	e15c0003 	cmp	ip, r3
  3e853c:	e2833050 	add	r3, r3, #80	; 0x50
  3e8540:	1afffff9 	bne	3e852c <_ZN15ShopItemManager19getCustomItemByNameEi+0xc>
  3e8544:	e590c028 	ldr	ip, [r0, #40]
  3e8548:	e5903024 	ldr	r3, [r0, #36]
  3e854c:	ea000002 	b	3e855c <_ZN15ShopItemManager19getCustomItemByNameEi+0x3c>
  3e8550:	e513204c 	ldr	r2, [r3, #-76]
  3e8554:	e1510002 	cmp	r1, r2
  3e8558:	0a00000d 	beq	3e8594 <_ZN15ShopItemManager19getCustomItemByNameEi+0x74>
  3e855c:	e15c0003 	cmp	ip, r3
  3e8560:	e2833050 	add	r3, r3, #80	; 0x50
  3e8564:	1afffff9 	bne	3e8550 <_ZN15ShopItemManager19getCustomItemByNameEi+0x30>
  3e8568:	e5903030 	ldr	r3, [r0, #48]
  3e856c:	e5900034 	ldr	r0, [r0, #52]
  3e8570:	ea000002 	b	3e8580 <_ZN15ShopItemManager19getCustomItemByNameEi+0x60>
  3e8574:	e513204c 	ldr	r2, [r3, #-76]
  3e8578:	e1510002 	cmp	r1, r2
  3e857c:	0a000004 	beq	3e8594 <_ZN15ShopItemManager19getCustomItemByNameEi+0x74>
  3e8580:	e1500003 	cmp	r0, r3
  3e8584:	e2833050 	add	r3, r3, #80	; 0x50
  3e8588:	1afffff9 	bne	3e8574 <_ZN15ShopItemManager19getCustomItemByNameEi+0x54>
  3e858c:	e3a00000 	mov	r0, #0	; 0x0
  3e8590:	e12fff1e 	bx	lr
  3e8594:	e2430050 	sub	r0, r3, #80	; 0x50
  3e8598:	e12fff1e 	bx	lr
