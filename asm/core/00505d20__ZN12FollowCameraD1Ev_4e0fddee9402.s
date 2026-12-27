/* _ZN12FollowCameraD1Ev
 * FollowCamera::~FollowCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 310
 * Address: 0x00505d20  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 310
 * Status: analysis listing
 */

00505d20 <_ZN12FollowCameraD1Ev>:
  505d20:	e59f3024 	ldr	r3, [pc, #36]	; 505d4c <_ZN12FollowCameraD1Ev+0x2c>
  505d24:	e59f2024 	ldr	r2, [pc, #36]	; 505d50 <_ZN12FollowCameraD1Ev+0x30>
  505d28:	e08f3003 	add	r3, pc, r3
  505d2c:	e92d4010 	push	{r4, lr}
  505d30:	e7932002 	ldr	r2, [r3, r2]
  505d34:	e1a04000 	mov	r4, r0
  505d38:	e2822008 	add	r2, r2, #8	; 0x8
  505d3c:	e5802000 	str	r2, [r0]
  505d40:	ebffec66 	bl	500ee0 <_ZN6CameraD2Ev>
  505d44:	e1a00004 	mov	r0, r4
  505d48:	e8bd8010 	pop	{r4, pc}
  505d4c:	0097f77c 	.word	0x0097f77c
  505d50:	00001348 	.word	0x00001348
