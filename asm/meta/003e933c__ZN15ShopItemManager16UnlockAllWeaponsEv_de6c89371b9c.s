/* _ZN15ShopItemManager16UnlockAllWeaponsEv
 * ShopItemManager::UnlockAllWeapons()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13980
 * Address: 0x003e933c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13980
 * Status: analysis listing
 */

003e933c <_ZN15ShopItemManager16UnlockAllWeaponsEv>:
  3e933c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e9340:	e59f5040 	ldr	r5, [pc, #64]	; 3e9388 <_ZN15ShopItemManager16UnlockAllWeaponsEv+0x4c>
  3e9344:	e1a06000 	mov	r6, r0
  3e9348:	e59f703c 	ldr	r7, [pc, #60]	; 3e938c <_ZN15ShopItemManager16UnlockAllWeaponsEv+0x50>
  3e934c:	e08f5005 	add	r5, pc, r5
  3e9350:	e5904000 	ldr	r4, [r0]
  3e9354:	ea000004 	b	3e936c <_ZN15ShopItemManager16UnlockAllWeaponsEv+0x30>
  3e9358:	e7952007 	ldr	r2, [r5, r7]
  3e935c:	e5143050 	ldr	r3, [r4, #-80]
  3e9360:	e5921000 	ldr	r1, [r2]
  3e9364:	e1a0e00f 	mov	lr, pc
  3e9368:	e593f014 	ldr	pc, [r3, #20]
  3e936c:	e5962004 	ldr	r2, [r6, #4]
  3e9370:	e1a03004 	mov	r3, r4
  3e9374:	e1a00004 	mov	r0, r4
  3e9378:	e2844050 	add	r4, r4, #80	; 0x50
  3e937c:	e1520003 	cmp	r2, r3
  3e9380:	1afffff4 	bne	3e9358 <_ZN15ShopItemManager16UnlockAllWeaponsEv+0x1c>
  3e9384:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e9388:	00a9c158 	.word	0x00a9c158
  3e938c:	00003748 	.word	0x00003748
