/* _ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE
 * CollisionMesh::setMesh(boost::intrusive_ptr<glitch::scene::IMesh>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16701
 * Address: 0x003e3664  Size: 0xb2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16701
 * Status: analysis listing
 */

003e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>:
  3e3664:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e3668:	ed2d8b02 	vstmdb	sp!, {d8}
  3e366c:	e24dd074 	sub	sp, sp, #116	; 0x74
  3e3670:	e1a04000 	mov	r4, r0
  3e3674:	e58d1038 	str	r1, [sp, #56]
  3e3678:	e5913000 	ldr	r3, [r1]
  3e367c:	e3530000 	cmp	r3, #0	; 0x0
  3e3680:	0a0002b7 	beq	3e4164 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xb00>
  3e3684:	e1a00003 	mov	r0, r3
  3e3688:	e5933000 	ldr	r3, [r3]
  3e368c:	e1a0e00f 	mov	lr, pc
  3e3690:	e593f010 	ldr	pc, [r3, #16]
  3e3694:	e3500000 	cmp	r0, #0	; 0x0
  3e3698:	e58d003c 	str	r0, [sp, #60]
  3e369c:	da00024a 	ble	3e3fcc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x968>
  3e36a0:	e59f3278 	ldr	r3, [pc, #632]	; 3e3920 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2bc>
  3e36a4:	e284100c 	add	r1, r4, #12	; 0xc
  3e36a8:	e2842018 	add	r2, r4, #24	; 0x18
  3e36ac:	e58d101c 	str	r1, [sp, #28]
  3e36b0:	e08f3003 	add	r3, pc, r3
  3e36b4:	e58d302c 	str	r3, [sp, #44]
  3e36b8:	e59f3264 	ldr	r3, [pc, #612]	; 3e3924 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2c0>
  3e36bc:	e28d006c 	add	r0, sp, #108	; 0x6c
  3e36c0:	e58d2028 	str	r2, [sp, #40]
  3e36c4:	e28d1060 	add	r1, sp, #96	; 0x60
  3e36c8:	e08f3003 	add	r3, pc, r3
  3e36cc:	e58d3030 	str	r3, [sp, #48]
  3e36d0:	e3a03000 	mov	r3, #0	; 0x0
  3e36d4:	e58d3014 	str	r3, [sp, #20]
  3e36d8:	e59f3248 	ldr	r3, [pc, #584]	; 3e3928 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2c4>
  3e36dc:	e28d2054 	add	r2, sp, #84	; 0x54
  3e36e0:	e58d0048 	str	r0, [sp, #72]
  3e36e4:	e08f3003 	add	r3, pc, r3
  3e36e8:	e58d1044 	str	r1, [sp, #68]
  3e36ec:	e58d3034 	str	r3, [sp, #52]
  3e36f0:	e58d2040 	str	r2, [sp, #64]
  3e36f4:	e59d0038 	ldr	r0, [sp, #56]
  3e36f8:	e5903000 	ldr	r3, [r0]
  3e36fc:	e3530000 	cmp	r3, #0	; 0x0
  3e3700:	0a000270 	beq	3e40c8 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xa64>
  3e3704:	e1a01003 	mov	r1, r3
  3e3708:	e59d2014 	ldr	r2, [sp, #20]
  3e370c:	e5933000 	ldr	r3, [r3]
  3e3710:	e59d0048 	ldr	r0, [sp, #72]
  3e3714:	e1a0e00f 	mov	lr, pc
  3e3718:	e593f014 	ldr	pc, [r3, #20]
  3e371c:	e59d206c 	ldr	r2, [sp, #108]
  3e3720:	e3520000 	cmp	r2, #0	; 0x0
  3e3724:	e58d200c 	str	r2, [sp, #12]
  3e3728:	0a00024f 	beq	3e406c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xa08>
  3e372c:	e2823004 	add	r3, r2, #4	; 0x4
  3e3730:	e3a01001 	mov	r1, #1	; 0x1
  3e3734:	e1a00003 	mov	r0, r3
  3e3738:	e58d3020 	str	r3, [sp, #32]
  3e373c:	ebfe8d3f 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e3740:	e59d506c 	ldr	r5, [sp, #108]
  3e3744:	e3550000 	cmp	r5, #0	; 0x0
  3e3748:	0a00000c 	beq	3e3780 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x11c>
  3e374c:	e2850004 	add	r0, r5, #4	; 0x4
  3e3750:	e3a01001 	mov	r1, #1	; 0x1
  3e3754:	ebfe8d47 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e3758:	e3500000 	cmp	r0, #0	; 0x0
  3e375c:	1a000007 	bne	3e3780 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x11c>
  3e3760:	e1a00005 	mov	r0, r5
  3e3764:	e5953000 	ldr	r3, [r5]
  3e3768:	e1a0e00f 	mov	lr, pc
  3e376c:	e593f008 	ldr	pc, [r3, #8]
  3e3770:	e1a00005 	mov	r0, r5
  3e3774:	e5953000 	ldr	r3, [r5]
  3e3778:	e1a0e00f 	mov	lr, pc
  3e377c:	e593f004 	ldr	pc, [r3, #4]
  3e3780:	e59d000c 	ldr	r0, [sp, #12]
  3e3784:	e5905008 	ldr	r5, [r0, #8]
  3e3788:	e5906014 	ldr	r6, [r0, #20]
  3e378c:	e3550000 	cmp	r5, #0	; 0x0
  3e3790:	0a000216 	beq	3e3ff0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x98c>
  3e3794:	e1a00005 	mov	r0, r5
  3e3798:	e3a01001 	mov	r1, #1	; 0x1
  3e379c:	ebfe8d27 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e37a0:	e1a00005 	mov	r0, r5
  3e37a4:	e3a01001 	mov	r1, #1	; 0x1
  3e37a8:	e5957008 	ldr	r7, [r5, #8]
  3e37ac:	ebfe8d31 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e37b0:	e3500000 	cmp	r0, #0	; 0x0
  3e37b4:	1a000003 	bne	3e37c8 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x164>
  3e37b8:	e1a00005 	mov	r0, r5
  3e37bc:	eb0d6e15 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  3e37c0:	e1a00005 	mov	r0, r5
  3e37c4:	ebfea3a6 	bl	38c664 <_ZdlPv>
  3e37c8:	e59d100c 	ldr	r1, [sp, #12]
  3e37cc:	e1d132b2 	ldrh	r3, [r1, #34]
  3e37d0:	e3530006 	cmp	r3, #6	; 0x6
  3e37d4:	0a0001ff 	beq	3e3fd8 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x974>
  3e37d8:	e59f014c 	ldr	r0, [pc, #332]	; 3e392c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2c8>
  3e37dc:	e3a03000 	mov	r3, #0	; 0x0
  3e37e0:	e58d3010 	str	r3, [sp, #16]
  3e37e4:	e08f0000 	add	r0, pc, r0
  3e37e8:	eb1485c6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e37ec:	e1a00004 	mov	r0, r4
  3e37f0:	e59d1044 	ldr	r1, [sp, #68]
  3e37f4:	ed9f8a46 	flds	s16, [pc, #280]
  3e37f8:	ed8d8a18 	fsts	s16, [sp, #96]
  3e37fc:	ed8d8a19 	fsts	s16, [sp, #100]
  3e3800:	ed8d8a1a 	fsts	s16, [sp, #104]
  3e3804:	eb00df96 	bl	41b664 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e4c>
  3e3808:	e59d001c 	ldr	r0, [sp, #28]
  3e380c:	e59d1040 	ldr	r1, [sp, #64]
  3e3810:	ed8d8a17 	fsts	s16, [sp, #92]
  3e3814:	ed8d8a15 	fsts	s16, [sp, #84]
  3e3818:	ed8d8a16 	fsts	s16, [sp, #88]
  3e381c:	eb00df90 	bl	41b664 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e4c>
  3e3820:	e5941018 	ldr	r1, [r4, #24]
  3e3824:	e594301c 	ldr	r3, [r4, #28]
  3e3828:	e0613003 	rsb	r3, r1, r3
  3e382c:	e1a03143 	asr	r3, r3, #2
  3e3830:	e0832103 	add	r2, r3, r3, lsl #2
  3e3834:	e0822202 	add	r2, r2, r2, lsl #4
  3e3838:	e0822402 	add	r2, r2, r2, lsl #8
  3e383c:	e0822802 	add	r2, r2, r2, lsl #16
  3e3840:	e0832082 	add	r2, r3, r2, lsl #1
  3e3844:	e3520000 	cmp	r2, #0	; 0x0
  3e3848:	1584101c 	strne	r1, [r4, #28]
  3e384c:	e59d000c 	ldr	r0, [sp, #12]
  3e3850:	e590300c 	ldr	r3, [r0, #12]
  3e3854:	e3530000 	cmp	r3, #0	; 0x0
  3e3858:	0a00020e 	beq	3e4098 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xa34>
  3e385c:	e59d200c 	ldr	r2, [sp, #12]
  3e3860:	e5925008 	ldr	r5, [r2, #8]
  3e3864:	e5932008 	ldr	r2, [r3, #8]
  3e3868:	e3550000 	cmp	r5, #0	; 0x0
  3e386c:	e5903010 	ldr	r3, [r0, #16]
  3e3870:	e0823003 	add	r3, r2, r3
  3e3874:	e58d3024 	str	r3, [sp, #36]
  3e3878:	0a0001e5 	beq	3e4014 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x9b0>
  3e387c:	e1a00005 	mov	r0, r5
  3e3880:	e3a01001 	mov	r1, #1	; 0x1
  3e3884:	ebfe8ced 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e3888:	e5953014 	ldr	r3, [r5, #20]
  3e388c:	e2859014 	add	r9, r5, #20	; 0x14
  3e3890:	e3530000 	cmp	r3, #0	; 0x0
  3e3894:	0a0001ea 	beq	3e4044 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x9e0>
  3e3898:	e5936008 	ldr	r6, [r3, #8]
  3e389c:	e3550000 	cmp	r5, #0	; 0x0
  3e38a0:	e5993004 	ldr	r3, [r9, #4]
  3e38a4:	e0866003 	add	r6, r6, r3
  3e38a8:	0a000008 	beq	3e38d0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x26c>
  3e38ac:	e1a00005 	mov	r0, r5
  3e38b0:	e3a01001 	mov	r1, #1	; 0x1
  3e38b4:	ebfe8cef 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e38b8:	e3500000 	cmp	r0, #0	; 0x0
  3e38bc:	1a000003 	bne	3e38d0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x26c>
  3e38c0:	e1a00005 	mov	r0, r5
  3e38c4:	eb0d6dd3 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  3e38c8:	e1a00005 	mov	r0, r5
  3e38cc:	ebfea364 	bl	38c664 <_ZdlPv>
  3e38d0:	e3570000 	cmp	r7, #0	; 0x0
  3e38d4:	eddf7a0f 	flds	s15, [pc, #60]
  3e38d8:	edc47a0e 	fsts	s15, [r4, #56]
  3e38dc:	edc47a0c 	fsts	s15, [r4, #48]
  3e38e0:	edc47a0d 	fsts	s15, [r4, #52]
  3e38e4:	eddf7a0c 	flds	s15, [pc, #48]
  3e38e8:	edc47a0b 	fsts	s15, [r4, #44]
  3e38ec:	edc47a09 	fsts	s15, [r4, #36]
  3e38f0:	edc47a0a 	fsts	s15, [r4, #40]
  3e38f4:	da00012d 	ble	3e3db0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x74c>
  3e38f8:	e30a1aab 	movw	r1, #43691	; 0xaaab
  3e38fc:	e1d980be 	ldrh	r8, [r9, #14]
  3e3900:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  3e3904:	e3a05000 	mov	r5, #0	; 0x0
  3e3908:	e58d1018 	str	r1, [sp, #24]
  3e390c:	e1a03007 	mov	r3, r7
  3e3910:	ea00005b 	b	3e3a84 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x420>
  3e3914:	00000000 	.word	0x00000000
  3e3918:	ff7fffff 	.word	0xff7fffff
  3e391c:	7f7fffff 	.word	0x7f7fffff
  3e3920:	009467ec 	.word	0x009467ec
  3e3924:	009467d4 	.word	0x009467d4
  3e3928:	009467b8 	.word	0x009467b8
  3e392c:	0094a784 	.word	0x0094a784
  3e3930:	00945d94 	.word	0x00945d94
  3e3934:	00951f20 	.word	0x00951f20
  3e3938:	00945dc8 	.word	0x00945dc8
  3e393c:	00945d6c 	.word	0x00945d6c
  3e3940:	00951ef8 	.word	0x00951ef8
  3e3944:	00945da0 	.word	0x00945da0
  3e3948:	00945d40 	.word	0x00945d40
  3e394c:	0094afc0 	.word	0x0094afc0
  3e3950:	00945d74 	.word	0x00945d74
  3e3954:	00945d14 	.word	0x00945d14
  3e3958:	00951e40 	.word	0x00951e40
  3e395c:	00945d44 	.word	0x00945d44
  3e3960:	00945cec 	.word	0x00945cec
  3e3964:	0094af6c 	.word	0x0094af6c
  3e3968:	00945d20 	.word	0x00945d20
  3e396c:	00945cbc 	.word	0x00945cbc
  3e3970:	00951d9c 	.word	0x00951d9c
  3e3974:	00945cf0 	.word	0x00945cf0
  3e3978:	00945c20 	.word	0x00945c20
  3e397c:	00951d00 	.word	0x00951d00
  3e3980:	00945c54 	.word	0x00945c54
  3e3984:	e3570000 	cmp	r7, #0	; 0x0
  3e3988:	0a000006 	beq	3e39a8 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x344>
  3e398c:	edda7a00 	flds	s15, [sl]
  3e3990:	edc77a00 	fsts	s15, [r7]
  3e3994:	edda7a01 	flds	s15, [sl, #4]
  3e3998:	edc77a01 	fsts	s15, [r7, #4]
  3e399c:	edda7a02 	flds	s15, [sl, #8]
  3e39a0:	edc77a02 	fsts	s15, [r7, #8]
  3e39a4:	e5947004 	ldr	r7, [r4, #4]
  3e39a8:	e287700c 	add	r7, r7, #12	; 0xc
  3e39ac:	e5847004 	str	r7, [r4, #4]
  3e39b0:	e1d980be 	ldrh	r8, [r9, #14]
  3e39b4:	e5947010 	ldr	r7, [r4, #16]
  3e39b8:	e594b014 	ldr	fp, [r4, #20]
  3e39bc:	e0080895 	mul	r8, r5, r8
  3e39c0:	e157000b 	cmp	r7, fp
  3e39c4:	e086a008 	add	sl, r6, r8
  3e39c8:	0a000098 	beq	3e3c30 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x5cc>
  3e39cc:	e3570000 	cmp	r7, #0	; 0x0
  3e39d0:	0a000007 	beq	3e39f4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x390>
  3e39d4:	edda7a00 	flds	s15, [sl]
  3e39d8:	edc77a00 	fsts	s15, [r7]
  3e39dc:	edda7a01 	flds	s15, [sl, #4]
  3e39e0:	edc77a01 	fsts	s15, [r7, #4]
  3e39e4:	edda7a02 	flds	s15, [sl, #8]
  3e39e8:	edc77a02 	fsts	s15, [r7, #8]
  3e39ec:	e5947010 	ldr	r7, [r4, #16]
  3e39f0:	e1a0800a 	mov	r8, sl
  3e39f4:	e287700c 	add	r7, r7, #12	; 0xc
  3e39f8:	e5847010 	str	r7, [r4, #16]
  3e39fc:	e1d920be 	ldrh	r2, [r9, #14]
  3e3a00:	ed946a0c 	flds	s12, [r4, #48]
  3e3a04:	e0020295 	mul	r2, r5, r2
  3e3a08:	e2855001 	add	r5, r5, #1	; 0x1
  3e3a0c:	e0861002 	add	r1, r6, r2
  3e3a10:	edd16a00 	flds	s13, [r1]
  3e3a14:	eef46ac6 	fcmpes	s13, s12
  3e3a18:	ed917a01 	flds	s14, [r1, #4]
  3e3a1c:	ed946a0d 	flds	s12, [r4, #52]
  3e3a20:	edd17a02 	flds	s15, [r1, #8]
  3e3a24:	eef1fa10 	fmstat
  3e3a28:	eeb47ac6 	fcmpes	s14, s12
  3e3a2c:	cdc46a0c 	fstsgt	s13, [r4, #48]
  3e3a30:	ed946a0e 	flds	s12, [r4, #56]
  3e3a34:	eef1fa10 	fmstat
  3e3a38:	eef47ac6 	fcmpes	s15, s12
  3e3a3c:	cd847a0d 	fstsgt	s14, [r4, #52]
  3e3a40:	ed946a09 	flds	s12, [r4, #36]
  3e3a44:	eef1fa10 	fmstat
  3e3a48:	eef46ac6 	fcmpes	s13, s12
  3e3a4c:	cdc47a0e 	fstsgt	s15, [r4, #56]
  3e3a50:	eef1fa10 	fmstat
  3e3a54:	4dc46a09 	fstsmi	s13, [r4, #36]
  3e3a58:	edd46a0a 	flds	s13, [r4, #40]
  3e3a5c:	eeb47ae6 	fcmpes	s14, s13
  3e3a60:	eef1fa10 	fmstat
  3e3a64:	4d847a0a 	fstsmi	s14, [r4, #40]
  3e3a68:	ed947a0b 	flds	s14, [r4, #44]
  3e3a6c:	eef47ac7 	fcmpes	s15, s14
  3e3a70:	eef1fa10 	fmstat
  3e3a74:	4dc47a0b 	fstsmi	s15, [r4, #44]
  3e3a78:	e1530005 	cmp	r3, r5
  3e3a7c:	0a0000cb 	beq	3e3db0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x74c>
  3e3a80:	e1d980be 	ldrh	r8, [r9, #14]
  3e3a84:	e0080895 	mul	r8, r5, r8
  3e3a88:	e9940880 	ldmib	r4, {r7, fp}
  3e3a8c:	e157000b 	cmp	r7, fp
  3e3a90:	e086a008 	add	sl, r6, r8
  3e3a94:	1affffba 	bne	3e3984 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x320>
  3e3a98:	e3a01001 	mov	r1, #1	; 0x1
  3e3a9c:	e59d202c 	ldr	r2, [sp, #44]
  3e3aa0:	e1a00004 	mov	r0, r4
  3e3aa4:	e58d3004 	str	r3, [sp, #4]
  3e3aa8:	eb00a20c 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  3e3aac:	e5941000 	ldr	r1, [r4]
  3e3ab0:	e59d3004 	ldr	r3, [sp, #4]
  3e3ab4:	e0611007 	rsb	r1, r1, r7
  3e3ab8:	e1a01141 	asr	r1, r1, #2
  3e3abc:	e0812101 	add	r2, r1, r1, lsl #2
  3e3ac0:	e0822202 	add	r2, r2, r2, lsl #4
  3e3ac4:	e0822402 	add	r2, r2, r2, lsl #8
  3e3ac8:	e0822802 	add	r2, r2, r2, lsl #16
  3e3acc:	e0812082 	add	r2, r1, r2, lsl #1
  3e3ad0:	e3500000 	cmp	r0, #0	; 0x0
  3e3ad4:	058d004c 	streq	r0, [sp, #76]
  3e3ad8:	01a0c000 	moveq	ip, r0
  3e3adc:	1a000184 	bne	3e40f4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xa90>
  3e3ae0:	e0822082 	add	r2, r2, r2, lsl #1
  3e3ae4:	e09c1102 	adds	r1, ip, r2, lsl #2
  3e3ae8:	0a000007 	beq	3e3b0c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x4a8>
  3e3aec:	e0888006 	add	r8, r8, r6
  3e3af0:	edd87a00 	flds	s15, [r8]
  3e3af4:	ee170a90 	fmrs	r0, s15
  3e3af8:	e78c0102 	str	r0, [ip, r2, lsl #2]
  3e3afc:	edda7a01 	flds	s15, [sl, #4]
  3e3b00:	edc17a01 	fsts	s15, [r1, #4]
  3e3b04:	edda7a02 	flds	s15, [sl, #8]
  3e3b08:	edc17a02 	fsts	s15, [r1, #8]
  3e3b0c:	e5940000 	ldr	r0, [r4]
  3e3b10:	e1570000 	cmp	r7, r0
  3e3b14:	01a0800c 	moveq	r8, ip
  3e3b18:	0a000016 	beq	3e3b78 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x514>
  3e3b1c:	e1a01000 	mov	r1, r0
  3e3b20:	e1a0200c 	mov	r2, ip
  3e3b24:	e3520000 	cmp	r2, #0	; 0x0
  3e3b28:	0a000005 	beq	3e3b44 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x4e0>
  3e3b2c:	edd17a00 	flds	s15, [r1]
  3e3b30:	edc27a00 	fsts	s15, [r2]
  3e3b34:	edd17a01 	flds	s15, [r1, #4]
  3e3b38:	edc27a01 	fsts	s15, [r2, #4]
  3e3b3c:	edd17a02 	flds	s15, [r1, #8]
  3e3b40:	edc27a02 	fsts	s15, [r2, #8]
  3e3b44:	e281100c 	add	r1, r1, #12	; 0xc
  3e3b48:	e282200c 	add	r2, r2, #12	; 0xc
  3e3b4c:	e15b0001 	cmp	fp, r1
  3e3b50:	1afffff3 	bne	3e3b24 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x4c0>
  3e3b54:	e280000c 	add	r0, r0, #12	; 0xc
  3e3b58:	e59d1018 	ldr	r1, [sp, #24]
  3e3b5c:	e060000b 	rsb	r0, r0, fp
  3e3b60:	e1a08120 	lsr	r8, r0, #2
  3e3b64:	e0080891 	mul	r8, r1, r8
  3e3b68:	e3c88103 	bic	r8, r8, #-1073741824	; 0xc0000000
  3e3b6c:	e2888001 	add	r8, r8, #1	; 0x1
  3e3b70:	e0888088 	add	r8, r8, r8, lsl #1
  3e3b74:	e08c8108 	add	r8, ip, r8, lsl #2
  3e3b78:	e5940004 	ldr	r0, [r4, #4]
  3e3b7c:	e288800c 	add	r8, r8, #12	; 0xc
  3e3b80:	e1570000 	cmp	r7, r0
  3e3b84:	0a000016 	beq	3e3be4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x580>
  3e3b88:	e1a01007 	mov	r1, r7
  3e3b8c:	e1a02008 	mov	r2, r8
  3e3b90:	e3520000 	cmp	r2, #0	; 0x0
  3e3b94:	0a000005 	beq	3e3bb0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x54c>
  3e3b98:	edd17a00 	flds	s15, [r1]
  3e3b9c:	edc27a00 	fsts	s15, [r2]
  3e3ba0:	edd17a01 	flds	s15, [r1, #4]
  3e3ba4:	edc27a01 	fsts	s15, [r2, #4]
  3e3ba8:	edd17a02 	flds	s15, [r1, #8]
  3e3bac:	edc27a02 	fsts	s15, [r2, #8]
  3e3bb0:	e281100c 	add	r1, r1, #12	; 0xc
  3e3bb4:	e282200c 	add	r2, r2, #12	; 0xc
  3e3bb8:	e1500001 	cmp	r0, r1
  3e3bbc:	1afffff3 	bne	3e3b90 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x52c>
  3e3bc0:	e287700c 	add	r7, r7, #12	; 0xc
  3e3bc4:	e0672000 	rsb	r2, r7, r0
  3e3bc8:	e59d0018 	ldr	r0, [sp, #24]
  3e3bcc:	e1a02122 	lsr	r2, r2, #2
  3e3bd0:	e0020290 	mul	r2, r0, r2
  3e3bd4:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  3e3bd8:	e2822001 	add	r2, r2, #1	; 0x1
  3e3bdc:	e0822082 	add	r2, r2, r2, lsl #1
  3e3be0:	e0888102 	add	r8, r8, r2, lsl #2
  3e3be4:	e5940000 	ldr	r0, [r4]
  3e3be8:	e3500000 	cmp	r0, #0	; 0x0
  3e3bec:	0a000003 	beq	3e3c00 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x59c>
  3e3bf0:	e3a01000 	mov	r1, #0	; 0x0
  3e3bf4:	e98d1008 	stmib	sp, {r3, ip}
  3e3bf8:	ebfea1e0 	bl	38c380 <_Z10CustomFreePvi>
  3e3bfc:	e99d1008 	ldmib	sp, {r3, ip}
  3e3c00:	e59d104c 	ldr	r1, [sp, #76]
  3e3c04:	e5848004 	str	r8, [r4, #4]
  3e3c08:	e08c2001 	add	r2, ip, r1
  3e3c0c:	e584c000 	str	ip, [r4]
  3e3c10:	e5842008 	str	r2, [r4, #8]
  3e3c14:	e1d980be 	ldrh	r8, [r9, #14]
  3e3c18:	e5947010 	ldr	r7, [r4, #16]
  3e3c1c:	e594b014 	ldr	fp, [r4, #20]
  3e3c20:	e0080895 	mul	r8, r5, r8
  3e3c24:	e157000b 	cmp	r7, fp
  3e3c28:	e086a008 	add	sl, r6, r8
  3e3c2c:	1affff66 	bne	3e39cc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x368>
  3e3c30:	e3a01001 	mov	r1, #1	; 0x1
  3e3c34:	e59d2030 	ldr	r2, [sp, #48]
  3e3c38:	e59d001c 	ldr	r0, [sp, #28]
  3e3c3c:	e58d3004 	str	r3, [sp, #4]
  3e3c40:	eb00a1a6 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  3e3c44:	e594100c 	ldr	r1, [r4, #12]
  3e3c48:	e59d3004 	ldr	r3, [sp, #4]
  3e3c4c:	e0611007 	rsb	r1, r1, r7
  3e3c50:	e1a01141 	asr	r1, r1, #2
  3e3c54:	e0812101 	add	r2, r1, r1, lsl #2
  3e3c58:	e0822202 	add	r2, r2, r2, lsl #4
  3e3c5c:	e0822402 	add	r2, r2, r2, lsl #8
  3e3c60:	e0822802 	add	r2, r2, r2, lsl #16
  3e3c64:	e0812082 	add	r2, r1, r2, lsl #1
  3e3c68:	e3500000 	cmp	r0, #0	; 0x0
  3e3c6c:	058d004c 	streq	r0, [sp, #76]
  3e3c70:	01a0c000 	moveq	ip, r0
  3e3c74:	1a000130 	bne	3e413c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xad8>
  3e3c78:	e0822082 	add	r2, r2, r2, lsl #1
  3e3c7c:	e09c1102 	adds	r1, ip, r2, lsl #2
  3e3c80:	0a000007 	beq	3e3ca4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x640>
  3e3c84:	e0888006 	add	r8, r8, r6
  3e3c88:	edd87a00 	flds	s15, [r8]
  3e3c8c:	ee170a90 	fmrs	r0, s15
  3e3c90:	e78c0102 	str	r0, [ip, r2, lsl #2]
  3e3c94:	edda7a01 	flds	s15, [sl, #4]
  3e3c98:	edc17a01 	fsts	s15, [r1, #4]
  3e3c9c:	edda7a02 	flds	s15, [sl, #8]
  3e3ca0:	edc17a02 	fsts	s15, [r1, #8]
  3e3ca4:	e594000c 	ldr	r0, [r4, #12]
  3e3ca8:	e1570000 	cmp	r7, r0
  3e3cac:	01a0800c 	moveq	r8, ip
  3e3cb0:	0a000016 	beq	3e3d10 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x6ac>
  3e3cb4:	e1a01000 	mov	r1, r0
  3e3cb8:	e1a0200c 	mov	r2, ip
  3e3cbc:	e3520000 	cmp	r2, #0	; 0x0
  3e3cc0:	0a000005 	beq	3e3cdc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x678>
  3e3cc4:	edd17a00 	flds	s15, [r1]
  3e3cc8:	edc27a00 	fsts	s15, [r2]
  3e3ccc:	edd17a01 	flds	s15, [r1, #4]
  3e3cd0:	edc27a01 	fsts	s15, [r2, #4]
  3e3cd4:	edd17a02 	flds	s15, [r1, #8]
  3e3cd8:	edc27a02 	fsts	s15, [r2, #8]
  3e3cdc:	e281100c 	add	r1, r1, #12	; 0xc
  3e3ce0:	e282200c 	add	r2, r2, #12	; 0xc
  3e3ce4:	e15b0001 	cmp	fp, r1
  3e3ce8:	1afffff3 	bne	3e3cbc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x658>
  3e3cec:	e280000c 	add	r0, r0, #12	; 0xc
  3e3cf0:	e59d1018 	ldr	r1, [sp, #24]
  3e3cf4:	e060000b 	rsb	r0, r0, fp
  3e3cf8:	e1a08120 	lsr	r8, r0, #2
  3e3cfc:	e0080891 	mul	r8, r1, r8
  3e3d00:	e3c88103 	bic	r8, r8, #-1073741824	; 0xc0000000
  3e3d04:	e2888001 	add	r8, r8, #1	; 0x1
  3e3d08:	e0888088 	add	r8, r8, r8, lsl #1
  3e3d0c:	e08c8108 	add	r8, ip, r8, lsl #2
  3e3d10:	e5940010 	ldr	r0, [r4, #16]
  3e3d14:	e288800c 	add	r8, r8, #12	; 0xc
  3e3d18:	e1570000 	cmp	r7, r0
  3e3d1c:	0a000016 	beq	3e3d7c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x718>
  3e3d20:	e1a01007 	mov	r1, r7
  3e3d24:	e1a02008 	mov	r2, r8
  3e3d28:	e3520000 	cmp	r2, #0	; 0x0
  3e3d2c:	0a000005 	beq	3e3d48 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x6e4>
  3e3d30:	edd17a00 	flds	s15, [r1]
  3e3d34:	edc27a00 	fsts	s15, [r2]
  3e3d38:	edd17a01 	flds	s15, [r1, #4]
  3e3d3c:	edc27a01 	fsts	s15, [r2, #4]
  3e3d40:	edd17a02 	flds	s15, [r1, #8]
  3e3d44:	edc27a02 	fsts	s15, [r2, #8]
  3e3d48:	e281100c 	add	r1, r1, #12	; 0xc
  3e3d4c:	e282200c 	add	r2, r2, #12	; 0xc
  3e3d50:	e1500001 	cmp	r0, r1
  3e3d54:	1afffff3 	bne	3e3d28 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x6c4>
  3e3d58:	e287700c 	add	r7, r7, #12	; 0xc
  3e3d5c:	e0672000 	rsb	r2, r7, r0
  3e3d60:	e59d0018 	ldr	r0, [sp, #24]
  3e3d64:	e1a02122 	lsr	r2, r2, #2
  3e3d68:	e0020290 	mul	r2, r0, r2
  3e3d6c:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  3e3d70:	e2822001 	add	r2, r2, #1	; 0x1
  3e3d74:	e0822082 	add	r2, r2, r2, lsl #1
  3e3d78:	e0888102 	add	r8, r8, r2, lsl #2
  3e3d7c:	e594000c 	ldr	r0, [r4, #12]
  3e3d80:	e3500000 	cmp	r0, #0	; 0x0
  3e3d84:	0a000003 	beq	3e3d98 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x734>
  3e3d88:	e3a01000 	mov	r1, #0	; 0x0
  3e3d8c:	e98d1008 	stmib	sp, {r3, ip}
  3e3d90:	ebfea17a 	bl	38c380 <_Z10CustomFreePvi>
  3e3d94:	e99d1008 	ldmib	sp, {r3, ip}
  3e3d98:	e59d104c 	ldr	r1, [sp, #76]
  3e3d9c:	e5848010 	str	r8, [r4, #16]
  3e3da0:	e08c2001 	add	r2, ip, r1
  3e3da4:	e584c00c 	str	ip, [r4, #12]
  3e3da8:	e5842014 	str	r2, [r4, #20]
  3e3dac:	eaffff12 	b	3e39fc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x398>
  3e3db0:	e59d2010 	ldr	r2, [sp, #16]
  3e3db4:	e3520000 	cmp	r2, #0	; 0x0
  3e3db8:	da000070 	ble	3e3f80 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x91c>
  3e3dbc:	e082b082 	add	fp, r2, r2, lsl #1
  3e3dc0:	e30a3aab 	movw	r3, #43691	; 0xaaab
  3e3dc4:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  3e3dc8:	e594501c 	ldr	r5, [r4, #28]
  3e3dcc:	e1a0b08b 	lsl	fp, fp, #1
  3e3dd0:	e58d3010 	str	r3, [sp, #16]
  3e3dd4:	e3a06000 	mov	r6, #0	; 0x0
  3e3dd8:	e59d3024 	ldr	r3, [sp, #36]
  3e3ddc:	ea000009 	b	3e3e08 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x7a4>
  3e3de0:	e3550000 	cmp	r5, #0	; 0x0
  3e3de4:	e2866006 	add	r6, r6, #6	; 0x6
  3e3de8:	15859000 	strne	r9, [r5]
  3e3dec:	15858008 	strne	r8, [r5, #8]
  3e3df0:	1585a004 	strne	sl, [r5, #4]
  3e3df4:	1594501c 	ldrne	r5, [r4, #28]
  3e3df8:	e156000b 	cmp	r6, fp
  3e3dfc:	e285500c 	add	r5, r5, #12	; 0xc
  3e3e00:	e584501c 	str	r5, [r4, #28]
  3e3e04:	0a00005d 	beq	3e3f80 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x91c>
  3e3e08:	e1a02003 	mov	r2, r3
  3e3e0c:	e5947020 	ldr	r7, [r4, #32]
  3e3e10:	e1b290b6 	ldrh	r9, [r2, r6]!
  3e3e14:	e1570005 	cmp	r7, r5
  3e3e18:	e1d280b4 	ldrh	r8, [r2, #4]
  3e3e1c:	e1d2a0b2 	ldrh	sl, [r2, #2]
  3e3e20:	1affffee 	bne	3e3de0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x77c>
  3e3e24:	e59d2034 	ldr	r2, [sp, #52]
  3e3e28:	e3a01001 	mov	r1, #1	; 0x1
  3e3e2c:	e59d0028 	ldr	r0, [sp, #40]
  3e3e30:	e58d3004 	str	r3, [sp, #4]
  3e3e34:	eb00a8f9 	bl	40e220 <_ZNKSt6vectorIN13CollisionMesh8TriangleE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  3e3e38:	e5942018 	ldr	r2, [r4, #24]
  3e3e3c:	e59d3004 	ldr	r3, [sp, #4]
  3e3e40:	e0622005 	rsb	r2, r2, r5
  3e3e44:	e1a02142 	asr	r2, r2, #2
  3e3e48:	e0825102 	add	r5, r2, r2, lsl #2
  3e3e4c:	e0855205 	add	r5, r5, r5, lsl #4
  3e3e50:	e0855405 	add	r5, r5, r5, lsl #8
  3e3e54:	e0855805 	add	r5, r5, r5, lsl #16
  3e3e58:	e0825085 	add	r5, r2, r5, lsl #1
  3e3e5c:	e3500000 	cmp	r0, #0	; 0x0
  3e3e60:	058d0024 	streq	r0, [sp, #36]
  3e3e64:	058d0018 	streq	r0, [sp, #24]
  3e3e68:	1a0000ab 	bne	3e411c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xab8>
  3e3e6c:	e0855085 	add	r5, r5, r5, lsl #1
  3e3e70:	e0902105 	adds	r2, r0, r5, lsl #2
  3e3e74:	1582a004 	strne	sl, [r2, #4]
  3e3e78:	15828008 	strne	r8, [r2, #8]
  3e3e7c:	17809105 	strne	r9, [r0, r5, lsl #2]
  3e3e80:	e5945018 	ldr	r5, [r4, #24]
  3e3e84:	e1570005 	cmp	r7, r5
  3e3e88:	059dc018 	ldreq	ip, [sp, #24]
  3e3e8c:	0a000015 	beq	3e3ee8 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x884>
  3e3e90:	e285800c 	add	r8, r5, #12	; 0xc
  3e3e94:	e59d1010 	ldr	r1, [sp, #16]
  3e3e98:	e0688007 	rsb	r8, r8, r7
  3e3e9c:	e1a0a006 	mov	sl, r6
  3e3ea0:	e59d6018 	ldr	r6, [sp, #24]
  3e3ea4:	e3a0c000 	mov	ip, #0	; 0x0
  3e3ea8:	e1a08128 	lsr	r8, r8, #2
  3e3eac:	e0080891 	mul	r8, r1, r8
  3e3eb0:	e3c88103 	bic	r8, r8, #-1073741824	; 0xc0000000
  3e3eb4:	e2888001 	add	r8, r8, #1	; 0x1
  3e3eb8:	e0888088 	add	r8, r8, r8, lsl #1
  3e3ebc:	e1a08108 	lsl	r8, r8, #2
  3e3ec0:	e096e00c 	adds	lr, r6, ip
  3e3ec4:	e085200c 	add	r2, r5, ip
  3e3ec8:	e28cc00c 	add	ip, ip, #12	; 0xc
  3e3ecc:	18920007 	ldmne	r2, {r0, r1, r2}
  3e3ed0:	188e0007 	stmne	lr, {r0, r1, r2}
  3e3ed4:	e15c0008 	cmp	ip, r8
  3e3ed8:	1afffff8 	bne	3e3ec0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x85c>
  3e3edc:	e59d2018 	ldr	r2, [sp, #24]
  3e3ee0:	e1a0600a 	mov	r6, sl
  3e3ee4:	e082c00c 	add	ip, r2, ip
  3e3ee8:	e594801c 	ldr	r8, [r4, #28]
  3e3eec:	e28c500c 	add	r5, ip, #12	; 0xc
  3e3ef0:	e1570008 	cmp	r7, r8
  3e3ef4:	0a000011 	beq	3e3f40 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x8dc>
  3e3ef8:	e1a0e007 	mov	lr, r7
  3e3efc:	e1a0c005 	mov	ip, r5
  3e3f00:	e35c0000 	cmp	ip, #0	; 0x0
  3e3f04:	189e0007 	ldmne	lr, {r0, r1, r2}
  3e3f08:	e28ee00c 	add	lr, lr, #12	; 0xc
  3e3f0c:	188c0007 	stmne	ip, {r0, r1, r2}
  3e3f10:	e158000e 	cmp	r8, lr
  3e3f14:	e28cc00c 	add	ip, ip, #12	; 0xc
  3e3f18:	1afffff8 	bne	3e3f00 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x89c>
  3e3f1c:	e287700c 	add	r7, r7, #12	; 0xc
  3e3f20:	e59d0010 	ldr	r0, [sp, #16]
  3e3f24:	e0672008 	rsb	r2, r7, r8
  3e3f28:	e1a02122 	lsr	r2, r2, #2
  3e3f2c:	e0020290 	mul	r2, r0, r2
  3e3f30:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  3e3f34:	e2822001 	add	r2, r2, #1	; 0x1
  3e3f38:	e0822082 	add	r2, r2, r2, lsl #1
  3e3f3c:	e0855102 	add	r5, r5, r2, lsl #2
  3e3f40:	e5940018 	ldr	r0, [r4, #24]
  3e3f44:	e3500000 	cmp	r0, #0	; 0x0
  3e3f48:	0a000003 	beq	3e3f5c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x8f8>
  3e3f4c:	e3a01000 	mov	r1, #0	; 0x0
  3e3f50:	e58d3004 	str	r3, [sp, #4]
  3e3f54:	ebfea109 	bl	38c380 <_Z10CustomFreePvi>
  3e3f58:	e59d3004 	ldr	r3, [sp, #4]
  3e3f5c:	e59d1018 	ldr	r1, [sp, #24]
  3e3f60:	e2866006 	add	r6, r6, #6	; 0x6
  3e3f64:	e59d0024 	ldr	r0, [sp, #36]
  3e3f68:	e156000b 	cmp	r6, fp
  3e3f6c:	e584501c 	str	r5, [r4, #28]
  3e3f70:	e0812000 	add	r2, r1, r0
  3e3f74:	e5841018 	str	r1, [r4, #24]
  3e3f78:	e5842020 	str	r2, [r4, #32]
  3e3f7c:	1affffa1 	bne	3e3e08 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x7a4>
  3e3f80:	e59d0020 	ldr	r0, [sp, #32]
  3e3f84:	e3a01001 	mov	r1, #1	; 0x1
  3e3f88:	ebfe8b3a 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e3f8c:	e3500000 	cmp	r0, #0	; 0x0
  3e3f90:	1a000007 	bne	3e3fb4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x950>
  3e3f94:	e59d000c 	ldr	r0, [sp, #12]
  3e3f98:	e5903000 	ldr	r3, [r0]
  3e3f9c:	e1a0e00f 	mov	lr, pc
  3e3fa0:	e593f008 	ldr	pc, [r3, #8]
  3e3fa4:	e59d000c 	ldr	r0, [sp, #12]
  3e3fa8:	e5903000 	ldr	r3, [r0]
  3e3fac:	e1a0e00f 	mov	lr, pc
  3e3fb0:	e593f004 	ldr	pc, [r3, #4]
  3e3fb4:	e59d1014 	ldr	r1, [sp, #20]
  3e3fb8:	e59d203c 	ldr	r2, [sp, #60]
  3e3fbc:	e2811001 	add	r1, r1, #1	; 0x1
  3e3fc0:	e58d1014 	str	r1, [sp, #20]
  3e3fc4:	e1520001 	cmp	r2, r1
  3e3fc8:	1afffdc9 	bne	3e36f4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x90>
  3e3fcc:	e28dd074 	add	sp, sp, #116	; 0x74
  3e3fd0:	ecbd8b02 	vldmia	sp!, {d8}
  3e3fd4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e3fd8:	e3053556 	movw	r3, #21846	; 0x5556
  3e3fdc:	e3453555 	movt	r3, #21845	; 0x5555
  3e3fe0:	e0c32693 	smull	r2, r3, r3, r6
  3e3fe4:	e0433fc6 	sub	r3, r3, r6, asr #31
  3e3fe8:	e58d3010 	str	r3, [sp, #16]
  3e3fec:	eafffdfe 	b	3e37ec <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x188>
  3e3ff0:	e51f06c8 	ldr	r0, [pc, #-1736]	; 3e3930 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2cc>
  3e3ff4:	e3a010a6 	mov	r1, #166	; 0xa6
  3e3ff8:	e51f26cc 	ldr	r2, [pc, #-1740]	; 3e3934 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2d0>
  3e3ffc:	e51f36cc 	ldr	r3, [pc, #-1740]	; 3e3938 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2d4>
  3e4000:	e08f0000 	add	r0, pc, r0
  3e4004:	e08f2002 	add	r2, pc, r2
  3e4008:	e08f3003 	add	r3, pc, r3
  3e400c:	ebfe34db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e4010:	eafffde2 	b	3e37a0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x13c>
  3e4014:	e51f06e0 	ldr	r0, [pc, #-1760]	; 3e393c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2d8>
  3e4018:	e3a010a6 	mov	r1, #166	; 0xa6
  3e401c:	e51f26e4 	ldr	r2, [pc, #-1764]	; 3e3940 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2dc>
  3e4020:	e2859014 	add	r9, r5, #20	; 0x14
  3e4024:	e51f36e8 	ldr	r3, [pc, #-1768]	; 3e3944 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2e0>
  3e4028:	e08f0000 	add	r0, pc, r0
  3e402c:	e08f2002 	add	r2, pc, r2
  3e4030:	e08f3003 	add	r3, pc, r3
  3e4034:	ebfe34d1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e4038:	e5953014 	ldr	r3, [r5, #20]
  3e403c:	e3530000 	cmp	r3, #0	; 0x0
  3e4040:	1afffe14 	bne	3e3898 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x234>
  3e4044:	e51f0704 	ldr	r0, [pc, #-1796]	; 3e3948 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2e4>
  3e4048:	e3a010a6 	mov	r1, #166	; 0xa6
  3e404c:	e51f2708 	ldr	r2, [pc, #-1800]	; 3e394c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2e8>
  3e4050:	e51f3708 	ldr	r3, [pc, #-1800]	; 3e3950 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2ec>
  3e4054:	e08f0000 	add	r0, pc, r0
  3e4058:	e08f2002 	add	r2, pc, r2
  3e405c:	e08f3003 	add	r3, pc, r3
  3e4060:	ebfe34c6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e4064:	e5953014 	ldr	r3, [r5, #20]
  3e4068:	eafffe0a 	b	3e3898 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x234>
  3e406c:	e3a03004 	mov	r3, #4	; 0x4
  3e4070:	e51f0724 	ldr	r0, [pc, #-1828]	; 3e3954 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2f0>
  3e4074:	e58d3020 	str	r3, [sp, #32]
  3e4078:	e3a010a6 	mov	r1, #166	; 0xa6
  3e407c:	e51f272c 	ldr	r2, [pc, #-1836]	; 3e3958 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2f4>
  3e4080:	e08f0000 	add	r0, pc, r0
  3e4084:	e51f3730 	ldr	r3, [pc, #-1840]	; 3e395c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2f8>
  3e4088:	e08f2002 	add	r2, pc, r2
  3e408c:	e08f3003 	add	r3, pc, r3
  3e4090:	ebfe34ba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e4094:	eafffdb9 	b	3e3780 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x11c>
  3e4098:	e51f0740 	ldr	r0, [pc, #-1856]	; 3e3960 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2fc>
  3e409c:	e3a010a6 	mov	r1, #166	; 0xa6
  3e40a0:	e51f2744 	ldr	r2, [pc, #-1860]	; 3e3964 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x300>
  3e40a4:	e51f3744 	ldr	r3, [pc, #-1860]	; 3e3968 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x304>
  3e40a8:	e08f0000 	add	r0, pc, r0
  3e40ac:	e08f2002 	add	r2, pc, r2
  3e40b0:	e08f3003 	add	r3, pc, r3
  3e40b4:	ebfe34b1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e40b8:	e59d100c 	ldr	r1, [sp, #12]
  3e40bc:	e1a00001 	mov	r0, r1
  3e40c0:	e591300c 	ldr	r3, [r1, #12]
  3e40c4:	eafffde4 	b	3e385c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1f8>
  3e40c8:	e51f0764 	ldr	r0, [pc, #-1892]	; 3e396c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x308>
  3e40cc:	e3a010a6 	mov	r1, #166	; 0xa6
  3e40d0:	e51f2768 	ldr	r2, [pc, #-1896]	; 3e3970 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x30c>
  3e40d4:	e51f3768 	ldr	r3, [pc, #-1896]	; 3e3974 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x310>
  3e40d8:	e08f0000 	add	r0, pc, r0
  3e40dc:	e08f2002 	add	r2, pc, r2
  3e40e0:	e08f3003 	add	r3, pc, r3
  3e40e4:	ebfe34a5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e40e8:	e59d1038 	ldr	r1, [sp, #56]
  3e40ec:	e5913000 	ldr	r3, [r1]
  3e40f0:	eafffd83 	b	3e3704 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xa0>
  3e40f4:	e0800080 	add	r0, r0, r0, lsl #1
  3e40f8:	e58d2008 	str	r2, [sp, #8]
  3e40fc:	e58d3004 	str	r3, [sp, #4]
  3e4100:	e1a00100 	lsl	r0, r0, #2
  3e4104:	e58d004c 	str	r0, [sp, #76]
  3e4108:	ebfea096 	bl	38c368 <_Z11CustomAllocj>
  3e410c:	e59d3004 	ldr	r3, [sp, #4]
  3e4110:	e59d2008 	ldr	r2, [sp, #8]
  3e4114:	e1a0c000 	mov	ip, r0
  3e4118:	eafffe70 	b	3e3ae0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x47c>
  3e411c:	e0800080 	add	r0, r0, r0, lsl #1
  3e4120:	e58d3004 	str	r3, [sp, #4]
  3e4124:	e1a00100 	lsl	r0, r0, #2
  3e4128:	e58d0024 	str	r0, [sp, #36]
  3e412c:	ebfea08d 	bl	38c368 <_Z11CustomAllocj>
  3e4130:	e59d3004 	ldr	r3, [sp, #4]
  3e4134:	e58d0018 	str	r0, [sp, #24]
  3e4138:	eaffff4b 	b	3e3e6c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x808>
  3e413c:	e0800080 	add	r0, r0, r0, lsl #1
  3e4140:	e58d2008 	str	r2, [sp, #8]
  3e4144:	e58d3004 	str	r3, [sp, #4]
  3e4148:	e1a00100 	lsl	r0, r0, #2
  3e414c:	e58d004c 	str	r0, [sp, #76]
  3e4150:	ebfea084 	bl	38c368 <_Z11CustomAllocj>
  3e4154:	e59d3004 	ldr	r3, [sp, #4]
  3e4158:	e59d2008 	ldr	r2, [sp, #8]
  3e415c:	e1a0c000 	mov	ip, r0
  3e4160:	eafffec4 	b	3e3c78 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x614>
  3e4164:	e51f07f4 	ldr	r0, [pc, #-2036]	; 3e3978 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x314>
  3e4168:	e3a010a6 	mov	r1, #166	; 0xa6
  3e416c:	e51f27f8 	ldr	r2, [pc, #-2040]	; 3e397c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x318>
  3e4170:	e51f37f8 	ldr	r3, [pc, #-2040]	; 3e3980 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x31c>
  3e4174:	e08f0000 	add	r0, pc, r0
  3e4178:	e08f2002 	add	r2, pc, r2
  3e417c:	e08f3003 	add	r3, pc, r3
  3e4180:	ebfe347e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e4184:	e59d0038 	ldr	r0, [sp, #56]
  3e4188:	e5903000 	ldr	r3, [r0]
  3e418c:	eafffd3c 	b	3e3684 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x20>
