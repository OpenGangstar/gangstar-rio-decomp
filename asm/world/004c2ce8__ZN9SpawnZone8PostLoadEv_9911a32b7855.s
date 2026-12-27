/* _ZN9SpawnZone8PostLoadEv
 * SpawnZone::PostLoad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25492
 * Address: 0x004c2ce8  Size: 0x420
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25492
 * Status: analysis listing
 */

004c2ce8 <_ZN9SpawnZone8PostLoadEv>:
  4c2ce8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c2cec:	e1a06000 	mov	r6, r0
  4c2cf0:	e5900088 	ldr	r0, [r0, #136]
  4c2cf4:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  4c2cf8:	e59f7400 	ldr	r7, [pc, #1024]	; 4c3100 <_ZN9SpawnZone8PostLoadEv+0x418>
  4c2cfc:	e3500002 	cmp	r0, #2	; 0x2
  4c2d00:	13500005 	cmpne	r0, #5	; 0x5
  4c2d04:	e08f7007 	add	r7, pc, r7
  4c2d08:	1a00004a 	bne	4c2e38 <_ZN9SpawnZone8PostLoadEv+0x150>
  4c2d0c:	e28da044 	add	sl, sp, #68	; 0x44
  4c2d10:	e59f83ec 	ldr	r8, [pc, #1004]	; 4c3104 <_ZN9SpawnZone8PostLoadEv+0x41c>
  4c2d14:	e28ab010 	add	fp, sl, #16	; 0x10
  4c2d18:	e28b2004 	add	r2, fp, #4	; 0x4
  4c2d1c:	e58d2000 	str	r2, [sp]
  4c2d20:	e2822004 	add	r2, r2, #4	; 0x4
  4c2d24:	e58d2004 	str	r2, [sp, #4]
  4c2d28:	e2822004 	add	r2, r2, #4	; 0x4
  4c2d2c:	e58d2008 	str	r2, [sp, #8]
  4c2d30:	e28620c0 	add	r2, r6, #192	; 0xc0
  4c2d34:	e58d2010 	str	r2, [sp, #16]
  4c2d38:	e59d2008 	ldr	r2, [sp, #8]
  4c2d3c:	e7973008 	ldr	r3, [r7, r8]
  4c2d40:	e2822004 	add	r2, r2, #4	; 0x4
  4c2d44:	e58d200c 	str	r2, [sp, #12]
  4c2d48:	e30e20ac 	movw	r2, #57516	; 0xe0ac
  4c2d4c:	e7935002 	ldr	r5, [r3, r2]
  4c2d50:	e30e20b0 	movw	r2, #57520	; 0xe0b0
  4c2d54:	e7931002 	ldr	r1, [r3, r2]
  4c2d58:	e1550001 	cmp	r5, r1
  4c2d5c:	0a000031 	beq	4c2e28 <_ZN9SpawnZone8PostLoadEv+0x140>
  4c2d60:	e4954004 	ldr	r4, [r5], #4
  4c2d64:	e30031b5 	movw	r3, #437	; 0x1b5
  4c2d68:	e5942050 	ldr	r2, [r4, #80]
  4c2d6c:	e1520003 	cmp	r2, r3
  4c2d70:	0afffff8 	beq	4c2d58 <_ZN9SpawnZone8PostLoadEv+0x70>
  4c2d74:	e596208c 	ldr	r2, [r6, #140]
  4c2d78:	e594308c 	ldr	r3, [r4, #140]
  4c2d7c:	e1520003 	cmp	r2, r3
  4c2d80:	1afffff4 	bne	4c2d58 <_ZN9SpawnZone8PostLoadEv+0x70>
  4c2d84:	e28d9070 	add	r9, sp, #112	; 0x70
  4c2d88:	e5943000 	ldr	r3, [r4]
  4c2d8c:	e1a00009 	mov	r0, r9
  4c2d90:	e1a01004 	mov	r1, r4
  4c2d94:	e1a0e00f 	mov	lr, pc
  4c2d98:	e593f06c 	ldr	pc, [r3, #108]
  4c2d9c:	eddd7a1c 	flds	s15, [sp, #112]
  4c2da0:	ed967a26 	flds	s14, [r6, #152]
  4c2da4:	eeb47ae7 	fcmpes	s14, s15
  4c2da8:	eef1fa10 	fmstat
  4c2dac:	83a03000 	movhi	r3, #0	; 0x0
  4c2db0:	8a000004 	bhi	4c2dc8 <_ZN9SpawnZone8PostLoadEv+0xe0>
  4c2db4:	ed967a29 	flds	s14, [r6, #164]
  4c2db8:	eef47ac7 	fcmpes	s15, s14
  4c2dbc:	eef1fa10 	fmstat
  4c2dc0:	83a03000 	movhi	r3, #0	; 0x0
  4c2dc4:	93a03001 	movls	r3, #1	; 0x1
  4c2dc8:	eddd7a1d 	flds	s15, [sp, #116]
  4c2dcc:	ed967a27 	flds	s14, [r6, #156]
  4c2dd0:	eeb47ae7 	fcmpes	s14, s15
  4c2dd4:	eef1fa10 	fmstat
  4c2dd8:	8a000014 	bhi	4c2e30 <_ZN9SpawnZone8PostLoadEv+0x148>
  4c2ddc:	ed967a2a 	flds	s14, [r6, #168]
  4c2de0:	eef47ac7 	fcmpes	s15, s14
  4c2de4:	eef1fa10 	fmstat
  4c2de8:	92033001 	andls	r3, r3, #1	; 0x1
  4c2dec:	8a00000f 	bhi	4c2e30 <_ZN9SpawnZone8PostLoadEv+0x148>
  4c2df0:	eddd7a1e 	flds	s15, [sp, #120]
  4c2df4:	ed967a28 	flds	s14, [r6, #160]
  4c2df8:	eeb47ae7 	fcmpes	s14, s15
  4c2dfc:	eef1fa10 	fmstat
  4c2e00:	8a000003 	bhi	4c2e14 <_ZN9SpawnZone8PostLoadEv+0x12c>
  4c2e04:	ed967a2b 	flds	s14, [r6, #172]
  4c2e08:	eef47ac7 	fcmpes	s15, s14
  4c2e0c:	eef1fa10 	fmstat
  4c2e10:	9a000011 	bls	4c2e5c <_ZN9SpawnZone8PostLoadEv+0x174>
  4c2e14:	e7972008 	ldr	r2, [r7, r8]
  4c2e18:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c2e1c:	e7921003 	ldr	r1, [r2, r3]
  4c2e20:	e1550001 	cmp	r5, r1
  4c2e24:	1affffcd 	bne	4c2d60 <_ZN9SpawnZone8PostLoadEv+0x78>
  4c2e28:	e28dd08c 	add	sp, sp, #140	; 0x8c
  4c2e2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c2e30:	e3a03000 	mov	r3, #0	; 0x0
  4c2e34:	eaffffed 	b	4c2df0 <_ZN9SpawnZone8PostLoadEv+0x108>
  4c2e38:	e3500001 	cmp	r0, #1	; 0x1
  4c2e3c:	0a000036 	beq	4c2f1c <_ZN9SpawnZone8PostLoadEv+0x234>
  4c2e40:	e3500004 	cmp	r0, #4	; 0x4
  4c2e44:	0afffff7 	beq	4c2e28 <_ZN9SpawnZone8PostLoadEv+0x140>
  4c2e48:	e596108c 	ldr	r1, [r6, #140]
  4c2e4c:	e28630c0 	add	r3, r6, #192	; 0xc0
  4c2e50:	e2862098 	add	r2, r6, #152	; 0x98
  4c2e54:	ebfc7f9e 	bl	3e2cd4 <_ZN16PhysicAttributes18FillPointsFromZoneEiiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE>
  4c2e58:	eafffff2 	b	4c2e28 <_ZN9SpawnZone8PostLoadEv+0x140>
  4c2e5c:	e3530000 	cmp	r3, #0	; 0x0
  4c2e60:	0affffeb 	beq	4c2e14 <_ZN9SpawnZone8PostLoadEv+0x12c>
  4c2e64:	e1a01009 	mov	r1, r9
  4c2e68:	e28d2080 	add	r2, sp, #128	; 0x80
  4c2e6c:	e28d0084 	add	r0, sp, #132	; 0x84
  4c2e70:	eddf7aa1 	flds	s15, [pc, #644]
  4c2e74:	edcd7a20 	fsts	s15, [sp, #128]
  4c2e78:	ebfc550c 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  4c2e7c:	e59d200c 	ldr	r2, [sp, #12]
  4c2e80:	e3a03000 	mov	r3, #0	; 0x0
  4c2e84:	eddd7a1c 	flds	s15, [sp, #112]
  4c2e88:	e58a3000 	str	r3, [sl]
  4c2e8c:	edcd7a12 	fsts	s15, [sp, #72]
  4c2e90:	e58b3000 	str	r3, [fp]
  4c2e94:	e4823004 	str	r3, [r2], #4
  4c2e98:	e2822004 	add	r2, r2, #4	; 0x4
  4c2e9c:	eddd7a1d 	flds	s15, [sp, #116]
  4c2ea0:	e1a00004 	mov	r0, r4
  4c2ea4:	e5823000 	str	r3, [r2]
  4c2ea8:	edcd7a13 	fsts	s15, [sp, #76]
  4c2eac:	e59d2000 	ldr	r2, [sp]
  4c2eb0:	eddd7a1e 	flds	s15, [sp, #120]
  4c2eb4:	edcd7a14 	fsts	s15, [sp, #80]
  4c2eb8:	e5823000 	str	r3, [r2]
  4c2ebc:	e59d2004 	ldr	r2, [sp, #4]
  4c2ec0:	e5823000 	str	r3, [r2]
  4c2ec4:	e59d2008 	ldr	r2, [sp, #8]
  4c2ec8:	e5823000 	str	r3, [r2]
  4c2ecc:	e59d200c 	ldr	r2, [sp, #12]
  4c2ed0:	e5823004 	str	r3, [r2, #4]
  4c2ed4:	e5943000 	ldr	r3, [r4]
  4c2ed8:	e1a0e00f 	mov	lr, pc
  4c2edc:	e593f070 	ldr	pc, [r3, #112]
  4c2ee0:	eef77a00 	fconsts	s15, #112
  4c2ee4:	e28dc054 	add	ip, sp, #84	; 0x54
  4c2ee8:	e59de084 	ldr	lr, [sp, #132]
  4c2eec:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4c2ef0:	edcd7a1b 	fsts	s15, [sp, #108]
  4c2ef4:	e58d4064 	str	r4, [sp, #100]
  4c2ef8:	e58de068 	str	lr, [sp, #104]
  4c2efc:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4c2f00:	e1a0100a 	mov	r1, sl
  4c2f04:	e59d0010 	ldr	r0, [sp, #16]
  4c2f08:	eb014565 	bl	5144a4 <_ZNSt6vectorI14SpawnPointInfo13GameAllocatorIS0_EE9push_backERKS0_>
  4c2f0c:	e7972008 	ldr	r2, [r7, r8]
  4c2f10:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c2f14:	e7921003 	ldr	r1, [r2, r3]
  4c2f18:	eaffffc0 	b	4c2e20 <_ZN9SpawnZone8PostLoadEv+0x138>
  4c2f1c:	e596108c 	ldr	r1, [r6, #140]
  4c2f20:	e3510002 	cmp	r1, #2	; 0x2
  4c2f24:	1affffc8 	bne	4c2e4c <_ZN9SpawnZone8PostLoadEv+0x164>
  4c2f28:	e28da018 	add	sl, sp, #24	; 0x18
  4c2f2c:	e59f81d0 	ldr	r8, [pc, #464]	; 4c3104 <_ZN9SpawnZone8PostLoadEv+0x41c>
  4c2f30:	e28ab010 	add	fp, sl, #16	; 0x10
  4c2f34:	e28b3004 	add	r3, fp, #4	; 0x4
  4c2f38:	e58d3000 	str	r3, [sp]
  4c2f3c:	e59d2000 	ldr	r2, [sp]
  4c2f40:	e7973008 	ldr	r3, [r7, r8]
  4c2f44:	e2822004 	add	r2, r2, #4	; 0x4
  4c2f48:	e58d2004 	str	r2, [sp, #4]
  4c2f4c:	e2822004 	add	r2, r2, #4	; 0x4
  4c2f50:	e58d2008 	str	r2, [sp, #8]
  4c2f54:	e28620c0 	add	r2, r6, #192	; 0xc0
  4c2f58:	e58d2010 	str	r2, [sp, #16]
  4c2f5c:	e59d2008 	ldr	r2, [sp, #8]
  4c2f60:	e2822004 	add	r2, r2, #4	; 0x4
  4c2f64:	e58d200c 	str	r2, [sp, #12]
  4c2f68:	e30e20ac 	movw	r2, #57516	; 0xe0ac
  4c2f6c:	e7935002 	ldr	r5, [r3, r2]
  4c2f70:	e30e20b0 	movw	r2, #57520	; 0xe0b0
  4c2f74:	e7932002 	ldr	r2, [r3, r2]
  4c2f78:	e1550002 	cmp	r5, r2
  4c2f7c:	0affffa9 	beq	4c2e28 <_ZN9SpawnZone8PostLoadEv+0x140>
  4c2f80:	e4954004 	ldr	r4, [r5], #4
  4c2f84:	e594308c 	ldr	r3, [r4, #140]
  4c2f88:	e3530002 	cmp	r3, #2	; 0x2
  4c2f8c:	1afffff9 	bne	4c2f78 <_ZN9SpawnZone8PostLoadEv+0x290>
  4c2f90:	e28d9070 	add	r9, sp, #112	; 0x70
  4c2f94:	e5943000 	ldr	r3, [r4]
  4c2f98:	e1a00009 	mov	r0, r9
  4c2f9c:	e1a01004 	mov	r1, r4
  4c2fa0:	e1a0e00f 	mov	lr, pc
  4c2fa4:	e593f06c 	ldr	pc, [r3, #108]
  4c2fa8:	eddd7a1c 	flds	s15, [sp, #112]
  4c2fac:	ed967a26 	flds	s14, [r6, #152]
  4c2fb0:	eeb47ae7 	fcmpes	s14, s15
  4c2fb4:	eef1fa10 	fmstat
  4c2fb8:	83a03000 	movhi	r3, #0	; 0x0
  4c2fbc:	8a000004 	bhi	4c2fd4 <_ZN9SpawnZone8PostLoadEv+0x2ec>
  4c2fc0:	ed967a29 	flds	s14, [r6, #164]
  4c2fc4:	eef47ac7 	fcmpes	s15, s14
  4c2fc8:	eef1fa10 	fmstat
  4c2fcc:	83a03000 	movhi	r3, #0	; 0x0
  4c2fd0:	93a03001 	movls	r3, #1	; 0x1
  4c2fd4:	eddd7a1d 	flds	s15, [sp, #116]
  4c2fd8:	ed967a27 	flds	s14, [r6, #156]
  4c2fdc:	eeb47ae7 	fcmpes	s14, s15
  4c2fe0:	eef1fa10 	fmstat
  4c2fe4:	8a000011 	bhi	4c3030 <_ZN9SpawnZone8PostLoadEv+0x348>
  4c2fe8:	ed967a2a 	flds	s14, [r6, #168]
  4c2fec:	eef47ac7 	fcmpes	s15, s14
  4c2ff0:	eef1fa10 	fmstat
  4c2ff4:	92033001 	andls	r3, r3, #1	; 0x1
  4c2ff8:	8a00000c 	bhi	4c3030 <_ZN9SpawnZone8PostLoadEv+0x348>
  4c2ffc:	eddd7a1e 	flds	s15, [sp, #120]
  4c3000:	ed967a28 	flds	s14, [r6, #160]
  4c3004:	eeb47ae7 	fcmpes	s14, s15
  4c3008:	eef1fa10 	fmstat
  4c300c:	8a000003 	bhi	4c3020 <_ZN9SpawnZone8PostLoadEv+0x338>
  4c3010:	ed967a2b 	flds	s14, [r6, #172]
  4c3014:	eef47ac7 	fcmpes	s15, s14
  4c3018:	eef1fa10 	fmstat
  4c301c:	9a000005 	bls	4c3038 <_ZN9SpawnZone8PostLoadEv+0x350>
  4c3020:	e7972008 	ldr	r2, [r7, r8]
  4c3024:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c3028:	e7922003 	ldr	r2, [r2, r3]
  4c302c:	eaffffd1 	b	4c2f78 <_ZN9SpawnZone8PostLoadEv+0x290>
  4c3030:	e3a03000 	mov	r3, #0	; 0x0
  4c3034:	eafffff0 	b	4c2ffc <_ZN9SpawnZone8PostLoadEv+0x314>
  4c3038:	e3530000 	cmp	r3, #0	; 0x0
  4c303c:	0afffff7 	beq	4c3020 <_ZN9SpawnZone8PostLoadEv+0x338>
  4c3040:	e28d307c 	add	r3, sp, #124	; 0x7c
  4c3044:	e1a01009 	mov	r1, r9
  4c3048:	e1a00003 	mov	r0, r3
  4c304c:	e28d2080 	add	r2, sp, #128	; 0x80
  4c3050:	e58d3014 	str	r3, [sp, #20]
  4c3054:	ebfc5495 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  4c3058:	e59d307c 	ldr	r3, [sp, #124]
  4c305c:	e3730001 	cmn	r3, #1	; 0x1
  4c3060:	0affffee 	beq	4c3020 <_ZN9SpawnZone8PostLoadEv+0x338>
  4c3064:	e59d200c 	ldr	r2, [sp, #12]
  4c3068:	e3a03000 	mov	r3, #0	; 0x0
  4c306c:	eddd7a1c 	flds	s15, [sp, #112]
  4c3070:	e58a3000 	str	r3, [sl]
  4c3074:	edcd7a07 	fsts	s15, [sp, #28]
  4c3078:	e58b3000 	str	r3, [fp]
  4c307c:	e4823004 	str	r3, [r2], #4
  4c3080:	e2822004 	add	r2, r2, #4	; 0x4
  4c3084:	eddd7a1d 	flds	s15, [sp, #116]
  4c3088:	e1a00004 	mov	r0, r4
  4c308c:	e5823000 	str	r3, [r2]
  4c3090:	edcd7a08 	fsts	s15, [sp, #32]
  4c3094:	e59d2000 	ldr	r2, [sp]
  4c3098:	eddd7a1e 	flds	s15, [sp, #120]
  4c309c:	edcd7a09 	fsts	s15, [sp, #36]
  4c30a0:	e5823000 	str	r3, [r2]
  4c30a4:	e59d2004 	ldr	r2, [sp, #4]
  4c30a8:	e5823000 	str	r3, [r2]
  4c30ac:	e59d2008 	ldr	r2, [sp, #8]
  4c30b0:	e5823000 	str	r3, [r2]
  4c30b4:	e59d200c 	ldr	r2, [sp, #12]
  4c30b8:	e5823004 	str	r3, [r2, #4]
  4c30bc:	e5943000 	ldr	r3, [r4]
  4c30c0:	e1a0e00f 	mov	lr, pc
  4c30c4:	e593f070 	ldr	pc, [r3, #112]
  4c30c8:	e28dc028 	add	ip, sp, #40	; 0x28
  4c30cc:	e59de07c 	ldr	lr, [sp, #124]
  4c30d0:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4c30d4:	e58d4038 	str	r4, [sp, #56]
  4c30d8:	e58de03c 	str	lr, [sp, #60]
  4c30dc:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4c30e0:	e59d0014 	ldr	r0, [sp, #20]
  4c30e4:	eb0001e1 	bl	4c3870 <_Z11AreaFromTriR11TriangleUID>
  4c30e8:	e1a0100a 	mov	r1, sl
  4c30ec:	e58d0040 	str	r0, [sp, #64]
  4c30f0:	e59d0010 	ldr	r0, [sp, #16]
  4c30f4:	eb0144ea 	bl	5144a4 <_ZNSt6vectorI14SpawnPointInfo13GameAllocatorIS0_EE9push_backERKS0_>
  4c30f8:	eaffffc8 	b	4c3020 <_ZN9SpawnZone8PostLoadEv+0x338>
  4c30fc:	c97423f0 	.word	0xc97423f0
  4c3100:	009c27a0 	.word	0x009c27a0
  4c3104:	000029f4 	.word	0x000029f4
