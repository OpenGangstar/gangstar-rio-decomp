/* _ZN16InGameTextLayout15setNewObjectiveEii
 * InGameTextLayout::setNewObjective(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9331
 * Address: 0x005bc744  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9331
 * Status: analysis listing
 */

005bc744 <_ZN16InGameTextLayout15setNewObjectiveEii>:
  5bc744:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bc748:	e59f4124 	ldr	r4, [pc, #292]	; 5bc874 <_ZN16InGameTextLayout15setNewObjectiveEii+0x130>
  5bc74c:	e59f8124 	ldr	r8, [pc, #292]	; 5bc878 <_ZN16InGameTextLayout15setNewObjectiveEii+0x134>
  5bc750:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bc754:	e08f4004 	add	r4, pc, r4
  5bc758:	e3710001 	cmn	r1, #1	; 0x1
  5bc75c:	e1a0a000 	mov	sl, r0
  5bc760:	e7943008 	ldr	r3, [r4, r8]
  5bc764:	e5933000 	ldr	r3, [r3]
  5bc768:	e58d304c 	str	r3, [sp, #76]
  5bc76c:	0a000033 	beq	5bc840 <_ZN16InGameTextLayout15setNewObjectiveEii+0xfc>
  5bc770:	e59f2104 	ldr	r2, [pc, #260]	; 5bc87c <_ZN16InGameTextLayout15setNewObjectiveEii+0x138>
  5bc774:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bc778:	e3403001 	movt	r3, #1	; 0x1
  5bc77c:	e7942002 	ldr	r2, [r4, r2]
  5bc780:	e5922000 	ldr	r2, [r2]
  5bc784:	e7920003 	ldr	r0, [r2, r3]
  5bc788:	ebfd9f6e 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bc78c:	e1a01000 	mov	r1, r0
  5bc790:	e28d2024 	add	r2, sp, #36	; 0x24
  5bc794:	e28d0020 	add	r0, sp, #32	; 0x20
  5bc798:	ebf8e22a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bc79c:	e1a0000d 	mov	r0, sp
  5bc7a0:	e59d1020 	ldr	r1, [sp, #32]
  5bc7a4:	e3a06000 	mov	r6, #0	; 0x0
  5bc7a8:	e5cd6000 	strb	r6, [sp]
  5bc7ac:	e28d7028 	add	r7, sp, #40	; 0x28
  5bc7b0:	e5cd6001 	strb	r6, [sp, #1]
  5bc7b4:	eb1172bc 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bc7b8:	eeb17b00 	fconstd	d7, #16
  5bc7bc:	e59a1004 	ldr	r1, [sl, #4]
  5bc7c0:	e1a00007 	mov	r0, r7
  5bc7c4:	e3a0a002 	mov	sl, #2	; 0x2
  5bc7c8:	e5cd600d 	strb	r6, [sp, #13]
  5bc7cc:	e5cda00c 	strb	sl, [sp, #12]
  5bc7d0:	ed8d7b04 	vstr	d7, [sp, #16]
  5bc7d4:	ed8d7b06 	vstr	d7, [sp, #24]
  5bc7d8:	eb11870a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bc7dc:	e59f109c 	ldr	r1, [pc, #156]	; 5bc880 <_ZN16InGameTextLayout15setNewObjectiveEii+0x13c>
  5bc7e0:	e1a0300a 	mov	r3, sl
  5bc7e4:	e1a0200d 	mov	r2, sp
  5bc7e8:	e1a00007 	mov	r0, r7
  5bc7ec:	e08f1001 	add	r1, pc, r1
  5bc7f0:	eb0f78cd 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bc7f4:	e1a00007 	mov	r0, r7
  5bc7f8:	eb0f747a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc7fc:	e28d000c 	add	r0, sp, #12	; 0xc
  5bc800:	eb117030 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc804:	e1a0000d 	mov	r0, sp
  5bc808:	eb11702e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc80c:	e59f3070 	ldr	r3, [pc, #112]	; 5bc884 <_ZN16InGameTextLayout15setNewObjectiveEii+0x140>
  5bc810:	e59d5020 	ldr	r5, [sp, #32]
  5bc814:	e7943003 	ldr	r3, [r4, r3]
  5bc818:	e245500c 	sub	r5, r5, #12	; 0xc
  5bc81c:	e1550003 	cmp	r5, r3
  5bc820:	1a00000a 	bne	5bc850 <_ZN16InGameTextLayout15setNewObjectiveEii+0x10c>
  5bc824:	e7943008 	ldr	r3, [r4, r8]
  5bc828:	e59d204c 	ldr	r2, [sp, #76]
  5bc82c:	e5933000 	ldr	r3, [r3]
  5bc830:	e1520003 	cmp	r2, r3
  5bc834:	1a000004 	bne	5bc84c <_ZN16InGameTextLayout15setNewObjectiveEii+0x108>
  5bc838:	e28dd054 	add	sp, sp, #84	; 0x54
  5bc83c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bc840:	e59f1040 	ldr	r1, [pc, #64]	; 5bc888 <_ZN16InGameTextLayout15setNewObjectiveEii+0x144>
  5bc844:	e08f1001 	add	r1, pc, r1
  5bc848:	eaffffd0 	b	5bc790 <_ZN16InGameTextLayout15setNewObjectiveEii+0x4c>
  5bc84c:	ebf6d076 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bc850:	e2850008 	add	r0, r5, #8	; 0x8
  5bc854:	e3e01000 	mvn	r1, #0	; 0x0
  5bc858:	eb1b1da0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bc85c:	e1500006 	cmp	r0, r6
  5bc860:	caffffef 	bgt	5bc824 <_ZN16InGameTextLayout15setNewObjectiveEii+0xe0>
  5bc864:	e1a00005 	mov	r0, r5
  5bc868:	e1a01006 	mov	r1, r6
  5bc86c:	ebf73ec3 	bl	38c380 <_Z10CustomFreePvi>
  5bc870:	eaffffeb 	b	5bc824 <_ZN16InGameTextLayout15setNewObjectiveEii+0xe0>
  5bc874:	008c8d50 	.word	0x008c8d50
  5bc878:	00004038 	.word	0x00004038
  5bc87c:	000047e0 	.word	0x000047e0
  5bc880:	0079515c 	.word	0x0079515c
  5bc884:	000041b8 	.word	0x000041b8
  5bc888:	007b7ca0 	.word	0x007b7ca0
