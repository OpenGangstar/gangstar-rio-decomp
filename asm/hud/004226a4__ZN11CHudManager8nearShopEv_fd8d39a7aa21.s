/* _ZN11CHudManager8nearShopEv
 * CHudManager::nearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13096
 * Address: 0x004226a4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 13096
 * Status: analysis listing
 */

004226a4 <_ZN11CHudManager8nearShopEv>:
  4226a4:	e92d4010 	push	{r4, lr}
  4226a8:	e5903004 	ldr	r3, [r0, #4]
  4226ac:	e1a04000 	mov	r4, r0
  4226b0:	e1a00003 	mov	r0, r3
  4226b4:	e5933000 	ldr	r3, [r3]
  4226b8:	e1a0e00f 	mov	lr, pc
  4226bc:	e593f00c 	ldr	pc, [r3, #12]
  4226c0:	e3500000 	cmp	r0, #0	; 0x0
  4226c4:	08bd8010 	popeq	{r4, pc}
  4226c8:	e5940004 	ldr	r0, [r4, #4]
  4226cc:	e8bd4010 	pop	{r4, lr}
  4226d0:	ea000fd3 	b	426624 <_ZN11CWalkingHud8nearShopEv>
