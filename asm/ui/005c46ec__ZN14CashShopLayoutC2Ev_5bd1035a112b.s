/* _ZN14CashShopLayoutC2Ev
 * CashShopLayout::CashShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15691
 * Address: 0x005c46ec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15691
 * Status: analysis listing
 */

005c46ec <_ZN14CashShopLayoutC2Ev>:
  5c46ec:	e92d4010 	push	{r4, lr}
  5c46f0:	e1a04000 	mov	r4, r0
  5c46f4:	ebf730c4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c46f8:	eb0004a4 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c46fc:	e59f3024 	ldr	r3, [pc, #36]	; 5c4728 <_ZN14CashShopLayoutC2Ev+0x3c>
  5c4700:	e59f2024 	ldr	r2, [pc, #36]	; 5c472c <_ZN14CashShopLayoutC2Ev+0x40>
  5c4704:	e3a01000 	mov	r1, #0	; 0x0
  5c4708:	e08f3003 	add	r3, pc, r3
  5c470c:	e5c41008 	strb	r1, [r4, #8]
  5c4710:	e7932002 	ldr	r2, [r3, r2]
  5c4714:	e2822008 	add	r2, r2, #8	; 0x8
  5c4718:	e5842000 	str	r2, [r4]
  5c471c:	e5840004 	str	r0, [r4, #4]
  5c4720:	e1a00004 	mov	r0, r4
  5c4724:	e8bd8010 	pop	{r4, pc}
  5c4728:	008c0d9c 	.word	0x008c0d9c
  5c472c:	00001b14 	.word	0x00001b14
