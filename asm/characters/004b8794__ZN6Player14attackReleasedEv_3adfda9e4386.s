/* _ZN6Player14attackReleasedEv
 * Player::attackReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35206
 * Address: 0x004b8794  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35206
 * Status: analysis listing
 */

004b8794 <_ZN6Player14attackReleasedEv>:
  4b8794:	e92d4070 	push	{r4, r5, r6, lr}
  4b8798:	e5903000 	ldr	r3, [r0]
  4b879c:	e1a04000 	mov	r4, r0
  4b87a0:	e1a0e00f 	mov	lr, pc
  4b87a4:	e593f164 	ldr	pc, [r3, #356]
  4b87a8:	ebfe45da 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4b87ac:	e2505000 	subs	r5, r0, #0	; 0x0
  4b87b0:	1a000003 	bne	4b87c4 <_ZN6Player14attackReleasedEv+0x30>
  4b87b4:	e1a00004 	mov	r0, r4
  4b87b8:	eb0303e2 	bl	579748 <_ZN9Character12stopShootingEv>
  4b87bc:	e5c45aac 	strb	r5, [r4, #2732]
  4b87c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b87c4:	e1a00004 	mov	r0, r4
  4b87c8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b87cc:	ea000195 	b	4b8e28 <_ZN6Player15grenadeReleasedEv>
