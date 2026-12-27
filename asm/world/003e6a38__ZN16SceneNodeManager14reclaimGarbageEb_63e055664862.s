/* _ZN16SceneNodeManager14reclaimGarbageEb
 * SceneNodeManager::reclaimGarbage(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 619
 * Address: 0x003e6a38  Size: 0x3b8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 619
 * Status: analysis listing
 */

003e6a38 <_ZN16SceneNodeManager14reclaimGarbageEb>:
  3e6a38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6a3c:	e1a0a000 	mov	sl, r0
  3e6a40:	e59f0384 	ldr	r0, [pc, #900]	; 3e6dcc <_ZN16SceneNodeManager14reclaimGarbageEb+0x394>
  3e6a44:	e24dd024 	sub	sp, sp, #36	; 0x24
  3e6a48:	e08f0000 	add	r0, pc, r0
  3e6a4c:	e58d100c 	str	r1, [sp, #12]
  3e6a50:	eb1451fb 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6a54:	e59f2374 	ldr	r2, [pc, #884]	; 3e6dd0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x398>
  3e6a58:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e6a5c:	e79f2002 	ldr	r2, [pc, r2]
  3e6a60:	e3403001 	movt	r3, #1	; 0x1
  3e6a64:	e5922000 	ldr	r2, [r2]
  3e6a68:	e7923003 	ldr	r3, [r2, r3]
  3e6a6c:	e593301c 	ldr	r3, [r3, #28]
  3e6a70:	e1a00003 	mov	r0, r3
  3e6a74:	e5933000 	ldr	r3, [r3]
  3e6a78:	e1a0e00f 	mov	lr, pc
  3e6a7c:	e593f00c 	ldr	pc, [r3, #12]
  3e6a80:	e58d0008 	str	r0, [sp, #8]
  3e6a84:	e59a3018 	ldr	r3, [sl, #24]
  3e6a88:	e59a201c 	ldr	r2, [sl, #28]
  3e6a8c:	e0632002 	rsb	r2, r3, r2
  3e6a90:	e1b02122 	lsrs	r2, r2, #2
  3e6a94:	0a0000b9 	beq	3e6d80 <_ZN16SceneNodeManager14reclaimGarbageEb+0x348>
  3e6a98:	e59f1334 	ldr	r1, [pc, #820]	; 3e6dd4 <_ZN16SceneNodeManager14reclaimGarbageEb+0x39c>
  3e6a9c:	e3a02000 	mov	r2, #0	; 0x0
  3e6aa0:	e1a08002 	mov	r8, r2
  3e6aa4:	e08f1001 	add	r1, pc, r1
  3e6aa8:	e58d1014 	str	r1, [sp, #20]
  3e6aac:	e59f1324 	ldr	r1, [pc, #804]	; 3e6dd8 <_ZN16SceneNodeManager14reclaimGarbageEb+0x3a0>
  3e6ab0:	e08f1001 	add	r1, pc, r1
  3e6ab4:	e58d1018 	str	r1, [sp, #24]
  3e6ab8:	e59f131c 	ldr	r1, [pc, #796]	; 3e6ddc <_ZN16SceneNodeManager14reclaimGarbageEb+0x3a4>
  3e6abc:	e08f1001 	add	r1, pc, r1
  3e6ac0:	e58d101c 	str	r1, [sp, #28]
  3e6ac4:	e59f1314 	ldr	r1, [pc, #788]	; 3e6de0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x3a8>
  3e6ac8:	e08f1001 	add	r1, pc, r1
  3e6acc:	e58d1010 	str	r1, [sp, #16]
  3e6ad0:	ea000006 	b	3e6af0 <_ZN16SceneNodeManager14reclaimGarbageEb+0xb8>
  3e6ad4:	e59a3018 	ldr	r3, [sl, #24]
  3e6ad8:	e2888001 	add	r8, r8, #1	; 0x1
  3e6adc:	e59a101c 	ldr	r1, [sl, #28]
  3e6ae0:	e1a02008 	mov	r2, r8
  3e6ae4:	e0631001 	rsb	r1, r3, r1
  3e6ae8:	e1580141 	cmp	r8, r1, asr #2
  3e6aec:	2a0000a3 	bcs	3e6d80 <_ZN16SceneNodeManager14reclaimGarbageEb+0x348>
  3e6af0:	e7934102 	ldr	r4, [r3, r2, lsl #2]
  3e6af4:	e2849024 	add	r9, r4, #36	; 0x24
  3e6af8:	e1a00009 	mov	r0, r9
  3e6afc:	eb1451d2 	bl	8fb24c <_ZN3glf5Mutex7TryLockEv>
  3e6b00:	e3500000 	cmp	r0, #0	; 0x0
  3e6b04:	0afffff2 	beq	3e6ad4 <_ZN16SceneNodeManager14reclaimGarbageEb+0x9c>
  3e6b08:	e5943018 	ldr	r3, [r4, #24]
  3e6b0c:	e594501c 	ldr	r5, [r4, #28]
  3e6b10:	e0635005 	rsb	r5, r3, r5
  3e6b14:	e1a05145 	asr	r5, r5, #2
  3e6b18:	e3550000 	cmp	r5, #0	; 0x0
  3e6b1c:	da000020 	ble	3e6ba4 <_ZN16SceneNodeManager14reclaimGarbageEb+0x16c>
  3e6b20:	e59f22bc 	ldr	r2, [pc, #700]	; 3e6de4 <_ZN16SceneNodeManager14reclaimGarbageEb+0x3ac>
  3e6b24:	e3a06000 	mov	r6, #0	; 0x0
  3e6b28:	e1a0b006 	mov	fp, r6
  3e6b2c:	e1a07004 	mov	r7, r4
  3e6b30:	e08f2002 	add	r2, pc, r2
  3e6b34:	e58d2000 	str	r2, [sp]
  3e6b38:	e59f22a8 	ldr	r2, [pc, #680]	; 3e6de8 <_ZN16SceneNodeManager14reclaimGarbageEb+0x3b0>
  3e6b3c:	e08f2002 	add	r2, pc, r2
  3e6b40:	e58d2004 	str	r2, [sp, #4]
  3e6b44:	e7934106 	ldr	r4, [r3, r6, lsl #2]
  3e6b48:	e2866001 	add	r6, r6, #1	; 0x1
  3e6b4c:	e3540000 	cmp	r4, #0	; 0x0
  3e6b50:	0a000006 	beq	3e6b70 <_ZN16SceneNodeManager14reclaimGarbageEb+0x138>
  3e6b54:	e5d43010 	ldrb	r3, [r4, #16]
  3e6b58:	e3530000 	cmp	r3, #0	; 0x0
  3e6b5c:	0a000003 	beq	3e6b70 <_ZN16SceneNodeManager14reclaimGarbageEb+0x138>
  3e6b60:	e5d43000 	ldrb	r3, [r4]
  3e6b64:	e3530000 	cmp	r3, #0	; 0x0
  3e6b68:	1a000004 	bne	3e6b80 <_ZN16SceneNodeManager14reclaimGarbageEb+0x148>
  3e6b6c:	e5c4b010 	strb	fp, [r4, #16]
  3e6b70:	e1560005 	cmp	r6, r5
  3e6b74:	0a000009 	beq	3e6ba0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x168>
  3e6b78:	e5973018 	ldr	r3, [r7, #24]
  3e6b7c:	eafffff0 	b	3e6b44 <_ZN16SceneNodeManager14reclaimGarbageEb+0x10c>
  3e6b80:	e5943004 	ldr	r3, [r4, #4]
  3e6b84:	e3530000 	cmp	r3, #0	; 0x0
  3e6b88:	0a000081 	beq	3e6d94 <_ZN16SceneNodeManager14reclaimGarbageEb+0x35c>
  3e6b8c:	e1a00003 	mov	r0, r3
  3e6b90:	e5933000 	ldr	r3, [r3]
  3e6b94:	e1a0e00f 	mov	lr, pc
  3e6b98:	e593f07c 	ldr	pc, [r3, #124]
  3e6b9c:	eafffff2 	b	3e6b6c <_ZN16SceneNodeManager14reclaimGarbageEb+0x134>
  3e6ba0:	e1a04007 	mov	r4, r7
  3e6ba4:	e5943014 	ldr	r3, [r4, #20]
  3e6ba8:	e1530005 	cmp	r3, r5
  3e6bac:	aa00006a 	bge	3e6d5c <_ZN16SceneNodeManager14reclaimGarbageEb+0x324>
  3e6bb0:	e594300c 	ldr	r3, [r4, #12]
  3e6bb4:	e59d2008 	ldr	r2, [sp, #8]
  3e6bb8:	e0633002 	rsb	r3, r3, r2
  3e6bbc:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  3e6bc0:	8a000002 	bhi	3e6bd0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x198>
  3e6bc4:	e59d300c 	ldr	r3, [sp, #12]
  3e6bc8:	e3530000 	cmp	r3, #0	; 0x0
  3e6bcc:	0a000062 	beq	3e6d5c <_ZN16SceneNodeManager14reclaimGarbageEb+0x324>
  3e6bd0:	e3550000 	cmp	r5, #0	; 0x0
  3e6bd4:	da000060 	ble	3e6d5c <_ZN16SceneNodeManager14reclaimGarbageEb+0x324>
  3e6bd8:	e5943018 	ldr	r3, [r4, #24]
  3e6bdc:	e5936000 	ldr	r6, [r3]
  3e6be0:	e5d63000 	ldrb	r3, [r6]
  3e6be4:	e3530000 	cmp	r3, #0	; 0x0
  3e6be8:	0a00005b 	beq	3e6d5c <_ZN16SceneNodeManager14reclaimGarbageEb+0x324>
  3e6bec:	e3a0b000 	mov	fp, #0	; 0x0
  3e6bf0:	e88d0300 	stm	sp, {r8, r9}
  3e6bf4:	e1a0700b 	mov	r7, fp
  3e6bf8:	e59d8008 	ldr	r8, [sp, #8]
  3e6bfc:	e1a0900a 	mov	r9, sl
  3e6c00:	ea000008 	b	3e6c28 <_ZN16SceneNodeManager14reclaimGarbageEb+0x1f0>
  3e6c04:	e5943018 	ldr	r3, [r4, #24]
  3e6c08:	e1a0b107 	lsl	fp, r7, #2
  3e6c0c:	e7936107 	ldr	r6, [r3, r7, lsl #2]
  3e6c10:	e5d63000 	ldrb	r3, [r6]
  3e6c14:	e3530000 	cmp	r3, #0	; 0x0
  3e6c18:	0a00004d 	beq	3e6d54 <_ZN16SceneNodeManager14reclaimGarbageEb+0x31c>
  3e6c1c:	e5943014 	ldr	r3, [r4, #20]
  3e6c20:	e1550003 	cmp	r5, r3
  3e6c24:	da00004a 	ble	3e6d54 <_ZN16SceneNodeManager14reclaimGarbageEb+0x31c>
  3e6c28:	e596300c 	ldr	r3, [r6, #12]
  3e6c2c:	e0633008 	rsb	r3, r3, r8
  3e6c30:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  3e6c34:	9a000043 	bls	3e6d48 <_ZN16SceneNodeManager14reclaimGarbageEb+0x310>
  3e6c38:	e5963004 	ldr	r3, [r6, #4]
  3e6c3c:	e3530000 	cmp	r3, #0	; 0x0
  3e6c40:	0a000020 	beq	3e6cc8 <_ZN16SceneNodeManager14reclaimGarbageEb+0x290>
  3e6c44:	e596c014 	ldr	ip, [r6, #20]
  3e6c48:	e35c0000 	cmp	ip, #0	; 0x0
  3e6c4c:	0a000007 	beq	3e6c70 <_ZN16SceneNodeManager14reclaimGarbageEb+0x238>
  3e6c50:	e3a00000 	mov	r0, #0	; 0x0
  3e6c54:	e1a01003 	mov	r1, r3
  3e6c58:	e1a02000 	mov	r2, r0
  3e6c5c:	e5963008 	ldr	r3, [r6, #8]
  3e6c60:	e12fff3c 	blx	ip
  3e6c64:	e5963004 	ldr	r3, [r6, #4]
  3e6c68:	e3530000 	cmp	r3, #0	; 0x0
  3e6c6c:	0a00004f 	beq	3e6db0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x378>
  3e6c70:	e3a01000 	mov	r1, #0	; 0x0
  3e6c74:	e1a00003 	mov	r0, r3
  3e6c78:	e286a004 	add	sl, r6, #4	; 0x4
  3e6c7c:	e5933000 	ldr	r3, [r3]
  3e6c80:	e1a0e00f 	mov	lr, pc
  3e6c84:	e593f054 	ldr	pc, [r3, #84]
  3e6c88:	e1a0000a 	mov	r0, sl
  3e6c8c:	eb0037f9 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3e6c90:	e5903000 	ldr	r3, [r0]
  3e6c94:	e1a0e00f 	mov	lr, pc
  3e6c98:	e593f07c 	ldr	pc, [r3, #124]
  3e6c9c:	e1a0000a 	mov	r0, sl
  3e6ca0:	eb05f1e7 	bl	563444 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>
  3e6ca4:	e5963004 	ldr	r3, [r6, #4]
  3e6ca8:	e3a02000 	mov	r2, #0	; 0x0
  3e6cac:	e5862004 	str	r2, [r6, #4]
  3e6cb0:	e1530002 	cmp	r3, r2
  3e6cb4:	0a000003 	beq	3e6cc8 <_ZN16SceneNodeManager14reclaimGarbageEb+0x290>
  3e6cb8:	e5932000 	ldr	r2, [r3]
  3e6cbc:	e512000c 	ldr	r0, [r2, #-12]
  3e6cc0:	e0830000 	add	r0, r3, r0
  3e6cc4:	ebfe8a44 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e6cc8:	e5960008 	ldr	r0, [r6, #8]
  3e6ccc:	e3500000 	cmp	r0, #0	; 0x0
  3e6cd0:	0a000002 	beq	3e6ce0 <_ZN16SceneNodeManager14reclaimGarbageEb+0x2a8>
  3e6cd4:	ebfe9664 	bl	38c66c <_ZdaPv>
  3e6cd8:	e3a03000 	mov	r3, #0	; 0x0
  3e6cdc:	e5863008 	str	r3, [r6, #8]
  3e6ce0:	e5963004 	ldr	r3, [r6, #4]
  3e6ce4:	e3530000 	cmp	r3, #0	; 0x0
  3e6ce8:	0a000003 	beq	3e6cfc <_ZN16SceneNodeManager14reclaimGarbageEb+0x2c4>
  3e6cec:	e5932000 	ldr	r2, [r3]
  3e6cf0:	e512000c 	ldr	r0, [r2, #-12]
  3e6cf4:	e0830000 	add	r0, r3, r0
  3e6cf8:	ebfe8a37 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e6cfc:	e1a00006 	mov	r0, r6
  3e6d00:	e2477001 	sub	r7, r7, #1	; 0x1
  3e6d04:	ebfe9656 	bl	38c664 <_ZdlPv>
  3e6d08:	e5942010 	ldr	r2, [r4, #16]
  3e6d0c:	e5943018 	ldr	r3, [r4, #24]
  3e6d10:	e1e02002 	mvn	r2, r2
  3e6d14:	e0822005 	add	r2, r2, r5
  3e6d18:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  3e6d1c:	e783200b 	str	r2, [r3, fp]
  3e6d20:	e5942010 	ldr	r2, [r4, #16]
  3e6d24:	e5943018 	ldr	r3, [r4, #24]
  3e6d28:	e1e02002 	mvn	r2, r2
  3e6d2c:	e0822005 	add	r2, r2, r5
  3e6d30:	e2455001 	sub	r5, r5, #1	; 0x1
  3e6d34:	e7931105 	ldr	r1, [r3, r5, lsl #2]
  3e6d38:	e7831102 	str	r1, [r3, r2, lsl #2]
  3e6d3c:	e594301c 	ldr	r3, [r4, #28]
  3e6d40:	e2433004 	sub	r3, r3, #4	; 0x4
  3e6d44:	e584301c 	str	r3, [r4, #28]
  3e6d48:	e2877001 	add	r7, r7, #1	; 0x1
  3e6d4c:	e1550007 	cmp	r5, r7
  3e6d50:	caffffab 	bgt	3e6c04 <_ZN16SceneNodeManager14reclaimGarbageEb+0x1cc>
  3e6d54:	e1a0a009 	mov	sl, r9
  3e6d58:	e89d0300 	ldm	sp, {r8, r9}
  3e6d5c:	e1a00009 	mov	r0, r9
  3e6d60:	e2888001 	add	r8, r8, #1	; 0x1
  3e6d64:	eb14513e 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e6d68:	e59a3018 	ldr	r3, [sl, #24]
  3e6d6c:	e59a101c 	ldr	r1, [sl, #28]
  3e6d70:	e1a02008 	mov	r2, r8
  3e6d74:	e0631001 	rsb	r1, r3, r1
  3e6d78:	e1580141 	cmp	r8, r1, asr #2
  3e6d7c:	3affff5b 	bcc	3e6af0 <_ZN16SceneNodeManager14reclaimGarbageEb+0xb8>
  3e6d80:	e59f0064 	ldr	r0, [pc, #100]	; 3e6dec <_ZN16SceneNodeManager14reclaimGarbageEb+0x3b4>
  3e6d84:	e08f0000 	add	r0, pc, r0
  3e6d88:	e28dd024 	add	sp, sp, #36	; 0x24
  3e6d8c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6d90:	ea145133 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e6d94:	e59d3004 	ldr	r3, [sp, #4]
  3e6d98:	e3a010a6 	mov	r1, #166	; 0xa6
  3e6d9c:	e59d0010 	ldr	r0, [sp, #16]
  3e6da0:	e59d2000 	ldr	r2, [sp]
  3e6da4:	ebfe2975 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e6da8:	e5943004 	ldr	r3, [r4, #4]
  3e6dac:	eaffff76 	b	3e6b8c <_ZN16SceneNodeManager14reclaimGarbageEb+0x154>
  3e6db0:	e59d301c 	ldr	r3, [sp, #28]
  3e6db4:	e3a010a6 	mov	r1, #166	; 0xa6
  3e6db8:	e59d0014 	ldr	r0, [sp, #20]
  3e6dbc:	e59d2018 	ldr	r2, [sp, #24]
  3e6dc0:	ebfe296e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e6dc4:	e5963004 	ldr	r3, [r6, #4]
  3e6dc8:	eaffffa8 	b	3e6c70 <_ZN16SceneNodeManager14reclaimGarbageEb+0x238>
  3e6dcc:	00ab77c0 	.word	0x00ab77c0
  3e6dd0:	00aa3228 	.word	0x00aa3228
  3e6dd4:	009432f0 	.word	0x009432f0
  3e6dd8:	00948350 	.word	0x00948350
  3e6ddc:	00943314 	.word	0x00943314
  3e6de0:	009432cc 	.word	0x009432cc
  3e6de4:	009482d0 	.word	0x009482d0
  3e6de8:	00943294 	.word	0x00943294
  3e6dec:	00ab7484 	.word	0x00ab7484
