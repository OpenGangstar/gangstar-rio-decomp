/* _ZN11SceneCameraD0Ev
 * SceneCamera::~SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12144
 * Address: 0x004a6d00  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12144
 * Status: analysis listing
 */

004a6d00 <_ZN11SceneCameraD0Ev>:
  4a6d00:	e59f3054 	ldr	r3, [pc, #84]	; 4a6d5c <_ZN11SceneCameraD0Ev+0x5c>
  4a6d04:	e92d4010 	push	{r4, lr}
  4a6d08:	e59f1050 	ldr	r1, [pc, #80]	; 4a6d60 <_ZN11SceneCameraD0Ev+0x60>
  4a6d0c:	e1a04000 	mov	r4, r0
  4a6d10:	e59f004c 	ldr	r0, [pc, #76]	; 4a6d64 <_ZN11SceneCameraD0Ev+0x64>
  4a6d14:	e08f3003 	add	r3, pc, r3
  4a6d18:	e1a02004 	mov	r2, r4
  4a6d1c:	e7930000 	ldr	r0, [r3, r0]
  4a6d20:	e7931001 	ldr	r1, [r3, r1]
  4a6d24:	e2800008 	add	r0, r0, #8	; 0x8
  4a6d28:	e4820048 	str	r0, [r2], #72
  4a6d2c:	e2813f45 	add	r3, r1, #276	; 0x114
  4a6d30:	e1a00002 	mov	r0, r2
  4a6d34:	e2811008 	add	r1, r1, #8	; 0x8
  4a6d38:	e5841048 	str	r1, [r4, #72]
  4a6d3c:	e5823004 	str	r3, [r2, #4]
  4a6d40:	ebfc8f07 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a6d44:	e1a00004 	mov	r0, r4
  4a6d48:	eb016864 	bl	500ee0 <_ZN6CameraD2Ev>
  4a6d4c:	e1a00004 	mov	r0, r4
  4a6d50:	ebfb9643 	bl	38c664 <_ZdlPv>
  4a6d54:	e1a00004 	mov	r0, r4
  4a6d58:	e8bd8010 	pop	{r4, pc}
  4a6d5c:	009de790 	.word	0x009de790
  4a6d60:	00000824 	.word	0x00000824
  4a6d64:	0000292c 	.word	0x0000292c
