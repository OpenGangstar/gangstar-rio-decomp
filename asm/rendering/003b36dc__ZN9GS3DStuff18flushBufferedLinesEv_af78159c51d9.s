/* _ZN9GS3DStuff18flushBufferedLinesEv
 * GS3DStuff::flushBufferedLines()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19690
 * Address: 0x003b36dc  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 19690
 * Status: analysis listing
 */

003b36dc <_ZN9GS3DStuff18flushBufferedLinesEv>:
  3b36dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b36e0:	e24dd024 	sub	sp, sp, #36	; 0x24
  3b36e4:	ebff77b7 	bl	3915c8 <_Z14GetVideoDriverv>
  3b36e8:	e59f61a8 	ldr	r6, [pc, #424]	; 3b3898 <_ZN9GS3DStuff18flushBufferedLinesEv+0x1bc>
  3b36ec:	e59f41a8 	ldr	r4, [pc, #424]	; 3b389c <_ZN9GS3DStuff18flushBufferedLinesEv+0x1c0>
  3b36f0:	e08f6006 	add	r6, pc, r6
  3b36f4:	e7963004 	ldr	r3, [r6, r4]
  3b36f8:	e893000c 	ldm	r3, {r2, r3}
  3b36fc:	e0623003 	rsb	r3, r2, r3
  3b3700:	e1b03123 	lsrs	r3, r3, #2
  3b3704:	e1a07000 	mov	r7, r0
  3b3708:	1a000013 	bne	3b375c <_ZN9GS3DStuff18flushBufferedLinesEv+0x80>
  3b370c:	e59f218c 	ldr	r2, [pc, #396]	; 3b38a0 <_ZN9GS3DStuff18flushBufferedLinesEv+0x1c4>
  3b3710:	e59f318c 	ldr	r3, [pc, #396]	; 3b38a4 <_ZN9GS3DStuff18flushBufferedLinesEv+0x1c8>
  3b3714:	e58d2008 	str	r2, [sp, #8]
  3b3718:	e58d300c 	str	r3, [sp, #12]
  3b371c:	e59d200c 	ldr	r2, [sp, #12]
  3b3720:	e28d1010 	add	r1, sp, #16	; 0x10
  3b3724:	eddf7a5a 	flds	s15, [pc, #360]
  3b3728:	edcd7a06 	fsts	s15, [sp, #24]
  3b372c:	edcd7a04 	fsts	s15, [sp, #16]
  3b3730:	edcd7a05 	fsts	s15, [sp, #20]
  3b3734:	e7960002 	ldr	r0, [r6, r2]
  3b3738:	eb019fc9 	bl	41b664 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e4c>
  3b373c:	e3a00000 	mov	r0, #0	; 0x0
  3b3740:	eb019fd2 	bl	41b690 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e78>
  3b3744:	e59d3008 	ldr	r3, [sp, #8]
  3b3748:	e3a01000 	mov	r1, #0	; 0x0
  3b374c:	e7960003 	ldr	r0, [r6, r3]
  3b3750:	eb019fd7 	bl	41b6b4 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e9c>
  3b3754:	e28dd024 	add	sp, sp, #36	; 0x24
  3b3758:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b375c:	e59080c4 	ldr	r8, [r0, #196]
  3b3760:	e30f3fff 	movw	r3, #65535	; 0xffff
  3b3764:	e1d826b0 	ldrh	r2, [r8, #96]
  3b3768:	e1520003 	cmp	r2, r3
  3b376c:	0a000042 	beq	3b387c <_ZN9GS3DStuff18flushBufferedLinesEv+0x1a0>
  3b3770:	e28d501c 	add	r5, sp, #28	; 0x1c
  3b3774:	e3a03001 	mov	r3, #1	; 0x1
  3b3778:	e1a01008 	mov	r1, r8
  3b377c:	e1a00005 	mov	r0, r5
  3b3780:	eb0e8192 	bl	753dd0 <_ZN6glitch5video24CMaterialRendererManager19getMaterialInstanceEtb>
  3b3784:	e59d301c 	ldr	r3, [sp, #28]
  3b3788:	e3530000 	cmp	r3, #0	; 0x0
  3b378c:	03a020ff 	moveq	r2, #255	; 0xff
  3b3790:	0a000003 	beq	3b37a4 <_ZN9GS3DStuff18flushBufferedLinesEv+0xc8>
  3b3794:	e1a00005 	mov	r0, r5
  3b3798:	eb0104b7 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3b379c:	eb0e60a4 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  3b37a0:	e1a02000 	mov	r2, r0
  3b37a4:	e59fc0f8 	ldr	ip, [pc, #248]	; 3b38a4 <_ZN9GS3DStuff18flushBufferedLinesEv+0x1c8>
  3b37a8:	e1a01005 	mov	r1, r5
  3b37ac:	e59fb0ec 	ldr	fp, [pc, #236]	; 3b38a0 <_ZN9GS3DStuff18flushBufferedLinesEv+0x1c4>
  3b37b0:	e3a03000 	mov	r3, #0	; 0x0
  3b37b4:	e1a00007 	mov	r0, r7
  3b37b8:	e58dc00c 	str	ip, [sp, #12]
  3b37bc:	e58db008 	str	fp, [sp, #8]
  3b37c0:	eb0f120a 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  3b37c4:	e1a00005 	mov	r0, r5
  3b37c8:	e3a05000 	mov	r5, #0	; 0x0
  3b37cc:	eb010494 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3b37d0:	e796300b 	ldr	r3, [r6, fp]
  3b37d4:	e59d200c 	ldr	r2, [sp, #12]
  3b37d8:	e7968004 	ldr	r8, [r6, r4]
  3b37dc:	e1a04005 	mov	r4, r5
  3b37e0:	e5939004 	ldr	r9, [r3, #4]
  3b37e4:	e593e000 	ldr	lr, [r3]
  3b37e8:	e796a002 	ldr	sl, [r6, r2]
  3b37ec:	e06e9009 	rsb	r9, lr, r9
  3b37f0:	e1a090c9 	asr	r9, r9, #1
  3b37f4:	e2499001 	sub	r9, r9, #1	; 0x1
  3b37f8:	e1a09829 	lsr	r9, r9, #16
  3b37fc:	ea00000a 	b	3b382c <_ZN9GS3DStuff18flushBufferedLinesEv+0x150>
  3b3800:	e58d0004 	str	r0, [sp, #4]
  3b3804:	e2844001 	add	r4, r4, #1	; 0x1
  3b3808:	e58db000 	str	fp, [sp]
  3b380c:	e1a00007 	mov	r0, r7
  3b3810:	e12fff3c 	blx	ip
  3b3814:	e1590004 	cmp	r9, r4
  3b3818:	e2855703 	add	r5, r5, #786432	; 0xc0000
  3b381c:	baffffbe 	blt	3b371c <_ZN9GS3DStuff18flushBufferedLinesEv+0x40>
  3b3820:	e59dc008 	ldr	ip, [sp, #8]
  3b3824:	e796300c 	ldr	r3, [r6, ip]
  3b3828:	e593e000 	ldr	lr, [r3]
  3b382c:	e5972000 	ldr	r2, [r7]
  3b3830:	e1540009 	cmp	r4, r9
  3b3834:	e59a1000 	ldr	r1, [sl]
  3b3838:	e3a0b801 	mov	fp, #65536	; 0x10000
  3b383c:	e5983000 	ldr	r3, [r8]
  3b3840:	e3a00902 	mov	r0, #32768	; 0x8000
  3b3844:	e592c020 	ldr	ip, [r2, #32]
  3b3848:	e0811005 	add	r1, r1, r5
  3b384c:	e0833904 	add	r3, r3, r4, lsl #18
  3b3850:	e08e2884 	add	r2, lr, r4, lsl #17
  3b3854:	1affffe9 	bne	3b3800 <_ZN9GS3DStuff18flushBufferedLinesEv+0x124>
  3b3858:	e59db008 	ldr	fp, [sp, #8]
  3b385c:	e796000b 	ldr	r0, [r6, fp]
  3b3860:	e590b004 	ldr	fp, [r0, #4]
  3b3864:	e06eb00b 	rsb	fp, lr, fp
  3b3868:	e1a0b0cb 	asr	fp, fp, #1
  3b386c:	e1a0b80b 	lsl	fp, fp, #16
  3b3870:	e1a008ab 	lsr	r0, fp, #17
  3b3874:	e1a0b82b 	lsr	fp, fp, #16
  3b3878:	eaffffe0 	b	3b3800 <_ZN9GS3DStuff18flushBufferedLinesEv+0x124>
  3b387c:	e3a01000 	mov	r1, #0	; 0x0
  3b3880:	e1a00008 	mov	r0, r8
  3b3884:	e1a02001 	mov	r2, r1
  3b3888:	eb0e80e7 	bl	753c2c <_ZN6glitch5video24CMaterialRendererManager22createMaterialRendererENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  3b388c:	e1a02000 	mov	r2, r0
  3b3890:	eaffffb6 	b	3b3770 <_ZN9GS3DStuff18flushBufferedLinesEv+0x94>
  3b3894:	00000000 	.word	0x00000000
  3b3898:	00ad1db4 	.word	0x00ad1db4
  3b389c:	0000204c 	.word	0x0000204c
  3b38a0:	00000e8c 	.word	0x00000e8c
  3b38a4:	00001528 	.word	0x00001528
