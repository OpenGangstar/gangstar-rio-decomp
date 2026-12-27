/* _Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE
 * NativeHighlightShopItem(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4130
 * Address: 0x005b1998  Size: 0xe5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4130
 * Status: analysis listing
 */

005b1998 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE>:
  5b1998:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b199c:	ed2d8b02 	vstmdb	sp!, {d8}
  5b19a0:	e59f4dd8 	ldr	r4, [pc, #3544]	; 5b2780 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xde8>
  5b19a4:	e59f3dd8 	ldr	r3, [pc, #3544]	; 5b2784 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdec>
  5b19a8:	e3075afc 	movw	r5, #31484	; 0x7afc
  5b19ac:	e08f4004 	add	r4, pc, r4
  5b19b0:	e3405001 	movt	r5, #1	; 0x1
  5b19b4:	e24ddfcf 	sub	sp, sp, #828	; 0x33c
  5b19b8:	e7946003 	ldr	r6, [r4, r3]
  5b19bc:	e5963000 	ldr	r3, [r6]
  5b19c0:	e7933005 	ldr	r3, [r3, r5]
  5b19c4:	e593300c 	ldr	r3, [r3, #12]
  5b19c8:	e3530002 	cmp	r3, #2	; 0x2
  5b19cc:	ca000002 	bgt	5b19dc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x44>
  5b19d0:	e28ddfcf 	add	sp, sp, #828	; 0x33c
  5b19d4:	ecbd8b02 	vldmia	sp!, {d8}
  5b19d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b19dc:	e5903014 	ldr	r3, [r0, #20]
  5b19e0:	e28d8fc5 	add	r8, sp, #788	; 0x314
  5b19e4:	e590200c 	ldr	r2, [r0, #12]
  5b19e8:	e0833083 	add	r3, r3, r3, lsl #1
  5b19ec:	e5922000 	ldr	r2, [r2]
  5b19f0:	e0820103 	add	r0, r2, r3, lsl #2
  5b19f4:	eb119a2f 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b19f8:	e5963000 	ldr	r3, [r6]
  5b19fc:	ec410b18 	vmov	d8, r0, r1
  5b1a00:	e7931005 	ldr	r1, [r3, r5]
  5b1a04:	e1a00008 	mov	r0, r8
  5b1a08:	ebfe4fcf 	bl	54594c <_ZN14InGameAppStore11GetAllItemsEv>
  5b1a0c:	e59d3318 	ldr	r3, [sp, #792]
  5b1a10:	e3530000 	cmp	r3, #0	; 0x0
  5b1a14:	0a000006 	beq	5b1a34 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x9c>
  5b1a18:	eefd7bc8 	ftosizd	s15, d8
  5b1a1c:	e593101c 	ldr	r1, [r3, #28]
  5b1a20:	e5933018 	ldr	r3, [r3, #24]
  5b1a24:	e0631001 	rsb	r1, r3, r1
  5b1a28:	ee172a90 	fmrs	r2, s15
  5b1a2c:	e1520141 	cmp	r2, r1, asr #2
  5b1a30:	3a000006 	bcc	5b1a50 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xb8>
  5b1a34:	e59f3d4c 	ldr	r3, [pc, #3404]	; 5b2788 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdf0>
  5b1a38:	e1a00008 	mov	r0, r8
  5b1a3c:	e7943003 	ldr	r3, [r4, r3]
  5b1a40:	e2833008 	add	r3, r3, #8	; 0x8
  5b1a44:	e58d3314 	str	r3, [sp, #788]
  5b1a48:	eb0d085f 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  5b1a4c:	eaffffdf 	b	5b19d0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x38>
  5b1a50:	e7935102 	ldr	r5, [r3, r2, lsl #2]
  5b1a54:	e59f1d30 	ldr	r1, [pc, #3376]	; 5b278c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdf4>
  5b1a58:	e1a00005 	mov	r0, r5
  5b1a5c:	e08f1001 	add	r1, pc, r1
  5b1a60:	eb12b338 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  5b1a64:	e1a00005 	mov	r0, r5
  5b1a68:	eb12b2a4 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  5b1a6c:	e59f1d1c 	ldr	r1, [pc, #3356]	; 5b2790 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdf8>
  5b1a70:	e08f1001 	add	r1, pc, r1
  5b1a74:	e58d0018 	str	r0, [sp, #24]
  5b1a78:	ebf6fe1f 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5b1a7c:	e59f1d10 	ldr	r1, [pc, #3344]	; 5b2794 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdfc>
  5b1a80:	e28d3034 	add	r3, sp, #52	; 0x34
  5b1a84:	e58d300c 	str	r3, [sp, #12]
  5b1a88:	e08f1001 	add	r1, pc, r1
  5b1a8c:	e3500000 	cmp	r0, #0	; 0x0
  5b1a90:	12800009 	addne	r0, r0, #9	; 0x9
  5b1a94:	158d0018 	strne	r0, [sp, #24]
  5b1a98:	e1a00005 	mov	r0, r5
  5b1a9c:	eb12b3cf 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  5b1aa0:	e1cd02f0 	strd	r0, [sp, #32]
  5b1aa4:	eb19fc5d 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5b1aa8:	e1a07000 	mov	r7, r0
  5b1aac:	e1a00005 	mov	r0, r5
  5b1ab0:	eb12b16e 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  5b1ab4:	ebf6fb37 	bl	370798 <_ZN3glf11GlobalsBaseD1Ev-0xdb0>
  5b1ab8:	e59f3cd8 	ldr	r3, [pc, #3288]	; 5b2798 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe00>
  5b1abc:	e7943003 	ldr	r3, [r4, r3]
  5b1ac0:	e5933000 	ldr	r3, [r3]
  5b1ac4:	e58d002c 	str	r0, [sp, #44]
  5b1ac8:	e593367c 	ldr	r3, [r3, #1660]
  5b1acc:	e59d000c 	ldr	r0, [sp, #12]
  5b1ad0:	e58d301c 	str	r3, [sp, #28]
  5b1ad4:	e30531e2 	movw	r3, #20962	; 0x51e2
  5b1ad8:	e58d332c 	str	r3, [sp, #812]
  5b1adc:	eb0016fc 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5b1ae0:	e597305c 	ldr	r3, [r7, #92]
  5b1ae4:	e2870058 	add	r0, r7, #88	; 0x58
  5b1ae8:	e1a01000 	mov	r1, r0
  5b1aec:	e3530000 	cmp	r3, #0	; 0x0
  5b1af0:	0a000007 	beq	5b1b14 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x17c>
  5b1af4:	e59d232c 	ldr	r2, [sp, #812]
  5b1af8:	e593c010 	ldr	ip, [r3, #16]
  5b1afc:	e15c0002 	cmp	ip, r2
  5b1b00:	a1a01003 	movge	r1, r3
  5b1b04:	b593300c 	ldrlt	r3, [r3, #12]
  5b1b08:	a5933008 	ldrge	r3, [r3, #8]
  5b1b0c:	e3530000 	cmp	r3, #0	; 0x0
  5b1b10:	1afffff8 	bne	5b1af8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x160>
  5b1b14:	e1500001 	cmp	r0, r1
  5b1b18:	0a000003 	beq	5b1b2c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x194>
  5b1b1c:	e5913010 	ldr	r3, [r1, #16]
  5b1b20:	e59d232c 	ldr	r2, [sp, #812]
  5b1b24:	e1520003 	cmp	r2, r3
  5b1b28:	aa000000 	bge	5b1b30 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x198>
  5b1b2c:	e1a01000 	mov	r1, r0
  5b1b30:	e1500001 	cmp	r0, r1
  5b1b34:	0a0002e1 	beq	5b26c0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd28>
  5b1b38:	e28d1fcb 	add	r1, sp, #812	; 0x32c
  5b1b3c:	e2870054 	add	r0, r7, #84	; 0x54
  5b1b40:	ebf94e08 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  5b1b44:	e28d3c03 	add	r3, sp, #768	; 0x300
  5b1b48:	e58d3008 	str	r3, [sp, #8]
  5b1b4c:	e28d3e2a 	add	r3, sp, #672	; 0x2a0
  5b1b50:	e58d3010 	str	r3, [sp, #16]
  5b1b54:	e3a01007 	mov	r1, #7	; 0x7
  5b1b58:	e28dbe2d 	add	fp, sp, #720	; 0x2d0
  5b1b5c:	e28d9d0b 	add	r9, sp, #704	; 0x2c0
  5b1b60:	e28dae2b 	add	sl, sp, #688	; 0x2b0
  5b1b64:	e28d6e2f 	add	r6, sp, #752	; 0x2f0
  5b1b68:	e5900000 	ldr	r0, [r0]
  5b1b6c:	e58d0014 	str	r0, [sp, #20]
  5b1b70:	e59d0008 	ldr	r0, [sp, #8]
  5b1b74:	eb13b031 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5b1b78:	e59f1c1c 	ldr	r1, [pc, #3100]	; 5b279c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe04>
  5b1b7c:	e59d0008 	ldr	r0, [sp, #8]
  5b1b80:	e08f1001 	add	r1, pc, r1
  5b1b84:	e59d5014 	ldr	r5, [sp, #20]
  5b1b88:	eb13b8c9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1b8c:	e59d132c 	ldr	r1, [sp, #812]
  5b1b90:	e1a03000 	mov	r3, r0
  5b1b94:	e1a0000b 	mov	r0, fp
  5b1b98:	e58d3004 	str	r3, [sp, #4]
  5b1b9c:	eb13b05b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1ba0:	e59d3004 	ldr	r3, [sp, #4]
  5b1ba4:	e1a0100b 	mov	r1, fp
  5b1ba8:	e1a00003 	mov	r0, r3
  5b1bac:	eb13b455 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1bb0:	e1a0000b 	mov	r0, fp
  5b1bb4:	eb13b3a2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1bb8:	e59f1be0 	ldr	r1, [pc, #3040]	; 5b27a0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe08>
  5b1bbc:	e59d0008 	ldr	r0, [sp, #8]
  5b1bc0:	e08f1001 	add	r1, pc, r1
  5b1bc4:	eb13b8ba 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1bc8:	e59f1bd4 	ldr	r1, [pc, #3028]	; 5b27a4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe0c>
  5b1bcc:	e08f1001 	add	r1, pc, r1
  5b1bd0:	e1a0b000 	mov	fp, r0
  5b1bd4:	e1a00009 	mov	r0, r9
  5b1bd8:	eb13b0a0 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5b1bdc:	e1a01009 	mov	r1, r9
  5b1be0:	e1a0000b 	mov	r0, fp
  5b1be4:	eb13b447 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1be8:	e1a00009 	mov	r0, r9
  5b1bec:	eb13b394 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1bf0:	e59f1bb0 	ldr	r1, [pc, #2992]	; 5b27a8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe10>
  5b1bf4:	e59d0008 	ldr	r0, [sp, #8]
  5b1bf8:	e08f1001 	add	r1, pc, r1
  5b1bfc:	eb13b8ac 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1c00:	e59f1ba4 	ldr	r1, [pc, #2980]	; 5b27ac <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe14>
  5b1c04:	e08f1001 	add	r1, pc, r1
  5b1c08:	e1a09000 	mov	r9, r0
  5b1c0c:	e1a0000a 	mov	r0, sl
  5b1c10:	eb13b092 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5b1c14:	e1a0100a 	mov	r1, sl
  5b1c18:	e1a00009 	mov	r0, r9
  5b1c1c:	eb13b439 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1c20:	e1a0000a 	mov	r0, sl
  5b1c24:	eb13b386 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1c28:	e3a01007 	mov	r1, #7	; 0x7
  5b1c2c:	e1a00006 	mov	r0, r6
  5b1c30:	eb13b002 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5b1c34:	e59f1b74 	ldr	r1, [pc, #2932]	; 5b27b0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe18>
  5b1c38:	e1a00006 	mov	r0, r6
  5b1c3c:	e08f1001 	add	r1, pc, r1
  5b1c40:	eb13b89b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1c44:	e2871098 	add	r1, r7, #152	; 0x98
  5b1c48:	e1a0a000 	mov	sl, r0
  5b1c4c:	e59d0010 	ldr	r0, [sp, #16]
  5b1c50:	eb13b15c 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  5b1c54:	e1a0000a 	mov	r0, sl
  5b1c58:	e59d1010 	ldr	r1, [sp, #16]
  5b1c5c:	eb13b429 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1c60:	e59d0010 	ldr	r0, [sp, #16]
  5b1c64:	eb13b376 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1c68:	e5b5a01c 	ldr	sl, [r5, #28]!
  5b1c6c:	e15a0005 	cmp	sl, r5
  5b1c70:	0a000025 	beq	5b1d0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x374>
  5b1c74:	e59a3008 	ldr	r3, [sl, #8]
  5b1c78:	e3530000 	cmp	r3, #0	; 0x0
  5b1c7c:	0a00000c 	beq	5b1cb4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x31c>
  5b1c80:	e5931004 	ldr	r1, [r3, #4]
  5b1c84:	e1a00006 	mov	r0, r6
  5b1c88:	eb13b889 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1c8c:	e28d9e29 	add	r9, sp, #656	; 0x290
  5b1c90:	e59d102c 	ldr	r1, [sp, #44]
  5b1c94:	e1a0b000 	mov	fp, r0
  5b1c98:	e1a00009 	mov	r0, r9
  5b1c9c:	eb13b01b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1ca0:	e1a0000b 	mov	r0, fp
  5b1ca4:	e1a01009 	mov	r1, r9
  5b1ca8:	eb13b416 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1cac:	e1a00009 	mov	r0, r9
  5b1cb0:	eb13b363 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1cb4:	e15a0005 	cmp	sl, r5
  5b1cb8:	0a000013 	beq	5b1d0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x374>
  5b1cbc:	e59aa000 	ldr	sl, [sl]
  5b1cc0:	e155000a 	cmp	r5, sl
  5b1cc4:	01a0a005 	moveq	sl, r5
  5b1cc8:	0a00000f 	beq	5b1d0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x374>
  5b1ccc:	e59a3008 	ldr	r3, [sl, #8]
  5b1cd0:	e3530000 	cmp	r3, #0	; 0x0
  5b1cd4:	0a00000c 	beq	5b1d0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x374>
  5b1cd8:	e5931004 	ldr	r1, [r3, #4]
  5b1cdc:	e1a00006 	mov	r0, r6
  5b1ce0:	eb13b873 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1ce4:	e28d9d0a 	add	r9, sp, #640	; 0x280
  5b1ce8:	e1cd22d0 	ldrd	r2, [sp, #32]
  5b1cec:	e1a0b000 	mov	fp, r0
  5b1cf0:	e1a00009 	mov	r0, r9
  5b1cf4:	eb13b01d 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  5b1cf8:	e1a0000b 	mov	r0, fp
  5b1cfc:	e1a01009 	mov	r1, r9
  5b1d00:	eb13b400 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1d04:	e1a00009 	mov	r0, r9
  5b1d08:	eb13b34d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1d0c:	e155000a 	cmp	r5, sl
  5b1d10:	0a000268 	beq	5b26b8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd20>
  5b1d14:	e59aa000 	ldr	sl, [sl]
  5b1d18:	e155000a 	cmp	r5, sl
  5b1d1c:	0a000265 	beq	5b26b8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd20>
  5b1d20:	e59a3008 	ldr	r3, [sl, #8]
  5b1d24:	e3530000 	cmp	r3, #0	; 0x0
  5b1d28:	0a00000c 	beq	5b1d60 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x3c8>
  5b1d2c:	e5931004 	ldr	r1, [r3, #4]
  5b1d30:	e1a00006 	mov	r0, r6
  5b1d34:	eb13b85e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1d38:	e28d9e27 	add	r9, sp, #624	; 0x270
  5b1d3c:	e59d1018 	ldr	r1, [sp, #24]
  5b1d40:	e1a0b000 	mov	fp, r0
  5b1d44:	e1a00009 	mov	r0, r9
  5b1d48:	eb13b044 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5b1d4c:	e1a0000b 	mov	r0, fp
  5b1d50:	e1a01009 	mov	r1, r9
  5b1d54:	eb13b3eb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1d58:	e1a00009 	mov	r0, r9
  5b1d5c:	eb13b338 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1d60:	e155000a 	cmp	r5, sl
  5b1d64:	0a000251 	beq	5b26b0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd18>
  5b1d68:	e59aa000 	ldr	sl, [sl]
  5b1d6c:	e155000a 	cmp	r5, sl
  5b1d70:	0a00024e 	beq	5b26b0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd18>
  5b1d74:	e59a3008 	ldr	r3, [sl, #8]
  5b1d78:	e3530000 	cmp	r3, #0	; 0x0
  5b1d7c:	0a00000d 	beq	5b1db8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x420>
  5b1d80:	e5931004 	ldr	r1, [r3, #4]
  5b1d84:	e1a00006 	mov	r0, r6
  5b1d88:	eb13b849 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1d8c:	e59d301c 	ldr	r3, [sp, #28]
  5b1d90:	e28d9e26 	add	r9, sp, #608	; 0x260
  5b1d94:	e2831001 	add	r1, r3, #1	; 0x1
  5b1d98:	e1a0b000 	mov	fp, r0
  5b1d9c:	e1a00009 	mov	r0, r9
  5b1da0:	eb13afda 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1da4:	e1a0000b 	mov	r0, fp
  5b1da8:	e1a01009 	mov	r1, r9
  5b1dac:	eb13b3d5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1db0:	e1a00009 	mov	r0, r9
  5b1db4:	eb13b322 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1db8:	e155000a 	cmp	r5, sl
  5b1dbc:	0a000239 	beq	5b26a8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd10>
  5b1dc0:	e59aa000 	ldr	sl, [sl]
  5b1dc4:	e155000a 	cmp	r5, sl
  5b1dc8:	0a000236 	beq	5b26a8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd10>
  5b1dcc:	e59a3008 	ldr	r3, [sl, #8]
  5b1dd0:	e3530000 	cmp	r3, #0	; 0x0
  5b1dd4:	0a00000c 	beq	5b1e0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x474>
  5b1dd8:	e5931004 	ldr	r1, [r3, #4]
  5b1ddc:	e1a00006 	mov	r0, r6
  5b1de0:	eb13b833 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1de4:	e28d9e25 	add	r9, sp, #592	; 0x250
  5b1de8:	e3a01000 	mov	r1, #0	; 0x0
  5b1dec:	e1a0b000 	mov	fp, r0
  5b1df0:	e1a00009 	mov	r0, r9
  5b1df4:	eb13afc5 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1df8:	e1a0000b 	mov	r0, fp
  5b1dfc:	e1a01009 	mov	r1, r9
  5b1e00:	eb13b3c0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1e04:	e1a00009 	mov	r0, r9
  5b1e08:	eb13b30d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1e0c:	e155000a 	cmp	r5, sl
  5b1e10:	0a000222 	beq	5b26a0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd08>
  5b1e14:	e59aa000 	ldr	sl, [sl]
  5b1e18:	e155000a 	cmp	r5, sl
  5b1e1c:	0a00021f 	beq	5b26a0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd08>
  5b1e20:	e59a3008 	ldr	r3, [sl, #8]
  5b1e24:	e3530000 	cmp	r3, #0	; 0x0
  5b1e28:	0a00000c 	beq	5b1e60 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x4c8>
  5b1e2c:	e5931004 	ldr	r1, [r3, #4]
  5b1e30:	e1a00006 	mov	r0, r6
  5b1e34:	eb13b81e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1e38:	e28d9d09 	add	r9, sp, #576	; 0x240
  5b1e3c:	e3a01000 	mov	r1, #0	; 0x0
  5b1e40:	e1a0b000 	mov	fp, r0
  5b1e44:	e1a00009 	mov	r0, r9
  5b1e48:	eb13afb0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1e4c:	e1a0000b 	mov	r0, fp
  5b1e50:	e1a01009 	mov	r1, r9
  5b1e54:	eb13b3ab 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1e58:	e1a00009 	mov	r0, r9
  5b1e5c:	eb13b2f8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1e60:	e155000a 	cmp	r5, sl
  5b1e64:	0a00020b 	beq	5b2698 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd00>
  5b1e68:	e59aa000 	ldr	sl, [sl]
  5b1e6c:	e155000a 	cmp	r5, sl
  5b1e70:	0a000208 	beq	5b2698 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd00>
  5b1e74:	e59a3008 	ldr	r3, [sl, #8]
  5b1e78:	e3530000 	cmp	r3, #0	; 0x0
  5b1e7c:	0a00000c 	beq	5b1eb4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x51c>
  5b1e80:	e5931004 	ldr	r1, [r3, #4]
  5b1e84:	e1a00006 	mov	r0, r6
  5b1e88:	eb13b809 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1e8c:	e28d9e23 	add	r9, sp, #560	; 0x230
  5b1e90:	e3a01000 	mov	r1, #0	; 0x0
  5b1e94:	e1a0b000 	mov	fp, r0
  5b1e98:	e1a00009 	mov	r0, r9
  5b1e9c:	eb13af9b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1ea0:	e1a0000b 	mov	r0, fp
  5b1ea4:	e1a01009 	mov	r1, r9
  5b1ea8:	eb13b396 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1eac:	e1a00009 	mov	r0, r9
  5b1eb0:	eb13b2e3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1eb4:	e155000a 	cmp	r5, sl
  5b1eb8:	0a0001f4 	beq	5b2690 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcf8>
  5b1ebc:	e59aa000 	ldr	sl, [sl]
  5b1ec0:	e155000a 	cmp	r5, sl
  5b1ec4:	0a0001f1 	beq	5b2690 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcf8>
  5b1ec8:	e59a3008 	ldr	r3, [sl, #8]
  5b1ecc:	e3530000 	cmp	r3, #0	; 0x0
  5b1ed0:	0a00000c 	beq	5b1f08 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x570>
  5b1ed4:	e5931004 	ldr	r1, [r3, #4]
  5b1ed8:	e1a00006 	mov	r0, r6
  5b1edc:	eb13b7f4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1ee0:	e28d9e22 	add	r9, sp, #544	; 0x220
  5b1ee4:	e3a01000 	mov	r1, #0	; 0x0
  5b1ee8:	e1a0b000 	mov	fp, r0
  5b1eec:	e1a00009 	mov	r0, r9
  5b1ef0:	eb13af86 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1ef4:	e1a0000b 	mov	r0, fp
  5b1ef8:	e1a01009 	mov	r1, r9
  5b1efc:	eb13b381 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1f00:	e1a00009 	mov	r0, r9
  5b1f04:	eb13b2ce 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1f08:	e155000a 	cmp	r5, sl
  5b1f0c:	0a0001dd 	beq	5b2688 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcf0>
  5b1f10:	e59aa000 	ldr	sl, [sl]
  5b1f14:	e155000a 	cmp	r5, sl
  5b1f18:	0a0001da 	beq	5b2688 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcf0>
  5b1f1c:	e59a3008 	ldr	r3, [sl, #8]
  5b1f20:	e3530000 	cmp	r3, #0	; 0x0
  5b1f24:	0a00000c 	beq	5b1f5c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x5c4>
  5b1f28:	e5931004 	ldr	r1, [r3, #4]
  5b1f2c:	e1a00006 	mov	r0, r6
  5b1f30:	eb13b7df 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1f34:	e28d9e21 	add	r9, sp, #528	; 0x210
  5b1f38:	e3a01000 	mov	r1, #0	; 0x0
  5b1f3c:	e1a0b000 	mov	fp, r0
  5b1f40:	e1a00009 	mov	r0, r9
  5b1f44:	eb13af71 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1f48:	e1a0000b 	mov	r0, fp
  5b1f4c:	e1a01009 	mov	r1, r9
  5b1f50:	eb13b36c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1f54:	e1a00009 	mov	r0, r9
  5b1f58:	eb13b2b9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1f5c:	e155000a 	cmp	r5, sl
  5b1f60:	0a0001c6 	beq	5b2680 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xce8>
  5b1f64:	e59aa000 	ldr	sl, [sl]
  5b1f68:	e155000a 	cmp	r5, sl
  5b1f6c:	0a0001c3 	beq	5b2680 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xce8>
  5b1f70:	e59a3008 	ldr	r3, [sl, #8]
  5b1f74:	e3530000 	cmp	r3, #0	; 0x0
  5b1f78:	0a00000c 	beq	5b1fb0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x618>
  5b1f7c:	e5931004 	ldr	r1, [r3, #4]
  5b1f80:	e1a00006 	mov	r0, r6
  5b1f84:	eb13b7ca 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1f88:	e28d9c02 	add	r9, sp, #512	; 0x200
  5b1f8c:	e3a01000 	mov	r1, #0	; 0x0
  5b1f90:	e1a0b000 	mov	fp, r0
  5b1f94:	e1a00009 	mov	r0, r9
  5b1f98:	eb13af5c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1f9c:	e1a0000b 	mov	r0, fp
  5b1fa0:	e1a01009 	mov	r1, r9
  5b1fa4:	eb13b357 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1fa8:	e1a00009 	mov	r0, r9
  5b1fac:	eb13b2a4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b1fb0:	e155000a 	cmp	r5, sl
  5b1fb4:	0a0001af 	beq	5b2678 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xce0>
  5b1fb8:	e59aa000 	ldr	sl, [sl]
  5b1fbc:	e155000a 	cmp	r5, sl
  5b1fc0:	0a0001ac 	beq	5b2678 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xce0>
  5b1fc4:	e59a3008 	ldr	r3, [sl, #8]
  5b1fc8:	e3530000 	cmp	r3, #0	; 0x0
  5b1fcc:	0a00000c 	beq	5b2004 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x66c>
  5b1fd0:	e5931004 	ldr	r1, [r3, #4]
  5b1fd4:	e1a00006 	mov	r0, r6
  5b1fd8:	eb13b7b5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b1fdc:	e28d9e1f 	add	r9, sp, #496	; 0x1f0
  5b1fe0:	e3a01000 	mov	r1, #0	; 0x0
  5b1fe4:	e1a0b000 	mov	fp, r0
  5b1fe8:	e1a00009 	mov	r0, r9
  5b1fec:	eb13af47 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b1ff0:	e1a0000b 	mov	r0, fp
  5b1ff4:	e1a01009 	mov	r1, r9
  5b1ff8:	eb13b342 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b1ffc:	e1a00009 	mov	r0, r9
  5b2000:	eb13b28f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2004:	e155000a 	cmp	r5, sl
  5b2008:	0a000198 	beq	5b2670 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcd8>
  5b200c:	e59aa000 	ldr	sl, [sl]
  5b2010:	e155000a 	cmp	r5, sl
  5b2014:	0a000195 	beq	5b2670 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcd8>
  5b2018:	e59a3008 	ldr	r3, [sl, #8]
  5b201c:	e3530000 	cmp	r3, #0	; 0x0
  5b2020:	0a00000c 	beq	5b2058 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x6c0>
  5b2024:	e5931004 	ldr	r1, [r3, #4]
  5b2028:	e1a00006 	mov	r0, r6
  5b202c:	eb13b7a0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2030:	e28d9e1e 	add	r9, sp, #480	; 0x1e0
  5b2034:	e3a01000 	mov	r1, #0	; 0x0
  5b2038:	e1a0b000 	mov	fp, r0
  5b203c:	e1a00009 	mov	r0, r9
  5b2040:	eb13af32 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2044:	e1a0000b 	mov	r0, fp
  5b2048:	e1a01009 	mov	r1, r9
  5b204c:	eb13b32d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2050:	e1a00009 	mov	r0, r9
  5b2054:	eb13b27a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2058:	e155000a 	cmp	r5, sl
  5b205c:	0a000181 	beq	5b2668 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcd0>
  5b2060:	e59aa000 	ldr	sl, [sl]
  5b2064:	e155000a 	cmp	r5, sl
  5b2068:	0a00017e 	beq	5b2668 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcd0>
  5b206c:	e59a3008 	ldr	r3, [sl, #8]
  5b2070:	e3530000 	cmp	r3, #0	; 0x0
  5b2074:	0a00000c 	beq	5b20ac <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x714>
  5b2078:	e5931004 	ldr	r1, [r3, #4]
  5b207c:	e1a00006 	mov	r0, r6
  5b2080:	eb13b78b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2084:	e28d9e1d 	add	r9, sp, #464	; 0x1d0
  5b2088:	e3a01000 	mov	r1, #0	; 0x0
  5b208c:	e1a0b000 	mov	fp, r0
  5b2090:	e1a00009 	mov	r0, r9
  5b2094:	eb13af1d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2098:	e1a0000b 	mov	r0, fp
  5b209c:	e1a01009 	mov	r1, r9
  5b20a0:	eb13b318 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b20a4:	e1a00009 	mov	r0, r9
  5b20a8:	eb13b265 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b20ac:	e155000a 	cmp	r5, sl
  5b20b0:	0a00016a 	beq	5b2660 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcc8>
  5b20b4:	e59aa000 	ldr	sl, [sl]
  5b20b8:	e155000a 	cmp	r5, sl
  5b20bc:	0a000167 	beq	5b2660 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcc8>
  5b20c0:	e59a3008 	ldr	r3, [sl, #8]
  5b20c4:	e3530000 	cmp	r3, #0	; 0x0
  5b20c8:	0a00000c 	beq	5b2100 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x768>
  5b20cc:	e5931004 	ldr	r1, [r3, #4]
  5b20d0:	e1a00006 	mov	r0, r6
  5b20d4:	eb13b776 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b20d8:	e28d9d07 	add	r9, sp, #448	; 0x1c0
  5b20dc:	e3a01000 	mov	r1, #0	; 0x0
  5b20e0:	e1a0b000 	mov	fp, r0
  5b20e4:	e1a00009 	mov	r0, r9
  5b20e8:	eb13af08 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b20ec:	e1a0000b 	mov	r0, fp
  5b20f0:	e1a01009 	mov	r1, r9
  5b20f4:	eb13b303 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b20f8:	e1a00009 	mov	r0, r9
  5b20fc:	eb13b250 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2100:	e155000a 	cmp	r5, sl
  5b2104:	0a000153 	beq	5b2658 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcc0>
  5b2108:	e59aa000 	ldr	sl, [sl]
  5b210c:	e155000a 	cmp	r5, sl
  5b2110:	0a000150 	beq	5b2658 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcc0>
  5b2114:	e59a3008 	ldr	r3, [sl, #8]
  5b2118:	e3530000 	cmp	r3, #0	; 0x0
  5b211c:	0a00000c 	beq	5b2154 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x7bc>
  5b2120:	e5931004 	ldr	r1, [r3, #4]
  5b2124:	e1a00006 	mov	r0, r6
  5b2128:	eb13b761 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b212c:	e28d9e1b 	add	r9, sp, #432	; 0x1b0
  5b2130:	e3a01000 	mov	r1, #0	; 0x0
  5b2134:	e1a0b000 	mov	fp, r0
  5b2138:	e1a00009 	mov	r0, r9
  5b213c:	eb13aef3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2140:	e1a0000b 	mov	r0, fp
  5b2144:	e1a01009 	mov	r1, r9
  5b2148:	eb13b2ee 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b214c:	e1a00009 	mov	r0, r9
  5b2150:	eb13b23b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2154:	e155000a 	cmp	r5, sl
  5b2158:	0a00013c 	beq	5b2650 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcb8>
  5b215c:	e59aa000 	ldr	sl, [sl]
  5b2160:	e155000a 	cmp	r5, sl
  5b2164:	0a000139 	beq	5b2650 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcb8>
  5b2168:	e59a3008 	ldr	r3, [sl, #8]
  5b216c:	e3530000 	cmp	r3, #0	; 0x0
  5b2170:	0a00000c 	beq	5b21a8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x810>
  5b2174:	e5931004 	ldr	r1, [r3, #4]
  5b2178:	e1a00006 	mov	r0, r6
  5b217c:	eb13b74c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2180:	e28d9e1a 	add	r9, sp, #416	; 0x1a0
  5b2184:	e3a01000 	mov	r1, #0	; 0x0
  5b2188:	e1a0b000 	mov	fp, r0
  5b218c:	e1a00009 	mov	r0, r9
  5b2190:	eb13aede 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2194:	e1a0000b 	mov	r0, fp
  5b2198:	e1a01009 	mov	r1, r9
  5b219c:	eb13b2d9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b21a0:	e1a00009 	mov	r0, r9
  5b21a4:	eb13b226 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b21a8:	e155000a 	cmp	r5, sl
  5b21ac:	0a000125 	beq	5b2648 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcb0>
  5b21b0:	e59aa000 	ldr	sl, [sl]
  5b21b4:	e155000a 	cmp	r5, sl
  5b21b8:	0a000122 	beq	5b2648 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xcb0>
  5b21bc:	e59a3008 	ldr	r3, [sl, #8]
  5b21c0:	e3530000 	cmp	r3, #0	; 0x0
  5b21c4:	0a00000c 	beq	5b21fc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x864>
  5b21c8:	e5931004 	ldr	r1, [r3, #4]
  5b21cc:	e1a00006 	mov	r0, r6
  5b21d0:	eb13b737 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b21d4:	e28d9e19 	add	r9, sp, #400	; 0x190
  5b21d8:	e3a01000 	mov	r1, #0	; 0x0
  5b21dc:	e1a0b000 	mov	fp, r0
  5b21e0:	e1a00009 	mov	r0, r9
  5b21e4:	eb13aec9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b21e8:	e1a0000b 	mov	r0, fp
  5b21ec:	e1a01009 	mov	r1, r9
  5b21f0:	eb13b2c4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b21f4:	e1a00009 	mov	r0, r9
  5b21f8:	eb13b211 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b21fc:	e155000a 	cmp	r5, sl
  5b2200:	0a00010e 	beq	5b2640 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xca8>
  5b2204:	e59aa000 	ldr	sl, [sl]
  5b2208:	e155000a 	cmp	r5, sl
  5b220c:	0a00010b 	beq	5b2640 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xca8>
  5b2210:	e59a3008 	ldr	r3, [sl, #8]
  5b2214:	e3530000 	cmp	r3, #0	; 0x0
  5b2218:	0a00000c 	beq	5b2250 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x8b8>
  5b221c:	e5931004 	ldr	r1, [r3, #4]
  5b2220:	e1a00006 	mov	r0, r6
  5b2224:	eb13b722 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2228:	e28d9d06 	add	r9, sp, #384	; 0x180
  5b222c:	e3a01000 	mov	r1, #0	; 0x0
  5b2230:	e1a0b000 	mov	fp, r0
  5b2234:	e1a00009 	mov	r0, r9
  5b2238:	eb13aeb4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b223c:	e1a0000b 	mov	r0, fp
  5b2240:	e1a01009 	mov	r1, r9
  5b2244:	eb13b2af 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2248:	e1a00009 	mov	r0, r9
  5b224c:	eb13b1fc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2250:	e155000a 	cmp	r5, sl
  5b2254:	0a0000f7 	beq	5b2638 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xca0>
  5b2258:	e59aa000 	ldr	sl, [sl]
  5b225c:	e155000a 	cmp	r5, sl
  5b2260:	0a0000f4 	beq	5b2638 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xca0>
  5b2264:	e59a3008 	ldr	r3, [sl, #8]
  5b2268:	e3530000 	cmp	r3, #0	; 0x0
  5b226c:	0a00000c 	beq	5b22a4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x90c>
  5b2270:	e5931004 	ldr	r1, [r3, #4]
  5b2274:	e1a00006 	mov	r0, r6
  5b2278:	eb13b70d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b227c:	e28d9e17 	add	r9, sp, #368	; 0x170
  5b2280:	e3a01000 	mov	r1, #0	; 0x0
  5b2284:	e1a0b000 	mov	fp, r0
  5b2288:	e1a00009 	mov	r0, r9
  5b228c:	eb13ae9f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2290:	e1a0000b 	mov	r0, fp
  5b2294:	e1a01009 	mov	r1, r9
  5b2298:	eb13b29a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b229c:	e1a00009 	mov	r0, r9
  5b22a0:	eb13b1e7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b22a4:	e155000a 	cmp	r5, sl
  5b22a8:	0a000012 	beq	5b22f8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x960>
  5b22ac:	e59a3000 	ldr	r3, [sl]
  5b22b0:	e1550003 	cmp	r5, r3
  5b22b4:	0a00000f 	beq	5b22f8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x960>
  5b22b8:	e5933008 	ldr	r3, [r3, #8]
  5b22bc:	e3530000 	cmp	r3, #0	; 0x0
  5b22c0:	0a00000c 	beq	5b22f8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x960>
  5b22c4:	e5931004 	ldr	r1, [r3, #4]
  5b22c8:	e1a00006 	mov	r0, r6
  5b22cc:	eb13b6f8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b22d0:	e28d5e16 	add	r5, sp, #352	; 0x160
  5b22d4:	e3a01000 	mov	r1, #0	; 0x0
  5b22d8:	e1a0a000 	mov	sl, r0
  5b22dc:	e1a00005 	mov	r0, r5
  5b22e0:	eb13ae8a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b22e4:	e1a0000a 	mov	r0, sl
  5b22e8:	e1a01005 	mov	r1, r5
  5b22ec:	eb13b285 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b22f0:	e1a00005 	mov	r0, r5
  5b22f4:	eb13b1d2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b22f8:	e59f14b4 	ldr	r1, [pc, #1204]	; 5b27b4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe1c>
  5b22fc:	e3a05000 	mov	r5, #0	; 0x0
  5b2300:	e59d0008 	ldr	r0, [sp, #8]
  5b2304:	e08f1001 	add	r1, pc, r1
  5b2308:	eb13b6e9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b230c:	e1a01006 	mov	r1, r6
  5b2310:	eb13b27c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2314:	e59d300c 	ldr	r3, [sp, #12]
  5b2318:	e59d1008 	ldr	r1, [sp, #8]
  5b231c:	e2830008 	add	r0, r3, #8	; 0x8
  5b2320:	eb13d1cf 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5b2324:	e3a0000c 	mov	r0, #12	; 0xc
  5b2328:	ebf768cb 	bl	38c65c <_Znwj>
  5b232c:	e59f2484 	ldr	r2, [pc, #1156]	; 5b27b8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe20>
  5b2330:	e59f1484 	ldr	r1, [pc, #1156]	; 5b27bc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe24>
  5b2334:	e7942002 	ldr	r2, [r4, r2]
  5b2338:	e08f1001 	add	r1, pc, r1
  5b233c:	e282200c 	add	r2, r2, #12	; 0xc
  5b2340:	e1a03000 	mov	r3, r0
  5b2344:	e59d0014 	ldr	r0, [sp, #20]
  5b2348:	e5835000 	str	r5, [r3]
  5b234c:	e5835004 	str	r5, [r3, #4]
  5b2350:	e5832008 	str	r2, [r3, #8]
  5b2354:	e58d3328 	str	r3, [sp, #808]
  5b2358:	eb12f1f4 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  5b235c:	e59f145c 	ldr	r1, [pc, #1116]	; 5b27c0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe28>
  5b2360:	e08f1001 	add	r1, pc, r1
  5b2364:	e590a004 	ldr	sl, [r0, #4]
  5b2368:	e1a0000a 	mov	r0, sl
  5b236c:	ebf6f9b1 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b2370:	e1500005 	cmp	r0, r5
  5b2374:	0a0000ab 	beq	5b2628 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xc90>
  5b2378:	e59f1444 	ldr	r1, [pc, #1092]	; 5b27c4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe2c>
  5b237c:	e1a0000a 	mov	r0, sl
  5b2380:	e08f1001 	add	r1, pc, r1
  5b2384:	ebf6f9ab 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b2388:	e1500005 	cmp	r0, r5
  5b238c:	0a0000a5 	beq	5b2628 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xc90>
  5b2390:	e59d3328 	ldr	r3, [sp, #808]
  5b2394:	e5835004 	str	r5, [r3, #4]
  5b2398:	e59d3328 	ldr	r3, [sp, #808]
  5b239c:	e59d232c 	ldr	r2, [sp, #812]
  5b23a0:	e5832000 	str	r2, [r3]
  5b23a4:	e59d3328 	ldr	r3, [sp, #808]
  5b23a8:	e5933004 	ldr	r3, [r3, #4]
  5b23ac:	e3530002 	cmp	r3, #2	; 0x2
  5b23b0:	0a0000c5 	beq	5b26cc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xd34>
  5b23b4:	e5d73120 	ldrb	r3, [r7, #288]
  5b23b8:	e3530000 	cmp	r3, #0	; 0x0
  5b23bc:	0a000071 	beq	5b2588 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xbf0>
  5b23c0:	e28d5e2e 	add	r5, sp, #736	; 0x2e0
  5b23c4:	e3a01000 	mov	r1, #0	; 0x0
  5b23c8:	e1a00005 	mov	r0, r5
  5b23cc:	e28dbd05 	add	fp, sp, #320	; 0x140
  5b23d0:	eb13ae1a 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  5b23d4:	e59f13ec 	ldr	r1, [pc, #1004]	; 5b27c8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe30>
  5b23d8:	e1a00005 	mov	r0, r5
  5b23dc:	e28d9e13 	add	r9, sp, #304	; 0x130
  5b23e0:	e08f1001 	add	r1, pc, r1
  5b23e4:	e28dae12 	add	sl, sp, #288	; 0x120
  5b23e8:	eb13b6b1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b23ec:	e28d3e11 	add	r3, sp, #272	; 0x110
  5b23f0:	e58d3010 	str	r3, [sp, #16]
  5b23f4:	e28d3c01 	add	r3, sp, #256	; 0x100
  5b23f8:	e58d3014 	str	r3, [sp, #20]
  5b23fc:	e28d30f0 	add	r3, sp, #240	; 0xf0
  5b2400:	e58d3018 	str	r3, [sp, #24]
  5b2404:	e59d3328 	ldr	r3, [sp, #808]
  5b2408:	e5931004 	ldr	r1, [r3, #4]
  5b240c:	e1a02000 	mov	r2, r0
  5b2410:	e1a0000b 	mov	r0, fp
  5b2414:	e58d2004 	str	r2, [sp, #4]
  5b2418:	eb13ae3c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b241c:	e59d2004 	ldr	r2, [sp, #4]
  5b2420:	e1a0100b 	mov	r1, fp
  5b2424:	e1a00002 	mov	r0, r2
  5b2428:	eb13b236 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b242c:	e1a0000b 	mov	r0, fp
  5b2430:	eb13b183 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2434:	e59f1390 	ldr	r1, [pc, #912]	; 5b27cc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe34>
  5b2438:	e1a00005 	mov	r0, r5
  5b243c:	e08f1001 	add	r1, pc, r1
  5b2440:	eb13b69b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2444:	e59d1008 	ldr	r1, [sp, #8]
  5b2448:	eb13b22e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b244c:	e59f137c 	ldr	r1, [pc, #892]	; 5b27d0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe38>
  5b2450:	e1a00005 	mov	r0, r5
  5b2454:	e08f1001 	add	r1, pc, r1
  5b2458:	eb13b695 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b245c:	e59f3370 	ldr	r3, [pc, #880]	; 5b27d4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe3c>
  5b2460:	e7943003 	ldr	r3, [r4, r3]
  5b2464:	e5931000 	ldr	r1, [r3]
  5b2468:	e1a0b000 	mov	fp, r0
  5b246c:	e1a00009 	mov	r0, r9
  5b2470:	eb13ae26 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2474:	e1a01009 	mov	r1, r9
  5b2478:	e1a0000b 	mov	r0, fp
  5b247c:	eb13b221 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2480:	e1a00009 	mov	r0, r9
  5b2484:	eb13b16e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2488:	e59f1348 	ldr	r1, [pc, #840]	; 5b27d8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe40>
  5b248c:	e1a00005 	mov	r0, r5
  5b2490:	e08f1001 	add	r1, pc, r1
  5b2494:	eb13b686 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2498:	e597108c 	ldr	r1, [r7, #140]
  5b249c:	e1a09000 	mov	r9, r0
  5b24a0:	e1a0000a 	mov	r0, sl
  5b24a4:	eb13ae19 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b24a8:	e1a0100a 	mov	r1, sl
  5b24ac:	e1a00009 	mov	r0, r9
  5b24b0:	eb13b214 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b24b4:	e1a0000a 	mov	r0, sl
  5b24b8:	eb13b161 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b24bc:	e59f1318 	ldr	r1, [pc, #792]	; 5b27dc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe44>
  5b24c0:	e1a00005 	mov	r0, r5
  5b24c4:	e08f1001 	add	r1, pc, r1
  5b24c8:	eb13b679 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b24cc:	e1a0a000 	mov	sl, r0
  5b24d0:	e2870008 	add	r0, r7, #8	; 0x8
  5b24d4:	ebf94c0e 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5b24d8:	e1a01000 	mov	r1, r0
  5b24dc:	e59d0010 	ldr	r0, [sp, #16]
  5b24e0:	eb13ae0a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b24e4:	e59d1010 	ldr	r1, [sp, #16]
  5b24e8:	e1a0000a 	mov	r0, sl
  5b24ec:	eb13b205 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b24f0:	e59d0010 	ldr	r0, [sp, #16]
  5b24f4:	eb13b152 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b24f8:	e59f12e0 	ldr	r1, [pc, #736]	; 5b27e0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe48>
  5b24fc:	e1a00005 	mov	r0, r5
  5b2500:	e08f1001 	add	r1, pc, r1
  5b2504:	eb13b66a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2508:	e1a0a000 	mov	sl, r0
  5b250c:	e2870014 	add	r0, r7, #20	; 0x14
  5b2510:	ebf94bff 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  5b2514:	e1a01000 	mov	r1, r0
  5b2518:	e59d0014 	ldr	r0, [sp, #20]
  5b251c:	eb13adfb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b2520:	e59d1014 	ldr	r1, [sp, #20]
  5b2524:	e1a0000a 	mov	r0, sl
  5b2528:	eb13b1f6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b252c:	e59d0014 	ldr	r0, [sp, #20]
  5b2530:	eb13b143 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2534:	e59f12a8 	ldr	r1, [pc, #680]	; 5b27e4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe4c>
  5b2538:	e1a00005 	mov	r0, r5
  5b253c:	e08f1001 	add	r1, pc, r1
  5b2540:	eb13b65b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2544:	e1a0a000 	mov	sl, r0
  5b2548:	e2870020 	add	r0, r7, #32	; 0x20
  5b254c:	ebf94bf5 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  5b2550:	e1a01000 	mov	r1, r0
  5b2554:	e59d0018 	ldr	r0, [sp, #24]
  5b2558:	eb13adec 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b255c:	e59d1018 	ldr	r1, [sp, #24]
  5b2560:	e1a0000a 	mov	r0, sl
  5b2564:	eb13b1e7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2568:	e59d0018 	ldr	r0, [sp, #24]
  5b256c:	eb13b134 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2570:	e1a00007 	mov	r0, r7
  5b2574:	e1a01005 	mov	r1, r5
  5b2578:	e3a02001 	mov	r2, #1	; 0x1
  5b257c:	eb19f9be 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  5b2580:	e1a00005 	mov	r0, r5
  5b2584:	eb13b12e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2588:	e59d300c 	ldr	r3, [sp, #12]
  5b258c:	e28d0e32 	add	r0, sp, #800	; 0x320
  5b2590:	e59da328 	ldr	sl, [sp, #808]
  5b2594:	e2875048 	add	r5, r7, #72	; 0x48
  5b2598:	e283100c 	add	r1, r3, #12	; 0xc
  5b259c:	eb1ae2dd 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5b25a0:	e59d9320 	ldr	r9, [sp, #800]
  5b25a4:	e28aa008 	add	sl, sl, #8	; 0x8
  5b25a8:	e1a00009 	mov	r0, r9
  5b25ac:	ebf6f7ec 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b25b0:	e1a01009 	mov	r1, r9
  5b25b4:	e1a02000 	mov	r2, r0
  5b25b8:	e1a0000a 	mov	r0, sl
  5b25bc:	eb1af5f1 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5b25c0:	e59d0320 	ldr	r0, [sp, #800]
  5b25c4:	e28d1e33 	add	r1, sp, #816	; 0x330
  5b25c8:	e240000c 	sub	r0, r0, #12	; 0xc
  5b25cc:	eb1aee69 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5b25d0:	e1a00005 	mov	r0, r5
  5b25d4:	eb0d10ec 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  5b25d8:	e5972040 	ldr	r2, [r7, #64]
  5b25dc:	e5973038 	ldr	r3, [r7, #56]
  5b25e0:	e2422004 	sub	r2, r2, #4	; 0x4
  5b25e4:	e1530002 	cmp	r3, r2
  5b25e8:	0a000060 	beq	5b2770 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xdd8>
  5b25ec:	e3530000 	cmp	r3, #0	; 0x0
  5b25f0:	159d2328 	ldrne	r2, [sp, #808]
  5b25f4:	15832000 	strne	r2, [r3]
  5b25f8:	15973038 	ldrne	r3, [r7, #56]
  5b25fc:	e2833004 	add	r3, r3, #4	; 0x4
  5b2600:	e5873038 	str	r3, [r7, #56]
  5b2604:	e1a00005 	mov	r0, r5
  5b2608:	eb0d10e3 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  5b260c:	e1a00006 	mov	r0, r6
  5b2610:	eb13b10b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2614:	e59d0008 	ldr	r0, [sp, #8]
  5b2618:	eb13b109 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b261c:	e59d000c 	ldr	r0, [sp, #12]
  5b2620:	eb1adc8e 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b2624:	eafffd02 	b	5b1a34 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x9c>
  5b2628:	e59d3328 	ldr	r3, [sp, #808]
  5b262c:	e3a02002 	mov	r2, #2	; 0x2
  5b2630:	e5832004 	str	r2, [r3, #4]
  5b2634:	eaffff57 	b	5b2398 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xa00>
  5b2638:	e1a0a005 	mov	sl, r5
  5b263c:	eaffff18 	b	5b22a4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x90c>
  5b2640:	e1a0a005 	mov	sl, r5
  5b2644:	eaffff01 	b	5b2250 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x8b8>
  5b2648:	e1a0a005 	mov	sl, r5
  5b264c:	eafffeea 	b	5b21fc <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x864>
  5b2650:	e1a0a005 	mov	sl, r5
  5b2654:	eafffed3 	b	5b21a8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x810>
  5b2658:	e1a0a005 	mov	sl, r5
  5b265c:	eafffebc 	b	5b2154 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x7bc>
  5b2660:	e1a0a005 	mov	sl, r5
  5b2664:	eafffea5 	b	5b2100 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x768>
  5b2668:	e1a0a005 	mov	sl, r5
  5b266c:	eafffe8e 	b	5b20ac <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x714>
  5b2670:	e1a0a005 	mov	sl, r5
  5b2674:	eafffe77 	b	5b2058 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x6c0>
  5b2678:	e1a0a005 	mov	sl, r5
  5b267c:	eafffe60 	b	5b2004 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x66c>
  5b2680:	e1a0a005 	mov	sl, r5
  5b2684:	eafffe49 	b	5b1fb0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x618>
  5b2688:	e1a0a005 	mov	sl, r5
  5b268c:	eafffe32 	b	5b1f5c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x5c4>
  5b2690:	e1a0a005 	mov	sl, r5
  5b2694:	eafffe1b 	b	5b1f08 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x570>
  5b2698:	e1a0a005 	mov	sl, r5
  5b269c:	eafffe04 	b	5b1eb4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x51c>
  5b26a0:	e1a0a005 	mov	sl, r5
  5b26a4:	eafffded 	b	5b1e60 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x4c8>
  5b26a8:	e1a0a005 	mov	sl, r5
  5b26ac:	eafffdd6 	b	5b1e0c <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x474>
  5b26b0:	e1a0a005 	mov	sl, r5
  5b26b4:	eafffdbf 	b	5b1db8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x420>
  5b26b8:	e1a0a005 	mov	sl, r5
  5b26bc:	eafffda7 	b	5b1d60 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x3c8>
  5b26c0:	e59d000c 	ldr	r0, [sp, #12]
  5b26c4:	eb1adc65 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b26c8:	eafffcd9 	b	5b1a34 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0x9c>
  5b26cc:	e59f1114 	ldr	r1, [pc, #276]	; 5b27e8 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe50>
  5b26d0:	e1a00006 	mov	r0, r6
  5b26d4:	e28dae15 	add	sl, sp, #336	; 0x150
  5b26d8:	e28d5fc9 	add	r5, sp, #804	; 0x324
  5b26dc:	e08f1001 	add	r1, pc, r1
  5b26e0:	eb13b5f3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b26e4:	e3a01000 	mov	r1, #0	; 0x0
  5b26e8:	e1a09000 	mov	r9, r0
  5b26ec:	e1a0000a 	mov	r0, sl
  5b26f0:	eb13ad86 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5b26f4:	e1a0100a 	mov	r1, sl
  5b26f8:	e1a00009 	mov	r0, r9
  5b26fc:	eb13b181 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2700:	e1a0000a 	mov	r0, sl
  5b2704:	eb13b0ce 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5b2708:	e59f10dc 	ldr	r1, [pc, #220]	; 5b27ec <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe54>
  5b270c:	e59d0008 	ldr	r0, [sp, #8]
  5b2710:	e08f1001 	add	r1, pc, r1
  5b2714:	eb13b5e6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5b2718:	e1a01006 	mov	r1, r6
  5b271c:	eb13b179 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5b2720:	e59f10c8 	ldr	r1, [pc, #200]	; 5b27f0 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xe58>
  5b2724:	e28d2fcd 	add	r2, sp, #820	; 0x334
  5b2728:	e1a00005 	mov	r0, r5
  5b272c:	e08f1001 	add	r1, pc, r1
  5b2730:	eb1af079 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5b2734:	e59d300c 	ldr	r3, [sp, #12]
  5b2738:	e1a01005 	mov	r1, r5
  5b273c:	e283000c 	add	r0, r3, #12	; 0xc
  5b2740:	eb1ad275 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  5b2744:	e1a00005 	mov	r0, r5
  5b2748:	eb1af149 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  5b274c:	e59d300c 	ldr	r3, [sp, #12]
  5b2750:	e3a01000 	mov	r1, #0	; 0x0
  5b2754:	e2830034 	add	r0, r3, #52	; 0x34
  5b2758:	eb1a580d 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5b275c:	e59d300c 	ldr	r3, [sp, #12]
  5b2760:	e59d1008 	ldr	r1, [sp, #8]
  5b2764:	e2830008 	add	r0, r3, #8	; 0x8
  5b2768:	eb13d0bd 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5b276c:	eaffff10 	b	5b23b4 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xa1c>
  5b2770:	e2870020 	add	r0, r7, #32	; 0x20
  5b2774:	e28d1fca 	add	r1, sp, #808	; 0x328
  5b2778:	ebf975e3 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  5b277c:	eaffffa0 	b	5b2604 <_Z23NativeHighlightShopItemRKN7gameswf12FunctionCallE+0xc6c>
  5b2780:	008d3af8 	.word	0x008d3af8
  5b2784:	000047e0 	.word	0x000047e0
  5b2788:	000044d0 	.word	0x000044d0
  5b278c:	00795048 	.word	0x00795048
  5b2790:	00795048 	.word	0x00795048
  5b2794:	007e3658 	.word	0x007e3658
  5b2798:	00003748 	.word	0x00003748
  5b279c:	00801478 	.word	0x00801478
  5b27a0:	007b32b4 	.word	0x007b32b4
  5b27a4:	00778760 	.word	0x00778760
  5b27a8:	00778744 	.word	0x00778744
  5b27ac:	00778740 	.word	0x00778740
  5b27b0:	007deb04 	.word	0x007deb04
  5b27b4:	007ebcb4 	.word	0x007ebcb4
  5b27b8:	00004b4c 	.word	0x00004b4c
  5b27bc:	00778020 	.word	0x00778020
  5b27c0:	007de844 	.word	0x007de844
  5b27c4:	00777fe4 	.word	0x00777fe4
  5b27c8:	00777f94 	.word	0x00777f94
  5b27cc:	007fc7f4 	.word	0x007fc7f4
  5b27d0:	00777f2c 	.word	0x00777f2c
  5b27d4:	000012c8 	.word	0x000012c8
  5b27d8:	00777efc 	.word	0x00777efc
  5b27dc:	00777ed8 	.word	0x00777ed8
  5b27e0:	00777eb4 	.word	0x00777eb4
  5b27e4:	00777e94 	.word	0x00777e94
  5b27e8:	00777c90 	.word	0x00777c90
  5b27ec:	007eb8a8 	.word	0x007eb8a8
  5b27f0:	007c1db8 	.word	0x007c1db8
