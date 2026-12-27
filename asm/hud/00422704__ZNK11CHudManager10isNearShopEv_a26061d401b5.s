/* _ZNK11CHudManager10isNearShopEv
 * CHudManager::isNearShop() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1299
 * Address: 0x00422704  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 1299
 * Status: analysis listing
 */

00422704 <_ZNK11CHudManager10isNearShopEv>:
  422704:	e92d4010 	push	{r4, lr}
  422708:	e5903004 	ldr	r3, [r0, #4]
  42270c:	e1a04000 	mov	r4, r0
  422710:	e1a00003 	mov	r0, r3
  422714:	e5933000 	ldr	r3, [r3]
  422718:	e1a0e00f 	mov	lr, pc
  42271c:	e593f00c 	ldr	pc, [r3, #12]
  422720:	e3500000 	cmp	r0, #0	; 0x0
  422724:	08bd8010 	popeq	{r4, pc}
  422728:	e5940004 	ldr	r0, [r4, #4]
  42272c:	e8bd4010 	pop	{r4, lr}
  422730:	ea000fd4 	b	426688 <_ZNK11CWalkingHud10isNearShopEv>
