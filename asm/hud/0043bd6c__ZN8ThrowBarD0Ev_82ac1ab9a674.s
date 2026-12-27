/* _ZN8ThrowBarD0Ev
 * ThrowBar::~ThrowBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18780
 * Address: 0x0043bd6c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18780
 * Status: analysis listing
 */

0043bd6c <_ZN8ThrowBarD0Ev>:
  43bd6c:	e92d4010 	push	{r4, lr}
  43bd70:	e1a04000 	mov	r4, r0
  43bd74:	ebffffea 	bl	43bd24 <_ZN8ThrowBarD1Ev>
  43bd78:	e1a00004 	mov	r0, r4
  43bd7c:	ebfd4238 	bl	38c664 <_ZdlPv>
  43bd80:	e1a00004 	mov	r0, r4
  43bd84:	e8bd8010 	pop	{r4, pc}
