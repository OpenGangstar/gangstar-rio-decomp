/* _ZN20OnFootControlHandler8activateEv
 * OnFootControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27883
 * Address: 0x00441600  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27883
 * Status: analysis listing
 */

00441600 <_ZN20OnFootControlHandler8activateEv>:
  441600:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  441604:	e59f4098 	ldr	r4, [pc, #152]	; 4416a4 <_ZN20OnFootControlHandler8activateEv+0xa4>
  441608:	e59f3098 	ldr	r3, [pc, #152]	; 4416a8 <_ZN20OnFootControlHandler8activateEv+0xa8>
  44160c:	e1a05000 	mov	r5, r0
  441610:	e08f4004 	add	r4, pc, r4
  441614:	e7947003 	ldr	r7, [r4, r3]
  441618:	e5973000 	ldr	r3, [r7]
  44161c:	e3130001 	tst	r3, #1	; 0x1
  441620:	0a00000e 	beq	441660 <_ZN20OnFootControlHandler8activateEv+0x60>
  441624:	e59f6080 	ldr	r6, [pc, #128]	; 4416ac <_ZN20OnFootControlHandler8activateEv+0xac>
  441628:	e7944006 	ldr	r4, [r4, r6]
  44162c:	e1a02005 	mov	r2, r5
  441630:	e3a01007 	mov	r1, #7	; 0x7
  441634:	e1a00004 	mov	r0, r4
  441638:	eb061df8 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  44163c:	e1a02005 	mov	r2, r5
  441640:	e1a00004 	mov	r0, r4
  441644:	e3a01008 	mov	r1, #8	; 0x8
  441648:	eb061df4 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  44164c:	e1a00004 	mov	r0, r4
  441650:	e1a02005 	mov	r2, r5
  441654:	e3a0100d 	mov	r1, #13	; 0xd
  441658:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  44165c:	ea061def 	b	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  441660:	e1a00007 	mov	r0, r7
  441664:	ebfcbe13 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  441668:	e3500000 	cmp	r0, #0	; 0x0
  44166c:	0affffec 	beq	441624 <_ZN20OnFootControlHandler8activateEv+0x24>
  441670:	e59f6034 	ldr	r6, [pc, #52]	; 4416ac <_ZN20OnFootControlHandler8activateEv+0xac>
  441674:	e7948006 	ldr	r8, [r4, r6]
  441678:	e1a00008 	mov	r0, r8
  44167c:	eb061abc 	bl	5c8174 <_ZN12EventManagerC1Ev>
  441680:	e1a00007 	mov	r0, r7
  441684:	ebfcbeb9 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  441688:	e59f3020 	ldr	r3, [pc, #32]	; 4416b0 <_ZN20OnFootControlHandler8activateEv+0xb0>
  44168c:	e1a00008 	mov	r0, r8
  441690:	e7941003 	ldr	r1, [r4, r3]
  441694:	e59f3018 	ldr	r3, [pc, #24]	; 4416b4 <_ZN20OnFootControlHandler8activateEv+0xb4>
  441698:	e7942003 	ldr	r2, [r4, r3]
  44169c:	ebfcbcdf 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4416a0:	eaffffe0 	b	441628 <_ZN20OnFootControlHandler8activateEv+0x28>
  4416a4:	00a43e94 	.word	0x00a43e94
  4416a8:	000045cc 	.word	0x000045cc
  4416ac:	000007b0 	.word	0x000007b0
  4416b0:	000039e0 	.word	0x000039e0
  4416b4:	00001838 	.word	0x00001838
