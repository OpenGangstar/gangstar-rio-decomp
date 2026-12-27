/* _ZN5SkillC2ERKS_
 * Skill::Skill(Skill const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31739
 * Address: 0x004a3cdc  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31739
 * Status: analysis listing
 */

004a3cdc <_ZN5SkillC2ERKS_>:
  4a3cdc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4a3ce0:	e5912004 	ldr	r2, [r1, #4]
  4a3ce4:	e59f51a0 	ldr	r5, [pc, #416]	; 4a3e8c <_ZN5SkillC2ERKS_+0x1b0>
  4a3ce8:	e3a03000 	mov	r3, #0	; 0x0
  4a3cec:	e1a04000 	mov	r4, r0
  4a3cf0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4a3cf4:	e5802004 	str	r2, [r0, #4]
  4a3cf8:	e08f5005 	add	r5, pc, r5
  4a3cfc:	e591700c 	ldr	r7, [r1, #12]
  4a3d00:	e1a06001 	mov	r6, r1
  4a3d04:	e5912008 	ldr	r2, [r1, #8]
  4a3d08:	e5803010 	str	r3, [r0, #16]
  4a3d0c:	e0627007 	rsb	r7, r2, r7
  4a3d10:	e5803008 	str	r3, [r0, #8]
  4a3d14:	e580300c 	str	r3, [r0, #12]
  4a3d18:	e1b07147 	asrs	r7, r7, #2
  4a3d1c:	01a00007 	moveq	r0, r7
  4a3d20:	1a000047 	bne	4a3e44 <_ZN5SkillC2ERKS_+0x168>
  4a3d24:	e5840008 	str	r0, [r4, #8]
  4a3d28:	e0807007 	add	r7, r0, r7
  4a3d2c:	e584000c 	str	r0, [r4, #12]
  4a3d30:	e5847010 	str	r7, [r4, #16]
  4a3d34:	e5961008 	ldr	r1, [r6, #8]
  4a3d38:	e596200c 	ldr	r2, [r6, #12]
  4a3d3c:	e1510002 	cmp	r1, r2
  4a3d40:	0a00000c 	beq	4a3d78 <_ZN5SkillC2ERKS_+0x9c>
  4a3d44:	e281c004 	add	ip, r1, #4	; 0x4
  4a3d48:	e3a03000 	mov	r3, #0	; 0x0
  4a3d4c:	e06cc002 	rsb	ip, ip, r2
  4a3d50:	e3ccc003 	bic	ip, ip, #3	; 0x3
  4a3d54:	e28cc004 	add	ip, ip, #4	; 0x4
  4a3d58:	e0802003 	add	r2, r0, r3
  4a3d5c:	e3520000 	cmp	r2, #0	; 0x0
  4a3d60:	17912003 	ldrne	r2, [r1, r3]
  4a3d64:	17802003 	strne	r2, [r0, r3]
  4a3d68:	e2833004 	add	r3, r3, #4	; 0x4
  4a3d6c:	e153000c 	cmp	r3, ip
  4a3d70:	1afffff8 	bne	4a3d58 <_ZN5SkillC2ERKS_+0x7c>
  4a3d74:	e0800003 	add	r0, r0, r3
  4a3d78:	e584000c 	str	r0, [r4, #12]
  4a3d7c:	e3a03000 	mov	r3, #0	; 0x0
  4a3d80:	e5967018 	ldr	r7, [r6, #24]
  4a3d84:	e5962014 	ldr	r2, [r6, #20]
  4a3d88:	e584301c 	str	r3, [r4, #28]
  4a3d8c:	e0627007 	rsb	r7, r2, r7
  4a3d90:	e5843014 	str	r3, [r4, #20]
  4a3d94:	e5843018 	str	r3, [r4, #24]
  4a3d98:	e1b07147 	asrs	r7, r7, #2
  4a3d9c:	01a00007 	moveq	r0, r7
  4a3da0:	1a00002b 	bne	4a3e54 <_ZN5SkillC2ERKS_+0x178>
  4a3da4:	e5840014 	str	r0, [r4, #20]
  4a3da8:	e0807007 	add	r7, r0, r7
  4a3dac:	e5840018 	str	r0, [r4, #24]
  4a3db0:	e584701c 	str	r7, [r4, #28]
  4a3db4:	e5961014 	ldr	r1, [r6, #20]
  4a3db8:	e5962018 	ldr	r2, [r6, #24]
  4a3dbc:	e1510002 	cmp	r1, r2
  4a3dc0:	0a00000c 	beq	4a3df8 <_ZN5SkillC2ERKS_+0x11c>
  4a3dc4:	e281c004 	add	ip, r1, #4	; 0x4
  4a3dc8:	e3a03000 	mov	r3, #0	; 0x0
  4a3dcc:	e06cc002 	rsb	ip, ip, r2
  4a3dd0:	e3ccc003 	bic	ip, ip, #3	; 0x3
  4a3dd4:	e28cc004 	add	ip, ip, #4	; 0x4
  4a3dd8:	e0802003 	add	r2, r0, r3
  4a3ddc:	e3520000 	cmp	r2, #0	; 0x0
  4a3de0:	17912003 	ldrne	r2, [r1, r3]
  4a3de4:	17802003 	strne	r2, [r0, r3]
  4a3de8:	e2833004 	add	r3, r3, #4	; 0x4
  4a3dec:	e153000c 	cmp	r3, ip
  4a3df0:	1afffff8 	bne	4a3dd8 <_ZN5SkillC2ERKS_+0xfc>
  4a3df4:	e0800003 	add	r0, r0, r3
  4a3df8:	e5840018 	str	r0, [r4, #24]
  4a3dfc:	e5966020 	ldr	r6, [r6, #32]
  4a3e00:	e246600c 	sub	r6, r6, #12	; 0xc
  4a3e04:	e5963008 	ldr	r3, [r6, #8]
  4a3e08:	e3530000 	cmp	r3, #0	; 0x0
  4a3e0c:	ba000014 	blt	4a3e64 <_ZN5SkillC2ERKS_+0x188>
  4a3e10:	e59f3078 	ldr	r3, [pc, #120]	; 4a3e90 <_ZN5SkillC2ERKS_+0x1b4>
  4a3e14:	e7953003 	ldr	r3, [r5, r3]
  4a3e18:	e1560003 	cmp	r6, r3
  4a3e1c:	1a000016 	bne	4a3e7c <_ZN5SkillC2ERKS_+0x1a0>
  4a3e20:	e286600c 	add	r6, r6, #12	; 0xc
  4a3e24:	e59f3068 	ldr	r3, [pc, #104]	; 4a3e94 <_ZN5SkillC2ERKS_+0x1b8>
  4a3e28:	e1a00004 	mov	r0, r4
  4a3e2c:	e5846020 	str	r6, [r4, #32]
  4a3e30:	e7953003 	ldr	r3, [r5, r3]
  4a3e34:	e2833008 	add	r3, r3, #8	; 0x8
  4a3e38:	e5843000 	str	r3, [r4]
  4a3e3c:	e28dd00c 	add	sp, sp, #12	; 0xc
  4a3e40:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4a3e44:	e1a07107 	lsl	r7, r7, #2
  4a3e48:	e1a00007 	mov	r0, r7
  4a3e4c:	ebfba145 	bl	38c368 <_Z11CustomAllocj>
  4a3e50:	eaffffb3 	b	4a3d24 <_ZN5SkillC2ERKS_+0x48>
  4a3e54:	e1a07107 	lsl	r7, r7, #2
  4a3e58:	e1a00007 	mov	r0, r7
  4a3e5c:	ebfba141 	bl	38c368 <_Z11CustomAllocj>
  4a3e60:	eaffffcf 	b	4a3da4 <_ZN5SkillC2ERKS_+0xc8>
  4a3e64:	e1a00006 	mov	r0, r6
  4a3e68:	e28d1004 	add	r1, sp, #4	; 0x4
  4a3e6c:	e3a02000 	mov	r2, #0	; 0x0
  4a3e70:	ebfd99d2 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4a3e74:	e1a06000 	mov	r6, r0
  4a3e78:	eaffffe9 	b	4a3e24 <_ZN5SkillC2ERKS_+0x148>
  4a3e7c:	e2860008 	add	r0, r6, #8	; 0x8
  4a3e80:	e3a01001 	mov	r1, #1	; 0x1
  4a3e84:	eb1f805e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4a3e88:	eaffffe4 	b	4a3e20 <_ZN5SkillC2ERKS_+0x144>
  4a3e8c:	009e17ac 	.word	0x009e17ac
  4a3e90:	000041b8 	.word	0x000041b8
  4a3e94:	000040ac 	.word	0x000040ac
