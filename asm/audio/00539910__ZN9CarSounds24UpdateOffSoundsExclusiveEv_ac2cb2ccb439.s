/* _ZN9CarSounds24UpdateOffSoundsExclusiveEv
 * CarSounds::UpdateOffSoundsExclusive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18339
 * Address: 0x00539910  Size: 0x3f0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18339
 * Status: analysis listing
 */

00539910 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv>:
  539910:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  539914:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  539918:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  53991c:	e1a04000 	mov	r4, r0
  539920:	eb0f5b6c 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  539924:	e59f13cc 	ldr	r1, [pc, #972]	; 539cf8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3e8>
  539928:	e5942058 	ldr	r2, [r4, #88]
  53992c:	e5943054 	ldr	r3, [r4, #84]
  539930:	e08f1001 	add	r1, pc, r1
  539934:	e58d100c 	str	r1, [sp, #12]
  539938:	e1520003 	cmp	r2, r3
  53993c:	e1a07000 	mov	r7, r0
  539940:	0a0000a6 	beq	539be0 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2d0>
  539944:	e3530000 	cmp	r3, #0	; 0x0
  539948:	1a0000a2 	bne	539bd8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2c8>
  53994c:	e3a03001 	mov	r3, #1	; 0x1
  539950:	e3a025fa 	mov	r2, #1048576000	; 0x3e800000
  539954:	e5843718 	str	r3, [r4, #1816]
  539958:	e58d2028 	str	r2, [sp, #40]
  53995c:	e59433e4 	ldr	r3, [r4, #996]
  539960:	e2841c07 	add	r1, r4, #1792	; 0x700
  539964:	edd47a03 	flds	s15, [r4, #12]
  539968:	e2811008 	add	r1, r1, #8	; 0x8
  53996c:	e3530000 	cmp	r3, #0	; 0x0
  539970:	ed917a00 	flds	s14, [r1]
  539974:	ee678a27 	fmuls	s17, s14, s15
  539978:	da00009b 	ble	539bec <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2dc>
  53997c:	e59f1378 	ldr	r1, [pc, #888]	; 539cfc <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3ec>
  539980:	e3a02000 	mov	r2, #0	; 0x0
  539984:	e3a0a004 	mov	sl, #4	; 0x4
  539988:	e58d2010 	str	r2, [sp, #16]
  53998c:	e3a05000 	mov	r5, #0	; 0x0
  539990:	e2842018 	add	r2, r4, #24	; 0x18
  539994:	e58d1024 	str	r1, [sp, #36]
  539998:	ed9f9ad5 	flds	s18, [pc, #852]
  53999c:	e58d202c 	str	r2, [sp, #44]
  5399a0:	e28d1030 	add	r1, sp, #48	; 0x30
  5399a4:	e28d2058 	add	r2, sp, #88	; 0x58
  5399a8:	e58d1020 	str	r1, [sp, #32]
  5399ac:	e58d201c 	str	r2, [sp, #28]
  5399b0:	e1a08007 	mov	r8, r7
  5399b4:	ea000024 	b	539a4c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x13c>
  5399b8:	e59d1008 	ldr	r1, [sp, #8]
  5399bc:	e5943048 	ldr	r3, [r4, #72]
  5399c0:	e06b2001 	rsb	r2, fp, r1
  5399c4:	e1520003 	cmp	r2, r3
  5399c8:	ca000002 	bgt	5399d8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0xc8>
  5399cc:	e087b00b 	add	fp, r7, fp
  5399d0:	e15b0003 	cmp	fp, r3
  5399d4:	aa00003a 	bge	539ac4 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x1b4>
  5399d8:	e1a00008 	mov	r0, r8
  5399dc:	e1a01006 	mov	r1, r6
  5399e0:	e3a02000 	mov	r2, #0	; 0x0
  5399e4:	eb0f5e10 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  5399e8:	e59d100c 	ldr	r1, [sp, #12]
  5399ec:	e59d2024 	ldr	r2, [sp, #36]
  5399f0:	e1a00006 	mov	r0, r6
  5399f4:	e7913002 	ldr	r3, [r1, r2]
  5399f8:	e3e02000 	mvn	r2, #0	; 0x0
  5399fc:	e59d101c 	ldr	r1, [sp, #28]
  539a00:	e2833008 	add	r3, r3, #8	; 0x8
  539a04:	e58d3058 	str	r3, [sp, #88]
  539a08:	e3e03000 	mvn	r3, #0	; 0x0
  539a0c:	e1cd26f0 	strd	r2, [sp, #96]
  539a10:	e3a03000 	mov	r3, #0	; 0x0
  539a14:	e58d3068 	str	r3, [sp, #104]
  539a18:	e58d306c 	str	r3, [sp, #108]
  539a1c:	e58d3070 	str	r3, [sp, #112]
  539a20:	e58d3074 	str	r3, [sp, #116]
  539a24:	e58d3078 	str	r3, [sp, #120]
  539a28:	eb0f7bd5 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539a2c:	e59d001c 	ldr	r0, [sp, #28]
  539a30:	eb0f7b70 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539a34:	e59433e4 	ldr	r3, [r4, #996]
  539a38:	e2855001 	add	r5, r5, #1	; 0x1
  539a3c:	e28aa004 	add	sl, sl, #4	; 0x4
  539a40:	e58d7010 	str	r7, [sp, #16]
  539a44:	e1530005 	cmp	r3, r5
  539a48:	da000067 	ble	539bec <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2dc>
  539a4c:	e5942710 	ldr	r2, [r4, #1808]
  539a50:	e2433001 	sub	r3, r3, #1	; 0x1
  539a54:	e1a09105 	lsl	r9, r5, #2
  539a58:	e5941714 	ldr	r1, [r4, #1812]
  539a5c:	e1530005 	cmp	r3, r5
  539a60:	e0896005 	add	r6, r9, r5
  539a64:	e7923105 	ldr	r3, [r2, r5, lsl #2]
  539a68:	e1a00008 	mov	r0, r8
  539a6c:	e1a06186 	lsl	r6, r6, #3
  539a70:	e2866e57 	add	r6, r6, #1392	; 0x570
  539a74:	e58d3008 	str	r3, [sp, #8]
  539a78:	e2866008 	add	r6, r6, #8	; 0x8
  539a7c:	e7917105 	ldr	r7, [r1, r5, lsl #2]
  539a80:	e0846006 	add	r6, r4, r6
  539a84:	d5941044 	ldrle	r1, [r4, #68]
  539a88:	c792200a 	ldrgt	r2, [r2, sl]
  539a8c:	d58d1018 	strle	r1, [sp, #24]
  539a90:	e1a01006 	mov	r1, r6
  539a94:	c58d2018 	strgt	r2, [sp, #24]
  539a98:	e594b050 	ldr	fp, [r4, #80]
  539a9c:	eb0f5e4d 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539aa0:	e3500000 	cmp	r0, #0	; 0x0
  539aa4:	e58d0014 	str	r0, [sp, #20]
  539aa8:	1affffc2 	bne	5399b8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0xa8>
  539aac:	e5943048 	ldr	r3, [r4, #72]
  539ab0:	e59d1008 	ldr	r1, [sp, #8]
  539ab4:	e1510003 	cmp	r1, r3
  539ab8:	caffffdd 	bgt	539a34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x124>
  539abc:	e1570003 	cmp	r7, r3
  539ac0:	baffffdb 	blt	539a34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x124>
  539ac4:	e1a00008 	mov	r0, r8
  539ac8:	e1a01006 	mov	r1, r6
  539acc:	eb0f5e33 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  539ad0:	e250c000 	subs	ip, r0, #0	; 0x0
  539ad4:	1a000018 	bne	539b3c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x22c>
  539ad8:	e5d4e014 	ldrb	lr, [r4, #20]
  539adc:	e35e0000 	cmp	lr, #0	; 0x0
  539ae0:	0a000044 	beq	539bf8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2e8>
  539ae4:	e0892005 	add	r2, r9, r5
  539ae8:	e594303c 	ldr	r3, [r4, #60]
  539aec:	e59d0020 	ldr	r0, [sp, #32]
  539af0:	e1a01008 	mov	r1, r8
  539af4:	e0842182 	add	r2, r4, r2, lsl #3
  539af8:	e58dc000 	str	ip, [sp]
  539afc:	e2822ffa 	add	r2, r2, #1000	; 0x3e8
  539b00:	eb0f5d39 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  539b04:	e59d1020 	ldr	r1, [sp, #32]
  539b08:	e1a00006 	mov	r0, r6
  539b0c:	eb0f7b9c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539b10:	e59d0020 	ldr	r0, [sp, #32]
  539b14:	eb0f7b37 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539b18:	e1a00008 	mov	r0, r8
  539b1c:	e1a01006 	mov	r1, r6
  539b20:	eb0f5e1e 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  539b24:	e3500000 	cmp	r0, #0	; 0x0
  539b28:	0affffc1 	beq	539a34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x124>
  539b2c:	e1a00008 	mov	r0, r8
  539b30:	e1a01006 	mov	r1, r6
  539b34:	e59d202c 	ldr	r2, [sp, #44]
  539b38:	eb0f5e7c 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  539b3c:	e594270c 	ldr	r2, [r4, #1804]
  539b40:	e5943048 	ldr	r3, [r4, #72]
  539b44:	ee063a90 	fmsr	s13, r3
  539b48:	eeb87ae6 	fsitos	s14, s13
  539b4c:	e7929009 	ldr	r9, [r2, r9]
  539b50:	ee079a90 	fmsr	s15, r9
  539b54:	e59d2008 	ldr	r2, [sp, #8]
  539b58:	e1520003 	cmp	r2, r3
  539b5c:	eef87ae7 	fsitos	s15, s15
  539b60:	ee878a27 	fdivs	s16, s14, s15
  539b64:	aa000008 	bge	539b8c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x27c>
  539b68:	e59d1010 	ldr	r1, [sp, #16]
  539b6c:	e1530001 	cmp	r3, r1
  539b70:	ba000049 	blt	539c9c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x38c>
  539b74:	e59d2018 	ldr	r2, [sp, #24]
  539b78:	e1520003 	cmp	r2, r3
  539b7c:	ae182a90 	fmrsge	r2, s17
  539b80:	aa000002 	bge	539b90 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x280>
  539b84:	e1570003 	cmp	r7, r3
  539b88:	ca00004e 	bgt	539cc8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3b8>
  539b8c:	e3a02000 	mov	r2, #0	; 0x0
  539b90:	e3a03000 	mov	r3, #0	; 0x0
  539b94:	e1a00008 	mov	r0, r8
  539b98:	e1a01006 	mov	r1, r6
  539b9c:	eb0f5d5d 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  539ba0:	e5943010 	ldr	r3, [r4, #16]
  539ba4:	e1a00008 	mov	r0, r8
  539ba8:	e1a01006 	mov	r1, r6
  539bac:	ee182a10 	fmrs	r2, s16
  539bb0:	eb0f5d6f 	bl	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  539bb4:	e59d3014 	ldr	r3, [sp, #20]
  539bb8:	e3530000 	cmp	r3, #0	; 0x0
  539bbc:	1affff9c 	bne	539a34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x124>
  539bc0:	e1a01006 	mov	r1, r6
  539bc4:	e1a00008 	mov	r0, r8
  539bc8:	e3a02001 	mov	r2, #1	; 0x1
  539bcc:	e59d3028 	ldr	r3, [sp, #40]
  539bd0:	eb0f5d8e 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  539bd4:	eaffff96 	b	539a34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x124>
  539bd8:	e3520000 	cmp	r2, #0	; 0x0
  539bdc:	da00000e 	ble	539c1c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x30c>
  539be0:	e5943718 	ldr	r3, [r4, #1816]
  539be4:	e3530001 	cmp	r3, #1	; 0x1
  539be8:	0a00003e 	beq	539ce8 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3d8>
  539bec:	e28dd0ac 	add	sp, sp, #172	; 0xac
  539bf0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  539bf4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  539bf8:	e0892005 	add	r2, r9, r5
  539bfc:	e594303c 	ldr	r3, [r4, #60]
  539c00:	e59d0020 	ldr	r0, [sp, #32]
  539c04:	e1a01008 	mov	r1, r8
  539c08:	e0842182 	add	r2, r4, r2, lsl #3
  539c0c:	e58de000 	str	lr, [sp]
  539c10:	e2822ffa 	add	r2, r2, #1000	; 0x3e8
  539c14:	eb0f5cdd 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  539c18:	eaffffb9 	b	539b04 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x1f4>
  539c1c:	e59433e4 	ldr	r3, [r4, #996]
  539c20:	e3530000 	cmp	r3, #0	; 0x0
  539c24:	da000024 	ble	539cbc <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3ac>
  539c28:	e3a05000 	mov	r5, #0	; 0x0
  539c2c:	e28d8080 	add	r8, sp, #128	; 0x80
  539c30:	ea000002 	b	539c40 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x330>
  539c34:	e59433e4 	ldr	r3, [r4, #996]
  539c38:	e1530005 	cmp	r3, r5
  539c3c:	da00001e 	ble	539cbc <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x3ac>
  539c40:	e0856105 	add	r6, r5, r5, lsl #2
  539c44:	e1a00007 	mov	r0, r7
  539c48:	e2855001 	add	r5, r5, #1	; 0x1
  539c4c:	e1a06186 	lsl	r6, r6, #3
  539c50:	e2866e57 	add	r6, r6, #1392	; 0x570
  539c54:	e2866008 	add	r6, r6, #8	; 0x8
  539c58:	e0846006 	add	r6, r4, r6
  539c5c:	e1a01006 	mov	r1, r6
  539c60:	eb0f5ddc 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539c64:	e3500000 	cmp	r0, #0	; 0x0
  539c68:	0afffff1 	beq	539c34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x324>
  539c6c:	e3a025fa 	mov	r2, #1048576000	; 0x3e800000
  539c70:	e1a01006 	mov	r1, r6
  539c74:	e1a00007 	mov	r0, r7
  539c78:	eb0f5d6b 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539c7c:	e1a00008 	mov	r0, r8
  539c80:	ebff9962 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  539c84:	e1a00006 	mov	r0, r6
  539c88:	e1a01008 	mov	r1, r8
  539c8c:	eb0f7b3c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539c90:	e1a00008 	mov	r0, r8
  539c94:	eb0f7ad7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539c98:	eaffffe5 	b	539c34 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x324>
  539c9c:	e1a02001 	mov	r2, r1
  539ca0:	e1a00004 	mov	r0, r4
  539ca4:	e59d1008 	ldr	r1, [sp, #8]
  539ca8:	ed8d9a00 	fsts	s18, [sp]
  539cac:	edcd8a01 	fsts	s17, [sp, #4]
  539cb0:	ebfffc4b 	bl	538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>
  539cb4:	e1a02000 	mov	r2, r0
  539cb8:	eaffffb4 	b	539b90 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x280>
  539cbc:	e3a03000 	mov	r3, #0	; 0x0
  539cc0:	e5843718 	str	r3, [r4, #1816]
  539cc4:	eaffffc8 	b	539bec <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x2dc>
  539cc8:	e1a02007 	mov	r2, r7
  539ccc:	e59d1018 	ldr	r1, [sp, #24]
  539cd0:	e1a00004 	mov	r0, r4
  539cd4:	edcd8a00 	fsts	s17, [sp]
  539cd8:	ed8d9a01 	fsts	s18, [sp, #4]
  539cdc:	ebfffc40 	bl	538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>
  539ce0:	e1a02000 	mov	r2, r0
  539ce4:	eaffffa9 	b	539b90 <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x280>
  539ce8:	e3a03000 	mov	r3, #0	; 0x0
  539cec:	e58d3028 	str	r3, [sp, #40]
  539cf0:	eaffff19 	b	53995c <_ZN9CarSounds24UpdateOffSoundsExclusiveEv+0x4c>
  539cf4:	00000000 	.word	0x00000000
  539cf8:	0094bb74 	.word	0x0094bb74
  539cfc:	00002e28 	.word	0x00002e28
