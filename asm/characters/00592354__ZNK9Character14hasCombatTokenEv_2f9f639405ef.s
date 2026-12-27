/* _ZNK9Character14hasCombatTokenEv
 * Character::hasCombatToken() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15654
 * Address: 0x00592354  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15654
 * Status: analysis listing
 */

00592354 <_ZNK9Character14hasCombatTokenEv>:
  592354:	e92d00f0 	push	{r4, r5, r6, r7}
  592358:	e5903960 	ldr	r3, [r0, #2400]
  59235c:	e3530000 	cmp	r3, #0	; 0x0
  592360:	0a000011 	beq	5923ac <_ZNK9Character14hasCombatTokenEv+0x58>
  592364:	e593304c 	ldr	r3, [r3, #76]
  592368:	e3a04002 	mov	r4, #2	; 0x2
  59236c:	e3a05000 	mov	r5, #0	; 0x0
  592370:	e1c361d8 	ldrd	r6, [r3, #24]
  592374:	e0062004 	and	r2, r6, r4
  592378:	e0073005 	and	r3, r7, r5
  59237c:	e1921003 	orrs	r1, r2, r3
  592380:	0a000009 	beq	5923ac <_ZNK9Character14hasCombatTokenEv+0x58>
  592384:	e5903ad0 	ldr	r3, [r0, #2768]
  592388:	e3530000 	cmp	r3, #0	; 0x0
  59238c:	01a00003 	moveq	r0, r3
  592390:	0a000003 	beq	5923a4 <_ZNK9Character14hasCombatTokenEv+0x50>
  592394:	e5933abc 	ldr	r3, [r3, #2748]
  592398:	e1500003 	cmp	r0, r3
  59239c:	13a00000 	movne	r0, #0	; 0x0
  5923a0:	03a00001 	moveq	r0, #1	; 0x1
  5923a4:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5923a8:	e12fff1e 	bx	lr
  5923ac:	e3a00001 	mov	r0, #1	; 0x1
  5923b0:	eafffffb 	b	5923a4 <_ZNK9Character14hasCombatTokenEv+0x50>
