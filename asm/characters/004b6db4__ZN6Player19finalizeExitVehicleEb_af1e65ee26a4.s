/* _ZN6Player19finalizeExitVehicleEb
 * Player::finalizeExitVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20819
 * Address: 0x004b6db4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 20819
 * Status: analysis listing
 */

004b6db4 <_ZN6Player19finalizeExitVehicleEb>:
  4b6db4:	e92d4070 	push	{r4, r5, r6, lr}
  4b6db8:	e1a04000 	mov	r4, r0
  4b6dbc:	e1a05001 	mov	r5, r1
  4b6dc0:	eb03339b 	bl	583c34 <_ZN9Character19finalizeExitVehicleEb>
  4b6dc4:	e1a00004 	mov	r0, r4
  4b6dc8:	eb02cfcd 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b6dcc:	e3500000 	cmp	r0, #0	; 0x0
  4b6dd0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b6dd4:	e59f2054 	ldr	r2, [pc, #84]	; 4b6e30 <_ZN6Player19finalizeExitVehicleEb+0x7c>
  4b6dd8:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b6ddc:	e3403001 	movt	r3, #1	; 0x1
  4b6de0:	e79f2002 	ldr	r2, [pc, r2]
  4b6de4:	e5922000 	ldr	r2, [r2]
  4b6de8:	e7926003 	ldr	r6, [r2, r3]
  4b6dec:	ebfb678b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b6df0:	eb027ec5 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4b6df4:	e1a02005 	mov	r2, r5
  4b6df8:	e2201001 	eor	r1, r0, #1	; 0x1
  4b6dfc:	e1a00006 	mov	r0, r6
  4b6e00:	e6ef1071 	uxtb	r1, r1
  4b6e04:	ebfe1ce3 	bl	43e198 <_ZN15CControlManager11exitVehicleEbb>
  4b6e08:	ebfb4f3a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6e0c:	e59030c8 	ldr	r3, [r0, #200]
  4b6e10:	e3530000 	cmp	r3, #0	; 0x0
  4b6e14:	15834084 	strne	r4, [r3, #132]
  4b6e18:	ebfb4f36 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6e1c:	e3a01000 	mov	r1, #0	; 0x0
  4b6e20:	ebfdb138 	bl	423308 <_ZN11CHudManager18lockWeaponSelectorEb>
  4b6e24:	e1a00004 	mov	r0, r4
  4b6e28:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b6e2c:	eafffbc9 	b	4b5d58 <_ZN6Player16clearDestinationEv>
  4b6e30:	009d2ea4 	.word	0x009d2ea4
