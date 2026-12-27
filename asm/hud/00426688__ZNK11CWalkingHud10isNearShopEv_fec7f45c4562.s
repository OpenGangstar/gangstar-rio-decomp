/* _ZNK11CWalkingHud10isNearShopEv
 * CWalkingHud::isNearShop() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10609
 * Address: 0x00426688  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10609
 * Status: analysis listing
 */

00426688 <_ZNK11CWalkingHud10isNearShopEv>:
  426688:	e59f3030 	ldr	r3, [pc, #48]	; 4266c0 <_ZNK11CWalkingHud10isNearShopEv+0x38>
  42668c:	e1a02000 	mov	r2, r0
  426690:	e92d4010 	push	{r4, lr}
  426694:	e79f3003 	ldr	r3, [pc, r3]
  426698:	e5d30000 	ldrb	r0, [r3]
  42669c:	e3500000 	cmp	r0, #0	; 0x0
  4266a0:	18bd8010 	popne	{r4, pc}
  4266a4:	e5923010 	ldr	r3, [r2, #16]
  4266a8:	e5933060 	ldr	r3, [r3, #96]
  4266ac:	e1a00003 	mov	r0, r3
  4266b0:	e5933000 	ldr	r3, [r3]
  4266b4:	e1a0e00f 	mov	lr, pc
  4266b8:	e593f018 	ldr	pc, [r3, #24]
  4266bc:	e8bd8010 	pop	{r4, pc}
  4266c0:	00a60dfc 	.word	0x00a60dfc
