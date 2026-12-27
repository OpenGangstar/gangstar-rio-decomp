/* _ZN19CarRentalShopLayout6UpdateEi
 * CarRentalShopLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8877
 * Address: 0x005c1a18  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8877
 * Status: analysis listing
 */

005c1a18 <_ZN19CarRentalShopLayout6UpdateEi>:
  5c1a18:	e92d4070 	push	{r4, r5, r6, lr}
  5c1a1c:	e1a04000 	mov	r4, r0
  5c1a20:	e1a05001 	mov	r5, r1
  5c1a24:	ebf73bf8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c1a28:	eb000fd8 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c1a2c:	e1a01005 	mov	r1, r5
  5c1a30:	e5840004 	str	r0, [r4, #4]
  5c1a34:	e1a00004 	mov	r0, r4
  5c1a38:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c1a3c:	eaffe79e 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
