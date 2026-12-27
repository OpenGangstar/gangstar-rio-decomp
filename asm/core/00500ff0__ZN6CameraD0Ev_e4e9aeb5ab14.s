/* _ZN6CameraD0Ev
 * Camera::~Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19678
 * Address: 0x00500ff0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 19678
 * Status: analysis listing
 */

00500ff0 <_ZN6CameraD0Ev>:
  500ff0:	e92d4010 	push	{r4, lr}
  500ff4:	e1a04000 	mov	r4, r0
  500ff8:	ebffffda 	bl	500f68 <_ZN6CameraD1Ev>
  500ffc:	e1a00004 	mov	r0, r4
  501000:	ebfa2d97 	bl	38c664 <_ZdlPv>
  501004:	e1a00004 	mov	r0, r4
  501008:	e8bd8010 	pop	{r4, pc}
