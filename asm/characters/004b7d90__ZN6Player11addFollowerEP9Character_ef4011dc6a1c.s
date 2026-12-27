/* _ZN6Player11addFollowerEP9Character
 * Player::addFollower(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14836
 * Address: 0x004b7d90  Size: 0x340
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 14836
 * Status: analysis listing
 */

004b7d90 <_ZN6Player11addFollowerEP9Character>:
  4b7d90:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b7d94:	e5902ccc 	ldr	r2, [r0, #3276]
  4b7d98:	e5903cc8 	ldr	r3, [r0, #3272]
  4b7d9c:	e1a04000 	mov	r4, r0
  4b7da0:	e59f5314 	ldr	r5, [pc, #788]	; 4b80bc <_ZN6Player11addFollowerEP9Character+0x32c>
  4b7da4:	e1a06001 	mov	r6, r1
  4b7da8:	e1520003 	cmp	r2, r3
  4b7dac:	e08f5005 	add	r5, pc, r5
  4b7db0:	ba000014 	blt	4b7e08 <_ZN6Player11addFollowerEP9Character+0x78>
  4b7db4:	e591267c 	ldr	r2, [r1, #1660]
  4b7db8:	e3520000 	cmp	r2, #0	; 0x0
  4b7dbc:	da000011 	ble	4b7e08 <_ZN6Player11addFollowerEP9Character+0x78>
  4b7dc0:	e2807ec9 	add	r7, r0, #3216	; 0xc90
  4b7dc4:	e280aecb 	add	sl, r0, #3248	; 0xcb0
  4b7dc8:	e287700c 	add	r7, r7, #12	; 0xc
  4b7dcc:	e28aa008 	add	sl, sl, #8	; 0x8
  4b7dd0:	e3a08000 	mov	r8, #0	; 0x0
  4b7dd4:	e8170009 	ldmda	r7, {r0, r3}
  4b7dd8:	e5ba1004 	ldr	r1, [sl, #4]!
  4b7ddc:	e0600003 	rsb	r0, r0, r3
  4b7de0:	e1510140 	cmp	r1, r0, asr #2
  4b7de4:	2a000003 	bcs	4b7df8 <_ZN6Player11addFollowerEP9Character+0x68>
  4b7de8:	e5130004 	ldr	r0, [r3, #-4]
  4b7dec:	e3a01000 	mov	r1, #0	; 0x0
  4b7df0:	eb036795 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  4b7df4:	e596267c 	ldr	r2, [r6, #1660]
  4b7df8:	e2888001 	add	r8, r8, #1	; 0x1
  4b7dfc:	e287700c 	add	r7, r7, #12	; 0xc
  4b7e00:	e1580002 	cmp	r8, r2
  4b7e04:	bafffff2 	blt	4b7dd4 <_ZN6Player11addFollowerEP9Character+0x44>
  4b7e08:	e59f72b0 	ldr	r7, [pc, #688]	; 4b80c0 <_ZN6Player11addFollowerEP9Character+0x330>
  4b7e0c:	e7953007 	ldr	r3, [r5, r7]
  4b7e10:	e5d38000 	ldrb	r8, [r3]
  4b7e14:	e3580000 	cmp	r8, #0	; 0x0
  4b7e18:	0a000015 	beq	4b7e74 <_ZN6Player11addFollowerEP9Character+0xe4>
  4b7e1c:	e596567c 	ldr	r5, [r6, #1660]
  4b7e20:	e1a07085 	lsl	r7, r5, #1
  4b7e24:	e0871005 	add	r1, r7, r5
  4b7e28:	e1a01101 	lsl	r1, r1, #2
  4b7e2c:	e0842001 	add	r2, r4, r1
  4b7e30:	e2823ec9 	add	r3, r2, #3216	; 0xc90
  4b7e34:	e2833008 	add	r3, r3, #8	; 0x8
  4b7e38:	e5922ca0 	ldr	r2, [r2, #3232]
  4b7e3c:	e5939004 	ldr	r9, [r3, #4]
  4b7e40:	e1590002 	cmp	r9, r2
  4b7e44:	0a00003c 	beq	4b7f3c <_ZN6Player11addFollowerEP9Character+0x1ac>
  4b7e48:	e3590000 	cmp	r9, #0	; 0x0
  4b7e4c:	e0875005 	add	r5, r7, r5
  4b7e50:	15896000 	strne	r6, [r9]
  4b7e54:	e0845105 	add	r5, r4, r5, lsl #2
  4b7e58:	15939004 	ldrne	r9, [r3, #4]
  4b7e5c:	e2899004 	add	r9, r9, #4	; 0x4
  4b7e60:	e5859c9c 	str	r9, [r5, #3228]
  4b7e64:	e5943ccc 	ldr	r3, [r4, #3276]
  4b7e68:	e2833001 	add	r3, r3, #1	; 0x1
  4b7e6c:	e5843ccc 	str	r3, [r4, #3276]
  4b7e70:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b7e74:	ebfb62e4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7e78:	e5903004 	ldr	r3, [r0, #4]
  4b7e7c:	e3530000 	cmp	r3, #0	; 0x0
  4b7e80:	0a00000c 	beq	4b7eb8 <_ZN6Player11addFollowerEP9Character+0x128>
  4b7e84:	e59f3238 	ldr	r3, [pc, #568]	; 4b80c4 <_ZN6Player11addFollowerEP9Character+0x334>
  4b7e88:	e7953003 	ldr	r3, [r5, r3]
  4b7e8c:	e5930000 	ldr	r0, [r3]
  4b7e90:	ebfb66a6 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  4b7e94:	e3500000 	cmp	r0, #0	; 0x0
  4b7e98:	1a00000a 	bne	4b7ec8 <_ZN6Player11addFollowerEP9Character+0x138>
  4b7e9c:	e59f8224 	ldr	r8, [pc, #548]	; 4b80c8 <_ZN6Player11addFollowerEP9Character+0x338>
  4b7ea0:	e7953008 	ldr	r3, [r5, r8]
  4b7ea4:	e5d3a000 	ldrb	sl, [r3]
  4b7ea8:	e35a0000 	cmp	sl, #0	; 0x0
  4b7eac:	0a00000e 	beq	4b7eec <_ZN6Player11addFollowerEP9Character+0x15c>
  4b7eb0:	e3a02000 	mov	r2, #0	; 0x0
  4b7eb4:	e5c32000 	strb	r2, [r3]
  4b7eb8:	e7953007 	ldr	r3, [r5, r7]
  4b7ebc:	e3a02001 	mov	r2, #1	; 0x1
  4b7ec0:	e5c32000 	strb	r2, [r3]
  4b7ec4:	eaffffd4 	b	4b7e1c <_ZN6Player11addFollowerEP9Character+0x8c>
  4b7ec8:	ebfb62cf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7ecc:	e1a03008 	mov	r3, r8
  4b7ed0:	e59f81f0 	ldr	r8, [pc, #496]	; 4b80c8 <_ZN6Player11addFollowerEP9Character+0x338>
  4b7ed4:	e303113c 	movw	r1, #12604	; 0x313c
  4b7ed8:	e303228c 	movw	r2, #12940	; 0x328c
  4b7edc:	e5900004 	ldr	r0, [r0, #4]
  4b7ee0:	eb0418ee 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b7ee4:	e7953008 	ldr	r3, [r5, r8]
  4b7ee8:	eafffff0 	b	4b7eb0 <_ZN6Player11addFollowerEP9Character+0x120>
  4b7eec:	ebfaf512 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4b7ef0:	ebfaf541 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4b7ef4:	e2509000 	subs	r9, r0, #0	; 0x0
  4b7ef8:	0a000007 	beq	4b7f1c <_ZN6Player11addFollowerEP9Character+0x18c>
  4b7efc:	ebfb62c2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7f00:	e1a0300a 	mov	r3, sl
  4b7f04:	e303113c 	movw	r1, #12604	; 0x313c
  4b7f08:	e3032270 	movw	r2, #12912	; 0x3270
  4b7f0c:	e5900004 	ldr	r0, [r0, #4]
  4b7f10:	eb0418e2 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b7f14:	e7953008 	ldr	r3, [r5, r8]
  4b7f18:	eaffffe4 	b	4b7eb0 <_ZN6Player11addFollowerEP9Character+0x120>
  4b7f1c:	ebfb62ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b7f20:	e1a03009 	mov	r3, r9
  4b7f24:	e303113c 	movw	r1, #12604	; 0x313c
  4b7f28:	e303213d 	movw	r2, #12605	; 0x313d
  4b7f2c:	e5900004 	ldr	r0, [r0, #4]
  4b7f30:	eb0418da 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4b7f34:	e7953008 	ldr	r3, [r5, r8]
  4b7f38:	eaffffdc 	b	4b7eb0 <_ZN6Player11addFollowerEP9Character+0x120>
  4b7f3c:	e2811ec9 	add	r1, r1, #3216	; 0xc90
  4b7f40:	e2811008 	add	r1, r1, #8	; 0x8
  4b7f44:	e0848001 	add	r8, r4, r1
  4b7f48:	e1a00008 	mov	r0, r8
  4b7f4c:	eb017059 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  4b7f50:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4b7f54:	0a000055 	beq	4b80b0 <_ZN6Player11addFollowerEP9Character+0x320>
  4b7f58:	e1a00008 	mov	r0, r8
  4b7f5c:	eb017055 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  4b7f60:	e1a0a000 	mov	sl, r0
  4b7f64:	e1a00008 	mov	r0, r8
  4b7f68:	eb017052 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  4b7f6c:	e3500001 	cmp	r0, #1	; 0x1
  4b7f70:	208aa000 	addcs	sl, sl, r0
  4b7f74:	328aa001 	addcc	sl, sl, #1	; 0x1
  4b7f78:	e1a00008 	mov	r0, r8
  4b7f7c:	eb01704d 	bl	5140b8 <_ZNKSt6vectorIP9Character13GameAllocatorIS1_EE4sizeEv>
  4b7f80:	e15a0000 	cmp	sl, r0
  4b7f84:	33e0a003 	mvncc	sl, #3	; 0x3
  4b7f88:	33e08103 	mvncc	r8, #-1073741824	; 0xc0000000
  4b7f8c:	3a000003 	bcc	4b7fa0 <_ZN6Player11addFollowerEP9Character+0x210>
  4b7f90:	e3e08103 	mvn	r8, #-1073741824	; 0xc0000000
  4b7f94:	e15a0008 	cmp	sl, r8
  4b7f98:	31a0800a 	movcc	r8, sl
  4b7f9c:	e1a0a108 	lsl	sl, r8, #2
  4b7fa0:	e0873005 	add	r3, r7, r5
  4b7fa4:	e3580000 	cmp	r8, #0	; 0x0
  4b7fa8:	e0843103 	add	r3, r4, r3, lsl #2
  4b7fac:	e593bc98 	ldr	fp, [r3, #3224]
  4b7fb0:	e06bb009 	rsb	fp, fp, r9
  4b7fb4:	e1a0b14b 	asr	fp, fp, #2
  4b7fb8:	1a000038 	bne	4b80a0 <_ZN6Player11addFollowerEP9Character+0x310>
  4b7fbc:	e088310b 	add	r3, r8, fp, lsl #2
  4b7fc0:	e3530000 	cmp	r3, #0	; 0x0
  4b7fc4:	e0873005 	add	r3, r7, r5
  4b7fc8:	1788610b 	strne	r6, [r8, fp, lsl #2]
  4b7fcc:	e0843103 	add	r3, r4, r3, lsl #2
  4b7fd0:	e5931c98 	ldr	r1, [r3, #3224]
  4b7fd4:	e1590001 	cmp	r9, r1
  4b7fd8:	01a06008 	moveq	r6, r8
  4b7fdc:	0a00000d 	beq	4b8018 <_ZN6Player11addFollowerEP9Character+0x288>
  4b7fe0:	e2810004 	add	r0, r1, #4	; 0x4
  4b7fe4:	e3a03000 	mov	r3, #0	; 0x0
  4b7fe8:	e0600009 	rsb	r0, r0, r9
  4b7fec:	e3c00003 	bic	r0, r0, #3	; 0x3
  4b7ff0:	e2800004 	add	r0, r0, #4	; 0x4
  4b7ff4:	e0882003 	add	r2, r8, r3
  4b7ff8:	e3520000 	cmp	r2, #0	; 0x0
  4b7ffc:	17912003 	ldrne	r2, [r1, r3]
  4b8000:	17882003 	strne	r2, [r8, r3]
  4b8004:	e2833004 	add	r3, r3, #4	; 0x4
  4b8008:	e1530000 	cmp	r3, r0
  4b800c:	1afffff8 	bne	4b7ff4 <_ZN6Player11addFollowerEP9Character+0x264>
  4b8010:	e0819003 	add	r9, r1, r3
  4b8014:	e0886003 	add	r6, r8, r3
  4b8018:	e0873005 	add	r3, r7, r5
  4b801c:	e2866004 	add	r6, r6, #4	; 0x4
  4b8020:	e0843103 	add	r3, r4, r3, lsl #2
  4b8024:	e5930c9c 	ldr	r0, [r3, #3228]
  4b8028:	e1590000 	cmp	r9, r0
  4b802c:	0a00000d 	beq	4b8068 <_ZN6Player11addFollowerEP9Character+0x2d8>
  4b8030:	e1a02009 	mov	r2, r9
  4b8034:	e1a03006 	mov	r3, r6
  4b8038:	e3530000 	cmp	r3, #0	; 0x0
  4b803c:	15921000 	ldrne	r1, [r2]
  4b8040:	e2822004 	add	r2, r2, #4	; 0x4
  4b8044:	15831000 	strne	r1, [r3]
  4b8048:	e1500002 	cmp	r0, r2
  4b804c:	e2833004 	add	r3, r3, #4	; 0x4
  4b8050:	1afffff8 	bne	4b8038 <_ZN6Player11addFollowerEP9Character+0x2a8>
  4b8054:	e2893004 	add	r3, r9, #4	; 0x4
  4b8058:	e0633000 	rsb	r3, r3, r0
  4b805c:	e3c33003 	bic	r3, r3, #3	; 0x3
  4b8060:	e2833004 	add	r3, r3, #4	; 0x4
  4b8064:	e0866003 	add	r6, r6, r3
  4b8068:	e0873005 	add	r3, r7, r5
  4b806c:	e0843103 	add	r3, r4, r3, lsl #2
  4b8070:	e5930c98 	ldr	r0, [r3, #3224]
  4b8074:	e3500000 	cmp	r0, #0	; 0x0
  4b8078:	0a000001 	beq	4b8084 <_ZN6Player11addFollowerEP9Character+0x2f4>
  4b807c:	e3a01000 	mov	r1, #0	; 0x0
  4b8080:	ebfb50be 	bl	38c380 <_Z10CustomFreePvi>
  4b8084:	e0873005 	add	r3, r7, r5
  4b8088:	e088a00a 	add	sl, r8, sl
  4b808c:	e0843103 	add	r3, r4, r3, lsl #2
  4b8090:	e583aca0 	str	sl, [r3, #3232]
  4b8094:	e5836c9c 	str	r6, [r3, #3228]
  4b8098:	e5838c98 	str	r8, [r3, #3224]
  4b809c:	eaffff70 	b	4b7e64 <_ZN6Player11addFollowerEP9Character+0xd4>
  4b80a0:	e1a0000a 	mov	r0, sl
  4b80a4:	ebfb50af 	bl	38c368 <_Z11CustomAllocj>
  4b80a8:	e1a08000 	mov	r8, r0
  4b80ac:	eaffffc2 	b	4b7fbc <_ZN6Player11addFollowerEP9Character+0x22c>
  4b80b0:	e59f0014 	ldr	r0, [pc, #20]	; 4b80cc <_ZN6Player11addFollowerEP9Character+0x33c>
  4b80b4:	e08f0000 	add	r0, pc, r0
  4b80b8:	eb1e051c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4b80bc:	009cd6f8 	.word	0x009cd6f8
  4b80c0:	000006b0 	.word	0x000006b0
  4b80c4:	000047e0 	.word	0x000047e0
  4b80c8:	00000e30 	.word	0x00000e30
  4b80cc:	00871de8 	.word	0x00871de8
