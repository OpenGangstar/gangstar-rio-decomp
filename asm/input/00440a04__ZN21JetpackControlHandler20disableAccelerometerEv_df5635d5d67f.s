/* _ZN21JetpackControlHandler20disableAccelerometerEv
 * JetpackControlHandler::disableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4750
 * Address: 0x00440a04  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4750
 * Status: analysis listing
 */

00440a04 <_ZN21JetpackControlHandler20disableAccelerometerEv>:
  440a04:	e92d4010 	push	{r4, lr}
  440a08:	e5903004 	ldr	r3, [r0, #4]
  440a0c:	e3a02000 	mov	r2, #0	; 0x0
  440a10:	e5c0200c 	strb	r2, [r0, #12]
  440a14:	e1530002 	cmp	r3, r2
  440a18:	1ddf7a04 	fldsne	s15, [pc, #16]
  440a1c:	1dc37a24 	fstsne	s15, [r3, #144]
  440a20:	eb0302df 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  440a24:	e3a01000 	mov	r1, #0	; 0x0
  440a28:	e8bd4010 	pop	{r4, lr}
  440a2c:	ea030621 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  440a30:	00000000 	.word	0x00000000
