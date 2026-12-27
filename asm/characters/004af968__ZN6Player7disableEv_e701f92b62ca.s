/* _ZN6Player7disableEv
 * Player::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16004
 * Address: 0x004af968  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 16004
 * Status: analysis listing
 */

004af968 <_ZN6Player7disableEv>:
  4af968:	e92d4010 	push	{r4, lr}
  4af96c:	e1a04000 	mov	r4, r0
  4af970:	ebfc721f 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4af974:	e3500000 	cmp	r0, #0	; 0x0
  4af978:	08bd8010 	popeq	{r4, pc}
  4af97c:	e59f3054 	ldr	r3, [pc, #84]	; 4af9d8 <_ZN6Player7disableEv+0x70>
  4af980:	e79f3003 	ldr	r3, [pc, r3]
  4af984:	e5933000 	ldr	r3, [r3]
  4af988:	e1540003 	cmp	r4, r3
  4af98c:	08bd8010 	popeq	{r4, pc}
  4af990:	e5943000 	ldr	r3, [r4]
  4af994:	e1a00004 	mov	r0, r4
  4af998:	e1a0e00f 	mov	lr, pc
  4af99c:	e593f140 	ldr	pc, [r3, #320]
  4af9a0:	e3500000 	cmp	r0, #0	; 0x0
  4af9a4:	0a000003 	beq	4af9b8 <_ZN6Player7disableEv+0x50>
  4af9a8:	e5943000 	ldr	r3, [r4]
  4af9ac:	e1a00004 	mov	r0, r4
  4af9b0:	e1a0e00f 	mov	lr, pc
  4af9b4:	e593f1e0 	ldr	pc, [r3, #480]
  4af9b8:	e1a00004 	mov	r0, r4
  4af9bc:	e5943000 	ldr	r3, [r4]
  4af9c0:	e3a01000 	mov	r1, #0	; 0x0
  4af9c4:	e1a0e00f 	mov	lr, pc
  4af9c8:	e593f0dc 	ldr	pc, [r3, #220]
  4af9cc:	e1a00004 	mov	r0, r4
  4af9d0:	e8bd4010 	pop	{r4, lr}
  4af9d4:	ea03055b 	b	570f48 <_ZN9Character7disableEv>
  4af9d8:	009d926c 	.word	0x009d926c
