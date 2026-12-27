/* _ZN6Player18setLastUsedVehicleEP7Vehicle
 * Player::setLastUsedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5510
 * Address: 0x004b1cb8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5510
 * Status: analysis listing
 */

004b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>:
  4b1cb8:	e92d4070 	push	{r4, r5, r6, lr}
  4b1cbc:	e1a04000 	mov	r4, r0
  4b1cc0:	e5900b8c 	ldr	r0, [r0, #2956]
  4b1cc4:	e1a05001 	mov	r5, r1
  4b1cc8:	e3500000 	cmp	r0, #0	; 0x0
  4b1ccc:	0a000000 	beq	4b1cd4 <_ZN6Player18setLastUsedVehicleEP7Vehicle+0x1c>
  4b1cd0:	eb05b421 	bl	61ed5c <_ZN7Vehicle13cleanupSoundsEv>
  4b1cd4:	e3550000 	cmp	r5, #0	; 0x0
  4b1cd8:	0a000001 	beq	4b1ce4 <_ZN6Player18setLastUsedVehicleEP7Vehicle+0x2c>
  4b1cdc:	e1a00005 	mov	r0, r5
  4b1ce0:	eb05b30a 	bl	61e910 <_ZN7Vehicle16initEngineSoundsEv>
  4b1ce4:	e5845b8c 	str	r5, [r4, #2956]
  4b1ce8:	e8bd8070 	pop	{r4, r5, r6, pc}
