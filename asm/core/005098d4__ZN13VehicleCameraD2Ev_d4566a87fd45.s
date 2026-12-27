/* _ZN13VehicleCameraD2Ev
 * VehicleCamera::~VehicleCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3582
 * Address: 0x005098d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3582
 * Status: analysis listing
 */

005098d4 <_ZN13VehicleCameraD2Ev>:
  5098d4:	e59f3024 	ldr	r3, [pc, #36]	; 509900 <_ZN13VehicleCameraD2Ev+0x2c>
  5098d8:	e59f2024 	ldr	r2, [pc, #36]	; 509904 <_ZN13VehicleCameraD2Ev+0x30>
  5098dc:	e08f3003 	add	r3, pc, r3
  5098e0:	e92d4010 	push	{r4, lr}
  5098e4:	e7932002 	ldr	r2, [r3, r2]
  5098e8:	e1a04000 	mov	r4, r0
  5098ec:	e2822008 	add	r2, r2, #8	; 0x8
  5098f0:	e5802000 	str	r2, [r0]
  5098f4:	ebffdd79 	bl	500ee0 <_ZN6CameraD2Ev>
  5098f8:	e1a00004 	mov	r0, r4
  5098fc:	e8bd8010 	pop	{r4, pc}
  509900:	0097bbc8 	.word	0x0097bbc8
  509904:	00002084 	.word	0x00002084
