/* _ZN6Player14LoadReputationEi
 * Player::LoadReputation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18106
 * Address: 0x004b79f8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18106
 * Status: analysis listing
 */

004b79f8 <_ZN6Player14LoadReputationEi>:
  4b79f8:	e92d4070 	push	{r4, r5, r6, lr}
  4b79fc:	e1a04000 	mov	r4, r0
  4b7a00:	e1a05001 	mov	r5, r1
  4b7a04:	ebfff672 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b7a08:	e1a00004 	mov	r0, r4
  4b7a0c:	e5845c18 	str	r5, [r4, #3096]
  4b7a10:	ebfff64c 	bl	4b5348 <_ZN6Player6encodeEv>
  4b7a14:	e594367c 	ldr	r3, [r4, #1660]
  4b7a18:	e3530000 	cmp	r3, #0	; 0x0
  4b7a1c:	d8bd8070 	pople	{r4, r5, r6, pc}
  4b7a20:	ebfea51d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b7a24:	e1a01005 	mov	r1, r5
  4b7a28:	ebfead5f 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b7a2c:	e3a02001 	mov	r2, #1	; 0x1
  4b7a30:	e1a01000 	mov	r1, r0
  4b7a34:	e1a00004 	mov	r0, r4
  4b7a38:	ebffffbb 	bl	4b792c <_ZN6Player8setLevelEib>
  4b7a3c:	e594367c 	ldr	r3, [r4, #1660]
  4b7a40:	e3a02000 	mov	r2, #0	; 0x0
  4b7a44:	e1a00004 	mov	r0, r4
  4b7a48:	e5c42bb0 	strb	r2, [r4, #2992]
  4b7a4c:	e5843680 	str	r3, [r4, #1664]
  4b7a50:	eb000001 	bl	4b7a5c <_ZN6Player19getNewLevelProgressEv>
  4b7a54:	e5840d08 	str	r0, [r4, #3336]
  4b7a58:	e8bd8070 	pop	{r4, r5, r6, pc}
