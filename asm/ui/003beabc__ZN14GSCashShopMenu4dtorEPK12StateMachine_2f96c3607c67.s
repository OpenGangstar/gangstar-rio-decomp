/* _ZN14GSCashShopMenu4dtorEPK12StateMachine
 * GSCashShopMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10957
 * Address: 0x003beabc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10957
 * Status: analysis listing
 */

003beabc <_ZN14GSCashShopMenu4dtorEPK12StateMachine>:
  3beabc:	e59f303c 	ldr	r3, [pc, #60]	; 3beb00 <_ZN14GSCashShopMenu4dtorEPK12StateMachine+0x44>
  3beac0:	e3a02000 	mov	r2, #0	; 0x0
  3beac4:	e92d4010 	push	{r4, lr}
  3beac8:	e79f3003 	ldr	r3, [pc, r3]
  3beacc:	e5c32000 	strb	r2, [r3]
  3bead0:	ebff47cd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bead4:	e5903030 	ldr	r3, [r0, #48]
  3bead8:	e1a04000 	mov	r4, r0
  3beadc:	e3530000 	cmp	r3, #0	; 0x0
  3beae0:	0a000003 	beq	3beaf4 <_ZN14GSCashShopMenu4dtorEPK12StateMachine+0x38>
  3beae4:	e1a00003 	mov	r0, r3
  3beae8:	e5933000 	ldr	r3, [r3]
  3beaec:	e1a0e00f 	mov	lr, pc
  3beaf0:	e593f004 	ldr	pc, [r3, #4]
  3beaf4:	e3a03000 	mov	r3, #0	; 0x0
  3beaf8:	e5843030 	str	r3, [r4, #48]
  3beafc:	e8bd8010 	pop	{r4, pc}
  3beb00:	00acaa38 	.word	0x00acaa38
