/* _ZN6Player9clearGotoEv
 * Player::clearGoto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27520
 * Address: 0x004b5da4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 27520
 * Status: analysis listing
 */

004b5da4 <_ZN6Player9clearGotoEv>:
  4b5da4:	e92d4010 	push	{r4, lr}
  4b5da8:	e3a03000 	mov	r3, #0	; 0x0
  4b5dac:	e1a04000 	mov	r4, r0
  4b5db0:	e5803670 	str	r3, [r0, #1648]
  4b5db4:	ebffffa7 	bl	4b5c58 <_ZN6Player16clearGotoVehicleEv>
  4b5db8:	e1a00004 	mov	r0, r4
  4b5dbc:	ebffffc9 	bl	4b5ce8 <_ZN6Player14clearGotoCoverEv>
  4b5dc0:	e1a00004 	mov	r0, r4
  4b5dc4:	e8bd4010 	pop	{r4, lr}
  4b5dc8:	eaffffe2 	b	4b5d58 <_ZN6Player16clearDestinationEv>
