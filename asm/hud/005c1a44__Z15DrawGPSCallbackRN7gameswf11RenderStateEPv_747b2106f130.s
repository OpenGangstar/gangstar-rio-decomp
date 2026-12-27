/* _Z15DrawGPSCallbackRN7gameswf11RenderStateEPv
 * DrawGPSCallback(gameswf::RenderState&, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35084
 * Address: 0x005c1a44  Size: 0x658
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:DrawGPSCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35084
 * Status: analysis listing
 */

005c1a44 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv>:
  5c1a44:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c1a48:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5c1a4c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5c1a50:	ebf73d21 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5c1a54:	e59f4518 	ldr	r4, [pc, #1304]	; 5c1f74 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x530>
  5c1a58:	e08f4004 	add	r4, pc, r4
  5c1a5c:	e5902010 	ldr	r2, [r0, #16]
  5c1a60:	e5903014 	ldr	r3, [r0, #20]
  5c1a64:	e0622003 	rsb	r2, r2, r3
  5c1a68:	e1b02122 	lsrs	r2, r2, #2
  5c1a6c:	0a000013 	beq	5c1ac0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x7c>
  5c1a70:	e5133004 	ldr	r3, [r3, #-4]
  5c1a74:	e3530000 	cmp	r3, #0	; 0x0
  5c1a78:	0a000010 	beq	5c1ac0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x7c>
  5c1a7c:	e1a00003 	mov	r0, r3
  5c1a80:	e5933000 	ldr	r3, [r3]
  5c1a84:	e1a0e00f 	mov	lr, pc
  5c1a88:	e593f008 	ldr	pc, [r3, #8]
  5c1a8c:	e3500000 	cmp	r0, #0	; 0x0
  5c1a90:	0a00000a 	beq	5c1ac0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x7c>
  5c1a94:	e59f64dc 	ldr	r6, [pc, #1244]	; 5c1f78 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x534>
  5c1a98:	e7943006 	ldr	r3, [r4, r6]
  5c1a9c:	e1500003 	cmp	r0, r3
  5c1aa0:	1a000003 	bne	5c1ab4 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x70>
  5c1aa4:	ea000008 	b	5c1acc <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x88>
  5c1aa8:	e7943006 	ldr	r3, [r4, r6]
  5c1aac:	e1500003 	cmp	r0, r3
  5c1ab0:	0a000005 	beq	5c1acc <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x88>
  5c1ab4:	e5900004 	ldr	r0, [r0, #4]
  5c1ab8:	e3500000 	cmp	r0, #0	; 0x0
  5c1abc:	1afffff9 	bne	5c1aa8 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x64>
  5c1ac0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5c1ac4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c1ac8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c1acc:	ebf73d02 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5c1ad0:	e5902010 	ldr	r2, [r0, #16]
  5c1ad4:	e5903014 	ldr	r3, [r0, #20]
  5c1ad8:	e0622003 	rsb	r2, r2, r3
  5c1adc:	e1b02122 	lsrs	r2, r2, #2
  5c1ae0:	0a00000e 	beq	5c1b20 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0xdc>
  5c1ae4:	e5135004 	ldr	r5, [r3, #-4]
  5c1ae8:	e3550000 	cmp	r5, #0	; 0x0
  5c1aec:	0a00000b 	beq	5c1b20 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0xdc>
  5c1af0:	e5953000 	ldr	r3, [r5]
  5c1af4:	e1a00005 	mov	r0, r5
  5c1af8:	e1a0e00f 	mov	lr, pc
  5c1afc:	e593f008 	ldr	pc, [r3, #8]
  5c1b00:	e3500000 	cmp	r0, #0	; 0x0
  5c1b04:	0a000005 	beq	5c1b20 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0xdc>
  5c1b08:	e7943006 	ldr	r3, [r4, r6]
  5c1b0c:	e1500003 	cmp	r0, r3
  5c1b10:	0a000003 	beq	5c1b24 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0xe0>
  5c1b14:	e5900004 	ldr	r0, [r0, #4]
  5c1b18:	e3500000 	cmp	r0, #0	; 0x0
  5c1b1c:	1afffff9 	bne	5c1b08 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0xc4>
  5c1b20:	e3a05000 	mov	r5, #0	; 0x0
  5c1b24:	ebf9bde6 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  5c1b28:	e1a06000 	mov	r6, r0
  5c1b2c:	e5900004 	ldr	r0, [r0, #4]
  5c1b30:	ebf9bac0 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1b34:	e3500000 	cmp	r0, #0	; 0x0
  5c1b38:	1a00000c 	bne	5c1b70 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x12c>
  5c1b3c:	e5953068 	ldr	r3, [r5, #104]
  5c1b40:	e595206c 	ldr	r2, [r5, #108]
  5c1b44:	e3730001 	cmn	r3, #1	; 0x1
  5c1b48:	0a00013a 	beq	5c2038 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x5f4>
  5c1b4c:	e3e07000 	mvn	r7, #0	; 0x0
  5c1b50:	e5857068 	str	r7, [r5, #104]
  5c1b54:	e585706c 	str	r7, [r5, #108]
  5c1b58:	ebf73bab 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c1b5c:	e28d1020 	add	r1, sp, #32	; 0x20
  5c1b60:	e5900018 	ldr	r0, [r0, #24]
  5c1b64:	e58d7024 	str	r7, [sp, #36]
  5c1b68:	e58d7020 	str	r7, [sp, #32]
  5c1b6c:	eb0004e0 	bl	5c2ef4 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE>
  5c1b70:	e5960000 	ldr	r0, [r6]
  5c1b74:	ebf9baaf 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1b78:	e3500000 	cmp	r0, #0	; 0x0
  5c1b7c:	0a00010b 	beq	5c1fb0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x56c>
  5c1b80:	e5d5307b 	ldrb	r3, [r5, #123]
  5c1b84:	e3530000 	cmp	r3, #0	; 0x0
  5c1b88:	1a00010f 	bne	5c1fcc <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x588>
  5c1b8c:	e5960000 	ldr	r0, [r6]
  5c1b90:	ebf9baa8 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1b94:	e3500000 	cmp	r0, #0	; 0x0
  5c1b98:	0a000119 	beq	5c2004 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x5c0>
  5c1b9c:	eef37a04 	fconsts	s15, #52
  5c1ba0:	ed9f7af1 	flds	s14, [pc, #964]
  5c1ba4:	ed867a05 	fsts	s14, [r6, #20]
  5c1ba8:	ed867a04 	fsts	s14, [r6, #16]
  5c1bac:	ed9f7aef 	flds	s14, [pc, #956]
  5c1bb0:	ed867a0a 	fsts	s14, [r6, #40]
  5c1bb4:	edd56a12 	flds	s13, [r5, #72]
  5c1bb8:	ed957a13 	flds	s14, [r5, #76]
  5c1bbc:	e59f33b8 	ldr	r3, [pc, #952]	; 5c1f7c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x538>
  5c1bc0:	e3a02000 	mov	r2, #0	; 0x0
  5c1bc4:	e7943003 	ldr	r3, [r4, r3]
  5c1bc8:	eef86ae6 	fsitos	s13, s13
  5c1bcc:	eeb87ac7 	fsitos	s14, s14
  5c1bd0:	ee666aa7 	fmuls	s13, s13, s15
  5c1bd4:	ee277a27 	fmuls	s14, s14, s15
  5c1bd8:	edc66a06 	fsts	s13, [r6, #24]
  5c1bdc:	ed867a07 	fsts	s14, [r6, #28]
  5c1be0:	ed957a25 	flds	s14, [r5, #148]
  5c1be4:	ee677a27 	fmuls	s15, s14, s15
  5c1be8:	e5c6202c 	strb	r2, [r6, #44]
  5c1bec:	edc67a09 	fsts	s15, [r6, #36]
  5c1bf0:	edc67a08 	fsts	s15, [r6, #32]
  5c1bf4:	e5933000 	ldr	r3, [r3]
  5c1bf8:	e1a00003 	mov	r0, r3
  5c1bfc:	e5933000 	ldr	r3, [r3]
  5c1c00:	e1a0e00f 	mov	lr, pc
  5c1c04:	e593f140 	ldr	pc, [r3, #320]
  5c1c08:	e3500000 	cmp	r0, #0	; 0x0
  5c1c0c:	0a00000d 	beq	5c1c48 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x204>
  5c1c10:	e59f2368 	ldr	r2, [pc, #872]	; 5c1f80 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x53c>
  5c1c14:	e5903050 	ldr	r3, [r0, #80]
  5c1c18:	e7941002 	ldr	r1, [r4, r2]
  5c1c1c:	e1a02303 	lsl	r2, r3, #6
  5c1c20:	e5911010 	ldr	r1, [r1, #16]
  5c1c24:	e0422183 	sub	r2, r2, r3, lsl #3
  5c1c28:	e0812002 	add	r2, r1, r2
  5c1c2c:	e5922010 	ldr	r2, [r2, #16]
  5c1c30:	e3520004 	cmp	r2, #4	; 0x4
  5c1c34:	0a000102 	beq	5c2044 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x600>
  5c1c38:	e3520005 	cmp	r2, #5	; 0x5
  5c1c3c:	0a000100 	beq	5c2044 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x600>
  5c1c40:	e3530005 	cmp	r3, #5	; 0x5
  5c1c44:	0a0000fe 	beq	5c2044 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x600>
  5c1c48:	e59f3334 	ldr	r3, [pc, #820]	; 5c1f84 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x540>
  5c1c4c:	e7943003 	ldr	r3, [r4, r3]
  5c1c50:	e5d33000 	ldrb	r3, [r3]
  5c1c54:	e3530000 	cmp	r3, #0	; 0x0
  5c1c58:	0affff98 	beq	5c1ac0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x7c>
  5c1c5c:	e59f3324 	ldr	r3, [pc, #804]	; 5c1f88 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x544>
  5c1c60:	e28d1034 	add	r1, sp, #52	; 0x34
  5c1c64:	e28d2030 	add	r2, sp, #48	; 0x30
  5c1c68:	eddf7abf 	flds	s15, [pc, #764]
  5c1c6c:	edcd7a0c 	fsts	s15, [sp, #48]
  5c1c70:	edcd7a0d 	fsts	s15, [sp, #52]
  5c1c74:	e7943003 	ldr	r3, [r4, r3]
  5c1c78:	e5930000 	ldr	r0, [r3]
  5c1c7c:	ebf75b6c 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  5c1c80:	ebf9bd8f 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  5c1c84:	e5906008 	ldr	r6, [r0, #8]
  5c1c88:	edd68a0c 	flds	s17, [r6, #48]
  5c1c8c:	ed969a0d 	flds	s18, [r6, #52]
  5c1c90:	ed968a0e 	flds	s16, [r6, #56]
  5c1c94:	edd69a0f 	flds	s19, [r6, #60]
  5c1c98:	e5963000 	ldr	r3, [r6]
  5c1c9c:	e3530000 	cmp	r3, #0	; 0x0
  5c1ca0:	0a0000f3 	beq	5c2074 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x630>
  5c1ca4:	e593a018 	ldr	sl, [r3, #24]
  5c1ca8:	e593901c 	ldr	r9, [r3, #28]
  5c1cac:	ebf73e45 	bl	3915c8 <_Z14GetVideoDriverv>
  5c1cb0:	e59030c4 	ldr	r3, [r0, #196]
  5c1cb4:	e593201c 	ldr	r2, [r3, #28]
  5c1cb8:	e5933018 	ldr	r3, [r3, #24]
  5c1cbc:	e0632002 	rsb	r2, r3, r2
  5c1cc0:	e1b021a2 	lsrs	r2, r2, #3
  5c1cc4:	0a0000d3 	beq	5c2018 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x5d4>
  5c1cc8:	e5930000 	ldr	r0, [r3]
  5c1ccc:	e3500000 	cmp	r0, #0	; 0x0
  5c1cd0:	e58d0028 	str	r0, [sp, #40]
  5c1cd4:	0a000001 	beq	5c1ce0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x29c>
  5c1cd8:	e3a01001 	mov	r1, #1	; 0x1
  5c1cdc:	ebf713d7 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c1ce0:	e28d302c 	add	r3, sp, #44	; 0x2c
  5c1ce4:	e3a02000 	mov	r2, #0	; 0x0
  5c1ce8:	e58d3010 	str	r3, [sp, #16]
  5c1cec:	e1a00003 	mov	r0, r3
  5c1cf0:	e28d1028 	add	r1, sp, #40	; 0x28
  5c1cf4:	e1a03002 	mov	r3, r2
  5c1cf8:	eb062686 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  5c1cfc:	e59d6028 	ldr	r6, [sp, #40]
  5c1d00:	e3560000 	cmp	r6, #0	; 0x0
  5c1d04:	0a000004 	beq	5c1d1c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x2d8>
  5c1d08:	e1a00006 	mov	r0, r6
  5c1d0c:	e3a01001 	mov	r1, #1	; 0x1
  5c1d10:	ebf713d8 	bl	386c78 <__aeabi_uwrite8+0x648>
  5c1d14:	e3500000 	cmp	r0, #0	; 0x0
  5c1d18:	0a0000c1 	beq	5c2024 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x5e0>
  5c1d1c:	ebf73e29 	bl	3915c8 <_Z14GetVideoDriverv>
  5c1d20:	e1a06000 	mov	r6, r0
  5c1d24:	e59d002c 	ldr	r0, [sp, #44]
  5c1d28:	e3500000 	cmp	r0, #0	; 0x0
  5c1d2c:	03a020ff 	moveq	r2, #255	; 0xff
  5c1d30:	0a000001 	beq	5c1d3c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x2f8>
  5c1d34:	eb06273e 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  5c1d38:	e1a02000 	mov	r2, r0
  5c1d3c:	e1a00006 	mov	r0, r6
  5c1d40:	e59d1010 	ldr	r1, [sp, #16]
  5c1d44:	e3a03000 	mov	r3, #0	; 0x0
  5c1d48:	e59f823c 	ldr	r8, [pc, #572]	; 5c1f8c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x548>
  5c1d4c:	eb06d8a7 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  5c1d50:	ebf73e1c 	bl	3915c8 <_Z14GetVideoDriverv>
  5c1d54:	e59f3234 	ldr	r3, [pc, #564]	; 5c1f90 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x54c>
  5c1d58:	e3a01000 	mov	r1, #0	; 0x0
  5c1d5c:	e7942003 	ldr	r2, [r4, r3]
  5c1d60:	e5903000 	ldr	r3, [r0]
  5c1d64:	e1a0e00f 	mov	lr, pc
  5c1d68:	e593f04c 	ldr	pc, [r3, #76]
  5c1d6c:	e7942008 	ldr	r2, [r4, r8]
  5c1d70:	e5923000 	ldr	r3, [r2]
  5c1d74:	e5922004 	ldr	r2, [r2, #4]
  5c1d78:	e0633002 	rsb	r3, r3, r2
  5c1d7c:	e1a03143 	asr	r3, r3, #2
  5c1d80:	e0836103 	add	r6, r3, r3, lsl #2
  5c1d84:	e0866206 	add	r6, r6, r6, lsl #4
  5c1d88:	e0866406 	add	r6, r6, r6, lsl #8
  5c1d8c:	e0866806 	add	r6, r6, r6, lsl #16
  5c1d90:	e0836086 	add	r6, r3, r6, lsl #1
  5c1d94:	e3560000 	cmp	r6, #0	; 0x0
  5c1d98:	da000070 	ble	5c1f60 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x51c>
  5c1d9c:	e59f11f0 	ldr	r1, [pc, #496]	; 5c1f94 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x550>
  5c1da0:	e30027f8 	movw	r2, #2040	; 0x7f8
  5c1da4:	e3a03002 	mov	r3, #2	; 0x2
  5c1da8:	e1a00186 	lsl	r0, r6, #3
  5c1dac:	e08f1001 	add	r1, pc, r1
  5c1db0:	ebf7293d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c1db4:	e3a01000 	mov	r1, #0	; 0x0
  5c1db8:	e1a02001 	mov	r2, r1
  5c1dbc:	e1a07000 	mov	r7, r0
  5c1dc0:	e1a03000 	mov	r3, r0
  5c1dc4:	e2811001 	add	r1, r1, #1	; 0x1
  5c1dc8:	e5832000 	str	r2, [r3]
  5c1dcc:	e1560001 	cmp	r6, r1
  5c1dd0:	e5832004 	str	r2, [r3, #4]
  5c1dd4:	e2833008 	add	r3, r3, #8	; 0x8
  5c1dd8:	1afffff9 	bne	5c1dc4 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x380>
  5c1ddc:	eef67a00 	fconsts	s15, #96
  5c1de0:	ee07aa10 	fmsr	s14, sl
  5c1de4:	e794e008 	ldr	lr, [r4, r8]
  5c1de8:	e1a03002 	mov	r3, r2
  5c1dec:	eeb85ac7 	fsitos	s10, s14
  5c1df0:	ee079a10 	fmsr	s14, r9
  5c1df4:	eef84ac7 	fsitos	s9, s14
  5c1df8:	ee254a27 	fmuls	s8, s10, s15
  5c1dfc:	ee643aa7 	fmuls	s7, s9, s15
  5c1e00:	ee388a68 	fsubs	s16, s16, s17
  5c1e04:	ee399a69 	fsubs	s18, s18, s19
  5c1e08:	e59e1000 	ldr	r1, [lr]
  5c1e0c:	ed957a12 	flds	s14, [r5, #72]
  5c1e10:	eeb87ac7 	fsitos	s14, s14
  5c1e14:	edd56a25 	flds	s13, [r5, #148]
  5c1e18:	e0810002 	add	r0, r1, r2
  5c1e1c:	edd05a00 	flds	s11, [r0]
  5c1e20:	edd07a01 	flds	s15, [r0, #4]
  5c1e24:	e087c183 	add	ip, r7, r3, lsl #3
  5c1e28:	e282200c 	add	r2, r2, #12	; 0xc
  5c1e2c:	ee655a25 	fmuls	s11, s10, s11
  5c1e30:	ee246aa7 	fmuls	s12, s9, s15
  5c1e34:	edd57a13 	flds	s15, [r5, #76]
  5c1e38:	eec55a88 	fdivs	s11, s11, s16
  5c1e3c:	ee866a09 	fdivs	s12, s12, s18
  5c1e40:	ee755a84 	fadds	s11, s11, s8
  5c1e44:	ee366a23 	fadds	s12, s12, s7
  5c1e48:	eef87ae7 	fsitos	s15, s15
  5c1e4c:	ee057aa6 	fmacs	s14, s11, s13
  5c1e50:	ee467a26 	fmacs	s15, s12, s13
  5c1e54:	eebd7ac7 	ftosizs	s14, s14
  5c1e58:	eefd7ae7 	ftosizs	s15, s15
  5c1e5c:	ee170a10 	fmrs	r0, s14
  5c1e60:	e0800100 	add	r0, r0, r0, lsl #2
  5c1e64:	e1a00100 	lsl	r0, r0, #2
  5c1e68:	e7870183 	str	r0, [r7, r3, lsl #3]
  5c1e6c:	e2833001 	add	r3, r3, #1	; 0x1
  5c1e70:	e1530006 	cmp	r3, r6
  5c1e74:	ee171a90 	fmrs	r1, s15
  5c1e78:	e0811101 	add	r1, r1, r1, lsl #2
  5c1e7c:	e1a01101 	lsl	r1, r1, #2
  5c1e80:	e58c1004 	str	r1, [ip, #4]
  5c1e84:	1affffdf 	bne	5c1e08 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x3c4>
  5c1e88:	e59f2108 	ldr	r2, [pc, #264]	; 5c1f98 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x554>
  5c1e8c:	e1a06007 	mov	r6, r7
  5c1e90:	e59f3104 	ldr	r3, [pc, #260]	; 5c1f9c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x558>
  5c1e94:	e3a05000 	mov	r5, #0	; 0x0
  5c1e98:	e58d7014 	str	r7, [sp, #20]
  5c1e9c:	e58d2008 	str	r2, [sp, #8]
  5c1ea0:	e58d300c 	str	r3, [sp, #12]
  5c1ea4:	e7943002 	ldr	r3, [r4, r2]
  5c1ea8:	e8930104 	ldm	r3, {r2, r8}
  5c1eac:	e0628008 	rsb	r8, r2, r8
  5c1eb0:	e1a080c8 	asr	r8, r8, #1
  5c1eb4:	e2488001 	sub	r8, r8, #1	; 0x1
  5c1eb8:	e1a08828 	lsr	r8, r8, #16
  5c1ebc:	ea000007 	b	5c1ee0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x49c>
  5c1ec0:	e58d1004 	str	r1, [sp, #4]
  5c1ec4:	e2855001 	add	r5, r5, #1	; 0x1
  5c1ec8:	e1a01006 	mov	r1, r6
  5c1ecc:	e58de000 	str	lr, [sp]
  5c1ed0:	e12fff3c 	blx	ip
  5c1ed4:	e1580005 	cmp	r8, r5
  5c1ed8:	e2866702 	add	r6, r6, #524288	; 0x80000
  5c1edc:	ba00001c 	blt	5c1f54 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x510>
  5c1ee0:	ebf73db8 	bl	3915c8 <_Z14GetVideoDriverv>
  5c1ee4:	e59d2008 	ldr	r2, [sp, #8]
  5c1ee8:	e59d300c 	ldr	r3, [sp, #12]
  5c1eec:	e1550008 	cmp	r5, r8
  5c1ef0:	e3a0e801 	mov	lr, #65536	; 0x10000
  5c1ef4:	e3a01902 	mov	r1, #32768	; 0x8000
  5c1ef8:	e794b002 	ldr	fp, [r4, r2]
  5c1efc:	e7949003 	ldr	r9, [r4, r3]
  5c1f00:	e59ba000 	ldr	sl, [fp]
  5c1f04:	e5997000 	ldr	r7, [r9]
  5c1f08:	e08a2885 	add	r2, sl, r5, lsl #17
  5c1f0c:	e5903000 	ldr	r3, [r0]
  5c1f10:	e593c030 	ldr	ip, [r3, #48]
  5c1f14:	e0873905 	add	r3, r7, r5, lsl #18
  5c1f18:	1affffe8 	bne	5c1ec0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x47c>
  5c1f1c:	e59be004 	ldr	lr, [fp, #4]
  5c1f20:	e2855001 	add	r5, r5, #1	; 0x1
  5c1f24:	e5991004 	ldr	r1, [r9, #4]
  5c1f28:	e06ae00e 	rsb	lr, sl, lr
  5c1f2c:	e0671001 	rsb	r1, r7, r1
  5c1f30:	e7efe0de 	ubfx	lr, lr, #1, #16
  5c1f34:	e7ee11d1 	ubfx	r1, r1, #3, #15
  5c1f38:	e58de000 	str	lr, [sp]
  5c1f3c:	e58d1004 	str	r1, [sp, #4]
  5c1f40:	e1a01006 	mov	r1, r6
  5c1f44:	e12fff3c 	blx	ip
  5c1f48:	e1580005 	cmp	r8, r5
  5c1f4c:	e2866702 	add	r6, r6, #524288	; 0x80000
  5c1f50:	aaffffe2 	bge	5c1ee0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x49c>
  5c1f54:	e59d7014 	ldr	r7, [sp, #20]
  5c1f58:	e1a00007 	mov	r0, r7
  5c1f5c:	ebf729c0 	bl	38c664 <_ZdlPv>
  5c1f60:	e59d0010 	ldr	r0, [sp, #16]
  5c1f64:	ebf8caae 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  5c1f68:	eafffed4 	b	5c1ac0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x7c>
  5c1f6c:	00000000 	.word	0x00000000
  5c1f70:	80000000 	.word	0x80000000
  5c1f74:	008c3a4c 	.word	0x008c3a4c
  5c1f78:	00003974 	.word	0x00003974
  5c1f7c:	00003748 	.word	0x00003748
  5c1f80:	00003600 	.word	0x00003600
  5c1f84:	0000245c 	.word	0x0000245c
  5c1f88:	000047e0 	.word	0x000047e0
  5c1f8c:	00001528 	.word	0x00001528
  5c1f90:	000027e8 	.word	0x000027e8
  5c1f94:	0078fa0c 	.word	0x0078fa0c
  5c1f98:	00000e8c 	.word	0x00000e8c
  5c1f9c:	0000204c 	.word	0x0000204c
  5c1fa0:	000030a4 	.word	0x000030a4
  5c1fa4:	00767d10 	.word	0x00767d10
  5c1fa8:	0078febc 	.word	0x0078febc
  5c1fac:	00767d44 	.word	0x00767d44
  5c1fb0:	e5960004 	ldr	r0, [r6, #4]
  5c1fb4:	ebf9b99f 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1fb8:	e3500000 	cmp	r0, #0	; 0x0
  5c1fbc:	0affff21 	beq	5c1c48 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x204>
  5c1fc0:	e5d5307b 	ldrb	r3, [r5, #123]
  5c1fc4:	e3530000 	cmp	r3, #0	; 0x0
  5c1fc8:	0afffeef 	beq	5c1b8c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x148>
  5c1fcc:	e5952074 	ldr	r2, [r5, #116]
  5c1fd0:	e5953070 	ldr	r3, [r5, #112]
  5c1fd4:	e585206c 	str	r2, [r5, #108]
  5c1fd8:	e5853068 	str	r3, [r5, #104]
  5c1fdc:	e5960004 	ldr	r0, [r6, #4]
  5c1fe0:	ebf9b994 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1fe4:	e3500000 	cmp	r0, #0	; 0x0
  5c1fe8:	1a000018 	bne	5c2050 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x60c>
  5c1fec:	e3a03000 	mov	r3, #0	; 0x0
  5c1ff0:	e5c5307b 	strb	r3, [r5, #123]
  5c1ff4:	e5960000 	ldr	r0, [r6]
  5c1ff8:	ebf9b98e 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c1ffc:	e3500000 	cmp	r0, #0	; 0x0
  5c2000:	1afffee5 	bne	5c1b9c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x158>
  5c2004:	e5960004 	ldr	r0, [r6, #4]
  5c2008:	ebf9b98a 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5c200c:	e3500000 	cmp	r0, #0	; 0x0
  5c2010:	0affff0c 	beq	5c1c48 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x204>
  5c2014:	eafffee0 	b	5c1b9c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x158>
  5c2018:	e51f3080 	ldr	r3, [pc, #-128]	; 5c1fa0 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x55c>
  5c201c:	e7943003 	ldr	r3, [r4, r3]
  5c2020:	eaffff28 	b	5c1cc8 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x284>
  5c2024:	e1a00006 	mov	r0, r6
  5c2028:	eb062f3e 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  5c202c:	e1a00006 	mov	r0, r6
  5c2030:	ebf7298b 	bl	38c664 <_ZdlPv>
  5c2034:	eaffff38 	b	5c1d1c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x2d8>
  5c2038:	e3720001 	cmn	r2, #1	; 0x1
  5c203c:	1afffec2 	bne	5c1b4c <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x108>
  5c2040:	eafffeca 	b	5c1b70 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x12c>
  5c2044:	e1a00006 	mov	r0, r6
  5c2048:	ebf9bd5e 	bl	4315c8 <_ZN10GPSManager7drawGPSEv>
  5c204c:	eafffefd 	b	5c1c48 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x204>
  5c2050:	ebf73a6d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c2054:	e5953070 	ldr	r3, [r5, #112]
  5c2058:	e28d1018 	add	r1, sp, #24	; 0x18
  5c205c:	e5900018 	ldr	r0, [r0, #24]
  5c2060:	e58d3018 	str	r3, [sp, #24]
  5c2064:	e5953074 	ldr	r3, [r5, #116]
  5c2068:	e58d301c 	str	r3, [sp, #28]
  5c206c:	eb0003a0 	bl	5c2ef4 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE>
  5c2070:	eaffffdd 	b	5c1fec <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x5a8>
  5c2074:	e51f00d8 	ldr	r0, [pc, #-216]	; 5c1fa4 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x560>
  5c2078:	e3a010a6 	mov	r1, #166	; 0xa6
  5c207c:	e51f20dc 	ldr	r2, [pc, #-220]	; 5c1fa8 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x564>
  5c2080:	e51f30dc 	ldr	r3, [pc, #-220]	; 5c1fac <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x568>
  5c2084:	e08f0000 	add	r0, pc, r0
  5c2088:	e08f2002 	add	r2, pc, r2
  5c208c:	e08f3003 	add	r3, pc, r3
  5c2090:	ebf6bcba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c2094:	e5963000 	ldr	r3, [r6]
  5c2098:	eaffff01 	b	5c1ca4 <_Z15DrawGPSCallbackRN7gameswf11RenderStateEPv+0x260>
