/* _ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager
 * SniperControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1625
 * Address: 0x0044275c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1625
 * Status: analysis listing
 */

0044275c <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager>:
  44275c:	e92d4070 	push	{r4, r5, r6, lr}
  442760:	e5903004 	ldr	r3, [r0, #4]
  442764:	e1a04000 	mov	r4, r0
  442768:	e1a05001 	mov	r5, r1
  44276c:	e3530000 	cmp	r3, #0	; 0x0
  442770:	08bd8070 	popeq	{r4, r5, r6, pc}
  442774:	e59f2094 	ldr	r2, [pc, #148]	; 442810 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0xb4>
  442778:	e3073af4 	movw	r3, #31476	; 0x7af4
  44277c:	e3403001 	movt	r3, #1	; 0x1
  442780:	e79f2002 	ldr	r2, [pc, r2]
  442784:	e5922000 	ldr	r2, [r2]
  442788:	e7920003 	ldr	r0, [r2, r3]
  44278c:	ebffeff6 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  442790:	e3500000 	cmp	r0, #0	; 0x0
  442794:	18bd8070 	popne	{r4, r5, r6, pc}
  442798:	ebfd3920 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  44279c:	eb04505a 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4427a0:	e3500000 	cmp	r0, #0	; 0x0
  4427a4:	18bd8070 	popne	{r4, r5, r6, pc}
  4427a8:	e59f3064 	ldr	r3, [pc, #100]	; 442814 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0xb8>
  4427ac:	e79f3003 	ldr	r3, [pc, r3]
  4427b0:	e5d33000 	ldrb	r3, [r3]
  4427b4:	e3530000 	cmp	r3, #0	; 0x0
  4427b8:	18bd8070 	popne	{r4, r5, r6, pc}
  4427bc:	e5953000 	ldr	r3, [r5]
  4427c0:	e1a00005 	mov	r0, r5
  4427c4:	e1a0e00f 	mov	lr, pc
  4427c8:	e593f008 	ldr	pc, [r3, #8]
  4427cc:	e3500008 	cmp	r0, #8	; 0x8
  4427d0:	0a000007 	beq	4427f4 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0x98>
  4427d4:	e350000d 	cmp	r0, #13	; 0xd
  4427d8:	0a000008 	beq	442800 <_ZN20SniperControlHandler7onEventEPK6IEventPK12EventManager+0xa4>
  4427dc:	e3500007 	cmp	r0, #7	; 0x7
  4427e0:	18bd8070 	popne	{r4, r5, r6, pc}
  4427e4:	e1a00004 	mov	r0, r4
  4427e8:	e1a01005 	mov	r1, r5
  4427ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  4427f0:	ea000008 	b	442818 <_ZN20SniperControlHandler15handleStickMoveEPK11EvStickMove>
  4427f4:	e1a00004 	mov	r0, r4
  4427f8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4427fc:	ea000012 	b	44284c <_ZN20SniperControlHandler19handleStickReleasedEv>
  442800:	e1a00004 	mov	r0, r4
  442804:	e1a01005 	mov	r1, r5
  442808:	e8bd4070 	pop	{r4, r5, r6, lr}
  44280c:	ea000017 	b	442870 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  442810:	00a47504 	.word	0x00a47504
  442814:	00a47394 	.word	0x00a47394
