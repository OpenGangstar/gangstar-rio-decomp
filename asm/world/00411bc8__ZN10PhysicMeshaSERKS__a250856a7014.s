/* _ZN10PhysicMeshaSERKS_
 * PhysicMesh::operator=(PhysicMesh const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30872
 * Address: 0x00411bc8  Size: 0x474
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30872
 * Status: analysis listing
 */

00411bc8 <_ZN10PhysicMeshaSERKS_>:
  411bc8:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  411bcc:	e1a05000 	mov	r5, r0
  411bd0:	e2804008 	add	r4, r0, #8	; 0x8
  411bd4:	e2813008 	add	r3, r1, #8	; 0x8
  411bd8:	e1a07001 	mov	r7, r1
  411bdc:	e8910003 	ldm	r1, {r0, r1}
  411be0:	e1540003 	cmp	r4, r3
  411be4:	e8850003 	stm	r5, {r0, r1}
  411be8:	0a000039 	beq	411cd4 <_ZN10PhysicMeshaSERKS_+0x10c>
  411bec:	e597900c 	ldr	r9, [r7, #12]
  411bf0:	e3068db7 	movw	r8, #28087	; 0x6db7
  411bf4:	e5976008 	ldr	r6, [r7, #8]
  411bf8:	e34b86db 	movt	r8, #46811	; 0xb6db
  411bfc:	e5952010 	ldr	r2, [r5, #16]
  411c00:	e5953008 	ldr	r3, [r5, #8]
  411c04:	e066a009 	rsb	sl, r6, r9
  411c08:	e0633002 	rsb	r3, r3, r2
  411c0c:	e1a0a14a 	asr	sl, sl, #2
  411c10:	e1a03143 	asr	r3, r3, #2
  411c14:	e00a0a98 	mul	sl, r8, sl
  411c18:	e0030398 	mul	r3, r8, r3
  411c1c:	e153000a 	cmp	r3, sl
  411c20:	2a000068 	bcs	411dc8 <_ZN10PhysicMeshaSERKS_+0x200>
  411c24:	e35a0000 	cmp	sl, #0	; 0x0
  411c28:	01a0800a 	moveq	r8, sl
  411c2c:	1a0000f3 	bne	412000 <_ZN10PhysicMeshaSERKS_+0x438>
  411c30:	e1590006 	cmp	r9, r6
  411c34:	0a000009 	beq	411c60 <_ZN10PhysicMeshaSERKS_+0x98>
  411c38:	e1a04008 	mov	r4, r8
  411c3c:	e3540000 	cmp	r4, #0	; 0x0
  411c40:	e1a01006 	mov	r1, r6
  411c44:	e1a00004 	mov	r0, r4
  411c48:	e286601c 	add	r6, r6, #28	; 0x1c
  411c4c:	e284401c 	add	r4, r4, #28	; 0x1c
  411c50:	0a000000 	beq	411c58 <_ZN10PhysicMeshaSERKS_+0x90>
  411c54:	ebff1ed3 	bl	3d97a8 <_ZN12MaterialMeshC1ERKS_>
  411c58:	e1590006 	cmp	r9, r6
  411c5c:	1afffff6 	bne	411c3c <_ZN10PhysicMeshaSERKS_+0x74>
  411c60:	e5950008 	ldr	r0, [r5, #8]
  411c64:	e595600c 	ldr	r6, [r5, #12]
  411c68:	e1a04000 	mov	r4, r0
  411c6c:	e1500006 	cmp	r0, r6
  411c70:	0a00000f 	beq	411cb4 <_ZN10PhysicMeshaSERKS_+0xec>
  411c74:	e594300c 	ldr	r3, [r4, #12]
  411c78:	e3a01000 	mov	r1, #0	; 0x0
  411c7c:	e1530001 	cmp	r3, r1
  411c80:	e1a00003 	mov	r0, r3
  411c84:	0a000000 	beq	411c8c <_ZN10PhysicMeshaSERKS_+0xc4>
  411c88:	ebfde9bc 	bl	38c380 <_Z10CustomFreePvi>
  411c8c:	e5943000 	ldr	r3, [r4]
  411c90:	e3a01000 	mov	r1, #0	; 0x0
  411c94:	e284401c 	add	r4, r4, #28	; 0x1c
  411c98:	e1530001 	cmp	r3, r1
  411c9c:	e1a00003 	mov	r0, r3
  411ca0:	0a000000 	beq	411ca8 <_ZN10PhysicMeshaSERKS_+0xe0>
  411ca4:	ebfde9b5 	bl	38c380 <_Z10CustomFreePvi>
  411ca8:	e1560004 	cmp	r6, r4
  411cac:	1afffff0 	bne	411c74 <_ZN10PhysicMeshaSERKS_+0xac>
  411cb0:	e5950008 	ldr	r0, [r5, #8]
  411cb4:	e3500000 	cmp	r0, #0	; 0x0
  411cb8:	0a000001 	beq	411cc4 <_ZN10PhysicMeshaSERKS_+0xfc>
  411cbc:	e3a01000 	mov	r1, #0	; 0x0
  411cc0:	ebfde9ae 	bl	38c380 <_Z10CustomFreePvi>
  411cc4:	e088a00a 	add	sl, r8, sl
  411cc8:	e5858008 	str	r8, [r5, #8]
  411ccc:	e585a010 	str	sl, [r5, #16]
  411cd0:	e585a00c 	str	sl, [r5, #12]
  411cd4:	e2854014 	add	r4, r5, #20	; 0x14
  411cd8:	e2873014 	add	r3, r7, #20	; 0x14
  411cdc:	e1540003 	cmp	r4, r3
  411ce0:	0a000034 	beq	411db8 <_ZN10PhysicMeshaSERKS_+0x1f0>
  411ce4:	e595101c 	ldr	r1, [r5, #28]
  411ce8:	e597a018 	ldr	sl, [r7, #24]
  411cec:	e5978014 	ldr	r8, [r7, #20]
  411cf0:	e5953014 	ldr	r3, [r5, #20]
  411cf4:	e068200a 	rsb	r2, r8, sl
  411cf8:	e0633001 	rsb	r3, r3, r1
  411cfc:	e1a020c2 	asr	r2, r2, #1
  411d00:	e1a030c3 	asr	r3, r3, #1
  411d04:	e0829102 	add	r9, r2, r2, lsl #2
  411d08:	e0831103 	add	r1, r3, r3, lsl #2
  411d0c:	e0899209 	add	r9, r9, r9, lsl #4
  411d10:	e0811201 	add	r1, r1, r1, lsl #4
  411d14:	e0899409 	add	r9, r9, r9, lsl #8
  411d18:	e0811401 	add	r1, r1, r1, lsl #8
  411d1c:	e0899809 	add	r9, r9, r9, lsl #16
  411d20:	e0811801 	add	r1, r1, r1, lsl #16
  411d24:	e0829089 	add	r9, r2, r9, lsl #1
  411d28:	e0833081 	add	r3, r3, r1, lsl #1
  411d2c:	e1530009 	cmp	r3, r9
  411d30:	2a000053 	bcs	411e84 <_ZN10PhysicMeshaSERKS_+0x2bc>
  411d34:	e3590000 	cmp	r9, #0	; 0x0
  411d38:	01a06009 	moveq	r6, r9
  411d3c:	1a00005f 	bne	411ec0 <_ZN10PhysicMeshaSERKS_+0x2f8>
  411d40:	e15a0008 	cmp	sl, r8
  411d44:	0a000012 	beq	411d94 <_ZN10PhysicMeshaSERKS_+0x1cc>
  411d48:	e2882006 	add	r2, r8, #6	; 0x6
  411d4c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  411d50:	e062200a 	rsb	r2, r2, sl
  411d54:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  411d58:	e3a04000 	mov	r4, #0	; 0x0
  411d5c:	e1a020a2 	lsr	r2, r2, #1
  411d60:	e0030293 	mul	r3, r3, r2
  411d64:	e3c3a102 	bic	sl, r3, #-2147483648	; 0x80000000
  411d68:	e28aa001 	add	sl, sl, #1	; 0x1
  411d6c:	e08aa08a 	add	sl, sl, sl, lsl #1
  411d70:	e1a0a08a 	lsl	sl, sl, #1
  411d74:	e0960004 	adds	r0, r6, r4
  411d78:	e3a02006 	mov	r2, #6	; 0x6
  411d7c:	e0881004 	add	r1, r8, r4
  411d80:	e0844002 	add	r4, r4, r2
  411d84:	0a000000 	beq	411d8c <_ZN10PhysicMeshaSERKS_+0x1c4>
  411d88:	ebfd7c89 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  411d8c:	e154000a 	cmp	r4, sl
  411d90:	1afffff7 	bne	411d74 <_ZN10PhysicMeshaSERKS_+0x1ac>
  411d94:	e5950014 	ldr	r0, [r5, #20]
  411d98:	e3500000 	cmp	r0, #0	; 0x0
  411d9c:	0a000001 	beq	411da8 <_ZN10PhysicMeshaSERKS_+0x1e0>
  411da0:	e3a01000 	mov	r1, #0	; 0x0
  411da4:	ebfde975 	bl	38c380 <_Z10CustomFreePvi>
  411da8:	e0869009 	add	r9, r6, r9
  411dac:	e5856014 	str	r6, [r5, #20]
  411db0:	e585901c 	str	r9, [r5, #28]
  411db4:	e5859018 	str	r9, [r5, #24]
  411db8:	e5973020 	ldr	r3, [r7, #32]
  411dbc:	e1a00005 	mov	r0, r5
  411dc0:	e5853020 	str	r3, [r5, #32]
  411dc4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  411dc8:	e1a00004 	mov	r0, r4
  411dcc:	ebff910b 	bl	3f6200 <_ZNKSt6vectorI12MaterialMesh13GameAllocatorIS0_EE4sizeEv>
  411dd0:	e150000a 	cmp	r0, sl
  411dd4:	3a000064 	bcc	411f6c <_ZN10PhysicMeshaSERKS_+0x3a4>
  411dd8:	e5979008 	ldr	r9, [r7, #8]
  411ddc:	e597b00c 	ldr	fp, [r7, #12]
  411de0:	e5954008 	ldr	r4, [r5, #8]
  411de4:	e069b00b 	rsb	fp, r9, fp
  411de8:	e1a0b14b 	asr	fp, fp, #2
  411dec:	e00b0b98 	mul	fp, r8, fp
  411df0:	e35b0000 	cmp	fp, #0	; 0x0
  411df4:	da00000a 	ble	411e24 <_ZN10PhysicMeshaSERKS_+0x25c>
  411df8:	e1a0800b 	mov	r8, fp
  411dfc:	e3a06000 	mov	r6, #0	; 0x0
  411e00:	e0840006 	add	r0, r4, r6
  411e04:	e0891006 	add	r1, r9, r6
  411e08:	eb0000d4 	bl	412160 <_ZN12MaterialMeshaSERKS_>
  411e0c:	e2588001 	subs	r8, r8, #1	; 0x1
  411e10:	e286601c 	add	r6, r6, #28	; 0x1c
  411e14:	1afffff9 	bne	411e00 <_ZN10PhysicMeshaSERKS_+0x238>
  411e18:	e1a0328b 	lsl	r3, fp, #5
  411e1c:	e043b10b 	sub	fp, r3, fp, lsl #2
  411e20:	e084400b 	add	r4, r4, fp
  411e24:	e595600c 	ldr	r6, [r5, #12]
  411e28:	e1560004 	cmp	r6, r4
  411e2c:	0a00007d 	beq	412028 <_ZN10PhysicMeshaSERKS_+0x460>
  411e30:	e594300c 	ldr	r3, [r4, #12]
  411e34:	e3a01000 	mov	r1, #0	; 0x0
  411e38:	e1530001 	cmp	r3, r1
  411e3c:	e1a00003 	mov	r0, r3
  411e40:	0a000000 	beq	411e48 <_ZN10PhysicMeshaSERKS_+0x280>
  411e44:	ebfde94d 	bl	38c380 <_Z10CustomFreePvi>
  411e48:	e5943000 	ldr	r3, [r4]
  411e4c:	e3a01000 	mov	r1, #0	; 0x0
  411e50:	e284401c 	add	r4, r4, #28	; 0x1c
  411e54:	e1530001 	cmp	r3, r1
  411e58:	e1a00003 	mov	r0, r3
  411e5c:	0a000000 	beq	411e64 <_ZN10PhysicMeshaSERKS_+0x29c>
  411e60:	ebfde946 	bl	38c380 <_Z10CustomFreePvi>
  411e64:	e1560004 	cmp	r6, r4
  411e68:	1afffff0 	bne	411e30 <_ZN10PhysicMeshaSERKS_+0x268>
  411e6c:	e1a0228a 	lsl	r2, sl, #5
  411e70:	e5953008 	ldr	r3, [r5, #8]
  411e74:	e042a10a 	sub	sl, r2, sl, lsl #2
  411e78:	e083a00a 	add	sl, r3, sl
  411e7c:	e585a00c 	str	sl, [r5, #12]
  411e80:	eaffff93 	b	411cd4 <_ZN10PhysicMeshaSERKS_+0x10c>
  411e84:	e1a00004 	mov	r0, r4
  411e88:	ebff973c 	bl	3f7b80 <_ZNKSt6vectorI14PackedPosition13GameAllocatorIS0_EE4sizeEv>
  411e8c:	e1500009 	cmp	r0, r9
  411e90:	3a000010 	bcc	411ed8 <_ZN10PhysicMeshaSERKS_+0x310>
  411e94:	e5970014 	ldr	r0, [r7, #20]
  411e98:	e5971018 	ldr	r1, [r7, #24]
  411e9c:	e5952014 	ldr	r2, [r5, #20]
  411ea0:	eb00049c 	bl	413118 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mI14PackedPositionEEPT_PKS4_S7_S5_>
  411ea4:	e5953018 	ldr	r3, [r5, #24]
  411ea8:	e1530000 	cmp	r3, r0
  411eac:	0a000059 	beq	412018 <_ZN10PhysicMeshaSERKS_+0x450>
  411eb0:	e0899089 	add	r9, r9, r9, lsl #1
  411eb4:	e5953014 	ldr	r3, [r5, #20]
  411eb8:	e0839089 	add	r9, r3, r9, lsl #1
  411ebc:	eaffffbc 	b	411db4 <_ZN10PhysicMeshaSERKS_+0x1ec>
  411ec0:	e0899089 	add	r9, r9, r9, lsl #1
  411ec4:	e1a09089 	lsl	r9, r9, #1
  411ec8:	e1a00009 	mov	r0, r9
  411ecc:	ebfde925 	bl	38c368 <_Z11CustomAllocj>
  411ed0:	e1a06000 	mov	r6, r0
  411ed4:	eaffff99 	b	411d40 <_ZN10PhysicMeshaSERKS_+0x178>
  411ed8:	e1a00004 	mov	r0, r4
  411edc:	e5976014 	ldr	r6, [r7, #20]
  411ee0:	ebff9726 	bl	3f7b80 <_ZNKSt6vectorI14PackedPosition13GameAllocatorIS0_EE4sizeEv>
  411ee4:	e5952014 	ldr	r2, [r5, #20]
  411ee8:	e0801080 	add	r1, r0, r0, lsl #1
  411eec:	e1a00006 	mov	r0, r6
  411ef0:	e0861081 	add	r1, r6, r1, lsl #1
  411ef4:	eb000487 	bl	413118 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mI14PackedPositionEEPT_PKS4_S7_S5_>
  411ef8:	e1a00004 	mov	r0, r4
  411efc:	e5974014 	ldr	r4, [r7, #20]
  411f00:	ebff971e 	bl	3f7b80 <_ZNKSt6vectorI14PackedPosition13GameAllocatorIS0_EE4sizeEv>
  411f04:	e5973018 	ldr	r3, [r7, #24]
  411f08:	e5956018 	ldr	r6, [r5, #24]
  411f0c:	e0800080 	add	r0, r0, r0, lsl #1
  411f10:	e0848080 	add	r8, r4, r0, lsl #1
  411f14:	e1580003 	cmp	r8, r3
  411f18:	0a00003e 	beq	412018 <_ZN10PhysicMeshaSERKS_+0x450>
  411f1c:	e2881006 	add	r1, r8, #6	; 0x6
  411f20:	e30a2aab 	movw	r2, #43691	; 0xaaab
  411f24:	e0613003 	rsb	r3, r1, r3
  411f28:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  411f2c:	e3a04000 	mov	r4, #0	; 0x0
  411f30:	e1a030a3 	lsr	r3, r3, #1
  411f34:	e0020392 	mul	r2, r2, r3
  411f38:	e3c2a102 	bic	sl, r2, #-2147483648	; 0x80000000
  411f3c:	e28aa001 	add	sl, sl, #1	; 0x1
  411f40:	e08aa08a 	add	sl, sl, sl, lsl #1
  411f44:	e1a0a08a 	lsl	sl, sl, #1
  411f48:	e0960004 	adds	r0, r6, r4
  411f4c:	e3a02006 	mov	r2, #6	; 0x6
  411f50:	e0881004 	add	r1, r8, r4
  411f54:	e0844002 	add	r4, r4, r2
  411f58:	0a000000 	beq	411f60 <_ZN10PhysicMeshaSERKS_+0x398>
  411f5c:	ebfd7c14 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  411f60:	e154000a 	cmp	r4, sl
  411f64:	1afffff7 	bne	411f48 <_ZN10PhysicMeshaSERKS_+0x380>
  411f68:	eaffffd0 	b	411eb0 <_ZN10PhysicMeshaSERKS_+0x2e8>
  411f6c:	e1a00004 	mov	r0, r4
  411f70:	e597b008 	ldr	fp, [r7, #8]
  411f74:	ebff90a1 	bl	3f6200 <_ZNKSt6vectorI12MaterialMesh13GameAllocatorIS0_EE4sizeEv>
  411f78:	e5959008 	ldr	r9, [r5, #8]
  411f7c:	e1a03100 	lsl	r3, r0, #2
  411f80:	e0633280 	rsb	r3, r3, r0, lsl #5
  411f84:	e1a03143 	asr	r3, r3, #2
  411f88:	e0080398 	mul	r8, r8, r3
  411f8c:	e3580000 	cmp	r8, #0	; 0x0
  411f90:	da000006 	ble	411fb0 <_ZN10PhysicMeshaSERKS_+0x3e8>
  411f94:	e3a06000 	mov	r6, #0	; 0x0
  411f98:	e0890006 	add	r0, r9, r6
  411f9c:	e08b1006 	add	r1, fp, r6
  411fa0:	eb00006e 	bl	412160 <_ZN12MaterialMeshaSERKS_>
  411fa4:	e2588001 	subs	r8, r8, #1	; 0x1
  411fa8:	e286601c 	add	r6, r6, #28	; 0x1c
  411fac:	1afffff9 	bne	411f98 <_ZN10PhysicMeshaSERKS_+0x3d0>
  411fb0:	e1a00004 	mov	r0, r4
  411fb4:	e5974008 	ldr	r4, [r7, #8]
  411fb8:	ebff9090 	bl	3f6200 <_ZNKSt6vectorI12MaterialMesh13GameAllocatorIS0_EE4sizeEv>
  411fbc:	e597800c 	ldr	r8, [r7, #12]
  411fc0:	e595600c 	ldr	r6, [r5, #12]
  411fc4:	e1a03100 	lsl	r3, r0, #2
  411fc8:	e0633280 	rsb	r3, r3, r0, lsl #5
  411fcc:	e0844003 	add	r4, r4, r3
  411fd0:	e1540008 	cmp	r4, r8
  411fd4:	0a000013 	beq	412028 <_ZN10PhysicMeshaSERKS_+0x460>
  411fd8:	e3560000 	cmp	r6, #0	; 0x0
  411fdc:	e1a01004 	mov	r1, r4
  411fe0:	e1a00006 	mov	r0, r6
  411fe4:	e284401c 	add	r4, r4, #28	; 0x1c
  411fe8:	e286601c 	add	r6, r6, #28	; 0x1c
  411fec:	0a000000 	beq	411ff4 <_ZN10PhysicMeshaSERKS_+0x42c>
  411ff0:	ebff1dec 	bl	3d97a8 <_ZN12MaterialMeshC1ERKS_>
  411ff4:	e1580004 	cmp	r8, r4
  411ff8:	1afffff6 	bne	411fd8 <_ZN10PhysicMeshaSERKS_+0x410>
  411ffc:	eaffff9a 	b	411e6c <_ZN10PhysicMeshaSERKS_+0x2a4>
  412000:	e1a0328a 	lsl	r3, sl, #5
  412004:	e043a10a 	sub	sl, r3, sl, lsl #2
  412008:	e1a0000a 	mov	r0, sl
  41200c:	ebfde8d5 	bl	38c368 <_Z11CustomAllocj>
  412010:	e1a08000 	mov	r8, r0
  412014:	eaffff05 	b	411c30 <_ZN10PhysicMeshaSERKS_+0x68>
  412018:	e5953014 	ldr	r3, [r5, #20]
  41201c:	e3a02006 	mov	r2, #6	; 0x6
  412020:	e0293992 	mla	r9, r2, r9, r3
  412024:	eaffff62 	b	411db4 <_ZN10PhysicMeshaSERKS_+0x1ec>
  412028:	e5953008 	ldr	r3, [r5, #8]
  41202c:	e3a0201c 	mov	r2, #28	; 0x1c
  412030:	e02a3a92 	mla	sl, r2, sl, r3
  412034:	e585a00c 	str	sl, [r5, #12]
  412038:	eaffff25 	b	411cd4 <_ZN10PhysicMeshaSERKS_+0x10c>
