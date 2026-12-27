/* _ZN6Player21getPrevConsumableTypeEi
 * Player::getPrevConsumableType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5519
 * Address: 0x004b93e0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5519
 * Status: analysis listing
 */

004b93e0 <_ZN6Player21getPrevConsumableTypeEi>:
  4b93e0:	e3710001 	cmn	r1, #1	; 0x1
  4b93e4:	05901b64 	ldreq	r1, [r0, #2916]
  4b93e8:	e3510000 	cmp	r1, #0	; 0x0
  4b93ec:	d3a00003 	movle	r0, #3	; 0x3
  4b93f0:	c2410001 	subgt	r0, r1, #1	; 0x1
  4b93f4:	e12fff1e 	bx	lr
