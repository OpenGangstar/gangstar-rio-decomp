/* _ZN12FlyingCameraD2Ev
 * FlyingCamera::~FlyingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9705
 * Address: 0x005050d0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9705
 * Status: analysis listing
 */

005050d0 <_ZN12FlyingCameraD2Ev>:
  5050d0:	e59f3024 	ldr	r3, [pc, #36]	; 5050fc <_ZN12FlyingCameraD2Ev+0x2c>
  5050d4:	e59f2024 	ldr	r2, [pc, #36]	; 505100 <_ZN12FlyingCameraD2Ev+0x30>
  5050d8:	e08f3003 	add	r3, pc, r3
  5050dc:	e92d4010 	push	{r4, lr}
  5050e0:	e7932002 	ldr	r2, [r3, r2]
  5050e4:	e1a04000 	mov	r4, r0
  5050e8:	e2822008 	add	r2, r2, #8	; 0x8
  5050ec:	e5802000 	str	r2, [r0]
  5050f0:	ebffef7a 	bl	500ee0 <_ZN6CameraD2Ev>
  5050f4:	e1a00004 	mov	r0, r4
  5050f8:	e8bd8010 	pop	{r4, pc}
  5050fc:	009803cc 	.word	0x009803cc
  505100:	00004918 	.word	0x00004918
