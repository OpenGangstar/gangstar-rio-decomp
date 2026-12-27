/* _ZN12FlyingCameraD0Ev
 * FlyingCamera::~FlyingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15234
 * Address: 0x00505138  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15234
 * Status: analysis listing
 */

00505138 <_ZN12FlyingCameraD0Ev>:
  505138:	e92d4010 	push	{r4, lr}
  50513c:	e1a04000 	mov	r4, r0
  505140:	ebffffef 	bl	505104 <_ZN12FlyingCameraD1Ev>
  505144:	e1a00004 	mov	r0, r4
  505148:	ebfa1d45 	bl	38c664 <_ZdlPv>
  50514c:	e1a00004 	mov	r0, r4
  505150:	e8bd8010 	pop	{r4, pc}
