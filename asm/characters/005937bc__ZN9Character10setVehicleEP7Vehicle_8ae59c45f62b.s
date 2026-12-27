/* _ZN9Character10setVehicleEP7Vehicle
 * Character::setVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6269
 * Address: 0x005937bc  Size: 0x3a0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6269
 * Status: analysis listing
 */

005937bc <_ZN9Character10setVehicleEP7Vehicle>:
  5937bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5937c0:	e1a06000 	mov	r6, r0
  5937c4:	e5900024 	ldr	r0, [r0, #36]
  5937c8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5937cc:	e5861884 	str	r1, [r6, #2180]
  5937d0:	e3500000 	cmp	r0, #0	; 0x0
  5937d4:	0a000059 	beq	593940 <_ZN9Character10setVehicleEP7Vehicle+0x184>
  5937d8:	e28da00c 	add	sl, sp, #12	; 0xc
  5937dc:	e3061164 	movw	r1, #24932	; 0x6164
  5937e0:	e3471365 	movt	r1, #29541	; 0x7365
  5937e4:	e1a0200a 	mov	r2, sl
  5937e8:	e3a03000 	mov	r3, #0	; 0x0
  5937ec:	e58d3014 	str	r3, [sp, #20]
  5937f0:	e58d300c 	str	r3, [sp, #12]
  5937f4:	e58d3010 	str	r3, [sp, #16]
  5937f8:	eb04148c 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  5937fc:	e5968884 	ldr	r8, [r6, #2180]
  593800:	e3580000 	cmp	r8, #0	; 0x0
  593804:	0a00000a 	beq	593834 <_ZN9Character10setVehicleEP7Vehicle+0x78>
  593808:	e5983050 	ldr	r3, [r8, #80]
  59380c:	e59f2308 	ldr	r2, [pc, #776]	; 593b1c <_ZN9Character10setVehicleEP7Vehicle+0x360>
  593810:	e79f2002 	ldr	r2, [pc, r2]
  593814:	e1a01303 	lsl	r1, r3, #6
  593818:	e5922010 	ldr	r2, [r2, #16]
  59381c:	e0413183 	sub	r3, r1, r3, lsl #3
  593820:	e0823003 	add	r3, r2, r3
  593824:	e5938010 	ldr	r8, [r3, #16]
  593828:	e3580006 	cmp	r8, #6	; 0x6
  59382c:	13a08000 	movne	r8, #0	; 0x0
  593830:	03a08001 	moveq	r8, #1	; 0x1
  593834:	e59d400c 	ldr	r4, [sp, #12]
  593838:	e59d3010 	ldr	r3, [sp, #16]
  59383c:	e0643003 	rsb	r3, r4, r3
  593840:	e1b03123 	lsrs	r3, r3, #2
  593844:	0a00003f 	beq	593948 <_ZN9Character10setVehicleEP7Vehicle+0x18c>
  593848:	e3580000 	cmp	r8, #0	; 0x0
  59384c:	1a000088 	bne	593a74 <_ZN9Character10setVehicleEP7Vehicle+0x2b8>
  593850:	e59f92c8 	ldr	r9, [pc, #712]	; 593b20 <_ZN9Character10setVehicleEP7Vehicle+0x364>
  593854:	e1a07008 	mov	r7, r8
  593858:	e59fb2c4 	ldr	fp, [pc, #708]	; 593b24 <_ZN9Character10setVehicleEP7Vehicle+0x368>
  59385c:	e1a05008 	mov	r5, r8
  593860:	e59f32c0 	ldr	r3, [pc, #704]	; 593b28 <_ZN9Character10setVehicleEP7Vehicle+0x36c>
  593864:	e08f9009 	add	r9, pc, r9
  593868:	e08fb00b 	add	fp, pc, fp
  59386c:	e08f3003 	add	r3, pc, r3
  593870:	e58d3004 	str	r3, [sp, #4]
  593874:	ea00000a 	b	5938a4 <_ZN9Character10setVehicleEP7Vehicle+0xe8>
  593878:	e1a00003 	mov	r0, r3
  59387c:	e3a01000 	mov	r1, #0	; 0x0
  593880:	e5933000 	ldr	r3, [r3]
  593884:	e1a07005 	mov	r7, r5
  593888:	e1a0e00f 	mov	lr, pc
  59388c:	e593f0d4 	ldr	pc, [r3, #212]
  593890:	e59d400c 	ldr	r4, [sp, #12]
  593894:	e59d3010 	ldr	r3, [sp, #16]
  593898:	e0643003 	rsb	r3, r4, r3
  59389c:	e1550143 	cmp	r5, r3, asr #2
  5938a0:	2a000028 	bcs	593948 <_ZN9Character10setVehicleEP7Vehicle+0x18c>
  5938a4:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  5938a8:	e2855001 	add	r5, r5, #1	; 0x1
  5938ac:	e3530000 	cmp	r3, #0	; 0x0
  5938b0:	1afffff0 	bne	593878 <_ZN9Character10setVehicleEP7Vehicle+0xbc>
  5938b4:	e59d3004 	ldr	r3, [sp, #4]
  5938b8:	e1a00009 	mov	r0, r9
  5938bc:	e3a010a6 	mov	r1, #166	; 0xa6
  5938c0:	e1a0200b 	mov	r2, fp
  5938c4:	ebf776ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5938c8:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  5938cc:	eaffffe9 	b	593878 <_ZN9Character10setVehicleEP7Vehicle+0xbc>
  5938d0:	e1570004 	cmp	r7, r4
  5938d4:	e1a00004 	mov	r0, r4
  5938d8:	0a000015 	beq	593934 <_ZN9Character10setVehicleEP7Vehicle+0x178>
  5938dc:	e4945004 	ldr	r5, [r4], #4
  5938e0:	e3a01001 	mov	r1, #1	; 0x1
  5938e4:	e3550000 	cmp	r5, #0	; 0x0
  5938e8:	0a00000e 	beq	593928 <_ZN9Character10setVehicleEP7Vehicle+0x16c>
  5938ec:	e5953000 	ldr	r3, [r5]
  5938f0:	e513800c 	ldr	r8, [r3, #-12]
  5938f4:	e0856008 	add	r6, r5, r8
  5938f8:	e2860004 	add	r0, r6, #4	; 0x4
  5938fc:	ebf7ccdd 	bl	386c78 <__aeabi_uwrite8+0x648>
  593900:	e3500000 	cmp	r0, #0	; 0x0
  593904:	1a000007 	bne	593928 <_ZN9Character10setVehicleEP7Vehicle+0x16c>
  593908:	e1a00006 	mov	r0, r6
  59390c:	e7953008 	ldr	r3, [r5, r8]
  593910:	e1a0e00f 	mov	lr, pc
  593914:	e593f008 	ldr	pc, [r3, #8]
  593918:	e7953008 	ldr	r3, [r5, r8]
  59391c:	e1a00006 	mov	r0, r6
  593920:	e1a0e00f 	mov	lr, pc
  593924:	e593f004 	ldr	pc, [r3, #4]
  593928:	e1570004 	cmp	r7, r4
  59392c:	1affffea 	bne	5938dc <_ZN9Character10setVehicleEP7Vehicle+0x120>
  593930:	e59d000c 	ldr	r0, [sp, #12]
  593934:	e3500000 	cmp	r0, #0	; 0x0
  593938:	0a000000 	beq	593940 <_ZN9Character10setVehicleEP7Vehicle+0x184>
  59393c:	ebf7e2ee 	bl	38c4fc <_Z10GlitchFreePv>
  593940:	e28dd01c 	add	sp, sp, #28	; 0x1c
  593944:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  593948:	e5960024 	ldr	r0, [r6, #36]
  59394c:	e3500000 	cmp	r0, #0	; 0x0
  593950:	0a000067 	beq	593af4 <_ZN9Character10setVehicleEP7Vehicle+0x338>
  593954:	e3061164 	movw	r1, #24932	; 0x6164
  593958:	e1a0200a 	mov	r2, sl
  59395c:	e3441d65 	movt	r1, #19813	; 0x4d65
  593960:	eb041432 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  593964:	e59d7010 	ldr	r7, [sp, #16]
  593968:	e59d400c 	ldr	r4, [sp, #12]
  59396c:	e0643007 	rsb	r3, r4, r7
  593970:	e1b03123 	lsrs	r3, r3, #2
  593974:	0affffd5 	beq	5938d0 <_ZN9Character10setVehicleEP7Vehicle+0x114>
  593978:	e3580000 	cmp	r8, #0	; 0x0
  59397c:	1a00001d 	bne	5939f8 <_ZN9Character10setVehicleEP7Vehicle+0x23c>
  593980:	e59f61a4 	ldr	r6, [pc, #420]	; 593b2c <_ZN9Character10setVehicleEP7Vehicle+0x370>
  593984:	e1a05008 	mov	r5, r8
  593988:	e59fa1a0 	ldr	sl, [pc, #416]	; 593b30 <_ZN9Character10setVehicleEP7Vehicle+0x374>
  59398c:	e59f91a0 	ldr	r9, [pc, #416]	; 593b34 <_ZN9Character10setVehicleEP7Vehicle+0x378>
  593990:	e08f6006 	add	r6, pc, r6
  593994:	e08fa00a 	add	sl, pc, sl
  593998:	e08f9009 	add	r9, pc, r9
  59399c:	ea00000a 	b	5939cc <_ZN9Character10setVehicleEP7Vehicle+0x210>
  5939a0:	e1a00003 	mov	r0, r3
  5939a4:	e3a01000 	mov	r1, #0	; 0x0
  5939a8:	e5933000 	ldr	r3, [r3]
  5939ac:	e1a08005 	mov	r8, r5
  5939b0:	e1a0e00f 	mov	lr, pc
  5939b4:	e593f0d4 	ldr	pc, [r3, #212]
  5939b8:	e59d7010 	ldr	r7, [sp, #16]
  5939bc:	e59d400c 	ldr	r4, [sp, #12]
  5939c0:	e0643007 	rsb	r3, r4, r7
  5939c4:	e1550143 	cmp	r5, r3, asr #2
  5939c8:	2affffc0 	bcs	5938d0 <_ZN9Character10setVehicleEP7Vehicle+0x114>
  5939cc:	e7943108 	ldr	r3, [r4, r8, lsl #2]
  5939d0:	e2855001 	add	r5, r5, #1	; 0x1
  5939d4:	e3530000 	cmp	r3, #0	; 0x0
  5939d8:	1afffff0 	bne	5939a0 <_ZN9Character10setVehicleEP7Vehicle+0x1e4>
  5939dc:	e1a03009 	mov	r3, r9
  5939e0:	e1a00006 	mov	r0, r6
  5939e4:	e3a010a6 	mov	r1, #166	; 0xa6
  5939e8:	e1a0200a 	mov	r2, sl
  5939ec:	ebf77663 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5939f0:	e7943108 	ldr	r3, [r4, r8, lsl #2]
  5939f4:	eaffffe9 	b	5939a0 <_ZN9Character10setVehicleEP7Vehicle+0x1e4>
  5939f8:	e59f8138 	ldr	r8, [pc, #312]	; 593b38 <_ZN9Character10setVehicleEP7Vehicle+0x37c>
  5939fc:	e3a06000 	mov	r6, #0	; 0x0
  593a00:	e59fa134 	ldr	sl, [pc, #308]	; 593b3c <_ZN9Character10setVehicleEP7Vehicle+0x380>
  593a04:	e1a05006 	mov	r5, r6
  593a08:	e59f9130 	ldr	r9, [pc, #304]	; 593b40 <_ZN9Character10setVehicleEP7Vehicle+0x384>
  593a0c:	e08f8008 	add	r8, pc, r8
  593a10:	e08fa00a 	add	sl, pc, sl
  593a14:	e08f9009 	add	r9, pc, r9
  593a18:	ea00000a 	b	593a48 <_ZN9Character10setVehicleEP7Vehicle+0x28c>
  593a1c:	e1a00003 	mov	r0, r3
  593a20:	e3a01096 	mov	r1, #150	; 0x96
  593a24:	e5933000 	ldr	r3, [r3]
  593a28:	e1a06005 	mov	r6, r5
  593a2c:	e1a0e00f 	mov	lr, pc
  593a30:	e593f0d4 	ldr	pc, [r3, #212]
  593a34:	e59d7010 	ldr	r7, [sp, #16]
  593a38:	e59d400c 	ldr	r4, [sp, #12]
  593a3c:	e0643007 	rsb	r3, r4, r7
  593a40:	e1550143 	cmp	r5, r3, asr #2
  593a44:	2affffa1 	bcs	5938d0 <_ZN9Character10setVehicleEP7Vehicle+0x114>
  593a48:	e7943106 	ldr	r3, [r4, r6, lsl #2]
  593a4c:	e2855001 	add	r5, r5, #1	; 0x1
  593a50:	e3530000 	cmp	r3, #0	; 0x0
  593a54:	1afffff0 	bne	593a1c <_ZN9Character10setVehicleEP7Vehicle+0x260>
  593a58:	e1a03009 	mov	r3, r9
  593a5c:	e1a00008 	mov	r0, r8
  593a60:	e3a010a6 	mov	r1, #166	; 0xa6
  593a64:	e1a0200a 	mov	r2, sl
  593a68:	ebf77644 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593a6c:	e7943106 	ldr	r3, [r4, r6, lsl #2]
  593a70:	eaffffe9 	b	593a1c <_ZN9Character10setVehicleEP7Vehicle+0x260>
  593a74:	e59f90c8 	ldr	r9, [pc, #200]	; 593b44 <_ZN9Character10setVehicleEP7Vehicle+0x388>
  593a78:	e3a07000 	mov	r7, #0	; 0x0
  593a7c:	e59fb0c4 	ldr	fp, [pc, #196]	; 593b48 <_ZN9Character10setVehicleEP7Vehicle+0x38c>
  593a80:	e1a05007 	mov	r5, r7
  593a84:	e59f30c0 	ldr	r3, [pc, #192]	; 593b4c <_ZN9Character10setVehicleEP7Vehicle+0x390>
  593a88:	e08f9009 	add	r9, pc, r9
  593a8c:	e08fb00b 	add	fp, pc, fp
  593a90:	e08f3003 	add	r3, pc, r3
  593a94:	e58d3004 	str	r3, [sp, #4]
  593a98:	ea00000a 	b	593ac8 <_ZN9Character10setVehicleEP7Vehicle+0x30c>
  593a9c:	e1a00003 	mov	r0, r3
  593aa0:	e3a01096 	mov	r1, #150	; 0x96
  593aa4:	e5933000 	ldr	r3, [r3]
  593aa8:	e1a07005 	mov	r7, r5
  593aac:	e1a0e00f 	mov	lr, pc
  593ab0:	e593f0d4 	ldr	pc, [r3, #212]
  593ab4:	e59d400c 	ldr	r4, [sp, #12]
  593ab8:	e59d3010 	ldr	r3, [sp, #16]
  593abc:	e0643003 	rsb	r3, r4, r3
  593ac0:	e1550143 	cmp	r5, r3, asr #2
  593ac4:	2affff9f 	bcs	593948 <_ZN9Character10setVehicleEP7Vehicle+0x18c>
  593ac8:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  593acc:	e2855001 	add	r5, r5, #1	; 0x1
  593ad0:	e3530000 	cmp	r3, #0	; 0x0
  593ad4:	1afffff0 	bne	593a9c <_ZN9Character10setVehicleEP7Vehicle+0x2e0>
  593ad8:	e59d3004 	ldr	r3, [sp, #4]
  593adc:	e1a00009 	mov	r0, r9
  593ae0:	e3a010a6 	mov	r1, #166	; 0xa6
  593ae4:	e1a0200b 	mov	r2, fp
  593ae8:	ebf77624 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593aec:	e7943107 	ldr	r3, [r4, r7, lsl #2]
  593af0:	eaffffe9 	b	593a9c <_ZN9Character10setVehicleEP7Vehicle+0x2e0>
  593af4:	e59f0054 	ldr	r0, [pc, #84]	; 593b50 <_ZN9Character10setVehicleEP7Vehicle+0x394>
  593af8:	e3a010a6 	mov	r1, #166	; 0xa6
  593afc:	e59f2050 	ldr	r2, [pc, #80]	; 593b54 <_ZN9Character10setVehicleEP7Vehicle+0x398>
  593b00:	e59f3050 	ldr	r3, [pc, #80]	; 593b58 <_ZN9Character10setVehicleEP7Vehicle+0x39c>
  593b04:	e08f0000 	add	r0, pc, r0
  593b08:	e08f2002 	add	r2, pc, r2
  593b0c:	e08f3003 	add	r3, pc, r3
  593b10:	ebf7761a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593b14:	e5960024 	ldr	r0, [r6, #36]
  593b18:	eaffff8d 	b	593954 <_ZN9Character10setVehicleEP7Vehicle+0x198>
  593b1c:	008f5294 	.word	0x008f5294
  593b20:	00796530 	.word	0x00796530
  593b24:	007bc118 	.word	0x007bc118
  593b28:	00796564 	.word	0x00796564
  593b2c:	00796404 	.word	0x00796404
  593b30:	007bbfec 	.word	0x007bbfec
  593b34:	00796438 	.word	0x00796438
  593b38:	00796388 	.word	0x00796388
  593b3c:	007bbf70 	.word	0x007bbf70
  593b40:	007963bc 	.word	0x007963bc
  593b44:	0079630c 	.word	0x0079630c
  593b48:	007bbef4 	.word	0x007bbef4
  593b4c:	00796340 	.word	0x00796340
  593b50:	00796290 	.word	0x00796290
  593b54:	007bbe78 	.word	0x007bbe78
  593b58:	007962c4 	.word	0x007962c4
