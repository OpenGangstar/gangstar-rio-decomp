/* _ZN9Character17getCurrentStaminaEv
 * Character::getCurrentStamina()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11422
 * Address: 0x0058052c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11422
 * Status: analysis listing
 */

0058052c <_ZN9Character17getCurrentStaminaEv>:
  58052c:	e1a03000 	mov	r3, r0
  580530:	e2800e5d 	add	r0, r0, #1488	; 0x5d0
  580534:	e5d3197e 	ldrb	r1, [r3, #2430]
  580538:	eaffffff 	b	58053c <_ZN9Character16SprintManagement17getCurrentStaminaEb>
