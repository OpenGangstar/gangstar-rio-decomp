/* _Z18GetRotationFromTri11TriangleUID
 * GetRotationFromTri(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29886
 * Address: 0x003e2780  Size: 0x404
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRotationFromTri
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29886
 * Status: analysis listing
 */

003e2780 <_Z18GetRotationFromTri11TriangleUID>:
  3e2780:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e2784:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  3e2788:	e1d170b2 	ldrh	r7, [r1, #2]
  3e278c:	eddf7af3 	flds	s15, [pc, #972]
  3e2790:	e59f33d0 	ldr	r3, [pc, #976]	; 3e2b68 <_Z18GetRotationFromTri11TriangleUID+0x3e8>
  3e2794:	e24dd080 	sub	sp, sp, #128	; 0x80
  3e2798:	e5d16002 	ldrb	r6, [r1, #2]
  3e279c:	e1a05001 	mov	r5, r1
  3e27a0:	e79f3003 	ldr	r3, [pc, r3]
  3e27a4:	e1a021a7 	lsr	r2, r7, #3
  3e27a8:	e1d1e0b0 	ldrh	lr, [r1]
  3e27ac:	e1a04000 	mov	r4, r0
  3e27b0:	e593c00c 	ldr	ip, [r3, #12]
  3e27b4:	e0822182 	add	r2, r2, r2, lsl #3
  3e27b8:	e2063007 	and	r3, r6, #7	; 0x7
  3e27bc:	e08c2102 	add	r2, ip, r2, lsl #2
  3e27c0:	e1a08283 	lsl	r8, r3, #5
  3e27c4:	e5922008 	ldr	r2, [r2, #8]
  3e27c8:	e0483103 	sub	r3, r8, r3, lsl #2
  3e27cc:	e1a080ae 	lsr	r8, lr, #1
  3e27d0:	e7923003 	ldr	r3, [r2, r3]
  3e27d4:	e0833288 	add	r3, r3, r8, lsl #5
  3e27d8:	e5d33012 	ldrb	r3, [r3, #18]
  3e27dc:	edcd7a1d 	fsts	s15, [sp, #116]
  3e27e0:	edcd7a1e 	fsts	s15, [sp, #120]
  3e27e4:	edcd7a1f 	fsts	s15, [sp, #124]
  3e27e8:	e7e13253 	ubfx	r3, r3, #4, #2
  3e27ec:	e3530000 	cmp	r3, #0	; 0x0
  3e27f0:	0a0000af 	beq	3e2ab4 <_Z18GetRotationFromTri11TriangleUID+0x334>
  3e27f4:	e3057556 	movw	r7, #21846	; 0x5556
  3e27f8:	e2833001 	add	r3, r3, #1	; 0x1
  3e27fc:	e3457555 	movt	r7, #21845	; 0x5555
  3e2800:	e28d0044 	add	r0, sp, #68	; 0x44
  3e2804:	e0c62397 	smull	r2, r6, r7, r3
  3e2808:	e0866086 	add	r6, r6, r6, lsl #1
  3e280c:	e0666003 	rsb	r6, r6, r3
  3e2810:	e1a02006 	mov	r2, r6
  3e2814:	e2866001 	add	r6, r6, #1	; 0x1
  3e2818:	ebfef5bd 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e281c:	e1a01005 	mov	r1, r5
  3e2820:	e0c73697 	smull	r3, r7, r7, r6
  3e2824:	e28d0038 	add	r0, sp, #56	; 0x38
  3e2828:	e0477fc6 	sub	r7, r7, r6, asr #31
  3e282c:	e0877087 	add	r7, r7, r7, lsl #1
  3e2830:	e0672006 	rsb	r2, r7, r6
  3e2834:	ebfef5b6 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e2838:	eddd7a0f 	flds	s15, [sp, #60]
  3e283c:	ed9d7a12 	flds	s14, [sp, #72]
  3e2840:	eddd6a11 	flds	s13, [sp, #68]
  3e2844:	ee377a67 	fsubs	s14, s14, s15
  3e2848:	eddd7a0e 	flds	s15, [sp, #56]
  3e284c:	ee767ae7 	fsubs	s15, s13, s15
  3e2850:	ed8d7a1e 	fsts	s14, [sp, #120]
  3e2854:	edcd7a1d 	fsts	s15, [sp, #116]
  3e2858:	eef78a00 	fconsts	s17, #112
  3e285c:	e28d0010 	add	r0, sp, #16	; 0x10
  3e2860:	e28d102c 	add	r1, sp, #44	; 0x2c
  3e2864:	e28d2074 	add	r2, sp, #116	; 0x74
  3e2868:	eddf7abc 	flds	s15, [pc, #752]
  3e286c:	edcd7a0d 	fsts	s15, [sp, #52]
  3e2870:	edcd7a1f 	fsts	s15, [sp, #124]
  3e2874:	edcd7a04 	fsts	s15, [sp, #16]
  3e2878:	edcd7a05 	fsts	s15, [sp, #20]
  3e287c:	edcd7a06 	fsts	s15, [sp, #24]
  3e2880:	edcd7a0b 	fsts	s15, [sp, #44]
  3e2884:	edcd8a07 	fsts	s17, [sp, #28]
  3e2888:	edcd8a0c 	fsts	s17, [sp, #48]
  3e288c:	ebfe9aae 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  3e2890:	edddba05 	flds	s23, [sp, #20]
  3e2894:	ee7bdaab 	fadds	s27, s23, s23
  3e2898:	ed9dda07 	flds	s26, [sp, #28]
  3e289c:	ed9d7a04 	flds	s14, [sp, #16]
  3e28a0:	ed9d8a06 	flds	s16, [sp, #24]
  3e28a4:	ee6d7a8d 	fmuls	s15, s27, s26
  3e28a8:	ee37ba07 	fadds	s22, s14, s14
  3e28ac:	ee5b7a08 	fmscs	s15, s22, s16
  3e28b0:	ee786a08 	fadds	s13, s16, s16
  3e28b4:	eef47ae8 	fcmpes	s15, s17
  3e28b8:	ee279a0b 	fmuls	s18, s14, s22
  3e28bc:	eef1fa10 	fmstat
  3e28c0:	ce180a90 	fmrsgt	r0, s17
  3e28c4:	ee66aa8d 	fmuls	s21, s13, s26
  3e28c8:	ee689a26 	fmuls	s19, s16, s13
  3e28cc:	ee2baa2b 	fmuls	s20, s22, s23
  3e28d0:	ca00003f 	bgt	3e29d4 <_Z18GetRotationFromTri11TriangleUID+0x254>
  3e28d4:	eebf7a00 	fconsts	s14, #240
  3e28d8:	eef47ac7 	fcmpes	s15, s14
  3e28dc:	eef1fa10 	fmstat
  3e28e0:	4e170a10 	fmrsmi	r0, s14
  3e28e4:	4a00003a 	bmi	3e29d4 <_Z18GetRotationFromTri11TriangleUID+0x254>
  3e28e8:	ee170a90 	fmrs	r0, s15
  3e28ec:	ed9feb93 	vldr	d14, [pc, #588]	; 3e2b40 <_Z18GetRotationFromTri11TriangleUID+0x3c0>
  3e28f0:	ebfe36e5 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  3e28f4:	ee050a10 	fmsr	s10, r0
  3e28f8:	eeb17a45 	fnegs	s14, s10
  3e28fc:	eeb77ac7 	fcvtds	d7, s14
  3e2900:	ec510b17 	vmov	r0, r1, d7
  3e2904:	ee27cb0e 	fmuld	d12, d7, d14
  3e2908:	ebfe37cf 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  3e290c:	ed9f6b8d 	vldr	d6, [pc, #564]	; 3e2b48 <_Z18GetRotationFromTri11TriangleUID+0x3c8>
  3e2910:	ec410b17 	vmov	d7, r0, r1
  3e2914:	eeb05bc7 	fabsd	d5, d7
  3e2918:	eeb45bc6 	fcmped	d5, d6
  3e291c:	eef1fa10 	fmstat
  3e2920:	ca000034 	bgt	3e29f8 <_Z18GetRotationFromTri11TriangleUID+0x278>
  3e2924:	ee389ac9 	fsubs	s18, s17, s18
  3e2928:	ed9f8b88 	vldr	d8, [pc, #544]	; 3e2b50 <_Z18GetRotationFromTri11TriangleUID+0x3d0>
  3e292c:	ee3aaa6a 	fsubs	s20, s20, s21
  3e2930:	ee799a69 	fsubs	s19, s18, s19
  3e2934:	eeb1aa4a 	fnegs	s20, s20
  3e2938:	eeb75ae9 	fcvtds	d5, s19
  3e293c:	eeb76aca 	fcvtds	d6, s20
  3e2940:	ec532b15 	vmov	r2, r3, d5
  3e2944:	ec510b16 	vmov	r0, r1, d6
  3e2948:	ebfe3735 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  3e294c:	ec410b15 	vmov	d5, r0, r1
  3e2950:	ee257b0e 	fmuld	d7, d5, d14
  3e2954:	eeb5cbc0 	fcmpezd	d12
  3e2958:	eef1fa10 	fmstat
  3e295c:	5a000001 	bpl	3e2968 <_Z18GetRotationFromTri11TriangleUID+0x1e8>
  3e2960:	ed9f6b7c 	vldr	d6, [pc, #496]	; 3e2b58 <_Z18GetRotationFromTri11TriangleUID+0x3d8>
  3e2964:	ee3ccb06 	faddd	d12, d12, d6
  3e2968:	eeb57bc0 	fcmpezd	d7
  3e296c:	eef1fa10 	fmstat
  3e2970:	4a00004c 	bmi	3e2aa8 <_Z18GetRotationFromTri11TriangleUID+0x328>
  3e2974:	eeb77bc7 	fcvtsd	s14, d7
  3e2978:	eddf7a79 	flds	s15, [pc, #484]
  3e297c:	e1a0500d 	mov	r5, sp
  3e2980:	e28d1020 	add	r1, sp, #32	; 0x20
  3e2984:	e1a0000d 	mov	r0, sp
  3e2988:	eeb78bc8 	fcvtsd	s16, d8
  3e298c:	eeb7cbcc 	fcvtsd	s24, d12
  3e2990:	ed8d8a1d 	fsts	s16, [sp, #116]
  3e2994:	eeb17a47 	fnegs	s14, s14
  3e2998:	ed8dca1e 	fsts	s24, [sp, #120]
  3e299c:	ee676a27 	fmuls	s13, s14, s15
  3e29a0:	ed8d7a1f 	fsts	s14, [sp, #124]
  3e29a4:	ee287a27 	fmuls	s14, s16, s15
  3e29a8:	edcd6a0a 	fsts	s13, [sp, #40]
  3e29ac:	ee6c7a27 	fmuls	s15, s24, s15
  3e29b0:	ed8d7a08 	fsts	s14, [sp, #32]
  3e29b4:	edcd7a09 	fsts	s15, [sp, #36]
  3e29b8:	ebfe99f5 	bl	389194 <_ZN6glitch4core10quaternionC1ERKNS0_8vector3dIfEE>
  3e29bc:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  3e29c0:	e884000f 	stm	r4, {r0, r1, r2, r3}
  3e29c4:	e1a00004 	mov	r0, r4
  3e29c8:	e28dd080 	add	sp, sp, #128	; 0x80
  3e29cc:	ecbd8b10 	vldmia	sp!, {d8-d15}
  3e29d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e29d4:	ebfe36ac 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  3e29d8:	ee050a10 	fmsr	s10, r0
  3e29dc:	eeb1ca45 	fnegs	s24, s10
  3e29e0:	eeb7cacc 	fcvtds	d12, s24
  3e29e4:	ec510b1c 	vmov	r0, r1, d12
  3e29e8:	ebfe3797 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  3e29ec:	ed9f6b53 	vldr	d6, [pc, #332]	; 3e2b40 <_Z18GetRotationFromTri11TriangleUID+0x3c0>
  3e29f0:	ee2ccb06 	fmuld	d12, d12, d6
  3e29f4:	ec410b17 	vmov	d7, r0, r1
  3e29f8:	eeb76b00 	fconstd	d6, #112
  3e29fc:	e30c61f8 	movw	r6, #49656	; 0xc1f8
  3e2a00:	e30a75dc 	movw	r7, #42460	; 0xa5dc
  3e2a04:	e3416a63 	movt	r6, #6755	; 0x1a63
  3e2a08:	e344704c 	movt	r7, #16460	; 0x404c
  3e2a0c:	ee86fb07 	fdivd	d15, d6, d7
  3e2a10:	eeb7ea00 	fconsts	s28, #112
  3e2a14:	ee6d7a88 	fmuls	s15, s27, s16
  3e2a18:	ee0beaed 	fnmacs	s28, s23, s27
  3e2a1c:	ee4b7a0d 	fmacs	s15, s22, s26
  3e2a20:	ee3e9a49 	fsubs	s18, s28, s18
  3e2a24:	eeb76ae7 	fcvtds	d6, s15
  3e2a28:	eeb77ac9 	fcvtds	d7, s18
  3e2a2c:	ee2f5b06 	fmuld	d5, d15, d6
  3e2a30:	ee2f6b07 	fmuld	d6, d15, d7
  3e2a34:	ec510b15 	vmov	r0, r1, d5
  3e2a38:	ec532b16 	vmov	r2, r3, d6
  3e2a3c:	ee3aaa2a 	fadds	s20, s20, s21
  3e2a40:	ebfe36f7 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  3e2a44:	ec476b16 	vmov	d6, r6, r7
  3e2a48:	ee3eea69 	fsubs	s28, s28, s19
  3e2a4c:	eeb7aaca 	fcvtds	d10, s20
  3e2a50:	eeb7eace 	fcvtds	d14, s28
  3e2a54:	ec410b15 	vmov	d5, r0, r1
  3e2a58:	ee2f7b0e 	fmuld	d7, d15, d14
  3e2a5c:	ee258b06 	fmuld	d8, d5, d6
  3e2a60:	ec532b17 	vmov	r2, r3, d7
  3e2a64:	ee2f5b0a 	fmuld	d5, d15, d10
  3e2a68:	ec510b15 	vmov	r0, r1, d5
  3e2a6c:	ebfe36ec 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  3e2a70:	eeb58bc0 	fcmpezd	d8
  3e2a74:	e1a02006 	mov	r2, r6
  3e2a78:	e1a03007 	mov	r3, r7
  3e2a7c:	ec432b16 	vmov	d6, r2, r3
  3e2a80:	eef1fa10 	fmstat
  3e2a84:	ec410b15 	vmov	d5, r0, r1
  3e2a88:	ee257b06 	fmuld	d7, d5, d6
  3e2a8c:	5affffb0 	bpl	3e2954 <_Z18GetRotationFromTri11TriangleUID+0x1d4>
  3e2a90:	eeb5cbc0 	fcmpezd	d12
  3e2a94:	ed9f6b2f 	vldr	d6, [pc, #188]	; 3e2b58 <_Z18GetRotationFromTri11TriangleUID+0x3d8>
  3e2a98:	eef1fa10 	fmstat
  3e2a9c:	ee388b06 	faddd	d8, d8, d6
  3e2aa0:	5affffb0 	bpl	3e2968 <_Z18GetRotationFromTri11TriangleUID+0x1e8>
  3e2aa4:	eaffffad 	b	3e2960 <_Z18GetRotationFromTri11TriangleUID+0x1e0>
  3e2aa8:	ed9f6b2a 	vldr	d6, [pc, #168]	; 3e2b58 <_Z18GetRotationFromTri11TriangleUID+0x3d8>
  3e2aac:	ee377b06 	faddd	d7, d7, d6
  3e2ab0:	eaffffaf 	b	3e2974 <_Z18GetRotationFromTri11TriangleUID+0x1f4>
  3e2ab4:	e1a071a7 	lsr	r7, r7, #3
  3e2ab8:	e2066007 	and	r6, r6, #7	; 0x7
  3e2abc:	e1a0e0ae 	lsr	lr, lr, #1
  3e2ac0:	e0877187 	add	r7, r7, r7, lsl #3
  3e2ac4:	e1a03286 	lsl	r3, r6, #5
  3e2ac8:	e08cc107 	add	ip, ip, r7, lsl #2
  3e2acc:	e0436106 	sub	r6, r3, r6, lsl #2
  3e2ad0:	e59c3008 	ldr	r3, [ip, #8]
  3e2ad4:	e7933006 	ldr	r3, [r3, r6]
  3e2ad8:	e083e28e 	add	lr, r3, lr, lsl #5
  3e2adc:	e5de3012 	ldrb	r3, [lr, #18]
  3e2ae0:	e2033003 	and	r3, r3, #3	; 0x3
  3e2ae4:	e2536001 	subs	r6, r3, #1	; 0x1
  3e2ae8:	3a00001f 	bcc	3e2b6c <_Z18GetRotationFromTri11TriangleUID+0x3ec>
  3e2aec:	e3052556 	movw	r2, #21846	; 0x5556
  3e2af0:	e28d005c 	add	r0, sp, #92	; 0x5c
  3e2af4:	e3452555 	movt	r2, #21845	; 0x5555
  3e2af8:	e0c27392 	smull	r7, r2, r2, r3
  3e2afc:	e1a0c082 	lsl	ip, r2, #1
  3e2b00:	e08c2002 	add	r2, ip, r2
  3e2b04:	e0622003 	rsb	r2, r2, r3
  3e2b08:	ebfef501 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e2b0c:	e1a01005 	mov	r1, r5
  3e2b10:	e1a02006 	mov	r2, r6
  3e2b14:	e28d0050 	add	r0, sp, #80	; 0x50
  3e2b18:	ebfef4fd 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e2b1c:	eddd7a15 	flds	s15, [sp, #84]
  3e2b20:	ed9d7a18 	flds	s14, [sp, #96]
  3e2b24:	eddd6a17 	flds	s13, [sp, #92]
  3e2b28:	ee377a67 	fsubs	s14, s14, s15
  3e2b2c:	eddd7a14 	flds	s15, [sp, #80]
  3e2b30:	ee767ae7 	fsubs	s15, s13, s15
  3e2b34:	ed8d7a1e 	fsts	s14, [sp, #120]
  3e2b38:	edcd7a1d 	fsts	s15, [sp, #116]
  3e2b3c:	eaffff45 	b	3e2858 <_Z18GetRotationFromTri11TriangleUID+0xd8>
  3e2b40:	1a63c1f8 	.word	0x1a63c1f8
  3e2b44:	404ca5dc 	.word	0x404ca5dc
  3e2b48:	e2308c3a 	.word	0xe2308c3a
  3e2b4c:	3e45798e 	.word	0x3e45798e
  3e2b50:	00000000 	.word	0x00000000
  3e2b54:	00000000 	.word	0x00000000
  3e2b58:	00000000 	.word	0x00000000
  3e2b5c:	40768000 	.word	0x40768000
  3e2b60:	00000000 	.word	0x00000000
  3e2b64:	3c8efa35 	.word	0x3c8efa35
  3e2b68:	00aa7384 	.word	0x00aa7384
  3e2b6c:	e28d1068 	add	r1, sp, #104	; 0x68
  3e2b70:	edcd7a1c 	fsts	s15, [sp, #112]
  3e2b74:	edcd7a1a 	fsts	s15, [sp, #104]
  3e2b78:	edcd7a1b 	fsts	s15, [sp, #108]
  3e2b7c:	ebfe9984 	bl	389194 <_ZN6glitch4core10quaternionC1ERKNS0_8vector3dIfEE>
  3e2b80:	eaffff8f 	b	3e29c4 <_Z18GetRotationFromTri11TriangleUID+0x244>
