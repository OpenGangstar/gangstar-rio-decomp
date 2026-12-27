/* _ZN6PlayerC2Eb
 * Player::Player(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34101
 * Address: 0x004b2a48  Size: 0x5b8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 34101
 * Status: analysis listing
 */

004b2a48 <_ZN6PlayerC2Eb>:
  4b2a48:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b2a4c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4b2a50:	e59f73f8 	ldr	r7, [pc, #1016]	; 4b2e50 <_ZN6PlayerC2Eb+0x408>
  4b2a54:	ed9f8afa 	flds	s16, [pc, #1000]
  4b2a58:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  4b2a5c:	e1a04000 	mov	r4, r0
  4b2a60:	eb02caa2 	bl	5654f0 <_ZN9CharacterC2Eb>
  4b2a64:	e59f33e8 	ldr	r3, [pc, #1000]	; 4b2e54 <_ZN6PlayerC2Eb+0x40c>
  4b2a68:	e08f7007 	add	r7, pc, r7
  4b2a6c:	e1a09004 	mov	r9, r4
  4b2a70:	e3a05000 	mov	r5, #0	; 0x0
  4b2a74:	e2840eb1 	add	r0, r4, #2832	; 0xb10
  4b2a78:	e7973003 	ldr	r3, [r7, r3]
  4b2a7c:	e3a06001 	mov	r6, #1	; 0x1
  4b2a80:	e5c45b0c 	strb	r5, [r4, #2828]
  4b2a84:	e3e08000 	mvn	r8, #0	; 0x0
  4b2a88:	e2832f89 	add	r2, r3, #548	; 0x224
  4b2a8c:	e5c45b0d 	strb	r5, [r4, #2829]
  4b2a90:	e2833008 	add	r3, r3, #8	; 0x8
  4b2a94:	e5842004 	str	r2, [r4, #4]
  4b2a98:	e5c45b0e 	strb	r5, [r4, #2830]
  4b2a9c:	ee18ba10 	fmrs	fp, s16
  4b2aa0:	e5843000 	str	r3, [r4]
  4b2aa4:	eeb79a00 	fconsts	s18, #112
  4b2aa8:	eb005864 	bl	4c8c40 <_ZN6SkillsC1Ev>
  4b2aac:	ee183a10 	fmrs	r3, s16
  4b2ab0:	e5845b3c 	str	r5, [r4, #2876]
  4b2ab4:	e3022710 	movw	r2, #10000	; 0x2710
  4b2ab8:	e5845b40 	str	r5, [r4, #2880]
  4b2abc:	e1a01005 	mov	r1, r5
  4b2ac0:	e5c45b44 	strb	r5, [r4, #2884]
  4b2ac4:	eddf8adf 	flds	s17, [pc, #892]
  4b2ac8:	e5845b48 	str	r5, [r4, #2888]
  4b2acc:	e5842b4c 	str	r2, [r4, #2892]
  4b2ad0:	e5845b50 	str	r5, [r4, #2896]
  4b2ad4:	e5845b64 	str	r5, [r4, #2916]
  4b2ad8:	e5c45b6e 	strb	r5, [r4, #2926]
  4b2adc:	e5c45b6f 	strb	r5, [r4, #2927]
  4b2ae0:	e5843b88 	str	r3, [r4, #2952]
  4b2ae4:	e5845b8c 	str	r5, [r4, #2956]
  4b2ae8:	e5845b90 	str	r5, [r4, #2960]
  4b2aec:	e5845b98 	str	r5, [r4, #2968]
  4b2af0:	e5c45b9d 	strb	r5, [r4, #2973]
  4b2af4:	e5843ba0 	str	r3, [r4, #2976]
  4b2af8:	e5c45ba4 	strb	r5, [r4, #2980]
  4b2afc:	e5845ba8 	str	r5, [r4, #2984]
  4b2b00:	e5848bac 	str	r8, [r4, #2988]
  4b2b04:	e5c46b9c 	strb	r6, [r4, #2972]
  4b2b08:	e5e95bb0 	strb	r5, [r9, #2992]!
  4b2b0c:	e2899004 	add	r9, r9, #4	; 0x4
  4b2b10:	e1a00009 	mov	r0, r9
  4b2b14:	e59fa33c 	ldr	sl, [pc, #828]	; 4b2e58 <_ZN6PlayerC2Eb+0x410>
  4b2b18:	ebff550d 	bl	487f54 <_ZN13PlayerCustomsC1EP6Player>
  4b2b1c:	e59f3338 	ldr	r3, [pc, #824]	; 4b2e5c <_ZN6PlayerC2Eb+0x414>
  4b2b20:	e2841ec9 	add	r1, r4, #3216	; 0xc90
  4b2b24:	e2842ecb 	add	r2, r4, #3248	; 0xcb0
  4b2b28:	e281c014 	add	ip, r1, #20	; 0x14
  4b2b2c:	e08fa00a 	add	sl, pc, sl
  4b2b30:	e7973003 	ldr	r3, [r7, r3]
  4b2b34:	e1a00004 	mov	r0, r4
  4b2b38:	e5845bec 	str	r5, [r4, #3052]
  4b2b3c:	e2833008 	add	r3, r3, #8	; 0x8
  4b2b40:	e584bc08 	str	fp, [r4, #3080]
  4b2b44:	e5843c20 	str	r3, [r4, #3104]
  4b2b48:	e5c45c0c 	strb	r5, [r4, #3084]
  4b2b4c:	e5c45c0d 	strb	r5, [r4, #3085]
  4b2b50:	e5845c10 	str	r5, [r4, #3088]
  4b2b54:	e5848c14 	str	r8, [r4, #3092]
  4b2b58:	e5845c18 	str	r5, [r4, #3096]
  4b2b5c:	e5845c1c 	str	r5, [r4, #3100]
  4b2b60:	e5845c24 	str	r5, [r4, #3108]
  4b2b64:	e5845c2c 	str	r5, [r4, #3116]
  4b2b68:	e5845c3c 	str	r5, [r4, #3132]
  4b2b6c:	e5845c40 	str	r5, [r4, #3136]
  4b2b70:	e5848c44 	str	r8, [r4, #3140]
  4b2b74:	e5845c48 	str	r5, [r4, #3144]
  4b2b78:	e5845c4c 	str	r5, [r4, #3148]
  4b2b7c:	e5845c50 	str	r5, [r4, #3152]
  4b2b80:	e5845c54 	str	r5, [r4, #3156]
  4b2b84:	e5845c58 	str	r5, [r4, #3160]
  4b2b88:	e5845c5c 	str	r5, [r4, #3164]
  4b2b8c:	e5845c60 	str	r5, [r4, #3168]
  4b2b90:	e5845c64 	str	r5, [r4, #3172]
  4b2b94:	e5845c68 	str	r5, [r4, #3176]
  4b2b98:	e584bc6c 	str	fp, [r4, #3180]
  4b2b9c:	e584bc70 	str	fp, [r4, #3184]
  4b2ba0:	e584bc74 	str	fp, [r4, #3188]
  4b2ba4:	e5c45c78 	strb	r5, [r4, #3192]
  4b2ba8:	e584bc7c 	str	fp, [r4, #3196]
  4b2bac:	e584bc80 	str	fp, [r4, #3200]
  4b2bb0:	e584bc84 	str	fp, [r4, #3204]
  4b2bb4:	e5848c88 	str	r8, [r4, #3208]
  4b2bb8:	e5845c8c 	str	r5, [r4, #3212]
  4b2bbc:	e5845c90 	str	r5, [r4, #3216]
  4b2bc0:	e5845c94 	str	r5, [r4, #3220]
  4b2bc4:	e5845c98 	str	r5, [r4, #3224]
  4b2bc8:	e5845c9c 	str	r5, [r4, #3228]
  4b2bcc:	e5845ca0 	str	r5, [r4, #3232]
  4b2bd0:	e5845ca4 	str	r5, [r4, #3236]
  4b2bd4:	e58c5008 	str	r5, [ip, #8]
  4b2bd8:	e58c5004 	str	r5, [ip, #4]
  4b2bdc:	e5815020 	str	r5, [r1, #32]
  4b2be0:	e5825008 	str	r5, [r2, #8]
  4b2be4:	e5825004 	str	r5, [r2, #4]
  4b2be8:	e5845ccc 	str	r5, [r4, #3276]
  4b2bec:	e5845cd0 	str	r5, [r4, #3280]
  4b2bf0:	e5845cd4 	str	r5, [r4, #3284]
  4b2bf4:	e5c45cd8 	strb	r5, [r4, #3288]
  4b2bf8:	e5848ce0 	str	r8, [r4, #3296]
  4b2bfc:	e5848ce4 	str	r8, [r4, #3300]
  4b2c00:	e5848ce8 	str	r8, [r4, #3304]
  4b2c04:	e5845cec 	str	r5, [r4, #3308]
  4b2c08:	e5845cf0 	str	r5, [r4, #3312]
  4b2c0c:	e5845cf4 	str	r5, [r4, #3316]
  4b2c10:	e5845cf8 	str	r5, [r4, #3320]
  4b2c14:	e5845cfc 	str	r5, [r4, #3324]
  4b2c18:	e5845d00 	str	r5, [r4, #3328]
  4b2c1c:	e5845d04 	str	r5, [r4, #3332]
  4b2c20:	e5845d08 	str	r5, [r4, #3336]
  4b2c24:	e5845d0c 	str	r5, [r4, #3340]
  4b2c28:	eb0009c6 	bl	4b5348 <_ZN6Player6encodeEv>
  4b2c2c:	e300256f 	movw	r2, #1391	; 0x56f
  4b2c30:	e1a03006 	mov	r3, r6
  4b2c34:	e1a0100a 	mov	r1, sl
  4b2c38:	e5c45b68 	strb	r5, [r4, #2920]
  4b2c3c:	e3a00018 	mov	r0, #24	; 0x18
  4b2c40:	e5c45b69 	strb	r5, [r4, #2921]
  4b2c44:	e5c45b6a 	strb	r5, [r4, #2922]
  4b2c48:	e5c45b6b 	strb	r5, [r4, #2923]
  4b2c4c:	e5c45b6c 	strb	r5, [r4, #2924]
  4b2c50:	e5c45b6d 	strb	r5, [r4, #2925]
  4b2c54:	ebfb6594 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2c58:	e1a01004 	mov	r1, r4
  4b2c5c:	e1a0b000 	mov	fp, r0
  4b2c60:	eb001b08 	bl	4b9888 <_ZN16MedkitConsumableC1EP6Player>
  4b2c64:	e3a02e57 	mov	r2, #1392	; 0x570
  4b2c68:	e1a03006 	mov	r3, r6
  4b2c6c:	e1a0100a 	mov	r1, sl
  4b2c70:	e584bb54 	str	fp, [r4, #2900]
  4b2c74:	e3a00018 	mov	r0, #24	; 0x18
  4b2c78:	ebfb658b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2c7c:	e1a01004 	mov	r1, r4
  4b2c80:	e1a0b000 	mov	fp, r0
  4b2c84:	eb001b37 	bl	4b9968 <_ZN19BloodlustConsumableC1EP6Player>
  4b2c88:	e3002571 	movw	r2, #1393	; 0x571
  4b2c8c:	e1a03006 	mov	r3, r6
  4b2c90:	e1a0100a 	mov	r1, sl
  4b2c94:	e584bb58 	str	fp, [r4, #2904]
  4b2c98:	e3a00018 	mov	r0, #24	; 0x18
  4b2c9c:	ebfb6582 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2ca0:	e1a01004 	mov	r1, r4
  4b2ca4:	e1a0b000 	mov	fp, r0
  4b2ca8:	eb001b54 	bl	4b9a00 <_ZN22VoodooScrollConsumableC1EP6Player>
  4b2cac:	e3002572 	movw	r2, #1394	; 0x572
  4b2cb0:	e1a03006 	mov	r3, r6
  4b2cb4:	e1a0100a 	mov	r1, sl
  4b2cb8:	e584bb5c 	str	fp, [r4, #2908]
  4b2cbc:	e3a00018 	mov	r0, #24	; 0x18
  4b2cc0:	ebfb6579 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2cc4:	e1a01004 	mov	r1, r4
  4b2cc8:	e1a0b000 	mov	fp, r0
  4b2ccc:	eb001b87 	bl	4b9af0 <_ZN17DefenseConsumableC1EP6Player>
  4b2cd0:	e1a01004 	mov	r1, r4
  4b2cd4:	e1a00009 	mov	r0, r9
  4b2cd8:	e584bb60 	str	fp, [r4, #2912]
  4b2cdc:	ebff54f9 	bl	4880c8 <_ZN13PlayerCustoms9SetPlayerEP6Player>
  4b2ce0:	ebfb784f 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b2ce4:	ebfe67cd 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  4b2ce8:	e3a02000 	mov	r2, #0	; 0x0
  4b2cec:	e3a03000 	mov	r3, #0	; 0x0
  4b2cf0:	e1cd20f8 	strd	r2, [sp, #8]
  4b2cf4:	e59f3164 	ldr	r3, [pc, #356]	; 4b2e60 <_ZN6PlayerC2Eb+0x418>
  4b2cf8:	e1a0100a 	mov	r1, sl
  4b2cfc:	e307eabc 	movw	lr, #31420	; 0x7abc
  4b2d00:	e300257e 	movw	r2, #1406	; 0x57e
  4b2d04:	e340e001 	movt	lr, #1	; 0x1
  4b2d08:	e797c003 	ldr	ip, [r7, r3]
  4b2d0c:	e59f3150 	ldr	r3, [pc, #336]	; 4b2e64 <_ZN6PlayerC2Eb+0x41c>
  4b2d10:	e7979003 	ldr	r9, [r7, r3]
  4b2d14:	e1a03006 	mov	r3, r6
  4b2d18:	e5840700 	str	r0, [r4, #1792]
  4b2d1c:	e3a000a0 	mov	r0, #160	; 0xa0
  4b2d20:	e58c4000 	str	r4, [ip]
  4b2d24:	e594c8b8 	ldr	ip, [r4, #2232]
  4b2d28:	e594b8bc 	ldr	fp, [r4, #2236]
  4b2d2c:	e599a000 	ldr	sl, [r9]
  4b2d30:	e1a0c42c 	lsr	ip, ip, #8
  4b2d34:	e3cb80ff 	bic	r8, fp, #255	; 0xff
  4b2d38:	e18ccc0b 	orr	ip, ip, fp, lsl #24
  4b2d3c:	e58d800c 	str	r8, [sp, #12]
  4b2d40:	e79ae00e 	ldr	lr, [sl, lr]
  4b2d44:	e1889c2c 	orr	r9, r8, ip, lsr #24
  4b2d48:	e1a0c40c 	lsl	ip, ip, #8
  4b2d4c:	e58d900c 	str	r9, [sp, #12]
  4b2d50:	e3a08001 	mov	r8, #1	; 0x1
  4b2d54:	e58dc008 	str	ip, [sp, #8]
  4b2d58:	e300c8b8 	movw	ip, #2232	; 0x8b8
  4b2d5c:	e1cda0d8 	ldrd	sl, [sp, #8]
  4b2d60:	e3a09000 	mov	r9, #0	; 0x0
  4b2d64:	e58de004 	str	lr, [sp, #4]
  4b2d68:	e18bb009 	orr	fp, fp, r9
  4b2d6c:	e18aa008 	orr	sl, sl, r8
  4b2d70:	e184a0fc 	strd	sl, [r4, ip]
  4b2d74:	e3a09002 	mov	r9, #2	; 0x2
  4b2d78:	ebfb654b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2d7c:	e1a02005 	mov	r2, r5
  4b2d80:	e1a01006 	mov	r1, r6
  4b2d84:	e1a03006 	mov	r3, r6
  4b2d88:	e1a0a000 	mov	sl, r0
  4b2d8c:	ebfc8f6c 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4b2d90:	e584a02c 	str	sl, [r4, #44]
  4b2d94:	e1a00004 	mov	r0, r4
  4b2d98:	ebfff35a 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4b2d9c:	e59f30c4 	ldr	r3, [pc, #196]	; 4b2e68 <_ZN6PlayerC2Eb+0x420>
  4b2da0:	e58459c0 	str	r5, [r4, #2496]
  4b2da4:	e28d1018 	add	r1, sp, #24	; 0x18
  4b2da8:	e58d5044 	str	r5, [sp, #68]
  4b2dac:	ed8d8a07 	fsts	s16, [sp, #28]
  4b2db0:	e7973003 	ldr	r3, [r7, r3]
  4b2db4:	ed8d8a08 	fsts	s16, [sp, #32]
  4b2db8:	e5cd503e 	strb	r5, [sp, #62]
  4b2dbc:	ed8d8a09 	fsts	s16, [sp, #36]
  4b2dc0:	e5cd503f 	strb	r5, [sp, #63]
  4b2dc4:	ed8d8a0a 	fsts	s16, [sp, #40]
  4b2dc8:	e5930000 	ldr	r0, [r3]
  4b2dcc:	ed8d8a0b 	fsts	s16, [sp, #44]
  4b2dd0:	ed8d8a0c 	fsts	s16, [sp, #48]
  4b2dd4:	ed8d8a0d 	fsts	s16, [sp, #52]
  4b2dd8:	ed8d8a0e 	fsts	s16, [sp, #56]
  4b2ddc:	e5cd603c 	strb	r6, [sp, #60]
  4b2de0:	e5cd603d 	strb	r6, [sp, #61]
  4b2de4:	ed8d9a12 	fsts	s18, [sp, #72]
  4b2de8:	e5cd6040 	strb	r6, [sp, #64]
  4b2dec:	ed8d8a13 	fsts	s16, [sp, #76]
  4b2df0:	e58d9018 	str	r9, [sp, #24]
  4b2df4:	edcd8a14 	fsts	s17, [sp, #80]
  4b2df8:	eb12e3bf 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4b2dfc:	e594102c 	ldr	r1, [r4, #44]
  4b2e00:	e59fc064 	ldr	ip, [pc, #100]	; 4b2e6c <_ZN6PlayerC2Eb+0x424>
  4b2e04:	eddf7a10 	flds	s15, [pc, #64]
  4b2e08:	e59f3060 	ldr	r3, [pc, #96]	; 4b2e70 <_ZN6PlayerC2Eb+0x428>
  4b2e0c:	e3e0a000 	mvn	sl, #0	; 0x0
  4b2e10:	e797c00c 	ldr	ip, [r7, ip]
  4b2e14:	e7973003 	ldr	r3, [r7, r3]
  4b2e18:	e28cc008 	add	ip, ip, #8	; 0x8
  4b2e1c:	e2833008 	add	r3, r3, #8	; 0x8
  4b2e20:	e1a02000 	mov	r2, r0
  4b2e24:	e5842880 	str	r2, [r4, #2176]
  4b2e28:	e5812004 	str	r2, [r1, #4]
  4b2e2c:	e2840e85 	add	r0, r4, #2128	; 0x850
  4b2e30:	e594e02c 	ldr	lr, [r4, #44]
  4b2e34:	edcd7a18 	fsts	s15, [sp, #96]
  4b2e38:	edcd7a1f 	fsts	s15, [sp, #124]
  4b2e3c:	e58d5058 	str	r5, [sp, #88]
  4b2e40:	ea000010 	b	4b2e88 <_ZN6PlayerC2Eb+0x440>
  4b2e44:	00000000 	.word	0x00000000
  4b2e48:	3feccccd 	.word	0x3feccccd
  4b2e4c:	3e99999a 	.word	0x3e99999a
  4b2e50:	009d2a3c 	.word	0x009d2a3c
  4b2e54:	00002c24 	.word	0x00002c24
  4b2e58:	00888328 	.word	0x00888328
  4b2e5c:	00000d8c 	.word	0x00000d8c
  4b2e60:	00003748 	.word	0x00003748
  4b2e64:	000047e0 	.word	0x000047e0
  4b2e68:	0000192c 	.word	0x0000192c
  4b2e6c:	000026a0 	.word	0x000026a0
  4b2e70:	0000084c 	.word	0x0000084c
  4b2e74:	00002d50 	.word	0x00002d50
  4b2e78:	00001430 	.word	0x00001430
  4b2e7c:	00887ee4 	.word	0x00887ee4
  4b2e80:	00887df4 	.word	0x00887df4
  4b2e84:	38d1b717 	.word	0x38d1b717
  4b2e88:	e1cd57b2 	strh	r5, [sp, #114]
  4b2e8c:	ed8d8a22 	fsts	s16, [sp, #136]
  4b2e90:	e58dc054 	str	ip, [sp, #84]
  4b2e94:	edcd8a23 	fsts	s17, [sp, #140]
  4b2e98:	e58d505c 	str	r5, [sp, #92]
  4b2e9c:	ed8d9a1a 	fsts	s18, [sp, #104]
  4b2ea0:	e5cd506c 	strb	r5, [sp, #108]
  4b2ea4:	ed8d8a19 	fsts	s16, [sp, #100]
  4b2ea8:	e58d5078 	str	r5, [sp, #120]
  4b2eac:	ed8d8a20 	fsts	s16, [sp, #128]
  4b2eb0:	e1cda7b0 	strh	sl, [sp, #112]
  4b2eb4:	ed8d8a21 	fsts	s16, [sp, #132]
  4b2eb8:	e58d3074 	str	r3, [sp, #116]
  4b2ebc:	e3a02006 	mov	r2, #6	; 0x6
  4b2ec0:	e1cd96be 	strh	r9, [sp, #110]
  4b2ec4:	e28d106e 	add	r1, sp, #110	; 0x6e
  4b2ec8:	e59e3000 	ldr	r3, [lr]
  4b2ecc:	e2800004 	add	r0, r0, #4	; 0x4
  4b2ed0:	e28dc074 	add	ip, sp, #116	; 0x74
  4b2ed4:	e58dc058 	str	ip, [sp, #88]
  4b2ed8:	e0833006 	add	r3, r3, r6
  4b2edc:	e1cd37b2 	strh	r3, [sp, #114]
  4b2ee0:	ebfaf833 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4b2ee4:	e28d1054 	add	r1, sp, #84	; 0x54
  4b2ee8:	e5940880 	ldr	r0, [r4, #2176]
  4b2eec:	eb12da7c 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4b2ef0:	e5940880 	ldr	r0, [r4, #2176]
  4b2ef4:	eb12db13 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4b2ef8:	e5943880 	ldr	r3, [r4, #2176]
  4b2efc:	edd37a0e 	flds	s15, [r3, #56]
  4b2f00:	ee277aa7 	fmuls	s14, s15, s15
  4b2f04:	edd36a0d 	flds	s13, [r3, #52]
  4b2f08:	ed936a22 	flds	s12, [r3, #136]
  4b2f0c:	edd37a24 	flds	s15, [r3, #144]
  4b2f10:	e2831034 	add	r1, r3, #52	; 0x34
  4b2f14:	e28d20a0 	add	r2, sp, #160	; 0xa0
  4b2f18:	e28dc094 	add	ip, sp, #148	; 0x94
  4b2f1c:	ee067aa6 	fmacs	s14, s13, s13
  4b2f20:	ee477a06 	fmacs	s15, s14, s12
  4b2f24:	edcd7a27 	fsts	s15, [sp, #156]
  4b2f28:	e8910003 	ldm	r1, {r0, r1}
  4b2f2c:	ed5f7a2c 	flds	s15, [pc, #-176]
  4b2f30:	ee17ba90 	fmrs	fp, s15
  4b2f34:	e522b010 	str	fp, [r2, #-16]!
  4b2f38:	e88c0003 	stm	ip, {r0, r1}
  4b2f3c:	e1a01002 	mov	r1, r2
  4b2f40:	e1a00003 	mov	r0, r3
  4b2f44:	eb12db7f 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4b2f48:	e59de004 	ldr	lr, [sp, #4]
  4b2f4c:	e59e301c 	ldr	r3, [lr, #28]
  4b2f50:	e1a00003 	mov	r0, r3
  4b2f54:	e5933000 	ldr	r3, [r3]
  4b2f58:	e1a0e00f 	mov	lr, pc
  4b2f5c:	e593f00c 	ldr	pc, [r3, #12]
  4b2f60:	e3022710 	movw	r2, #10000	; 0x2710
  4b2f64:	e5842b4c 	str	r2, [r4, #2892]
  4b2f68:	e3a03f4b 	mov	r3, #300	; 0x12c
  4b2f6c:	e51f2100 	ldr	r2, [pc, #-256]	; 4b2e74 <_ZN6PlayerC2Eb+0x42c>
  4b2f70:	e3a01003 	mov	r1, #3	; 0x3
  4b2f74:	e584389c 	str	r3, [r4, #2204]
  4b2f78:	e5843898 	str	r3, [r4, #2200]
  4b2f7c:	e7972002 	ldr	r2, [r7, r2]
  4b2f80:	e5843894 	str	r3, [r4, #2196]
  4b2f84:	e5841008 	str	r1, [r4, #8]
  4b2f88:	e5c466b0 	strb	r6, [r4, #1712]
  4b2f8c:	e5840bf0 	str	r0, [r4, #3056]
  4b2f90:	e5940848 	ldr	r0, [r4, #2120]
  4b2f94:	e5921000 	ldr	r1, [r2]
  4b2f98:	ebfe6dbf 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b2f9c:	e51f312c 	ldr	r3, [pc, #-300]	; 4b2e78 <_ZN6PlayerC2Eb+0x430>
  4b2fa0:	e58458d0 	str	r5, [r4, #2256]
  4b2fa4:	e7975003 	ldr	r5, [r7, r3]
  4b2fa8:	e5957000 	ldr	r7, [r5]
  4b2fac:	e3570000 	cmp	r7, #0	; 0x0
  4b2fb0:	0a000008 	beq	4b2fd8 <_ZN6PlayerC2Eb+0x590>
  4b2fb4:	e51f1140 	ldr	r1, [pc, #-320]	; 4b2e7c <_ZN6PlayerC2Eb+0x434>
  4b2fb8:	e1a00007 	mov	r0, r7
  4b2fbc:	e08f1001 	add	r1, pc, r1
  4b2fc0:	eb022961 	bl	53d54c <_ZNK19CharacterSFXManager11getSoundSetEPKc>
  4b2fc4:	e58408fc 	str	r0, [r4, #2300]
  4b2fc8:	e1a00004 	mov	r0, r4
  4b2fcc:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  4b2fd0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4b2fd4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b2fd8:	e51f1160 	ldr	r1, [pc, #-352]	; 4b2e80 <_ZN6PlayerC2Eb+0x438>
  4b2fdc:	e1a03006 	mov	r3, r6
  4b2fe0:	e3a02031 	mov	r2, #49	; 0x31
  4b2fe4:	e3a00014 	mov	r0, #20	; 0x14
  4b2fe8:	e08f1001 	add	r1, pc, r1
  4b2fec:	ebfb64ae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b2ff0:	e1a07000 	mov	r7, r0
  4b2ff4:	eb022155 	bl	53b550 <_ZN19CharacterSFXManagerC1Ev>
  4b2ff8:	e5857000 	str	r7, [r5]
  4b2ffc:	eaffffec 	b	4b2fb4 <_ZN6PlayerC2Eb+0x56c>
