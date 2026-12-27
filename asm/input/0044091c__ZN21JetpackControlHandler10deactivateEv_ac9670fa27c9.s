/* _ZN21JetpackControlHandler10deactivateEv
 * JetpackControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15489
 * Address: 0x0044091c  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15489
 * Status: analysis listing
 */

0044091c <_ZN21JetpackControlHandler10deactivateEv>:
  44091c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  440920:	e59f40b4 	ldr	r4, [pc, #180]	; 4409dc <_ZN21JetpackControlHandler10deactivateEv+0xc0>
  440924:	e59f30b4 	ldr	r3, [pc, #180]	; 4409e0 <_ZN21JetpackControlHandler10deactivateEv+0xc4>
  440928:	e1a05000 	mov	r5, r0
  44092c:	e08f4004 	add	r4, pc, r4
  440930:	e7947003 	ldr	r7, [r4, r3]
  440934:	e5973000 	ldr	r3, [r7]
  440938:	e3130001 	tst	r3, #1	; 0x1
  44093c:	0a000015 	beq	440998 <_ZN21JetpackControlHandler10deactivateEv+0x7c>
  440940:	e59f609c 	ldr	r6, [pc, #156]	; 4409e4 <_ZN21JetpackControlHandler10deactivateEv+0xc8>
  440944:	e7944006 	ldr	r4, [r4, r6]
  440948:	e1a02005 	mov	r2, r5
  44094c:	e3a01007 	mov	r1, #7	; 0x7
  440950:	e1a00004 	mov	r0, r4
  440954:	eb062140 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  440958:	e1a02005 	mov	r2, r5
  44095c:	e1a00004 	mov	r0, r4
  440960:	e3a01008 	mov	r1, #8	; 0x8
  440964:	eb06213c 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  440968:	e1a02005 	mov	r2, r5
  44096c:	e1a00004 	mov	r0, r4
  440970:	e3a0100d 	mov	r1, #13	; 0xd
  440974:	eb062138 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  440978:	e1a02005 	mov	r2, r5
  44097c:	e3a01006 	mov	r1, #6	; 0x6
  440980:	e1a00004 	mov	r0, r4
  440984:	eb062134 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  440988:	eb03a152 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  44098c:	e3a01005 	mov	r1, #5	; 0x5
  440990:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  440994:	ea03a29f 	b	529418 <_ZN12DebugConsole15activateProfileEi>
  440998:	e1a00007 	mov	r0, r7
  44099c:	ebfcc145 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4409a0:	e3500000 	cmp	r0, #0	; 0x0
  4409a4:	0affffe5 	beq	440940 <_ZN21JetpackControlHandler10deactivateEv+0x24>
  4409a8:	e59f6034 	ldr	r6, [pc, #52]	; 4409e4 <_ZN21JetpackControlHandler10deactivateEv+0xc8>
  4409ac:	e7948006 	ldr	r8, [r4, r6]
  4409b0:	e1a00008 	mov	r0, r8
  4409b4:	eb061dee 	bl	5c8174 <_ZN12EventManagerC1Ev>
  4409b8:	e1a00007 	mov	r0, r7
  4409bc:	ebfcc1eb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4409c0:	e59f3020 	ldr	r3, [pc, #32]	; 4409e8 <_ZN21JetpackControlHandler10deactivateEv+0xcc>
  4409c4:	e1a00008 	mov	r0, r8
  4409c8:	e7941003 	ldr	r1, [r4, r3]
  4409cc:	e59f3018 	ldr	r3, [pc, #24]	; 4409ec <_ZN21JetpackControlHandler10deactivateEv+0xd0>
  4409d0:	e7942003 	ldr	r2, [r4, r3]
  4409d4:	ebfcc011 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4409d8:	eaffffd9 	b	440944 <_ZN21JetpackControlHandler10deactivateEv+0x28>
  4409dc:	00a44b78 	.word	0x00a44b78
  4409e0:	000045cc 	.word	0x000045cc
  4409e4:	000007b0 	.word	0x000007b0
  4409e8:	000039e0 	.word	0x000039e0
  4409ec:	00001838 	.word	0x00001838
