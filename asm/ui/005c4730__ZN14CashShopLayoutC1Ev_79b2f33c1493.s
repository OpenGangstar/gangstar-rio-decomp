/* _ZN14CashShopLayoutC1Ev
 * CashShopLayout::CashShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18583
 * Address: 0x005c4730  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18583
 * Status: analysis listing
 */

005c4730 <_ZN14CashShopLayoutC1Ev>:
  5c4730:	e92d4010 	push	{r4, lr}
  5c4734:	e1a04000 	mov	r4, r0
  5c4738:	ebf730b3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c473c:	eb000493 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4740:	e59f3024 	ldr	r3, [pc, #36]	; 5c476c <_ZN14CashShopLayoutC1Ev+0x3c>
  5c4744:	e59f2024 	ldr	r2, [pc, #36]	; 5c4770 <_ZN14CashShopLayoutC1Ev+0x40>
  5c4748:	e3a01000 	mov	r1, #0	; 0x0
  5c474c:	e08f3003 	add	r3, pc, r3
  5c4750:	e5c41008 	strb	r1, [r4, #8]
  5c4754:	e7932002 	ldr	r2, [r3, r2]
  5c4758:	e2822008 	add	r2, r2, #8	; 0x8
  5c475c:	e5842000 	str	r2, [r4]
  5c4760:	e5840004 	str	r0, [r4, #4]
  5c4764:	e1a00004 	mov	r0, r4
  5c4768:	e8bd8010 	pop	{r4, pc}
  5c476c:	008c0d58 	.word	0x008c0d58
  5c4770:	00001b14 	.word	0x00001b14
