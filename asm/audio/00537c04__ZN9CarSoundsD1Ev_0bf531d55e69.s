/* _ZN9CarSoundsD1Ev
 * CarSounds::~CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 512
 * Address: 0x00537c04  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 512
 * Status: analysis listing
 */

00537c04 <_ZN9CarSoundsD1Ev>:
  537c04:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  537c08:	e5d03008 	ldrb	r3, [r0, #8]
  537c0c:	e59f8368 	ldr	r8, [pc, #872]	; 537f7c <_ZN9CarSoundsD1Ev+0x378>
  537c10:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  537c14:	e3530000 	cmp	r3, #0	; 0x0
  537c18:	e1a04000 	mov	r4, r0
  537c1c:	e08f8008 	add	r8, pc, r8
  537c20:	1a00004e 	bne	537d60 <_ZN9CarSoundsD1Ev+0x15c>
  537c24:	e2806e72 	add	r6, r0, #1824	; 0x720
  537c28:	e2807e79 	add	r7, r0, #1936	; 0x790
  537c2c:	e2808e7f 	add	r8, r0, #2032	; 0x7f0
  537c30:	e2866008 	add	r6, r6, #8	; 0x8
  537c34:	e2877008 	add	r7, r7, #8	; 0x8
  537c38:	e2888008 	add	r8, r8, #8	; 0x8
  537c3c:	e2845e92 	add	r5, r4, #2336	; 0x920
  537c40:	e2840e9a 	add	r0, r4, #2464	; 0x9a0
  537c44:	eb0f82eb 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537c48:	e5943978 	ldr	r3, [r4, #2424]
  537c4c:	e2850058 	add	r0, r5, #88	; 0x58
  537c50:	e285a008 	add	sl, r5, #8	; 0x8
  537c54:	e1a0e00f 	mov	lr, pc
  537c58:	e593f000 	ldr	pc, [r3]
  537c5c:	e5953030 	ldr	r3, [r5, #48]
  537c60:	e2840e95 	add	r0, r4, #2384	; 0x950
  537c64:	e1a0e00f 	mov	lr, pc
  537c68:	e593f000 	ldr	pc, [r3]
  537c6c:	e5943928 	ldr	r3, [r4, #2344]
  537c70:	e1a0000a 	mov	r0, sl
  537c74:	e1a0e00f 	mov	lr, pc
  537c78:	e593f000 	ldr	pc, [r3]
  537c7c:	e2840e8f 	add	r0, r4, #2288	; 0x8f0
  537c80:	eb0f82dc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537c84:	e2840d23 	add	r0, r4, #2240	; 0x8c0
  537c88:	e2800008 	add	r0, r0, #8	; 0x8
  537c8c:	eb0f81f6 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537c90:	e2840d22 	add	r0, r4, #2176	; 0x880
  537c94:	e2800008 	add	r0, r0, #8	; 0x8
  537c98:	eb0f82d6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537c9c:	e2840e86 	add	r0, r4, #2144	; 0x860
  537ca0:	eb0f81f1 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537ca4:	e2840e82 	add	r0, r4, #2080	; 0x820
  537ca8:	eb0f82d2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537cac:	e1a00008 	mov	r0, r8
  537cb0:	eb0f81ed 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537cb4:	e2840d1f 	add	r0, r4, #1984	; 0x7c0
  537cb8:	eb0f82ce 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537cbc:	e1a00007 	mov	r0, r7
  537cc0:	eb0f81e9 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537cc4:	e2840e75 	add	r0, r4, #1872	; 0x750
  537cc8:	eb0f82ca 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  537ccc:	e1a00006 	mov	r0, r6
  537cd0:	eb0f81e5 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537cd4:	e2846e57 	add	r6, r4, #1392	; 0x570
  537cd8:	e2865f66 	add	r5, r6, #408	; 0x198
  537cdc:	e2866008 	add	r6, r6, #8	; 0x8
  537ce0:	e5353028 	ldr	r3, [r5, #-40]!
  537ce4:	e1a00005 	mov	r0, r5
  537ce8:	e1a0e00f 	mov	lr, pc
  537cec:	e593f000 	ldr	pc, [r3]
  537cf0:	e1550006 	cmp	r5, r6
  537cf4:	1afffff9 	bne	537ce0 <_ZN9CarSoundsD1Ev+0xdc>
  537cf8:	e2846ffa 	add	r6, r4, #1000	; 0x3e8
  537cfc:	e2865e19 	add	r5, r6, #400	; 0x190
  537d00:	e5353028 	ldr	r3, [r5, #-40]!
  537d04:	e1a00005 	mov	r0, r5
  537d08:	e1a0e00f 	mov	lr, pc
  537d0c:	e593f000 	ldr	pc, [r3]
  537d10:	e1550006 	cmp	r5, r6
  537d14:	1afffff9 	bne	537d00 <_ZN9CarSoundsD1Ev+0xfc>
  537d18:	e2846f8e 	add	r6, r4, #568	; 0x238
  537d1c:	e2845ff2 	add	r5, r4, #968	; 0x3c8
  537d20:	e5353028 	ldr	r3, [r5, #-40]!
  537d24:	e1a00005 	mov	r0, r5
  537d28:	e1a0e00f 	mov	lr, pc
  537d2c:	e593f000 	ldr	pc, [r3]
  537d30:	e1550006 	cmp	r5, r6
  537d34:	1afffff9 	bne	537d20 <_ZN9CarSoundsD1Ev+0x11c>
  537d38:	e28460a8 	add	r6, r4, #168	; 0xa8
  537d3c:	e5353028 	ldr	r3, [r5, #-40]!
  537d40:	e1a00005 	mov	r0, r5
  537d44:	e1a0e00f 	mov	lr, pc
  537d48:	e593f000 	ldr	pc, [r3]
  537d4c:	e1550006 	cmp	r5, r6
  537d50:	1afffff9 	bne	537d3c <_ZN9CarSoundsD1Ev+0x138>
  537d54:	e1a00004 	mov	r0, r4
  537d58:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  537d5c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  537d60:	e3a05000 	mov	r5, #0	; 0x0
  537d64:	e3a01001 	mov	r1, #1	; 0x1
  537d68:	e5805000 	str	r5, [r0]
  537d6c:	eb00050d 	bl	5391a8 <_ZN9CarSounds13StopAllSoundsEb>
  537d70:	e59430a4 	ldr	r3, [r4, #164]
  537d74:	e1530005 	cmp	r3, r5
  537d78:	da00007d 	ble	537f74 <_ZN9CarSoundsD1Ev+0x370>
  537d7c:	e59f91fc 	ldr	r9, [pc, #508]	; 537f80 <_ZN9CarSoundsD1Ev+0x37c>
  537d80:	e28d70a8 	add	r7, sp, #168	; 0xa8
  537d84:	e1a06005 	mov	r6, r5
  537d88:	e798a009 	ldr	sl, [r8, r9]
  537d8c:	e28aa008 	add	sl, sl, #8	; 0x8
  537d90:	e0850105 	add	r0, r5, r5, lsl #2
  537d94:	e1a01007 	mov	r1, r7
  537d98:	e3e03000 	mvn	r3, #0	; 0x0
  537d9c:	e3e02000 	mvn	r2, #0	; 0x0
  537da0:	e0840180 	add	r0, r4, r0, lsl #3
  537da4:	e1cd2bf0 	strd	r2, [sp, #176]
  537da8:	e28000a8 	add	r0, r0, #168	; 0xa8
  537dac:	e58d60b8 	str	r6, [sp, #184]
  537db0:	e58d60bc 	str	r6, [sp, #188]
  537db4:	e2855001 	add	r5, r5, #1	; 0x1
  537db8:	e58d60c0 	str	r6, [sp, #192]
  537dbc:	e58d60c4 	str	r6, [sp, #196]
  537dc0:	e58d60c8 	str	r6, [sp, #200]
  537dc4:	e58da0a8 	str	sl, [sp, #168]
  537dc8:	eb0f820a 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537dcc:	e1a00007 	mov	r0, r7
  537dd0:	eb0f81a5 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537dd4:	e59430a4 	ldr	r3, [r4, #164]
  537dd8:	e1530005 	cmp	r3, r5
  537ddc:	caffffeb 	bgt	537d90 <_ZN9CarSoundsD1Ev+0x18c>
  537de0:	e59403cc 	ldr	r0, [r4, #972]
  537de4:	ebf951ff 	bl	38c5e8 <_Z7VoxFreePv>
  537de8:	e59403d0 	ldr	r0, [r4, #976]
  537dec:	ebf951fd 	bl	38c5e8 <_Z7VoxFreePv>
  537df0:	e59403d4 	ldr	r0, [r4, #980]
  537df4:	ebf951fb 	bl	38c5e8 <_Z7VoxFreePv>
  537df8:	e59433e4 	ldr	r3, [r4, #996]
  537dfc:	e3530000 	cmp	r3, #0	; 0x0
  537e00:	da000018 	ble	537e68 <_ZN9CarSoundsD1Ev+0x264>
  537e04:	e798a009 	ldr	sl, [r8, r9]
  537e08:	e3a05000 	mov	r5, #0	; 0x0
  537e0c:	e28d7080 	add	r7, sp, #128	; 0x80
  537e10:	e1a06005 	mov	r6, r5
  537e14:	e28aa008 	add	sl, sl, #8	; 0x8
  537e18:	e0850105 	add	r0, r5, r5, lsl #2
  537e1c:	e1a01007 	mov	r1, r7
  537e20:	e3e03000 	mvn	r3, #0	; 0x0
  537e24:	e3e02000 	mvn	r2, #0	; 0x0
  537e28:	e0840180 	add	r0, r4, r0, lsl #3
  537e2c:	e1cd28f8 	strd	r2, [sp, #136]
  537e30:	e2800ffa 	add	r0, r0, #1000	; 0x3e8
  537e34:	e58d6090 	str	r6, [sp, #144]
  537e38:	e58d6094 	str	r6, [sp, #148]
  537e3c:	e2855001 	add	r5, r5, #1	; 0x1
  537e40:	e58d6098 	str	r6, [sp, #152]
  537e44:	e58d609c 	str	r6, [sp, #156]
  537e48:	e58d60a0 	str	r6, [sp, #160]
  537e4c:	e58da080 	str	sl, [sp, #128]
  537e50:	eb0f81e8 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537e54:	e1a00007 	mov	r0, r7
  537e58:	eb0f8183 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537e5c:	e59433e4 	ldr	r3, [r4, #996]
  537e60:	e1530005 	cmp	r3, r5
  537e64:	caffffeb 	bgt	537e18 <_ZN9CarSoundsD1Ev+0x214>
  537e68:	e594070c 	ldr	r0, [r4, #1804]
  537e6c:	e28db0d0 	add	fp, sp, #208	; 0xd0
  537e70:	ebf951dc 	bl	38c5e8 <_Z7VoxFreePv>
  537e74:	e5940710 	ldr	r0, [r4, #1808]
  537e78:	ebf951da 	bl	38c5e8 <_Z7VoxFreePv>
  537e7c:	e5940714 	ldr	r0, [r4, #1812]
  537e80:	ebf951d8 	bl	38c5e8 <_Z7VoxFreePv>
  537e84:	e2846e72 	add	r6, r4, #1824	; 0x720
  537e88:	e7983009 	ldr	r3, [r8, r9]
  537e8c:	e2866008 	add	r6, r6, #8	; 0x8
  537e90:	e1a00006 	mov	r0, r6
  537e94:	e3a05000 	mov	r5, #0	; 0x0
  537e98:	e283c008 	add	ip, r3, #8	; 0x8
  537e9c:	e52bc078 	str	ip, [fp, #-120]!
  537ea0:	e1a0100b 	mov	r1, fp
  537ea4:	e3e02000 	mvn	r2, #0	; 0x0
  537ea8:	e3e03000 	mvn	r3, #0	; 0x0
  537eac:	e58dc004 	str	ip, [sp, #4]
  537eb0:	e1cd26f0 	strd	r2, [sp, #96]
  537eb4:	e28d90d0 	add	r9, sp, #208	; 0xd0
  537eb8:	e58d5068 	str	r5, [sp, #104]
  537ebc:	e2847e79 	add	r7, r4, #1936	; 0x790
  537ec0:	e58d506c 	str	r5, [sp, #108]
  537ec4:	e2877008 	add	r7, r7, #8	; 0x8
  537ec8:	e58d5070 	str	r5, [sp, #112]
  537ecc:	e1a0a009 	mov	sl, r9
  537ed0:	e58d5074 	str	r5, [sp, #116]
  537ed4:	e2848e7f 	add	r8, r4, #2032	; 0x7f0
  537ed8:	e58d5078 	str	r5, [sp, #120]
  537edc:	eb0f81c5 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537ee0:	e1a0000b 	mov	r0, fp
  537ee4:	e2888008 	add	r8, r8, #8	; 0x8
  537ee8:	eb0f815f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537eec:	e59dc004 	ldr	ip, [sp, #4]
  537ef0:	e1a00007 	mov	r0, r7
  537ef4:	e3e02000 	mvn	r2, #0	; 0x0
  537ef8:	e3e03000 	mvn	r3, #0	; 0x0
  537efc:	e58d5040 	str	r5, [sp, #64]
  537f00:	e529c0a0 	str	ip, [r9, #-160]!
  537f04:	e1a01009 	mov	r1, r9
  537f08:	e1cd23f8 	strd	r2, [sp, #56]
  537f0c:	e58dc004 	str	ip, [sp, #4]
  537f10:	e58d5044 	str	r5, [sp, #68]
  537f14:	e58d5048 	str	r5, [sp, #72]
  537f18:	e58d504c 	str	r5, [sp, #76]
  537f1c:	e58d5050 	str	r5, [sp, #80]
  537f20:	eb0f81b4 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537f24:	e1a00009 	mov	r0, r9
  537f28:	eb0f814f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537f2c:	e59dc004 	ldr	ip, [sp, #4]
  537f30:	e1a00008 	mov	r0, r8
  537f34:	e3e02000 	mvn	r2, #0	; 0x0
  537f38:	e3e03000 	mvn	r3, #0	; 0x0
  537f3c:	e58d5028 	str	r5, [sp, #40]
  537f40:	e52ac0c8 	str	ip, [sl, #-200]!
  537f44:	e1a0100a 	mov	r1, sl
  537f48:	e1cd21f0 	strd	r2, [sp, #16]
  537f4c:	e58d5018 	str	r5, [sp, #24]
  537f50:	e58d501c 	str	r5, [sp, #28]
  537f54:	e58d5020 	str	r5, [sp, #32]
  537f58:	e58d5024 	str	r5, [sp, #36]
  537f5c:	eb0f81a5 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  537f60:	e1a0000a 	mov	r0, sl
  537f64:	eb0f8140 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  537f68:	e1a00004 	mov	r0, r4
  537f6c:	eb000296 	bl	5389cc <_ZN9CarSounds17RemoveTurboSoundsEv>
  537f70:	eaffff31 	b	537c3c <_ZN9CarSoundsD1Ev+0x38>
  537f74:	e59f9004 	ldr	r9, [pc, #4]	; 537f80 <_ZN9CarSoundsD1Ev+0x37c>
  537f78:	eaffff98 	b	537de0 <_ZN9CarSoundsD1Ev+0x1dc>
  537f7c:	0094d888 	.word	0x0094d888
  537f80:	00001950 	.word	0x00001950
