/* _ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi
 * SpawnPoint::GetCopMetatype(SpawnPointInfo const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 435
 * Address: 0x004c1ba4  Size: 0x39c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 435
 * Status: analysis listing
 */

004c1ba4 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi>:
  4c1ba4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c1ba8:	e3520000 	cmp	r2, #0	; 0x0
  4c1bac:	e24dd054 	sub	sp, sp, #84	; 0x54
  4c1bb0:	e59f9374 	ldr	r9, [pc, #884]	; 4c1f2c <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x388>
  4c1bb4:	e1a0b001 	mov	fp, r1
  4c1bb8:	e58d2008 	str	r2, [sp, #8]
  4c1bbc:	e08f9009 	add	r9, pc, r9
  4c1bc0:	e58d0010 	str	r0, [sp, #16]
  4c1bc4:	ba0000ce 	blt	4c1f04 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x360>
  4c1bc8:	e59f3360 	ldr	r3, [pc, #864]	; 4c1f30 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x38c>
  4c1bcc:	e28d103c 	add	r1, sp, #60	; 0x3c
  4c1bd0:	e58d200c 	str	r2, [sp, #12]
  4c1bd4:	e58d1024 	str	r1, [sp, #36]
  4c1bd8:	e28d104c 	add	r1, sp, #76	; 0x4c
  4c1bdc:	e58d3014 	str	r3, [sp, #20]
  4c1be0:	e59f334c 	ldr	r3, [pc, #844]	; 4c1f34 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x390>
  4c1be4:	e58d102c 	str	r1, [sp, #44]
  4c1be8:	e7993003 	ldr	r3, [r9, r3]
  4c1bec:	e58d3018 	str	r3, [sp, #24]
  4c1bf0:	e59f3340 	ldr	r3, [pc, #832]	; 4c1f38 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x394>
  4c1bf4:	e08f3003 	add	r3, pc, r3
  4c1bf8:	e58d3028 	str	r3, [sp, #40]
  4c1bfc:	e59f3338 	ldr	r3, [pc, #824]	; 4c1f3c <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x398>
  4c1c00:	e58d301c 	str	r3, [sp, #28]
  4c1c04:	e59d3010 	ldr	r3, [sp, #16]
  4c1c08:	e59d2008 	ldr	r2, [sp, #8]
  4c1c0c:	e59d0018 	ldr	r0, [sp, #24]
  4c1c10:	e5931088 	ldr	r1, [r3, #136]
  4c1c14:	ebffee32 	bl	4bd4e4 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi>
  4c1c18:	e59d1014 	ldr	r1, [sp, #20]
  4c1c1c:	e1db32b6 	ldrh	r3, [fp, #38]
  4c1c20:	e5dba026 	ldrb	sl, [fp, #38]
  4c1c24:	e7992001 	ldr	r2, [r9, r1]
  4c1c28:	e1a031a3 	lsr	r3, r3, #3
  4c1c2c:	e20aa007 	and	sl, sl, #7	; 0x7
  4c1c30:	e592100c 	ldr	r1, [r2, #12]
  4c1c34:	e0833183 	add	r3, r3, r3, lsl #3
  4c1c38:	e0813103 	add	r3, r1, r3, lsl #2
  4c1c3c:	e5d31006 	ldrb	r1, [r3, #6]
  4c1c40:	e15a0001 	cmp	sl, r1
  4c1c44:	03a0a001 	moveq	sl, #1	; 0x1
  4c1c48:	e5908004 	ldr	r8, [r0, #4]
  4c1c4c:	e1a07000 	mov	r7, r0
  4c1c50:	e5902000 	ldr	r2, [r0]
  4c1c54:	e0628008 	rsb	r8, r2, r8
  4c1c58:	e1a08148 	asr	r8, r8, #2
  4c1c5c:	0a000003 	beq	4c1c70 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0xcc>
  4c1c60:	e5d33007 	ldrb	r3, [r3, #7]
  4c1c64:	e15a0003 	cmp	sl, r3
  4c1c68:	13a0a000 	movne	sl, #0	; 0x0
  4c1c6c:	03a0a001 	moveq	sl, #1	; 0x1
  4c1c70:	e3580000 	cmp	r8, #0	; 0x0
  4c1c74:	e3a04000 	mov	r4, #0	; 0x0
  4c1c78:	e58d403c 	str	r4, [sp, #60]
  4c1c7c:	e58d4040 	str	r4, [sp, #64]
  4c1c80:	e58d4044 	str	r4, [sp, #68]
  4c1c84:	da000099 	ble	4c1ef0 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x34c>
  4c1c88:	e59d301c 	ldr	r3, [sp, #28]
  4c1c8c:	e28d1048 	add	r1, sp, #72	; 0x48
  4c1c90:	e58d1020 	str	r1, [sp, #32]
  4c1c94:	e7996003 	ldr	r6, [r9, r3]
  4c1c98:	e5973000 	ldr	r3, [r7]
  4c1c9c:	e5962010 	ldr	r2, [r6, #16]
  4c1ca0:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  4c1ca4:	e1a03305 	lsl	r3, r5, #6
  4c1ca8:	e0433185 	sub	r3, r3, r5, lsl #3
  4c1cac:	e0822003 	add	r2, r2, r3
  4c1cb0:	e5922010 	ldr	r2, [r2, #16]
  4c1cb4:	e3520007 	cmp	r2, #7	; 0x7
  4c1cb8:	0a000015 	beq	4c1d14 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x170>
  4c1cbc:	e1a00005 	mov	r0, r5
  4c1cc0:	e58d3004 	str	r3, [sp, #4]
  4c1cc4:	eb046342 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  4c1cc8:	e59d3004 	ldr	r3, [sp, #4]
  4c1ccc:	e3500000 	cmp	r0, #0	; 0x0
  4c1cd0:	1a00000f 	bne	4c1d14 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x170>
  4c1cd4:	e5962010 	ldr	r2, [r6, #16]
  4c1cd8:	e0823003 	add	r3, r2, r3
  4c1cdc:	e5933010 	ldr	r3, [r3, #16]
  4c1ce0:	e3530006 	cmp	r3, #6	; 0x6
  4c1ce4:	0a00002d 	beq	4c1da0 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x1fc>
  4c1ce8:	e35a0000 	cmp	sl, #0	; 0x0
  4c1cec:	1a000008 	bne	4c1d14 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x170>
  4c1cf0:	e59d3040 	ldr	r3, [sp, #64]
  4c1cf4:	e59d2044 	ldr	r2, [sp, #68]
  4c1cf8:	e1530002 	cmp	r3, r2
  4c1cfc:	0a00002d 	beq	4c1db8 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x214>
  4c1d00:	e3530000 	cmp	r3, #0	; 0x0
  4c1d04:	15835000 	strne	r5, [r3]
  4c1d08:	159d3040 	ldrne	r3, [sp, #64]
  4c1d0c:	e2833004 	add	r3, r3, #4	; 0x4
  4c1d10:	e58d3040 	str	r3, [sp, #64]
  4c1d14:	e2844001 	add	r4, r4, #1	; 0x1
  4c1d18:	e1540008 	cmp	r4, r8
  4c1d1c:	1affffdd 	bne	4c1c98 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0xf4>
  4c1d20:	e59d5040 	ldr	r5, [sp, #64]
  4c1d24:	e59d003c 	ldr	r0, [sp, #60]
  4c1d28:	e0601005 	rsb	r1, r0, r5
  4c1d2c:	e1b01141 	asrs	r1, r1, #2
  4c1d30:	0a00006b 	beq	4c1ee4 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x340>
  4c1d34:	e1500005 	cmp	r0, r5
  4c1d38:	e1a04000 	mov	r4, r0
  4c1d3c:	0a000010 	beq	4c1d84 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x1e0>
  4c1d40:	e2807004 	add	r7, r0, #4	; 0x4
  4c1d44:	e1570005 	cmp	r7, r5
  4c1d48:	0a00000d 	beq	4c1d84 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x1e0>
  4c1d4c:	e1a06007 	mov	r6, r7
  4c1d50:	e0607007 	rsb	r7, r0, r7
  4c1d54:	ebfabde3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c1d58:	e1a01147 	asr	r1, r7, #2
  4c1d5c:	e2811001 	add	r1, r1, #1	; 0x1
  4c1d60:	e2877004 	add	r7, r7, #4	; 0x4
  4c1d64:	ebfafe28 	bl	38160c <__aeabi_idivmod>
  4c1d68:	e5963000 	ldr	r3, [r6]
  4c1d6c:	e7942101 	ldr	r2, [r4, r1, lsl #2]
  4c1d70:	e4862004 	str	r2, [r6], #4
  4c1d74:	e1550006 	cmp	r5, r6
  4c1d78:	e7843101 	str	r3, [r4, r1, lsl #2]
  4c1d7c:	1afffff4 	bne	4c1d54 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x1b0>
  4c1d80:	e59d403c 	ldr	r4, [sp, #60]
  4c1d84:	e1a00004 	mov	r0, r4
  4c1d88:	e3a01000 	mov	r1, #0	; 0x0
  4c1d8c:	e5944000 	ldr	r4, [r4]
  4c1d90:	ebfb297a 	bl	38c380 <_Z10CustomFreePvi>
  4c1d94:	e1a00004 	mov	r0, r4
  4c1d98:	e28dd054 	add	sp, sp, #84	; 0x54
  4c1d9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c1da0:	e35a0000 	cmp	sl, #0	; 0x0
  4c1da4:	0affffda 	beq	4c1d14 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x170>
  4c1da8:	e59d3040 	ldr	r3, [sp, #64]
  4c1dac:	e59d2044 	ldr	r2, [sp, #68]
  4c1db0:	e1530002 	cmp	r3, r2
  4c1db4:	1affffd1 	bne	4c1d00 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x15c>
  4c1db8:	e3a01001 	mov	r1, #1	; 0x1
  4c1dbc:	e59d2028 	ldr	r2, [sp, #40]
  4c1dc0:	e59d0024 	ldr	r0, [sp, #36]
  4c1dc4:	e58d304c 	str	r3, [sp, #76]
  4c1dc8:	eb015b98 	bl	518c30 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4c1dcc:	e59d203c 	ldr	r2, [sp, #60]
  4c1dd0:	e59d1020 	ldr	r1, [sp, #32]
  4c1dd4:	e58d2048 	str	r2, [sp, #72]
  4c1dd8:	e1a03000 	mov	r3, r0
  4c1ddc:	e59d002c 	ldr	r0, [sp, #44]
  4c1de0:	e58d3004 	str	r3, [sp, #4]
  4c1de4:	eb015310 	bl	516a2c <_ZN9__gnu_cxxmiIPN8Metatype4EnumESt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4c1de8:	e59d3004 	ldr	r3, [sp, #4]
  4c1dec:	e3530000 	cmp	r3, #0	; 0x0
  4c1df0:	058d3034 	streq	r3, [sp, #52]
  4c1df4:	e1a02000 	mov	r2, r0
  4c1df8:	1a000043 	bne	4c1f0c <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x368>
  4c1dfc:	e0831102 	add	r1, r3, r2, lsl #2
  4c1e00:	e3510000 	cmp	r1, #0	; 0x0
  4c1e04:	17835102 	strne	r5, [r3, r2, lsl #2]
  4c1e08:	e59d003c 	ldr	r0, [sp, #60]
  4c1e0c:	e59d504c 	ldr	r5, [sp, #76]
  4c1e10:	e1500005 	cmp	r0, r5
  4c1e14:	01a02003 	moveq	r2, r3
  4c1e18:	0a00000d 	beq	4c1e54 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x2b0>
  4c1e1c:	e2801004 	add	r1, r0, #4	; 0x4
  4c1e20:	e3a02000 	mov	r2, #0	; 0x0
  4c1e24:	e0611005 	rsb	r1, r1, r5
  4c1e28:	e3c1c003 	bic	ip, r1, #3	; 0x3
  4c1e2c:	e28cc004 	add	ip, ip, #4	; 0x4
  4c1e30:	e0831002 	add	r1, r3, r2
  4c1e34:	e3510000 	cmp	r1, #0	; 0x0
  4c1e38:	17901002 	ldrne	r1, [r0, r2]
  4c1e3c:	17831002 	strne	r1, [r3, r2]
  4c1e40:	e2822004 	add	r2, r2, #4	; 0x4
  4c1e44:	e152000c 	cmp	r2, ip
  4c1e48:	1afffff8 	bne	4c1e30 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x28c>
  4c1e4c:	e59d504c 	ldr	r5, [sp, #76]
  4c1e50:	e0832002 	add	r2, r3, r2
  4c1e54:	e59dc040 	ldr	ip, [sp, #64]
  4c1e58:	e2822004 	add	r2, r2, #4	; 0x4
  4c1e5c:	e58d2030 	str	r2, [sp, #48]
  4c1e60:	e155000c 	cmp	r5, ip
  4c1e64:	0a000010 	beq	4c1eac <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x308>
  4c1e68:	e1a01005 	mov	r1, r5
  4c1e6c:	e1a00003 	mov	r0, r3
  4c1e70:	e3520000 	cmp	r2, #0	; 0x0
  4c1e74:	15913000 	ldrne	r3, [r1]
  4c1e78:	e2811004 	add	r1, r1, #4	; 0x4
  4c1e7c:	15823000 	strne	r3, [r2]
  4c1e80:	e15c0001 	cmp	ip, r1
  4c1e84:	e2822004 	add	r2, r2, #4	; 0x4
  4c1e88:	1afffff8 	bne	4c1e70 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x2cc>
  4c1e8c:	e2855004 	add	r5, r5, #4	; 0x4
  4c1e90:	e59d1030 	ldr	r1, [sp, #48]
  4c1e94:	e065200c 	rsb	r2, r5, ip
  4c1e98:	e1a03000 	mov	r3, r0
  4c1e9c:	e3c22003 	bic	r2, r2, #3	; 0x3
  4c1ea0:	e2822004 	add	r2, r2, #4	; 0x4
  4c1ea4:	e0811002 	add	r1, r1, r2
  4c1ea8:	e58d1030 	str	r1, [sp, #48]
  4c1eac:	e59d003c 	ldr	r0, [sp, #60]
  4c1eb0:	e3500000 	cmp	r0, #0	; 0x0
  4c1eb4:	0a000003 	beq	4c1ec8 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x324>
  4c1eb8:	e3a01000 	mov	r1, #0	; 0x0
  4c1ebc:	e58d3004 	str	r3, [sp, #4]
  4c1ec0:	ebfb292e 	bl	38c380 <_Z10CustomFreePvi>
  4c1ec4:	e59d3004 	ldr	r3, [sp, #4]
  4c1ec8:	e59d1034 	ldr	r1, [sp, #52]
  4c1ecc:	e58d303c 	str	r3, [sp, #60]
  4c1ed0:	e0832001 	add	r2, r3, r1
  4c1ed4:	e59d1030 	ldr	r1, [sp, #48]
  4c1ed8:	e58d2044 	str	r2, [sp, #68]
  4c1edc:	e58d1040 	str	r1, [sp, #64]
  4c1ee0:	eaffff8b 	b	4c1d14 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x170>
  4c1ee4:	e3500000 	cmp	r0, #0	; 0x0
  4c1ee8:	0a000000 	beq	4c1ef0 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x34c>
  4c1eec:	ebfb2923 	bl	38c380 <_Z10CustomFreePvi>
  4c1ef0:	e59d300c 	ldr	r3, [sp, #12]
  4c1ef4:	e2433001 	sub	r3, r3, #1	; 0x1
  4c1ef8:	e58d300c 	str	r3, [sp, #12]
  4c1efc:	e3730001 	cmn	r3, #1	; 0x1
  4c1f00:	1affff3f 	bne	4c1c04 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x60>
  4c1f04:	e3e04000 	mvn	r4, #0	; 0x0
  4c1f08:	eaffffa1 	b	4c1d94 <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x1f0>
  4c1f0c:	e1a03103 	lsl	r3, r3, #2
  4c1f10:	e58d2004 	str	r2, [sp, #4]
  4c1f14:	e1a00003 	mov	r0, r3
  4c1f18:	e58d3034 	str	r3, [sp, #52]
  4c1f1c:	ebfb2911 	bl	38c368 <_Z11CustomAllocj>
  4c1f20:	e59d2004 	ldr	r2, [sp, #4]
  4c1f24:	e1a03000 	mov	r3, r0
  4c1f28:	eaffffb3 	b	4c1dfc <_ZN10SpawnPoint14GetCopMetatypeERK14SpawnPointInfoi+0x258>
  4c1f2c:	009c38e8 	.word	0x009c38e8
  4c1f30:	00004680 	.word	0x00004680
  4c1f34:	000029f4 	.word	0x000029f4
  4c1f38:	008682a8 	.word	0x008682a8
  4c1f3c:	00003600 	.word	0x00003600
