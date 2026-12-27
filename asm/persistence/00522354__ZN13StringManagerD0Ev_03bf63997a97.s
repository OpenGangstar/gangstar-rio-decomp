/* _ZN13StringManagerD0Ev
 * StringManager::~StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24991
 * Address: 0x00522354  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24991
 * Status: analysis listing
 */

00522354 <_ZN13StringManagerD0Ev>:
  522354:	e92d4010 	push	{r4, lr}
  522358:	e1a04000 	mov	r4, r0
  52235c:	ebffff99 	bl	5221c8 <_ZN13StringManagerD1Ev>
  522360:	e1a00004 	mov	r0, r4
  522364:	ebf9a8be 	bl	38c664 <_ZdlPv>
  522368:	e1a00004 	mov	r0, r4
  52236c:	e8bd8010 	pop	{r4, pc}
