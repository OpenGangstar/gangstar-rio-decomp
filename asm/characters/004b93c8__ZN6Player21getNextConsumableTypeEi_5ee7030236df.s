/* _ZN6Player21getNextConsumableTypeEi
 * Player::getNextConsumableType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29138
 * Address: 0x004b93c8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 29138
 * Status: analysis listing
 */

004b93c8 <_ZN6Player21getNextConsumableTypeEi>:
  4b93c8:	e3710001 	cmn	r1, #1	; 0x1
  4b93cc:	05901b64 	ldreq	r1, [r0, #2916]
  4b93d0:	e3510002 	cmp	r1, #2	; 0x2
  4b93d4:	c3a00000 	movgt	r0, #0	; 0x0
  4b93d8:	d2810001 	addle	r0, r1, #1	; 0x1
  4b93dc:	e12fff1e 	bx	lr
