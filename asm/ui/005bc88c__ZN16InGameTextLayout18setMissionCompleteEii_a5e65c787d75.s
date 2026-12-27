/* _ZN16InGameTextLayout18setMissionCompleteEii
 * InGameTextLayout::setMissionComplete(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31626
 * Address: 0x005bc88c  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31626
 * Status: analysis listing
 */

005bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>:
  5bc88c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bc890:	e59f4124 	ldr	r4, [pc, #292]	; 5bc9bc <_ZN16InGameTextLayout18setMissionCompleteEii+0x130>
  5bc894:	e59f8124 	ldr	r8, [pc, #292]	; 5bc9c0 <_ZN16InGameTextLayout18setMissionCompleteEii+0x134>
  5bc898:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bc89c:	e08f4004 	add	r4, pc, r4
  5bc8a0:	e3710001 	cmn	r1, #1	; 0x1
  5bc8a4:	e1a0a000 	mov	sl, r0
  5bc8a8:	e7943008 	ldr	r3, [r4, r8]
  5bc8ac:	e5933000 	ldr	r3, [r3]
  5bc8b0:	e58d304c 	str	r3, [sp, #76]
  5bc8b4:	0a000033 	beq	5bc988 <_ZN16InGameTextLayout18setMissionCompleteEii+0xfc>
  5bc8b8:	e59f2104 	ldr	r2, [pc, #260]	; 5bc9c4 <_ZN16InGameTextLayout18setMissionCompleteEii+0x138>
  5bc8bc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bc8c0:	e3403001 	movt	r3, #1	; 0x1
  5bc8c4:	e7942002 	ldr	r2, [r4, r2]
  5bc8c8:	e5922000 	ldr	r2, [r2]
  5bc8cc:	e7920003 	ldr	r0, [r2, r3]
  5bc8d0:	ebfd9f1c 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bc8d4:	e1a01000 	mov	r1, r0
  5bc8d8:	e28d2024 	add	r2, sp, #36	; 0x24
  5bc8dc:	e28d0020 	add	r0, sp, #32	; 0x20
  5bc8e0:	ebf8e1d8 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bc8e4:	e1a0000d 	mov	r0, sp
  5bc8e8:	e59d1020 	ldr	r1, [sp, #32]
  5bc8ec:	e3a06000 	mov	r6, #0	; 0x0
  5bc8f0:	e5cd6000 	strb	r6, [sp]
  5bc8f4:	e28d7028 	add	r7, sp, #40	; 0x28
  5bc8f8:	e5cd6001 	strb	r6, [sp, #1]
  5bc8fc:	eb11726a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bc900:	eeb77b00 	fconstd	d7, #112
  5bc904:	e59a1004 	ldr	r1, [sl, #4]
  5bc908:	e1a00007 	mov	r0, r7
  5bc90c:	e3a0a002 	mov	sl, #2	; 0x2
  5bc910:	e5cd600d 	strb	r6, [sp, #13]
  5bc914:	e5cda00c 	strb	sl, [sp, #12]
  5bc918:	ed8d7b04 	vstr	d7, [sp, #16]
  5bc91c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bc920:	eb1186b8 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bc924:	e59f109c 	ldr	r1, [pc, #156]	; 5bc9c8 <_ZN16InGameTextLayout18setMissionCompleteEii+0x13c>
  5bc928:	e1a0300a 	mov	r3, sl
  5bc92c:	e1a0200d 	mov	r2, sp
  5bc930:	e1a00007 	mov	r0, r7
  5bc934:	e08f1001 	add	r1, pc, r1
  5bc938:	eb0f787b 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bc93c:	e1a00007 	mov	r0, r7
  5bc940:	eb0f7428 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc944:	e28d000c 	add	r0, sp, #12	; 0xc
  5bc948:	eb116fde 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc94c:	e1a0000d 	mov	r0, sp
  5bc950:	eb116fdc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc954:	e59f3070 	ldr	r3, [pc, #112]	; 5bc9cc <_ZN16InGameTextLayout18setMissionCompleteEii+0x140>
  5bc958:	e59d5020 	ldr	r5, [sp, #32]
  5bc95c:	e7943003 	ldr	r3, [r4, r3]
  5bc960:	e245500c 	sub	r5, r5, #12	; 0xc
  5bc964:	e1550003 	cmp	r5, r3
  5bc968:	1a00000a 	bne	5bc998 <_ZN16InGameTextLayout18setMissionCompleteEii+0x10c>
  5bc96c:	e7943008 	ldr	r3, [r4, r8]
  5bc970:	e59d204c 	ldr	r2, [sp, #76]
  5bc974:	e5933000 	ldr	r3, [r3]
  5bc978:	e1520003 	cmp	r2, r3
  5bc97c:	1a000004 	bne	5bc994 <_ZN16InGameTextLayout18setMissionCompleteEii+0x108>
  5bc980:	e28dd054 	add	sp, sp, #84	; 0x54
  5bc984:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bc988:	e59f1040 	ldr	r1, [pc, #64]	; 5bc9d0 <_ZN16InGameTextLayout18setMissionCompleteEii+0x144>
  5bc98c:	e08f1001 	add	r1, pc, r1
  5bc990:	eaffffd0 	b	5bc8d8 <_ZN16InGameTextLayout18setMissionCompleteEii+0x4c>
  5bc994:	ebf6d024 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bc998:	e2850008 	add	r0, r5, #8	; 0x8
  5bc99c:	e3e01000 	mvn	r1, #0	; 0x0
  5bc9a0:	eb1b1d4e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bc9a4:	e1500006 	cmp	r0, r6
  5bc9a8:	caffffef 	bgt	5bc96c <_ZN16InGameTextLayout18setMissionCompleteEii+0xe0>
  5bc9ac:	e1a00005 	mov	r0, r5
  5bc9b0:	e1a01006 	mov	r1, r6
  5bc9b4:	ebf73e71 	bl	38c380 <_Z10CustomFreePvi>
  5bc9b8:	eaffffeb 	b	5bc96c <_ZN16InGameTextLayout18setMissionCompleteEii+0xe0>
  5bc9bc:	008c8c08 	.word	0x008c8c08
  5bc9c0:	00004038 	.word	0x00004038
  5bc9c4:	000047e0 	.word	0x000047e0
  5bc9c8:	00795014 	.word	0x00795014
  5bc9cc:	000041b8 	.word	0x000041b8
  5bc9d0:	007b7b58 	.word	0x007b7b58
