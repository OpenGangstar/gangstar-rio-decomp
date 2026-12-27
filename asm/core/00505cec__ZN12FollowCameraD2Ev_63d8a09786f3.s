/* _ZN12FollowCameraD2Ev
 * FollowCamera::~FollowCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32541
 * Address: 0x00505cec  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 32541
 * Status: analysis listing
 */

00505cec <_ZN12FollowCameraD2Ev>:
  505cec:	e59f3024 	ldr	r3, [pc, #36]	; 505d18 <_ZN12FollowCameraD2Ev+0x2c>
  505cf0:	e59f2024 	ldr	r2, [pc, #36]	; 505d1c <_ZN12FollowCameraD2Ev+0x30>
  505cf4:	e08f3003 	add	r3, pc, r3
  505cf8:	e92d4010 	push	{r4, lr}
  505cfc:	e7932002 	ldr	r2, [r3, r2]
  505d00:	e1a04000 	mov	r4, r0
  505d04:	e2822008 	add	r2, r2, #8	; 0x8
  505d08:	e5802000 	str	r2, [r0]
  505d0c:	ebffec73 	bl	500ee0 <_ZN6CameraD2Ev>
  505d10:	e1a00004 	mov	r0, r4
  505d14:	e8bd8010 	pop	{r4, pc}
  505d18:	0097f7b0 	.word	0x0097f7b0
  505d1c:	00001348 	.word	0x00001348
