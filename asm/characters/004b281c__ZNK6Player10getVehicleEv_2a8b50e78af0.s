/* _ZNK6Player10getVehicleEv
 * Player::getVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21353
 * Address: 0x004b281c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 21353
 * Status: analysis listing
 */

004b281c <_ZNK6Player10getVehicleEv>:
  4b281c:	e92d4010 	push	{r4, lr}
  4b2820:	e1a04000 	mov	r4, r0
  4b2824:	ebfb78fd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b2828:	eb029037 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4b282c:	e3500000 	cmp	r0, #0	; 0x0
  4b2830:	0a000002 	beq	4b2840 <_ZNK6Player10getVehicleEv+0x24>
  4b2834:	e5d43b9c 	ldrb	r3, [r4, #2972]
  4b2838:	e3530000 	cmp	r3, #0	; 0x0
  4b283c:	0a000001 	beq	4b2848 <_ZNK6Player10getVehicleEv+0x2c>
  4b2840:	e5940884 	ldr	r0, [r4, #2180]
  4b2844:	e8bd8010 	pop	{r4, pc}
  4b2848:	ebfb78f4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b284c:	eb029029 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  4b2850:	e3500000 	cmp	r0, #0	; 0x0
  4b2854:	1afffff9 	bne	4b2840 <_ZNK6Player10getVehicleEv+0x24>
  4b2858:	e8bd8010 	pop	{r4, pc}
