/* _ZN15ShopItemManager13BuyAllWeaponsEv
 * ShopItemManager::BuyAllWeapons()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25097
 * Address: 0x003e9454  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25097
 * Status: analysis listing
 */

003e9454 <_ZN15ShopItemManager13BuyAllWeaponsEv>:
  3e9454:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e9458:	e59f5044 	ldr	r5, [pc, #68]	; 3e94a4 <_ZN15ShopItemManager13BuyAllWeaponsEv+0x50>
  3e945c:	e1a06000 	mov	r6, r0
  3e9460:	e59f7040 	ldr	r7, [pc, #64]	; 3e94a8 <_ZN15ShopItemManager13BuyAllWeaponsEv+0x54>
  3e9464:	e08f5005 	add	r5, pc, r5
  3e9468:	e5904000 	ldr	r4, [r0]
  3e946c:	ea000004 	b	3e9484 <_ZN15ShopItemManager13BuyAllWeaponsEv+0x30>
  3e9470:	e7951007 	ldr	r1, [r5, r7]
  3e9474:	e5143050 	ldr	r3, [r4, #-80]
  3e9478:	e5911000 	ldr	r1, [r1]
  3e947c:	e1a0e00f 	mov	lr, pc
  3e9480:	e593f004 	ldr	pc, [r3, #4]
  3e9484:	e5961004 	ldr	r1, [r6, #4]
  3e9488:	e1a03004 	mov	r3, r4
  3e948c:	e3a02001 	mov	r2, #1	; 0x1
  3e9490:	e2844050 	add	r4, r4, #80	; 0x50
  3e9494:	e1510003 	cmp	r1, r3
  3e9498:	e1a00003 	mov	r0, r3
  3e949c:	1afffff3 	bne	3e9470 <_ZN15ShopItemManager13BuyAllWeaponsEv+0x1c>
  3e94a0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e94a4:	00a9c040 	.word	0x00a9c040
  3e94a8:	00003748 	.word	0x00003748
