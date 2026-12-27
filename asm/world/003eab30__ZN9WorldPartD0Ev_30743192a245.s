/* _ZN9WorldPartD0Ev
 * WorldPart::~WorldPart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28223
 * Address: 0x003eab30  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28223
 * Status: analysis listing
 */

003eab30 <_ZN9WorldPartD0Ev>:
  3eab30:	e92d4010 	push	{r4, lr}
  3eab34:	e1a04000 	mov	r4, r0
  3eab38:	ebffff38 	bl	3ea820 <_ZN9WorldPartD1Ev>
  3eab3c:	e1a00004 	mov	r0, r4
  3eab40:	ebfe86c7 	bl	38c664 <_ZdlPv>
  3eab44:	e1a00004 	mov	r0, r4
  3eab48:	e8bd8010 	pop	{r4, pc}
