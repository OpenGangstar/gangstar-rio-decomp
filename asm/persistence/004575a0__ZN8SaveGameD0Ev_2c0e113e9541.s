/* _ZN8SaveGameD0Ev
 * SaveGame::~SaveGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5070
 * Address: 0x004575a0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5070
 * Status: analysis listing
 */

004575a0 <_ZN8SaveGameD0Ev>:
  4575a0:	e92d4010 	push	{r4, lr}
  4575a4:	e1a04000 	mov	r4, r0
  4575a8:	ebffffef 	bl	45756c <_ZN8SaveGameD1Ev>
  4575ac:	e1a00004 	mov	r0, r4
  4575b0:	ebfcd42b 	bl	38c664 <_ZdlPv>
  4575b4:	e1a00004 	mov	r0, r4
  4575b8:	e8bd8010 	pop	{r4, pc}
