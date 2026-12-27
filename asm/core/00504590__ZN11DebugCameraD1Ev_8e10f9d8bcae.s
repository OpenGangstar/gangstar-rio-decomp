/* _ZN11DebugCameraD1Ev
 * DebugCamera::~DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33115
 * Address: 0x00504590  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33115
 * Status: analysis listing
 */

00504590 <_ZN11DebugCameraD1Ev>:
  504590:	e59f3024 	ldr	r3, [pc, #36]	; 5045bc <_ZN11DebugCameraD1Ev+0x2c>
  504594:	e59f2024 	ldr	r2, [pc, #36]	; 5045c0 <_ZN11DebugCameraD1Ev+0x30>
  504598:	e08f3003 	add	r3, pc, r3
  50459c:	e92d4010 	push	{r4, lr}
  5045a0:	e7932002 	ldr	r2, [r3, r2]
  5045a4:	e1a04000 	mov	r4, r0
  5045a8:	e2822008 	add	r2, r2, #8	; 0x8
  5045ac:	e5802000 	str	r2, [r0]
  5045b0:	ebfff24a 	bl	500ee0 <_ZN6CameraD2Ev>
  5045b4:	e1a00004 	mov	r0, r4
  5045b8:	e8bd8010 	pop	{r4, pc}
  5045bc:	00980f0c 	.word	0x00980f0c
  5045c0:	00000ce0 	.word	0x00000ce0
