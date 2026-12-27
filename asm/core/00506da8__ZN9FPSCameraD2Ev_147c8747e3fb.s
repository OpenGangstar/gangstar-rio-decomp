/* _ZN9FPSCameraD2Ev
 * FPSCamera::~FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33490
 * Address: 0x00506da8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33490
 * Status: analysis listing
 */

00506da8 <_ZN9FPSCameraD2Ev>:
  506da8:	e59f3024 	ldr	r3, [pc, #36]	; 506dd4 <_ZN9FPSCameraD2Ev+0x2c>
  506dac:	e59f2024 	ldr	r2, [pc, #36]	; 506dd8 <_ZN9FPSCameraD2Ev+0x30>
  506db0:	e08f3003 	add	r3, pc, r3
  506db4:	e92d4010 	push	{r4, lr}
  506db8:	e7932002 	ldr	r2, [r3, r2]
  506dbc:	e1a04000 	mov	r4, r0
  506dc0:	e2822008 	add	r2, r2, #8	; 0x8
  506dc4:	e5802000 	str	r2, [r0]
  506dc8:	ebffe844 	bl	500ee0 <_ZN6CameraD2Ev>
  506dcc:	e1a00004 	mov	r0, r4
  506dd0:	e8bd8010 	pop	{r4, pc}
  506dd4:	0097e6f4 	.word	0x0097e6f4
  506dd8:	00003fa8 	.word	0x00003fa8
