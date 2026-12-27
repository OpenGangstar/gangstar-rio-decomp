/* _ZN6Player22initializeEnterVehicleEb
 * Player::initializeEnterVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20241
 * Address: 0x004b6990  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 20241
 * Status: analysis listing
 */

004b6990 <_ZN6Player22initializeEnterVehicleEb>:
  4b6990:	e59f3048 	ldr	r3, [pc, #72]	; 4b69e0 <_ZN6Player22initializeEnterVehicleEb+0x50>
  4b6994:	e3a02001 	mov	r2, #1	; 0x1
  4b6998:	e92d4010 	push	{r4, lr}
  4b699c:	e79f3003 	ldr	r3, [pc, r3]
  4b69a0:	e1a04000 	mov	r4, r0
  4b69a4:	e5c32000 	strb	r2, [r3]
  4b69a8:	eb033413 	bl	5839fc <_ZN9Character22initializeEnterVehicleEb>
  4b69ac:	e1a00004 	mov	r0, r4
  4b69b0:	eb02d0d3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b69b4:	e3500000 	cmp	r0, #0	; 0x0
  4b69b8:	08bd8010 	popeq	{r4, pc}
  4b69bc:	e1a00004 	mov	r0, r4
  4b69c0:	e5943000 	ldr	r3, [r4]
  4b69c4:	e1a0e00f 	mov	lr, pc
  4b69c8:	e593f158 	ldr	pc, [r3, #344]
  4b69cc:	e1a00004 	mov	r0, r4
  4b69d0:	e5943000 	ldr	r3, [r4]
  4b69d4:	e1a0e00f 	mov	lr, pc
  4b69d8:	e593f200 	ldr	pc, [r3, #512]
  4b69dc:	e8bd8010 	pop	{r4, pc}
  4b69e0:	009d26b0 	.word	0x009d26b0
