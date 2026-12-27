/* _Z19NativeResetGameInfoRKN7gameswf12FunctionCallE
 * NativeResetGameInfo(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10150
 * Address: 0x005a099c  Size: 0x1adc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10150
 * Status: analysis listing
 */

005a099c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE>:
  5a099c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a09a0:	e24ddc06 	sub	sp, sp, #1536	; 0x600
  5a09a4:	e24dd004 	sub	sp, sp, #4	; 0x4
  5a09a8:	e59f5018 	ldr	r5, [pc, #24]	; 5a09c8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2c>
  5a09ac:	ebfaee8e 	bl	45c3ec <_ZN8SaveGame6ExistsEv>
  5a09b0:	e08f5005 	add	r5, pc, r5
  5a09b4:	e3500000 	cmp	r0, #0	; 0x0
  5a09b8:	1a00001d 	bne	5a0a34 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x98>
  5a09bc:	e28ddf81 	add	sp, sp, #516	; 0x204
  5a09c0:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5a09c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a09c8:	008e4af4 	.word	0x008e4af4
  5a09cc:	00001304 	.word	0x00001304
  5a09d0:	008124ec 	.word	0x008124ec
  5a09d4:	007c432c 	.word	0x007c432c
  5a09d8:	007897d8 	.word	0x007897d8
  5a09dc:	007897bc 	.word	0x007897bc
  5a09e0:	007897b8 	.word	0x007897b8
  5a09e4:	007efb7c 	.word	0x007efb7c
  5a09e8:	007fcd30 	.word	0x007fcd30
  5a09ec:	00004b4c 	.word	0x00004b4c
  5a09f0:	0078909c 	.word	0x0078909c
  5a09f4:	007ef8c0 	.word	0x007ef8c0
  5a09f8:	00789060 	.word	0x00789060
  5a09fc:	00789010 	.word	0x00789010
  5a0a00:	0080d870 	.word	0x0080d870
  5a0a04:	00788fa8 	.word	0x00788fa8
  5a0a08:	000012c8 	.word	0x000012c8
  5a0a0c:	00788f78 	.word	0x00788f78
  5a0a10:	00788f54 	.word	0x00788f54
  5a0a14:	00788f30 	.word	0x00788f30
  5a0a18:	00788f10 	.word	0x00788f10
  5a0a1c:	00811968 	.word	0x00811968
  5a0a20:	007c37a8 	.word	0x007c37a8
  5a0a24:	00788c54 	.word	0x00788c54
  5a0a28:	00788c38 	.word	0x00788c38
  5a0a2c:	00788c34 	.word	0x00788c34
  5a0a30:	007eeff8 	.word	0x007eeff8
  5a0a34:	e51f2070 	ldr	r2, [pc, #-112]	; 5a09cc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x30>
  5a0a38:	e58d2014 	str	r2, [sp, #20]
  5a0a3c:	eb1a4077 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a0a40:	e59d2014 	ldr	r2, [sp, #20]
  5a0a44:	e28d30e0 	add	r3, sp, #224	; 0xe0
  5a0a48:	e58d300c 	str	r3, [sp, #12]
  5a0a4c:	e1a06000 	mov	r6, r0
  5a0a50:	e1a00003 	mov	r0, r3
  5a0a54:	e7953002 	ldr	r3, [r5, r2]
  5a0a58:	e30223db 	movw	r2, #9179	; 0x23db
  5a0a5c:	e58d25e0 	str	r2, [sp, #1504]
  5a0a60:	e5933000 	ldr	r3, [r3]
  5a0a64:	e58d3010 	str	r3, [sp, #16]
  5a0a68:	eb005b19 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5a0a6c:	e596305c 	ldr	r3, [r6, #92]
  5a0a70:	e286c058 	add	ip, r6, #88	; 0x58
  5a0a74:	e1a0000c 	mov	r0, ip
  5a0a78:	e3530000 	cmp	r3, #0	; 0x0
  5a0a7c:	0a000007 	beq	5a0aa0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x104>
  5a0a80:	e59d15e0 	ldr	r1, [sp, #1504]
  5a0a84:	e5932010 	ldr	r2, [r3, #16]
  5a0a88:	e1520001 	cmp	r2, r1
  5a0a8c:	a1a00003 	movge	r0, r3
  5a0a90:	b593300c 	ldrlt	r3, [r3, #12]
  5a0a94:	a5933008 	ldrge	r3, [r3, #8]
  5a0a98:	e3530000 	cmp	r3, #0	; 0x0
  5a0a9c:	1afffff8 	bne	5a0a84 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe8>
  5a0aa0:	e15c0000 	cmp	ip, r0
  5a0aa4:	0a000003 	beq	5a0ab8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x11c>
  5a0aa8:	e5903010 	ldr	r3, [r0, #16]
  5a0aac:	e59d25e0 	ldr	r2, [sp, #1504]
  5a0ab0:	e1520003 	cmp	r2, r3
  5a0ab4:	aa000000 	bge	5a0abc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x120>
  5a0ab8:	e1a0000c 	mov	r0, ip
  5a0abc:	e15c0000 	cmp	ip, r0
  5a0ac0:	0a0005f8 	beq	5a22a8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x190c>
  5a0ac4:	e28d1e5e 	add	r1, sp, #1504	; 0x5e0
  5a0ac8:	e2860054 	add	r0, r6, #84	; 0x54
  5a0acc:	ebf99225 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  5a0ad0:	e28d3e56 	add	r3, sp, #1376	; 0x560
  5a0ad4:	e58d3004 	str	r3, [sp, #4]
  5a0ad8:	e28d7d17 	add	r7, sp, #1472	; 0x5c0
  5a0adc:	e3a01007 	mov	r1, #7	; 0x7
  5a0ae0:	e28dbe59 	add	fp, sp, #1424	; 0x590
  5a0ae4:	e28d9d16 	add	r9, sp, #1408	; 0x580
  5a0ae8:	e28dae57 	add	sl, sp, #1392	; 0x570
  5a0aec:	e28d4e5b 	add	r4, sp, #1456	; 0x5b0
  5a0af0:	e5900000 	ldr	r0, [r0]
  5a0af4:	e58d0008 	str	r0, [sp, #8]
  5a0af8:	e1a00007 	mov	r0, r7
  5a0afc:	eb13f44f 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a0b00:	e51f1138 	ldr	r1, [pc, #-312]	; 5a09d0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x34>
  5a0b04:	e1a00007 	mov	r0, r7
  5a0b08:	e59d8008 	ldr	r8, [sp, #8]
  5a0b0c:	e08f1001 	add	r1, pc, r1
  5a0b10:	eb13fce7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0b14:	e59d15e0 	ldr	r1, [sp, #1504]
  5a0b18:	e1a03000 	mov	r3, r0
  5a0b1c:	e1a0000b 	mov	r0, fp
  5a0b20:	e58d3000 	str	r3, [sp]
  5a0b24:	eb13f479 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0b28:	e59d3000 	ldr	r3, [sp]
  5a0b2c:	e1a0100b 	mov	r1, fp
  5a0b30:	e1a00003 	mov	r0, r3
  5a0b34:	eb13f873 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0b38:	e1a0000b 	mov	r0, fp
  5a0b3c:	eb13f7c0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0b40:	e51f1174 	ldr	r1, [pc, #-372]	; 5a09d4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x38>
  5a0b44:	e1a00007 	mov	r0, r7
  5a0b48:	e08f1001 	add	r1, pc, r1
  5a0b4c:	eb13fcd8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0b50:	e51f1180 	ldr	r1, [pc, #-384]	; 5a09d8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x3c>
  5a0b54:	e08f1001 	add	r1, pc, r1
  5a0b58:	e1a0b000 	mov	fp, r0
  5a0b5c:	e1a00009 	mov	r0, r9
  5a0b60:	eb13f4be 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5a0b64:	e1a01009 	mov	r1, r9
  5a0b68:	e1a0000b 	mov	r0, fp
  5a0b6c:	eb13f865 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0b70:	e1a00009 	mov	r0, r9
  5a0b74:	eb13f7b2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0b78:	e51f11a4 	ldr	r1, [pc, #-420]	; 5a09dc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x40>
  5a0b7c:	e1a00007 	mov	r0, r7
  5a0b80:	e08f1001 	add	r1, pc, r1
  5a0b84:	eb13fcca 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0b88:	e51f11b0 	ldr	r1, [pc, #-432]	; 5a09e0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x44>
  5a0b8c:	e08f1001 	add	r1, pc, r1
  5a0b90:	e1a09000 	mov	r9, r0
  5a0b94:	e1a0000a 	mov	r0, sl
  5a0b98:	eb13f4b0 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5a0b9c:	e1a0100a 	mov	r1, sl
  5a0ba0:	e1a00009 	mov	r0, r9
  5a0ba4:	eb13f857 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0ba8:	e1a0000a 	mov	r0, sl
  5a0bac:	eb13f7a4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0bb0:	e3a01007 	mov	r1, #7	; 0x7
  5a0bb4:	e1a00004 	mov	r0, r4
  5a0bb8:	eb13f420 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a0bbc:	e51f11e0 	ldr	r1, [pc, #-480]	; 5a09e4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x48>
  5a0bc0:	e1a00004 	mov	r0, r4
  5a0bc4:	e08f1001 	add	r1, pc, r1
  5a0bc8:	eb13fcb9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0bcc:	e2861098 	add	r1, r6, #152	; 0x98
  5a0bd0:	e1a0a000 	mov	sl, r0
  5a0bd4:	e59d0004 	ldr	r0, [sp, #4]
  5a0bd8:	eb13f57a 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  5a0bdc:	e1a0000a 	mov	r0, sl
  5a0be0:	e59d1004 	ldr	r1, [sp, #4]
  5a0be4:	eb13f847 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0be8:	e59d0004 	ldr	r0, [sp, #4]
  5a0bec:	eb13f794 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0bf0:	e5b8a01c 	ldr	sl, [r8, #28]!
  5a0bf4:	e15a0008 	cmp	sl, r8
  5a0bf8:	0a000025 	beq	5a0c94 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2f8>
  5a0bfc:	e59a3008 	ldr	r3, [sl, #8]
  5a0c00:	e3530000 	cmp	r3, #0	; 0x0
  5a0c04:	0a00000c 	beq	5a0c3c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2a0>
  5a0c08:	e5931004 	ldr	r1, [r3, #4]
  5a0c0c:	e1a00004 	mov	r0, r4
  5a0c10:	eb13fca7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0c14:	e28d9e55 	add	r9, sp, #1360	; 0x550
  5a0c18:	e30213cf 	movw	r1, #9167	; 0x23cf
  5a0c1c:	e1a0b000 	mov	fp, r0
  5a0c20:	e1a00009 	mov	r0, r9
  5a0c24:	eb13f439 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0c28:	e1a0000b 	mov	r0, fp
  5a0c2c:	e1a01009 	mov	r1, r9
  5a0c30:	eb13f834 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0c34:	e1a00009 	mov	r0, r9
  5a0c38:	eb13f781 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0c3c:	e15a0008 	cmp	sl, r8
  5a0c40:	0a000013 	beq	5a0c94 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2f8>
  5a0c44:	e59aa000 	ldr	sl, [sl]
  5a0c48:	e158000a 	cmp	r8, sl
  5a0c4c:	01a0a008 	moveq	sl, r8
  5a0c50:	0a00000f 	beq	5a0c94 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2f8>
  5a0c54:	e59a3008 	ldr	r3, [sl, #8]
  5a0c58:	e3530000 	cmp	r3, #0	; 0x0
  5a0c5c:	0a00000c 	beq	5a0c94 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x2f8>
  5a0c60:	e5931004 	ldr	r1, [r3, #4]
  5a0c64:	e1a00004 	mov	r0, r4
  5a0c68:	eb13fc91 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0c6c:	e28d9d15 	add	r9, sp, #1344	; 0x540
  5a0c70:	e59d1010 	ldr	r1, [sp, #16]
  5a0c74:	e1a0b000 	mov	fp, r0
  5a0c78:	e1a00009 	mov	r0, r9
  5a0c7c:	eb13f42f 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  5a0c80:	e1a0000b 	mov	r0, fp
  5a0c84:	e1a01009 	mov	r1, r9
  5a0c88:	eb13f81e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0c8c:	e1a00009 	mov	r0, r9
  5a0c90:	eb13f76b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0c94:	e158000a 	cmp	r8, sl
  5a0c98:	0a00057d 	beq	5a2294 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18f8>
  5a0c9c:	e59aa000 	ldr	sl, [sl]
  5a0ca0:	e158000a 	cmp	r8, sl
  5a0ca4:	0a00057a 	beq	5a2294 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18f8>
  5a0ca8:	e59a3008 	ldr	r3, [sl, #8]
  5a0cac:	e3530000 	cmp	r3, #0	; 0x0
  5a0cb0:	0a00000c 	beq	5a0ce8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x34c>
  5a0cb4:	e5931004 	ldr	r1, [r3, #4]
  5a0cb8:	e1a00004 	mov	r0, r4
  5a0cbc:	eb13fc7c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0cc0:	e28d9e53 	add	r9, sp, #1328	; 0x530
  5a0cc4:	e3a01000 	mov	r1, #0	; 0x0
  5a0cc8:	e1a0b000 	mov	fp, r0
  5a0ccc:	e1a00009 	mov	r0, r9
  5a0cd0:	eb13f40e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0cd4:	e1a0000b 	mov	r0, fp
  5a0cd8:	e1a01009 	mov	r1, r9
  5a0cdc:	eb13f809 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0ce0:	e1a00009 	mov	r0, r9
  5a0ce4:	eb13f756 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0ce8:	e158000a 	cmp	r8, sl
  5a0cec:	0a000566 	beq	5a228c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18f0>
  5a0cf0:	e59aa000 	ldr	sl, [sl]
  5a0cf4:	e158000a 	cmp	r8, sl
  5a0cf8:	0a000563 	beq	5a228c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18f0>
  5a0cfc:	e59a3008 	ldr	r3, [sl, #8]
  5a0d00:	e3530000 	cmp	r3, #0	; 0x0
  5a0d04:	0a00000c 	beq	5a0d3c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x3a0>
  5a0d08:	e5931004 	ldr	r1, [r3, #4]
  5a0d0c:	e1a00004 	mov	r0, r4
  5a0d10:	eb13fc67 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0d14:	e28d9e52 	add	r9, sp, #1312	; 0x520
  5a0d18:	e3a01000 	mov	r1, #0	; 0x0
  5a0d1c:	e1a0b000 	mov	fp, r0
  5a0d20:	e1a00009 	mov	r0, r9
  5a0d24:	eb13f3f9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0d28:	e1a0000b 	mov	r0, fp
  5a0d2c:	e1a01009 	mov	r1, r9
  5a0d30:	eb13f7f4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0d34:	e1a00009 	mov	r0, r9
  5a0d38:	eb13f741 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0d3c:	e158000a 	cmp	r8, sl
  5a0d40:	0a00054f 	beq	5a2284 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18e8>
  5a0d44:	e59aa000 	ldr	sl, [sl]
  5a0d48:	e158000a 	cmp	r8, sl
  5a0d4c:	0a00054c 	beq	5a2284 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18e8>
  5a0d50:	e59a3008 	ldr	r3, [sl, #8]
  5a0d54:	e3530000 	cmp	r3, #0	; 0x0
  5a0d58:	0a00000c 	beq	5a0d90 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x3f4>
  5a0d5c:	e5931004 	ldr	r1, [r3, #4]
  5a0d60:	e1a00004 	mov	r0, r4
  5a0d64:	eb13fc52 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0d68:	e28d9e51 	add	r9, sp, #1296	; 0x510
  5a0d6c:	e3a01000 	mov	r1, #0	; 0x0
  5a0d70:	e1a0b000 	mov	fp, r0
  5a0d74:	e1a00009 	mov	r0, r9
  5a0d78:	eb13f3e4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0d7c:	e1a0000b 	mov	r0, fp
  5a0d80:	e1a01009 	mov	r1, r9
  5a0d84:	eb13f7df 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0d88:	e1a00009 	mov	r0, r9
  5a0d8c:	eb13f72c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0d90:	e158000a 	cmp	r8, sl
  5a0d94:	0a000538 	beq	5a227c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18e0>
  5a0d98:	e59aa000 	ldr	sl, [sl]
  5a0d9c:	e158000a 	cmp	r8, sl
  5a0da0:	0a000535 	beq	5a227c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18e0>
  5a0da4:	e59a3008 	ldr	r3, [sl, #8]
  5a0da8:	e3530000 	cmp	r3, #0	; 0x0
  5a0dac:	0a00000c 	beq	5a0de4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x448>
  5a0db0:	e5931004 	ldr	r1, [r3, #4]
  5a0db4:	e1a00004 	mov	r0, r4
  5a0db8:	eb13fc3d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0dbc:	e28d9c05 	add	r9, sp, #1280	; 0x500
  5a0dc0:	e3a01000 	mov	r1, #0	; 0x0
  5a0dc4:	e1a0b000 	mov	fp, r0
  5a0dc8:	e1a00009 	mov	r0, r9
  5a0dcc:	eb13f3cf 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0dd0:	e1a0000b 	mov	r0, fp
  5a0dd4:	e1a01009 	mov	r1, r9
  5a0dd8:	eb13f7ca 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0ddc:	e1a00009 	mov	r0, r9
  5a0de0:	eb13f717 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0de4:	e158000a 	cmp	r8, sl
  5a0de8:	0a000521 	beq	5a2274 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18d8>
  5a0dec:	e59aa000 	ldr	sl, [sl]
  5a0df0:	e158000a 	cmp	r8, sl
  5a0df4:	0a00051e 	beq	5a2274 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18d8>
  5a0df8:	e59a3008 	ldr	r3, [sl, #8]
  5a0dfc:	e3530000 	cmp	r3, #0	; 0x0
  5a0e00:	0a00000c 	beq	5a0e38 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x49c>
  5a0e04:	e5931004 	ldr	r1, [r3, #4]
  5a0e08:	e1a00004 	mov	r0, r4
  5a0e0c:	eb13fc28 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0e10:	e28d9e4f 	add	r9, sp, #1264	; 0x4f0
  5a0e14:	e3a01000 	mov	r1, #0	; 0x0
  5a0e18:	e1a0b000 	mov	fp, r0
  5a0e1c:	e1a00009 	mov	r0, r9
  5a0e20:	eb13f3ba 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0e24:	e1a0000b 	mov	r0, fp
  5a0e28:	e1a01009 	mov	r1, r9
  5a0e2c:	eb13f7b5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0e30:	e1a00009 	mov	r0, r9
  5a0e34:	eb13f702 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0e38:	e158000a 	cmp	r8, sl
  5a0e3c:	0a00050a 	beq	5a226c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18d0>
  5a0e40:	e59aa000 	ldr	sl, [sl]
  5a0e44:	e158000a 	cmp	r8, sl
  5a0e48:	0a000507 	beq	5a226c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18d0>
  5a0e4c:	e59a3008 	ldr	r3, [sl, #8]
  5a0e50:	e3530000 	cmp	r3, #0	; 0x0
  5a0e54:	0a00000c 	beq	5a0e8c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x4f0>
  5a0e58:	e5931004 	ldr	r1, [r3, #4]
  5a0e5c:	e1a00004 	mov	r0, r4
  5a0e60:	eb13fc13 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0e64:	e28d9e4e 	add	r9, sp, #1248	; 0x4e0
  5a0e68:	e3a01000 	mov	r1, #0	; 0x0
  5a0e6c:	e1a0b000 	mov	fp, r0
  5a0e70:	e1a00009 	mov	r0, r9
  5a0e74:	eb13f3a5 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0e78:	e1a0000b 	mov	r0, fp
  5a0e7c:	e1a01009 	mov	r1, r9
  5a0e80:	eb13f7a0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0e84:	e1a00009 	mov	r0, r9
  5a0e88:	eb13f6ed 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0e8c:	e158000a 	cmp	r8, sl
  5a0e90:	0a0004f3 	beq	5a2264 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18c8>
  5a0e94:	e59aa000 	ldr	sl, [sl]
  5a0e98:	e158000a 	cmp	r8, sl
  5a0e9c:	0a0004f0 	beq	5a2264 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18c8>
  5a0ea0:	e59a3008 	ldr	r3, [sl, #8]
  5a0ea4:	e3530000 	cmp	r3, #0	; 0x0
  5a0ea8:	0a00000c 	beq	5a0ee0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x544>
  5a0eac:	e5931004 	ldr	r1, [r3, #4]
  5a0eb0:	e1a00004 	mov	r0, r4
  5a0eb4:	eb13fbfe 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0eb8:	e28d9e4d 	add	r9, sp, #1232	; 0x4d0
  5a0ebc:	e3a01000 	mov	r1, #0	; 0x0
  5a0ec0:	e1a0b000 	mov	fp, r0
  5a0ec4:	e1a00009 	mov	r0, r9
  5a0ec8:	eb13f390 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0ecc:	e1a0000b 	mov	r0, fp
  5a0ed0:	e1a01009 	mov	r1, r9
  5a0ed4:	eb13f78b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0ed8:	e1a00009 	mov	r0, r9
  5a0edc:	eb13f6d8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0ee0:	e158000a 	cmp	r8, sl
  5a0ee4:	0a0004dc 	beq	5a225c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18c0>
  5a0ee8:	e59aa000 	ldr	sl, [sl]
  5a0eec:	e158000a 	cmp	r8, sl
  5a0ef0:	0a0004d9 	beq	5a225c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18c0>
  5a0ef4:	e59a3008 	ldr	r3, [sl, #8]
  5a0ef8:	e3530000 	cmp	r3, #0	; 0x0
  5a0efc:	0a00000c 	beq	5a0f34 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x598>
  5a0f00:	e5931004 	ldr	r1, [r3, #4]
  5a0f04:	e1a00004 	mov	r0, r4
  5a0f08:	eb13fbe9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0f0c:	e28d9d13 	add	r9, sp, #1216	; 0x4c0
  5a0f10:	e3a01000 	mov	r1, #0	; 0x0
  5a0f14:	e1a0b000 	mov	fp, r0
  5a0f18:	e1a00009 	mov	r0, r9
  5a0f1c:	eb13f37b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0f20:	e1a0000b 	mov	r0, fp
  5a0f24:	e1a01009 	mov	r1, r9
  5a0f28:	eb13f776 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0f2c:	e1a00009 	mov	r0, r9
  5a0f30:	eb13f6c3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0f34:	e158000a 	cmp	r8, sl
  5a0f38:	0a0004c5 	beq	5a2254 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18b8>
  5a0f3c:	e59aa000 	ldr	sl, [sl]
  5a0f40:	e158000a 	cmp	r8, sl
  5a0f44:	0a0004c2 	beq	5a2254 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18b8>
  5a0f48:	e59a3008 	ldr	r3, [sl, #8]
  5a0f4c:	e3530000 	cmp	r3, #0	; 0x0
  5a0f50:	0a00000c 	beq	5a0f88 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x5ec>
  5a0f54:	e5931004 	ldr	r1, [r3, #4]
  5a0f58:	e1a00004 	mov	r0, r4
  5a0f5c:	eb13fbd4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0f60:	e28d9e4b 	add	r9, sp, #1200	; 0x4b0
  5a0f64:	e3a01000 	mov	r1, #0	; 0x0
  5a0f68:	e1a0b000 	mov	fp, r0
  5a0f6c:	e1a00009 	mov	r0, r9
  5a0f70:	eb13f366 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0f74:	e1a0000b 	mov	r0, fp
  5a0f78:	e1a01009 	mov	r1, r9
  5a0f7c:	eb13f761 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0f80:	e1a00009 	mov	r0, r9
  5a0f84:	eb13f6ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0f88:	e158000a 	cmp	r8, sl
  5a0f8c:	0a0004ae 	beq	5a224c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18b0>
  5a0f90:	e59aa000 	ldr	sl, [sl]
  5a0f94:	e158000a 	cmp	r8, sl
  5a0f98:	0a0004ab 	beq	5a224c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18b0>
  5a0f9c:	e59a3008 	ldr	r3, [sl, #8]
  5a0fa0:	e3530000 	cmp	r3, #0	; 0x0
  5a0fa4:	0a00000c 	beq	5a0fdc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x640>
  5a0fa8:	e5931004 	ldr	r1, [r3, #4]
  5a0fac:	e1a00004 	mov	r0, r4
  5a0fb0:	eb13fbbf 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a0fb4:	e28d9e4a 	add	r9, sp, #1184	; 0x4a0
  5a0fb8:	e3a01000 	mov	r1, #0	; 0x0
  5a0fbc:	e1a0b000 	mov	fp, r0
  5a0fc0:	e1a00009 	mov	r0, r9
  5a0fc4:	eb13f351 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a0fc8:	e1a0000b 	mov	r0, fp
  5a0fcc:	e1a01009 	mov	r1, r9
  5a0fd0:	eb13f74c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a0fd4:	e1a00009 	mov	r0, r9
  5a0fd8:	eb13f699 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a0fdc:	e158000a 	cmp	r8, sl
  5a0fe0:	0a000497 	beq	5a2244 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18a8>
  5a0fe4:	e59aa000 	ldr	sl, [sl]
  5a0fe8:	e158000a 	cmp	r8, sl
  5a0fec:	0a000494 	beq	5a2244 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18a8>
  5a0ff0:	e59a3008 	ldr	r3, [sl, #8]
  5a0ff4:	e3530000 	cmp	r3, #0	; 0x0
  5a0ff8:	0a00000c 	beq	5a1030 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x694>
  5a0ffc:	e5931004 	ldr	r1, [r3, #4]
  5a1000:	e1a00004 	mov	r0, r4
  5a1004:	eb13fbaa 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1008:	e28d9e49 	add	r9, sp, #1168	; 0x490
  5a100c:	e3a01000 	mov	r1, #0	; 0x0
  5a1010:	e1a0b000 	mov	fp, r0
  5a1014:	e1a00009 	mov	r0, r9
  5a1018:	eb13f33c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a101c:	e1a0000b 	mov	r0, fp
  5a1020:	e1a01009 	mov	r1, r9
  5a1024:	eb13f737 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1028:	e1a00009 	mov	r0, r9
  5a102c:	eb13f684 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1030:	e158000a 	cmp	r8, sl
  5a1034:	0a000480 	beq	5a223c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18a0>
  5a1038:	e59aa000 	ldr	sl, [sl]
  5a103c:	e158000a 	cmp	r8, sl
  5a1040:	0a00047d 	beq	5a223c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x18a0>
  5a1044:	e59a3008 	ldr	r3, [sl, #8]
  5a1048:	e3530000 	cmp	r3, #0	; 0x0
  5a104c:	0a00000c 	beq	5a1084 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x6e8>
  5a1050:	e5931004 	ldr	r1, [r3, #4]
  5a1054:	e1a00004 	mov	r0, r4
  5a1058:	eb13fb95 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a105c:	e28d9d12 	add	r9, sp, #1152	; 0x480
  5a1060:	e3a01000 	mov	r1, #0	; 0x0
  5a1064:	e1a0b000 	mov	fp, r0
  5a1068:	e1a00009 	mov	r0, r9
  5a106c:	eb13f327 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1070:	e1a0000b 	mov	r0, fp
  5a1074:	e1a01009 	mov	r1, r9
  5a1078:	eb13f722 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a107c:	e1a00009 	mov	r0, r9
  5a1080:	eb13f66f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1084:	e158000a 	cmp	r8, sl
  5a1088:	0a000469 	beq	5a2234 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1898>
  5a108c:	e59aa000 	ldr	sl, [sl]
  5a1090:	e158000a 	cmp	r8, sl
  5a1094:	0a000466 	beq	5a2234 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1898>
  5a1098:	e59a3008 	ldr	r3, [sl, #8]
  5a109c:	e3530000 	cmp	r3, #0	; 0x0
  5a10a0:	0a00000c 	beq	5a10d8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x73c>
  5a10a4:	e5931004 	ldr	r1, [r3, #4]
  5a10a8:	e1a00004 	mov	r0, r4
  5a10ac:	eb13fb80 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a10b0:	e28d9e47 	add	r9, sp, #1136	; 0x470
  5a10b4:	e3a01000 	mov	r1, #0	; 0x0
  5a10b8:	e1a0b000 	mov	fp, r0
  5a10bc:	e1a00009 	mov	r0, r9
  5a10c0:	eb13f312 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a10c4:	e1a0000b 	mov	r0, fp
  5a10c8:	e1a01009 	mov	r1, r9
  5a10cc:	eb13f70d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a10d0:	e1a00009 	mov	r0, r9
  5a10d4:	eb13f65a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a10d8:	e158000a 	cmp	r8, sl
  5a10dc:	0a000452 	beq	5a222c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1890>
  5a10e0:	e59aa000 	ldr	sl, [sl]
  5a10e4:	e158000a 	cmp	r8, sl
  5a10e8:	0a00044f 	beq	5a222c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1890>
  5a10ec:	e59a3008 	ldr	r3, [sl, #8]
  5a10f0:	e3530000 	cmp	r3, #0	; 0x0
  5a10f4:	0a00000c 	beq	5a112c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x790>
  5a10f8:	e5931004 	ldr	r1, [r3, #4]
  5a10fc:	e1a00004 	mov	r0, r4
  5a1100:	eb13fb6b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1104:	e28d9e46 	add	r9, sp, #1120	; 0x460
  5a1108:	e3a01000 	mov	r1, #0	; 0x0
  5a110c:	e1a0b000 	mov	fp, r0
  5a1110:	e1a00009 	mov	r0, r9
  5a1114:	eb13f2fd 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1118:	e1a0000b 	mov	r0, fp
  5a111c:	e1a01009 	mov	r1, r9
  5a1120:	eb13f6f8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1124:	e1a00009 	mov	r0, r9
  5a1128:	eb13f645 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a112c:	e158000a 	cmp	r8, sl
  5a1130:	0a00043b 	beq	5a2224 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1888>
  5a1134:	e59aa000 	ldr	sl, [sl]
  5a1138:	e158000a 	cmp	r8, sl
  5a113c:	0a000438 	beq	5a2224 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1888>
  5a1140:	e59a3008 	ldr	r3, [sl, #8]
  5a1144:	e3530000 	cmp	r3, #0	; 0x0
  5a1148:	0a00000c 	beq	5a1180 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x7e4>
  5a114c:	e5931004 	ldr	r1, [r3, #4]
  5a1150:	e1a00004 	mov	r0, r4
  5a1154:	eb13fb56 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1158:	e28d9e45 	add	r9, sp, #1104	; 0x450
  5a115c:	e3a01000 	mov	r1, #0	; 0x0
  5a1160:	e1a0b000 	mov	fp, r0
  5a1164:	e1a00009 	mov	r0, r9
  5a1168:	eb13f2e8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a116c:	e1a0000b 	mov	r0, fp
  5a1170:	e1a01009 	mov	r1, r9
  5a1174:	eb13f6e3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1178:	e1a00009 	mov	r0, r9
  5a117c:	eb13f630 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1180:	e158000a 	cmp	r8, sl
  5a1184:	0a00040c 	beq	5a21bc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1820>
  5a1188:	e59aa000 	ldr	sl, [sl]
  5a118c:	e158000a 	cmp	r8, sl
  5a1190:	0a000409 	beq	5a21bc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1820>
  5a1194:	e59a3008 	ldr	r3, [sl, #8]
  5a1198:	e3530000 	cmp	r3, #0	; 0x0
  5a119c:	0a00000c 	beq	5a11d4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x838>
  5a11a0:	e5931004 	ldr	r1, [r3, #4]
  5a11a4:	e1a00004 	mov	r0, r4
  5a11a8:	eb13fb41 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a11ac:	e28d9d11 	add	r9, sp, #1088	; 0x440
  5a11b0:	e3a01000 	mov	r1, #0	; 0x0
  5a11b4:	e1a0b000 	mov	fp, r0
  5a11b8:	e1a00009 	mov	r0, r9
  5a11bc:	eb13f2d3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a11c0:	e1a0000b 	mov	r0, fp
  5a11c4:	e1a01009 	mov	r1, r9
  5a11c8:	eb13f6ce 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a11cc:	e1a00009 	mov	r0, r9
  5a11d0:	eb13f61b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a11d4:	e158000a 	cmp	r8, sl
  5a11d8:	0a0003f5 	beq	5a21b4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1818>
  5a11dc:	e59aa000 	ldr	sl, [sl]
  5a11e0:	e158000a 	cmp	r8, sl
  5a11e4:	0a0003f2 	beq	5a21b4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1818>
  5a11e8:	e59a3008 	ldr	r3, [sl, #8]
  5a11ec:	e3530000 	cmp	r3, #0	; 0x0
  5a11f0:	0a00000c 	beq	5a1228 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x88c>
  5a11f4:	e5931004 	ldr	r1, [r3, #4]
  5a11f8:	e1a00004 	mov	r0, r4
  5a11fc:	eb13fb2c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1200:	e28d9e43 	add	r9, sp, #1072	; 0x430
  5a1204:	e3a01000 	mov	r1, #0	; 0x0
  5a1208:	e1a0b000 	mov	fp, r0
  5a120c:	e1a00009 	mov	r0, r9
  5a1210:	eb13f2be 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1214:	e1a0000b 	mov	r0, fp
  5a1218:	e1a01009 	mov	r1, r9
  5a121c:	eb13f6b9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1220:	e1a00009 	mov	r0, r9
  5a1224:	eb13f606 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1228:	e158000a 	cmp	r8, sl
  5a122c:	0a000012 	beq	5a127c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x8e0>
  5a1230:	e59a3000 	ldr	r3, [sl]
  5a1234:	e1580003 	cmp	r8, r3
  5a1238:	0a00000f 	beq	5a127c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x8e0>
  5a123c:	e5933008 	ldr	r3, [r3, #8]
  5a1240:	e3530000 	cmp	r3, #0	; 0x0
  5a1244:	0a00000c 	beq	5a127c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x8e0>
  5a1248:	e5931004 	ldr	r1, [r3, #4]
  5a124c:	e1a00004 	mov	r0, r4
  5a1250:	eb13fb17 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1254:	e28d8e42 	add	r8, sp, #1056	; 0x420
  5a1258:	e3a01000 	mov	r1, #0	; 0x0
  5a125c:	e1a0a000 	mov	sl, r0
  5a1260:	e1a00008 	mov	r0, r8
  5a1264:	eb13f2a9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1268:	e1a0000a 	mov	r0, sl
  5a126c:	e1a01008 	mov	r1, r8
  5a1270:	eb13f6a4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1274:	e1a00008 	mov	r0, r8
  5a1278:	eb13f5f1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a127c:	e51f189c 	ldr	r1, [pc, #-2204]	; 5a09e8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x4c>
  5a1280:	e1a00007 	mov	r0, r7
  5a1284:	e3a08000 	mov	r8, #0	; 0x0
  5a1288:	e08f1001 	add	r1, pc, r1
  5a128c:	eb13fb08 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1290:	e1a01004 	mov	r1, r4
  5a1294:	eb13f69b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1298:	e59d200c 	ldr	r2, [sp, #12]
  5a129c:	e1a01007 	mov	r1, r7
  5a12a0:	e2820008 	add	r0, r2, #8	; 0x8
  5a12a4:	eb1415ee 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5a12a8:	e3a0000c 	mov	r0, #12	; 0xc
  5a12ac:	ebf7acea 	bl	38c65c <_Znwj>
  5a12b0:	e51f28cc 	ldr	r2, [pc, #-2252]	; 5a09ec <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x50>
  5a12b4:	e51f18cc 	ldr	r1, [pc, #-2252]	; 5a09f0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x54>
  5a12b8:	e7952002 	ldr	r2, [r5, r2]
  5a12bc:	e08f1001 	add	r1, pc, r1
  5a12c0:	e282200c 	add	r2, r2, #12	; 0xc
  5a12c4:	e1a03000 	mov	r3, r0
  5a12c8:	e59d0008 	ldr	r0, [sp, #8]
  5a12cc:	e5838000 	str	r8, [r3]
  5a12d0:	e5838004 	str	r8, [r3, #4]
  5a12d4:	e5832008 	str	r2, [r3, #8]
  5a12d8:	e58d35e4 	str	r3, [sp, #1508]
  5a12dc:	eb133613 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  5a12e0:	e51f18f4 	ldr	r1, [pc, #-2292]	; 5a09f4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x58>
  5a12e4:	e08f1001 	add	r1, pc, r1
  5a12e8:	e590a004 	ldr	sl, [r0, #4]
  5a12ec:	e1a0000a 	mov	r0, sl
  5a12f0:	ebf73dd0 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5a12f4:	e1500008 	cmp	r0, r8
  5a12f8:	0a00039b 	beq	5a216c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17d0>
  5a12fc:	e51f190c 	ldr	r1, [pc, #-2316]	; 5a09f8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x5c>
  5a1300:	e1a0000a 	mov	r0, sl
  5a1304:	e08f1001 	add	r1, pc, r1
  5a1308:	ebf73dca 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5a130c:	e1500008 	cmp	r0, r8
  5a1310:	0a000395 	beq	5a216c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17d0>
  5a1314:	e59d35e4 	ldr	r3, [sp, #1508]
  5a1318:	e5838004 	str	r8, [r3, #4]
  5a131c:	e59d35e4 	ldr	r3, [sp, #1508]
  5a1320:	e59d25e0 	ldr	r2, [sp, #1504]
  5a1324:	e5832000 	str	r2, [r3]
  5a1328:	e59d35e4 	ldr	r3, [sp, #1508]
  5a132c:	e5933004 	ldr	r3, [r3, #4]
  5a1330:	e3530002 	cmp	r3, #2	; 0x2
  5a1334:	0a0003de 	beq	5a22b4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1918>
  5a1338:	e5d63120 	ldrb	r3, [r6, #288]
  5a133c:	e3530000 	cmp	r3, #0	; 0x0
  5a1340:	0a000071 	beq	5a150c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xb70>
  5a1344:	e28d8e5a 	add	r8, sp, #1440	; 0x5a0
  5a1348:	e3a01000 	mov	r1, #0	; 0x0
  5a134c:	e1a00008 	mov	r0, r8
  5a1350:	e28dbb01 	add	fp, sp, #1024	; 0x400
  5a1354:	eb13f239 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a1358:	e51f1964 	ldr	r1, [pc, #-2404]	; 5a09fc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x60>
  5a135c:	e1a00008 	mov	r0, r8
  5a1360:	e28d9e3f 	add	r9, sp, #1008	; 0x3f0
  5a1364:	e08f1001 	add	r1, pc, r1
  5a1368:	e28dae3e 	add	sl, sp, #992	; 0x3e0
  5a136c:	eb13fad0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1370:	e28d3e3d 	add	r3, sp, #976	; 0x3d0
  5a1374:	e58d3004 	str	r3, [sp, #4]
  5a1378:	e28d3d0f 	add	r3, sp, #960	; 0x3c0
  5a137c:	e58d3008 	str	r3, [sp, #8]
  5a1380:	e28d3e3b 	add	r3, sp, #944	; 0x3b0
  5a1384:	e58d3010 	str	r3, [sp, #16]
  5a1388:	e59d35e4 	ldr	r3, [sp, #1508]
  5a138c:	e5931004 	ldr	r1, [r3, #4]
  5a1390:	e1a02000 	mov	r2, r0
  5a1394:	e1a0000b 	mov	r0, fp
  5a1398:	e58d2000 	str	r2, [sp]
  5a139c:	eb13f25b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a13a0:	e59d2000 	ldr	r2, [sp]
  5a13a4:	e1a0100b 	mov	r1, fp
  5a13a8:	e1a00002 	mov	r0, r2
  5a13ac:	eb13f655 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a13b0:	e1a0000b 	mov	r0, fp
  5a13b4:	eb13f5a2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a13b8:	e51f19c0 	ldr	r1, [pc, #-2496]	; 5a0a00 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x64>
  5a13bc:	e1a00008 	mov	r0, r8
  5a13c0:	e08f1001 	add	r1, pc, r1
  5a13c4:	eb13faba 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a13c8:	e1a01007 	mov	r1, r7
  5a13cc:	eb13f64d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a13d0:	e51f19d4 	ldr	r1, [pc, #-2516]	; 5a0a04 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x68>
  5a13d4:	e1a00008 	mov	r0, r8
  5a13d8:	e08f1001 	add	r1, pc, r1
  5a13dc:	eb13fab4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a13e0:	e51f39e0 	ldr	r3, [pc, #-2528]	; 5a0a08 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x6c>
  5a13e4:	e7953003 	ldr	r3, [r5, r3]
  5a13e8:	e5931000 	ldr	r1, [r3]
  5a13ec:	e1a0b000 	mov	fp, r0
  5a13f0:	e1a00009 	mov	r0, r9
  5a13f4:	eb13f245 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a13f8:	e1a01009 	mov	r1, r9
  5a13fc:	e1a0000b 	mov	r0, fp
  5a1400:	eb13f640 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1404:	e1a00009 	mov	r0, r9
  5a1408:	eb13f58d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a140c:	e51f1a08 	ldr	r1, [pc, #-2568]	; 5a0a0c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x70>
  5a1410:	e1a00008 	mov	r0, r8
  5a1414:	e08f1001 	add	r1, pc, r1
  5a1418:	eb13faa5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a141c:	e596108c 	ldr	r1, [r6, #140]
  5a1420:	e1a09000 	mov	r9, r0
  5a1424:	e1a0000a 	mov	r0, sl
  5a1428:	eb13f238 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a142c:	e1a0100a 	mov	r1, sl
  5a1430:	e1a00009 	mov	r0, r9
  5a1434:	eb13f633 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1438:	e1a0000a 	mov	r0, sl
  5a143c:	eb13f580 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1440:	e51f1a38 	ldr	r1, [pc, #-2616]	; 5a0a10 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x74>
  5a1444:	e1a00008 	mov	r0, r8
  5a1448:	e08f1001 	add	r1, pc, r1
  5a144c:	eb13fa98 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1450:	e1a0a000 	mov	sl, r0
  5a1454:	e2860008 	add	r0, r6, #8	; 0x8
  5a1458:	ebf9902d 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5a145c:	e1a01000 	mov	r1, r0
  5a1460:	e59d0004 	ldr	r0, [sp, #4]
  5a1464:	eb13f229 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1468:	e59d1004 	ldr	r1, [sp, #4]
  5a146c:	e1a0000a 	mov	r0, sl
  5a1470:	eb13f624 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1474:	e59d0004 	ldr	r0, [sp, #4]
  5a1478:	eb13f571 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a147c:	e51f1a70 	ldr	r1, [pc, #-2672]	; 5a0a14 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x78>
  5a1480:	e1a00008 	mov	r0, r8
  5a1484:	e08f1001 	add	r1, pc, r1
  5a1488:	eb13fa89 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a148c:	e1a0a000 	mov	sl, r0
  5a1490:	e2860014 	add	r0, r6, #20	; 0x14
  5a1494:	ebf9901e 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5a1498:	e1a01000 	mov	r1, r0
  5a149c:	e59d0008 	ldr	r0, [sp, #8]
  5a14a0:	eb13f21a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a14a4:	e59d1008 	ldr	r1, [sp, #8]
  5a14a8:	e1a0000a 	mov	r0, sl
  5a14ac:	eb13f615 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a14b0:	e59d0008 	ldr	r0, [sp, #8]
  5a14b4:	eb13f562 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a14b8:	e51f1aa8 	ldr	r1, [pc, #-2728]	; 5a0a18 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x7c>
  5a14bc:	e1a00008 	mov	r0, r8
  5a14c0:	e08f1001 	add	r1, pc, r1
  5a14c4:	eb13fa7a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a14c8:	e1a0a000 	mov	sl, r0
  5a14cc:	e2860020 	add	r0, r6, #32	; 0x20
  5a14d0:	ebf99014 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  5a14d4:	e1a01000 	mov	r1, r0
  5a14d8:	e59d0010 	ldr	r0, [sp, #16]
  5a14dc:	eb13f20b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a14e0:	e59d1010 	ldr	r1, [sp, #16]
  5a14e4:	e1a0000a 	mov	r0, sl
  5a14e8:	eb13f606 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a14ec:	e59d0010 	ldr	r0, [sp, #16]
  5a14f0:	eb13f553 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a14f4:	e1a00006 	mov	r0, r6
  5a14f8:	e1a01008 	mov	r1, r8
  5a14fc:	e3a02001 	mov	r2, #1	; 0x1
  5a1500:	eb1a3ddd 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  5a1504:	e1a00008 	mov	r0, r8
  5a1508:	eb13f54d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a150c:	e59d200c 	ldr	r2, [sp, #12]
  5a1510:	e28d0e5e 	add	r0, sp, #1504	; 0x5e0
  5a1514:	e2800008 	add	r0, r0, #8	; 0x8
  5a1518:	e59da5e4 	ldr	sl, [sp, #1508]
  5a151c:	e282100c 	add	r1, r2, #12	; 0xc
  5a1520:	e2868048 	add	r8, r6, #72	; 0x48
  5a1524:	eb1b26fb 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5a1528:	e59d95e8 	ldr	r9, [sp, #1512]
  5a152c:	e28aa008 	add	sl, sl, #8	; 0x8
  5a1530:	e1a00009 	mov	r0, r9
  5a1534:	ebf73c0a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a1538:	e1a01009 	mov	r1, r9
  5a153c:	e1a02000 	mov	r2, r0
  5a1540:	e1a0000a 	mov	r0, sl
  5a1544:	eb1b3a0f 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5a1548:	e59d05e8 	ldr	r0, [sp, #1512]
  5a154c:	e28d1e5f 	add	r1, sp, #1520	; 0x5f0
  5a1550:	e2811008 	add	r1, r1, #8	; 0x8
  5a1554:	e240000c 	sub	r0, r0, #12	; 0xc
  5a1558:	eb1b3286 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5a155c:	e1a00008 	mov	r0, r8
  5a1560:	eb0d5509 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  5a1564:	e5962040 	ldr	r2, [r6, #64]
  5a1568:	e5963038 	ldr	r3, [r6, #56]
  5a156c:	e2422004 	sub	r2, r2, #4	; 0x4
  5a1570:	e1530002 	cmp	r3, r2
  5a1574:	0a0003a7 	beq	5a2418 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a7c>
  5a1578:	e3530000 	cmp	r3, #0	; 0x0
  5a157c:	159d25e4 	ldrne	r2, [sp, #1508]
  5a1580:	15832000 	strne	r2, [r3]
  5a1584:	15963038 	ldrne	r3, [r6, #56]
  5a1588:	e2833004 	add	r3, r3, #4	; 0x4
  5a158c:	e5863038 	str	r3, [r6, #56]
  5a1590:	e1a00008 	mov	r0, r8
  5a1594:	eb0d5500 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  5a1598:	e1a00004 	mov	r0, r4
  5a159c:	eb13f528 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a15a0:	e1a00007 	mov	r0, r7
  5a15a4:	eb13f526 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a15a8:	e59d000c 	ldr	r0, [sp, #12]
  5a15ac:	eb1b20ab 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5a15b0:	e28d3030 	add	r3, sp, #48	; 0x30
  5a15b4:	e58d3004 	str	r3, [sp, #4]
  5a15b8:	eb1a3d98 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a15bc:	e59d2014 	ldr	r2, [sp, #20]
  5a15c0:	e7953002 	ldr	r3, [r5, r2]
  5a15c4:	e59d2004 	ldr	r2, [sp, #4]
  5a15c8:	e5933000 	ldr	r3, [r3]
  5a15cc:	e242200c 	sub	r2, r2, #12	; 0xc
  5a15d0:	e58d2010 	str	r2, [sp, #16]
  5a15d4:	e58d301c 	str	r3, [sp, #28]
  5a15d8:	e1a06000 	mov	r6, r0
  5a15dc:	e1a00002 	mov	r0, r2
  5a15e0:	e30521ed 	movw	r2, #20973	; 0x51ed
  5a15e4:	e58d25e4 	str	r2, [sp, #1508]
  5a15e8:	eb005839 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5a15ec:	e596305c 	ldr	r3, [r6, #92]
  5a15f0:	e286c058 	add	ip, r6, #88	; 0x58
  5a15f4:	e3530000 	cmp	r3, #0	; 0x0
  5a15f8:	e1a0000c 	mov	r0, ip
  5a15fc:	0a000007 	beq	5a1620 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xc84>
  5a1600:	e59d15e4 	ldr	r1, [sp, #1508]
  5a1604:	e5932010 	ldr	r2, [r3, #16]
  5a1608:	e1520001 	cmp	r2, r1
  5a160c:	a1a00003 	movge	r0, r3
  5a1610:	b593300c 	ldrlt	r3, [r3, #12]
  5a1614:	a5933008 	ldrge	r3, [r3, #8]
  5a1618:	e3530000 	cmp	r3, #0	; 0x0
  5a161c:	1afffff8 	bne	5a1604 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xc68>
  5a1620:	e15c0000 	cmp	ip, r0
  5a1624:	0a000003 	beq	5a1638 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xc9c>
  5a1628:	e5903010 	ldr	r3, [r0, #16]
  5a162c:	e59d25e4 	ldr	r2, [sp, #1508]
  5a1630:	e1520003 	cmp	r2, r3
  5a1634:	aa000000 	bge	5a163c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xca0>
  5a1638:	e1a0000c 	mov	r0, ip
  5a163c:	e15c0000 	cmp	ip, r0
  5a1640:	0a000315 	beq	5a229c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1900>
  5a1644:	e28d1e5e 	add	r1, sp, #1504	; 0x5e0
  5a1648:	e2860054 	add	r0, r6, #84	; 0x54
  5a164c:	e2811004 	add	r1, r1, #4	; 0x4
  5a1650:	e28d7e3a 	add	r7, sp, #928	; 0x3a0
  5a1654:	ebf98f43 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  5a1658:	e28d3e35 	add	r3, sp, #848	; 0x350
  5a165c:	e58d3008 	str	r3, [sp, #8]
  5a1660:	e3a01007 	mov	r1, #7	; 0x7
  5a1664:	e28dbd0e 	add	fp, sp, #896	; 0x380
  5a1668:	e28d9e37 	add	r9, sp, #880	; 0x370
  5a166c:	e28dae36 	add	sl, sp, #864	; 0x360
  5a1670:	e28d4e39 	add	r4, sp, #912	; 0x390
  5a1674:	e5900000 	ldr	r0, [r0]
  5a1678:	e58d0018 	str	r0, [sp, #24]
  5a167c:	e1a00007 	mov	r0, r7
  5a1680:	eb13f16e 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a1684:	e51f1c70 	ldr	r1, [pc, #-3184]	; 5a0a1c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x80>
  5a1688:	e1a00007 	mov	r0, r7
  5a168c:	e59d8018 	ldr	r8, [sp, #24]
  5a1690:	e08f1001 	add	r1, pc, r1
  5a1694:	eb13fa06 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1698:	e59d15e4 	ldr	r1, [sp, #1508]
  5a169c:	e1a03000 	mov	r3, r0
  5a16a0:	e1a0000b 	mov	r0, fp
  5a16a4:	e58d3000 	str	r3, [sp]
  5a16a8:	eb13f198 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a16ac:	e59d3000 	ldr	r3, [sp]
  5a16b0:	e1a0100b 	mov	r1, fp
  5a16b4:	e1a00003 	mov	r0, r3
  5a16b8:	eb13f592 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a16bc:	e1a0000b 	mov	r0, fp
  5a16c0:	eb13f4df 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a16c4:	e51f1cac 	ldr	r1, [pc, #-3244]	; 5a0a20 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x84>
  5a16c8:	e1a00007 	mov	r0, r7
  5a16cc:	e08f1001 	add	r1, pc, r1
  5a16d0:	eb13f9f7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a16d4:	e51f1cb8 	ldr	r1, [pc, #-3256]	; 5a0a24 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x88>
  5a16d8:	e08f1001 	add	r1, pc, r1
  5a16dc:	e1a0b000 	mov	fp, r0
  5a16e0:	e1a00009 	mov	r0, r9
  5a16e4:	eb13f1dd 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5a16e8:	e1a01009 	mov	r1, r9
  5a16ec:	e1a0000b 	mov	r0, fp
  5a16f0:	eb13f584 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a16f4:	e1a00009 	mov	r0, r9
  5a16f8:	eb13f4d1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a16fc:	e51f1cdc 	ldr	r1, [pc, #-3292]	; 5a0a28 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x8c>
  5a1700:	e1a00007 	mov	r0, r7
  5a1704:	e08f1001 	add	r1, pc, r1
  5a1708:	eb13f9e9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a170c:	e51f1ce8 	ldr	r1, [pc, #-3304]	; 5a0a2c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x90>
  5a1710:	e08f1001 	add	r1, pc, r1
  5a1714:	e1a09000 	mov	r9, r0
  5a1718:	e1a0000a 	mov	r0, sl
  5a171c:	eb13f1cf 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5a1720:	e1a0100a 	mov	r1, sl
  5a1724:	e1a00009 	mov	r0, r9
  5a1728:	eb13f576 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a172c:	e1a0000a 	mov	r0, sl
  5a1730:	eb13f4c3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1734:	e3a01007 	mov	r1, #7	; 0x7
  5a1738:	e1a00004 	mov	r0, r4
  5a173c:	eb13f13f 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a1740:	e51f1d18 	ldr	r1, [pc, #-3352]	; 5a0a30 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x94>
  5a1744:	e1a00004 	mov	r0, r4
  5a1748:	e08f1001 	add	r1, pc, r1
  5a174c:	eb13f9d8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1750:	e2861098 	add	r1, r6, #152	; 0x98
  5a1754:	e1a0a000 	mov	sl, r0
  5a1758:	e59d0008 	ldr	r0, [sp, #8]
  5a175c:	eb13f299 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  5a1760:	e1a0000a 	mov	r0, sl
  5a1764:	e59d1008 	ldr	r1, [sp, #8]
  5a1768:	eb13f566 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a176c:	e59d0008 	ldr	r0, [sp, #8]
  5a1770:	eb13f4b3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1774:	e5b8a01c 	ldr	sl, [r8, #28]!
  5a1778:	e15a0008 	cmp	sl, r8
  5a177c:	0a000025 	beq	5a1818 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe7c>
  5a1780:	e59a3008 	ldr	r3, [sl, #8]
  5a1784:	e3530000 	cmp	r3, #0	; 0x0
  5a1788:	0a00000c 	beq	5a17c0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe24>
  5a178c:	e5931004 	ldr	r1, [r3, #4]
  5a1790:	e1a00004 	mov	r0, r4
  5a1794:	eb13f9c6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1798:	e28d9d0d 	add	r9, sp, #832	; 0x340
  5a179c:	e59d101c 	ldr	r1, [sp, #28]
  5a17a0:	e1a0b000 	mov	fp, r0
  5a17a4:	e1a00009 	mov	r0, r9
  5a17a8:	eb13f164 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  5a17ac:	e1a0000b 	mov	r0, fp
  5a17b0:	e1a01009 	mov	r1, r9
  5a17b4:	eb13f553 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a17b8:	e1a00009 	mov	r0, r9
  5a17bc:	eb13f4a0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a17c0:	e15a0008 	cmp	sl, r8
  5a17c4:	0a000013 	beq	5a1818 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe7c>
  5a17c8:	e59aa000 	ldr	sl, [sl]
  5a17cc:	e158000a 	cmp	r8, sl
  5a17d0:	01a0a008 	moveq	sl, r8
  5a17d4:	0a00000f 	beq	5a1818 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe7c>
  5a17d8:	e59a3008 	ldr	r3, [sl, #8]
  5a17dc:	e3530000 	cmp	r3, #0	; 0x0
  5a17e0:	0a00000c 	beq	5a1818 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xe7c>
  5a17e4:	e5931004 	ldr	r1, [r3, #4]
  5a17e8:	e1a00004 	mov	r0, r4
  5a17ec:	eb13f9b0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a17f0:	e28d9e33 	add	r9, sp, #816	; 0x330
  5a17f4:	e3a01000 	mov	r1, #0	; 0x0
  5a17f8:	e1a0b000 	mov	fp, r0
  5a17fc:	e1a00009 	mov	r0, r9
  5a1800:	eb13f142 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1804:	e1a0000b 	mov	r0, fp
  5a1808:	e1a01009 	mov	r1, r9
  5a180c:	eb13f53d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1810:	e1a00009 	mov	r0, r9
  5a1814:	eb13f48a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1818:	e158000a 	cmp	r8, sl
  5a181c:	0a00026e 	beq	5a21dc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1840>
  5a1820:	e59aa000 	ldr	sl, [sl]
  5a1824:	e158000a 	cmp	r8, sl
  5a1828:	0a00026b 	beq	5a21dc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1840>
  5a182c:	e59a3008 	ldr	r3, [sl, #8]
  5a1830:	e3530000 	cmp	r3, #0	; 0x0
  5a1834:	0a00000c 	beq	5a186c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xed0>
  5a1838:	e5931004 	ldr	r1, [r3, #4]
  5a183c:	e1a00004 	mov	r0, r4
  5a1840:	eb13f99b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1844:	e28d9e32 	add	r9, sp, #800	; 0x320
  5a1848:	e3a01000 	mov	r1, #0	; 0x0
  5a184c:	e1a0b000 	mov	fp, r0
  5a1850:	e1a00009 	mov	r0, r9
  5a1854:	eb13f12d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1858:	e1a0000b 	mov	r0, fp
  5a185c:	e1a01009 	mov	r1, r9
  5a1860:	eb13f528 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1864:	e1a00009 	mov	r0, r9
  5a1868:	eb13f475 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a186c:	e158000a 	cmp	r8, sl
  5a1870:	0a000257 	beq	5a21d4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1838>
  5a1874:	e59aa000 	ldr	sl, [sl]
  5a1878:	e158000a 	cmp	r8, sl
  5a187c:	0a000254 	beq	5a21d4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1838>
  5a1880:	e59a3008 	ldr	r3, [sl, #8]
  5a1884:	e3530000 	cmp	r3, #0	; 0x0
  5a1888:	0a00000c 	beq	5a18c0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xf24>
  5a188c:	e5931004 	ldr	r1, [r3, #4]
  5a1890:	e1a00004 	mov	r0, r4
  5a1894:	eb13f986 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1898:	e28d9e31 	add	r9, sp, #784	; 0x310
  5a189c:	e3a01000 	mov	r1, #0	; 0x0
  5a18a0:	e1a0b000 	mov	fp, r0
  5a18a4:	e1a00009 	mov	r0, r9
  5a18a8:	eb13f118 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a18ac:	e1a0000b 	mov	r0, fp
  5a18b0:	e1a01009 	mov	r1, r9
  5a18b4:	eb13f513 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a18b8:	e1a00009 	mov	r0, r9
  5a18bc:	eb13f460 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a18c0:	e158000a 	cmp	r8, sl
  5a18c4:	0a000240 	beq	5a21cc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1830>
  5a18c8:	e59aa000 	ldr	sl, [sl]
  5a18cc:	e158000a 	cmp	r8, sl
  5a18d0:	0a00023d 	beq	5a21cc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1830>
  5a18d4:	e59a3008 	ldr	r3, [sl, #8]
  5a18d8:	e3530000 	cmp	r3, #0	; 0x0
  5a18dc:	0a00000c 	beq	5a1914 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xf78>
  5a18e0:	e5931004 	ldr	r1, [r3, #4]
  5a18e4:	e1a00004 	mov	r0, r4
  5a18e8:	eb13f971 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a18ec:	e28d9c03 	add	r9, sp, #768	; 0x300
  5a18f0:	e3a01000 	mov	r1, #0	; 0x0
  5a18f4:	e1a0b000 	mov	fp, r0
  5a18f8:	e1a00009 	mov	r0, r9
  5a18fc:	eb13f103 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1900:	e1a0000b 	mov	r0, fp
  5a1904:	e1a01009 	mov	r1, r9
  5a1908:	eb13f4fe 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a190c:	e1a00009 	mov	r0, r9
  5a1910:	eb13f44b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1914:	e158000a 	cmp	r8, sl
  5a1918:	0a000229 	beq	5a21c4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1828>
  5a191c:	e59aa000 	ldr	sl, [sl]
  5a1920:	e158000a 	cmp	r8, sl
  5a1924:	0a000226 	beq	5a21c4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1828>
  5a1928:	e59a3008 	ldr	r3, [sl, #8]
  5a192c:	e3530000 	cmp	r3, #0	; 0x0
  5a1930:	0a00000c 	beq	5a1968 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xfcc>
  5a1934:	e5931004 	ldr	r1, [r3, #4]
  5a1938:	e1a00004 	mov	r0, r4
  5a193c:	eb13f95c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1940:	e28d9e2f 	add	r9, sp, #752	; 0x2f0
  5a1944:	e3a01000 	mov	r1, #0	; 0x0
  5a1948:	e1a0b000 	mov	fp, r0
  5a194c:	e1a00009 	mov	r0, r9
  5a1950:	eb13f0ee 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1954:	e1a0000b 	mov	r0, fp
  5a1958:	e1a01009 	mov	r1, r9
  5a195c:	eb13f4e9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1960:	e1a00009 	mov	r0, r9
  5a1964:	eb13f436 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1968:	e158000a 	cmp	r8, sl
  5a196c:	0a00022a 	beq	5a221c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1880>
  5a1970:	e59aa000 	ldr	sl, [sl]
  5a1974:	e158000a 	cmp	r8, sl
  5a1978:	0a000227 	beq	5a221c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1880>
  5a197c:	e59a3008 	ldr	r3, [sl, #8]
  5a1980:	e3530000 	cmp	r3, #0	; 0x0
  5a1984:	0a00000c 	beq	5a19bc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1020>
  5a1988:	e5931004 	ldr	r1, [r3, #4]
  5a198c:	e1a00004 	mov	r0, r4
  5a1990:	eb13f947 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1994:	e28d9e2e 	add	r9, sp, #736	; 0x2e0
  5a1998:	e3a01000 	mov	r1, #0	; 0x0
  5a199c:	e1a0b000 	mov	fp, r0
  5a19a0:	e1a00009 	mov	r0, r9
  5a19a4:	eb13f0d9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a19a8:	e1a0000b 	mov	r0, fp
  5a19ac:	e1a01009 	mov	r1, r9
  5a19b0:	eb13f4d4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a19b4:	e1a00009 	mov	r0, r9
  5a19b8:	eb13f421 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a19bc:	e158000a 	cmp	r8, sl
  5a19c0:	0a000213 	beq	5a2214 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1878>
  5a19c4:	e59aa000 	ldr	sl, [sl]
  5a19c8:	e158000a 	cmp	r8, sl
  5a19cc:	0a000210 	beq	5a2214 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1878>
  5a19d0:	e59a3008 	ldr	r3, [sl, #8]
  5a19d4:	e3530000 	cmp	r3, #0	; 0x0
  5a19d8:	0a00000c 	beq	5a1a10 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1074>
  5a19dc:	e5931004 	ldr	r1, [r3, #4]
  5a19e0:	e1a00004 	mov	r0, r4
  5a19e4:	eb13f932 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a19e8:	e28d9e2d 	add	r9, sp, #720	; 0x2d0
  5a19ec:	e3a01000 	mov	r1, #0	; 0x0
  5a19f0:	e1a0b000 	mov	fp, r0
  5a19f4:	e1a00009 	mov	r0, r9
  5a19f8:	eb13f0c4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a19fc:	e1a0000b 	mov	r0, fp
  5a1a00:	e1a01009 	mov	r1, r9
  5a1a04:	eb13f4bf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1a08:	e1a00009 	mov	r0, r9
  5a1a0c:	eb13f40c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1a10:	e158000a 	cmp	r8, sl
  5a1a14:	0a0001fc 	beq	5a220c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1870>
  5a1a18:	e59aa000 	ldr	sl, [sl]
  5a1a1c:	e158000a 	cmp	r8, sl
  5a1a20:	0a0001f9 	beq	5a220c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1870>
  5a1a24:	e59a3008 	ldr	r3, [sl, #8]
  5a1a28:	e3530000 	cmp	r3, #0	; 0x0
  5a1a2c:	0a00000c 	beq	5a1a64 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x10c8>
  5a1a30:	e5931004 	ldr	r1, [r3, #4]
  5a1a34:	e1a00004 	mov	r0, r4
  5a1a38:	eb13f91d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1a3c:	e28d9d0b 	add	r9, sp, #704	; 0x2c0
  5a1a40:	e3a01000 	mov	r1, #0	; 0x0
  5a1a44:	e1a0b000 	mov	fp, r0
  5a1a48:	e1a00009 	mov	r0, r9
  5a1a4c:	eb13f0af 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1a50:	e1a0000b 	mov	r0, fp
  5a1a54:	e1a01009 	mov	r1, r9
  5a1a58:	eb13f4aa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1a5c:	e1a00009 	mov	r0, r9
  5a1a60:	eb13f3f7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1a64:	e158000a 	cmp	r8, sl
  5a1a68:	0a0001e5 	beq	5a2204 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1868>
  5a1a6c:	e59aa000 	ldr	sl, [sl]
  5a1a70:	e158000a 	cmp	r8, sl
  5a1a74:	0a0001e2 	beq	5a2204 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1868>
  5a1a78:	e59a3008 	ldr	r3, [sl, #8]
  5a1a7c:	e3530000 	cmp	r3, #0	; 0x0
  5a1a80:	0a00000c 	beq	5a1ab8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x111c>
  5a1a84:	e5931004 	ldr	r1, [r3, #4]
  5a1a88:	e1a00004 	mov	r0, r4
  5a1a8c:	eb13f908 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1a90:	e28d9e2b 	add	r9, sp, #688	; 0x2b0
  5a1a94:	e3a01000 	mov	r1, #0	; 0x0
  5a1a98:	e1a0b000 	mov	fp, r0
  5a1a9c:	e1a00009 	mov	r0, r9
  5a1aa0:	eb13f09a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1aa4:	e1a0000b 	mov	r0, fp
  5a1aa8:	e1a01009 	mov	r1, r9
  5a1aac:	eb13f495 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1ab0:	e1a00009 	mov	r0, r9
  5a1ab4:	eb13f3e2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1ab8:	e158000a 	cmp	r8, sl
  5a1abc:	0a0001ce 	beq	5a21fc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1860>
  5a1ac0:	e59aa000 	ldr	sl, [sl]
  5a1ac4:	e158000a 	cmp	r8, sl
  5a1ac8:	0a0001cb 	beq	5a21fc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1860>
  5a1acc:	e59a3008 	ldr	r3, [sl, #8]
  5a1ad0:	e3530000 	cmp	r3, #0	; 0x0
  5a1ad4:	0a00000c 	beq	5a1b0c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1170>
  5a1ad8:	e5931004 	ldr	r1, [r3, #4]
  5a1adc:	e1a00004 	mov	r0, r4
  5a1ae0:	eb13f8f3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1ae4:	e28d9e2a 	add	r9, sp, #672	; 0x2a0
  5a1ae8:	e3a01000 	mov	r1, #0	; 0x0
  5a1aec:	e1a0b000 	mov	fp, r0
  5a1af0:	e1a00009 	mov	r0, r9
  5a1af4:	eb13f085 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1af8:	e1a0000b 	mov	r0, fp
  5a1afc:	e1a01009 	mov	r1, r9
  5a1b00:	eb13f480 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1b04:	e1a00009 	mov	r0, r9
  5a1b08:	eb13f3cd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1b0c:	e158000a 	cmp	r8, sl
  5a1b10:	0a0001b7 	beq	5a21f4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1858>
  5a1b14:	e59aa000 	ldr	sl, [sl]
  5a1b18:	e158000a 	cmp	r8, sl
  5a1b1c:	0a0001b4 	beq	5a21f4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1858>
  5a1b20:	e59a3008 	ldr	r3, [sl, #8]
  5a1b24:	e3530000 	cmp	r3, #0	; 0x0
  5a1b28:	0a00000c 	beq	5a1b60 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x11c4>
  5a1b2c:	e5931004 	ldr	r1, [r3, #4]
  5a1b30:	e1a00004 	mov	r0, r4
  5a1b34:	eb13f8de 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1b38:	e28d9e29 	add	r9, sp, #656	; 0x290
  5a1b3c:	e3a01000 	mov	r1, #0	; 0x0
  5a1b40:	e1a0b000 	mov	fp, r0
  5a1b44:	e1a00009 	mov	r0, r9
  5a1b48:	eb13f070 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1b4c:	e1a0000b 	mov	r0, fp
  5a1b50:	e1a01009 	mov	r1, r9
  5a1b54:	eb13f46b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1b58:	e1a00009 	mov	r0, r9
  5a1b5c:	eb13f3b8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1b60:	e158000a 	cmp	r8, sl
  5a1b64:	0a0001a0 	beq	5a21ec <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1850>
  5a1b68:	e59aa000 	ldr	sl, [sl]
  5a1b6c:	e158000a 	cmp	r8, sl
  5a1b70:	0a00019d 	beq	5a21ec <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1850>
  5a1b74:	e59a3008 	ldr	r3, [sl, #8]
  5a1b78:	e3530000 	cmp	r3, #0	; 0x0
  5a1b7c:	0a00000c 	beq	5a1bb4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1218>
  5a1b80:	e5931004 	ldr	r1, [r3, #4]
  5a1b84:	e1a00004 	mov	r0, r4
  5a1b88:	eb13f8c9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1b8c:	e28d9d0a 	add	r9, sp, #640	; 0x280
  5a1b90:	e3a01000 	mov	r1, #0	; 0x0
  5a1b94:	e1a0b000 	mov	fp, r0
  5a1b98:	e1a00009 	mov	r0, r9
  5a1b9c:	eb13f05b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1ba0:	e1a0000b 	mov	r0, fp
  5a1ba4:	e1a01009 	mov	r1, r9
  5a1ba8:	eb13f456 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1bac:	e1a00009 	mov	r0, r9
  5a1bb0:	eb13f3a3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1bb4:	e158000a 	cmp	r8, sl
  5a1bb8:	0a000189 	beq	5a21e4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1848>
  5a1bbc:	e59aa000 	ldr	sl, [sl]
  5a1bc0:	e158000a 	cmp	r8, sl
  5a1bc4:	0a000186 	beq	5a21e4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1848>
  5a1bc8:	e59a3008 	ldr	r3, [sl, #8]
  5a1bcc:	e3530000 	cmp	r3, #0	; 0x0
  5a1bd0:	0a00000c 	beq	5a1c08 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x126c>
  5a1bd4:	e5931004 	ldr	r1, [r3, #4]
  5a1bd8:	e1a00004 	mov	r0, r4
  5a1bdc:	eb13f8b4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1be0:	e28d9e27 	add	r9, sp, #624	; 0x270
  5a1be4:	e3a01000 	mov	r1, #0	; 0x0
  5a1be8:	e1a0b000 	mov	fp, r0
  5a1bec:	e1a00009 	mov	r0, r9
  5a1bf0:	eb13f046 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1bf4:	e1a0000b 	mov	r0, fp
  5a1bf8:	e1a01009 	mov	r1, r9
  5a1bfc:	eb13f441 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1c00:	e1a00009 	mov	r0, r9
  5a1c04:	eb13f38e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1c08:	e158000a 	cmp	r8, sl
  5a1c0c:	0a000164 	beq	5a21a4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1808>
  5a1c10:	e59aa000 	ldr	sl, [sl]
  5a1c14:	e158000a 	cmp	r8, sl
  5a1c18:	0a000161 	beq	5a21a4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1808>
  5a1c1c:	e59a3008 	ldr	r3, [sl, #8]
  5a1c20:	e3530000 	cmp	r3, #0	; 0x0
  5a1c24:	0a00000c 	beq	5a1c5c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x12c0>
  5a1c28:	e5931004 	ldr	r1, [r3, #4]
  5a1c2c:	e1a00004 	mov	r0, r4
  5a1c30:	eb13f89f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1c34:	e28d9e26 	add	r9, sp, #608	; 0x260
  5a1c38:	e3a01000 	mov	r1, #0	; 0x0
  5a1c3c:	e1a0b000 	mov	fp, r0
  5a1c40:	e1a00009 	mov	r0, r9
  5a1c44:	eb13f031 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1c48:	e1a0000b 	mov	r0, fp
  5a1c4c:	e1a01009 	mov	r1, r9
  5a1c50:	eb13f42c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1c54:	e1a00009 	mov	r0, r9
  5a1c58:	eb13f379 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1c5c:	e158000a 	cmp	r8, sl
  5a1c60:	0a00014d 	beq	5a219c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1800>
  5a1c64:	e59aa000 	ldr	sl, [sl]
  5a1c68:	e158000a 	cmp	r8, sl
  5a1c6c:	0a00014a 	beq	5a219c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1800>
  5a1c70:	e59a3008 	ldr	r3, [sl, #8]
  5a1c74:	e3530000 	cmp	r3, #0	; 0x0
  5a1c78:	0a00000c 	beq	5a1cb0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1314>
  5a1c7c:	e5931004 	ldr	r1, [r3, #4]
  5a1c80:	e1a00004 	mov	r0, r4
  5a1c84:	eb13f88a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1c88:	e28d9e25 	add	r9, sp, #592	; 0x250
  5a1c8c:	e3a01000 	mov	r1, #0	; 0x0
  5a1c90:	e1a0b000 	mov	fp, r0
  5a1c94:	e1a00009 	mov	r0, r9
  5a1c98:	eb13f01c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1c9c:	e1a0000b 	mov	r0, fp
  5a1ca0:	e1a01009 	mov	r1, r9
  5a1ca4:	eb13f417 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1ca8:	e1a00009 	mov	r0, r9
  5a1cac:	eb13f364 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1cb0:	e158000a 	cmp	r8, sl
  5a1cb4:	0a000136 	beq	5a2194 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17f8>
  5a1cb8:	e59aa000 	ldr	sl, [sl]
  5a1cbc:	e158000a 	cmp	r8, sl
  5a1cc0:	0a000133 	beq	5a2194 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17f8>
  5a1cc4:	e59a3008 	ldr	r3, [sl, #8]
  5a1cc8:	e3530000 	cmp	r3, #0	; 0x0
  5a1ccc:	0a00000c 	beq	5a1d04 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1368>
  5a1cd0:	e5931004 	ldr	r1, [r3, #4]
  5a1cd4:	e1a00004 	mov	r0, r4
  5a1cd8:	eb13f875 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1cdc:	e28d9d09 	add	r9, sp, #576	; 0x240
  5a1ce0:	e3a01000 	mov	r1, #0	; 0x0
  5a1ce4:	e1a0b000 	mov	fp, r0
  5a1ce8:	e1a00009 	mov	r0, r9
  5a1cec:	eb13f007 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1cf0:	e1a0000b 	mov	r0, fp
  5a1cf4:	e1a01009 	mov	r1, r9
  5a1cf8:	eb13f402 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1cfc:	e1a00009 	mov	r0, r9
  5a1d00:	eb13f34f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1d04:	e158000a 	cmp	r8, sl
  5a1d08:	0a00011f 	beq	5a218c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17f0>
  5a1d0c:	e59aa000 	ldr	sl, [sl]
  5a1d10:	e158000a 	cmp	r8, sl
  5a1d14:	0a00011c 	beq	5a218c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17f0>
  5a1d18:	e59a3008 	ldr	r3, [sl, #8]
  5a1d1c:	e3530000 	cmp	r3, #0	; 0x0
  5a1d20:	0a00000c 	beq	5a1d58 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x13bc>
  5a1d24:	e5931004 	ldr	r1, [r3, #4]
  5a1d28:	e1a00004 	mov	r0, r4
  5a1d2c:	eb13f860 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1d30:	e28d9e23 	add	r9, sp, #560	; 0x230
  5a1d34:	e3a01000 	mov	r1, #0	; 0x0
  5a1d38:	e1a0b000 	mov	fp, r0
  5a1d3c:	e1a00009 	mov	r0, r9
  5a1d40:	eb13eff2 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1d44:	e1a0000b 	mov	r0, fp
  5a1d48:	e1a01009 	mov	r1, r9
  5a1d4c:	eb13f3ed 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1d50:	e1a00009 	mov	r0, r9
  5a1d54:	eb13f33a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1d58:	e158000a 	cmp	r8, sl
  5a1d5c:	0a000112 	beq	5a21ac <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1810>
  5a1d60:	e59aa000 	ldr	sl, [sl]
  5a1d64:	e158000a 	cmp	r8, sl
  5a1d68:	0a00010f 	beq	5a21ac <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1810>
  5a1d6c:	e59a3008 	ldr	r3, [sl, #8]
  5a1d70:	e3530000 	cmp	r3, #0	; 0x0
  5a1d74:	0a00000c 	beq	5a1dac <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1410>
  5a1d78:	e5931004 	ldr	r1, [r3, #4]
  5a1d7c:	e1a00004 	mov	r0, r4
  5a1d80:	eb13f84b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1d84:	e28d9e22 	add	r9, sp, #544	; 0x220
  5a1d88:	e3a01000 	mov	r1, #0	; 0x0
  5a1d8c:	e1a0b000 	mov	fp, r0
  5a1d90:	e1a00009 	mov	r0, r9
  5a1d94:	eb13efdd 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1d98:	e1a0000b 	mov	r0, fp
  5a1d9c:	e1a01009 	mov	r1, r9
  5a1da0:	eb13f3d8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1da4:	e1a00009 	mov	r0, r9
  5a1da8:	eb13f325 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1dac:	e158000a 	cmp	r8, sl
  5a1db0:	0a000012 	beq	5a1e00 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1464>
  5a1db4:	e59a3000 	ldr	r3, [sl]
  5a1db8:	e1580003 	cmp	r8, r3
  5a1dbc:	0a00000f 	beq	5a1e00 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1464>
  5a1dc0:	e5933008 	ldr	r3, [r3, #8]
  5a1dc4:	e3530000 	cmp	r3, #0	; 0x0
  5a1dc8:	0a00000c 	beq	5a1e00 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1464>
  5a1dcc:	e5931004 	ldr	r1, [r3, #4]
  5a1dd0:	e1a00004 	mov	r0, r4
  5a1dd4:	eb13f836 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1dd8:	e28d8e21 	add	r8, sp, #528	; 0x210
  5a1ddc:	e3a01000 	mov	r1, #0	; 0x0
  5a1de0:	e1a0a000 	mov	sl, r0
  5a1de4:	e1a00008 	mov	r0, r8
  5a1de8:	eb13efc8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1dec:	e1a0000a 	mov	r0, sl
  5a1df0:	e1a01008 	mov	r1, r8
  5a1df4:	eb13f3c3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1df8:	e1a00008 	mov	r0, r8
  5a1dfc:	eb13f310 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1e00:	e59f1624 	ldr	r1, [pc, #1572]	; 5a242c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a90>
  5a1e04:	e1a00007 	mov	r0, r7
  5a1e08:	e3a08000 	mov	r8, #0	; 0x0
  5a1e0c:	e08f1001 	add	r1, pc, r1
  5a1e10:	eb13f827 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1e14:	e1a01004 	mov	r1, r4
  5a1e18:	eb13f3ba 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1e1c:	e59d2004 	ldr	r2, [sp, #4]
  5a1e20:	e1a01007 	mov	r1, r7
  5a1e24:	e2420004 	sub	r0, r2, #4	; 0x4
  5a1e28:	eb14130d 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5a1e2c:	e3a0000c 	mov	r0, #12	; 0xc
  5a1e30:	ebf7aa09 	bl	38c65c <_Znwj>
  5a1e34:	e59f25f4 	ldr	r2, [pc, #1524]	; 5a2430 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a94>
  5a1e38:	e59f15f4 	ldr	r1, [pc, #1524]	; 5a2434 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a98>
  5a1e3c:	e7952002 	ldr	r2, [r5, r2]
  5a1e40:	e08f1001 	add	r1, pc, r1
  5a1e44:	e282200c 	add	r2, r2, #12	; 0xc
  5a1e48:	e1a03000 	mov	r3, r0
  5a1e4c:	e59d0018 	ldr	r0, [sp, #24]
  5a1e50:	e5838000 	str	r8, [r3]
  5a1e54:	e5838004 	str	r8, [r3, #4]
  5a1e58:	e5832008 	str	r2, [r3, #8]
  5a1e5c:	e58d35e0 	str	r3, [sp, #1504]
  5a1e60:	eb133332 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  5a1e64:	e59f15cc 	ldr	r1, [pc, #1484]	; 5a2438 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a9c>
  5a1e68:	e08f1001 	add	r1, pc, r1
  5a1e6c:	e590a004 	ldr	sl, [r0, #4]
  5a1e70:	e1a0000a 	mov	r0, sl
  5a1e74:	ebf73aef 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5a1e78:	e1500008 	cmp	r0, r8
  5a1e7c:	0a0000be 	beq	5a217c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17e0>
  5a1e80:	e59f15b4 	ldr	r1, [pc, #1460]	; 5a243c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1aa0>
  5a1e84:	e1a0000a 	mov	r0, sl
  5a1e88:	e08f1001 	add	r1, pc, r1
  5a1e8c:	ebf73ae9 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5a1e90:	e1500008 	cmp	r0, r8
  5a1e94:	0a0000b8 	beq	5a217c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x17e0>
  5a1e98:	e59d35e0 	ldr	r3, [sp, #1504]
  5a1e9c:	e5838004 	str	r8, [r3, #4]
  5a1ea0:	e59d35e0 	ldr	r3, [sp, #1504]
  5a1ea4:	e59d25e4 	ldr	r2, [sp, #1508]
  5a1ea8:	e5832000 	str	r2, [r3]
  5a1eac:	e59d35e0 	ldr	r3, [sp, #1504]
  5a1eb0:	e5933004 	ldr	r3, [r3, #4]
  5a1eb4:	e3530002 	cmp	r3, #2	; 0x2
  5a1eb8:	0a000128 	beq	5a2360 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x19c4>
  5a1ebc:	e5d63120 	ldrb	r3, [r6, #288]
  5a1ec0:	e3530000 	cmp	r3, #0	; 0x0
  5a1ec4:	0a00006f 	beq	5a2088 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x16ec>
  5a1ec8:	e3a01000 	mov	r1, #0	; 0x0
  5a1ecc:	e59d000c 	ldr	r0, [sp, #12]
  5a1ed0:	eb13ef5a 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5a1ed4:	e59f1564 	ldr	r1, [pc, #1380]	; 5a2440 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1aa4>
  5a1ed8:	e59d000c 	ldr	r0, [sp, #12]
  5a1edc:	e28dbe1f 	add	fp, sp, #496	; 0x1f0
  5a1ee0:	e08f1001 	add	r1, pc, r1
  5a1ee4:	e28d9e1e 	add	r9, sp, #480	; 0x1e0
  5a1ee8:	eb13f7f1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1eec:	e28d3e1b 	add	r3, sp, #432	; 0x1b0
  5a1ef0:	e58d3008 	str	r3, [sp, #8]
  5a1ef4:	e28d3e1a 	add	r3, sp, #416	; 0x1a0
  5a1ef8:	e58d3018 	str	r3, [sp, #24]
  5a1efc:	e28dae1d 	add	sl, sp, #464	; 0x1d0
  5a1f00:	e59d35e0 	ldr	r3, [sp, #1504]
  5a1f04:	e28d8d07 	add	r8, sp, #448	; 0x1c0
  5a1f08:	e5931004 	ldr	r1, [r3, #4]
  5a1f0c:	e1a02000 	mov	r2, r0
  5a1f10:	e1a0000b 	mov	r0, fp
  5a1f14:	e58d2000 	str	r2, [sp]
  5a1f18:	eb13ef7c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1f1c:	e59d2000 	ldr	r2, [sp]
  5a1f20:	e1a0100b 	mov	r1, fp
  5a1f24:	e1a00002 	mov	r0, r2
  5a1f28:	eb13f376 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1f2c:	e1a0000b 	mov	r0, fp
  5a1f30:	eb13f2c3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1f34:	e59f1508 	ldr	r1, [pc, #1288]	; 5a2444 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1aa8>
  5a1f38:	e59d000c 	ldr	r0, [sp, #12]
  5a1f3c:	e08f1001 	add	r1, pc, r1
  5a1f40:	eb13f7db 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1f44:	e1a01007 	mov	r1, r7
  5a1f48:	eb13f36e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1f4c:	e59f14f4 	ldr	r1, [pc, #1268]	; 5a2448 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1aac>
  5a1f50:	e59d000c 	ldr	r0, [sp, #12]
  5a1f54:	e08f1001 	add	r1, pc, r1
  5a1f58:	eb13f7d5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1f5c:	e59f34e8 	ldr	r3, [pc, #1256]	; 5a244c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ab0>
  5a1f60:	e7953003 	ldr	r3, [r5, r3]
  5a1f64:	e5931000 	ldr	r1, [r3]
  5a1f68:	e1a0b000 	mov	fp, r0
  5a1f6c:	e1a00009 	mov	r0, r9
  5a1f70:	eb13ef66 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1f74:	e1a01009 	mov	r1, r9
  5a1f78:	e1a0000b 	mov	r0, fp
  5a1f7c:	eb13f361 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1f80:	e1a00009 	mov	r0, r9
  5a1f84:	eb13f2ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1f88:	e59f14c0 	ldr	r1, [pc, #1216]	; 5a2450 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ab4>
  5a1f8c:	e59d000c 	ldr	r0, [sp, #12]
  5a1f90:	e08f1001 	add	r1, pc, r1
  5a1f94:	eb13f7c6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1f98:	e596108c 	ldr	r1, [r6, #140]
  5a1f9c:	e1a09000 	mov	r9, r0
  5a1fa0:	e1a0000a 	mov	r0, sl
  5a1fa4:	eb13ef59 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1fa8:	e1a0100a 	mov	r1, sl
  5a1fac:	e1a00009 	mov	r0, r9
  5a1fb0:	eb13f354 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1fb4:	e1a0000a 	mov	r0, sl
  5a1fb8:	eb13f2a1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1fbc:	e59f1490 	ldr	r1, [pc, #1168]	; 5a2454 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ab8>
  5a1fc0:	e59d000c 	ldr	r0, [sp, #12]
  5a1fc4:	e08f1001 	add	r1, pc, r1
  5a1fc8:	eb13f7b9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a1fcc:	e1a0a000 	mov	sl, r0
  5a1fd0:	e2860008 	add	r0, r6, #8	; 0x8
  5a1fd4:	ebf98d4e 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5a1fd8:	e1a01000 	mov	r1, r0
  5a1fdc:	e1a00008 	mov	r0, r8
  5a1fe0:	eb13ef4a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a1fe4:	e1a01008 	mov	r1, r8
  5a1fe8:	e1a0000a 	mov	r0, sl
  5a1fec:	eb13f345 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a1ff0:	e1a00008 	mov	r0, r8
  5a1ff4:	eb13f292 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a1ff8:	e59f1458 	ldr	r1, [pc, #1112]	; 5a2458 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1abc>
  5a1ffc:	e59d000c 	ldr	r0, [sp, #12]
  5a2000:	e08f1001 	add	r1, pc, r1
  5a2004:	eb13f7aa 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a2008:	e1a08000 	mov	r8, r0
  5a200c:	e2860014 	add	r0, r6, #20	; 0x14
  5a2010:	ebf98d3f 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5a2014:	e1a01000 	mov	r1, r0
  5a2018:	e59d0008 	ldr	r0, [sp, #8]
  5a201c:	eb13ef3b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a2020:	e59d1008 	ldr	r1, [sp, #8]
  5a2024:	e1a00008 	mov	r0, r8
  5a2028:	eb13f336 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a202c:	e59d0008 	ldr	r0, [sp, #8]
  5a2030:	eb13f283 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a2034:	e59f1420 	ldr	r1, [pc, #1056]	; 5a245c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ac0>
  5a2038:	e59d000c 	ldr	r0, [sp, #12]
  5a203c:	e08f1001 	add	r1, pc, r1
  5a2040:	eb13f79b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a2044:	e1a08000 	mov	r8, r0
  5a2048:	e2860020 	add	r0, r6, #32	; 0x20
  5a204c:	ebf98d35 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  5a2050:	e1a01000 	mov	r1, r0
  5a2054:	e59d0018 	ldr	r0, [sp, #24]
  5a2058:	eb13ef2c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a205c:	e59d1018 	ldr	r1, [sp, #24]
  5a2060:	e1a00008 	mov	r0, r8
  5a2064:	eb13f327 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a2068:	e59d0018 	ldr	r0, [sp, #24]
  5a206c:	eb13f274 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a2070:	e1a00006 	mov	r0, r6
  5a2074:	e59d100c 	ldr	r1, [sp, #12]
  5a2078:	e3a02001 	mov	r2, #1	; 0x1
  5a207c:	eb1a3afe 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  5a2080:	e59d000c 	ldr	r0, [sp, #12]
  5a2084:	eb13f26e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a2088:	e28d0e5d 	add	r0, sp, #1488	; 0x5d0
  5a208c:	e59d1004 	ldr	r1, [sp, #4]
  5a2090:	e2800008 	add	r0, r0, #8	; 0x8
  5a2094:	e59da5e0 	ldr	sl, [sp, #1504]
  5a2098:	eb1b241e 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5a209c:	e59d95d8 	ldr	r9, [sp, #1496]
  5a20a0:	e28aa008 	add	sl, sl, #8	; 0x8
  5a20a4:	e2868048 	add	r8, r6, #72	; 0x48
  5a20a8:	e1a00009 	mov	r0, r9
  5a20ac:	ebf7392c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a20b0:	e1a01009 	mov	r1, r9
  5a20b4:	e1a02000 	mov	r2, r0
  5a20b8:	e1a0000a 	mov	r0, sl
  5a20bc:	eb1b3731 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5a20c0:	e59d05d8 	ldr	r0, [sp, #1496]
  5a20c4:	e28d1e5f 	add	r1, sp, #1520	; 0x5f0
  5a20c8:	e240000c 	sub	r0, r0, #12	; 0xc
  5a20cc:	eb1b2fa9 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5a20d0:	e1a00008 	mov	r0, r8
  5a20d4:	eb0d522c 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  5a20d8:	e5962040 	ldr	r2, [r6, #64]
  5a20dc:	e5963038 	ldr	r3, [r6, #56]
  5a20e0:	e2422004 	sub	r2, r2, #4	; 0x4
  5a20e4:	e1530002 	cmp	r3, r2
  5a20e8:	0a0000c6 	beq	5a2408 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1a6c>
  5a20ec:	e3530000 	cmp	r3, #0	; 0x0
  5a20f0:	159d25e0 	ldrne	r2, [sp, #1504]
  5a20f4:	15832000 	strne	r2, [r3]
  5a20f8:	15963038 	ldrne	r3, [r6, #56]
  5a20fc:	e2833004 	add	r3, r3, #4	; 0x4
  5a2100:	e5863038 	str	r3, [r6, #56]
  5a2104:	e1a00008 	mov	r0, r8
  5a2108:	eb0d5223 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  5a210c:	e1a00004 	mov	r0, r4
  5a2110:	eb13f24b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a2114:	e1a00007 	mov	r0, r7
  5a2118:	eb13f249 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a211c:	e59d0010 	ldr	r0, [sp, #16]
  5a2120:	eb1b1dce 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5a2124:	e59d2014 	ldr	r2, [sp, #20]
  5a2128:	e28d4e5d 	add	r4, sp, #1488	; 0x5d0
  5a212c:	e1a00004 	mov	r0, r4
  5a2130:	e7953002 	ldr	r3, [r5, r2]
  5a2134:	e3a02000 	mov	r2, #0	; 0x0
  5a2138:	e5832000 	str	r2, [r3]
  5a213c:	ebfad4ef 	bl	457500 <_ZN8SaveGameC1Ev>
  5a2140:	ebfae8a1 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5a2144:	e1a01000 	mov	r1, r0
  5a2148:	e1a00004 	mov	r0, r4
  5a214c:	ebfae922 	bl	45c5dc <_ZN8SaveGame10DeleteFileEPKc>
  5a2150:	ebfae8a1 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  5a2154:	e1a01000 	mov	r1, r0
  5a2158:	e1a00004 	mov	r0, r4
  5a215c:	ebfae91e 	bl	45c5dc <_ZN8SaveGame10DeleteFileEPKc>
  5a2160:	e1a00004 	mov	r0, r4
  5a2164:	ebfad500 	bl	45756c <_ZN8SaveGameD1Ev>
  5a2168:	eafffa13 	b	5a09bc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x20>
  5a216c:	e59d35e4 	ldr	r3, [sp, #1508]
  5a2170:	e3a02002 	mov	r2, #2	; 0x2
  5a2174:	e5832004 	str	r2, [r3, #4]
  5a2178:	eafffc67 	b	5a131c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x980>
  5a217c:	e59d35e0 	ldr	r3, [sp, #1504]
  5a2180:	e3a02002 	mov	r2, #2	; 0x2
  5a2184:	e5832004 	str	r2, [r3, #4]
  5a2188:	eaffff44 	b	5a1ea0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1504>
  5a218c:	e1a0a008 	mov	sl, r8
  5a2190:	eafffef0 	b	5a1d58 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x13bc>
  5a2194:	e1a0a008 	mov	sl, r8
  5a2198:	eafffed9 	b	5a1d04 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1368>
  5a219c:	e1a0a008 	mov	sl, r8
  5a21a0:	eafffec2 	b	5a1cb0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1314>
  5a21a4:	e1a0a008 	mov	sl, r8
  5a21a8:	eafffeab 	b	5a1c5c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x12c0>
  5a21ac:	e1a0a008 	mov	sl, r8
  5a21b0:	eafffefd 	b	5a1dac <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1410>
  5a21b4:	e1a0a008 	mov	sl, r8
  5a21b8:	eafffc1a 	b	5a1228 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x88c>
  5a21bc:	e1a0a008 	mov	sl, r8
  5a21c0:	eafffc03 	b	5a11d4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x838>
  5a21c4:	e1a0a008 	mov	sl, r8
  5a21c8:	eafffde6 	b	5a1968 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xfcc>
  5a21cc:	e1a0a008 	mov	sl, r8
  5a21d0:	eafffdcf 	b	5a1914 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xf78>
  5a21d4:	e1a0a008 	mov	sl, r8
  5a21d8:	eafffdb8 	b	5a18c0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xf24>
  5a21dc:	e1a0a008 	mov	sl, r8
  5a21e0:	eafffda1 	b	5a186c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xed0>
  5a21e4:	e1a0a008 	mov	sl, r8
  5a21e8:	eafffe86 	b	5a1c08 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x126c>
  5a21ec:	e1a0a008 	mov	sl, r8
  5a21f0:	eafffe6f 	b	5a1bb4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1218>
  5a21f4:	e1a0a008 	mov	sl, r8
  5a21f8:	eafffe58 	b	5a1b60 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x11c4>
  5a21fc:	e1a0a008 	mov	sl, r8
  5a2200:	eafffe41 	b	5a1b0c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1170>
  5a2204:	e1a0a008 	mov	sl, r8
  5a2208:	eafffe2a 	b	5a1ab8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x111c>
  5a220c:	e1a0a008 	mov	sl, r8
  5a2210:	eafffe13 	b	5a1a64 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x10c8>
  5a2214:	e1a0a008 	mov	sl, r8
  5a2218:	eafffdfc 	b	5a1a10 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1074>
  5a221c:	e1a0a008 	mov	sl, r8
  5a2220:	eafffde5 	b	5a19bc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1020>
  5a2224:	e1a0a008 	mov	sl, r8
  5a2228:	eafffbd4 	b	5a1180 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x7e4>
  5a222c:	e1a0a008 	mov	sl, r8
  5a2230:	eafffbbd 	b	5a112c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x790>
  5a2234:	e1a0a008 	mov	sl, r8
  5a2238:	eafffba6 	b	5a10d8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x73c>
  5a223c:	e1a0a008 	mov	sl, r8
  5a2240:	eafffb8f 	b	5a1084 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x6e8>
  5a2244:	e1a0a008 	mov	sl, r8
  5a2248:	eafffb78 	b	5a1030 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x694>
  5a224c:	e1a0a008 	mov	sl, r8
  5a2250:	eafffb61 	b	5a0fdc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x640>
  5a2254:	e1a0a008 	mov	sl, r8
  5a2258:	eafffb4a 	b	5a0f88 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x5ec>
  5a225c:	e1a0a008 	mov	sl, r8
  5a2260:	eafffb33 	b	5a0f34 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x598>
  5a2264:	e1a0a008 	mov	sl, r8
  5a2268:	eafffb1c 	b	5a0ee0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x544>
  5a226c:	e1a0a008 	mov	sl, r8
  5a2270:	eafffb05 	b	5a0e8c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x4f0>
  5a2274:	e1a0a008 	mov	sl, r8
  5a2278:	eafffaee 	b	5a0e38 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x49c>
  5a227c:	e1a0a008 	mov	sl, r8
  5a2280:	eafffad7 	b	5a0de4 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x448>
  5a2284:	e1a0a008 	mov	sl, r8
  5a2288:	eafffac0 	b	5a0d90 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x3f4>
  5a228c:	e1a0a008 	mov	sl, r8
  5a2290:	eafffaa9 	b	5a0d3c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x3a0>
  5a2294:	e1a0a008 	mov	sl, r8
  5a2298:	eafffa92 	b	5a0ce8 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x34c>
  5a229c:	e59d0010 	ldr	r0, [sp, #16]
  5a22a0:	eb1b1d6e 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5a22a4:	eaffff9e 	b	5a2124 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1788>
  5a22a8:	e59d000c 	ldr	r0, [sp, #12]
  5a22ac:	eb1b1d6b 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5a22b0:	eafffcbe 	b	5a15b0 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xc14>
  5a22b4:	e59f11a4 	ldr	r1, [pc, #420]	; 5a2460 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ac4>
  5a22b8:	e1a00004 	mov	r0, r4
  5a22bc:	e28dae41 	add	sl, sp, #1040	; 0x410
  5a22c0:	e28d8e5e 	add	r8, sp, #1504	; 0x5e0
  5a22c4:	e08f1001 	add	r1, pc, r1
  5a22c8:	e288800c 	add	r8, r8, #12	; 0xc
  5a22cc:	eb13f6f8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a22d0:	e3a01000 	mov	r1, #0	; 0x0
  5a22d4:	e1a09000 	mov	r9, r0
  5a22d8:	e1a0000a 	mov	r0, sl
  5a22dc:	eb13ee8b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a22e0:	e1a0100a 	mov	r1, sl
  5a22e4:	e1a00009 	mov	r0, r9
  5a22e8:	eb13f286 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a22ec:	e1a0000a 	mov	r0, sl
  5a22f0:	eb13f1d3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a22f4:	e59f1168 	ldr	r1, [pc, #360]	; 5a2464 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ac8>
  5a22f8:	e1a00007 	mov	r0, r7
  5a22fc:	e08f1001 	add	r1, pc, r1
  5a2300:	eb13f6eb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a2304:	e1a01004 	mov	r1, r4
  5a2308:	eb13f27e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a230c:	e59f1154 	ldr	r1, [pc, #340]	; 5a2468 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1acc>
  5a2310:	e28d2e5f 	add	r2, sp, #1520	; 0x5f0
  5a2314:	e1a00008 	mov	r0, r8
  5a2318:	e282200c 	add	r2, r2, #12	; 0xc
  5a231c:	e08f1001 	add	r1, pc, r1
  5a2320:	eb1b317d 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a2324:	e59d300c 	ldr	r3, [sp, #12]
  5a2328:	e1a01008 	mov	r1, r8
  5a232c:	e283000c 	add	r0, r3, #12	; 0xc
  5a2330:	eb1b1379 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  5a2334:	e1a00008 	mov	r0, r8
  5a2338:	eb1b324d 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  5a233c:	e59d200c 	ldr	r2, [sp, #12]
  5a2340:	e3a01000 	mov	r1, #0	; 0x0
  5a2344:	e2820034 	add	r0, r2, #52	; 0x34
  5a2348:	eb1a9911 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a234c:	e59d300c 	ldr	r3, [sp, #12]
  5a2350:	e1a01007 	mov	r1, r7
  5a2354:	e2830008 	add	r0, r3, #8	; 0x8
  5a2358:	eb1411c1 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5a235c:	eafffbf5 	b	5a1338 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x99c>
  5a2360:	e59f1104 	ldr	r1, [pc, #260]	; 5a246c <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ad0>
  5a2364:	e1a00004 	mov	r0, r4
  5a2368:	e28dac02 	add	sl, sp, #512	; 0x200
  5a236c:	e28d8e5d 	add	r8, sp, #1488	; 0x5d0
  5a2370:	e08f1001 	add	r1, pc, r1
  5a2374:	e288800c 	add	r8, r8, #12	; 0xc
  5a2378:	eb13f6cd 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a237c:	e3a01000 	mov	r1, #0	; 0x0
  5a2380:	e1a09000 	mov	r9, r0
  5a2384:	e1a0000a 	mov	r0, sl
  5a2388:	eb13ee60 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5a238c:	e1a0100a 	mov	r1, sl
  5a2390:	e1a00009 	mov	r0, r9
  5a2394:	eb13f25b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a2398:	e1a0000a 	mov	r0, sl
  5a239c:	eb13f1a8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5a23a0:	e59f10c8 	ldr	r1, [pc, #200]	; 5a2470 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ad4>
  5a23a4:	e1a00007 	mov	r0, r7
  5a23a8:	e08f1001 	add	r1, pc, r1
  5a23ac:	eb13f6c0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5a23b0:	e1a01004 	mov	r1, r4
  5a23b4:	eb13f253 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5a23b8:	e59f10b4 	ldr	r1, [pc, #180]	; 5a2474 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1ad8>
  5a23bc:	e28d2e5f 	add	r2, sp, #1520	; 0x5f0
  5a23c0:	e1a00008 	mov	r0, r8
  5a23c4:	e2822004 	add	r2, r2, #4	; 0x4
  5a23c8:	e08f1001 	add	r1, pc, r1
  5a23cc:	eb1b3152 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a23d0:	e1a01008 	mov	r1, r8
  5a23d4:	e59d0004 	ldr	r0, [sp, #4]
  5a23d8:	eb1b134f 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  5a23dc:	e1a00008 	mov	r0, r8
  5a23e0:	eb1b3223 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  5a23e4:	e59d3004 	ldr	r3, [sp, #4]
  5a23e8:	e3a01000 	mov	r1, #0	; 0x0
  5a23ec:	e2830028 	add	r0, r3, #40	; 0x28
  5a23f0:	eb1a98e7 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5a23f4:	e59d2004 	ldr	r2, [sp, #4]
  5a23f8:	e1a01007 	mov	r1, r7
  5a23fc:	e2420004 	sub	r0, r2, #4	; 0x4
  5a2400:	eb141197 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5a2404:	eafffeac 	b	5a1ebc <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1520>
  5a2408:	e2860020 	add	r0, r6, #32	; 0x20
  5a240c:	e28d1e5e 	add	r1, sp, #1504	; 0x5e0
  5a2410:	ebf9b6bd 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  5a2414:	eaffff3a 	b	5a2104 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0x1768>
  5a2418:	e28d1e5e 	add	r1, sp, #1504	; 0x5e0
  5a241c:	e2860020 	add	r0, r6, #32	; 0x20
  5a2420:	e2811004 	add	r1, r1, #4	; 0x4
  5a2424:	ebf9b6b8 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  5a2428:	eafffc58 	b	5a1590 <_Z19NativeResetGameInfoRKN7gameswf12FunctionCallE+0xbf4>
  5a242c:	007fc1ac 	.word	0x007fc1ac
  5a2430:	00004b4c 	.word	0x00004b4c
  5a2434:	00788518 	.word	0x00788518
  5a2438:	007eed3c 	.word	0x007eed3c
  5a243c:	007884dc 	.word	0x007884dc
  5a2440:	00788494 	.word	0x00788494
  5a2444:	0080ccf4 	.word	0x0080ccf4
  5a2448:	0078842c 	.word	0x0078842c
  5a244c:	000012c8 	.word	0x000012c8
  5a2450:	007883fc 	.word	0x007883fc
  5a2454:	007883d8 	.word	0x007883d8
  5a2458:	007883b4 	.word	0x007883b4
  5a245c:	00788394 	.word	0x00788394
  5a2460:	007880a8 	.word	0x007880a8
  5a2464:	007fbcbc 	.word	0x007fbcbc
  5a2468:	007d21c8 	.word	0x007d21c8
  5a246c:	00787ffc 	.word	0x00787ffc
  5a2470:	007fbc10 	.word	0x007fbc10
  5a2474:	007d211c 	.word	0x007d211c
