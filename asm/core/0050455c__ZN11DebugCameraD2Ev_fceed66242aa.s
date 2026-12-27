/* _ZN11DebugCameraD2Ev
 * DebugCamera::~DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33570
 * Address: 0x0050455c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33570
 * Status: analysis listing
 */

0050455c <_ZN11DebugCameraD2Ev>:
  50455c:	e59f3024 	ldr	r3, [pc, #36]	; 504588 <_ZN11DebugCameraD2Ev+0x2c>
  504560:	e59f2024 	ldr	r2, [pc, #36]	; 50458c <_ZN11DebugCameraD2Ev+0x30>
  504564:	e08f3003 	add	r3, pc, r3
  504568:	e92d4010 	push	{r4, lr}
  50456c:	e7932002 	ldr	r2, [r3, r2]
  504570:	e1a04000 	mov	r4, r0
  504574:	e2822008 	add	r2, r2, #8	; 0x8
  504578:	e5802000 	str	r2, [r0]
  50457c:	ebfff257 	bl	500ee0 <_ZN6CameraD2Ev>
  504580:	e1a00004 	mov	r0, r4
  504584:	e8bd8010 	pop	{r4, pc}
  504588:	00980f40 	.word	0x00980f40
  50458c:	00000ce0 	.word	0x00000ce0
