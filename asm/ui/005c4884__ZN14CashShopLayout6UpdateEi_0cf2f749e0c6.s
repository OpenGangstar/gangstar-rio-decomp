/* _ZN14CashShopLayout6UpdateEi
 * CashShopLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5598
 * Address: 0x005c4884  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5598
 * Status: analysis listing
 */

005c4884 <_ZN14CashShopLayout6UpdateEi>:
  5c4884:	e92d4070 	push	{r4, r5, r6, lr}
  5c4888:	e1a04000 	mov	r4, r0
  5c488c:	e1a05001 	mov	r5, r1
  5c4890:	ebf7305d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4894:	eb00043d 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4898:	e1a01005 	mov	r1, r5
  5c489c:	e5840004 	str	r0, [r4, #4]
  5c48a0:	e1a00004 	mov	r0, r4
  5c48a4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c48a8:	eaffdc03 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
