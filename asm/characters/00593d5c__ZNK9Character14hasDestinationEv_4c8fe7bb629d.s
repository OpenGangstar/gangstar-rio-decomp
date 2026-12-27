/* _ZNK9Character14hasDestinationEv
 * Character::hasDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4896
 * Address: 0x00593d5c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4896
 * Status: analysis listing
 */

00593d5c <_ZNK9Character14hasDestinationEv>:
  593d5c:	e92d4010 	push	{r4, lr}
  593d60:	e5d03af4 	ldrb	r3, [r0, #2804]
  593d64:	e1a04000 	mov	r4, r0
  593d68:	e3530000 	cmp	r3, #0	; 0x0
  593d6c:	01a00003 	moveq	r0, r3
  593d70:	08bd8010 	popeq	{r4, pc}
  593d74:	ebf8df28 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  593d78:	e3500000 	cmp	r0, #0	; 0x0
  593d7c:	13a00001 	movne	r0, #1	; 0x1
  593d80:	05d40af5 	ldrbeq	r0, [r4, #2805]
  593d84:	02200001 	eoreq	r0, r0, #1	; 0x1
  593d88:	e8bd8010 	pop	{r4, pc}
