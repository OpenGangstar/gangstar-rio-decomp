/* _ZN20FlyingControlHandler20disableAccelerometerEv
 * FlyingControlHandler::disableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21462
 * Address: 0x0043fcd4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21462
 * Status: analysis listing
 */

0043fcd4 <_ZN20FlyingControlHandler20disableAccelerometerEv>:
  43fcd4:	e92d4010 	push	{r4, lr}
  43fcd8:	e5903004 	ldr	r3, [r0, #4]
  43fcdc:	e3a02000 	mov	r2, #0	; 0x0
  43fce0:	e5c02008 	strb	r2, [r0, #8]
  43fce4:	e1530002 	cmp	r3, r2
  43fce8:	1ddf7a04 	fldsne	s15, [pc, #16]
  43fcec:	1dc37a24 	fstsne	s15, [r3, #144]
  43fcf0:	eb03062b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43fcf4:	e3a01000 	mov	r1, #0	; 0x0
  43fcf8:	e8bd4010 	pop	{r4, lr}
  43fcfc:	ea03096d 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  43fd00:	00000000 	.word	0x00000000
