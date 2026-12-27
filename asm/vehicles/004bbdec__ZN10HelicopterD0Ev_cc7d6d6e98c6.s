/* _ZN10HelicopterD0Ev
 * Helicopter::~Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1880
 * Address: 0x004bbdec  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 1880
 * Status: analysis listing
 */

004bbdec <_ZN10HelicopterD0Ev>:
  4bbdec:	e92d4010 	push	{r4, lr}
  4bbdf0:	e1a04000 	mov	r4, r0
  4bbdf4:	ebffffc9 	bl	4bbd20 <_ZN10HelicopterD1Ev>
  4bbdf8:	e1a00004 	mov	r0, r4
  4bbdfc:	ebfb4218 	bl	38c664 <_ZdlPv>
  4bbe00:	e1a00004 	mov	r0, r4
  4bbe04:	e8bd8010 	pop	{r4, pc}
