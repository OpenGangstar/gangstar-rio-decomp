/* _ZNK6Player14isInSnipingHUDEv
 * Player::isInSnipingHUD() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25735
 * Address: 0x004aff2c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25735
 * Status: analysis listing
 */

004aff2c <_ZNK6Player14isInSnipingHUDEv>:
  4aff2c:	e92d4010 	push	{r4, lr}
  4aff30:	ebfb6af0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4aff34:	ebfdd0d2 	bl	424284 <_ZNK11CHudManager13isInSniperHudEv>
  4aff38:	e3500000 	cmp	r0, #0	; 0x0
  4aff3c:	0a000001 	beq	4aff48 <_ZNK6Player14isInSnipingHUDEv+0x1c>
  4aff40:	e3a00001 	mov	r0, #1	; 0x1
  4aff44:	e8bd8010 	pop	{r4, pc}
  4aff48:	ebfb6aea 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4aff4c:	e8bd4010 	pop	{r4, lr}
  4aff50:	eafdd0d1 	b	42429c <_ZNK11CHudManager13isInCameraHudEv>
