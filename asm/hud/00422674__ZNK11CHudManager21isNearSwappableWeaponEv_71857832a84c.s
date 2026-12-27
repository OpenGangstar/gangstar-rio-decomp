/* _ZNK11CHudManager21isNearSwappableWeaponEv
 * CHudManager::isNearSwappableWeapon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 103
 * Address: 0x00422674  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 103
 * Status: analysis listing
 */

00422674 <_ZNK11CHudManager21isNearSwappableWeaponEv>:
  422674:	e92d4010 	push	{r4, lr}
  422678:	e5903004 	ldr	r3, [r0, #4]
  42267c:	e1a04000 	mov	r4, r0
  422680:	e1a00003 	mov	r0, r3
  422684:	e5933000 	ldr	r3, [r3]
  422688:	e1a0e00f 	mov	lr, pc
  42268c:	e593f00c 	ldr	pc, [r3, #12]
  422690:	e3500000 	cmp	r0, #0	; 0x0
  422694:	08bd8010 	popeq	{r4, pc}
  422698:	e5940004 	ldr	r0, [r4, #4]
  42269c:	e8bd4010 	pop	{r4, lr}
  4226a0:	ea000fd7 	b	426604 <_ZNK11CWalkingHud21isNearSwappableWeaponEv>
