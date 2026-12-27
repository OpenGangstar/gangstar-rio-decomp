/* _ZN11LevelObject13dropSceneNodeEv
 * LevelObject::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34587
 * Address: 0x003cc7f0  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 34587
 * Status: analysis listing
 */

003cc7f0 <_ZN11LevelObject13dropSceneNodeEv>:
  3cc7f0:	e92d4070 	push	{r4, r5, r6, lr}
  3cc7f4:	e1a04000 	mov	r4, r0
  3cc7f8:	ebfffc6d 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cc7fc:	e3500000 	cmp	r0, #0	; 0x0
  3cc800:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cc804:	e5943024 	ldr	r3, [r4, #36]
  3cc808:	e3530000 	cmp	r3, #0	; 0x0
  3cc80c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cc810:	e5942028 	ldr	r2, [r4, #40]
  3cc814:	e3520000 	cmp	r2, #0	; 0x0
  3cc818:	0a000008 	beq	3cc840 <_ZN11LevelObject13dropSceneNodeEv+0x50>
  3cc81c:	e5d4203a 	ldrb	r2, [r4, #58]
  3cc820:	e35200ff 	cmp	r2, #255	; 0xff
  3cc824:	0a000005 	beq	3cc840 <_ZN11LevelObject13dropSceneNodeEv+0x50>
  3cc828:	e1a00004 	mov	r0, r4
  3cc82c:	e3e01000 	mvn	r1, #0	; 0x0
  3cc830:	ebfffb72 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  3cc834:	e5943024 	ldr	r3, [r4, #36]
  3cc838:	e3530000 	cmp	r3, #0	; 0x0
  3cc83c:	0a000029 	beq	3cc8e8 <_ZN11LevelObject13dropSceneNodeEv+0xf8>
  3cc840:	e3a01000 	mov	r1, #0	; 0x0
  3cc844:	e1a00003 	mov	r0, r3
  3cc848:	e5933000 	ldr	r3, [r3]
  3cc84c:	e1a0e00f 	mov	lr, pc
  3cc850:	e593f054 	ldr	pc, [r3, #84]
  3cc854:	eb0063e3 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3cc858:	e1a05000 	mov	r5, r0
  3cc85c:	e1a00004 	mov	r0, r4
  3cc860:	ebfffc5d 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  3cc864:	e5942024 	ldr	r2, [r4, #36]
  3cc868:	e1a01000 	mov	r1, r0
  3cc86c:	e1a00005 	mov	r0, r5
  3cc870:	eb00680f 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  3cc874:	e3500000 	cmp	r0, #0	; 0x0
  3cc878:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cc87c:	e2840024 	add	r0, r4, #36	; 0x24
  3cc880:	e3a01000 	mov	r1, #0	; 0x0
  3cc884:	eb00aa82 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  3cc888:	e5943058 	ldr	r3, [r4, #88]
  3cc88c:	e3530000 	cmp	r3, #0	; 0x0
  3cc890:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cc894:	e5135004 	ldr	r5, [r3, #-4]
  3cc898:	e3a01000 	mov	r1, #0	; 0x0
  3cc89c:	e0855085 	add	r5, r5, r5, lsl #1
  3cc8a0:	e0835105 	add	r5, r3, r5, lsl #2
  3cc8a4:	e1530005 	cmp	r3, r5
  3cc8a8:	0a000009 	beq	3cc8d4 <_ZN11LevelObject13dropSceneNodeEv+0xe4>
  3cc8ac:	e515200c 	ldr	r2, [r5, #-12]
  3cc8b0:	e1520001 	cmp	r2, r1
  3cc8b4:	e1a00002 	mov	r0, r2
  3cc8b8:	0a000001 	beq	3cc8c4 <_ZN11LevelObject13dropSceneNodeEv+0xd4>
  3cc8bc:	ebfefeaf 	bl	38c380 <_Z10CustomFreePvi>
  3cc8c0:	e5943058 	ldr	r3, [r4, #88]
  3cc8c4:	e245500c 	sub	r5, r5, #12	; 0xc
  3cc8c8:	e3a01000 	mov	r1, #0	; 0x0
  3cc8cc:	e1530005 	cmp	r3, r5
  3cc8d0:	1afffff5 	bne	3cc8ac <_ZN11LevelObject13dropSceneNodeEv+0xbc>
  3cc8d4:	e2430008 	sub	r0, r3, #8	; 0x8
  3cc8d8:	ebfeff63 	bl	38c66c <_ZdaPv>
  3cc8dc:	e3a03000 	mov	r3, #0	; 0x0
  3cc8e0:	e5843058 	str	r3, [r4, #88]
  3cc8e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cc8e8:	e59f0020 	ldr	r0, [pc, #32]	; 3cc910 <_ZN11LevelObject13dropSceneNodeEv+0x120>
  3cc8ec:	e3a010a6 	mov	r1, #166	; 0xa6
  3cc8f0:	e59f201c 	ldr	r2, [pc, #28]	; 3cc914 <_ZN11LevelObject13dropSceneNodeEv+0x124>
  3cc8f4:	e59f301c 	ldr	r3, [pc, #28]	; 3cc918 <_ZN11LevelObject13dropSceneNodeEv+0x128>
  3cc8f8:	e08f0000 	add	r0, pc, r0
  3cc8fc:	e08f2002 	add	r2, pc, r2
  3cc900:	e08f3003 	add	r3, pc, r3
  3cc904:	ebfe929d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cc908:	e5943024 	ldr	r3, [r4, #36]
  3cc90c:	eaffffcb 	b	3cc840 <_ZN11LevelObject13dropSceneNodeEv+0x50>
  3cc910:	0095d49c 	.word	0x0095d49c
  3cc914:	00962504 	.word	0x00962504
  3cc918:	0095d4d0 	.word	0x0095d4d0
