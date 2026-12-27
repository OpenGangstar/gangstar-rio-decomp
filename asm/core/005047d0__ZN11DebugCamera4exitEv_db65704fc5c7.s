/* _ZN11DebugCamera4exitEv
 * DebugCamera::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33357
 * Address: 0x005047d0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33357
 * Status: analysis listing
 */

005047d0 <_ZN11DebugCamera4exitEv>:
  5047d0:	e92d4010 	push	{r4, lr}
  5047d4:	e1a04000 	mov	r4, r0
  5047d8:	ebfa18c6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5047dc:	ebfc7878 	bl	4229c4 <_ZN11CHudManager4showEv>
  5047e0:	ebfff36f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5047e4:	e3001000 	movw	r1, #0	; 0x0
  5047e8:	e3441248 	movt	r1, #16968	; 0x4248
  5047ec:	ebfff5b5 	bl	501ec8 <_ZN13CameraManager6setFOVEf>
  5047f0:	e3a03000 	mov	r3, #0	; 0x0
  5047f4:	e5c43020 	strb	r3, [r4, #32]
  5047f8:	e8bd8010 	pop	{r4, pc}
