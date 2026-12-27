/* _ZN12ExplosiveCarD0Ev
 * ExplosiveCar::~ExplosiveCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7156
 * Address: 0x0051aaec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7156
 * Status: analysis listing
 */

0051aaec <_ZN12ExplosiveCarD0Ev>:
  51aaec:	e92d4010 	push	{r4, lr}
  51aaf0:	e1a04000 	mov	r4, r0
  51aaf4:	ebffffc1 	bl	51aa00 <_ZN12ExplosiveCarD1Ev>
  51aaf8:	e1a00004 	mov	r0, r4
  51aafc:	ebf9c6d8 	bl	38c664 <_ZdlPv>
  51ab00:	e1a00004 	mov	r0, r4
  51ab04:	e8bd8010 	pop	{r4, pc}
