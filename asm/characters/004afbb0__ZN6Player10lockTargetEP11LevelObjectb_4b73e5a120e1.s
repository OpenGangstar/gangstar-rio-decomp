/* _ZN6Player10lockTargetEP11LevelObjectb
 * Player::lockTarget(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35083
 * Address: 0x004afbb0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35083
 * Status: analysis listing
 */

004afbb0 <_ZN6Player10lockTargetEP11LevelObjectb>:
  4afbb0:	e92d4070 	push	{r4, r5, r6, lr}
  4afbb4:	e3520000 	cmp	r2, #0	; 0x0
  4afbb8:	e1a04000 	mov	r4, r0
  4afbbc:	03a03001 	moveq	r3, #1	; 0x1
  4afbc0:	e1a05001 	mov	r5, r1
  4afbc4:	e5841960 	str	r1, [r4, #2400]
  4afbc8:	05c039b3 	strbeq	r3, [r0, #2483]
  4afbcc:	1a000004 	bne	4afbe4 <_ZN6Player10lockTargetEP11LevelObjectb+0x34>
  4afbd0:	ebffd4c2 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4afbd4:	e1a01005 	mov	r1, r5
  4afbd8:	e5d429b4 	ldrb	r2, [r4, #2484]
  4afbdc:	e8bd4070 	pop	{r4, r5, r6, lr}
  4afbe0:	eaffd8b0 	b	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4afbe4:	e5913000 	ldr	r3, [r1]
  4afbe8:	e1a00001 	mov	r0, r1
  4afbec:	e1a02004 	mov	r2, r4
  4afbf0:	e3a01001 	mov	r1, #1	; 0x1
  4afbf4:	e1a0e00f 	mov	lr, pc
  4afbf8:	e593f0b4 	ldr	pc, [r3, #180]
  4afbfc:	e3a03001 	mov	r3, #1	; 0x1
  4afc00:	e5c439b4 	strb	r3, [r4, #2484]
  4afc04:	e3a03000 	mov	r3, #0	; 0x0
  4afc08:	e5c439b3 	strb	r3, [r4, #2483]
  4afc0c:	eaffffef 	b	4afbd0 <_ZN6Player10lockTargetEP11LevelObjectb+0x20>
