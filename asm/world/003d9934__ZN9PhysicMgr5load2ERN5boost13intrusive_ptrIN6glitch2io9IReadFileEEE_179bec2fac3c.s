/* _ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE
 * PhysicMgr::load2(boost::intrusive_ptr<glitch::io::IReadFile>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13910
 * Address: 0x003d9934  Size: 0x2144
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13910
 * Status: analysis listing
 */

003d9934 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE>:
  3d9934:	e59f3448 	ldr	r3, [pc, #1096]	; 3d9d84 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x450>
  3d9938:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d993c:	ed2d8b02 	vstmdb	sp!, {d8}
  3d9940:	e24ddf47 	sub	sp, sp, #284	; 0x11c
  3d9944:	e59f243c 	ldr	r2, [pc, #1084]	; 3d9d88 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x454>
  3d9948:	e1a05001 	mov	r5, r1
  3d994c:	e58d3040 	str	r3, [sp, #64]
  3d9950:	e1a04000 	mov	r4, r0
  3d9954:	e59dc040 	ldr	ip, [sp, #64]
  3d9958:	e08f2002 	add	r2, pc, r2
  3d995c:	e58d2024 	str	r2, [sp, #36]
  3d9960:	e5913000 	ldr	r3, [r1]
  3d9964:	e792200c 	ldr	r2, [r2, ip]
  3d9968:	e3530000 	cmp	r3, #0	; 0x0
  3d996c:	e5922000 	ldr	r2, [r2]
  3d9970:	e58d2114 	str	r2, [sp, #276]
  3d9974:	0a000718 	beq	3db5dc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1ca8>
  3d9978:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3d997c:	e58d001c 	str	r0, [sp, #28]
  3d9980:	e59d101c 	ldr	r1, [sp, #28]
  3d9984:	e1a00003 	mov	r0, r3
  3d9988:	e3a02004 	mov	r2, #4	; 0x4
  3d998c:	e5933000 	ldr	r3, [r3]
  3d9990:	e1a0e00f 	mov	lr, pc
  3d9994:	e593f00c 	ldr	pc, [r3, #12]
  3d9998:	e5946010 	ldr	r6, [r4, #16]
  3d999c:	e594000c 	ldr	r0, [r4, #12]
  3d99a0:	e3081e39 	movw	r1, #36409	; 0x8e39
  3d99a4:	e34318e3 	movt	r1, #14563	; 0x38e3
  3d99a8:	e59d20e4 	ldr	r2, [sp, #228]
  3d99ac:	e060c006 	rsb	ip, r0, r6
  3d99b0:	e3a03000 	mov	r3, #0	; 0x0
  3d99b4:	e58d310c 	str	r3, [sp, #268]
  3d99b8:	e1a0c14c 	asr	ip, ip, #2
  3d99bc:	e58d30f8 	str	r3, [sp, #248]
  3d99c0:	e58d30fc 	str	r3, [sp, #252]
  3d99c4:	e0010c91 	mul	r1, r1, ip
  3d99c8:	e58d3100 	str	r3, [sp, #256]
  3d99cc:	e58d3104 	str	r3, [sp, #260]
  3d99d0:	e58d3108 	str	r3, [sp, #264]
  3d99d4:	e1520001 	cmp	r2, r1
  3d99d8:	2a0006f9 	bcs	3db5c4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1c90>
  3d99dc:	e3a09024 	mov	r9, #36	; 0x24
  3d99e0:	e0290299 	mla	r9, r9, r2, r0
  3d99e4:	e1590006 	cmp	r9, r6
  3d99e8:	0a00001f 	beq	3d9a6c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x138>
  3d99ec:	e1a0a009 	mov	sl, r9
  3d99f0:	e59a0014 	ldr	r0, [sl, #20]
  3d99f4:	e3500000 	cmp	r0, #0	; 0x0
  3d99f8:	0a000001 	beq	3d9a04 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xd0>
  3d99fc:	e3a01000 	mov	r1, #0	; 0x0
  3d9a00:	ebfeca5e 	bl	38c380 <_Z10CustomFreePvi>
  3d9a04:	e59a7008 	ldr	r7, [sl, #8]
  3d9a08:	e28ab008 	add	fp, sl, #8	; 0x8
  3d9a0c:	e59a800c 	ldr	r8, [sl, #12]
  3d9a10:	e1570008 	cmp	r7, r8
  3d9a14:	0a00000c 	beq	3d9a4c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x118>
  3d9a18:	e597000c 	ldr	r0, [r7, #12]
  3d9a1c:	e3500000 	cmp	r0, #0	; 0x0
  3d9a20:	0a000001 	beq	3d9a2c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf8>
  3d9a24:	e3a01000 	mov	r1, #0	; 0x0
  3d9a28:	ebfeca54 	bl	38c380 <_Z10CustomFreePvi>
  3d9a2c:	e5970000 	ldr	r0, [r7]
  3d9a30:	e3500000 	cmp	r0, #0	; 0x0
  3d9a34:	0a000001 	beq	3d9a40 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x10c>
  3d9a38:	e3a01000 	mov	r1, #0	; 0x0
  3d9a3c:	ebfeca4f 	bl	38c380 <_Z10CustomFreePvi>
  3d9a40:	e287701c 	add	r7, r7, #28	; 0x1c
  3d9a44:	e1580007 	cmp	r8, r7
  3d9a48:	1afffff2 	bne	3d9a18 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe4>
  3d9a4c:	e59b0000 	ldr	r0, [fp]
  3d9a50:	e3500000 	cmp	r0, #0	; 0x0
  3d9a54:	0a000001 	beq	3d9a60 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x12c>
  3d9a58:	e3a01000 	mov	r1, #0	; 0x0
  3d9a5c:	ebfeca47 	bl	38c380 <_Z10CustomFreePvi>
  3d9a60:	e28aa024 	add	sl, sl, #36	; 0x24
  3d9a64:	e15a0006 	cmp	sl, r6
  3d9a68:	1affffe0 	bne	3d99f0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xbc>
  3d9a6c:	e5849010 	str	r9, [r4, #16]
  3d9a70:	e59d0104 	ldr	r0, [sp, #260]
  3d9a74:	e3500000 	cmp	r0, #0	; 0x0
  3d9a78:	0a000001 	beq	3d9a84 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x150>
  3d9a7c:	e3a01000 	mov	r1, #0	; 0x0
  3d9a80:	ebfeca3e 	bl	38c380 <_Z10CustomFreePvi>
  3d9a84:	e59d00f8 	ldr	r0, [sp, #248]
  3d9a88:	e59d70fc 	ldr	r7, [sp, #252]
  3d9a8c:	e1a06000 	mov	r6, r0
  3d9a90:	e1500007 	cmp	r0, r7
  3d9a94:	0a00000d 	beq	3d9ad0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x19c>
  3d9a98:	e596000c 	ldr	r0, [r6, #12]
  3d9a9c:	e3500000 	cmp	r0, #0	; 0x0
  3d9aa0:	0a000001 	beq	3d9aac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x178>
  3d9aa4:	e3a01000 	mov	r1, #0	; 0x0
  3d9aa8:	ebfeca34 	bl	38c380 <_Z10CustomFreePvi>
  3d9aac:	e5960000 	ldr	r0, [r6]
  3d9ab0:	e3500000 	cmp	r0, #0	; 0x0
  3d9ab4:	0a000001 	beq	3d9ac0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x18c>
  3d9ab8:	e3a01000 	mov	r1, #0	; 0x0
  3d9abc:	ebfeca2f 	bl	38c380 <_Z10CustomFreePvi>
  3d9ac0:	e286601c 	add	r6, r6, #28	; 0x1c
  3d9ac4:	e1570006 	cmp	r7, r6
  3d9ac8:	1afffff2 	bne	3d9a98 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x164>
  3d9acc:	e59d00f8 	ldr	r0, [sp, #248]
  3d9ad0:	e3500000 	cmp	r0, #0	; 0x0
  3d9ad4:	0a000001 	beq	3d9ae0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1ac>
  3d9ad8:	e3a01000 	mov	r1, #0	; 0x0
  3d9adc:	ebfeca27 	bl	38c380 <_Z10CustomFreePvi>
  3d9ae0:	e5953000 	ldr	r3, [r5]
  3d9ae4:	e3530000 	cmp	r3, #0	; 0x0
  3d9ae8:	0a000787 	beq	3db90c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1fd8>
  3d9aec:	e1a00003 	mov	r0, r3
  3d9af0:	e59d101c 	ldr	r1, [sp, #28]
  3d9af4:	e5933000 	ldr	r3, [r3]
  3d9af8:	e3a02004 	mov	r2, #4	; 0x4
  3d9afc:	e1a0e00f 	mov	lr, pc
  3d9b00:	e593f00c 	ldr	pc, [r3, #12]
  3d9b04:	e2840020 	add	r0, r4, #32	; 0x20
  3d9b08:	e59d10e4 	ldr	r1, [sp, #228]
  3d9b0c:	eb0077e1 	bl	3f7a98 <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE7reserveEj>
  3d9b10:	e5953000 	ldr	r3, [r5]
  3d9b14:	e3530000 	cmp	r3, #0	; 0x0
  3d9b18:	0a000771 	beq	3db8e4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1fb0>
  3d9b1c:	e1a00003 	mov	r0, r3
  3d9b20:	e59d101c 	ldr	r1, [sp, #28]
  3d9b24:	e5933000 	ldr	r3, [r3]
  3d9b28:	e3a02002 	mov	r2, #2	; 0x2
  3d9b2c:	e1a0e00f 	mov	lr, pc
  3d9b30:	e593f00c 	ldr	pc, [r3, #12]
  3d9b34:	e8940082 	ldm	r4, {r1, r7}
  3d9b38:	e30a2aab 	movw	r2, #43691	; 0xaaab
  3d9b3c:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  3d9b40:	e1dd3eb4 	ldrh	r3, [sp, #228]
  3d9b44:	e0610007 	rsb	r0, r1, r7
  3d9b48:	eddf7a8c 	flds	s15, [pc, #560]
  3d9b4c:	e28d6090 	add	r6, sp, #144	; 0x90
  3d9b50:	edcd7a28 	fsts	s15, [sp, #160]
  3d9b54:	e1a001c0 	asr	r0, r0, #3
  3d9b58:	e58d6090 	str	r6, [sp, #144]
  3d9b5c:	e58d6094 	str	r6, [sp, #148]
  3d9b60:	edcd7a26 	fsts	s15, [sp, #152]
  3d9b64:	e0020092 	mul	r2, r2, r0
  3d9b68:	edcd7a27 	fsts	s15, [sp, #156]
  3d9b6c:	e1530002 	cmp	r3, r2
  3d9b70:	2a00068d 	bcs	3db5ac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1c78>
  3d9b74:	e3a09018 	mov	r9, #24	; 0x18
  3d9b78:	e0291399 	mla	r9, r9, r3, r1
  3d9b7c:	e1590007 	cmp	r9, r7
  3d9b80:	0a00000c 	beq	3d9bb8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x284>
  3d9b84:	e1a0a009 	mov	sl, r9
  3d9b88:	e59a0000 	ldr	r0, [sl]
  3d9b8c:	e150000a 	cmp	r0, sl
  3d9b90:	1a000001 	bne	3d9b9c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x268>
  3d9b94:	ea000004 	b	3d9bac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x278>
  3d9b98:	e1a00008 	mov	r0, r8
  3d9b9c:	e5908000 	ldr	r8, [r0]
  3d9ba0:	ebfecaaf 	bl	38c664 <_ZdlPv>
  3d9ba4:	e158000a 	cmp	r8, sl
  3d9ba8:	1afffffa 	bne	3d9b98 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x264>
  3d9bac:	e28aa018 	add	sl, sl, #24	; 0x18
  3d9bb0:	e15a0007 	cmp	sl, r7
  3d9bb4:	1afffff3 	bne	3d9b88 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x254>
  3d9bb8:	e5849004 	str	r9, [r4, #4]
  3d9bbc:	e59d0090 	ldr	r0, [sp, #144]
  3d9bc0:	e1500006 	cmp	r0, r6
  3d9bc4:	1a000001 	bne	3d9bd0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x29c>
  3d9bc8:	ea000004 	b	3d9be0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2ac>
  3d9bcc:	e1a00007 	mov	r0, r7
  3d9bd0:	e5907000 	ldr	r7, [r0]
  3d9bd4:	ebfecaa2 	bl	38c664 <_ZdlPv>
  3d9bd8:	e1570006 	cmp	r7, r6
  3d9bdc:	1afffffa 	bne	3d9bcc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x298>
  3d9be0:	e5943000 	ldr	r3, [r4]
  3d9be4:	e30a2aab 	movw	r2, #43691	; 0xaaab
  3d9be8:	e5941004 	ldr	r1, [r4, #4]
  3d9bec:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  3d9bf0:	e0631001 	rsb	r1, r3, r1
  3d9bf4:	e1a011c1 	asr	r1, r1, #3
  3d9bf8:	e0020192 	mul	r2, r2, r1
  3d9bfc:	e3520000 	cmp	r2, #0	; 0x0
  3d9c00:	0a000087 	beq	3d9e24 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4f0>
  3d9c04:	e59f8180 	ldr	r8, [pc, #384]	; 3d9d8c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x458>
  3d9c08:	e3a07000 	mov	r7, #0	; 0x0
  3d9c0c:	e59fa17c 	ldr	sl, [pc, #380]	; 3d9d90 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x45c>
  3d9c10:	e1a06007 	mov	r6, r7
  3d9c14:	e59fb178 	ldr	fp, [pc, #376]	; 3d9d94 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x460>
  3d9c18:	e08f8008 	add	r8, pc, r8
  3d9c1c:	e08fa00a 	add	sl, pc, sl
  3d9c20:	e28d90d8 	add	r9, sp, #216	; 0xd8
  3d9c24:	e08fb00b 	add	fp, pc, fp
  3d9c28:	ed9f8a54 	flds	s16, [pc, #336]
  3d9c2c:	ea000018 	b	3d9c94 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x360>
  3d9c30:	e5923000 	ldr	r3, [r2]
  3d9c34:	e1a00002 	mov	r0, r2
  3d9c38:	e1a01009 	mov	r1, r9
  3d9c3c:	e3a0200c 	mov	r2, #12	; 0xc
  3d9c40:	e1a0e00f 	mov	lr, pc
  3d9c44:	e593f00c 	ldr	pc, [r3, #12]
  3d9c48:	eddd7a36 	flds	s15, [sp, #216]
  3d9c4c:	edc77a02 	fsts	s15, [r7, #8]
  3d9c50:	e2866001 	add	r6, r6, #1	; 0x1
  3d9c54:	eddd7a37 	flds	s15, [sp, #220]
  3d9c58:	edc77a03 	fsts	s15, [r7, #12]
  3d9c5c:	eddd7a38 	flds	s15, [sp, #224]
  3d9c60:	edc77a04 	fsts	s15, [r7, #16]
  3d9c64:	e5943000 	ldr	r3, [r4]
  3d9c68:	e1a07006 	mov	r7, r6
  3d9c6c:	e5942004 	ldr	r2, [r4, #4]
  3d9c70:	e0632002 	rsb	r2, r3, r2
  3d9c74:	e1a021c2 	asr	r2, r2, #3
  3d9c78:	e0821102 	add	r1, r2, r2, lsl #2
  3d9c7c:	e0811201 	add	r1, r1, r1, lsl #4
  3d9c80:	e0811401 	add	r1, r1, r1, lsl #8
  3d9c84:	e0811801 	add	r1, r1, r1, lsl #16
  3d9c88:	e0822081 	add	r2, r2, r1, lsl #1
  3d9c8c:	e1520006 	cmp	r2, r6
  3d9c90:	9a00000e 	bls	3d9cd0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x39c>
  3d9c94:	e5952000 	ldr	r2, [r5]
  3d9c98:	e0877087 	add	r7, r7, r7, lsl #1
  3d9c9c:	ed8d8a36 	fsts	s16, [sp, #216]
  3d9ca0:	ed8d8a37 	fsts	s16, [sp, #220]
  3d9ca4:	e3520000 	cmp	r2, #0	; 0x0
  3d9ca8:	e0837187 	add	r7, r3, r7, lsl #3
  3d9cac:	ed8d8a38 	fsts	s16, [sp, #224]
  3d9cb0:	1affffde 	bne	3d9c30 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2fc>
  3d9cb4:	e1a0200a 	mov	r2, sl
  3d9cb8:	e1a00008 	mov	r0, r8
  3d9cbc:	e3a010a6 	mov	r1, #166	; 0xa6
  3d9cc0:	e1a0300b 	mov	r3, fp
  3d9cc4:	ebfe5dad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d9cc8:	e5952000 	ldr	r2, [r5]
  3d9ccc:	eaffffd7 	b	3d9c30 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2fc>
  3d9cd0:	e3520000 	cmp	r2, #0	; 0x0
  3d9cd4:	0a000052 	beq	3d9e24 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4f0>
  3d9cd8:	e59f80b8 	ldr	r8, [pc, #184]	; 3d9d98 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x464>
  3d9cdc:	e3a07000 	mov	r7, #0	; 0x0
  3d9ce0:	e59fa0b4 	ldr	sl, [pc, #180]	; 3d9d9c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x468>
  3d9ce4:	e1a06007 	mov	r6, r7
  3d9ce8:	e59f90b0 	ldr	r9, [pc, #176]	; 3d9da0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x46c>
  3d9cec:	e08f8008 	add	r8, pc, r8
  3d9cf0:	e08fa00a 	add	sl, pc, sl
  3d9cf4:	e08f9009 	add	r9, pc, r9
  3d9cf8:	ea000014 	b	3d9d50 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x41c>
  3d9cfc:	e5923000 	ldr	r3, [r2]
  3d9d00:	e1a00002 	mov	r0, r2
  3d9d04:	e59d101c 	ldr	r1, [sp, #28]
  3d9d08:	e3a02004 	mov	r2, #4	; 0x4
  3d9d0c:	e1a0e00f 	mov	lr, pc
  3d9d10:	e593f00c 	ldr	pc, [r3, #12]
  3d9d14:	eddd7a39 	flds	s15, [sp, #228]
  3d9d18:	edc77a05 	fsts	s15, [r7, #20]
  3d9d1c:	e5943000 	ldr	r3, [r4]
  3d9d20:	e5942004 	ldr	r2, [r4, #4]
  3d9d24:	e2866001 	add	r6, r6, #1	; 0x1
  3d9d28:	e1a07006 	mov	r7, r6
  3d9d2c:	e0632002 	rsb	r2, r3, r2
  3d9d30:	e1a021c2 	asr	r2, r2, #3
  3d9d34:	e0821102 	add	r1, r2, r2, lsl #2
  3d9d38:	e0811201 	add	r1, r1, r1, lsl #4
  3d9d3c:	e0811401 	add	r1, r1, r1, lsl #8
  3d9d40:	e0811801 	add	r1, r1, r1, lsl #16
  3d9d44:	e0822081 	add	r2, r2, r1, lsl #1
  3d9d48:	e1520006 	cmp	r2, r6
  3d9d4c:	9a000034 	bls	3d9e24 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4f0>
  3d9d50:	e5952000 	ldr	r2, [r5]
  3d9d54:	e0877087 	add	r7, r7, r7, lsl #1
  3d9d58:	e3520000 	cmp	r2, #0	; 0x0
  3d9d5c:	e0837187 	add	r7, r3, r7, lsl #3
  3d9d60:	1affffe5 	bne	3d9cfc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x3c8>
  3d9d64:	e1a0200a 	mov	r2, sl
  3d9d68:	e1a00008 	mov	r0, r8
  3d9d6c:	e3a010a6 	mov	r1, #166	; 0xa6
  3d9d70:	e1a03009 	mov	r3, r9
  3d9d74:	ebfe5d81 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d9d78:	e5952000 	ldr	r2, [r5]
  3d9d7c:	eaffffde 	b	3d9cfc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x3c8>
  3d9d80:	00000000 	.word	0x00000000
  3d9d84:	00004038 	.word	0x00004038
  3d9d88:	00aabb4c 	.word	0x00aabb4c
  3d9d8c:	0095017c 	.word	0x0095017c
  3d9d90:	009583f4 	.word	0x009583f4
  3d9d94:	009501ac 	.word	0x009501ac
  3d9d98:	009500a8 	.word	0x009500a8
  3d9d9c:	00958320 	.word	0x00958320
  3d9da0:	009500dc 	.word	0x009500dc
  3d9da4:	009581b0 	.word	0x009581b0
  3d9da8:	0094fdc8 	.word	0x0094fdc8
  3d9dac:	0094ff24 	.word	0x0094ff24
  3d9db0:	00958190 	.word	0x00958190
  3d9db4:	0094fe1c 	.word	0x0094fe1c
  3d9db8:	0094fc98 	.word	0x0094fc98
  3d9dbc:	0094fcc0 	.word	0x0094fcc0
  3d9dc0:	00957ec8 	.word	0x00957ec8
  3d9dc4:	0094fc84 	.word	0x0094fc84
  3d9dc8:	0094fb40 	.word	0x0094fb40
  3d9dcc:	00957db8 	.word	0x00957db8
  3d9dd0:	0094fb64 	.word	0x0094fb64
  3d9dd4:	0094f9d0 	.word	0x0094f9d0
  3d9dd8:	00957c38 	.word	0x00957c38
  3d9ddc:	0094f9ec 	.word	0x0094f9ec
  3d9de0:	0094f9a4 	.word	0x0094f9a4
  3d9de4:	0094f6fc 	.word	0x0094f6fc
  3d9de8:	00957968 	.word	0x00957968
  3d9dec:	0094f71c 	.word	0x0094f71c
  3d9df0:	0094f6d4 	.word	0x0094f6d4
  3d9df4:	00957680 	.word	0x00957680
  3d9df8:	0094f438 	.word	0x0094f438
  3d9dfc:	0094f324 	.word	0x0094f324
  3d9e00:	00956f00 	.word	0x00956f00
  3d9e04:	0094f2d4 	.word	0x0094f2d4
  3d9e08:	00957548 	.word	0x00957548
  3d9e0c:	0094f2c0 	.word	0x0094f2c0
  3d9e10:	009573f0 	.word	0x009573f0
  3d9e14:	0094f168 	.word	0x0094f168
  3d9e18:	0094f198 	.word	0x0094f198
  3d9e1c:	00952f50 	.word	0x00952f50
  3d9e20:	00003c5c 	.word	0x00003c5c
  3d9e24:	e594100c 	ldr	r1, [r4, #12]
  3d9e28:	e3083e39 	movw	r3, #36409	; 0x8e39
  3d9e2c:	e5942010 	ldr	r2, [r4, #16]
  3d9e30:	e34338e3 	movt	r3, #14563	; 0x38e3
  3d9e34:	e0612002 	rsb	r2, r1, r2
  3d9e38:	e1a02142 	asr	r2, r2, #2
  3d9e3c:	e0030293 	mul	r3, r3, r2
  3d9e40:	e3530000 	cmp	r3, #0	; 0x0
  3d9e44:	01a09003 	moveq	r9, r3
  3d9e48:	0a0003b8 	beq	3dad30 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x13fc>
  3d9e4c:	e28d3074 	add	r3, sp, #116	; 0x74
  3d9e50:	e58d3044 	str	r3, [sp, #68]
  3d9e54:	e51f30b8 	ldr	r3, [pc, #-184]	; 3d9da4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x470>
  3d9e58:	e3a02000 	mov	r2, #0	; 0x0
  3d9e5c:	e51fc0bc 	ldr	ip, [pc, #-188]	; 3d9da8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x474>
  3d9e60:	e08f3003 	add	r3, pc, r3
  3d9e64:	e58d304c 	str	r3, [sp, #76]
  3d9e68:	e51f30c4 	ldr	r3, [pc, #-196]	; 3d9dac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x478>
  3d9e6c:	e58dc048 	str	ip, [sp, #72]
  3d9e70:	e08f3003 	add	r3, pc, r3
  3d9e74:	e58d302c 	str	r3, [sp, #44]
  3d9e78:	e51f30d0 	ldr	r3, [pc, #-208]	; 3d9db0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x47c>
  3d9e7c:	e58d2038 	str	r2, [sp, #56]
  3d9e80:	e08f3003 	add	r3, pc, r3
  3d9e84:	e58d203c 	str	r2, [sp, #60]
  3d9e88:	e58d3030 	str	r3, [sp, #48]
  3d9e8c:	e5953000 	ldr	r3, [r5]
  3d9e90:	e0822182 	add	r2, r2, r2, lsl #3
  3d9e94:	e3530000 	cmp	r3, #0	; 0x0
  3d9e98:	e0811102 	add	r1, r1, r2, lsl #2
  3d9e9c:	e58d1010 	str	r1, [sp, #16]
  3d9ea0:	0a000586 	beq	3db4c0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1b8c>
  3d9ea4:	e1a00003 	mov	r0, r3
  3d9ea8:	e59d101c 	ldr	r1, [sp, #28]
  3d9eac:	e5933000 	ldr	r3, [r3]
  3d9eb0:	e3a02004 	mov	r2, #4	; 0x4
  3d9eb4:	e1a0e00f 	mov	lr, pc
  3d9eb8:	e593f00c 	ldr	pc, [r3, #12]
  3d9ebc:	e59d0010 	ldr	r0, [sp, #16]
  3d9ec0:	e3a03000 	mov	r3, #0	; 0x0
  3d9ec4:	e58d3088 	str	r3, [sp, #136]
  3d9ec8:	e58d3074 	str	r3, [sp, #116]
  3d9ecc:	e3062db7 	movw	r2, #28087	; 0x6db7
  3d9ed0:	e58d3078 	str	r3, [sp, #120]
  3d9ed4:	e34b26db 	movt	r2, #46811	; 0xb6db
  3d9ed8:	e58d307c 	str	r3, [sp, #124]
  3d9edc:	e58d3080 	str	r3, [sp, #128]
  3d9ee0:	e58d3084 	str	r3, [sp, #132]
  3d9ee4:	e590600c 	ldr	r6, [r0, #12]
  3d9ee8:	e5901008 	ldr	r1, [r0, #8]
  3d9eec:	e59d30e4 	ldr	r3, [sp, #228]
  3d9ef0:	e0610006 	rsb	r0, r1, r6
  3d9ef4:	e1a00140 	asr	r0, r0, #2
  3d9ef8:	e0020092 	mul	r2, r2, r0
  3d9efc:	e1530002 	cmp	r3, r2
  3d9f00:	2a0004e4 	bcs	3db298 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1964>
  3d9f04:	e3a0801c 	mov	r8, #28	; 0x1c
  3d9f08:	e0281398 	mla	r8, r8, r3, r1
  3d9f0c:	e1580006 	cmp	r8, r6
  3d9f10:	0a00000d 	beq	3d9f4c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x618>
  3d9f14:	e1a07008 	mov	r7, r8
  3d9f18:	e597000c 	ldr	r0, [r7, #12]
  3d9f1c:	e3500000 	cmp	r0, #0	; 0x0
  3d9f20:	0a000001 	beq	3d9f2c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x5f8>
  3d9f24:	e3a01000 	mov	r1, #0	; 0x0
  3d9f28:	ebfec914 	bl	38c380 <_Z10CustomFreePvi>
  3d9f2c:	e5970000 	ldr	r0, [r7]
  3d9f30:	e3500000 	cmp	r0, #0	; 0x0
  3d9f34:	0a000001 	beq	3d9f40 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x60c>
  3d9f38:	e3a01000 	mov	r1, #0	; 0x0
  3d9f3c:	ebfec90f 	bl	38c380 <_Z10CustomFreePvi>
  3d9f40:	e287701c 	add	r7, r7, #28	; 0x1c
  3d9f44:	e1570006 	cmp	r7, r6
  3d9f48:	1afffff2 	bne	3d9f18 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x5e4>
  3d9f4c:	e59d1010 	ldr	r1, [sp, #16]
  3d9f50:	e581800c 	str	r8, [r1, #12]
  3d9f54:	e59d0080 	ldr	r0, [sp, #128]
  3d9f58:	e3500000 	cmp	r0, #0	; 0x0
  3d9f5c:	0a000001 	beq	3d9f68 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x634>
  3d9f60:	e3a01000 	mov	r1, #0	; 0x0
  3d9f64:	ebfec905 	bl	38c380 <_Z10CustomFreePvi>
  3d9f68:	e59d0074 	ldr	r0, [sp, #116]
  3d9f6c:	e3500000 	cmp	r0, #0	; 0x0
  3d9f70:	0a000001 	beq	3d9f7c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x648>
  3d9f74:	e3a01000 	mov	r1, #0	; 0x0
  3d9f78:	ebfec900 	bl	38c380 <_Z10CustomFreePvi>
  3d9f7c:	e59dc010 	ldr	ip, [sp, #16]
  3d9f80:	e306adb7 	movw	sl, #28087	; 0x6db7
  3d9f84:	e34ba6db 	movt	sl, #46811	; 0xb6db
  3d9f88:	e59c1008 	ldr	r1, [ip, #8]
  3d9f8c:	e59c300c 	ldr	r3, [ip, #12]
  3d9f90:	e0613003 	rsb	r3, r1, r3
  3d9f94:	e1a03143 	asr	r3, r3, #2
  3d9f98:	e003039a 	mul	r3, sl, r3
  3d9f9c:	e3530000 	cmp	r3, #0	; 0x0
  3d9fa0:	0a00003e 	beq	3da0a0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x76c>
  3d9fa4:	e51f31f8 	ldr	r3, [pc, #-504]	; 3d9db4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x480>
  3d9fa8:	e3a02000 	mov	r2, #0	; 0x0
  3d9fac:	e28d0054 	add	r0, sp, #84	; 0x54
  3d9fb0:	e1a07005 	mov	r7, r5
  3d9fb4:	e08f3003 	add	r3, pc, r3
  3d9fb8:	e58d3018 	str	r3, [sp, #24]
  3d9fbc:	e59d3048 	ldr	r3, [sp, #72]
  3d9fc0:	e1a06002 	mov	r6, r2
  3d9fc4:	e58d000c 	str	r0, [sp, #12]
  3d9fc8:	e3e08000 	mvn	r8, #0	; 0x0
  3d9fcc:	e08f3003 	add	r3, pc, r3
  3d9fd0:	e1a0b002 	mov	fp, r2
  3d9fd4:	e58d3014 	str	r3, [sp, #20]
  3d9fd8:	e1a0500c 	mov	r5, ip
  3d9fdc:	e58d4020 	str	r4, [sp, #32]
  3d9fe0:	e59d901c 	ldr	r9, [sp, #28]
  3d9fe4:	ea00001e 	b	3da064 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x730>
  3d9fe8:	e1a00003 	mov	r0, r3
  3d9fec:	e1a01009 	mov	r1, r9
  3d9ff0:	e5933000 	ldr	r3, [r3]
  3d9ff4:	e3a02002 	mov	r2, #2	; 0x2
  3d9ff8:	e1a0e00f 	mov	lr, pc
  3d9ffc:	e593f00c 	ldr	pc, [r3, #12]
  3da000:	e58d8054 	str	r8, [sp, #84]
  3da004:	e58d8058 	str	r8, [sp, #88]
  3da008:	e58d805c 	str	r8, [sp, #92]
  3da00c:	e5cdb066 	strb	fp, [sp, #102]
  3da010:	e8940003 	ldm	r4, {r0, r1}
  3da014:	e1dd3eb4 	ldrh	r3, [sp, #228]
  3da018:	e0602001 	rsb	r2, r0, r1
  3da01c:	e1a022c2 	asr	r2, r2, #5
  3da020:	e1530002 	cmp	r3, r2
  3da024:	30803283 	addcc	r3, r0, r3, lsl #5
  3da028:	35843004 	strcc	r3, [r4, #4]
  3da02c:	3a000003 	bcc	3da040 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x70c>
  3da030:	e0622003 	rsb	r2, r2, r3
  3da034:	e1a00004 	mov	r0, r4
  3da038:	e59d300c 	ldr	r3, [sp, #12]
  3da03c:	eb00cdcf 	bl	40d780 <_ZNSt6vectorI8Neighbor13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  3da040:	e5951008 	ldr	r1, [r5, #8]
  3da044:	e2866001 	add	r6, r6, #1	; 0x1
  3da048:	e595300c 	ldr	r3, [r5, #12]
  3da04c:	e1a02006 	mov	r2, r6
  3da050:	e0613003 	rsb	r3, r1, r3
  3da054:	e1a03143 	asr	r3, r3, #2
  3da058:	e003039a 	mul	r3, sl, r3
  3da05c:	e1530006 	cmp	r3, r6
  3da060:	9a00000c 	bls	3da098 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x764>
  3da064:	e5973000 	ldr	r3, [r7]
  3da068:	e1a04282 	lsl	r4, r2, #5
  3da06c:	e3530000 	cmp	r3, #0	; 0x0
  3da070:	e0444102 	sub	r4, r4, r2, lsl #2
  3da074:	e0814004 	add	r4, r1, r4
  3da078:	1affffda 	bne	3d9fe8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x6b4>
  3da07c:	e59d3018 	ldr	r3, [sp, #24]
  3da080:	e3a010a6 	mov	r1, #166	; 0xa6
  3da084:	e59d0014 	ldr	r0, [sp, #20]
  3da088:	e59d204c 	ldr	r2, [sp, #76]
  3da08c:	ebfe5cbb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da090:	e5973000 	ldr	r3, [r7]
  3da094:	eaffffd3 	b	3d9fe8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x6b4>
  3da098:	e59d4020 	ldr	r4, [sp, #32]
  3da09c:	e1a05007 	mov	r5, r7
  3da0a0:	e5953000 	ldr	r3, [r5]
  3da0a4:	e3530000 	cmp	r3, #0	; 0x0
  3da0a8:	0a0004fa 	beq	3db498 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1b64>
  3da0ac:	e1a00003 	mov	r0, r3
  3da0b0:	e59d101c 	ldr	r1, [sp, #28]
  3da0b4:	e5933000 	ldr	r3, [r3]
  3da0b8:	e3a02004 	mov	r2, #4	; 0x4
  3da0bc:	e1a0e00f 	mov	lr, pc
  3da0c0:	e593f00c 	ldr	pc, [r3, #12]
  3da0c4:	e59d0010 	ldr	r0, [sp, #16]
  3da0c8:	e3062db7 	movw	r2, #28087	; 0x6db7
  3da0cc:	e34b26db 	movt	r2, #46811	; 0xb6db
  3da0d0:	e590100c 	ldr	r1, [r0, #12]
  3da0d4:	e5903008 	ldr	r3, [r0, #8]
  3da0d8:	e0630001 	rsb	r0, r3, r1
  3da0dc:	e1a00140 	asr	r0, r0, #2
  3da0e0:	e0020092 	mul	r2, r2, r0
  3da0e4:	e3520000 	cmp	r2, #0	; 0x0
  3da0e8:	0a000041 	beq	3da1f4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x8c0>
  3da0ec:	e51f233c 	ldr	r2, [pc, #-828]	; 3d9db8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x484>
  3da0f0:	e3a00000 	mov	r0, #0	; 0x0
  3da0f4:	e59d903c 	ldr	r9, [sp, #60]
  3da0f8:	e1a0b000 	mov	fp, r0
  3da0fc:	e08f2002 	add	r2, pc, r2
  3da100:	e1a0a004 	mov	sl, r4
  3da104:	e58d2014 	str	r2, [sp, #20]
  3da108:	e1a08005 	mov	r8, r5
  3da10c:	e51f2358 	ldr	r2, [pc, #-856]	; 3d9dbc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x488>
  3da110:	e08f2002 	add	r2, pc, r2
  3da114:	e58d2018 	str	r2, [sp, #24]
  3da118:	e1a02280 	lsl	r2, r0, #5
  3da11c:	e0420100 	sub	r0, r2, r0, lsl #2
  3da120:	e0834000 	add	r4, r3, r0
  3da124:	e7932000 	ldr	r2, [r3, r0]
  3da128:	e5940004 	ldr	r0, [r4, #4]
  3da12c:	e0620000 	rsb	r0, r2, r0
  3da130:	e1b002a0 	lsrs	r0, r0, #5
  3da134:	0a000022 	beq	3da1c4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x890>
  3da138:	e51f7380 	ldr	r7, [pc, #-896]	; 3d9dc0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x48c>
  3da13c:	e3a06000 	mov	r6, #0	; 0x0
  3da140:	e51f3384 	ldr	r3, [pc, #-900]	; 3d9dc4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x490>
  3da144:	e1a05006 	mov	r5, r6
  3da148:	e08f7007 	add	r7, pc, r7
  3da14c:	e08f3003 	add	r3, pc, r3
  3da150:	e58d300c 	str	r3, [sp, #12]
  3da154:	ea00000c 	b	3da18c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x858>
  3da158:	e1a00003 	mov	r0, r3
  3da15c:	e1a01006 	mov	r1, r6
  3da160:	e5933000 	ldr	r3, [r3]
  3da164:	e3a0200c 	mov	r2, #12	; 0xc
  3da168:	e1a0e00f 	mov	lr, pc
  3da16c:	e593f00c 	ldr	pc, [r3, #12]
  3da170:	e894000c 	ldm	r4, {r2, r3}
  3da174:	e2855001 	add	r5, r5, #1	; 0x1
  3da178:	e1a06005 	mov	r6, r5
  3da17c:	e0623003 	rsb	r3, r2, r3
  3da180:	e1a032c3 	asr	r3, r3, #5
  3da184:	e1550003 	cmp	r5, r3
  3da188:	2a0000e1 	bcs	3da514 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xbe0>
  3da18c:	e5983000 	ldr	r3, [r8]
  3da190:	e0826286 	add	r6, r2, r6, lsl #5
  3da194:	e3530000 	cmp	r3, #0	; 0x0
  3da198:	1affffee 	bne	3da158 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x824>
  3da19c:	e59d300c 	ldr	r3, [sp, #12]
  3da1a0:	e3a010a6 	mov	r1, #166	; 0xa6
  3da1a4:	e59d0014 	ldr	r0, [sp, #20]
  3da1a8:	e1a02007 	mov	r2, r7
  3da1ac:	ebfe5c73 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da1b0:	e5983000 	ldr	r3, [r8]
  3da1b4:	eaffffe7 	b	3da158 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x824>
  3da1b8:	e59d3010 	ldr	r3, [sp, #16]
  3da1bc:	e593100c 	ldr	r1, [r3, #12]
  3da1c0:	e5933008 	ldr	r3, [r3, #8]
  3da1c4:	e063c001 	rsb	ip, r3, r1
  3da1c8:	e3062db7 	movw	r2, #28087	; 0x6db7
  3da1cc:	e34b26db 	movt	r2, #46811	; 0xb6db
  3da1d0:	e28bb001 	add	fp, fp, #1	; 0x1
  3da1d4:	e1a0c14c 	asr	ip, ip, #2
  3da1d8:	e1a0000b 	mov	r0, fp
  3da1dc:	e0020c92 	mul	r2, r2, ip
  3da1e0:	e152000b 	cmp	r2, fp
  3da1e4:	8affffcb 	bhi	3da118 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x7e4>
  3da1e8:	e1a0400a 	mov	r4, sl
  3da1ec:	e1a05008 	mov	r5, r8
  3da1f0:	e58d903c 	str	r9, [sp, #60]
  3da1f4:	e5953000 	ldr	r3, [r5]
  3da1f8:	e3530000 	cmp	r3, #0	; 0x0
  3da1fc:	0a00047d 	beq	3db3f8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1ac4>
  3da200:	e1a00003 	mov	r0, r3
  3da204:	e59d101c 	ldr	r1, [sp, #28]
  3da208:	e5933000 	ldr	r3, [r3]
  3da20c:	e3a02004 	mov	r2, #4	; 0x4
  3da210:	e1a0e00f 	mov	lr, pc
  3da214:	e593f00c 	ldr	pc, [r3, #12]
  3da218:	e59dc010 	ldr	ip, [sp, #16]
  3da21c:	e3063db7 	movw	r3, #28087	; 0x6db7
  3da220:	e34b36db 	movt	r3, #46811	; 0xb6db
  3da224:	e59c1008 	ldr	r1, [ip, #8]
  3da228:	e59c200c 	ldr	r2, [ip, #12]
  3da22c:	e0612002 	rsb	r2, r1, r2
  3da230:	e1a02142 	asr	r2, r2, #2
  3da234:	e0030293 	mul	r3, r3, r2
  3da238:	e3530000 	cmp	r3, #0	; 0x0
  3da23c:	0a000049 	beq	3da368 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xa34>
  3da240:	e51fb480 	ldr	fp, [pc, #-1152]	; 3d9dc8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x494>
  3da244:	e3a02000 	mov	r2, #0	; 0x0
  3da248:	e51f3484 	ldr	r3, [pc, #-1156]	; 3d9dcc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x498>
  3da24c:	e1a0a002 	mov	sl, r2
  3da250:	e59d901c 	ldr	r9, [sp, #28]
  3da254:	e08fb00b 	add	fp, pc, fp
  3da258:	e08f3003 	add	r3, pc, r3
  3da25c:	e1a0800c 	mov	r8, ip
  3da260:	e58d300c 	str	r3, [sp, #12]
  3da264:	e51f349c 	ldr	r3, [pc, #-1180]	; 3d9dd0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x49c>
  3da268:	e58d4018 	str	r4, [sp, #24]
  3da26c:	e08f3003 	add	r3, pc, r3
  3da270:	e58d3014 	str	r3, [sp, #20]
  3da274:	e5953000 	ldr	r3, [r5]
  3da278:	e1a06282 	lsl	r6, r2, #5
  3da27c:	e3530000 	cmp	r3, #0	; 0x0
  3da280:	e0466102 	sub	r6, r6, r2, lsl #2
  3da284:	e0816006 	add	r6, r1, r6
  3da288:	0a0003a6 	beq	3db128 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x17f4>
  3da28c:	e1a00003 	mov	r0, r3
  3da290:	e1a01009 	mov	r1, r9
  3da294:	e5933000 	ldr	r3, [r3]
  3da298:	e3a02001 	mov	r2, #1	; 0x1
  3da29c:	e1a0e00f 	mov	lr, pc
  3da2a0:	e593f00c 	ldr	pc, [r3, #12]
  3da2a4:	e1dd3ed4 	ldrsb	r3, [sp, #228]
  3da2a8:	e2533000 	subs	r3, r3, #0	; 0x0
  3da2ac:	13a03001 	movne	r3, #1	; 0x1
  3da2b0:	e5c63018 	strb	r3, [r6, #24]
  3da2b4:	e3530000 	cmp	r3, #0	; 0x0
  3da2b8:	0a00001e 	beq	3da338 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xa04>
  3da2bc:	e896000c 	ldm	r6, {r2, r3}
  3da2c0:	e0623003 	rsb	r3, r2, r3
  3da2c4:	e1b032a3 	lsrs	r3, r3, #5
  3da2c8:	0a00001a 	beq	3da338 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xa04>
  3da2cc:	e3a07000 	mov	r7, #0	; 0x0
  3da2d0:	e1a04007 	mov	r4, r7
  3da2d4:	ea00000b 	b	3da308 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x9d4>
  3da2d8:	e1a00003 	mov	r0, r3
  3da2dc:	e1a01007 	mov	r1, r7
  3da2e0:	e5933000 	ldr	r3, [r3]
  3da2e4:	e3a02001 	mov	r2, #1	; 0x1
  3da2e8:	e1a0e00f 	mov	lr, pc
  3da2ec:	e593f00c 	ldr	pc, [r3, #12]
  3da2f0:	e896000c 	ldm	r6, {r2, r3}
  3da2f4:	e2844001 	add	r4, r4, #1	; 0x1
  3da2f8:	e1a07004 	mov	r7, r4
  3da2fc:	e0623003 	rsb	r3, r2, r3
  3da300:	e15402c3 	cmp	r4, r3, asr #5
  3da304:	2a00000b 	bcs	3da338 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xa04>
  3da308:	e5953000 	ldr	r3, [r5]
  3da30c:	e0827287 	add	r7, r2, r7, lsl #5
  3da310:	e2877012 	add	r7, r7, #18	; 0x12
  3da314:	e3530000 	cmp	r3, #0	; 0x0
  3da318:	1affffee 	bne	3da2d8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x9a4>
  3da31c:	e59d3014 	ldr	r3, [sp, #20]
  3da320:	e1a0000b 	mov	r0, fp
  3da324:	e3a010a6 	mov	r1, #166	; 0xa6
  3da328:	e59d200c 	ldr	r2, [sp, #12]
  3da32c:	ebfe5c13 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da330:	e5953000 	ldr	r3, [r5]
  3da334:	eaffffe7 	b	3da2d8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x9a4>
  3da338:	e5981008 	ldr	r1, [r8, #8]
  3da33c:	e3063db7 	movw	r3, #28087	; 0x6db7
  3da340:	e598000c 	ldr	r0, [r8, #12]
  3da344:	e34b36db 	movt	r3, #46811	; 0xb6db
  3da348:	e28aa001 	add	sl, sl, #1	; 0x1
  3da34c:	e0610000 	rsb	r0, r1, r0
  3da350:	e1a0200a 	mov	r2, sl
  3da354:	e1a00140 	asr	r0, r0, #2
  3da358:	e0030093 	mul	r3, r3, r0
  3da35c:	e153000a 	cmp	r3, sl
  3da360:	8affffc3 	bhi	3da274 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x940>
  3da364:	e59d4018 	ldr	r4, [sp, #24]
  3da368:	e5953000 	ldr	r3, [r5]
  3da36c:	e3530000 	cmp	r3, #0	; 0x0
  3da370:	0a00042a 	beq	3db420 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1aec>
  3da374:	e1a00003 	mov	r0, r3
  3da378:	e59d101c 	ldr	r1, [sp, #28]
  3da37c:	e5933000 	ldr	r3, [r3]
  3da380:	e3a02004 	mov	r2, #4	; 0x4
  3da384:	e1a0e00f 	mov	lr, pc
  3da388:	e593f00c 	ldr	pc, [r3, #12]
  3da38c:	e59d0010 	ldr	r0, [sp, #16]
  3da390:	e306bdb7 	movw	fp, #28087	; 0x6db7
  3da394:	e34bb6db 	movt	fp, #46811	; 0xb6db
  3da398:	e5908008 	ldr	r8, [r0, #8]
  3da39c:	e590300c 	ldr	r3, [r0, #12]
  3da3a0:	e0683003 	rsb	r3, r8, r3
  3da3a4:	e1a03143 	asr	r3, r3, #2
  3da3a8:	e003039b 	mul	r3, fp, r3
  3da3ac:	e3530000 	cmp	r3, #0	; 0x0
  3da3b0:	0a000086 	beq	3da5d0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc9c>
  3da3b4:	e51f35e8 	ldr	r3, [pc, #-1512]	; 3d9dd4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4a0>
  3da3b8:	e3a07000 	mov	r7, #0	; 0x0
  3da3bc:	e58d4028 	str	r4, [sp, #40]
  3da3c0:	e1a06007 	mov	r6, r7
  3da3c4:	e08f3003 	add	r3, pc, r3
  3da3c8:	e58d300c 	str	r3, [sp, #12]
  3da3cc:	e51f35fc 	ldr	r3, [pc, #-1532]	; 3d9dd8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4a4>
  3da3d0:	e1a04000 	mov	r4, r0
  3da3d4:	e1a09005 	mov	r9, r5
  3da3d8:	e08f3003 	add	r3, pc, r3
  3da3dc:	e58d3014 	str	r3, [sp, #20]
  3da3e0:	e51f360c 	ldr	r3, [pc, #-1548]	; 3d9ddc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4a8>
  3da3e4:	e08f3003 	add	r3, pc, r3
  3da3e8:	e58d3018 	str	r3, [sp, #24]
  3da3ec:	e51f3614 	ldr	r3, [pc, #-1556]	; 3d9de0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4ac>
  3da3f0:	e08f3003 	add	r3, pc, r3
  3da3f4:	e58d3020 	str	r3, [sp, #32]
  3da3f8:	ea000008 	b	3da420 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xaec>
  3da3fc:	e5948008 	ldr	r8, [r4, #8]
  3da400:	e2866001 	add	r6, r6, #1	; 0x1
  3da404:	e594300c 	ldr	r3, [r4, #12]
  3da408:	e1a07006 	mov	r7, r6
  3da40c:	e0683003 	rsb	r3, r8, r3
  3da410:	e1a03143 	asr	r3, r3, #2
  3da414:	e003039b 	mul	r3, fp, r3
  3da418:	e1530006 	cmp	r3, r6
  3da41c:	9a000069 	bls	3da5c8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc94>
  3da420:	e5993000 	ldr	r3, [r9]
  3da424:	e3530000 	cmp	r3, #0	; 0x0
  3da428:	0a00005f 	beq	3da5ac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc78>
  3da42c:	e1a00003 	mov	r0, r3
  3da430:	e59d101c 	ldr	r1, [sp, #28]
  3da434:	e5933000 	ldr	r3, [r3]
  3da438:	e3a02001 	mov	r2, #1	; 0x1
  3da43c:	e1a0e00f 	mov	lr, pc
  3da440:	e593f00c 	ldr	pc, [r3, #12]
  3da444:	e1dd3ed4 	ldrsb	r3, [sp, #228]
  3da448:	e3530000 	cmp	r3, #0	; 0x0
  3da44c:	0affffea 	beq	3da3fc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xac8>
  3da450:	e1a03287 	lsl	r3, r7, #5
  3da454:	e0437107 	sub	r7, r3, r7, lsl #2
  3da458:	e088a007 	add	sl, r8, r7
  3da45c:	e7983007 	ldr	r3, [r8, r7]
  3da460:	e59a500c 	ldr	r5, [sl, #12]
  3da464:	e59a7010 	ldr	r7, [sl, #16]
  3da468:	e59a2004 	ldr	r2, [sl, #4]
  3da46c:	e0658007 	rsb	r8, r5, r7
  3da470:	e0633002 	rsb	r3, r3, r2
  3da474:	e1a080c8 	asr	r8, r8, #1
  3da478:	e1a032c3 	asr	r3, r3, #5
  3da47c:	e1530008 	cmp	r3, r8
  3da480:	31a07083 	lslcc	r7, r3, #1
  3da484:	30853007 	addcc	r3, r5, r7
  3da488:	358a3010 	strcc	r3, [sl, #16]
  3da48c:	3a000016 	bcc	3da4ec <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xbb8>
  3da490:	e0538008 	subs	r8, r3, r8
  3da494:	0a000372 	beq	3db264 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1930>
  3da498:	e59a3014 	ldr	r3, [sl, #20]
  3da49c:	e0673003 	rsb	r3, r7, r3
  3da4a0:	e15800c3 	cmp	r8, r3, asr #1
  3da4a4:	8a000329 	bhi	3db150 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x181c>
  3da4a8:	e1a03008 	mov	r3, r8
  3da4ac:	ea000000 	b	3da4b4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xb80>
  3da4b0:	e2877002 	add	r7, r7, #2	; 0x2
  3da4b4:	e3570000 	cmp	r7, #0	; 0x0
  3da4b8:	13a01000 	movne	r1, #0	; 0x0
  3da4bc:	11c710b0 	strhne	r1, [r7]
  3da4c0:	e2533001 	subs	r3, r3, #1	; 0x1
  3da4c4:	1afffff9 	bne	3da4b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xb7c>
  3da4c8:	e59a1004 	ldr	r1, [sl, #4]
  3da4cc:	e59a3000 	ldr	r3, [sl]
  3da4d0:	e59a500c 	ldr	r5, [sl, #12]
  3da4d4:	e0633001 	rsb	r3, r3, r1
  3da4d8:	e59a2010 	ldr	r2, [sl, #16]
  3da4dc:	e1a032c3 	asr	r3, r3, #5
  3da4e0:	e0822088 	add	r2, r2, r8, lsl #1
  3da4e4:	e58a2010 	str	r2, [sl, #16]
  3da4e8:	e1a07083 	lsl	r7, r3, #1
  3da4ec:	e5993000 	ldr	r3, [r9]
  3da4f0:	e3530000 	cmp	r3, #0	; 0x0
  3da4f4:	0a00035e 	beq	3db274 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1940>
  3da4f8:	e1a00003 	mov	r0, r3
  3da4fc:	e1a01005 	mov	r1, r5
  3da500:	e1a02007 	mov	r2, r7
  3da504:	e5933000 	ldr	r3, [r3]
  3da508:	e1a0e00f 	mov	lr, pc
  3da50c:	e593f00c 	ldr	pc, [r3, #12]
  3da510:	eaffffb9 	b	3da3fc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xac8>
  3da514:	e3530000 	cmp	r3, #0	; 0x0
  3da518:	059d2010 	ldreq	r2, [sp, #16]
  3da51c:	0592100c 	ldreq	r1, [r2, #12]
  3da520:	05923008 	ldreq	r3, [r2, #8]
  3da524:	0affff26 	beq	3da1c4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x890>
  3da528:	e3a03000 	mov	r3, #0	; 0x0
  3da52c:	e1a06089 	lsl	r6, r9, #1
  3da530:	e1a05003 	mov	r5, r3
  3da534:	ea00000d 	b	3da570 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc3c>
  3da538:	e1a00003 	mov	r0, r3
  3da53c:	e1a01007 	mov	r1, r7
  3da540:	e5933000 	ldr	r3, [r3]
  3da544:	e3a02002 	mov	r2, #2	; 0x2
  3da548:	e1a0e00f 	mov	lr, pc
  3da54c:	e593f00c 	ldr	pc, [r3, #12]
  3da550:	e5942000 	ldr	r2, [r4]
  3da554:	e5941004 	ldr	r1, [r4, #4]
  3da558:	e2855001 	add	r5, r5, #1	; 0x1
  3da55c:	e2866002 	add	r6, r6, #2	; 0x2
  3da560:	e1a03005 	mov	r3, r5
  3da564:	e0621001 	rsb	r1, r2, r1
  3da568:	e15502c1 	cmp	r5, r1, asr #5
  3da56c:	2affff11 	bcs	3da1b8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x884>
  3da570:	e0822283 	add	r2, r2, r3, lsl #5
  3da574:	e5829014 	str	r9, [r2, #20]
  3da578:	e2899001 	add	r9, r9, #1	; 0x1
  3da57c:	e5983000 	ldr	r3, [r8]
  3da580:	e59a702c 	ldr	r7, [sl, #44]
  3da584:	e3530000 	cmp	r3, #0	; 0x0
  3da588:	e0877006 	add	r7, r7, r6
  3da58c:	1affffe9 	bne	3da538 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc04>
  3da590:	e59d3018 	ldr	r3, [sp, #24]
  3da594:	e3a010a6 	mov	r1, #166	; 0xa6
  3da598:	e59d002c 	ldr	r0, [sp, #44]
  3da59c:	e59d2030 	ldr	r2, [sp, #48]
  3da5a0:	ebfe5b76 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da5a4:	e5983000 	ldr	r3, [r8]
  3da5a8:	eaffffe2 	b	3da538 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xc04>
  3da5ac:	e59d3018 	ldr	r3, [sp, #24]
  3da5b0:	e3a010a6 	mov	r1, #166	; 0xa6
  3da5b4:	e59d000c 	ldr	r0, [sp, #12]
  3da5b8:	e59d2014 	ldr	r2, [sp, #20]
  3da5bc:	ebfe5b6f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da5c0:	e5993000 	ldr	r3, [r9]
  3da5c4:	eaffff98 	b	3da42c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xaf8>
  3da5c8:	e59d4028 	ldr	r4, [sp, #40]
  3da5cc:	e1a05009 	mov	r5, r9
  3da5d0:	e5953000 	ldr	r3, [r5]
  3da5d4:	e3530000 	cmp	r3, #0	; 0x0
  3da5d8:	0a0003a4 	beq	3db470 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1b3c>
  3da5dc:	e1a00003 	mov	r0, r3
  3da5e0:	e59d101c 	ldr	r1, [sp, #28]
  3da5e4:	e5933000 	ldr	r3, [r3]
  3da5e8:	e3a02004 	mov	r2, #4	; 0x4
  3da5ec:	e1a0e00f 	mov	lr, pc
  3da5f0:	e593f00c 	ldr	pc, [r3, #12]
  3da5f4:	e5953000 	ldr	r3, [r5]
  3da5f8:	e3530000 	cmp	r3, #0	; 0x0
  3da5fc:	0a000391 	beq	3db448 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1b14>
  3da600:	e1a00003 	mov	r0, r3
  3da604:	e59d1010 	ldr	r1, [sp, #16]
  3da608:	e5933000 	ldr	r3, [r3]
  3da60c:	e3a02008 	mov	r2, #8	; 0x8
  3da610:	e1a0e00f 	mov	lr, pc
  3da614:	e593f00c 	ldr	pc, [r3, #12]
  3da618:	e5953000 	ldr	r3, [r5]
  3da61c:	e3530000 	cmp	r3, #0	; 0x0
  3da620:	0a0003ce 	beq	3db560 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1c2c>
  3da624:	e1a00003 	mov	r0, r3
  3da628:	e59d101c 	ldr	r1, [sp, #28]
  3da62c:	e5933000 	ldr	r3, [r3]
  3da630:	e3a02004 	mov	r2, #4	; 0x4
  3da634:	e1a0e00f 	mov	lr, pc
  3da638:	e593f00c 	ldr	pc, [r3, #12]
  3da63c:	e5953000 	ldr	r3, [r5]
  3da640:	e3530000 	cmp	r3, #0	; 0x0
  3da644:	0a0003bb 	beq	3db538 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1c04>
  3da648:	e1a00003 	mov	r0, r3
  3da64c:	e59d101c 	ldr	r1, [sp, #28]
  3da650:	e5933000 	ldr	r3, [r3]
  3da654:	e3a02004 	mov	r2, #4	; 0x4
  3da658:	e1a0e00f 	mov	lr, pc
  3da65c:	e593f00c 	ldr	pc, [r3, #12]
  3da660:	e59d2010 	ldr	r2, [sp, #16]
  3da664:	e3063db7 	movw	r3, #28087	; 0x6db7
  3da668:	e34b36db 	movt	r3, #46811	; 0xb6db
  3da66c:	e592100c 	ldr	r1, [r2, #12]
  3da670:	e5922008 	ldr	r2, [r2, #8]
  3da674:	e0620001 	rsb	r0, r2, r1
  3da678:	e1a00140 	asr	r0, r0, #2
  3da67c:	e0030093 	mul	r3, r3, r0
  3da680:	e3530000 	cmp	r3, #0	; 0x0
  3da684:	0a0000d2 	beq	3da9d4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x10a0>
  3da688:	e51fc8ac 	ldr	ip, [pc, #-2220]	; 3d9de4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4b0>
  3da68c:	e1a03002 	mov	r3, r2
  3da690:	e1a09005 	mov	r9, r5
  3da694:	e3a00000 	mov	r0, #0	; 0x0
  3da698:	e08fc00c 	add	ip, pc, ip
  3da69c:	e58dc018 	str	ip, [sp, #24]
  3da6a0:	e51fc8c0 	ldr	ip, [pc, #-2240]	; 3d9de8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4b4>
  3da6a4:	e58d000c 	str	r0, [sp, #12]
  3da6a8:	e08fc00c 	add	ip, pc, ip
  3da6ac:	e58dc020 	str	ip, [sp, #32]
  3da6b0:	e51fc8cc 	ldr	ip, [pc, #-2252]	; 3d9dec <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4b8>
  3da6b4:	e08fc00c 	add	ip, pc, ip
  3da6b8:	e58dc028 	str	ip, [sp, #40]
  3da6bc:	e51fc8d4 	ldr	ip, [pc, #-2260]	; 3d9df0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4bc>
  3da6c0:	e08fc00c 	add	ip, pc, ip
  3da6c4:	e58dc034 	str	ip, [sp, #52]
  3da6c8:	e1a0c280 	lsl	ip, r0, #5
  3da6cc:	e04c0100 	sub	r0, ip, r0, lsl #2
  3da6d0:	e0837000 	add	r7, r3, r0
  3da6d4:	e7933000 	ldr	r3, [r3, r0]
  3da6d8:	e5970004 	ldr	r0, [r7, #4]
  3da6dc:	e0630000 	rsb	r0, r3, r0
  3da6e0:	e1b002a0 	lsrs	r0, r0, #5
  3da6e4:	01a03002 	moveq	r3, r2
  3da6e8:	0a00003d 	beq	3da7e4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xeb0>
  3da6ec:	e3a05000 	mov	r5, #0	; 0x0
  3da6f0:	e51fc904 	ldr	ip, [pc, #-2308]	; 3d9df4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4c0>
  3da6f4:	e28da0ec 	add	sl, sp, #236	; 0xec
  3da6f8:	e1a06005 	mov	r6, r5
  3da6fc:	e58dc014 	str	ip, [sp, #20]
  3da700:	e0835285 	add	r5, r3, r5, lsl #5
  3da704:	e5942024 	ldr	r2, [r4, #36]
  3da708:	e5943020 	ldr	r3, [r4, #32]
  3da70c:	e285801c 	add	r8, r5, #28	; 0x1c
  3da710:	e0633002 	rsb	r3, r3, r2
  3da714:	e1a03143 	asr	r3, r3, #2
  3da718:	e5853018 	str	r3, [r5, #24]
  3da71c:	e5993000 	ldr	r3, [r9]
  3da720:	e3530000 	cmp	r3, #0	; 0x0
  3da724:	0a000047 	beq	3da848 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf14>
  3da728:	e1a00003 	mov	r0, r3
  3da72c:	e1a01008 	mov	r1, r8
  3da730:	e5933000 	ldr	r3, [r3]
  3da734:	e3a02002 	mov	r2, #2	; 0x2
  3da738:	e1a0e00f 	mov	lr, pc
  3da73c:	e593f00c 	ldr	pc, [r3, #12]
  3da740:	e5943024 	ldr	r3, [r4, #36]
  3da744:	e594c020 	ldr	ip, [r4, #32]
  3da748:	e3e00000 	mvn	r0, #0	; 0x0
  3da74c:	e1d521bc 	ldrh	r2, [r5, #28]
  3da750:	e1a01003 	mov	r1, r3
  3da754:	e06cb003 	rsb	fp, ip, r3
  3da758:	e58d00ec 	str	r0, [sp, #236]
  3da75c:	e1a0b14b 	asr	fp, fp, #2
  3da760:	e09b2002 	adds	r2, fp, r2
  3da764:	208c2102 	addcs	r2, ip, r2, lsl #2
  3da768:	25842024 	strcs	r2, [r4, #36]
  3da76c:	2a00000f 	bcs	3da7b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe7c>
  3da770:	e052200b 	subs	r2, r2, fp
  3da774:	0a00000d 	beq	3da7b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe7c>
  3da778:	e594c028 	ldr	ip, [r4, #40]
  3da77c:	e063c00c 	rsb	ip, r3, ip
  3da780:	e152014c 	cmp	r2, ip, asr #2
  3da784:	8a000036 	bhi	3da864 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf30>
  3da788:	e1a03002 	mov	r3, r2
  3da78c:	ea000000 	b	3da794 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe60>
  3da790:	e2811004 	add	r1, r1, #4	; 0x4
  3da794:	e3510000 	cmp	r1, #0	; 0x0
  3da798:	15810000 	strne	r0, [r1]
  3da79c:	e2533001 	subs	r3, r3, #1	; 0x1
  3da7a0:	1afffffa 	bne	3da790 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe5c>
  3da7a4:	e5943024 	ldr	r3, [r4, #36]
  3da7a8:	e0833102 	add	r3, r3, r2, lsl #2
  3da7ac:	e5843024 	str	r3, [r4, #36]
  3da7b0:	e1d581bc 	ldrh	r8, [r5, #28]
  3da7b4:	e3580000 	cmp	r8, #0	; 0x0
  3da7b8:	1a000015 	bne	3da814 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xee0>
  3da7bc:	e5973000 	ldr	r3, [r7]
  3da7c0:	e2866001 	add	r6, r6, #1	; 0x1
  3da7c4:	e5972004 	ldr	r2, [r7, #4]
  3da7c8:	e1a05006 	mov	r5, r6
  3da7cc:	e0632002 	rsb	r2, r3, r2
  3da7d0:	e15602c2 	cmp	r6, r2, asr #5
  3da7d4:	3affffc9 	bcc	3da700 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xdcc>
  3da7d8:	e59dc010 	ldr	ip, [sp, #16]
  3da7dc:	e59c100c 	ldr	r1, [ip, #12]
  3da7e0:	e59c3008 	ldr	r3, [ip, #8]
  3da7e4:	e063c001 	rsb	ip, r3, r1
  3da7e8:	e3062db7 	movw	r2, #28087	; 0x6db7
  3da7ec:	e34b26db 	movt	r2, #46811	; 0xb6db
  3da7f0:	e59d000c 	ldr	r0, [sp, #12]
  3da7f4:	e1a0c14c 	asr	ip, ip, #2
  3da7f8:	e2800001 	add	r0, r0, #1	; 0x1
  3da7fc:	e58d000c 	str	r0, [sp, #12]
  3da800:	e0020c92 	mul	r2, r2, ip
  3da804:	e1500002 	cmp	r0, r2
  3da808:	2a000070 	bcs	3da9d0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x109c>
  3da80c:	e1a02003 	mov	r2, r3
  3da810:	eaffffac 	b	3da6c8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xd94>
  3da814:	e5993000 	ldr	r3, [r9]
  3da818:	e5955018 	ldr	r5, [r5, #24]
  3da81c:	e5942020 	ldr	r2, [r4, #32]
  3da820:	e3530000 	cmp	r3, #0	; 0x0
  3da824:	e0825105 	add	r5, r2, r5, lsl #2
  3da828:	0a000055 	beq	3da984 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1050>
  3da82c:	e1a00003 	mov	r0, r3
  3da830:	e1a01005 	mov	r1, r5
  3da834:	e1a02108 	lsl	r2, r8, #2
  3da838:	e5933000 	ldr	r3, [r3]
  3da83c:	e1a0e00f 	mov	lr, pc
  3da840:	e593f00c 	ldr	pc, [r3, #12]
  3da844:	eaffffdc 	b	3da7bc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe88>
  3da848:	e59d3028 	ldr	r3, [sp, #40]
  3da84c:	e3a010a6 	mov	r1, #166	; 0xa6
  3da850:	e59d0018 	ldr	r0, [sp, #24]
  3da854:	e59d2020 	ldr	r2, [sp, #32]
  3da858:	ebfe5ac8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da85c:	e5993000 	ldr	r3, [r9]
  3da860:	eaffffb0 	b	3da728 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xdf4>
  3da864:	e30f1fff 	movw	r1, #65535	; 0xffff
  3da868:	e3431fff 	movt	r1, #16383	; 0x3fff
  3da86c:	e06b1001 	rsb	r1, fp, r1
  3da870:	e1520001 	cmp	r2, r1
  3da874:	8a000417 	bhi	3db8d8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1fa4>
  3da878:	e152000b 	cmp	r2, fp
  3da87c:	208b1002 	addcs	r1, fp, r2
  3da880:	308b100b 	addcc	r1, fp, fp
  3da884:	e15b0001 	cmp	fp, r1
  3da888:	83e0c003 	mvnhi	ip, #3	; 0x3
  3da88c:	8a000045 	bhi	3da9a8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1074>
  3da890:	e3e08103 	mvn	r8, #-1073741824	; 0xc0000000
  3da894:	e1510008 	cmp	r1, r8
  3da898:	31a08001 	movcc	r8, r1
  3da89c:	e3580000 	cmp	r8, #0	; 0x0
  3da8a0:	e1a0c108 	lsl	ip, r8, #2
  3da8a4:	1a00003f 	bne	3da9a8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1074>
  3da8a8:	e088b10b 	add	fp, r8, fp, lsl #2
  3da8ac:	e1a01002 	mov	r1, r2
  3da8b0:	ea000000 	b	3da8b8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf84>
  3da8b4:	e28bb004 	add	fp, fp, #4	; 0x4
  3da8b8:	e35b0000 	cmp	fp, #0	; 0x0
  3da8bc:	159a0000 	ldrne	r0, [sl]
  3da8c0:	158b0000 	strne	r0, [fp]
  3da8c4:	e2511001 	subs	r1, r1, #1	; 0x1
  3da8c8:	1afffff9 	bne	3da8b4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf80>
  3da8cc:	e5940020 	ldr	r0, [r4, #32]
  3da8d0:	e1500003 	cmp	r0, r3
  3da8d4:	01a01008 	moveq	r1, r8
  3da8d8:	0a00000c 	beq	3da910 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xfdc>
  3da8dc:	e280e004 	add	lr, r0, #4	; 0x4
  3da8e0:	e06ee003 	rsb	lr, lr, r3
  3da8e4:	e3cee003 	bic	lr, lr, #3	; 0x3
  3da8e8:	e28ee004 	add	lr, lr, #4	; 0x4
  3da8ec:	e0883001 	add	r3, r8, r1
  3da8f0:	e3530000 	cmp	r3, #0	; 0x0
  3da8f4:	17903001 	ldrne	r3, [r0, r1]
  3da8f8:	17883001 	strne	r3, [r8, r1]
  3da8fc:	e2811004 	add	r1, r1, #4	; 0x4
  3da900:	e151000e 	cmp	r1, lr
  3da904:	1afffff8 	bne	3da8ec <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xfb8>
  3da908:	e0800001 	add	r0, r0, r1
  3da90c:	e0881001 	add	r1, r8, r1
  3da910:	e594e024 	ldr	lr, [r4, #36]
  3da914:	e081b102 	add	fp, r1, r2, lsl #2
  3da918:	e150000e 	cmp	r0, lr
  3da91c:	0a00000c 	beq	3da954 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1020>
  3da920:	e2802004 	add	r2, r0, #4	; 0x4
  3da924:	e3a03000 	mov	r3, #0	; 0x0
  3da928:	e062200e 	rsb	r2, r2, lr
  3da92c:	e3c21003 	bic	r1, r2, #3	; 0x3
  3da930:	e2811004 	add	r1, r1, #4	; 0x4
  3da934:	e08b2003 	add	r2, fp, r3
  3da938:	e3520000 	cmp	r2, #0	; 0x0
  3da93c:	17902003 	ldrne	r2, [r0, r3]
  3da940:	178b2003 	strne	r2, [fp, r3]
  3da944:	e2833004 	add	r3, r3, #4	; 0x4
  3da948:	e1530001 	cmp	r3, r1
  3da94c:	1afffff8 	bne	3da934 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1000>
  3da950:	e08bb003 	add	fp, fp, r3
  3da954:	e5940020 	ldr	r0, [r4, #32]
  3da958:	e3500000 	cmp	r0, #0	; 0x0
  3da95c:	0a000003 	beq	3da970 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x103c>
  3da960:	e3a01000 	mov	r1, #0	; 0x0
  3da964:	e58dc000 	str	ip, [sp]
  3da968:	ebfec684 	bl	38c380 <_Z10CustomFreePvi>
  3da96c:	e59dc000 	ldr	ip, [sp]
  3da970:	e088c00c 	add	ip, r8, ip
  3da974:	e584b024 	str	fp, [r4, #36]
  3da978:	e584c028 	str	ip, [r4, #40]
  3da97c:	e5848020 	str	r8, [r4, #32]
  3da980:	eaffff8a 	b	3da7b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xe7c>
  3da984:	e59d3014 	ldr	r3, [sp, #20]
  3da988:	e3a010a6 	mov	r1, #166	; 0xa6
  3da98c:	e59d0034 	ldr	r0, [sp, #52]
  3da990:	e08f2003 	add	r2, pc, r3
  3da994:	e51f3ba4 	ldr	r3, [pc, #-2980]	; 3d9df8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4c4>
  3da998:	e08f3003 	add	r3, pc, r3
  3da99c:	ebfe5a77 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3da9a0:	e5993000 	ldr	r3, [r9]
  3da9a4:	eaffffa0 	b	3da82c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xef8>
  3da9a8:	e1a0000c 	mov	r0, ip
  3da9ac:	e58d2008 	str	r2, [sp, #8]
  3da9b0:	e58d3004 	str	r3, [sp, #4]
  3da9b4:	e58dc000 	str	ip, [sp]
  3da9b8:	ebfec66a 	bl	38c368 <_Z11CustomAllocj>
  3da9bc:	e59dc000 	ldr	ip, [sp]
  3da9c0:	e59d3004 	ldr	r3, [sp, #4]
  3da9c4:	e59d2008 	ldr	r2, [sp, #8]
  3da9c8:	e1a08000 	mov	r8, r0
  3da9cc:	eaffffb5 	b	3da8a8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xf74>
  3da9d0:	e1a05009 	mov	r5, r9
  3da9d4:	e5953000 	ldr	r3, [r5]
  3da9d8:	e3530000 	cmp	r3, #0	; 0x0
  3da9dc:	0a0002cb 	beq	3db510 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1bdc>
  3da9e0:	e1a00003 	mov	r0, r3
  3da9e4:	e59d101c 	ldr	r1, [sp, #28]
  3da9e8:	e5933000 	ldr	r3, [r3]
  3da9ec:	e3a02004 	mov	r2, #4	; 0x4
  3da9f0:	e1a0e00f 	mov	lr, pc
  3da9f4:	e593f00c 	ldr	pc, [r3, #12]
  3da9f8:	e5953000 	ldr	r3, [r5]
  3da9fc:	e3530000 	cmp	r3, #0	; 0x0
  3daa00:	0a0002b8 	beq	3db4e8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1bb4>
  3daa04:	e1a00003 	mov	r0, r3
  3daa08:	e59d101c 	ldr	r1, [sp, #28]
  3daa0c:	e5933000 	ldr	r3, [r3]
  3daa10:	e3a02002 	mov	r2, #2	; 0x2
  3daa14:	e1a0e00f 	mov	lr, pc
  3daa18:	e593f00c 	ldr	pc, [r3, #12]
  3daa1c:	e59d2010 	ldr	r2, [sp, #16]
  3daa20:	e3a01000 	mov	r1, #0	; 0x0
  3daa24:	e1cd1bbc 	strh	r1, [sp, #188]
  3daa28:	e1cd1bba 	strh	r1, [sp, #186]
  3daa2c:	e1cd1bb8 	strh	r1, [sp, #184]
  3daa30:	e5921018 	ldr	r1, [r2, #24]
  3daa34:	e5928014 	ldr	r8, [r2, #20]
  3daa38:	e1dd3eb4 	ldrh	r3, [sp, #228]
  3daa3c:	e0682001 	rsb	r2, r8, r1
  3daa40:	e1a020c2 	asr	r2, r2, #1
  3daa44:	e0820102 	add	r0, r2, r2, lsl #2
  3daa48:	e0800200 	add	r0, r0, r0, lsl #4
  3daa4c:	e0800400 	add	r0, r0, r0, lsl #8
  3daa50:	e0800800 	add	r0, r0, r0, lsl #16
  3daa54:	e0822080 	add	r2, r2, r0, lsl #1
  3daa58:	e1530002 	cmp	r3, r2
  3daa5c:	2a000214 	bcs	3db2b4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1980>
  3daa60:	e3a02006 	mov	r2, #6	; 0x6
  3daa64:	e59dc010 	ldr	ip, [sp, #16]
  3daa68:	e0238392 	mla	r3, r2, r3, r8
  3daa6c:	e58c3018 	str	r3, [ip, #24]
  3daa70:	e59d0010 	ldr	r0, [sp, #16]
  3daa74:	e5903018 	ldr	r3, [r0, #24]
  3daa78:	e0683003 	rsb	r3, r8, r3
  3daa7c:	e1a030c3 	asr	r3, r3, #1
  3daa80:	e0832103 	add	r2, r3, r3, lsl #2
  3daa84:	e0822202 	add	r2, r2, r2, lsl #4
  3daa88:	e0822402 	add	r2, r2, r2, lsl #8
  3daa8c:	e0822802 	add	r2, r2, r2, lsl #16
  3daa90:	e0833082 	add	r3, r3, r2, lsl #1
  3daa94:	e3530000 	cmp	r3, #0	; 0x0
  3daa98:	0a000049 	beq	3dabc4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1290>
  3daa9c:	e51f3ca8 	ldr	r3, [pc, #-3240]	; 3d9dfc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4c8>
  3daaa0:	e3a07000 	mov	r7, #0	; 0x0
  3daaa4:	e51f1cac 	ldr	r1, [pc, #-3244]	; 3d9e00 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4cc>
  3daaa8:	e1a09004 	mov	r9, r4
  3daaac:	e08f3003 	add	r3, pc, r3
  3daab0:	e51facb4 	ldr	sl, [pc, #-3252]	; 3d9e04 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4d0>
  3daab4:	e51fbcb4 	ldr	fp, [pc, #-3252]	; 3d9e08 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4d4>
  3daab8:	e1a06007 	mov	r6, r7
  3daabc:	e58d300c 	str	r3, [sp, #12]
  3daac0:	e08fa00a 	add	sl, pc, sl
  3daac4:	e51f3cc0 	ldr	r3, [pc, #-3264]	; 3d9e0c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4d8>
  3daac8:	e08fb00b 	add	fp, pc, fp
  3daacc:	e58d1018 	str	r1, [sp, #24]
  3daad0:	e1a04000 	mov	r4, r0
  3daad4:	e08f3003 	add	r3, pc, r3
  3daad8:	e58d3014 	str	r3, [sp, #20]
  3daadc:	ea00002a 	b	3dab8c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1258>
  3daae0:	e1a00003 	mov	r0, r3
  3daae4:	e1a01008 	mov	r1, r8
  3daae8:	e5933000 	ldr	r3, [r3]
  3daaec:	e3a02002 	mov	r2, #2	; 0x2
  3daaf0:	e1a0e00f 	mov	lr, pc
  3daaf4:	e593f00c 	ldr	pc, [r3, #12]
  3daaf8:	e5953000 	ldr	r3, [r5]
  3daafc:	e5948014 	ldr	r8, [r4, #20]
  3dab00:	e3530000 	cmp	r3, #0	; 0x0
  3dab04:	e0888007 	add	r8, r8, r7
  3dab08:	e2888002 	add	r8, r8, #2	; 0x2
  3dab0c:	0a00017c 	beq	3db104 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x17d0>
  3dab10:	e1a00003 	mov	r0, r3
  3dab14:	e3a02002 	mov	r2, #2	; 0x2
  3dab18:	e5933000 	ldr	r3, [r3]
  3dab1c:	e1a01008 	mov	r1, r8
  3dab20:	e1a0e00f 	mov	lr, pc
  3dab24:	e593f00c 	ldr	pc, [r3, #12]
  3dab28:	e5953000 	ldr	r3, [r5]
  3dab2c:	e5942014 	ldr	r2, [r4, #20]
  3dab30:	e3530000 	cmp	r3, #0	; 0x0
  3dab34:	e0827007 	add	r7, r2, r7
  3dab38:	e2877004 	add	r7, r7, #4	; 0x4
  3dab3c:	0a000166 	beq	3db0dc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x17a8>
  3dab40:	e1a00003 	mov	r0, r3
  3dab44:	e1a01007 	mov	r1, r7
  3dab48:	e5933000 	ldr	r3, [r3]
  3dab4c:	e3a02002 	mov	r2, #2	; 0x2
  3dab50:	e1a0e00f 	mov	lr, pc
  3dab54:	e593f00c 	ldr	pc, [r3, #12]
  3dab58:	e5948014 	ldr	r8, [r4, #20]
  3dab5c:	e5943018 	ldr	r3, [r4, #24]
  3dab60:	e2866001 	add	r6, r6, #1	; 0x1
  3dab64:	e1a07006 	mov	r7, r6
  3dab68:	e0683003 	rsb	r3, r8, r3
  3dab6c:	e1a030c3 	asr	r3, r3, #1
  3dab70:	e0832103 	add	r2, r3, r3, lsl #2
  3dab74:	e0822202 	add	r2, r2, r2, lsl #4
  3dab78:	e0822402 	add	r2, r2, r2, lsl #8
  3dab7c:	e0822802 	add	r2, r2, r2, lsl #16
  3dab80:	e0832082 	add	r2, r3, r2, lsl #1
  3dab84:	e1520006 	cmp	r2, r6
  3dab88:	9a00000c 	bls	3dabc0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x128c>
  3dab8c:	e5953000 	ldr	r3, [r5]
  3dab90:	e0877087 	add	r7, r7, r7, lsl #1
  3dab94:	e3530000 	cmp	r3, #0	; 0x0
  3dab98:	e1a07087 	lsl	r7, r7, #1
  3dab9c:	e0888007 	add	r8, r8, r7
  3daba0:	1affffce 	bne	3daae0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x11ac>
  3daba4:	e59d300c 	ldr	r3, [sp, #12]
  3daba8:	e1a0000a 	mov	r0, sl
  3dabac:	e3a010a6 	mov	r1, #166	; 0xa6
  3dabb0:	e1a0200b 	mov	r2, fp
  3dabb4:	ebfe59f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3dabb8:	e5953000 	ldr	r3, [r5]
  3dabbc:	eaffffc7 	b	3daae0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x11ac>
  3dabc0:	e1a04009 	mov	r4, r9
  3dabc4:	e5953000 	ldr	r3, [r5]
  3dabc8:	e3530000 	cmp	r3, #0	; 0x0
  3dabcc:	0a0001ef 	beq	3db390 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1a5c>
  3dabd0:	e1a00003 	mov	r0, r3
  3dabd4:	e59d101c 	ldr	r1, [sp, #28]
  3dabd8:	e5933000 	ldr	r3, [r3]
  3dabdc:	e3a02004 	mov	r2, #4	; 0x4
  3dabe0:	e1a0e00f 	mov	lr, pc
  3dabe4:	e593f00c 	ldr	pc, [r3, #12]
  3dabe8:	e59dc010 	ldr	ip, [sp, #16]
  3dabec:	e3062db7 	movw	r2, #28087	; 0x6db7
  3dabf0:	e34b26db 	movt	r2, #46811	; 0xb6db
  3dabf4:	e59c100c 	ldr	r1, [ip, #12]
  3dabf8:	e59c3008 	ldr	r3, [ip, #8]
  3dabfc:	e0630001 	rsb	r0, r3, r1
  3dac00:	e1a00140 	asr	r0, r0, #2
  3dac04:	e0020092 	mul	r2, r2, r0
  3dac08:	e3520000 	cmp	r2, #0	; 0x0
  3dac0c:	0a00003a 	beq	3dacfc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x13c8>
  3dac10:	e51f2e08 	ldr	r2, [pc, #-3592]	; 3d9e10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4dc>
  3dac14:	e3a00000 	mov	r0, #0	; 0x0
  3dac18:	e51fbe0c 	ldr	fp, [pc, #-3596]	; 3d9e14 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4e0>
  3dac1c:	e1a0a000 	mov	sl, r0
  3dac20:	e08f2002 	add	r2, pc, r2
  3dac24:	e58d200c 	str	r2, [sp, #12]
  3dac28:	e51f2e18 	ldr	r2, [pc, #-3608]	; 3d9e18 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4e4>
  3dac2c:	e08fb00b 	add	fp, pc, fp
  3dac30:	e1a0800c 	mov	r8, ip
  3dac34:	e58d4014 	str	r4, [sp, #20]
  3dac38:	e08f2002 	add	r2, pc, r2
  3dac3c:	e1a09002 	mov	r9, r2
  3dac40:	e1a02280 	lsl	r2, r0, #5
  3dac44:	e0420100 	sub	r0, r2, r0, lsl #2
  3dac48:	e0836000 	add	r6, r3, r0
  3dac4c:	e7932000 	ldr	r2, [r3, r0]
  3dac50:	e5960004 	ldr	r0, [r6, #4]
  3dac54:	e0620000 	rsb	r0, r2, r0
  3dac58:	e1b002a0 	lsrs	r0, r0, #5
  3dac5c:	0a00001c 	beq	3dacd4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x13a0>
  3dac60:	e3a07000 	mov	r7, #0	; 0x0
  3dac64:	e1a04007 	mov	r4, r7
  3dac68:	ea00000b 	b	3dac9c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1368>
  3dac6c:	e1a00003 	mov	r0, r3
  3dac70:	e1a01007 	mov	r1, r7
  3dac74:	e5933000 	ldr	r3, [r3]
  3dac78:	e3a02006 	mov	r2, #6	; 0x6
  3dac7c:	e1a0e00f 	mov	lr, pc
  3dac80:	e593f00c 	ldr	pc, [r3, #12]
  3dac84:	e896000c 	ldm	r6, {r2, r3}
  3dac88:	e2844001 	add	r4, r4, #1	; 0x1
  3dac8c:	e1a07004 	mov	r7, r4
  3dac90:	e0623003 	rsb	r3, r2, r3
  3dac94:	e15402c3 	cmp	r4, r3, asr #5
  3dac98:	2a00000b 	bcs	3daccc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1398>
  3dac9c:	e5953000 	ldr	r3, [r5]
  3daca0:	e0827287 	add	r7, r2, r7, lsl #5
  3daca4:	e287700c 	add	r7, r7, #12	; 0xc
  3daca8:	e3530000 	cmp	r3, #0	; 0x0
  3dacac:	1affffee 	bne	3dac6c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1338>
  3dacb0:	e1a03009 	mov	r3, r9
  3dacb4:	e1a0000b 	mov	r0, fp
  3dacb8:	e3a010a6 	mov	r1, #166	; 0xa6
  3dacbc:	e59d200c 	ldr	r2, [sp, #12]
  3dacc0:	ebfe59ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3dacc4:	e5953000 	ldr	r3, [r5]
  3dacc8:	eaffffe7 	b	3dac6c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1338>
  3daccc:	e598100c 	ldr	r1, [r8, #12]
  3dacd0:	e5983008 	ldr	r3, [r8, #8]
  3dacd4:	e063c001 	rsb	ip, r3, r1
  3dacd8:	e3062db7 	movw	r2, #28087	; 0x6db7
  3dacdc:	e34b26db 	movt	r2, #46811	; 0xb6db
  3dace0:	e28aa001 	add	sl, sl, #1	; 0x1
  3dace4:	e1a0c14c 	asr	ip, ip, #2
  3dace8:	e1a0000a 	mov	r0, sl
  3dacec:	e0020c92 	mul	r2, r2, ip
  3dacf0:	e152000a 	cmp	r2, sl
  3dacf4:	8affffd1 	bhi	3dac40 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x130c>
  3dacf8:	e59d4014 	ldr	r4, [sp, #20]
  3dacfc:	e594100c 	ldr	r1, [r4, #12]
  3dad00:	e3083e39 	movw	r3, #36409	; 0x8e39
  3dad04:	e5940010 	ldr	r0, [r4, #16]
  3dad08:	e34338e3 	movt	r3, #14563	; 0x38e3
  3dad0c:	e59d2038 	ldr	r2, [sp, #56]
  3dad10:	e0610000 	rsb	r0, r1, r0
  3dad14:	e2822001 	add	r2, r2, #1	; 0x1
  3dad18:	e58d2038 	str	r2, [sp, #56]
  3dad1c:	e1a00140 	asr	r0, r0, #2
  3dad20:	e0030093 	mul	r3, r3, r0
  3dad24:	e1530002 	cmp	r3, r2
  3dad28:	8afffc57 	bhi	3d9e8c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x558>
  3dad2c:	e59d903c 	ldr	r9, [sp, #60]
  3dad30:	e51f0f1c 	ldr	r0, [pc, #-3868]	; 3d9e1c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4e8>
  3dad34:	e1a01009 	mov	r1, r9
  3dad38:	e08f0000 	add	r0, pc, r0
  3dad3c:	ebfe5611 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  3dad40:	e5953000 	ldr	r3, [r5]
  3dad44:	e3530000 	cmp	r3, #0	; 0x0
  3dad48:	0a0002d8 	beq	3db8b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f7c>
  3dad4c:	e1a00003 	mov	r0, r3
  3dad50:	e59d101c 	ldr	r1, [sp, #28]
  3dad54:	e3a02004 	mov	r2, #4	; 0x4
  3dad58:	e5933000 	ldr	r3, [r3]
  3dad5c:	e1a0e00f 	mov	lr, pc
  3dad60:	e593f00c 	ldr	pc, [r3, #12]
  3dad64:	e59d30e4 	ldr	r3, [sp, #228]
  3dad68:	e28d40c8 	add	r4, sp, #200	; 0xc8
  3dad6c:	e3a01000 	mov	r1, #0	; 0x0
  3dad70:	e3a02010 	mov	r2, #16	; 0x10
  3dad74:	e1a00004 	mov	r0, r4
  3dad78:	e58d3010 	str	r3, [sp, #16]
  3dad7c:	ebfe577b 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  3dad80:	e51f6f68 	ldr	r6, [pc, #-3944]	; 3d9e20 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x4ec>
  3dad84:	e28da0b8 	add	sl, sp, #184	; 0xb8
  3dad88:	e59dc024 	ldr	ip, [sp, #36]
  3dad8c:	e894000f 	ldm	r4, {r0, r1, r2, r3}
  3dad90:	e79ce006 	ldr	lr, [ip, r6]
  3dad94:	e89e0110 	ldm	lr, {r4, r8}
  3dad98:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  3dad9c:	e064c008 	rsb	ip, r4, r8
  3dada0:	e59d0010 	ldr	r0, [sp, #16]
  3dada4:	e1a0b24c 	asr	fp, ip, #4
  3dada8:	e150000b 	cmp	r0, fp
  3dadac:	30844200 	addcc	r4, r4, r0, lsl #4
  3dadb0:	358e4004 	strcc	r4, [lr, #4]
  3dadb4:	3a000015 	bcc	3dae10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x14dc>
  3dadb8:	e59d1010 	ldr	r1, [sp, #16]
  3dadbc:	e051700b 	subs	r7, r1, fp
  3dadc0:	0a000012 	beq	3dae10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x14dc>
  3dadc4:	e59e3008 	ldr	r3, [lr, #8]
  3dadc8:	e0683003 	rsb	r3, r8, r3
  3dadcc:	e1570243 	cmp	r7, r3, asr #4
  3dadd0:	8a000269 	bhi	3db77c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e48>
  3dadd4:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  3dadd8:	e28de0a8 	add	lr, sp, #168	; 0xa8
  3daddc:	e1a0c007 	mov	ip, r7
  3dade0:	e88e000f 	stm	lr, {r0, r1, r2, r3}
  3dade4:	e3580000 	cmp	r8, #0	; 0x0
  3dade8:	189e000f 	ldmne	lr, {r0, r1, r2, r3}
  3dadec:	1888000f 	stmne	r8, {r0, r1, r2, r3}
  3dadf0:	e25cc001 	subs	ip, ip, #1	; 0x1
  3dadf4:	e2888010 	add	r8, r8, #16	; 0x10
  3dadf8:	1afffff9 	bne	3dade4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x14b0>
  3dadfc:	e59d2024 	ldr	r2, [sp, #36]
  3dae00:	e7923006 	ldr	r3, [r2, r6]
  3dae04:	e5932004 	ldr	r2, [r3, #4]
  3dae08:	e0827207 	add	r7, r2, r7, lsl #4
  3dae0c:	e5837004 	str	r7, [r3, #4]
  3dae10:	e5953000 	ldr	r3, [r5]
  3dae14:	e3530000 	cmp	r3, #0	; 0x0
  3dae18:	0a00024d 	beq	3db754 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e20>
  3dae1c:	e1a00003 	mov	r0, r3
  3dae20:	e59d101c 	ldr	r1, [sp, #28]
  3dae24:	e3a02004 	mov	r2, #4	; 0x4
  3dae28:	e5933000 	ldr	r3, [r3]
  3dae2c:	e1a0e00f 	mov	lr, pc
  3dae30:	e593f00c 	ldr	pc, [r3, #12]
  3dae34:	e59f7af8 	ldr	r7, [pc, #2808]	; 3db934 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2000>
  3dae38:	e59d3024 	ldr	r3, [sp, #36]
  3dae3c:	e59d10e4 	ldr	r1, [sp, #228]
  3dae40:	e7930007 	ldr	r0, [r3, r7]
  3dae44:	eb007313 	bl	3f7a98 <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE7reserveEj>
  3dae48:	e59dc010 	ldr	ip, [sp, #16]
  3dae4c:	e35c0000 	cmp	ip, #0	; 0x0
  3dae50:	0a00013f 	beq	3db354 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1a20>
  3dae54:	e59f3adc 	ldr	r3, [pc, #2780]	; 3db938 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2004>
  3dae58:	e3a00000 	mov	r0, #0	; 0x0
  3dae5c:	e59d1024 	ldr	r1, [sp, #36]
  3dae60:	e08f3003 	add	r3, pc, r3
  3dae64:	e58d302c 	str	r3, [sp, #44]
  3dae68:	e59f3acc 	ldr	r3, [pc, #2764]	; 3db93c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2008>
  3dae6c:	e7911006 	ldr	r1, [r1, r6]
  3dae70:	e08f3003 	add	r3, pc, r3
  3dae74:	e58d3030 	str	r3, [sp, #48]
  3dae78:	e59f3ac0 	ldr	r3, [pc, #2752]	; 3db940 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x200c>
  3dae7c:	e58d0014 	str	r0, [sp, #20]
  3dae80:	e08f3003 	add	r3, pc, r3
  3dae84:	e58d3034 	str	r3, [sp, #52]
  3dae88:	e59f3ab4 	ldr	r3, [pc, #2740]	; 3db944 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2010>
  3dae8c:	e58d1028 	str	r1, [sp, #40]
  3dae90:	e08f3003 	add	r3, pc, r3
  3dae94:	e58d6018 	str	r6, [sp, #24]
  3dae98:	e58d3038 	str	r3, [sp, #56]
  3dae9c:	ea000015 	b	3daef8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x15c4>
  3daea0:	e59d200c 	ldr	r2, [sp, #12]
  3daea4:	e3720001 	cmn	r2, #1	; 0x1
  3daea8:	0a00000c 	beq	3daee0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x15ac>
  3daeac:	e59dc018 	ldr	ip, [sp, #24]
  3daeb0:	e59d0024 	ldr	r0, [sp, #36]
  3daeb4:	e59d1020 	ldr	r1, [sp, #32]
  3daeb8:	e790300c 	ldr	r3, [r0, ip]
  3daebc:	e3510000 	cmp	r1, #0	; 0x0
  3daec0:	e59dc00c 	ldr	ip, [sp, #12]
  3daec4:	e5933000 	ldr	r3, [r3]
  3daec8:	e0832202 	add	r2, r3, r2, lsl #4
  3daecc:	e7d3120c 	ldrb	r1, [r3, ip, lsl #4]
  3daed0:	e3811001 	orr	r1, r1, #1	; 0x1
  3daed4:	e7c3120c 	strb	r1, [r3, ip, lsl #4]
  3daed8:	15824008 	strne	r4, [r2, #8]
  3daedc:	0582400c 	streq	r4, [r2, #12]
  3daee0:	e59d0014 	ldr	r0, [sp, #20]
  3daee4:	e59d1010 	ldr	r1, [sp, #16]
  3daee8:	e2800001 	add	r0, r0, #1	; 0x1
  3daeec:	e58d0014 	str	r0, [sp, #20]
  3daef0:	e1510000 	cmp	r1, r0
  3daef4:	0a000115 	beq	3db350 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1a1c>
  3daef8:	e59d2028 	ldr	r2, [sp, #40]
  3daefc:	e59d3014 	ldr	r3, [sp, #20]
  3daf00:	e5926000 	ldr	r6, [r2]
  3daf04:	e1a08203 	lsl	r8, r3, #4
  3daf08:	e3a03000 	mov	r3, #0	; 0x0
  3daf0c:	e0864008 	add	r4, r6, r8
  3daf10:	e584300c 	str	r3, [r4, #12]
  3daf14:	e5843008 	str	r3, [r4, #8]
  3daf18:	e5953000 	ldr	r3, [r5]
  3daf1c:	e3530000 	cmp	r3, #0	; 0x0
  3daf20:	0a00012d 	beq	3db3dc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1aa8>
  3daf24:	e1a00003 	mov	r0, r3
  3daf28:	e3a02001 	mov	r2, #1	; 0x1
  3daf2c:	e5933000 	ldr	r3, [r3]
  3daf30:	e284a004 	add	sl, r4, #4	; 0x4
  3daf34:	e59d101c 	ldr	r1, [sp, #28]
  3daf38:	e1a0e00f 	mov	lr, pc
  3daf3c:	e593f00c 	ldr	pc, [r3, #12]
  3daf40:	e7d63008 	ldrb	r3, [r6, r8]
  3daf44:	e5dd20e4 	ldrb	r2, [sp, #228]
  3daf48:	e7c73092 	bfi	r3, r2, #1, #7
  3daf4c:	e7c63008 	strb	r3, [r6, r8]
  3daf50:	e5953000 	ldr	r3, [r5]
  3daf54:	e3530000 	cmp	r3, #0	; 0x0
  3daf58:	0a000116 	beq	3db3b8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1a84>
  3daf5c:	e1a00003 	mov	r0, r3
  3daf60:	e1a0100a 	mov	r1, sl
  3daf64:	e5933000 	ldr	r3, [r3]
  3daf68:	e3a02004 	mov	r2, #4	; 0x4
  3daf6c:	e1a0e00f 	mov	lr, pc
  3daf70:	e593f00c 	ldr	pc, [r3, #12]
  3daf74:	e5953000 	ldr	r3, [r5]
  3daf78:	e3530000 	cmp	r3, #0	; 0x0
  3daf7c:	0a0000df 	beq	3db300 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x19cc>
  3daf80:	e1a00003 	mov	r0, r3
  3daf84:	e59d101c 	ldr	r1, [sp, #28]
  3daf88:	e5933000 	ldr	r3, [r3]
  3daf8c:	e3a02001 	mov	r2, #1	; 0x1
  3daf90:	e1a0e00f 	mov	lr, pc
  3daf94:	e593f00c 	ldr	pc, [r3, #12]
  3daf98:	e5953000 	ldr	r3, [r5]
  3daf9c:	e5ddc0e4 	ldrb	ip, [sp, #228]
  3dafa0:	e3530000 	cmp	r3, #0	; 0x0
  3dafa4:	e58dc020 	str	ip, [sp, #32]
  3dafa8:	0a0000ca 	beq	3db2d8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x19a4>
  3dafac:	e1a00003 	mov	r0, r3
  3dafb0:	e59d101c 	ldr	r1, [sp, #28]
  3dafb4:	e5933000 	ldr	r3, [r3]
  3dafb8:	e3a02004 	mov	r2, #4	; 0x4
  3dafbc:	e1a0e00f 	mov	lr, pc
  3dafc0:	e593f00c 	ldr	pc, [r3, #12]
  3dafc4:	e5953000 	ldr	r3, [r5]
  3dafc8:	e59d00e4 	ldr	r0, [sp, #228]
  3dafcc:	e3530000 	cmp	r3, #0	; 0x0
  3dafd0:	e58d000c 	str	r0, [sp, #12]
  3dafd4:	0a0000d3 	beq	3db328 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x19f4>
  3dafd8:	e1a00003 	mov	r0, r3
  3dafdc:	e59d101c 	ldr	r1, [sp, #28]
  3dafe0:	e5933000 	ldr	r3, [r3]
  3dafe4:	e3a02002 	mov	r2, #2	; 0x2
  3dafe8:	e1a0e00f 	mov	lr, pc
  3dafec:	e593f00c 	ldr	pc, [r3, #12]
  3daff0:	e1ddbeb4 	ldrh	fp, [sp, #228]
  3daff4:	e3e01000 	mvn	r1, #0	; 0x0
  3daff8:	e5841008 	str	r1, [r4, #8]
  3daffc:	e35b0000 	cmp	fp, #0	; 0x0
  3db000:	0affffa6 	beq	3daea0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x156c>
  3db004:	e59d2024 	ldr	r2, [sp, #36]
  3db008:	e28d9f46 	add	r9, sp, #280	; 0x118
  3db00c:	e7926007 	ldr	r6, [r2, r7]
  3db010:	e5962004 	ldr	r2, [r6, #4]
  3db014:	e5963000 	ldr	r3, [r6]
  3db018:	e1c4b0bc 	strh	fp, [r4, #12]
  3db01c:	e0633002 	rsb	r3, r3, r2
  3db020:	e1a03143 	asr	r3, r3, #2
  3db024:	e5843008 	str	r3, [r4, #8]
  3db028:	e8960101 	ldm	r6, {r0, r8}
  3db02c:	e5291030 	str	r1, [r9, #-48]!
  3db030:	e1a03008 	mov	r3, r8
  3db034:	e0602008 	rsb	r2, r0, r8
  3db038:	e1a02142 	asr	r2, r2, #2
  3db03c:	e092a00b 	adds	sl, r2, fp
  3db040:	2080010a 	addcs	r0, r0, sl, lsl #2
  3db044:	25860004 	strcs	r0, [r6, #4]
  3db048:	2a000011 	bcs	3db094 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1760>
  3db04c:	e05aa002 	subs	sl, sl, r2
  3db050:	0a00000f 	beq	3db094 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1760>
  3db054:	e5962008 	ldr	r2, [r6, #8]
  3db058:	e0682002 	rsb	r2, r8, r2
  3db05c:	e15a0142 	cmp	sl, r2, asr #2
  3db060:	8a000172 	bhi	3db630 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1cfc>
  3db064:	e1a0200a 	mov	r2, sl
  3db068:	ea000000 	b	3db070 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x173c>
  3db06c:	e2833004 	add	r3, r3, #4	; 0x4
  3db070:	e3530000 	cmp	r3, #0	; 0x0
  3db074:	15831000 	strne	r1, [r3]
  3db078:	e2522001 	subs	r2, r2, #1	; 0x1
  3db07c:	1afffffa 	bne	3db06c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1738>
  3db080:	e59d0024 	ldr	r0, [sp, #36]
  3db084:	e7903007 	ldr	r3, [r0, r7]
  3db088:	e5932004 	ldr	r2, [r3, #4]
  3db08c:	e082210a 	add	r2, r2, sl, lsl #2
  3db090:	e5832004 	str	r2, [r3, #4]
  3db094:	e1d430bc 	ldrh	r3, [r4, #12]
  3db098:	e3530000 	cmp	r3, #0	; 0x0
  3db09c:	0affff7f 	beq	3daea0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x156c>
  3db0a0:	e59d1024 	ldr	r1, [sp, #36]
  3db0a4:	e5953000 	ldr	r3, [r5]
  3db0a8:	e5946008 	ldr	r6, [r4, #8]
  3db0ac:	e7912007 	ldr	r2, [r1, r7]
  3db0b0:	e3530000 	cmp	r3, #0	; 0x0
  3db0b4:	e5922000 	ldr	r2, [r2]
  3db0b8:	e0826106 	add	r6, r2, r6, lsl #2
  3db0bc:	0a000151 	beq	3db608 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1cd4>
  3db0c0:	e1a00003 	mov	r0, r3
  3db0c4:	e1a01006 	mov	r1, r6
  3db0c8:	e1a0210b 	lsl	r2, fp, #2
  3db0cc:	e5933000 	ldr	r3, [r3]
  3db0d0:	e1a0e00f 	mov	lr, pc
  3db0d4:	e593f00c 	ldr	pc, [r3, #12]
  3db0d8:	eaffff70 	b	3daea0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x156c>
  3db0dc:	e59f0864 	ldr	r0, [pc, #2148]	; 3db948 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2014>
  3db0e0:	e3a010a6 	mov	r1, #166	; 0xa6
  3db0e4:	e59f2860 	ldr	r2, [pc, #2144]	; 3db94c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2018>
  3db0e8:	e59f3860 	ldr	r3, [pc, #2144]	; 3db950 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x201c>
  3db0ec:	e08f0000 	add	r0, pc, r0
  3db0f0:	e08f2002 	add	r2, pc, r2
  3db0f4:	e08f3003 	add	r3, pc, r3
  3db0f8:	ebfe58a0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db0fc:	e5953000 	ldr	r3, [r5]
  3db100:	eafffe8e 	b	3dab40 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x120c>
  3db104:	e59d3018 	ldr	r3, [sp, #24]
  3db108:	e3a010a6 	mov	r1, #166	; 0xa6
  3db10c:	e59d0014 	ldr	r0, [sp, #20]
  3db110:	e08f2003 	add	r2, pc, r3
  3db114:	e59f3838 	ldr	r3, [pc, #2104]	; 3db954 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2020>
  3db118:	e08f3003 	add	r3, pc, r3
  3db11c:	ebfe5897 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db120:	e5953000 	ldr	r3, [r5]
  3db124:	eafffe79 	b	3dab10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x11dc>
  3db128:	e59f0828 	ldr	r0, [pc, #2088]	; 3db958 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2024>
  3db12c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db130:	e59f2824 	ldr	r2, [pc, #2084]	; 3db95c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2028>
  3db134:	e59f3824 	ldr	r3, [pc, #2084]	; 3db960 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x202c>
  3db138:	e08f0000 	add	r0, pc, r0
  3db13c:	e08f2002 	add	r2, pc, r2
  3db140:	e08f3003 	add	r3, pc, r3
  3db144:	ebfe588d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db148:	e5953000 	ldr	r3, [r5]
  3db14c:	eafffc4e 	b	3da28c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x958>
  3db150:	e59f280c 	ldr	r2, [pc, #2060]	; 3db964 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2030>
  3db154:	e28a000c 	add	r0, sl, #12	; 0xc
  3db158:	e1a01008 	mov	r1, r8
  3db15c:	e08f2002 	add	r2, pc, r2
  3db160:	eb00c497 	bl	40c3c4 <_ZNKSt6vectorIt13GameAllocatorItEE12_M_check_lenEjPKc>
  3db164:	e59a200c 	ldr	r2, [sl, #12]
  3db168:	e0622007 	rsb	r2, r2, r7
  3db16c:	e1a020c2 	asr	r2, r2, #1
  3db170:	e2503000 	subs	r3, r0, #0	; 0x0
  3db174:	01a05003 	moveq	r5, r3
  3db178:	1a000102 	bne	3db588 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1c54>
  3db17c:	e0851082 	add	r1, r5, r2, lsl #1
  3db180:	e1a02008 	mov	r2, r8
  3db184:	ea000000 	b	3db18c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1858>
  3db188:	e2811002 	add	r1, r1, #2	; 0x2
  3db18c:	e3510000 	cmp	r1, #0	; 0x0
  3db190:	13a0c000 	movne	ip, #0	; 0x0
  3db194:	11c1c0b0 	strhne	ip, [r1]
  3db198:	e2522001 	subs	r2, r2, #1	; 0x1
  3db19c:	1afffff9 	bne	3db188 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1854>
  3db1a0:	e59a100c 	ldr	r1, [sl, #12]
  3db1a4:	e1510007 	cmp	r1, r7
  3db1a8:	01a02005 	moveq	r2, r5
  3db1ac:	0a00000c 	beq	3db1e4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x18b0>
  3db1b0:	e2810002 	add	r0, r1, #2	; 0x2
  3db1b4:	e0600007 	rsb	r0, r0, r7
  3db1b8:	e3c0c001 	bic	ip, r0, #1	; 0x1
  3db1bc:	e28cc002 	add	ip, ip, #2	; 0x2
  3db1c0:	e0850002 	add	r0, r5, r2
  3db1c4:	e3500000 	cmp	r0, #0	; 0x0
  3db1c8:	119100b2 	ldrhne	r0, [r1, r2]
  3db1cc:	118500b2 	strhne	r0, [r5, r2]
  3db1d0:	e2822002 	add	r2, r2, #2	; 0x2
  3db1d4:	e152000c 	cmp	r2, ip
  3db1d8:	1afffff8 	bne	3db1c0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x188c>
  3db1dc:	e0811002 	add	r1, r1, r2
  3db1e0:	e0852002 	add	r2, r5, r2
  3db1e4:	e59a0010 	ldr	r0, [sl, #16]
  3db1e8:	e0828088 	add	r8, r2, r8, lsl #1
  3db1ec:	e1510000 	cmp	r1, r0
  3db1f0:	0a00000c 	beq	3db228 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x18f4>
  3db1f4:	e281c002 	add	ip, r1, #2	; 0x2
  3db1f8:	e3a02000 	mov	r2, #0	; 0x0
  3db1fc:	e06cc000 	rsb	ip, ip, r0
  3db200:	e3ccc001 	bic	ip, ip, #1	; 0x1
  3db204:	e28cc002 	add	ip, ip, #2	; 0x2
  3db208:	e0880002 	add	r0, r8, r2
  3db20c:	e3500000 	cmp	r0, #0	; 0x0
  3db210:	119100b2 	ldrhne	r0, [r1, r2]
  3db214:	118800b2 	strhne	r0, [r8, r2]
  3db218:	e2822002 	add	r2, r2, #2	; 0x2
  3db21c:	e152000c 	cmp	r2, ip
  3db220:	1afffff8 	bne	3db208 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x18d4>
  3db224:	e0888002 	add	r8, r8, r2
  3db228:	e59a000c 	ldr	r0, [sl, #12]
  3db22c:	e3500000 	cmp	r0, #0	; 0x0
  3db230:	0a000003 	beq	3db244 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1910>
  3db234:	e3a01000 	mov	r1, #0	; 0x0
  3db238:	e58d3004 	str	r3, [sp, #4]
  3db23c:	ebfec44f 	bl	38c380 <_Z10CustomFreePvi>
  3db240:	e59d3004 	ldr	r3, [sp, #4]
  3db244:	e59a2004 	ldr	r2, [sl, #4]
  3db248:	e0853003 	add	r3, r5, r3
  3db24c:	e59a1000 	ldr	r1, [sl]
  3db250:	e58a3014 	str	r3, [sl, #20]
  3db254:	e0612002 	rsb	r2, r1, r2
  3db258:	e58a8010 	str	r8, [sl, #16]
  3db25c:	e58a500c 	str	r5, [sl, #12]
  3db260:	e1a032c2 	asr	r3, r2, #5
  3db264:	e1a07083 	lsl	r7, r3, #1
  3db268:	e5993000 	ldr	r3, [r9]
  3db26c:	e3530000 	cmp	r3, #0	; 0x0
  3db270:	1afffca0 	bne	3da4f8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xbc4>
  3db274:	e59f26ec 	ldr	r2, [pc, #1772]	; 3db968 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2034>
  3db278:	e3a010a6 	mov	r1, #166	; 0xa6
  3db27c:	e59f36e8 	ldr	r3, [pc, #1768]	; 3db96c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2038>
  3db280:	e59d0020 	ldr	r0, [sp, #32]
  3db284:	e08f2002 	add	r2, pc, r2
  3db288:	e08f3003 	add	r3, pc, r3
  3db28c:	ebfe583b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db290:	e5993000 	ldr	r3, [r9]
  3db294:	eafffc97 	b	3da4f8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xbc4>
  3db298:	e0622003 	rsb	r2, r2, r3
  3db29c:	e59d3010 	ldr	r3, [sp, #16]
  3db2a0:	e1a01006 	mov	r1, r6
  3db2a4:	e2830008 	add	r0, r3, #8	; 0x8
  3db2a8:	e59d3044 	ldr	r3, [sp, #68]
  3db2ac:	eb00c840 	bl	40d3b4 <_ZNSt6vectorI12MaterialMesh13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  3db2b0:	eafffb27 	b	3d9f54 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x620>
  3db2b4:	e0622003 	rsb	r2, r2, r3
  3db2b8:	e59d3010 	ldr	r3, [sp, #16]
  3db2bc:	e2830014 	add	r0, r3, #20	; 0x14
  3db2c0:	e28d30b8 	add	r3, sp, #184	; 0xb8
  3db2c4:	eb00cac1 	bl	40ddd0 <_ZNSt6vectorI14PackedPosition13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  3db2c8:	e59dc010 	ldr	ip, [sp, #16]
  3db2cc:	e1a0000c 	mov	r0, ip
  3db2d0:	e59c8014 	ldr	r8, [ip, #20]
  3db2d4:	eafffde6 	b	3daa74 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1140>
  3db2d8:	e59f0690 	ldr	r0, [pc, #1680]	; 3db970 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x203c>
  3db2dc:	e3a010a6 	mov	r1, #166	; 0xa6
  3db2e0:	e59f268c 	ldr	r2, [pc, #1676]	; 3db974 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2040>
  3db2e4:	e59f368c 	ldr	r3, [pc, #1676]	; 3db978 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2044>
  3db2e8:	e08f0000 	add	r0, pc, r0
  3db2ec:	e08f2002 	add	r2, pc, r2
  3db2f0:	e08f3003 	add	r3, pc, r3
  3db2f4:	ebfe5821 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db2f8:	e5953000 	ldr	r3, [r5]
  3db2fc:	eaffff2a 	b	3dafac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1678>
  3db300:	e59f0674 	ldr	r0, [pc, #1652]	; 3db97c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2048>
  3db304:	e3a010a6 	mov	r1, #166	; 0xa6
  3db308:	e59f2670 	ldr	r2, [pc, #1648]	; 3db980 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x204c>
  3db30c:	e59f3670 	ldr	r3, [pc, #1648]	; 3db984 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2050>
  3db310:	e08f0000 	add	r0, pc, r0
  3db314:	e08f2002 	add	r2, pc, r2
  3db318:	e08f3003 	add	r3, pc, r3
  3db31c:	ebfe5817 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db320:	e5953000 	ldr	r3, [r5]
  3db324:	eaffff15 	b	3daf80 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x164c>
  3db328:	e59f0658 	ldr	r0, [pc, #1624]	; 3db988 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2054>
  3db32c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db330:	e59f2654 	ldr	r2, [pc, #1620]	; 3db98c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2058>
  3db334:	e59f3654 	ldr	r3, [pc, #1620]	; 3db990 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x205c>
  3db338:	e08f0000 	add	r0, pc, r0
  3db33c:	e08f2002 	add	r2, pc, r2
  3db340:	e08f3003 	add	r3, pc, r3
  3db344:	ebfe580d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db348:	e5953000 	ldr	r3, [r5]
  3db34c:	eaffff21 	b	3dafd8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x16a4>
  3db350:	e59d6018 	ldr	r6, [sp, #24]
  3db354:	e59dc024 	ldr	ip, [sp, #36]
  3db358:	e59d2040 	ldr	r2, [sp, #64]
  3db35c:	e59d0114 	ldr	r0, [sp, #276]
  3db360:	e79c3002 	ldr	r3, [ip, r2]
  3db364:	e79c2006 	ldr	r2, [ip, r6]
  3db368:	e5931000 	ldr	r1, [r3]
  3db36c:	e59f3620 	ldr	r3, [pc, #1568]	; 3db994 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2060>
  3db370:	e5922000 	ldr	r2, [r2]
  3db374:	e1500001 	cmp	r0, r1
  3db378:	e79c3003 	ldr	r3, [ip, r3]
  3db37c:	e5832000 	str	r2, [r3]
  3db380:	1a00009f 	bne	3db604 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1cd0>
  3db384:	e28ddf47 	add	sp, sp, #284	; 0x11c
  3db388:	ecbd8b02 	vldmia	sp!, {d8}
  3db38c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3db390:	e59f0600 	ldr	r0, [pc, #1536]	; 3db998 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2064>
  3db394:	e3a010a6 	mov	r1, #166	; 0xa6
  3db398:	e59f25fc 	ldr	r2, [pc, #1532]	; 3db99c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2068>
  3db39c:	e59f35fc 	ldr	r3, [pc, #1532]	; 3db9a0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x206c>
  3db3a0:	e08f0000 	add	r0, pc, r0
  3db3a4:	e08f2002 	add	r2, pc, r2
  3db3a8:	e08f3003 	add	r3, pc, r3
  3db3ac:	ebfe57f3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db3b0:	e5953000 	ldr	r3, [r5]
  3db3b4:	eafffe05 	b	3dabd0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x129c>
  3db3b8:	e59f25e4 	ldr	r2, [pc, #1508]	; 3db9a4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2070>
  3db3bc:	e3a010a6 	mov	r1, #166	; 0xa6
  3db3c0:	e59f35e0 	ldr	r3, [pc, #1504]	; 3db9a8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2074>
  3db3c4:	e59d0038 	ldr	r0, [sp, #56]
  3db3c8:	e08f2002 	add	r2, pc, r2
  3db3cc:	e08f3003 	add	r3, pc, r3
  3db3d0:	ebfe57ea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db3d4:	e5953000 	ldr	r3, [r5]
  3db3d8:	eafffedf 	b	3daf5c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1628>
  3db3dc:	e59d3034 	ldr	r3, [sp, #52]
  3db3e0:	e3a010a6 	mov	r1, #166	; 0xa6
  3db3e4:	e59d002c 	ldr	r0, [sp, #44]
  3db3e8:	e59d2030 	ldr	r2, [sp, #48]
  3db3ec:	ebfe57e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db3f0:	e5953000 	ldr	r3, [r5]
  3db3f4:	eafffeca 	b	3daf24 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x15f0>
  3db3f8:	e59f05ac 	ldr	r0, [pc, #1452]	; 3db9ac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2078>
  3db3fc:	e3a010a6 	mov	r1, #166	; 0xa6
  3db400:	e59f25a8 	ldr	r2, [pc, #1448]	; 3db9b0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x207c>
  3db404:	e59f35a8 	ldr	r3, [pc, #1448]	; 3db9b4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2080>
  3db408:	e08f0000 	add	r0, pc, r0
  3db40c:	e08f2002 	add	r2, pc, r2
  3db410:	e08f3003 	add	r3, pc, r3
  3db414:	ebfe57d9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db418:	e5953000 	ldr	r3, [r5]
  3db41c:	eafffb77 	b	3da200 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x8cc>
  3db420:	e59f0590 	ldr	r0, [pc, #1424]	; 3db9b8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2084>
  3db424:	e3a010a6 	mov	r1, #166	; 0xa6
  3db428:	e59f258c 	ldr	r2, [pc, #1420]	; 3db9bc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2088>
  3db42c:	e59f358c 	ldr	r3, [pc, #1420]	; 3db9c0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x208c>
  3db430:	e08f0000 	add	r0, pc, r0
  3db434:	e08f2002 	add	r2, pc, r2
  3db438:	e08f3003 	add	r3, pc, r3
  3db43c:	ebfe57cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db440:	e5953000 	ldr	r3, [r5]
  3db444:	eafffbca 	b	3da374 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xa40>
  3db448:	e59f0574 	ldr	r0, [pc, #1396]	; 3db9c4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2090>
  3db44c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db450:	e59f2570 	ldr	r2, [pc, #1392]	; 3db9c8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2094>
  3db454:	e59f3570 	ldr	r3, [pc, #1392]	; 3db9cc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2098>
  3db458:	e08f0000 	add	r0, pc, r0
  3db45c:	e08f2002 	add	r2, pc, r2
  3db460:	e08f3003 	add	r3, pc, r3
  3db464:	ebfe57c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db468:	e5953000 	ldr	r3, [r5]
  3db46c:	eafffc63 	b	3da600 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xccc>
  3db470:	e59f0558 	ldr	r0, [pc, #1368]	; 3db9d0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x209c>
  3db474:	e3a010a6 	mov	r1, #166	; 0xa6
  3db478:	e59f2554 	ldr	r2, [pc, #1364]	; 3db9d4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20a0>
  3db47c:	e59f3554 	ldr	r3, [pc, #1364]	; 3db9d8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20a4>
  3db480:	e08f0000 	add	r0, pc, r0
  3db484:	e08f2002 	add	r2, pc, r2
  3db488:	e08f3003 	add	r3, pc, r3
  3db48c:	ebfe57bb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db490:	e5953000 	ldr	r3, [r5]
  3db494:	eafffc50 	b	3da5dc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xca8>
  3db498:	e59f053c 	ldr	r0, [pc, #1340]	; 3db9dc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20a8>
  3db49c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db4a0:	e59f2538 	ldr	r2, [pc, #1336]	; 3db9e0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20ac>
  3db4a4:	e59f3538 	ldr	r3, [pc, #1336]	; 3db9e4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20b0>
  3db4a8:	e08f0000 	add	r0, pc, r0
  3db4ac:	e08f2002 	add	r2, pc, r2
  3db4b0:	e08f3003 	add	r3, pc, r3
  3db4b4:	ebfe57b1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db4b8:	e5953000 	ldr	r3, [r5]
  3db4bc:	eafffafa 	b	3da0ac <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x778>
  3db4c0:	e59f0520 	ldr	r0, [pc, #1312]	; 3db9e8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20b4>
  3db4c4:	e3a010a6 	mov	r1, #166	; 0xa6
  3db4c8:	e59f251c 	ldr	r2, [pc, #1308]	; 3db9ec <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20b8>
  3db4cc:	e59f351c 	ldr	r3, [pc, #1308]	; 3db9f0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20bc>
  3db4d0:	e08f0000 	add	r0, pc, r0
  3db4d4:	e08f2002 	add	r2, pc, r2
  3db4d8:	e08f3003 	add	r3, pc, r3
  3db4dc:	ebfe57a7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db4e0:	e5953000 	ldr	r3, [r5]
  3db4e4:	eafffa6e 	b	3d9ea4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x570>
  3db4e8:	e59f0504 	ldr	r0, [pc, #1284]	; 3db9f4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20c0>
  3db4ec:	e3a010a6 	mov	r1, #166	; 0xa6
  3db4f0:	e59f2500 	ldr	r2, [pc, #1280]	; 3db9f8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20c4>
  3db4f4:	e59f3500 	ldr	r3, [pc, #1280]	; 3db9fc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20c8>
  3db4f8:	e08f0000 	add	r0, pc, r0
  3db4fc:	e08f2002 	add	r2, pc, r2
  3db500:	e08f3003 	add	r3, pc, r3
  3db504:	ebfe579d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db508:	e5953000 	ldr	r3, [r5]
  3db50c:	eafffd3c 	b	3daa04 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x10d0>
  3db510:	e59f04e8 	ldr	r0, [pc, #1256]	; 3dba00 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20cc>
  3db514:	e3a010a6 	mov	r1, #166	; 0xa6
  3db518:	e59f24e4 	ldr	r2, [pc, #1252]	; 3dba04 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20d0>
  3db51c:	e59f34e4 	ldr	r3, [pc, #1252]	; 3dba08 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20d4>
  3db520:	e08f0000 	add	r0, pc, r0
  3db524:	e08f2002 	add	r2, pc, r2
  3db528:	e08f3003 	add	r3, pc, r3
  3db52c:	ebfe5793 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db530:	e5953000 	ldr	r3, [r5]
  3db534:	eafffd29 	b	3da9e0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x10ac>
  3db538:	e59f04cc 	ldr	r0, [pc, #1228]	; 3dba0c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20d8>
  3db53c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db540:	e59f24c8 	ldr	r2, [pc, #1224]	; 3dba10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20dc>
  3db544:	e59f34c8 	ldr	r3, [pc, #1224]	; 3dba14 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20e0>
  3db548:	e08f0000 	add	r0, pc, r0
  3db54c:	e08f2002 	add	r2, pc, r2
  3db550:	e08f3003 	add	r3, pc, r3
  3db554:	ebfe5789 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db558:	e5953000 	ldr	r3, [r5]
  3db55c:	eafffc39 	b	3da648 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xd14>
  3db560:	e59f04b0 	ldr	r0, [pc, #1200]	; 3dba18 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20e4>
  3db564:	e3a010a6 	mov	r1, #166	; 0xa6
  3db568:	e59f24ac 	ldr	r2, [pc, #1196]	; 3dba1c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20e8>
  3db56c:	e59f34ac 	ldr	r3, [pc, #1196]	; 3dba20 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20ec>
  3db570:	e08f0000 	add	r0, pc, r0
  3db574:	e08f2002 	add	r2, pc, r2
  3db578:	e08f3003 	add	r3, pc, r3
  3db57c:	ebfe577f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db580:	e5953000 	ldr	r3, [r5]
  3db584:	eafffc26 	b	3da624 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0xcf0>
  3db588:	e1a03083 	lsl	r3, r3, #1
  3db58c:	e58d2008 	str	r2, [sp, #8]
  3db590:	e1a00003 	mov	r0, r3
  3db594:	e58d3004 	str	r3, [sp, #4]
  3db598:	ebfec372 	bl	38c368 <_Z11CustomAllocj>
  3db59c:	e59d3004 	ldr	r3, [sp, #4]
  3db5a0:	e59d2008 	ldr	r2, [sp, #8]
  3db5a4:	e1a05000 	mov	r5, r0
  3db5a8:	eafffef3 	b	3db17c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1848>
  3db5ac:	e0622003 	rsb	r2, r2, r3
  3db5b0:	e1a01007 	mov	r1, r7
  3db5b4:	e1a00004 	mov	r0, r4
  3db5b8:	e1a03006 	mov	r3, r6
  3db5bc:	eb00c5f2 	bl	40cd8c <_ZNSt6vectorI12Intersection13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  3db5c0:	eafff97d 	b	3d9bbc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x288>
  3db5c4:	e0612002 	rsb	r2, r1, r2
  3db5c8:	e284000c 	add	r0, r4, #12	; 0xc
  3db5cc:	e1a01006 	mov	r1, r6
  3db5d0:	e28d30f0 	add	r3, sp, #240	; 0xf0
  3db5d4:	eb00c4cb 	bl	40c908 <_ZNSt6vectorI10PhysicMesh13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  3db5d8:	eafff924 	b	3d9a70 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x13c>
  3db5dc:	e59f0440 	ldr	r0, [pc, #1088]	; 3dba24 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20f0>
  3db5e0:	e3a010a6 	mov	r1, #166	; 0xa6
  3db5e4:	e59f243c 	ldr	r2, [pc, #1084]	; 3dba28 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20f4>
  3db5e8:	e59f343c 	ldr	r3, [pc, #1084]	; 3dba2c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20f8>
  3db5ec:	e08f0000 	add	r0, pc, r0
  3db5f0:	e08f2002 	add	r2, pc, r2
  3db5f4:	e08f3003 	add	r3, pc, r3
  3db5f8:	ebfe5760 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db5fc:	e5953000 	ldr	r3, [r5]
  3db600:	eafff8dc 	b	3d9978 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x44>
  3db604:	ebfe5508 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3db608:	e59f0420 	ldr	r0, [pc, #1056]	; 3dba30 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x20fc>
  3db60c:	e3a010a6 	mov	r1, #166	; 0xa6
  3db610:	e59f241c 	ldr	r2, [pc, #1052]	; 3dba34 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2100>
  3db614:	e59f341c 	ldr	r3, [pc, #1052]	; 3dba38 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2104>
  3db618:	e08f0000 	add	r0, pc, r0
  3db61c:	e08f2002 	add	r2, pc, r2
  3db620:	e08f3003 	add	r3, pc, r3
  3db624:	ebfe5755 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db628:	e5953000 	ldr	r3, [r5]
  3db62c:	eafffea3 	b	3db0c0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x178c>
  3db630:	e59f2404 	ldr	r2, [pc, #1028]	; 3dba3c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2108>
  3db634:	e1a00006 	mov	r0, r6
  3db638:	e1a0100a 	mov	r1, sl
  3db63c:	e08f2002 	add	r2, pc, r2
  3db640:	eb00cae1 	bl	40e1cc <_ZNKSt6vectorI11TriangleUID13GameAllocatorIS0_EE12_M_check_lenEjPKc>
  3db644:	e5961000 	ldr	r1, [r6]
  3db648:	e0611008 	rsb	r1, r1, r8
  3db64c:	e1a01141 	asr	r1, r1, #2
  3db650:	e2503000 	subs	r3, r0, #0	; 0x0
  3db654:	01a06003 	moveq	r6, r3
  3db658:	0a000007 	beq	3db67c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1d48>
  3db65c:	e1a03103 	lsl	r3, r3, #2
  3db660:	e58d1008 	str	r1, [sp, #8]
  3db664:	e1a00003 	mov	r0, r3
  3db668:	e58d3004 	str	r3, [sp, #4]
  3db66c:	ebfec33d 	bl	38c368 <_Z11CustomAllocj>
  3db670:	e59d3004 	ldr	r3, [sp, #4]
  3db674:	e59d1008 	ldr	r1, [sp, #8]
  3db678:	e1a06000 	mov	r6, r0
  3db67c:	e0861101 	add	r1, r6, r1, lsl #2
  3db680:	e1a0200a 	mov	r2, sl
  3db684:	ea000000 	b	3db68c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1d58>
  3db688:	e2811004 	add	r1, r1, #4	; 0x4
  3db68c:	e3510000 	cmp	r1, #0	; 0x0
  3db690:	15990000 	ldrne	r0, [r9]
  3db694:	15810000 	strne	r0, [r1]
  3db698:	e2522001 	subs	r2, r2, #1	; 0x1
  3db69c:	1afffff9 	bne	3db688 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1d54>
  3db6a0:	e59dc024 	ldr	ip, [sp, #36]
  3db6a4:	e79c1007 	ldr	r1, [ip, r7]
  3db6a8:	e5911000 	ldr	r1, [r1]
  3db6ac:	e0610008 	rsb	r0, r1, r8
  3db6b0:	e3c0c003 	bic	ip, r0, #3	; 0x3
  3db6b4:	ea000004 	b	3db6cc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1d98>
  3db6b8:	e0860002 	add	r0, r6, r2
  3db6bc:	e3500000 	cmp	r0, #0	; 0x0
  3db6c0:	17910002 	ldrne	r0, [r1, r2]
  3db6c4:	17860002 	strne	r0, [r6, r2]
  3db6c8:	e2822004 	add	r2, r2, #4	; 0x4
  3db6cc:	e152000c 	cmp	r2, ip
  3db6d0:	1afffff8 	bne	3db6b8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1d84>
  3db6d4:	e59d0024 	ldr	r0, [sp, #36]
  3db6d8:	e0862002 	add	r2, r6, r2
  3db6dc:	e082a10a 	add	sl, r2, sl, lsl #2
  3db6e0:	e3a02000 	mov	r2, #0	; 0x0
  3db6e4:	e7901007 	ldr	r1, [r0, r7]
  3db6e8:	e5910004 	ldr	r0, [r1, #4]
  3db6ec:	e0680000 	rsb	r0, r8, r0
  3db6f0:	e3c00003 	bic	r0, r0, #3	; 0x3
  3db6f4:	ea000004 	b	3db70c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1dd8>
  3db6f8:	e08a1002 	add	r1, sl, r2
  3db6fc:	e3510000 	cmp	r1, #0	; 0x0
  3db700:	17981002 	ldrne	r1, [r8, r2]
  3db704:	178a1002 	strne	r1, [sl, r2]
  3db708:	e2822004 	add	r2, r2, #4	; 0x4
  3db70c:	e1520000 	cmp	r2, r0
  3db710:	1afffff8 	bne	3db6f8 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1dc4>
  3db714:	e59dc024 	ldr	ip, [sp, #36]
  3db718:	e08aa002 	add	sl, sl, r2
  3db71c:	e79c1007 	ldr	r1, [ip, r7]
  3db720:	e5910000 	ldr	r0, [r1]
  3db724:	e3500000 	cmp	r0, #0	; 0x0
  3db728:	0a000003 	beq	3db73c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e08>
  3db72c:	e3a01000 	mov	r1, #0	; 0x0
  3db730:	e58d3004 	str	r3, [sp, #4]
  3db734:	ebfec311 	bl	38c380 <_Z10CustomFreePvi>
  3db738:	e59d3004 	ldr	r3, [sp, #4]
  3db73c:	e59d0024 	ldr	r0, [sp, #36]
  3db740:	e0863003 	add	r3, r6, r3
  3db744:	e7902007 	ldr	r2, [r0, r7]
  3db748:	e5823008 	str	r3, [r2, #8]
  3db74c:	e8820440 	stm	r2, {r6, sl}
  3db750:	eafffe4f 	b	3db094 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1760>
  3db754:	e59f02e4 	ldr	r0, [pc, #740]	; 3dba40 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x210c>
  3db758:	e3a010a6 	mov	r1, #166	; 0xa6
  3db75c:	e59f22e0 	ldr	r2, [pc, #736]	; 3dba44 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2110>
  3db760:	e59f32e0 	ldr	r3, [pc, #736]	; 3dba48 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2114>
  3db764:	e08f0000 	add	r0, pc, r0
  3db768:	e08f2002 	add	r2, pc, r2
  3db76c:	e08f3003 	add	r3, pc, r3
  3db770:	ebfe5702 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db774:	e5953000 	ldr	r3, [r5]
  3db778:	eafffda7 	b	3dae1c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x14e8>
  3db77c:	eb010d37 	bl	41ec60 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x6448>
  3db780:	e30f3fff 	movw	r3, #65535	; 0xffff
  3db784:	e3403fff 	movt	r3, #4095	; 0xfff
  3db788:	e3e0420f 	mvn	r4, #-268435456	; 0xf0000000
  3db78c:	e0603003 	rsb	r3, r0, r3
  3db790:	e1570003 	cmp	r7, r3
  3db794:	8a000042 	bhi	3db8a4 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f70>
  3db798:	e1500007 	cmp	r0, r7
  3db79c:	20803000 	addcs	r3, r0, r0
  3db7a0:	30803007 	addcc	r3, r0, r7
  3db7a4:	e1500003 	cmp	r0, r3
  3db7a8:	8a000038 	bhi	3db890 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f5c>
  3db7ac:	e1530004 	cmp	r3, r4
  3db7b0:	31a04003 	movcc	r4, r3
  3db7b4:	e3540000 	cmp	r4, #0	; 0x0
  3db7b8:	01a09004 	moveq	r9, r4
  3db7bc:	1a000033 	bne	3db890 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f5c>
  3db7c0:	e084c20b 	add	ip, r4, fp, lsl #4
  3db7c4:	e1a0e007 	mov	lr, r7
  3db7c8:	ea000000 	b	3db7d0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e9c>
  3db7cc:	e28cc010 	add	ip, ip, #16	; 0x10
  3db7d0:	e35c0000 	cmp	ip, #0	; 0x0
  3db7d4:	189a000f 	ldmne	sl, {r0, r1, r2, r3}
  3db7d8:	188c000f 	stmne	ip, {r0, r1, r2, r3}
  3db7dc:	e25ee001 	subs	lr, lr, #1	; 0x1
  3db7e0:	1afffff9 	bne	3db7cc <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e98>
  3db7e4:	e59dc024 	ldr	ip, [sp, #36]
  3db7e8:	e79c3006 	ldr	r3, [ip, r6]
  3db7ec:	e1a0c00e 	mov	ip, lr
  3db7f0:	e593e000 	ldr	lr, [r3]
  3db7f4:	e06eb008 	rsb	fp, lr, r8
  3db7f8:	e3cbb00f 	bic	fp, fp, #15	; 0xf
  3db7fc:	ea000004 	b	3db814 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1ee0>
  3db800:	e094a00c 	adds	sl, r4, ip
  3db804:	108e300c 	addne	r3, lr, ip
  3db808:	e28cc010 	add	ip, ip, #16	; 0x10
  3db80c:	1893000f 	ldmne	r3, {r0, r1, r2, r3}
  3db810:	188a000f 	stmne	sl, {r0, r1, r2, r3}
  3db814:	e15c000b 	cmp	ip, fp
  3db818:	1afffff8 	bne	3db800 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1ecc>
  3db81c:	e59d0024 	ldr	r0, [sp, #36]
  3db820:	e084c00c 	add	ip, r4, ip
  3db824:	e08c7207 	add	r7, ip, r7, lsl #4
  3db828:	e3a0c000 	mov	ip, #0	; 0x0
  3db82c:	e7903006 	ldr	r3, [r0, r6]
  3db830:	e593a004 	ldr	sl, [r3, #4]
  3db834:	e068a00a 	rsb	sl, r8, sl
  3db838:	e3caa00f 	bic	sl, sl, #15	; 0xf
  3db83c:	ea000004 	b	3db854 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f20>
  3db840:	e097e00c 	adds	lr, r7, ip
  3db844:	1088300c 	addne	r3, r8, ip
  3db848:	e28cc010 	add	ip, ip, #16	; 0x10
  3db84c:	1893000f 	ldmne	r3, {r0, r1, r2, r3}
  3db850:	188e000f 	stmne	lr, {r0, r1, r2, r3}
  3db854:	e15c000a 	cmp	ip, sl
  3db858:	1afffff8 	bne	3db840 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f0c>
  3db85c:	e59d1024 	ldr	r1, [sp, #36]
  3db860:	e087700c 	add	r7, r7, ip
  3db864:	e7913006 	ldr	r3, [r1, r6]
  3db868:	e5930000 	ldr	r0, [r3]
  3db86c:	e3500000 	cmp	r0, #0	; 0x0
  3db870:	0a000001 	beq	3db87c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1f48>
  3db874:	e3a01000 	mov	r1, #0	; 0x0
  3db878:	ebfec2c0 	bl	38c380 <_Z10CustomFreePvi>
  3db87c:	e59d2024 	ldr	r2, [sp, #36]
  3db880:	e0849009 	add	r9, r4, r9
  3db884:	e7923006 	ldr	r3, [r2, r6]
  3db888:	e8830290 	stm	r3, {r4, r7, r9}
  3db88c:	eafffd5f 	b	3dae10 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x14dc>
  3db890:	e1a09204 	lsl	r9, r4, #4
  3db894:	e1a00009 	mov	r0, r9
  3db898:	ebfec2b2 	bl	38c368 <_Z11CustomAllocj>
  3db89c:	e1a04000 	mov	r4, r0
  3db8a0:	eaffffc6 	b	3db7c0 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e8c>
  3db8a4:	e59f01a0 	ldr	r0, [pc, #416]	; 3dba4c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2118>
  3db8a8:	e08f0000 	add	r0, pc, r0
  3db8ac:	eb21771f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3db8b0:	e59f0198 	ldr	r0, [pc, #408]	; 3dba50 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x211c>
  3db8b4:	e3a010a6 	mov	r1, #166	; 0xa6
  3db8b8:	e59f2194 	ldr	r2, [pc, #404]	; 3dba54 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2120>
  3db8bc:	e59f3194 	ldr	r3, [pc, #404]	; 3dba58 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2124>
  3db8c0:	e08f0000 	add	r0, pc, r0
  3db8c4:	e08f2002 	add	r2, pc, r2
  3db8c8:	e08f3003 	add	r3, pc, r3
  3db8cc:	ebfe56ab 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db8d0:	e5953000 	ldr	r3, [r5]
  3db8d4:	eafffd1c 	b	3dad4c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1418>
  3db8d8:	e59f017c 	ldr	r0, [pc, #380]	; 3dba5c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2128>
  3db8dc:	e08f0000 	add	r0, pc, r0
  3db8e0:	eb217712 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3db8e4:	e59f0174 	ldr	r0, [pc, #372]	; 3dba60 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x212c>
  3db8e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3db8ec:	e59f2170 	ldr	r2, [pc, #368]	; 3dba64 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2130>
  3db8f0:	e59f3170 	ldr	r3, [pc, #368]	; 3dba68 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2134>
  3db8f4:	e08f0000 	add	r0, pc, r0
  3db8f8:	e08f2002 	add	r2, pc, r2
  3db8fc:	e08f3003 	add	r3, pc, r3
  3db900:	ebfe569e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db904:	e5953000 	ldr	r3, [r5]
  3db908:	eafff883 	b	3d9b1c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1e8>
  3db90c:	e59f0158 	ldr	r0, [pc, #344]	; 3dba6c <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2138>
  3db910:	e3a010a6 	mov	r1, #166	; 0xa6
  3db914:	e59f2154 	ldr	r2, [pc, #340]	; 3dba70 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x213c>
  3db918:	e59f3154 	ldr	r3, [pc, #340]	; 3dba74 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x2140>
  3db91c:	e08f0000 	add	r0, pc, r0
  3db920:	e08f2002 	add	r2, pc, r2
  3db924:	e08f3003 	add	r3, pc, r3
  3db928:	ebfe5694 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3db92c:	e5953000 	ldr	r3, [r5]
  3db930:	eafff86d 	b	3d9aec <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE+0x1b8>
  3db934:	000006f0 	.word	0x000006f0
  3db938:	0094ef34 	.word	0x0094ef34
  3db93c:	009571a0 	.word	0x009571a0
  3db940:	0094ef50 	.word	0x0094ef50
  3db944:	0094ef04 	.word	0x0094ef04
  3db948:	0094eca8 	.word	0x0094eca8
  3db94c:	00956f20 	.word	0x00956f20
  3db950:	0094ecdc 	.word	0x0094ecdc
  3db954:	0094ecb8 	.word	0x0094ecb8
  3db958:	0094ec5c 	.word	0x0094ec5c
  3db95c:	00956ed4 	.word	0x00956ed4
  3db960:	0094ec90 	.word	0x0094ec90
  3db964:	008b464c 	.word	0x008b464c
  3db968:	00956d8c 	.word	0x00956d8c
  3db96c:	0094eb48 	.word	0x0094eb48
  3db970:	0094eaac 	.word	0x0094eaac
  3db974:	00956d24 	.word	0x00956d24
  3db978:	0094eae0 	.word	0x0094eae0
  3db97c:	0094ea84 	.word	0x0094ea84
  3db980:	00956cfc 	.word	0x00956cfc
  3db984:	0094eab8 	.word	0x0094eab8
  3db988:	0094ea5c 	.word	0x0094ea5c
  3db98c:	00956cd4 	.word	0x00956cd4
  3db990:	0094ea90 	.word	0x0094ea90
  3db994:	00002c64 	.word	0x00002c64
  3db998:	0094e9f4 	.word	0x0094e9f4
  3db99c:	00956c6c 	.word	0x00956c6c
  3db9a0:	0094ea28 	.word	0x0094ea28
  3db9a4:	00956c48 	.word	0x00956c48
  3db9a8:	0094ea04 	.word	0x0094ea04
  3db9ac:	0094e98c 	.word	0x0094e98c
  3db9b0:	00956c04 	.word	0x00956c04
  3db9b4:	0094e9c0 	.word	0x0094e9c0
  3db9b8:	0094e964 	.word	0x0094e964
  3db9bc:	00956bdc 	.word	0x00956bdc
  3db9c0:	0094e998 	.word	0x0094e998
  3db9c4:	0094e93c 	.word	0x0094e93c
  3db9c8:	00956bb4 	.word	0x00956bb4
  3db9cc:	0094e970 	.word	0x0094e970
  3db9d0:	0094e914 	.word	0x0094e914
  3db9d4:	00956b8c 	.word	0x00956b8c
  3db9d8:	0094e948 	.word	0x0094e948
  3db9dc:	0094e8ec 	.word	0x0094e8ec
  3db9e0:	00956b64 	.word	0x00956b64
  3db9e4:	0094e920 	.word	0x0094e920
  3db9e8:	0094e8c4 	.word	0x0094e8c4
  3db9ec:	00956b3c 	.word	0x00956b3c
  3db9f0:	0094e8f8 	.word	0x0094e8f8
  3db9f4:	0094e89c 	.word	0x0094e89c
  3db9f8:	00956b14 	.word	0x00956b14
  3db9fc:	0094e8d0 	.word	0x0094e8d0
  3dba00:	0094e874 	.word	0x0094e874
  3dba04:	00956aec 	.word	0x00956aec
  3dba08:	0094e8a8 	.word	0x0094e8a8
  3dba0c:	0094e84c 	.word	0x0094e84c
  3dba10:	00956ac4 	.word	0x00956ac4
  3dba14:	0094e880 	.word	0x0094e880
  3dba18:	0094e824 	.word	0x0094e824
  3dba1c:	00956a9c 	.word	0x00956a9c
  3dba20:	0094e858 	.word	0x0094e858
  3dba24:	0094e7a8 	.word	0x0094e7a8
  3dba28:	00956a20 	.word	0x00956a20
  3dba2c:	0094e7dc 	.word	0x0094e7dc
  3dba30:	0094e77c 	.word	0x0094e77c
  3dba34:	009569f4 	.word	0x009569f4
  3dba38:	0094e7b0 	.word	0x0094e7b0
  3dba3c:	008b416c 	.word	0x008b416c
  3dba40:	0094e630 	.word	0x0094e630
  3dba44:	009568a8 	.word	0x009568a8
  3dba48:	0094e664 	.word	0x0094e664
  3dba4c:	008b3f00 	.word	0x008b3f00
  3dba50:	0094e4d4 	.word	0x0094e4d4
  3dba54:	0095674c 	.word	0x0095674c
  3dba58:	0094e508 	.word	0x0094e508
  3dba5c:	008b3ecc 	.word	0x008b3ecc
  3dba60:	0094e4a0 	.word	0x0094e4a0
  3dba64:	00956718 	.word	0x00956718
  3dba68:	0094e4d4 	.word	0x0094e4d4
  3dba6c:	0094e478 	.word	0x0094e478
  3dba70:	009566f0 	.word	0x009566f0
  3dba74:	0094e4ac 	.word	0x0094e4ac
