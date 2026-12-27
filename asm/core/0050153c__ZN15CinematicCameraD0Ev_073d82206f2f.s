/* _ZN15CinematicCameraD0Ev
 * CinematicCamera::~CinematicCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19711
 * Address: 0x0050153c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19711
 * Status: analysis listing
 */

0050153c <_ZN15CinematicCameraD0Ev>:
  50153c:	e59f3054 	ldr	r3, [pc, #84]	; 501598 <_ZN15CinematicCameraD0Ev+0x5c>
  501540:	e92d4010 	push	{r4, lr}
  501544:	e59f1050 	ldr	r1, [pc, #80]	; 50159c <_ZN15CinematicCameraD0Ev+0x60>
  501548:	e1a04000 	mov	r4, r0
  50154c:	e59f004c 	ldr	r0, [pc, #76]	; 5015a0 <_ZN15CinematicCameraD0Ev+0x64>
  501550:	e08f3003 	add	r3, pc, r3
  501554:	e1a02004 	mov	r2, r4
  501558:	e7930000 	ldr	r0, [r3, r0]
  50155c:	e7931001 	ldr	r1, [r3, r1]
  501560:	e2800008 	add	r0, r0, #8	; 0x8
  501564:	e4820048 	str	r0, [r2], #72
  501568:	e2813f45 	add	r3, r1, #276	; 0x114
  50156c:	e1a00002 	mov	r0, r2
  501570:	e2811008 	add	r1, r1, #8	; 0x8
  501574:	e5841048 	str	r1, [r4, #72]
  501578:	e5823004 	str	r3, [r2, #4]
  50157c:	ebfb24f8 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  501580:	e1a00004 	mov	r0, r4
  501584:	ebfffe55 	bl	500ee0 <_ZN6CameraD2Ev>
  501588:	e1a00004 	mov	r0, r4
  50158c:	ebfa2c34 	bl	38c664 <_ZdlPv>
  501590:	e1a00004 	mov	r0, r4
  501594:	e8bd8010 	pop	{r4, pc}
  501598:	00983f54 	.word	0x00983f54
  50159c:	00000824 	.word	0x00000824
  5015a0:	00002a78 	.word	0x00002a78
