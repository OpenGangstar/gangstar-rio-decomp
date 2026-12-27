/* _ZN6PlayerD0Ev
 * Player::~Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31297
 * Address: 0x004a4988  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 31297
 * Status: analysis listing
 */

004a4988 <_ZN6PlayerD0Ev>:
  4a4988:	e92d4010 	push	{r4, lr}
  4a498c:	e1a04000 	mov	r4, r0
  4a4990:	ebffffb9 	bl	4a487c <_ZN6PlayerD1Ev>
  4a4994:	e1a00004 	mov	r0, r4
  4a4998:	ebfb9f31 	bl	38c664 <_ZdlPv>
  4a499c:	e1a00004 	mov	r0, r4
  4a49a0:	e8bd8010 	pop	{r4, pc}
