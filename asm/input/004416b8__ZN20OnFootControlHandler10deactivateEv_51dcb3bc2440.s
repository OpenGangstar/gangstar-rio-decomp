/* _ZN20OnFootControlHandler10deactivateEv
 * OnFootControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9692
 * Address: 0x004416b8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9692
 * Status: analysis listing
 */

004416b8 <_ZN20OnFootControlHandler10deactivateEv>:
  4416b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4416bc:	e59f4098 	ldr	r4, [pc, #152]	; 44175c <_ZN20OnFootControlHandler10deactivateEv+0xa4>
  4416c0:	e59f3098 	ldr	r3, [pc, #152]	; 441760 <_ZN20OnFootControlHandler10deactivateEv+0xa8>
  4416c4:	e1a05000 	mov	r5, r0
  4416c8:	e08f4004 	add	r4, pc, r4
  4416cc:	e7947003 	ldr	r7, [r4, r3]
  4416d0:	e5973000 	ldr	r3, [r7]
  4416d4:	e3130001 	tst	r3, #1	; 0x1
  4416d8:	0a00000e 	beq	441718 <_ZN20OnFootControlHandler10deactivateEv+0x60>
  4416dc:	e59f6080 	ldr	r6, [pc, #128]	; 441764 <_ZN20OnFootControlHandler10deactivateEv+0xac>
  4416e0:	e7944006 	ldr	r4, [r4, r6]
  4416e4:	e1a02005 	mov	r2, r5
  4416e8:	e3a01007 	mov	r1, #7	; 0x7
  4416ec:	e1a00004 	mov	r0, r4
  4416f0:	eb061dd9 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  4416f4:	e1a02005 	mov	r2, r5
  4416f8:	e1a00004 	mov	r0, r4
  4416fc:	e3a01008 	mov	r1, #8	; 0x8
  441700:	eb061dd5 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  441704:	e1a00004 	mov	r0, r4
  441708:	e1a02005 	mov	r2, r5
  44170c:	e3a0100d 	mov	r1, #13	; 0xd
  441710:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  441714:	ea061dd0 	b	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  441718:	e1a00007 	mov	r0, r7
  44171c:	ebfcbde5 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  441720:	e3500000 	cmp	r0, #0	; 0x0
  441724:	0affffec 	beq	4416dc <_ZN20OnFootControlHandler10deactivateEv+0x24>
  441728:	e59f6034 	ldr	r6, [pc, #52]	; 441764 <_ZN20OnFootControlHandler10deactivateEv+0xac>
  44172c:	e7948006 	ldr	r8, [r4, r6]
  441730:	e1a00008 	mov	r0, r8
  441734:	eb061a8e 	bl	5c8174 <_ZN12EventManagerC1Ev>
  441738:	e1a00007 	mov	r0, r7
  44173c:	ebfcbe8b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  441740:	e59f3020 	ldr	r3, [pc, #32]	; 441768 <_ZN20OnFootControlHandler10deactivateEv+0xb0>
  441744:	e1a00008 	mov	r0, r8
  441748:	e7941003 	ldr	r1, [r4, r3]
  44174c:	e59f3018 	ldr	r3, [pc, #24]	; 44176c <_ZN20OnFootControlHandler10deactivateEv+0xb4>
  441750:	e7942003 	ldr	r2, [r4, r3]
  441754:	ebfcbcb1 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  441758:	eaffffe0 	b	4416e0 <_ZN20OnFootControlHandler10deactivateEv+0x28>
  44175c:	00a43ddc 	.word	0x00a43ddc
  441760:	000045cc 	.word	0x000045cc
  441764:	000007b0 	.word	0x000007b0
  441768:	000039e0 	.word	0x000039e0
  44176c:	00001838 	.word	0x00001838
