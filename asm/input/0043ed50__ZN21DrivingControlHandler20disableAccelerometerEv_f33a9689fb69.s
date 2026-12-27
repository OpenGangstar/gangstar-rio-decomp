/* _ZN21DrivingControlHandler20disableAccelerometerEv
 * DrivingControlHandler::disableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1348
 * Address: 0x0043ed50  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1348
 * Status: analysis listing
 */

0043ed50 <_ZN21DrivingControlHandler20disableAccelerometerEv>:
  43ed50:	e92d4010 	push	{r4, lr}
  43ed54:	e5903004 	ldr	r3, [r0, #4]
  43ed58:	e3a02000 	mov	r2, #0	; 0x0
  43ed5c:	e5c02008 	strb	r2, [r0, #8]
  43ed60:	e1530002 	cmp	r3, r2
  43ed64:	1ddf7a04 	fldsne	s15, [pc, #16]
  43ed68:	1dc37a24 	fstsne	s15, [r3, #144]
  43ed6c:	eb030a0c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43ed70:	e3a01000 	mov	r1, #0	; 0x0
  43ed74:	e8bd4010 	pop	{r4, lr}
  43ed78:	ea030d4e 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  43ed7c:	00000000 	.word	0x00000000
