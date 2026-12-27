/* _ZN9HealthBarD0Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8275
 * Address: 0x00431b9c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8275
 * Status: analysis listing
 */

00431b9c <_ZN9HealthBarD0Ev>:
  431b9c:	e92d4010 	push	{r4, lr}
  431ba0:	e1a04000 	mov	r4, r0
  431ba4:	ebffffea 	bl	431b54 <_ZN9HealthBarD1Ev>
  431ba8:	e1a00004 	mov	r0, r4
  431bac:	ebfd6aac 	bl	38c664 <_ZdlPv>
  431bb0:	e1a00004 	mov	r0, r4
  431bb4:	e8bd8010 	pop	{r4, pc}
