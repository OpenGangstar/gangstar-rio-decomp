/* _ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager
 * OnFootControlHandler::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23674
 * Address: 0x00441778  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23674
 * Status: analysis listing
 */

00441778 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager>:
  441778:	e92d4070 	push	{r4, r5, r6, lr}
  44177c:	e1a06000 	mov	r6, r0
  441780:	e5913000 	ldr	r3, [r1]
  441784:	e1a00001 	mov	r0, r1
  441788:	e1a05001 	mov	r5, r1
  44178c:	e1a0e00f 	mov	lr, pc
  441790:	e593f008 	ldr	pc, [r3, #8]
  441794:	e59f4130 	ldr	r4, [pc, #304]	; 4418cc <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x154>
  441798:	e08f4004 	add	r4, pc, r4
  44179c:	e350000d 	cmp	r0, #13	; 0xd
  4417a0:	0a000027 	beq	441844 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0xcc>
  4417a4:	e5963004 	ldr	r3, [r6, #4]
  4417a8:	e3530000 	cmp	r3, #0	; 0x0
  4417ac:	08bd8070 	popeq	{r4, r5, r6, pc}
  4417b0:	e59f2118 	ldr	r2, [pc, #280]	; 4418d0 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x158>
  4417b4:	e3073af4 	movw	r3, #31476	; 0x7af4
  4417b8:	e3403001 	movt	r3, #1	; 0x1
  4417bc:	e7942002 	ldr	r2, [r4, r2]
  4417c0:	e5922000 	ldr	r2, [r2]
  4417c4:	e7920003 	ldr	r0, [r2, r3]
  4417c8:	ebfff3e7 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  4417cc:	e3500000 	cmp	r0, #0	; 0x0
  4417d0:	0a000005 	beq	4417ec <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x74>
  4417d4:	e59f30f8 	ldr	r3, [pc, #248]	; 4418d4 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x15c>
  4417d8:	e7943003 	ldr	r3, [r4, r3]
  4417dc:	e5933000 	ldr	r3, [r3]
  4417e0:	e5d3377e 	ldrb	r3, [r3, #1918]
  4417e4:	e3530000 	cmp	r3, #0	; 0x0
  4417e8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4417ec:	ebfd3d0b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4417f0:	eb045445 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4417f4:	e3500000 	cmp	r0, #0	; 0x0
  4417f8:	18bd8070 	popne	{r4, r5, r6, pc}
  4417fc:	e59f30d4 	ldr	r3, [pc, #212]	; 4418d8 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x160>
  441800:	e7943003 	ldr	r3, [r4, r3]
  441804:	e5d33000 	ldrb	r3, [r3]
  441808:	e3530000 	cmp	r3, #0	; 0x0
  44180c:	18bd8070 	popne	{r4, r5, r6, pc}
  441810:	e59f30bc 	ldr	r3, [pc, #188]	; 4418d4 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x15c>
  441814:	e7943003 	ldr	r3, [r4, r3]
  441818:	e5933000 	ldr	r3, [r3]
  44181c:	e5d3377e 	ldrb	r3, [r3, #1918]
  441820:	e3530000 	cmp	r3, #0	; 0x0
  441824:	0a000013 	beq	441878 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x100>
  441828:	e595300c 	ldr	r3, [r5, #12]
  44182c:	e3530015 	cmp	r3, #21	; 0x15
  441830:	18bd8070 	popne	{r4, r5, r6, pc}
  441834:	e1a00006 	mov	r0, r6
  441838:	e1a01005 	mov	r1, r5
  44183c:	e8bd4070 	pop	{r4, r5, r6, lr}
  441840:	ea0001a5 	b	441edc <_ZN20OnFootControlHandler17handleGetupButtonEPK15EvVirtualButton>
  441844:	e595300c 	ldr	r3, [r5, #12]
  441848:	e353000f 	cmp	r3, #15	; 0xf
  44184c:	1affffd4 	bne	4417a4 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x2c>
  441850:	e59f2078 	ldr	r2, [pc, #120]	; 4418d0 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x158>
  441854:	e3073af4 	movw	r3, #31476	; 0x7af4
  441858:	e3403001 	movt	r3, #1	; 0x1
  44185c:	e7942002 	ldr	r2, [r4, r2]
  441860:	e5922000 	ldr	r2, [r2]
  441864:	e7920003 	ldr	r0, [r2, r3]
  441868:	ebfff3bf 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  44186c:	e3500000 	cmp	r0, #0	; 0x0
  441870:	0affffe6 	beq	441810 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x98>
  441874:	e8bd8070 	pop	{r4, r5, r6, pc}
  441878:	e5953000 	ldr	r3, [r5]
  44187c:	e1a00005 	mov	r0, r5
  441880:	e1a0e00f 	mov	lr, pc
  441884:	e593f008 	ldr	pc, [r3, #8]
  441888:	e3500008 	cmp	r0, #8	; 0x8
  44188c:	0a00000b 	beq	4418c0 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x148>
  441890:	e350000d 	cmp	r0, #13	; 0xd
  441894:	0a000005 	beq	4418b0 <_ZN20OnFootControlHandler7onEventEPK6IEventPK12EventManager+0x138>
  441898:	e3500007 	cmp	r0, #7	; 0x7
  44189c:	18bd8070 	popne	{r4, r5, r6, pc}
  4418a0:	e1a00006 	mov	r0, r6
  4418a4:	e1a01005 	mov	r1, r5
  4418a8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4418ac:	ea000034 	b	441984 <_ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove>
  4418b0:	e1a00006 	mov	r0, r6
  4418b4:	e1a01005 	mov	r1, r5
  4418b8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4418bc:	ea000046 	b	4419dc <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton>
  4418c0:	e1a00006 	mov	r0, r6
  4418c4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4418c8:	ea00003a 	b	4419b8 <_ZN20OnFootControlHandler19handleStickReleasedEv>
  4418cc:	00a43d0c 	.word	0x00a43d0c
  4418d0:	000047e0 	.word	0x000047e0
  4418d4:	00003748 	.word	0x00003748
  4418d8:	0000469c 	.word	0x0000469c
