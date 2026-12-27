/* _ZN9CharacterD0Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18597
 * Address: 0x00560558  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 18597
 * Status: analysis listing
 */

00560558 <_ZN9CharacterD0Ev>:
  560558:	e92d4010 	push	{r4, lr}
  56055c:	e1a04000 	mov	r4, r0
  560560:	ebffff8c 	bl	560398 <_ZN9CharacterD1Ev>
  560564:	e1a00004 	mov	r0, r4
  560568:	ebf8b03d 	bl	38c664 <_ZdlPv>
  56056c:	e1a00004 	mov	r0, r4
  560570:	e8bd8010 	pop	{r4, pc}
