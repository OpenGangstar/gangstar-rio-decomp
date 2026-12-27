/* _ZN11CHudManager22notNearSwappableWeaponEv
 * CHudManager::notNearSwappableWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4073
 * Address: 0x00422644  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 4073
 * Status: analysis listing
 */

00422644 <_ZN11CHudManager22notNearSwappableWeaponEv>:
  422644:	e92d4010 	push	{r4, lr}
  422648:	e5903004 	ldr	r3, [r0, #4]
  42264c:	e1a04000 	mov	r4, r0
  422650:	e1a00003 	mov	r0, r3
  422654:	e5933000 	ldr	r3, [r3]
  422658:	e1a0e00f 	mov	lr, pc
  42265c:	e593f00c 	ldr	pc, [r3, #12]
  422660:	e3500000 	cmp	r0, #0	; 0x0
  422664:	08bd8010 	popeq	{r4, pc}
  422668:	e5940004 	ldr	r0, [r4, #4]
  42266c:	e8bd4010 	pop	{r4, lr}
  422670:	ea000fd4 	b	4265c8 <_ZN11CWalkingHud22notNearSwappableWeaponEv>
