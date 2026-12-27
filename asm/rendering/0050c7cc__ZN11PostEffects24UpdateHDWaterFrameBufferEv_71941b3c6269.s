/* _ZN11PostEffects24UpdateHDWaterFrameBufferEv
 * PostEffects::UpdateHDWaterFrameBuffer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2231
 * Address: 0x0050c7cc  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 2231
 * Status: analysis listing
 */

0050c7cc <_ZN11PostEffects24UpdateHDWaterFrameBufferEv>:
  50c7cc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  50c7d0:	e24dd014 	sub	sp, sp, #20	; 0x14
  50c7d4:	ebfa137b 	bl	3915c8 <_Z14GetVideoDriverv>
  50c7d8:	e59f5180 	ldr	r5, [pc, #384]	; 50c960 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x194>
  50c7dc:	e59f7180 	ldr	r7, [pc, #384]	; 50c964 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x198>
  50c7e0:	e08f5005 	add	r5, pc, r5
  50c7e4:	e59f117c 	ldr	r1, [pc, #380]	; 50c968 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x19c>
  50c7e8:	e7952007 	ldr	r2, [r5, r7]
  50c7ec:	e7951001 	ldr	r1, [r5, r1]
  50c7f0:	e5d22000 	ldrb	r2, [r2]
  50c7f4:	e3520000 	cmp	r2, #0	; 0x0
  50c7f8:	03a02004 	moveq	r2, #4	; 0x4
  50c7fc:	13a02000 	movne	r2, #0	; 0x0
  50c800:	e0811002 	add	r1, r1, r2
  50c804:	e1a04000 	mov	r4, r0
  50c808:	e5903000 	ldr	r3, [r0]
  50c80c:	e1a0e00f 	mov	lr, pc
  50c810:	e593f070 	ldr	pc, [r3, #112]
  50c814:	e1a00004 	mov	r0, r4
  50c818:	e5943000 	ldr	r3, [r4]
  50c81c:	e3e01000 	mvn	r1, #0	; 0x0
  50c820:	e1a0e00f 	mov	lr, pc
  50c824:	e593f08c 	ldr	pc, [r3, #140]
  50c828:	e59460b4 	ldr	r6, [r4, #180]
  50c82c:	e5163004 	ldr	r3, [r6, #-4]
  50c830:	e3530000 	cmp	r3, #0	; 0x0
  50c834:	0a00003f 	beq	50c938 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x16c>
  50c838:	e59f612c 	ldr	r6, [pc, #300]	; 50c96c <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1a0>
  50c83c:	e1a00003 	mov	r0, r3
  50c840:	e5933000 	ldr	r3, [r3]
  50c844:	e7951006 	ldr	r1, [r5, r6]
  50c848:	e1a0e00f 	mov	lr, pc
  50c84c:	e593f00c 	ldr	pc, [r3, #12]
  50c850:	e7953007 	ldr	r3, [r5, r7]
  50c854:	e5d32000 	ldrb	r2, [r3]
  50c858:	e59f3110 	ldr	r3, [pc, #272]	; 50c970 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1a4>
  50c85c:	e7953003 	ldr	r3, [r5, r3]
  50c860:	e0837102 	add	r7, r3, r2, lsl #2
  50c864:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  50c868:	e3500000 	cmp	r0, #0	; 0x0
  50c86c:	03a020ff 	moveq	r2, #255	; 0xff
  50c870:	0a000001 	beq	50c87c <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0xb0>
  50c874:	eb08fc6e 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  50c878:	e1a02000 	mov	r2, r0
  50c87c:	e1a01007 	mov	r1, r7
  50c880:	e3a03000 	mov	r3, #0	; 0x0
  50c884:	e1a00004 	mov	r0, r4
  50c888:	eb09add8 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  50c88c:	e5943000 	ldr	r3, [r4]
  50c890:	e1a00004 	mov	r0, r4
  50c894:	e1a0e00f 	mov	lr, pc
  50c898:	e593f014 	ldr	pc, [r3, #20]
  50c89c:	e1a00004 	mov	r0, r4
  50c8a0:	e3a01002 	mov	r1, #2	; 0x2
  50c8a4:	e3a02000 	mov	r2, #0	; 0x0
  50c8a8:	e5943000 	ldr	r3, [r4]
  50c8ac:	e5947078 	ldr	r7, [r4, #120]
  50c8b0:	e1a0e00f 	mov	lr, pc
  50c8b4:	e593f084 	ldr	pc, [r3, #132]
  50c8b8:	e594c000 	ldr	ip, [r4]
  50c8bc:	e3a03000 	mov	r3, #0	; 0x0
  50c8c0:	e7951006 	ldr	r1, [r5, r6]
  50c8c4:	e1a00004 	mov	r0, r4
  50c8c8:	e58d3000 	str	r3, [sp]
  50c8cc:	e7e070d7 	ubfx	r7, r7, #1, #1
  50c8d0:	e59f309c 	ldr	r3, [pc, #156]	; 50c974 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1a8>
  50c8d4:	e1a02001 	mov	r2, r1
  50c8d8:	e08f3003 	add	r3, pc, r3
  50c8dc:	e1a0e00f 	mov	lr, pc
  50c8e0:	e59cf034 	ldr	pc, [ip, #52]
  50c8e4:	e1a02007 	mov	r2, r7
  50c8e8:	e3a01002 	mov	r1, #2	; 0x2
  50c8ec:	e1a00004 	mov	r0, r4
  50c8f0:	e5943000 	ldr	r3, [r4]
  50c8f4:	e1a0e00f 	mov	lr, pc
  50c8f8:	e593f084 	ldr	pc, [r3, #132]
  50c8fc:	e5943000 	ldr	r3, [r4]
  50c900:	e1a00004 	mov	r0, r4
  50c904:	e1a0e00f 	mov	lr, pc
  50c908:	e593f018 	ldr	pc, [r3, #24]
  50c90c:	e28d000c 	add	r0, sp, #12	; 0xc
  50c910:	e1a01004 	mov	r1, r4
  50c914:	e5943000 	ldr	r3, [r4]
  50c918:	e1a0e00f 	mov	lr, pc
  50c91c:	e593f074 	ldr	pc, [r3, #116]
  50c920:	e59d000c 	ldr	r0, [sp, #12]
  50c924:	e3500000 	cmp	r0, #0	; 0x0
  50c928:	0a000000 	beq	50c930 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x164>
  50c92c:	ebf9f32a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50c930:	e28dd014 	add	sp, sp, #20	; 0x14
  50c934:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  50c938:	e59f0038 	ldr	r0, [pc, #56]	; 50c978 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1ac>
  50c93c:	e3a010a6 	mov	r1, #166	; 0xa6
  50c940:	e59f2034 	ldr	r2, [pc, #52]	; 50c97c <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1b0>
  50c944:	e59f3034 	ldr	r3, [pc, #52]	; 50c980 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x1b4>
  50c948:	e08f0000 	add	r0, pc, r0
  50c94c:	e08f2002 	add	r2, pc, r2
  50c950:	e08f3003 	add	r3, pc, r3
  50c954:	ebf99289 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c958:	e5163004 	ldr	r3, [r6, #-4]
  50c95c:	eaffffb5 	b	50c838 <_ZN11PostEffects24UpdateHDWaterFrameBufferEv+0x6c>
  50c960:	00978cc4 	.word	0x00978cc4
  50c964:	000021e4 	.word	0x000021e4
  50c968:	000028e4 	.word	0x000028e4
  50c96c:	000043fc 	.word	0x000043fc
  50c970:	00002c5c 	.word	0x00002c5c
  50c974:	00b21be8 	.word	0x00b21be8
  50c978:	0081d44c 	.word	0x0081d44c
  50c97c:	008381d8 	.word	0x008381d8
  50c980:	0081d480 	.word	0x0081d480
