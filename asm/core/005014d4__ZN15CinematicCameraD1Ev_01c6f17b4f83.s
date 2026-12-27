/* _ZN15CinematicCameraD1Ev
 * CinematicCamera::~CinematicCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16466
 * Address: 0x005014d4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16466
 * Status: analysis listing
 */

005014d4 <_ZN15CinematicCameraD1Ev>:
  5014d4:	e59f304c 	ldr	r3, [pc, #76]	; 501528 <_ZN15CinematicCameraD1Ev+0x54>
  5014d8:	e92d4010 	push	{r4, lr}
  5014dc:	e59f1048 	ldr	r1, [pc, #72]	; 50152c <_ZN15CinematicCameraD1Ev+0x58>
  5014e0:	e1a04000 	mov	r4, r0
  5014e4:	e59f0044 	ldr	r0, [pc, #68]	; 501530 <_ZN15CinematicCameraD1Ev+0x5c>
  5014e8:	e08f3003 	add	r3, pc, r3
  5014ec:	e1a02004 	mov	r2, r4
  5014f0:	e7930000 	ldr	r0, [r3, r0]
  5014f4:	e7931001 	ldr	r1, [r3, r1]
  5014f8:	e2800008 	add	r0, r0, #8	; 0x8
  5014fc:	e4820048 	str	r0, [r2], #72
  501500:	e2813f45 	add	r3, r1, #276	; 0x114
  501504:	e1a00002 	mov	r0, r2
  501508:	e2811008 	add	r1, r1, #8	; 0x8
  50150c:	e5841048 	str	r1, [r4, #72]
  501510:	e5823004 	str	r3, [r2, #4]
  501514:	ebfb2512 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  501518:	e1a00004 	mov	r0, r4
  50151c:	ebfffe6f 	bl	500ee0 <_ZN6CameraD2Ev>
  501520:	e1a00004 	mov	r0, r4
  501524:	e8bd8010 	pop	{r4, pc}
  501528:	00983fbc 	.word	0x00983fbc
  50152c:	00000824 	.word	0x00000824
  501530:	00002a78 	.word	0x00002a78
