/* _ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem
 * GSCustomShopMenu::SetBackUpCustomItem(CustomItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32128
 * Address: 0x003bf704  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32128
 * Status: analysis listing
 */

003bf704 <_ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem>:
  3bf704:	e92d4070 	push	{r4, r5, r6, lr}
  3bf708:	e2514000 	subs	r4, r1, #0	; 0x0
  3bf70c:	e1a05000 	mov	r5, r0
  3bf710:	08bd8070 	popeq	{r4, r5, r6, pc}
  3bf714:	e1a00004 	mov	r0, r4
  3bf718:	eb03eea8 	bl	4bb1c0 <_ZN10CustomItem11GetBodyPartEv>
  3bf71c:	e280000e 	add	r0, r0, #14	; 0xe
  3bf720:	e7854100 	str	r4, [r5, r0, lsl #2]
  3bf724:	e8bd8070 	pop	{r4, r5, r6, pc}
