/* _ZN6Player13getReputationEv
 * Player::getReputation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30593
 * Address: 0x004b76cc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30593
 * Status: analysis listing
 */

004b76cc <_ZN6Player13getReputationEv>:
  4b76cc:	e92d4010 	push	{r4, lr}
  4b76d0:	e1a04000 	mov	r4, r0
  4b76d4:	ebfff73e 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b76d8:	e5940c18 	ldr	r0, [r4, #3096]
  4b76dc:	e8bd8010 	pop	{r4, pc}
