/* _ZNK16SceneNodeManager6reportEv
 * SceneNodeManager::report() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4272
 * Address: 0x003e6df0  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 4272
 * Status: analysis listing
 */

003e6df0 <_ZNK16SceneNodeManager6reportEv>:
  3e6df0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6df4:	e1a08000 	mov	r8, r0
  3e6df8:	e59f01f4 	ldr	r0, [pc, #500]	; 3e6ff4 <_ZNK16SceneNodeManager6reportEv+0x204>
  3e6dfc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3e6e00:	e3042dd3 	movw	r2, #19923	; 0x4dd3
  3e6e04:	e3a07000 	mov	r7, #0	; 0x0
  3e6e08:	e08f0000 	add	r0, pc, r0
  3e6e0c:	e3412062 	movt	r2, #4194	; 0x1062
  3e6e10:	e58d201c 	str	r2, [sp, #28]
  3e6e14:	eb14510a 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6e18:	e59f01d8 	ldr	r0, [pc, #472]	; 3e6ff8 <_ZNK16SceneNodeManager6reportEv+0x208>
  3e6e1c:	e1a09007 	mov	r9, r7
  3e6e20:	e58d7020 	str	r7, [sp, #32]
  3e6e24:	e1a05007 	mov	r5, r7
  3e6e28:	e08f0000 	add	r0, pc, r0
  3e6e2c:	e58d7014 	str	r7, [sp, #20]
  3e6e30:	eb147834 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6e34:	e59f01c0 	ldr	r0, [pc, #448]	; 3e6ffc <_ZNK16SceneNodeManager6reportEv+0x20c>
  3e6e38:	e1a0a007 	mov	sl, r7
  3e6e3c:	e08f0000 	add	r0, pc, r0
  3e6e40:	eb147830 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6e44:	e59f21b4 	ldr	r2, [pc, #436]	; 3e7000 <_ZNK16SceneNodeManager6reportEv+0x210>
  3e6e48:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e6e4c:	e5986018 	ldr	r6, [r8, #24]
  3e6e50:	e79f2002 	ldr	r2, [pc, r2]
  3e6e54:	e3403001 	movt	r3, #1	; 0x1
  3e6e58:	e5922000 	ldr	r2, [r2]
  3e6e5c:	e7923003 	ldr	r3, [r2, r3]
  3e6e60:	e593301c 	ldr	r3, [r3, #28]
  3e6e64:	e1a00003 	mov	r0, r3
  3e6e68:	e5933000 	ldr	r3, [r3]
  3e6e6c:	e1a0e00f 	mov	lr, pc
  3e6e70:	e593f00c 	ldr	pc, [r3, #12]
  3e6e74:	e59f3188 	ldr	r3, [pc, #392]	; 3e7004 <_ZNK16SceneNodeManager6reportEv+0x214>
  3e6e78:	e08f3003 	add	r3, pc, r3
  3e6e7c:	e58d3018 	str	r3, [sp, #24]
  3e6e80:	e58d0024 	str	r0, [sp, #36]
  3e6e84:	e598301c 	ldr	r3, [r8, #28]
  3e6e88:	e1560003 	cmp	r6, r3
  3e6e8c:	0a00002c 	beq	3e6f44 <_ZNK16SceneNodeManager6reportEv+0x154>
  3e6e90:	e4964004 	ldr	r4, [r6], #4
  3e6e94:	e3a03000 	mov	r3, #0	; 0x0
  3e6e98:	e594b018 	ldr	fp, [r4, #24]
  3e6e9c:	e594001c 	ldr	r0, [r4, #28]
  3e6ea0:	e1a0200b 	mov	r2, fp
  3e6ea4:	ea000003 	b	3e6eb8 <_ZNK16SceneNodeManager6reportEv+0xc8>
  3e6ea8:	e4921004 	ldr	r1, [r2], #4
  3e6eac:	e5d11000 	ldrb	r1, [r1]
  3e6eb0:	e3510000 	cmp	r1, #0	; 0x0
  3e6eb4:	02833001 	addeq	r3, r3, #1	; 0x1
  3e6eb8:	e1500002 	cmp	r0, r2
  3e6ebc:	1afffff9 	bne	3e6ea8 <_ZNK16SceneNodeManager6reportEv+0xb8>
  3e6ec0:	e06bb000 	rsb	fp, fp, r0
  3e6ec4:	e5947014 	ldr	r7, [r4, #20]
  3e6ec8:	e1a0b14b 	asr	fp, fp, #2
  3e6ecc:	e08aa007 	add	sl, sl, r7
  3e6ed0:	e35b0000 	cmp	fp, #0	; 0x0
  3e6ed4:	e089900b 	add	r9, r9, fp
  3e6ed8:	01a0000b 	moveq	r0, fp
  3e6edc:	1a00003c 	bne	3e6fd4 <_ZNK16SceneNodeManager6reportEv+0x1e4>
  3e6ee0:	e5943010 	ldr	r3, [r4, #16]
  3e6ee4:	e1a01005 	mov	r1, r5
  3e6ee8:	e2855001 	add	r5, r5, #1	; 0x1
  3e6eec:	e153000b 	cmp	r3, fp
  3e6ef0:	a3a03000 	movge	r3, #0	; 0x0
  3e6ef4:	b594300c 	ldrlt	r3, [r4, #12]
  3e6ef8:	b59dc024 	ldrlt	ip, [sp, #36]
  3e6efc:	b59d201c 	ldrlt	r2, [sp, #28]
  3e6f00:	b063300c 	rsblt	r3, r3, ip
  3e6f04:	b59dc014 	ldrlt	ip, [sp, #20]
  3e6f08:	e58d0000 	str	r0, [sp]
  3e6f0c:	b0832392 	umulllt	r2, r3, r2, r3
  3e6f10:	e1a0200b 	mov	r2, fp
  3e6f14:	e59d0018 	ldr	r0, [sp, #24]
  3e6f18:	b1a03323 	lsrlt	r3, r3, #6
  3e6f1c:	e58d3004 	str	r3, [sp, #4]
  3e6f20:	b08cc003 	addlt	ip, ip, r3
  3e6f24:	b58dc014 	strlt	ip, [sp, #20]
  3e6f28:	e594c000 	ldr	ip, [r4]
  3e6f2c:	e1a03007 	mov	r3, r7
  3e6f30:	e58dc008 	str	ip, [sp, #8]
  3e6f34:	eb1477f3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6f38:	e598301c 	ldr	r3, [r8, #28]
  3e6f3c:	e1560003 	cmp	r6, r3
  3e6f40:	1affffd2 	bne	3e6e90 <_ZNK16SceneNodeManager6reportEv+0xa0>
  3e6f44:	e3590000 	cmp	r9, #0	; 0x0
  3e6f48:	e1a0700a 	mov	r7, sl
  3e6f4c:	d3a04000 	movle	r4, #0	; 0x0
  3e6f50:	da000009 	ble	3e6f7c <_ZNK16SceneNodeManager6reportEv+0x18c>
  3e6f54:	e59d2020 	ldr	r2, [sp, #32]
  3e6f58:	e3a00064 	mov	r0, #100	; 0x64
  3e6f5c:	e1a01009 	mov	r1, r9
  3e6f60:	e0000290 	mul	r0, r0, r2
  3e6f64:	ebfe6971 	bl	381530 <__aeabi_idiv>
  3e6f68:	e1a01009 	mov	r1, r9
  3e6f6c:	e1a04000 	mov	r4, r0
  3e6f70:	e59d0014 	ldr	r0, [sp, #20]
  3e6f74:	ebfe696d 	bl	381530 <__aeabi_idiv>
  3e6f78:	e58d0014 	str	r0, [sp, #20]
  3e6f7c:	e59f0084 	ldr	r0, [pc, #132]	; 3e7008 <_ZNK16SceneNodeManager6reportEv+0x218>
  3e6f80:	e08f0000 	add	r0, pc, r0
  3e6f84:	eb1477df 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6f88:	e59f007c 	ldr	r0, [pc, #124]	; 3e700c <_ZNK16SceneNodeManager6reportEv+0x21c>
  3e6f8c:	e08f0000 	add	r0, pc, r0
  3e6f90:	eb1477dc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6f94:	e59dc014 	ldr	ip, [sp, #20]
  3e6f98:	e59f0070 	ldr	r0, [pc, #112]	; 3e7010 <_ZNK16SceneNodeManager6reportEv+0x220>
  3e6f9c:	e1a01005 	mov	r1, r5
  3e6fa0:	e1a02009 	mov	r2, r9
  3e6fa4:	e1a03007 	mov	r3, r7
  3e6fa8:	e08f0000 	add	r0, pc, r0
  3e6fac:	e88d1010 	stm	sp, {r4, ip}
  3e6fb0:	eb1477d4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6fb4:	e59f0058 	ldr	r0, [pc, #88]	; 3e7014 <_ZNK16SceneNodeManager6reportEv+0x224>
  3e6fb8:	e08f0000 	add	r0, pc, r0
  3e6fbc:	eb1477d1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e6fc0:	e59f0050 	ldr	r0, [pc, #80]	; 3e7018 <_ZNK16SceneNodeManager6reportEv+0x228>
  3e6fc4:	e08f0000 	add	r0, pc, r0
  3e6fc8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3e6fcc:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6fd0:	ea1450a3 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e6fd4:	e3a0c064 	mov	ip, #100	; 0x64
  3e6fd8:	e59d2020 	ldr	r2, [sp, #32]
  3e6fdc:	e1a0100b 	mov	r1, fp
  3e6fe0:	e000039c 	mul	r0, ip, r3
  3e6fe4:	e0822003 	add	r2, r2, r3
  3e6fe8:	e58d2020 	str	r2, [sp, #32]
  3e6fec:	ebfe691e 	bl	38146c <__aeabi_uidiv>
  3e6ff0:	eaffffba 	b	3e6ee0 <_ZNK16SceneNodeManager6reportEv+0xf0>
  3e6ff4:	00ab7400 	.word	0x00ab7400
  3e6ff8:	009471bc 	.word	0x009471bc
  3e6ffc:	009471fc 	.word	0x009471fc
  3e7000:	00aa2e34 	.word	0x00aa2e34
  3e7004:	009471f0 	.word	0x009471f0
  3e7008:	00947118 	.word	0x00947118
  3e700c:	00947160 	.word	0x00947160
  3e7010:	00947170 	.word	0x00947170
  3e7014:	0094718c 	.word	0x0094718c
  3e7018:	00ab7244 	.word	0x00ab7244
