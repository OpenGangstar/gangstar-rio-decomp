/* _ZN11SceneCameraD1Ev
 * SceneCamera::~SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36360
 * Address: 0x004a6c98  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36360
 * Status: analysis listing
 */

004a6c98 <_ZN11SceneCameraD1Ev>:
  4a6c98:	e59f304c 	ldr	r3, [pc, #76]	; 4a6cec <_ZN11SceneCameraD1Ev+0x54>
  4a6c9c:	e92d4010 	push	{r4, lr}
  4a6ca0:	e59f1048 	ldr	r1, [pc, #72]	; 4a6cf0 <_ZN11SceneCameraD1Ev+0x58>
  4a6ca4:	e1a04000 	mov	r4, r0
  4a6ca8:	e59f0044 	ldr	r0, [pc, #68]	; 4a6cf4 <_ZN11SceneCameraD1Ev+0x5c>
  4a6cac:	e08f3003 	add	r3, pc, r3
  4a6cb0:	e1a02004 	mov	r2, r4
  4a6cb4:	e7930000 	ldr	r0, [r3, r0]
  4a6cb8:	e7931001 	ldr	r1, [r3, r1]
  4a6cbc:	e2800008 	add	r0, r0, #8	; 0x8
  4a6cc0:	e4820048 	str	r0, [r2], #72
  4a6cc4:	e2813f45 	add	r3, r1, #276	; 0x114
  4a6cc8:	e1a00002 	mov	r0, r2
  4a6ccc:	e2811008 	add	r1, r1, #8	; 0x8
  4a6cd0:	e5841048 	str	r1, [r4, #72]
  4a6cd4:	e5823004 	str	r3, [r2, #4]
  4a6cd8:	ebfc8f21 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a6cdc:	e1a00004 	mov	r0, r4
  4a6ce0:	eb01687e 	bl	500ee0 <_ZN6CameraD2Ev>
  4a6ce4:	e1a00004 	mov	r0, r4
  4a6ce8:	e8bd8010 	pop	{r4, pc}
  4a6cec:	009de7f8 	.word	0x009de7f8
  4a6cf0:	00000824 	.word	0x00000824
  4a6cf4:	0000292c 	.word	0x0000292c
