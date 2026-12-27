/* _ZN9CarSounds23UpdateOnSoundsExclusiveEv
 * CarSounds::UpdateOnSoundsExclusive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20535
 * Address: 0x00539d00  Size: 0x404
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20535
 * Status: analysis listing
 */

00539d00 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv>:
  539d00:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  539d04:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  539d08:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  539d0c:	e1a04000 	mov	r4, r0
  539d10:	eb0f5a70 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  539d14:	e59f13e0 	ldr	r1, [pc, #992]	; 53a0fc <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x3fc>
  539d18:	e5943058 	ldr	r3, [r4, #88]
  539d1c:	e5945054 	ldr	r5, [r4, #84]
  539d20:	e08f1001 	add	r1, pc, r1
  539d24:	e58d100c 	str	r1, [sp, #12]
  539d28:	e1530005 	cmp	r3, r5
  539d2c:	e1a06000 	mov	r6, r0
  539d30:	0a000033 	beq	539e04 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x104>
  539d34:	e3550000 	cmp	r5, #0	; 0x0
  539d38:	1a00002f 	bne	539dfc <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xfc>
  539d3c:	e59430a4 	ldr	r3, [r4, #164]
  539d40:	e3530000 	cmp	r3, #0	; 0x0
  539d44:	da000027 	ble	539de8 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xe8>
  539d48:	e59f93b0 	ldr	r9, [pc, #944]	; 53a100 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x400>
  539d4c:	e1a08005 	mov	r8, r5
  539d50:	e28da080 	add	sl, sp, #128	; 0x80
  539d54:	e1a0b001 	mov	fp, r1
  539d58:	ea000002 	b	539d68 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x68>
  539d5c:	e59430a4 	ldr	r3, [r4, #164]
  539d60:	e1530005 	cmp	r3, r5
  539d64:	da00001f 	ble	539de8 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xe8>
  539d68:	e0857105 	add	r7, r5, r5, lsl #2
  539d6c:	e1a00006 	mov	r0, r6
  539d70:	e2855001 	add	r5, r5, #1	; 0x1
  539d74:	e0847187 	add	r7, r4, r7, lsl #3
  539d78:	e2877f8e 	add	r7, r7, #568	; 0x238
  539d7c:	e1a01007 	mov	r1, r7
  539d80:	eb0f5d94 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539d84:	e3500000 	cmp	r0, #0	; 0x0
  539d88:	0afffff3 	beq	539d5c <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x5c>
  539d8c:	e1a00006 	mov	r0, r6
  539d90:	e1a01007 	mov	r1, r7
  539d94:	e3a025fa 	mov	r2, #1048576000	; 0x3e800000
  539d98:	eb0f5d23 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539d9c:	e79b3009 	ldr	r3, [fp, r9]
  539da0:	e1a0100a 	mov	r1, sl
  539da4:	e1a00007 	mov	r0, r7
  539da8:	e3e02000 	mvn	r2, #0	; 0x0
  539dac:	e2833008 	add	r3, r3, #8	; 0x8
  539db0:	e58d8090 	str	r8, [sp, #144]
  539db4:	e58d3080 	str	r3, [sp, #128]
  539db8:	e3e03000 	mvn	r3, #0	; 0x0
  539dbc:	e58d8094 	str	r8, [sp, #148]
  539dc0:	e1cd28f8 	strd	r2, [sp, #136]
  539dc4:	e58d8098 	str	r8, [sp, #152]
  539dc8:	e58d809c 	str	r8, [sp, #156]
  539dcc:	e58d80a0 	str	r8, [sp, #160]
  539dd0:	eb0f7aeb 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539dd4:	e1a0000a 	mov	r0, sl
  539dd8:	eb0f7a86 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539ddc:	e59430a4 	ldr	r3, [r4, #164]
  539de0:	e1530005 	cmp	r3, r5
  539de4:	caffffdf 	bgt	539d68 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x68>
  539de8:	e3a03000 	mov	r3, #0	; 0x0
  539dec:	e58433d8 	str	r3, [r4, #984]
  539df0:	e28dd0ac 	add	sp, sp, #172	; 0xac
  539df4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  539df8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  539dfc:	e3530000 	cmp	r3, #0	; 0x0
  539e00:	da0000a7 	ble	53a0a4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x3a4>
  539e04:	e59433d8 	ldr	r3, [r4, #984]
  539e08:	e3530001 	cmp	r3, #1	; 0x1
  539e0c:	1afffff7 	bne	539df0 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xf0>
  539e10:	e3a01000 	mov	r1, #0	; 0x0
  539e14:	e58d1028 	str	r1, [sp, #40]
  539e18:	e59430a4 	ldr	r3, [r4, #164]
  539e1c:	ed947af2 	flds	s14, [r4, #968]
  539e20:	edd47a03 	flds	s15, [r4, #12]
  539e24:	ee678a27 	fmuls	s17, s14, s15
  539e28:	e3530000 	cmp	r3, #0	; 0x0
  539e2c:	daffffef 	ble	539df0 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xf0>
  539e30:	e59f22c8 	ldr	r2, [pc, #712]	; 53a100 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x400>
  539e34:	e2841018 	add	r1, r4, #24	; 0x18
  539e38:	e3a05000 	mov	r5, #0	; 0x0
  539e3c:	e58d102c 	str	r1, [sp, #44]
  539e40:	e3a0a004 	mov	sl, #4	; 0x4
  539e44:	e28d1058 	add	r1, sp, #88	; 0x58
  539e48:	e58d2024 	str	r2, [sp, #36]
  539e4c:	ed9f9aa9 	flds	s18, [pc, #676]
  539e50:	e28d2030 	add	r2, sp, #48	; 0x30
  539e54:	e58d5010 	str	r5, [sp, #16]
  539e58:	e58d2020 	str	r2, [sp, #32]
  539e5c:	e1a08006 	mov	r8, r6
  539e60:	e58d101c 	str	r1, [sp, #28]
  539e64:	ea000024 	b	539efc <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1fc>
  539e68:	e59d1008 	ldr	r1, [sp, #8]
  539e6c:	e5943048 	ldr	r3, [r4, #72]
  539e70:	e06b2001 	rsb	r2, fp, r1
  539e74:	e1520003 	cmp	r2, r3
  539e78:	ca000002 	bgt	539e88 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x188>
  539e7c:	e087b00b 	add	fp, r7, fp
  539e80:	e15b0003 	cmp	fp, r3
  539e84:	aa000038 	bge	539f6c <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x26c>
  539e88:	e1a00008 	mov	r0, r8
  539e8c:	e1a01006 	mov	r1, r6
  539e90:	e3a02000 	mov	r2, #0	; 0x0
  539e94:	eb0f5ce4 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539e98:	e59d100c 	ldr	r1, [sp, #12]
  539e9c:	e59d2024 	ldr	r2, [sp, #36]
  539ea0:	e1a00006 	mov	r0, r6
  539ea4:	e7913002 	ldr	r3, [r1, r2]
  539ea8:	e3e02000 	mvn	r2, #0	; 0x0
  539eac:	e59d101c 	ldr	r1, [sp, #28]
  539eb0:	e2833008 	add	r3, r3, #8	; 0x8
  539eb4:	e58d3058 	str	r3, [sp, #88]
  539eb8:	e3e03000 	mvn	r3, #0	; 0x0
  539ebc:	e1cd26f0 	strd	r2, [sp, #96]
  539ec0:	e3a03000 	mov	r3, #0	; 0x0
  539ec4:	e58d3068 	str	r3, [sp, #104]
  539ec8:	e58d306c 	str	r3, [sp, #108]
  539ecc:	e58d3070 	str	r3, [sp, #112]
  539ed0:	e58d3074 	str	r3, [sp, #116]
  539ed4:	e58d3078 	str	r3, [sp, #120]
  539ed8:	eb0f7aa9 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539edc:	e59d001c 	ldr	r0, [sp, #28]
  539ee0:	eb0f7a44 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539ee4:	e59430a4 	ldr	r3, [r4, #164]
  539ee8:	e2855001 	add	r5, r5, #1	; 0x1
  539eec:	e28aa004 	add	sl, sl, #4	; 0x4
  539ef0:	e58d7010 	str	r7, [sp, #16]
  539ef4:	e1530005 	cmp	r3, r5
  539ef8:	daffffbc 	ble	539df0 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0xf0>
  539efc:	e59423d0 	ldr	r2, [r4, #976]
  539f00:	e2433001 	sub	r3, r3, #1	; 0x1
  539f04:	e59413d4 	ldr	r1, [r4, #980]
  539f08:	e1530005 	cmp	r3, r5
  539f0c:	e1a09105 	lsl	r9, r5, #2
  539f10:	e1a00008 	mov	r0, r8
  539f14:	e7923105 	ldr	r3, [r2, r5, lsl #2]
  539f18:	e0896005 	add	r6, r9, r5
  539f1c:	e0846186 	add	r6, r4, r6, lsl #3
  539f20:	e58d3008 	str	r3, [sp, #8]
  539f24:	e2866f8e 	add	r6, r6, #568	; 0x238
  539f28:	e7917105 	ldr	r7, [r1, r5, lsl #2]
  539f2c:	d5941044 	ldrle	r1, [r4, #68]
  539f30:	c792200a 	ldrgt	r2, [r2, sl]
  539f34:	d58d1018 	strle	r1, [sp, #24]
  539f38:	e1a01006 	mov	r1, r6
  539f3c:	c58d2018 	strgt	r2, [sp, #24]
  539f40:	e594b050 	ldr	fp, [r4, #80]
  539f44:	eb0f5d23 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539f48:	e3500000 	cmp	r0, #0	; 0x0
  539f4c:	e58d0014 	str	r0, [sp, #20]
  539f50:	1affffc4 	bne	539e68 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x168>
  539f54:	e5943048 	ldr	r3, [r4, #72]
  539f58:	e59d1008 	ldr	r1, [sp, #8]
  539f5c:	e1510003 	cmp	r1, r3
  539f60:	caffffdf 	bgt	539ee4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1e4>
  539f64:	e1570003 	cmp	r7, r3
  539f68:	baffffdd 	blt	539ee4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1e4>
  539f6c:	e1a00008 	mov	r0, r8
  539f70:	e1a01006 	mov	r1, r6
  539f74:	eb0f5d09 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  539f78:	e250c000 	subs	ip, r0, #0	; 0x0
  539f7c:	1a000018 	bne	539fe4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x2e4>
  539f80:	e5d4e014 	ldrb	lr, [r4, #20]
  539f84:	e35e0000 	cmp	lr, #0	; 0x0
  539f88:	0a00003c 	beq	53a080 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x380>
  539f8c:	e0892005 	add	r2, r9, r5
  539f90:	e594303c 	ldr	r3, [r4, #60]
  539f94:	e59d0020 	ldr	r0, [sp, #32]
  539f98:	e1a01008 	mov	r1, r8
  539f9c:	e0842182 	add	r2, r4, r2, lsl #3
  539fa0:	e58dc000 	str	ip, [sp]
  539fa4:	e28220a8 	add	r2, r2, #168	; 0xa8
  539fa8:	eb0f5c0f 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  539fac:	e59d1020 	ldr	r1, [sp, #32]
  539fb0:	e1a00006 	mov	r0, r6
  539fb4:	eb0f7a72 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539fb8:	e59d0020 	ldr	r0, [sp, #32]
  539fbc:	eb0f7a0d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539fc0:	e1a00008 	mov	r0, r8
  539fc4:	e1a01006 	mov	r1, r6
  539fc8:	eb0f5cf4 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  539fcc:	e3500000 	cmp	r0, #0	; 0x0
  539fd0:	0affffc3 	beq	539ee4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1e4>
  539fd4:	e1a00008 	mov	r0, r8
  539fd8:	e1a01006 	mov	r1, r6
  539fdc:	e59d202c 	ldr	r2, [sp, #44]
  539fe0:	eb0f5d52 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  539fe4:	e59423cc 	ldr	r2, [r4, #972]
  539fe8:	e5943048 	ldr	r3, [r4, #72]
  539fec:	ee063a90 	fmsr	s13, r3
  539ff0:	eeb87ae6 	fsitos	s14, s13
  539ff4:	e7929009 	ldr	r9, [r2, r9]
  539ff8:	ee079a90 	fmsr	s15, r9
  539ffc:	e59d2008 	ldr	r2, [sp, #8]
  53a000:	e1520003 	cmp	r2, r3
  53a004:	eef87ae7 	fsitos	s15, s15
  53a008:	ee878a27 	fdivs	s16, s14, s15
  53a00c:	aa000008 	bge	53a034 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x334>
  53a010:	e59d1010 	ldr	r1, [sp, #16]
  53a014:	e1530001 	cmp	r3, r1
  53a018:	ba000026 	blt	53a0b8 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x3b8>
  53a01c:	e59d2018 	ldr	r2, [sp, #24]
  53a020:	e1520003 	cmp	r2, r3
  53a024:	ae182a90 	fmrsge	r2, s17
  53a028:	aa000002 	bge	53a038 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x338>
  53a02c:	e1570003 	cmp	r7, r3
  53a030:	ca000028 	bgt	53a0d8 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x3d8>
  53a034:	e3a02000 	mov	r2, #0	; 0x0
  53a038:	e3a03000 	mov	r3, #0	; 0x0
  53a03c:	e1a00008 	mov	r0, r8
  53a040:	e1a01006 	mov	r1, r6
  53a044:	eb0f5c33 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a048:	e5943010 	ldr	r3, [r4, #16]
  53a04c:	e1a00008 	mov	r0, r8
  53a050:	e1a01006 	mov	r1, r6
  53a054:	ee182a10 	fmrs	r2, s16
  53a058:	eb0f5c45 	bl	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  53a05c:	e59d3014 	ldr	r3, [sp, #20]
  53a060:	e3530000 	cmp	r3, #0	; 0x0
  53a064:	1affff9e 	bne	539ee4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1e4>
  53a068:	e1a01006 	mov	r1, r6
  53a06c:	e1a00008 	mov	r0, r8
  53a070:	e3a02001 	mov	r2, #1	; 0x1
  53a074:	e59d3028 	ldr	r3, [sp, #40]
  53a078:	eb0f5c64 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a07c:	eaffff98 	b	539ee4 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x1e4>
  53a080:	e0892005 	add	r2, r9, r5
  53a084:	e594303c 	ldr	r3, [r4, #60]
  53a088:	e59d0020 	ldr	r0, [sp, #32]
  53a08c:	e1a01008 	mov	r1, r8
  53a090:	e0842182 	add	r2, r4, r2, lsl #3
  53a094:	e58de000 	str	lr, [sp]
  53a098:	e28220a8 	add	r2, r2, #168	; 0xa8
  53a09c:	eb0f5bbb 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53a0a0:	eaffffc1 	b	539fac <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x2ac>
  53a0a4:	e3a03001 	mov	r3, #1	; 0x1
  53a0a8:	e58433d8 	str	r3, [r4, #984]
  53a0ac:	e3a035fa 	mov	r3, #1048576000	; 0x3e800000
  53a0b0:	e58d3028 	str	r3, [sp, #40]
  53a0b4:	eaffff57 	b	539e18 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x118>
  53a0b8:	e1a02001 	mov	r2, r1
  53a0bc:	e1a00004 	mov	r0, r4
  53a0c0:	e59d1008 	ldr	r1, [sp, #8]
  53a0c4:	ed8d9a00 	fsts	s18, [sp]
  53a0c8:	edcd8a01 	fsts	s17, [sp, #4]
  53a0cc:	ebfffb44 	bl	538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>
  53a0d0:	e1a02000 	mov	r2, r0
  53a0d4:	eaffffd7 	b	53a038 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x338>
  53a0d8:	e1a02007 	mov	r2, r7
  53a0dc:	e59d1018 	ldr	r1, [sp, #24]
  53a0e0:	e1a00004 	mov	r0, r4
  53a0e4:	edcd8a00 	fsts	s17, [sp]
  53a0e8:	ed8d9a01 	fsts	s18, [sp, #4]
  53a0ec:	ebfffb3c 	bl	538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>
  53a0f0:	e1a02000 	mov	r2, r0
  53a0f4:	eaffffcf 	b	53a038 <_ZN9CarSounds23UpdateOnSoundsExclusiveEv+0x338>
  53a0f8:	00000000 	.word	0x00000000
  53a0fc:	0094b784 	.word	0x0094b784
  53a100:	00002e28 	.word	0x00002e28
