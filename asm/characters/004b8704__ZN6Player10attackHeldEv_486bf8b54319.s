/* _ZN6Player10attackHeldEv
 * Player::attackHeld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21896
 * Address: 0x004b8704  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 21896
 * Status: analysis listing
 */

004b8704 <_ZN6Player10attackHeldEv>:
  4b8704:	e92d4010 	push	{r4, lr}
  4b8708:	e5903000 	ldr	r3, [r0]
  4b870c:	e1a04000 	mov	r4, r0
  4b8710:	e1a0e00f 	mov	lr, pc
  4b8714:	e593f164 	ldr	pc, [r3, #356]
  4b8718:	ebfe45fe 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4b871c:	e2501000 	subs	r1, r0, #0	; 0x0
  4b8720:	1a000006 	bne	4b8740 <_ZN6Player10attackHeldEv+0x3c>
  4b8724:	e1a00004 	mov	r0, r4
  4b8728:	eb031e5d 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  4b872c:	e3500000 	cmp	r0, #0	; 0x0
  4b8730:	0a000005 	beq	4b874c <_ZN6Player10attackHeldEv+0x48>
  4b8734:	e3a03001 	mov	r3, #1	; 0x1
  4b8738:	e5c43aac 	strb	r3, [r4, #2732]
  4b873c:	e8bd8010 	pop	{r4, pc}
  4b8740:	e1a00004 	mov	r0, r4
  4b8744:	e8bd4010 	pop	{r4, lr}
  4b8748:	ea000145 	b	4b8c64 <_ZN6Player11grenadeHeldEv>
  4b874c:	e5943000 	ldr	r3, [r4]
  4b8750:	e1a00004 	mov	r0, r4
  4b8754:	e1a0e00f 	mov	lr, pc
  4b8758:	e593f164 	ldr	pc, [r3, #356]
  4b875c:	ebfe45df 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4b8760:	e3500000 	cmp	r0, #0	; 0x0
  4b8764:	0a000007 	beq	4b8788 <_ZN6Player10attackHeldEv+0x84>
  4b8768:	e5d43554 	ldrb	r3, [r4, #1364]
  4b876c:	e3530000 	cmp	r3, #0	; 0x0
  4b8770:	0affffef 	beq	4b8734 <_ZN6Player10attackHeldEv+0x30>
  4b8774:	e5943000 	ldr	r3, [r4]
  4b8778:	e1a00004 	mov	r0, r4
  4b877c:	e1a0e00f 	mov	lr, pc
  4b8780:	e593f20c 	ldr	pc, [r3, #524]
  4b8784:	eaffffea 	b	4b8734 <_ZN6Player10attackHeldEv+0x30>
  4b8788:	e1a00004 	mov	r0, r4
  4b878c:	eb030430 	bl	579854 <_ZN9Character9useWeaponEv>
  4b8790:	eaffffe7 	b	4b8734 <_ZN6Player10attackHeldEv+0x30>
