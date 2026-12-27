/* _ZN6Player13toggleInCoverEv
 * Player::toggleInCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4645
 * Address: 0x004b5dcc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4645
 * Status: analysis listing
 */

004b5dcc <_ZN6Player13toggleInCoverEv>:
  4b5dcc:	e92d4010 	push	{r4, lr}
  4b5dd0:	e5903670 	ldr	r3, [r0, #1648]
  4b5dd4:	e1a04000 	mov	r4, r0
  4b5dd8:	e3130002 	tst	r3, #2	; 0x2
  4b5ddc:	1a000004 	bne	4b5df4 <_ZN6Player13toggleInCoverEv+0x28>
  4b5de0:	e3130020 	tst	r3, #32	; 0x20
  4b5de4:	0a000006 	beq	4b5e04 <_ZN6Player13toggleInCoverEv+0x38>
  4b5de8:	e1a00004 	mov	r0, r4
  4b5dec:	e8bd4010 	pop	{r4, lr}
  4b5df0:	eaffffbc 	b	4b5ce8 <_ZN6Player14clearGotoCoverEv>
  4b5df4:	ebffff97 	bl	4b5c58 <_ZN6Player16clearGotoVehicleEv>
  4b5df8:	e5943670 	ldr	r3, [r4, #1648]
  4b5dfc:	e3130020 	tst	r3, #32	; 0x20
  4b5e00:	1afffff8 	bne	4b5de8 <_ZN6Player13toggleInCoverEv+0x1c>
  4b5e04:	e5943000 	ldr	r3, [r4]
  4b5e08:	e1a00004 	mov	r0, r4
  4b5e0c:	e1a0e00f 	mov	lr, pc
  4b5e10:	e593f144 	ldr	pc, [r3, #324]
  4b5e14:	e3500000 	cmp	r0, #0	; 0x0
  4b5e18:	1afffff2 	bne	4b5de8 <_ZN6Player13toggleInCoverEv+0x1c>
  4b5e1c:	e5943670 	ldr	r3, [r4, #1648]
  4b5e20:	e3833020 	orr	r3, r3, #32	; 0x20
  4b5e24:	e5843670 	str	r3, [r4, #1648]
  4b5e28:	e8bd8010 	pop	{r4, pc}
