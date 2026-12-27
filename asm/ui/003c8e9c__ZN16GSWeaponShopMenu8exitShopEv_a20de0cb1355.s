/* _ZN16GSWeaponShopMenu8exitShopEv
 * GSWeaponShopMenu::exitShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13336
 * Address: 0x003c8e9c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13336
 * Status: analysis listing
 */

003c8e9c <_ZN16GSWeaponShopMenu8exitShopEv>:
  3c8e9c:	e92d4010 	push	{r4, lr}
  3c8ea0:	ebffffd4 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  3c8ea4:	e59f300c 	ldr	r3, [pc, #12]	; 3c8eb8 <_ZN16GSWeaponShopMenu8exitShopEv+0x1c>
  3c8ea8:	e3a02000 	mov	r2, #0	; 0x0
  3c8eac:	e79f3003 	ldr	r3, [pc, r3]
  3c8eb0:	e5c32000 	strb	r2, [r3]
  3c8eb4:	e8bd8010 	pop	{r4, pc}
  3c8eb8:	00ac06ec 	.word	0x00ac06ec
