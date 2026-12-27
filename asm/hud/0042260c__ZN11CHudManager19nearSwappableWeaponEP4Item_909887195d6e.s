/* _ZN11CHudManager19nearSwappableWeaponEP4Item
 * CHudManager::nearSwappableWeapon(Item*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23032
 * Address: 0x0042260c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 23032
 * Status: analysis listing
 */

0042260c <_ZN11CHudManager19nearSwappableWeaponEP4Item>:
  42260c:	e92d4070 	push	{r4, r5, r6, lr}
  422610:	e5903004 	ldr	r3, [r0, #4]
  422614:	e1a04000 	mov	r4, r0
  422618:	e1a05001 	mov	r5, r1
  42261c:	e1a00003 	mov	r0, r3
  422620:	e5933000 	ldr	r3, [r3]
  422624:	e1a0e00f 	mov	lr, pc
  422628:	e593f00c 	ldr	pc, [r3, #12]
  42262c:	e3500000 	cmp	r0, #0	; 0x0
  422630:	08bd8070 	popeq	{r4, r5, r6, pc}
  422634:	e5940004 	ldr	r0, [r4, #4]
  422638:	e1a01005 	mov	r1, r5
  42263c:	e8bd4070 	pop	{r4, r5, r6, lr}
  422640:	ea000fc6 	b	426560 <_ZN11CWalkingHud19nearSwappableWeaponEP4Item>
