/* _ZN9FPSCameraD1Ev
 * FPSCamera::~FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4135
 * Address: 0x00506ddc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4135
 * Status: analysis listing
 */

00506ddc <_ZN9FPSCameraD1Ev>:
  506ddc:	e59f3024 	ldr	r3, [pc, #36]	; 506e08 <_ZN9FPSCameraD1Ev+0x2c>
  506de0:	e59f2024 	ldr	r2, [pc, #36]	; 506e0c <_ZN9FPSCameraD1Ev+0x30>
  506de4:	e08f3003 	add	r3, pc, r3
  506de8:	e92d4010 	push	{r4, lr}
  506dec:	e7932002 	ldr	r2, [r3, r2]
  506df0:	e1a04000 	mov	r4, r0
  506df4:	e2822008 	add	r2, r2, #8	; 0x8
  506df8:	e5802000 	str	r2, [r0]
  506dfc:	ebffe837 	bl	500ee0 <_ZN6CameraD2Ev>
  506e00:	e1a00004 	mov	r0, r4
  506e04:	e8bd8010 	pop	{r4, pc}
  506e08:	0097e6c0 	.word	0x0097e6c0
  506e0c:	00003fa8 	.word	0x00003fa8
