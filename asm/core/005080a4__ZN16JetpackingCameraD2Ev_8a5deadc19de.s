/* _ZN16JetpackingCameraD2Ev
 * JetpackingCamera::~JetpackingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23109
 * Address: 0x005080a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 23109
 * Status: analysis listing
 */

005080a4 <_ZN16JetpackingCameraD2Ev>:
  5080a4:	e59f3024 	ldr	r3, [pc, #36]	; 5080d0 <_ZN16JetpackingCameraD2Ev+0x2c>
  5080a8:	e59f2024 	ldr	r2, [pc, #36]	; 5080d4 <_ZN16JetpackingCameraD2Ev+0x30>
  5080ac:	e08f3003 	add	r3, pc, r3
  5080b0:	e92d4010 	push	{r4, lr}
  5080b4:	e7932002 	ldr	r2, [r3, r2]
  5080b8:	e1a04000 	mov	r4, r0
  5080bc:	e2822008 	add	r2, r2, #8	; 0x8
  5080c0:	e5802000 	str	r2, [r0]
  5080c4:	ebffe385 	bl	500ee0 <_ZN6CameraD2Ev>
  5080c8:	e1a00004 	mov	r0, r4
  5080cc:	e8bd8010 	pop	{r4, pc}
  5080d0:	0097d3f8 	.word	0x0097d3f8
  5080d4:	00001b0c 	.word	0x00001b0c
