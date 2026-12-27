/* _ZN11CHudManager11notNearShopEv
 * CHudManager::notNearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25941
 * Address: 0x004226d4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 25941
 * Status: analysis listing
 */

004226d4 <_ZN11CHudManager11notNearShopEv>:
  4226d4:	e92d4010 	push	{r4, lr}
  4226d8:	e5903004 	ldr	r3, [r0, #4]
  4226dc:	e1a04000 	mov	r4, r0
  4226e0:	e1a00003 	mov	r0, r3
  4226e4:	e5933000 	ldr	r3, [r3]
  4226e8:	e1a0e00f 	mov	lr, pc
  4226ec:	e593f00c 	ldr	pc, [r3, #12]
  4226f0:	e3500000 	cmp	r0, #0	; 0x0
  4226f4:	08bd8010 	popeq	{r4, pc}
  4226f8:	e5940004 	ldr	r0, [r4, #4]
  4226fc:	e8bd4010 	pop	{r4, lr}
  422700:	ea000fef 	b	4266c4 <_ZN11CWalkingHud11notNearShopEv>
