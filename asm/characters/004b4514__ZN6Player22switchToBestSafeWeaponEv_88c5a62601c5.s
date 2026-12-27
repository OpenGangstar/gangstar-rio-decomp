/* _ZN6Player22switchToBestSafeWeaponEv
 * Player::switchToBestSafeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30566
 * Address: 0x004b4514  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30566
 * Status: analysis listing
 */

004b4514 <_ZN6Player22switchToBestSafeWeaponEv>:
  4b4514:	e92d4010 	push	{r4, lr}
  4b4518:	e5d03cd8 	ldrb	r3, [r0, #3288]
  4b451c:	e1a04000 	mov	r4, r0
  4b4520:	e3530000 	cmp	r3, #0	; 0x0
  4b4524:	18bd8010 	popne	{r4, pc}
  4b4528:	ebfb723d 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b452c:	e1a01004 	mov	r1, r4
  4b4530:	ebfe632f 	bl	44d1f4 <_ZN13WeaponManager23getBestUsableSafeWeaponEP9Character>
  4b4534:	e5943000 	ldr	r3, [r4]
  4b4538:	e1a01000 	mov	r1, r0
  4b453c:	e1a00004 	mov	r0, r4
  4b4540:	e1a0e00f 	mov	lr, pc
  4b4544:	e593f120 	ldr	pc, [r3, #288]
  4b4548:	e1a00004 	mov	r0, r4
  4b454c:	eb031b5a 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  4b4550:	e3500000 	cmp	r0, #0	; 0x0
  4b4554:	05c406ea 	strbeq	r0, [r4, #1770]
  4b4558:	058409c0 	streq	r0, [r4, #2496]
  4b455c:	e8bd8010 	pop	{r4, pc}
