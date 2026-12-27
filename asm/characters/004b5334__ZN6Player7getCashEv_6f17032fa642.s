/* _ZN6Player7getCashEv
 * Player::getCash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27540
 * Address: 0x004b5334  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 27540
 * Status: analysis listing
 */

004b5334 <_ZN6Player7getCashEv>:
  4b5334:	e92d4010 	push	{r4, lr}
  4b5338:	e1a04000 	mov	r4, r0
  4b533c:	eb000024 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b5340:	e5940c10 	ldr	r0, [r4, #3088]
  4b5344:	e8bd8010 	pop	{r4, pc}
