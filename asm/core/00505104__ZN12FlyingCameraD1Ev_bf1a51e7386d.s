/* _ZN12FlyingCameraD1Ev
 * FlyingCamera::~FlyingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24485
 * Address: 0x00505104  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24485
 * Status: analysis listing
 */

00505104 <_ZN12FlyingCameraD1Ev>:
  505104:	e59f3024 	ldr	r3, [pc, #36]	; 505130 <_ZN12FlyingCameraD1Ev+0x2c>
  505108:	e59f2024 	ldr	r2, [pc, #36]	; 505134 <_ZN12FlyingCameraD1Ev+0x30>
  50510c:	e08f3003 	add	r3, pc, r3
  505110:	e92d4010 	push	{r4, lr}
  505114:	e7932002 	ldr	r2, [r3, r2]
  505118:	e1a04000 	mov	r4, r0
  50511c:	e2822008 	add	r2, r2, #8	; 0x8
  505120:	e5802000 	str	r2, [r0]
  505124:	ebffef6d 	bl	500ee0 <_ZN6CameraD2Ev>
  505128:	e1a00004 	mov	r0, r4
  50512c:	e8bd8010 	pop	{r4, pc}
  505130:	00980398 	.word	0x00980398
  505134:	00004918 	.word	0x00004918
