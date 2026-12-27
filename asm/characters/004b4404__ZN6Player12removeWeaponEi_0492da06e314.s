/* _ZN6Player12removeWeaponEi
 * Player::removeWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30474
 * Address: 0x004b4404  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30474
 * Status: analysis listing
 */

004b4404 <_ZN6Player12removeWeaponEi>:
  4b4404:	e92d4070 	push	{r4, r5, r6, lr}
  4b4408:	e5903000 	ldr	r3, [r0]
  4b440c:	e1a05001 	mov	r5, r1
  4b4410:	e1a04000 	mov	r4, r0
  4b4414:	e1a0e00f 	mov	lr, pc
  4b4418:	e593f164 	ldr	pc, [r3, #356]
  4b441c:	e1a06000 	mov	r6, r0
  4b4420:	ebfb727f 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4424:	e1a01005 	mov	r1, r5
  4b4428:	e5942700 	ldr	r2, [r4, #1792]
  4b442c:	ebfe657e 	bl	44da2c <_ZN13WeaponManager12removeWeaponEiR11WeaponInfos>
  4b4430:	e1560000 	cmp	r6, r0
  4b4434:	18bd8070 	popne	{r4, r5, r6, pc}
  4b4438:	e1a00004 	mov	r0, r4
  4b443c:	e1a01005 	mov	r1, r5
  4b4440:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b4444:	eaffffc6 	b	4b4364 <_ZN6Player13setNextWeaponEi>
