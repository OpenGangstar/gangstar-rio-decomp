/* _ZN6Player11damageArmorEi
 * Player::damageArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15437
 * Address: 0x004b5500  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15437
 * Status: analysis listing
 */

004b5500 <_ZN6Player11damageArmorEi>:
  4b5500:	e92d4070 	push	{r4, r5, r6, lr}
  4b5504:	e1a04001 	mov	r4, r1
  4b5508:	e1a05000 	mov	r5, r0
  4b550c:	ebfb5579 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b5510:	e3a01000 	mov	r1, #0	; 0x0
  4b5514:	ebfdbccc 	bl	42484c <_ZN11CHudManager12pokeArmorBarEb>
  4b5518:	e1a00005 	mov	r0, r5
  4b551c:	e1a01004 	mov	r1, r4
  4b5520:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5524:	ea031b9d 	b	57c3a0 <_ZN9Character11damageArmorEi>
