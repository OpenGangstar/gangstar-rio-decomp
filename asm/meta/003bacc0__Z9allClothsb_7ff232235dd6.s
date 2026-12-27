/* _Z9allClothsb
 * allCloths(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12186
 * Address: 0x003bacc0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:allCloths
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12186
 * Status: analysis listing
 */

003bacc0 <_Z9allClothsb>:
  3bacc0:	e59f3028 	ldr	r3, [pc, #40]	; 3bacf0 <_Z9allClothsb+0x30>
  3bacc4:	e92d4070 	push	{r4, r5, r6, lr}
  3bacc8:	e79f5003 	ldr	r5, [pc, r3]
  3baccc:	e3074aec 	movw	r4, #31468	; 0x7aec
  3bacd0:	e5953000 	ldr	r3, [r5]
  3bacd4:	e3404001 	movt	r4, #1	; 0x1
  3bacd8:	e7930004 	ldr	r0, [r3, r4]
  3bacdc:	eb00b9ab 	bl	3e9390 <_ZN15ShopItemManager15UnlockAllClothsEv>
  3bace0:	e5953000 	ldr	r3, [r5]
  3bace4:	e7930004 	ldr	r0, [r3, r4]
  3bace8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3bacec:	ea00b9ee 	b	3e94ac <_ZN15ShopItemManager12BuyAllClothsEv>
  3bacf0:	00acefbc 	.word	0x00acefbc
