/* _ZN13VehicleCameraD1Ev
 * VehicleCamera::~VehicleCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 698
 * Address: 0x00509908  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 698
 * Status: analysis listing
 */

00509908 <_ZN13VehicleCameraD1Ev>:
  509908:	e59f3024 	ldr	r3, [pc, #36]	; 509934 <_ZN13VehicleCameraD1Ev+0x2c>
  50990c:	e59f2024 	ldr	r2, [pc, #36]	; 509938 <_ZN13VehicleCameraD1Ev+0x30>
  509910:	e08f3003 	add	r3, pc, r3
  509914:	e92d4010 	push	{r4, lr}
  509918:	e7932002 	ldr	r2, [r3, r2]
  50991c:	e1a04000 	mov	r4, r0
  509920:	e2822008 	add	r2, r2, #8	; 0x8
  509924:	e5802000 	str	r2, [r0]
  509928:	ebffdd6c 	bl	500ee0 <_ZN6CameraD2Ev>
  50992c:	e1a00004 	mov	r0, r4
  509930:	e8bd8010 	pop	{r4, pc}
  509934:	0097bb94 	.word	0x0097bb94
  509938:	00002084 	.word	0x00002084
