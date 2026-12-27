/* _ZN6Player16clearDestinationEv
 * Player::clearDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28303
 * Address: 0x004b5d58  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28303
 * Status: analysis listing
 */

004b5d58 <_ZN6Player16clearDestinationEv>:
  4b5d58:	e92d4030 	push	{r4, r5, lr}
  4b5d5c:	e3a04000 	mov	r4, #0	; 0x0
  4b5d60:	e24dd014 	sub	sp, sp, #20	; 0x14
  4b5d64:	e1a05000 	mov	r5, r0
  4b5d68:	e1a02004 	mov	r2, r4
  4b5d6c:	e1a03004 	mov	r3, r4
  4b5d70:	e1a01004 	mov	r1, r4
  4b5d74:	e58d4000 	str	r4, [sp]
  4b5d78:	e58d4004 	str	r4, [sp, #4]
  4b5d7c:	e58d4008 	str	r4, [sp, #8]
  4b5d80:	eb02cee7 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  4b5d84:	e1a00005 	mov	r0, r5
  4b5d88:	e1a01004 	mov	r1, r4
  4b5d8c:	eb02ff2f 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  4b5d90:	e1a00005 	mov	r0, r5
  4b5d94:	e1a01004 	mov	r1, r4
  4b5d98:	e28dd014 	add	sp, sp, #20	; 0x14
  4b5d9c:	e8bd4030 	pop	{r4, r5, lr}
  4b5da0:	ea0377f9 	b	593d8c <_ZN9Character14hasDestinationEb>
