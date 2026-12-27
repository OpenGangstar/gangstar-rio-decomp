/* _ZN14GSCashShopMenu4ctorEPK12StateMachine
 * GSCashShopMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3247
 * Address: 0x003bea64  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3247
 * Status: analysis listing
 */

003bea64 <_ZN14GSCashShopMenu4ctorEPK12StateMachine>:
  3bea64:	e59f3048 	ldr	r3, [pc, #72]	; 3beab4 <_ZN14GSCashShopMenu4ctorEPK12StateMachine+0x50>
  3bea68:	e92d4070 	push	{r4, r5, r6, lr}
  3bea6c:	e79f3003 	ldr	r3, [pc, r3]
  3bea70:	e3a05001 	mov	r5, #1	; 0x1
  3bea74:	e5c35000 	strb	r5, [r3]
  3bea78:	ebff47e3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bea7c:	e5903030 	ldr	r3, [r0, #48]
  3bea80:	e1a04000 	mov	r4, r0
  3bea84:	e3530000 	cmp	r3, #0	; 0x0
  3bea88:	18bd8070 	popne	{r4, r5, r6, pc}
  3bea8c:	e59f1024 	ldr	r1, [pc, #36]	; 3beab8 <_ZN14GSCashShopMenu4ctorEPK12StateMachine+0x54>
  3bea90:	e1a03005 	mov	r3, r5
  3bea94:	e30024cb 	movw	r2, #1227	; 0x4cb
  3bea98:	e3a0000c 	mov	r0, #12	; 0xc
  3bea9c:	e08f1001 	add	r1, pc, r1
  3beaa0:	ebff3601 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3beaa4:	e1a05000 	mov	r5, r0
  3beaa8:	eb081720 	bl	5c4730 <_ZN14CashShopLayoutC1Ev>
  3beaac:	e5845030 	str	r5, [r4, #48]
  3beab0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3beab4:	00acaa94 	.word	0x00acaa94
  3beab8:	0096e8a4 	.word	0x0096e8a4
