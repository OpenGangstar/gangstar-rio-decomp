/* _ZN16SpawnZoneTweakerC2EP8SpawnMgr
 * SpawnZoneTweaker::SpawnZoneTweaker(SpawnMgr*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1485
 * Address: 0x004c6bcc  Size: 0x368
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZoneTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1485
 * Status: analysis listing
 */

004c6bcc <_ZN16SpawnZoneTweakerC2EP8SpawnMgr>:
  4c6bcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c6bd0:	e59f8304 	ldr	r8, [pc, #772]	; 4c6edc <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x310>
  4c6bd4:	e59f2304 	ldr	r2, [pc, #772]	; 4c6ee0 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x314>
  4c6bd8:	e24ddf4b 	sub	sp, sp, #300	; 0x12c
  4c6bdc:	e08f8008 	add	r8, pc, r8
  4c6be0:	e1a05001 	mov	r5, r1
  4c6be4:	e28dc024 	add	ip, sp, #36	; 0x24
  4c6be8:	e58dc008 	str	ip, [sp, #8]
  4c6bec:	e58d2010 	str	r2, [sp, #16]
  4c6bf0:	e3073abc 	movw	r3, #31420	; 0x7abc
  4c6bf4:	e7981002 	ldr	r1, [r8, r2]
  4c6bf8:	e3403001 	movt	r3, #1	; 0x1
  4c6bfc:	e59f22e0 	ldr	r2, [pc, #736]	; 4c6ee4 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x318>
  4c6c00:	e1a06000 	mov	r6, r0
  4c6c04:	e59fc2dc 	ldr	ip, [pc, #732]	; 4c6ee8 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x31c>
  4c6c08:	e280b05c 	add	fp, r0, #92	; 0x5c
  4c6c0c:	e5911000 	ldr	r1, [r1]
  4c6c10:	e7982002 	ldr	r2, [r8, r2]
  4c6c14:	e58dc00c 	str	ip, [sp, #12]
  4c6c18:	e280c008 	add	ip, r0, #8	; 0x8
  4c6c1c:	e58d1124 	str	r1, [sp, #292]
  4c6c20:	e1a0900c 	mov	r9, ip
  4c6c24:	e5922000 	ldr	r2, [r2]
  4c6c28:	e58dc004 	str	ip, [sp, #4]
  4c6c2c:	e7924003 	ldr	r4, [r2, r3]
  4c6c30:	eb111f5f 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  4c6c34:	e59d100c 	ldr	r1, [sp, #12]
  4c6c38:	e3a0200b 	mov	r2, #11	; 0xb
  4c6c3c:	e59f32a8 	ldr	r3, [pc, #680]	; 4c6eec <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x320>
  4c6c40:	e2860040 	add	r0, r6, #64	; 0x40
  4c6c44:	e5864054 	str	r4, [r6, #84]
  4c6c48:	e798c001 	ldr	ip, [r8, r1]
  4c6c4c:	e7983003 	ldr	r3, [r8, r3]
  4c6c50:	e59f1298 	ldr	r1, [pc, #664]	; 4c6ef0 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x324>
  4c6c54:	e28cc00c 	add	ip, ip, #12	; 0xc
  4c6c58:	e2833008 	add	r3, r3, #8	; 0x8
  4c6c5c:	e586c05c 	str	ip, [r6, #92]
  4c6c60:	e5863000 	str	r3, [r6]
  4c6c64:	e08f1001 	add	r1, pc, r1
  4c6c68:	e5865058 	str	r5, [r6, #88]
  4c6c6c:	eb1ea445 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6c70:	e59f127c 	ldr	r1, [pc, #636]	; 4c6ef4 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x328>
  4c6c74:	e3a02008 	mov	r2, #8	; 0x8
  4c6c78:	e1a0000b 	mov	r0, fp
  4c6c7c:	e08f1001 	add	r1, pc, r1
  4c6c80:	eb1ea440 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6c84:	e1a00006 	mov	r0, r6
  4c6c88:	eb015876 	bl	51ce68 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1fac>
  4c6c8c:	e5962058 	ldr	r2, [r6, #88]
  4c6c90:	e30e10a4 	movw	r1, #57508	; 0xe0a4
  4c6c94:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4c6c98:	e59d0008 	ldr	r0, [sp, #8]
  4c6c9c:	e7923003 	ldr	r3, [r2, r3]
  4c6ca0:	e7922001 	ldr	r2, [r2, r1]
  4c6ca4:	e59f124c 	ldr	r1, [pc, #588]	; 4c6ef8 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x32c>
  4c6ca8:	e0632002 	rsb	r2, r3, r2
  4c6cac:	e08f1001 	add	r1, pc, r1
  4c6cb0:	e1a02142 	asr	r2, r2, #2
  4c6cb4:	e2422001 	sub	r2, r2, #1	; 0x1
  4c6cb8:	ebfaa953 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4c6cbc:	e59f1238 	ldr	r1, [pc, #568]	; 4c6efc <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x330>
  4c6cc0:	e28d0018 	add	r0, sp, #24	; 0x18
  4c6cc4:	e28d2020 	add	r2, sp, #32	; 0x20
  4c6cc8:	e08f1001 	add	r1, pc, r1
  4c6ccc:	eb1e9f12 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  4c6cd0:	e596400c 	ldr	r4, [r6, #12]
  4c6cd4:	e3540000 	cmp	r4, #0	; 0x0
  4c6cd8:	0a000072 	beq	4c6ea8 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x2dc>
  4c6cdc:	e59da018 	ldr	sl, [sp, #24]
  4c6ce0:	e24a200c 	sub	r2, sl, #12	; 0xc
  4c6ce4:	e58d2014 	str	r2, [sp, #20]
  4c6ce8:	e51a700c 	ldr	r7, [sl, #-12]
  4c6cec:	e5943010 	ldr	r3, [r4, #16]
  4c6cf0:	e1a0100a 	mov	r1, sl
  4c6cf4:	e1a00003 	mov	r0, r3
  4c6cf8:	e513500c 	ldr	r5, [r3, #-12]
  4c6cfc:	e1570005 	cmp	r7, r5
  4c6d00:	31a02007 	movcc	r2, r7
  4c6d04:	21a02005 	movcs	r2, r5
  4c6d08:	ebfaa801 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c6d0c:	e3500000 	cmp	r0, #0	; 0x0
  4c6d10:	00670005 	rsbeq	r0, r7, r5
  4c6d14:	e3500000 	cmp	r0, #0	; 0x0
  4c6d18:	a1a09004 	movge	r9, r4
  4c6d1c:	b594400c 	ldrlt	r4, [r4, #12]
  4c6d20:	a5944008 	ldrge	r4, [r4, #8]
  4c6d24:	e3540000 	cmp	r4, #0	; 0x0
  4c6d28:	1affffef 	bne	4c6cec <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x120>
  4c6d2c:	e59d4014 	ldr	r4, [sp, #20]
  4c6d30:	e59d3004 	ldr	r3, [sp, #4]
  4c6d34:	e1530009 	cmp	r3, r9
  4c6d38:	0a000058 	beq	4c6ea0 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x2d4>
  4c6d3c:	e5993010 	ldr	r3, [r9, #16]
  4c6d40:	e1a0000a 	mov	r0, sl
  4c6d44:	e5945000 	ldr	r5, [r4]
  4c6d48:	e1a01003 	mov	r1, r3
  4c6d4c:	e513700c 	ldr	r7, [r3, #-12]
  4c6d50:	e1570005 	cmp	r7, r5
  4c6d54:	31a02007 	movcc	r2, r7
  4c6d58:	21a02005 	movcs	r2, r5
  4c6d5c:	ebfaa7ec 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c6d60:	e3500000 	cmp	r0, #0	; 0x0
  4c6d64:	00670005 	rsbeq	r0, r7, r5
  4c6d68:	e3500000 	cmp	r0, #0	; 0x0
  4c6d6c:	ba00004b 	blt	4c6ea0 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x2d4>
  4c6d70:	e59dc00c 	ldr	ip, [sp, #12]
  4c6d74:	e798300c 	ldr	r3, [r8, ip]
  4c6d78:	e1540003 	cmp	r4, r3
  4c6d7c:	1a00004d 	bne	4c6eb8 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x2ec>
  4c6d80:	e59d1004 	ldr	r1, [sp, #4]
  4c6d84:	e1510009 	cmp	r1, r9
  4c6d88:	0a00000a 	beq	4c6db8 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x1ec>
  4c6d8c:	e59d0008 	ldr	r0, [sp, #8]
  4c6d90:	ebfaa5f3 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4c6d94:	e59d1008 	ldr	r1, [sp, #8]
  4c6d98:	e1a02000 	mov	r2, r0
  4c6d9c:	e289001c 	add	r0, r9, #28	; 0x1c
  4c6da0:	eb1ea3f8 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6da4:	e59f1154 	ldr	r1, [pc, #340]	; 4c6f00 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x334>
  4c6da8:	e2890020 	add	r0, r9, #32	; 0x20
  4c6dac:	e3a02000 	mov	r2, #0	; 0x0
  4c6db0:	e08f1001 	add	r1, pc, r1
  4c6db4:	eb1ea3f3 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  4c6db8:	e59f1144 	ldr	r1, [pc, #324]	; 4c6f04 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x338>
  4c6dbc:	e1a00006 	mov	r0, r6
  4c6dc0:	e1a0200b 	mov	r2, fp
  4c6dc4:	e08f1001 	add	r1, pc, r1
  4c6dc8:	ebfb12be 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c6dcc:	e59f1134 	ldr	r1, [pc, #308]	; 4c6f08 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x33c>
  4c6dd0:	e1a00006 	mov	r0, r6
  4c6dd4:	e1a0200b 	mov	r2, fp
  4c6dd8:	e08f1001 	add	r1, pc, r1
  4c6ddc:	ebfb12b9 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c6de0:	e59f3124 	ldr	r3, [pc, #292]	; 4c6f0c <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x340>
  4c6de4:	e59f1124 	ldr	r1, [pc, #292]	; 4c6f10 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x344>
  4c6de8:	e1a00006 	mov	r0, r6
  4c6dec:	e7982003 	ldr	r2, [r8, r3]
  4c6df0:	e08f1001 	add	r1, pc, r1
  4c6df4:	ebfb12e6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c6df8:	e1a00006 	mov	r0, r6
  4c6dfc:	eb01586c 	bl	51cfb4 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x20f8>
  4c6e00:	e59f310c 	ldr	r3, [pc, #268]	; 4c6f14 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x348>
  4c6e04:	e59f110c 	ldr	r1, [pc, #268]	; 4c6f18 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x34c>
  4c6e08:	e1a00006 	mov	r0, r6
  4c6e0c:	e7982003 	ldr	r2, [r8, r3]
  4c6e10:	e08f1001 	add	r1, pc, r1
  4c6e14:	ebfb12de 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c6e18:	e59f30fc 	ldr	r3, [pc, #252]	; 4c6f1c <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x350>
  4c6e1c:	e59f10fc 	ldr	r1, [pc, #252]	; 4c6f20 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x354>
  4c6e20:	e1a00006 	mov	r0, r6
  4c6e24:	e7982003 	ldr	r2, [r8, r3]
  4c6e28:	e08f1001 	add	r1, pc, r1
  4c6e2c:	ebfb12d8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c6e30:	e59f30ec 	ldr	r3, [pc, #236]	; 4c6f24 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x358>
  4c6e34:	e59f10ec 	ldr	r1, [pc, #236]	; 4c6f28 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x35c>
  4c6e38:	e1a00006 	mov	r0, r6
  4c6e3c:	e7982003 	ldr	r2, [r8, r3]
  4c6e40:	e08f1001 	add	r1, pc, r1
  4c6e44:	ebfb12d2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4c6e48:	e596303c 	ldr	r3, [r6, #60]
  4c6e4c:	e59f10d8 	ldr	r1, [pc, #216]	; 4c6f2c <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x360>
  4c6e50:	e1a00006 	mov	r0, r6
  4c6e54:	e1a0200b 	mov	r2, fp
  4c6e58:	e593301c 	ldr	r3, [r3, #28]
  4c6e5c:	e08f1001 	add	r1, pc, r1
  4c6e60:	e586303c 	str	r3, [r6, #60]
  4c6e64:	ebfb1297 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c6e68:	e59f10c0 	ldr	r1, [pc, #192]	; 4c6f30 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x364>
  4c6e6c:	e1a0200b 	mov	r2, fp
  4c6e70:	e1a00006 	mov	r0, r6
  4c6e74:	e08f1001 	add	r1, pc, r1
  4c6e78:	ebfb1292 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  4c6e7c:	e59d2010 	ldr	r2, [sp, #16]
  4c6e80:	e1a00006 	mov	r0, r6
  4c6e84:	e7983002 	ldr	r3, [r8, r2]
  4c6e88:	e59d2124 	ldr	r2, [sp, #292]
  4c6e8c:	e5933000 	ldr	r3, [r3]
  4c6e90:	e1520003 	cmp	r2, r3
  4c6e94:	1a000006 	bne	4c6eb4 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x2e8>
  4c6e98:	e28ddf4b 	add	sp, sp, #300	; 0x12c
  4c6e9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c6ea0:	e59d9004 	ldr	r9, [sp, #4]
  4c6ea4:	eaffffb1 	b	4c6d70 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x1a4>
  4c6ea8:	e59da018 	ldr	sl, [sp, #24]
  4c6eac:	e24a400c 	sub	r4, sl, #12	; 0xc
  4c6eb0:	eaffff9e 	b	4c6d30 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x164>
  4c6eb4:	ebfaa6dc 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4c6eb8:	e2840008 	add	r0, r4, #8	; 0x8
  4c6ebc:	e3e01000 	mvn	r1, #0	; 0x0
  4c6ec0:	eb1ef406 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c6ec4:	e3500000 	cmp	r0, #0	; 0x0
  4c6ec8:	caffffac 	bgt	4c6d80 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x1b4>
  4c6ecc:	e1a00004 	mov	r0, r4
  4c6ed0:	e28d101c 	add	r1, sp, #28	; 0x1c
  4c6ed4:	eb1e9c26 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  4c6ed8:	eaffffa8 	b	4c6d80 <_ZN16SpawnZoneTweakerC2EP8SpawnMgr+0x1b4>
  4c6edc:	009be8c8 	.word	0x009be8c8
  4c6ee0:	00004038 	.word	0x00004038
  4c6ee4:	000047e0 	.word	0x000047e0
  4c6ee8:	00004b4c 	.word	0x00004b4c
  4c6eec:	00002394 	.word	0x00002394
  4c6ef0:	00874540 	.word	0x00874540
  4c6ef4:	00867bbc 	.word	0x00867bbc
  4c6ef8:	00874504 	.word	0x00874504
  4c6efc:	008744f0 	.word	0x008744f0
  4c6f00:	008ad734 	.word	0x008ad734
  4c6f04:	008743fc 	.word	0x008743fc
  4c6f08:	00874400 	.word	0x00874400
  4c6f0c:	00002a90 	.word	0x00002a90
  4c6f10:	008743fc 	.word	0x008743fc
  4c6f14:	0000475c 	.word	0x0000475c
  4c6f18:	008743ec 	.word	0x008743ec
  4c6f1c:	00002758 	.word	0x00002758
  4c6f20:	008743e8 	.word	0x008743e8
  4c6f24:	00003038 	.word	0x00003038
  4c6f28:	008743e4 	.word	0x008743e4
  4c6f2c:	008743dc 	.word	0x008743dc
  4c6f30:	008743dc 	.word	0x008743dc
