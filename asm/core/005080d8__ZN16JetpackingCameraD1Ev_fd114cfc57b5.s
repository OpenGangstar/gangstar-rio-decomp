/* _ZN16JetpackingCameraD1Ev
 * JetpackingCamera::~JetpackingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30099
 * Address: 0x005080d8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 30099
 * Status: analysis listing
 */

005080d8 <_ZN16JetpackingCameraD1Ev>:
  5080d8:	e59f3024 	ldr	r3, [pc, #36]	; 508104 <_ZN16JetpackingCameraD1Ev+0x2c>
  5080dc:	e59f2024 	ldr	r2, [pc, #36]	; 508108 <_ZN16JetpackingCameraD1Ev+0x30>
  5080e0:	e08f3003 	add	r3, pc, r3
  5080e4:	e92d4010 	push	{r4, lr}
  5080e8:	e7932002 	ldr	r2, [r3, r2]
  5080ec:	e1a04000 	mov	r4, r0
  5080f0:	e2822008 	add	r2, r2, #8	; 0x8
  5080f4:	e5802000 	str	r2, [r0]
  5080f8:	ebffe378 	bl	500ee0 <_ZN6CameraD2Ev>
  5080fc:	e1a00004 	mov	r0, r4
  508100:	e8bd8010 	pop	{r4, pc}
  508104:	0097d3c4 	.word	0x0097d3c4
  508108:	00001b0c 	.word	0x00001b0c
