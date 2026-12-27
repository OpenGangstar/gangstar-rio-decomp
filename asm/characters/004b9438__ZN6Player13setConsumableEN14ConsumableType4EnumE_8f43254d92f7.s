/* _ZN6Player13setConsumableEN14ConsumableType4EnumE
 * Player::setConsumable(ConsumableType::Enum)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20108
 * Address: 0x004b9438  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 20108
 * Status: analysis listing
 */

004b9438 <_ZN6Player13setConsumableEN14ConsumableType4EnumE>:
  4b9438:	e92d4010 	push	{r4, lr}
  4b943c:	e5801b64 	str	r1, [r0, #2916]
  4b9440:	e1a04001 	mov	r4, r1
  4b9444:	ebfb45ab 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b9448:	e1a01004 	mov	r1, r4
  4b944c:	e8bd4010 	pop	{r4, lr}
  4b9450:	eafda7aa 	b	423300 <_ZN11CHudManager16setHUDConsumableEN14ConsumableType4EnumE>
