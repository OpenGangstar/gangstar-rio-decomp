/* _Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE
 * NativeCheatForDevGetItems(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10177
 * Address: 0x005a3978  Size: 0x4f8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10177
 * Status: analysis listing
 */

005a3978 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE>:
  5a3978:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a397c:	e59f94bc 	ldr	r9, [pc, #1212]	; 5a3e40 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4c8>
  5a3980:	e59f34bc 	ldr	r3, [pc, #1212]	; 5a3e44 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4cc>
  5a3984:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  5a3988:	e08f9009 	add	r9, pc, r9
  5a398c:	e59f14b4 	ldr	r1, [pc, #1204]	; 5a3e48 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4d0>
  5a3990:	e7992003 	ldr	r2, [r9, r3]
  5a3994:	e7993001 	ldr	r3, [r9, r1]
  5a3998:	e58d1008 	str	r1, [sp, #8]
  5a399c:	e5d22000 	ldrb	r2, [r2]
  5a39a0:	e5933000 	ldr	r3, [r3]
  5a39a4:	e3520000 	cmp	r2, #0	; 0x0
  5a39a8:	e58d30cc 	str	r3, [sp, #204]
  5a39ac:	0a000107 	beq	5a3dd0 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x458>
  5a39b0:	e5903014 	ldr	r3, [r0, #20]
  5a39b4:	e590200c 	ldr	r2, [r0, #12]
  5a39b8:	e0833083 	add	r3, r3, r3, lsl #1
  5a39bc:	e5922000 	ldr	r2, [r2]
  5a39c0:	e1a03103 	lsl	r3, r3, #2
  5a39c4:	e0821003 	add	r1, r2, r3
  5a39c8:	e19230d3 	ldrsb	r3, [r2, r3]
  5a39cc:	e3530005 	cmp	r3, #5	; 0x5
  5a39d0:	13a02000 	movne	r2, #0	; 0x0
  5a39d4:	158d2004 	strne	r2, [sp, #4]
  5a39d8:	05911004 	ldreq	r1, [r1, #4]
  5a39dc:	058d1004 	streq	r1, [sp, #4]
  5a39e0:	ebf7b53d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a39e4:	e5902010 	ldr	r2, [r0, #16]
  5a39e8:	e5903014 	ldr	r3, [r0, #20]
  5a39ec:	e0622003 	rsb	r2, r2, r3
  5a39f0:	e1b02122 	lsrs	r2, r2, #2
  5a39f4:	0a000013 	beq	5a3a48 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xd0>
  5a39f8:	e5137004 	ldr	r7, [r3, #-4]
  5a39fc:	e3570000 	cmp	r7, #0	; 0x0
  5a3a00:	0a000010 	beq	5a3a48 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xd0>
  5a3a04:	e5973000 	ldr	r3, [r7]
  5a3a08:	e1a00007 	mov	r0, r7
  5a3a0c:	e1a0e00f 	mov	lr, pc
  5a3a10:	e593f008 	ldr	pc, [r3, #8]
  5a3a14:	e3500000 	cmp	r0, #0	; 0x0
  5a3a18:	0a00000a 	beq	5a3a48 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xd0>
  5a3a1c:	e59f2428 	ldr	r2, [pc, #1064]	; 5a3e4c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4d4>
  5a3a20:	e7993002 	ldr	r3, [r9, r2]
  5a3a24:	e1500003 	cmp	r0, r3
  5a3a28:	1a000003 	bne	5a3a3c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xc4>
  5a3a2c:	ea000006 	b	5a3a4c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xd4>
  5a3a30:	e7993002 	ldr	r3, [r9, r2]
  5a3a34:	e1500003 	cmp	r0, r3
  5a3a38:	0a000003 	beq	5a3a4c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xd4>
  5a3a3c:	e5900004 	ldr	r0, [r0, #4]
  5a3a40:	e3500000 	cmp	r0, #0	; 0x0
  5a3a44:	1afffff9 	bne	5a3a30 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0xb8>
  5a3a48:	e3a07000 	mov	r7, #0	; 0x0
  5a3a4c:	e59f33fc 	ldr	r3, [pc, #1020]	; 5a3e50 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4d8>
  5a3a50:	e59d0004 	ldr	r0, [sp, #4]
  5a3a54:	e58d3018 	str	r3, [sp, #24]
  5a3a58:	ebffd608 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5a3a5c:	e59f33f0 	ldr	r3, [pc, #1008]	; 5a3e54 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4dc>
  5a3a60:	e08f2003 	add	r2, pc, r3
  5a3a64:	e59f33ec 	ldr	r3, [pc, #1004]	; 5a3e58 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4e0>
  5a3a68:	e1a0b002 	mov	fp, r2
  5a3a6c:	e08f3003 	add	r3, pc, r3
  5a3a70:	e58d300c 	str	r3, [sp, #12]
  5a3a74:	e59f33e0 	ldr	r3, [pc, #992]	; 5a3e5c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4e4>
  5a3a78:	e08f3003 	add	r3, pc, r3
  5a3a7c:	e58d3010 	str	r3, [sp, #16]
  5a3a80:	e59f33d8 	ldr	r3, [pc, #984]	; 5a3e60 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4e8>
  5a3a84:	e5975004 	ldr	r5, [r7, #4]
  5a3a88:	e08f3003 	add	r3, pc, r3
  5a3a8c:	e58d901c 	str	r9, [sp, #28]
  5a3a90:	e58d3014 	str	r3, [sp, #20]
  5a3a94:	ea000063 	b	5a3c28 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x2b0>
  5a3a98:	e1a00005 	mov	r0, r5
  5a3a9c:	ebf85d91 	bl	3bb0e8 <_ZNK13DevPayToCheat4isOnEv>
  5a3aa0:	e3500000 	cmp	r0, #0	; 0x0
  5a3aa4:	0a0000d0 	beq	5a3dec <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x474>
  5a3aa8:	e59f13b4 	ldr	r1, [pc, #948]	; 5a3e64 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4ec>
  5a3aac:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a3ab0:	e59f23b0 	ldr	r2, [pc, #944]	; 5a3e68 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4f0>
  5a3ab4:	e1a00006 	mov	r0, r6
  5a3ab8:	e08f1001 	add	r1, pc, r1
  5a3abc:	e5953004 	ldr	r3, [r5, #4]
  5a3ac0:	e08f2002 	add	r2, pc, r2
  5a3ac4:	ebf735d0 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a3ac8:	e5943000 	ldr	r3, [r4]
  5a3acc:	e28da090 	add	sl, sp, #144	; 0x90
  5a3ad0:	e1a0000a 	mov	r0, sl
  5a3ad4:	e3a0100a 	mov	r1, #10	; 0xa
  5a3ad8:	e28d802c 	add	r8, sp, #44	; 0x2c
  5a3adc:	e593901c 	ldr	r9, [r3, #28]
  5a3ae0:	e3a03001 	mov	r3, #1	; 0x1
  5a3ae4:	e5cd3090 	strb	r3, [sp, #144]
  5a3ae8:	e3a03000 	mov	r3, #0	; 0x0
  5a3aec:	e5cd3091 	strb	r3, [sp, #145]
  5a3af0:	eb0f8ccc 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a3af4:	e1dd39d0 	ldrsb	r3, [sp, #144]
  5a3af8:	e3a0100b 	mov	r1, #11	; 0xb
  5a3afc:	e59d2010 	ldr	r2, [sp, #16]
  5a3b00:	e3730001 	cmn	r3, #1	; 0x1
  5a3b04:	128a0001 	addne	r0, sl, #1	; 0x1
  5a3b08:	059d009c 	ldreq	r0, [sp, #156]
  5a3b0c:	eb0f9a27 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a3b10:	e59d30a0 	ldr	r3, [sp, #160]
  5a3b14:	e3e02000 	mvn	r2, #0	; 0x0
  5a3b18:	e1a01006 	mov	r1, r6
  5a3b1c:	e7d73012 	bfi	r3, r2, #0, #24
  5a3b20:	e1a00008 	mov	r0, r8
  5a3b24:	e58d30a0 	str	r3, [sp, #160]
  5a3b28:	e3a02000 	mov	r2, #0	; 0x0
  5a3b2c:	e1a03c23 	lsr	r3, r3, #24
  5a3b30:	e5cd202d 	strb	r2, [sp, #45]
  5a3b34:	e7c0301f 	bfc	r3, #0, #1
  5a3b38:	e5cd202c 	strb	r2, [sp, #44]
  5a3b3c:	e5cd30a3 	strb	r3, [sp, #163]
  5a3b40:	eb11d5d9 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a3b44:	e1a0100a 	mov	r1, sl
  5a3b48:	e1a02008 	mov	r2, r8
  5a3b4c:	e1a00004 	mov	r0, r4
  5a3b50:	e12fff39 	blx	r9
  5a3b54:	e1a00008 	mov	r0, r8
  5a3b58:	eb11d35a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3b5c:	e1dd39d0 	ldrsb	r3, [sp, #144]
  5a3b60:	e3730001 	cmn	r3, #1	; 0x1
  5a3b64:	0a0000b0 	beq	5a3e2c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4b4>
  5a3b68:	e5943000 	ldr	r3, [r4]
  5a3b6c:	e28d60b8 	add	r6, sp, #184	; 0xb8
  5a3b70:	e1a00006 	mov	r0, r6
  5a3b74:	e3a01005 	mov	r1, #5	; 0x5
  5a3b78:	e28d8044 	add	r8, sp, #68	; 0x44
  5a3b7c:	e593a01c 	ldr	sl, [r3, #28]
  5a3b80:	e3a03001 	mov	r3, #1	; 0x1
  5a3b84:	e5cd30b8 	strb	r3, [sp, #184]
  5a3b88:	e3a03000 	mov	r3, #0	; 0x0
  5a3b8c:	e5cd30b9 	strb	r3, [sp, #185]
  5a3b90:	eb0f8ca4 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a3b94:	e1dd3bd8 	ldrsb	r3, [sp, #184]
  5a3b98:	e3a01006 	mov	r1, #6	; 0x6
  5a3b9c:	e59f22c8 	ldr	r2, [pc, #712]	; 5a3e6c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4f4>
  5a3ba0:	e3730001 	cmn	r3, #1	; 0x1
  5a3ba4:	12860001 	addne	r0, r6, #1	; 0x1
  5a3ba8:	e08f2002 	add	r2, pc, r2
  5a3bac:	059d00c4 	ldreq	r0, [sp, #196]
  5a3bb0:	eb0f99fe 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a3bb4:	e59d30c8 	ldr	r3, [sp, #200]
  5a3bb8:	e3e02000 	mvn	r2, #0	; 0x0
  5a3bbc:	e1a01006 	mov	r1, r6
  5a3bc0:	e7d73012 	bfi	r3, r2, #0, #24
  5a3bc4:	e58d30c8 	str	r3, [sp, #200]
  5a3bc8:	e1a02008 	mov	r2, r8
  5a3bcc:	e3a0c001 	mov	ip, #1	; 0x1
  5a3bd0:	e1a03c23 	lsr	r3, r3, #24
  5a3bd4:	e1a00004 	mov	r0, r4
  5a3bd8:	e7c0301f 	bfc	r3, #0, #1
  5a3bdc:	e5cd30cb 	strb	r3, [sp, #203]
  5a3be0:	e5d5300d 	ldrb	r3, [r5, #13]
  5a3be4:	e5cdc044 	strb	ip, [sp, #68]
  5a3be8:	e3a0c000 	mov	ip, #0	; 0x0
  5a3bec:	e5cdc045 	strb	ip, [sp, #69]
  5a3bf0:	e5cd3048 	strb	r3, [sp, #72]
  5a3bf4:	e12fff3a 	blx	sl
  5a3bf8:	e1a00008 	mov	r0, r8
  5a3bfc:	eb11d331 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3c00:	e1dd3bd8 	ldrsb	r3, [sp, #184]
  5a3c04:	e3730001 	cmn	r3, #1	; 0x1
  5a3c08:	0a000083 	beq	5a3e1c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4a4>
  5a3c0c:	e28d4050 	add	r4, sp, #80	; 0x50
  5a3c10:	e59d0004 	ldr	r0, [sp, #4]
  5a3c14:	e1a01004 	mov	r1, r4
  5a3c18:	e2855014 	add	r5, r5, #20	; 0x14
  5a3c1c:	eb0f6d53 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a3c20:	e1a00004 	mov	r0, r4
  5a3c24:	eb11d327 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3c28:	e5973008 	ldr	r3, [r7, #8]
  5a3c2c:	e1530005 	cmp	r3, r5
  5a3c30:	0a000064 	beq	5a3dc8 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x450>
  5a3c34:	e3a01000 	mov	r1, #0	; 0x0
  5a3c38:	e3a0003c 	mov	r0, #60	; 0x3c
  5a3c3c:	eb0f8c07 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a3c40:	e3a01000 	mov	r1, #0	; 0x0
  5a3c44:	e1a04000 	mov	r4, r0
  5a3c48:	eb109b96 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5a3c4c:	e3540000 	cmp	r4, #0	; 0x0
  5a3c50:	e3a03005 	mov	r3, #5	; 0x5
  5a3c54:	e58d4054 	str	r4, [sp, #84]
  5a3c58:	e5cd3050 	strb	r3, [sp, #80]
  5a3c5c:	e3a03000 	mov	r3, #0	; 0x0
  5a3c60:	e5cd3051 	strb	r3, [sp, #81]
  5a3c64:	0a000001 	beq	5a3c70 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x2f8>
  5a3c68:	e1a00004 	mov	r0, r4
  5a3c6c:	eb0f9809 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a3c70:	e5943000 	ldr	r3, [r4]
  5a3c74:	e28d807c 	add	r8, sp, #124	; 0x7c
  5a3c78:	e1a00008 	mov	r0, r8
  5a3c7c:	e3a01009 	mov	r1, #9	; 0x9
  5a3c80:	e28d6020 	add	r6, sp, #32	; 0x20
  5a3c84:	e593a01c 	ldr	sl, [r3, #28]
  5a3c88:	e3a03001 	mov	r3, #1	; 0x1
  5a3c8c:	e5cd307c 	strb	r3, [sp, #124]
  5a3c90:	e3a03000 	mov	r3, #0	; 0x0
  5a3c94:	e5cd307d 	strb	r3, [sp, #125]
  5a3c98:	eb0f8c62 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a3c9c:	e1dd37dc 	ldrsb	r3, [sp, #124]
  5a3ca0:	e3a0100a 	mov	r1, #10	; 0xa
  5a3ca4:	e1a0200b 	mov	r2, fp
  5a3ca8:	e3730001 	cmn	r3, #1	; 0x1
  5a3cac:	12880001 	addne	r0, r8, #1	; 0x1
  5a3cb0:	059d0088 	ldreq	r0, [sp, #136]
  5a3cb4:	eb0f99bd 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a3cb8:	e59d208c 	ldr	r2, [sp, #140]
  5a3cbc:	e3e03000 	mvn	r3, #0	; 0x0
  5a3cc0:	e1a00006 	mov	r0, r6
  5a3cc4:	e7d72013 	bfi	r2, r3, #0, #24
  5a3cc8:	e58d208c 	str	r2, [sp, #140]
  5a3ccc:	e3a03000 	mov	r3, #0	; 0x0
  5a3cd0:	e1a02c22 	lsr	r2, r2, #24
  5a3cd4:	e7c0201f 	bfc	r2, #0, #1
  5a3cd8:	e5cd208f 	strb	r2, [sp, #143]
  5a3cdc:	e5951008 	ldr	r1, [r5, #8]
  5a3ce0:	e5cd3021 	strb	r3, [sp, #33]
  5a3ce4:	e5cd3020 	strb	r3, [sp, #32]
  5a3ce8:	eb11d56f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a3cec:	e1a01008 	mov	r1, r8
  5a3cf0:	e1a02006 	mov	r2, r6
  5a3cf4:	e1a00004 	mov	r0, r4
  5a3cf8:	e12fff3a 	blx	sl
  5a3cfc:	e1a00006 	mov	r0, r6
  5a3d00:	eb11d2f0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3d04:	e1dd37dc 	ldrsb	r3, [sp, #124]
  5a3d08:	e3730001 	cmn	r3, #1	; 0x1
  5a3d0c:	0a00003e 	beq	5a3e0c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x494>
  5a3d10:	e5d5300c 	ldrb	r3, [r5, #12]
  5a3d14:	e3530000 	cmp	r3, #0	; 0x0
  5a3d18:	1affff5e 	bne	5a3a98 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x120>
  5a3d1c:	e5942000 	ldr	r2, [r4]
  5a3d20:	e28d80a4 	add	r8, sp, #164	; 0xa4
  5a3d24:	e1a00008 	mov	r0, r8
  5a3d28:	e3a0100a 	mov	r1, #10	; 0xa
  5a3d2c:	e28d6038 	add	r6, sp, #56	; 0x38
  5a3d30:	e592a01c 	ldr	sl, [r2, #28]
  5a3d34:	e3a02001 	mov	r2, #1	; 0x1
  5a3d38:	e5cd30a5 	strb	r3, [sp, #165]
  5a3d3c:	e5cd20a4 	strb	r2, [sp, #164]
  5a3d40:	eb0f8c38 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a3d44:	e1dd3ad4 	ldrsb	r3, [sp, #164]
  5a3d48:	e3a0100b 	mov	r1, #11	; 0xb
  5a3d4c:	e59d200c 	ldr	r2, [sp, #12]
  5a3d50:	e3730001 	cmn	r3, #1	; 0x1
  5a3d54:	12880001 	addne	r0, r8, #1	; 0x1
  5a3d58:	059d00b0 	ldreq	r0, [sp, #176]
  5a3d5c:	eb0f9993 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a3d60:	e59d20b4 	ldr	r2, [sp, #180]
  5a3d64:	e3e03000 	mvn	r3, #0	; 0x0
  5a3d68:	e1a00006 	mov	r0, r6
  5a3d6c:	e7d72013 	bfi	r2, r3, #0, #24
  5a3d70:	e58d20b4 	str	r2, [sp, #180]
  5a3d74:	e3a03000 	mov	r3, #0	; 0x0
  5a3d78:	e1a02c22 	lsr	r2, r2, #24
  5a3d7c:	e7c0201f 	bfc	r2, #0, #1
  5a3d80:	e5cd20b7 	strb	r2, [sp, #183]
  5a3d84:	e5951004 	ldr	r1, [r5, #4]
  5a3d88:	e5cd3039 	strb	r3, [sp, #57]
  5a3d8c:	e5cd3038 	strb	r3, [sp, #56]
  5a3d90:	eb11d545 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a3d94:	e1a01008 	mov	r1, r8
  5a3d98:	e1a02006 	mov	r2, r6
  5a3d9c:	e1a00004 	mov	r0, r4
  5a3da0:	e12fff3a 	blx	sl
  5a3da4:	e1a00006 	mov	r0, r6
  5a3da8:	eb11d2c6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3dac:	e1dd3ad4 	ldrsb	r3, [sp, #164]
  5a3db0:	e3730001 	cmn	r3, #1	; 0x1
  5a3db4:	1affff6b 	bne	5a3b68 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x1f0>
  5a3db8:	e59d00b0 	ldr	r0, [sp, #176]
  5a3dbc:	e59d10ac 	ldr	r1, [sp, #172]
  5a3dc0:	eb0f8b7f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3dc4:	eaffff67 	b	5a3b68 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x1f0>
  5a3dc8:	e59d901c 	ldr	r9, [sp, #28]
  5a3dcc:	e59d1008 	ldr	r1, [sp, #8]
  5a3dd0:	e7993001 	ldr	r3, [r9, r1]
  5a3dd4:	e59d20cc 	ldr	r2, [sp, #204]
  5a3dd8:	e5933000 	ldr	r3, [r3]
  5a3ddc:	e1520003 	cmp	r2, r3
  5a3de0:	1a000015 	bne	5a3e3c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x4c4>
  5a3de4:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5a3de8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a3dec:	e59d3018 	ldr	r3, [sp, #24]
  5a3df0:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a3df4:	e59d1014 	ldr	r1, [sp, #20]
  5a3df8:	e1a00006 	mov	r0, r6
  5a3dfc:	e08f2003 	add	r2, pc, r3
  5a3e00:	e5953004 	ldr	r3, [r5, #4]
  5a3e04:	ebf73500 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a3e08:	eaffff2e 	b	5a3ac8 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x150>
  5a3e0c:	e59d0088 	ldr	r0, [sp, #136]
  5a3e10:	e59d1084 	ldr	r1, [sp, #132]
  5a3e14:	eb0f8b6a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3e18:	eaffffbc 	b	5a3d10 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x398>
  5a3e1c:	e59d00c4 	ldr	r0, [sp, #196]
  5a3e20:	e59d10c0 	ldr	r1, [sp, #192]
  5a3e24:	eb0f8b66 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3e28:	eaffff77 	b	5a3c0c <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x294>
  5a3e2c:	e59d009c 	ldr	r0, [sp, #156]
  5a3e30:	e59d1098 	ldr	r1, [sp, #152]
  5a3e34:	eb0f8b62 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3e38:	eaffff4a 	b	5a3b68 <_Z25NativeCheatForDevGetItemsRKN7gameswf12FunctionCallE+0x1f0>
  5a3e3c:	ebf732fa 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5a3e40:	008e1b1c 	.word	0x008e1b1c
  5a3e44:	00003ba0 	.word	0x00003ba0
  5a3e48:	00004038 	.word	0x00004038
  5a3e4c:	00001a18 	.word	0x00001a18
  5a3e50:	007abfd4 	.word	0x007abfd4
  5a3e54:	007ac35c 	.word	0x007ac35c
  5a3e58:	007ac36c 	.word	0x007ac36c
  5a3e5c:	007ac360 	.word	0x007ac360
  5a3e60:	00818588 	.word	0x00818588
  5a3e64:	00818558 	.word	0x00818558
  5a3e68:	007ac308 	.word	0x007ac308
  5a3e6c:	007fa73c 	.word	0x007fa73c
