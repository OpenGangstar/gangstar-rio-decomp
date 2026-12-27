/* _ZN7Vehicle8_setFireEi
 * Vehicle::_setFire(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30389
 * Address: 0x006239e0  Size: 0x3e8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30389
 * Status: analysis listing
 */

006239e0 <_ZN7Vehicle8_setFireEi>:
  6239e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  6239e4:	e59032dc 	ldr	r3, [r0, #732]
  6239e8:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  6239ec:	e1a04000 	mov	r4, r0
  6239f0:	e3530000 	cmp	r3, #0	; 0x0
  6239f4:	ba00000e 	blt	623a34 <_ZN7Vehicle8_setFireEi+0x54>
  6239f8:	e3a05000 	mov	r5, #0	; 0x0
  6239fc:	e1a06005 	mov	r6, r5
  623a00:	ea000002 	b	623a10 <_ZN7Vehicle8_setFireEi+0x30>
  623a04:	e59432dc 	ldr	r3, [r4, #732]
  623a08:	e1530006 	cmp	r3, r6
  623a0c:	ba000008 	blt	623a34 <_ZN7Vehicle8_setFireEi+0x54>
  623a10:	e594302c 	ldr	r3, [r4, #44]
  623a14:	e3a01006 	mov	r1, #6	; 0x6
  623a18:	e2866001 	add	r6, r6, #1	; 0x1
  623a1c:	e5930094 	ldr	r0, [r3, #148]
  623a20:	e0800005 	add	r0, r0, r5
  623a24:	e2855f9a 	add	r5, r5, #616	; 0x268
  623a28:	ebf6b09a 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  623a2c:	e3500000 	cmp	r0, #0	; 0x0
  623a30:	0afffff3 	beq	623a04 <_ZN7Vehicle8_setFireEi+0x24>
  623a34:	e3a01001 	mov	r1, #1	; 0x1
  623a38:	e1a00004 	mov	r0, r4
  623a3c:	ebffe443 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  623a40:	e3a01001 	mov	r1, #1	; 0x1
  623a44:	e5840128 	str	r0, [r4, #296]
  623a48:	e1a00004 	mov	r0, r4
  623a4c:	ebffe3ef 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  623a50:	e5942128 	ldr	r2, [r4, #296]
  623a54:	e3520000 	cmp	r2, #0	; 0x0
  623a58:	e1a03000 	mov	r3, r0
  623a5c:	e5840120 	str	r0, [r4, #288]
  623a60:	0a00005e 	beq	623be0 <_ZN7Vehicle8_setFireEi+0x200>
  623a64:	e5923000 	ldr	r3, [r2]
  623a68:	e1a00002 	mov	r0, r2
  623a6c:	e3a01001 	mov	r1, #1	; 0x1
  623a70:	e1a0e00f 	mov	lr, pc
  623a74:	e593f054 	ldr	pc, [r3, #84]
  623a78:	e594312c 	ldr	r3, [r4, #300]
  623a7c:	e3530000 	cmp	r3, #0	; 0x0
  623a80:	0a00000f 	beq	623ac4 <_ZN7Vehicle8_setFireEi+0xe4>
  623a84:	edd37a05 	flds	s15, [r3, #20]
  623a88:	ed937a04 	flds	s14, [r3, #16]
  623a8c:	ee377a27 	fadds	s14, s14, s15
  623a90:	e1a00003 	mov	r0, r3
  623a94:	e5933000 	ldr	r3, [r3]
  623a98:	eef67a00 	fconsts	s15, #96
  623a9c:	ee676a27 	fmuls	s13, s14, s15
  623aa0:	ee161a90 	fmrs	r1, s13
  623aa4:	e1a0e00f 	mov	lr, pc
  623aa8:	e593f010 	ldr	pc, [r3, #16]
  623aac:	e594312c 	ldr	r3, [r4, #300]
  623ab0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  623ab4:	e1a00003 	mov	r0, r3
  623ab8:	e5933000 	ldr	r3, [r3]
  623abc:	e1a0e00f 	mov	lr, pc
  623ac0:	e593f04c 	ldr	pc, [r3, #76]
  623ac4:	e5d431e8 	ldrb	r3, [r4, #488]
  623ac8:	e3530000 	cmp	r3, #0	; 0x0
  623acc:	1a00007c 	bne	623cc4 <_ZN7Vehicle8_setFireEi+0x2e4>
  623ad0:	e5d4356d 	ldrb	r3, [r4, #1389]
  623ad4:	e3530000 	cmp	r3, #0	; 0x0
  623ad8:	0a000086 	beq	623cf8 <_ZN7Vehicle8_setFireEi+0x318>
  623adc:	e5943120 	ldr	r3, [r4, #288]
  623ae0:	e3a01001 	mov	r1, #1	; 0x1
  623ae4:	e1a00003 	mov	r0, r3
  623ae8:	e5933000 	ldr	r3, [r3]
  623aec:	e1a0e00f 	mov	lr, pc
  623af0:	e593f054 	ldr	pc, [r3, #84]
  623af4:	e5943124 	ldr	r3, [r4, #292]
  623af8:	e3530000 	cmp	r3, #0	; 0x0
  623afc:	0a00000f 	beq	623b40 <_ZN7Vehicle8_setFireEi+0x160>
  623b00:	edd37a05 	flds	s15, [r3, #20]
  623b04:	ed937a04 	flds	s14, [r3, #16]
  623b08:	ee377a27 	fadds	s14, s14, s15
  623b0c:	e1a00003 	mov	r0, r3
  623b10:	e5933000 	ldr	r3, [r3]
  623b14:	eef67a00 	fconsts	s15, #96
  623b18:	ee676a27 	fmuls	s13, s14, s15
  623b1c:	ee161a90 	fmrs	r1, s13
  623b20:	e1a0e00f 	mov	lr, pc
  623b24:	e593f010 	ldr	pc, [r3, #16]
  623b28:	e5943124 	ldr	r3, [r4, #292]
  623b2c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  623b30:	e1a00003 	mov	r0, r3
  623b34:	e5933000 	ldr	r3, [r3]
  623b38:	e1a0e00f 	mov	lr, pc
  623b3c:	e593f04c 	ldr	pc, [r3, #76]
  623b40:	e5d4256c 	ldrb	r2, [r4, #1388]
  623b44:	e3520000 	cmp	r2, #0	; 0x0
  623b48:	1a000022 	bne	623bd8 <_ZN7Vehicle8_setFireEi+0x1f8>
  623b4c:	e59435dc 	ldr	r3, [r4, #1500]
  623b50:	ee073a10 	fmsr	s14, r3
  623b54:	e59435d8 	ldr	r3, [r4, #1496]
  623b58:	eeb87ac7 	fsitos	s14, s14
  623b5c:	ee073a90 	fmsr	s15, r3
  623b60:	eef87ae7 	fsitos	s15, s15
  623b64:	ee876a27 	fdivs	s12, s14, s15
  623b68:	ed9f7b92 	vldr	d7, [pc, #584]	; 623db8 <_ZN7Vehicle8_setFireEi+0x3d8>
  623b6c:	eeb76ac6 	fcvtds	d6, s12
  623b70:	eeb46bc7 	fcmped	d6, d7
  623b74:	eef1fa10 	fmstat
  623b78:	5a000016 	bpl	623bd8 <_ZN7Vehicle8_setFireEi+0x1f8>
  623b7c:	e5943568 	ldr	r3, [r4, #1384]
  623b80:	e58d2054 	str	r2, [sp, #84]
  623b84:	e3530000 	cmp	r3, #0	; 0x0
  623b88:	0a00007f 	beq	623d8c <_ZN7Vehicle8_setFireEi+0x3ac>
  623b8c:	e28d6050 	add	r6, sp, #80	; 0x50
  623b90:	e1a01003 	mov	r1, r3
  623b94:	e5933000 	ldr	r3, [r3]
  623b98:	e1a00006 	mov	r0, r6
  623b9c:	e28d5054 	add	r5, sp, #84	; 0x54
  623ba0:	e1a0e00f 	mov	lr, pc
  623ba4:	e593f08c 	ldr	pc, [r3, #140]
  623ba8:	e1a01006 	mov	r1, r6
  623bac:	e1a00005 	mov	r0, r5
  623bb0:	ebf743f9 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  623bb4:	e1a00006 	mov	r0, r6
  623bb8:	ebf74399 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  623bbc:	e1a00005 	mov	r0, r5
  623bc0:	e5941564 	ldr	r1, [r4, #1380]
  623bc4:	ebf61507 	bl	3a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>
  623bc8:	e3a03001 	mov	r3, #1	; 0x1
  623bcc:	e1a00005 	mov	r0, r5
  623bd0:	e5c4356c 	strb	r3, [r4, #1388]
  623bd4:	ebf74392 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  623bd8:	e28dd05c 	add	sp, sp, #92	; 0x5c
  623bdc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  623be0:	e3500000 	cmp	r0, #0	; 0x0
  623be4:	0a00000e 	beq	623c24 <_ZN7Vehicle8_setFireEi+0x244>
  623be8:	e59425dc 	ldr	r2, [r4, #1500]
  623bec:	ee072a10 	fmsr	s14, r2
  623bf0:	e59425d8 	ldr	r2, [r4, #1496]
  623bf4:	eeb87ac7 	fsitos	s14, s14
  623bf8:	ee072a90 	fmsr	s15, r2
  623bfc:	ed9f6b6d 	vldr	d6, [pc, #436]	; 623db8 <_ZN7Vehicle8_setFireEi+0x3d8>
  623c00:	eef87ae7 	fsitos	s15, s15
  623c04:	eec77a27 	fdivs	s15, s14, s15
  623c08:	eeb75ae7 	fcvtds	d5, s15
  623c0c:	eeb45bc6 	fcmped	d5, d6
  623c10:	eef1fa10 	fmstat
  623c14:	5a000002 	bpl	623c24 <_ZN7Vehicle8_setFireEi+0x244>
  623c18:	eef57ac0 	fcmpezs	s15
  623c1c:	eef1fa10 	fmstat
  623c20:	ca000061 	bgt	623dac <_ZN7Vehicle8_setFireEi+0x3cc>
  623c24:	e5943124 	ldr	r3, [r4, #292]
  623c28:	e3a02000 	mov	r2, #0	; 0x0
  623c2c:	e5c42793 	strb	r2, [r4, #1939]
  623c30:	e1530002 	cmp	r3, r2
  623c34:	0a00000a 	beq	623c64 <_ZN7Vehicle8_setFireEi+0x284>
  623c38:	e1a00003 	mov	r0, r3
  623c3c:	e5933000 	ldr	r3, [r3]
  623c40:	e5901010 	ldr	r1, [r0, #16]
  623c44:	e1a0e00f 	mov	lr, pc
  623c48:	e593f010 	ldr	pc, [r3, #16]
  623c4c:	e5943124 	ldr	r3, [r4, #292]
  623c50:	e3a01000 	mov	r1, #0	; 0x0
  623c54:	e1a00003 	mov	r0, r3
  623c58:	e5933000 	ldr	r3, [r3]
  623c5c:	e1a0e00f 	mov	lr, pc
  623c60:	e593f04c 	ldr	pc, [r3, #76]
  623c64:	e594312c 	ldr	r3, [r4, #300]
  623c68:	e3530000 	cmp	r3, #0	; 0x0
  623c6c:	0a00000a 	beq	623c9c <_ZN7Vehicle8_setFireEi+0x2bc>
  623c70:	e1a00003 	mov	r0, r3
  623c74:	e5933000 	ldr	r3, [r3]
  623c78:	e5901010 	ldr	r1, [r0, #16]
  623c7c:	e1a0e00f 	mov	lr, pc
  623c80:	e593f010 	ldr	pc, [r3, #16]
  623c84:	e594312c 	ldr	r3, [r4, #300]
  623c88:	e3a01000 	mov	r1, #0	; 0x0
  623c8c:	e1a00003 	mov	r0, r3
  623c90:	e5933000 	ldr	r3, [r3]
  623c94:	e1a0e00f 	mov	lr, pc
  623c98:	e593f04c 	ldr	pc, [r3, #76]
  623c9c:	e5d431e8 	ldrb	r3, [r4, #488]
  623ca0:	e3530000 	cmp	r3, #0	; 0x0
  623ca4:	0affffa5 	beq	623b40 <_ZN7Vehicle8_setFireEi+0x160>
  623ca8:	ebf5b420 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623cac:	e2841d07 	add	r1, r4, #448	; 0x1c0
  623cb0:	e3a02000 	mov	r2, #0	; 0x0
  623cb4:	ebfc7602 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  623cb8:	e3a03000 	mov	r3, #0	; 0x0
  623cbc:	e5c431e8 	strb	r3, [r4, #488]
  623cc0:	eaffff9e 	b	623b40 <_ZN7Vehicle8_setFireEi+0x160>
  623cc4:	ebf5b419 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623cc8:	e28d5034 	add	r5, sp, #52	; 0x34
  623ccc:	e1a01004 	mov	r1, r4
  623cd0:	e5943000 	ldr	r3, [r4]
  623cd4:	e1a06000 	mov	r6, r0
  623cd8:	e1a00005 	mov	r0, r5
  623cdc:	e1a0e00f 	mov	lr, pc
  623ce0:	e593f06c 	ldr	pc, [r3, #108]
  623ce4:	e1a00006 	mov	r0, r6
  623ce8:	e1a02005 	mov	r2, r5
  623cec:	e2841d07 	add	r1, r4, #448	; 0x1c0
  623cf0:	ebfc7ac2 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  623cf4:	eaffff78 	b	623adc <_ZN7Vehicle8_setFireEi+0xfc>
  623cf8:	e5d43790 	ldrb	r3, [r4, #1936]
  623cfc:	e3530000 	cmp	r3, #0	; 0x0
  623d00:	1affff75 	bne	623adc <_ZN7Vehicle8_setFireEi+0xfc>
  623d04:	e59435ec 	ldr	r3, [r4, #1516]
  623d08:	e3530000 	cmp	r3, #0	; 0x0
  623d0c:	1affff72 	bne	623adc <_ZN7Vehicle8_setFireEi+0xfc>
  623d10:	ebf5b406 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623d14:	e28d7040 	add	r7, sp, #64	; 0x40
  623d18:	e1a01004 	mov	r1, r4
  623d1c:	e5943000 	ldr	r3, [r4]
  623d20:	e28d5008 	add	r5, sp, #8	; 0x8
  623d24:	e1a06000 	mov	r6, r0
  623d28:	e1a00007 	mov	r0, r7
  623d2c:	e1a0e00f 	mov	lr, pc
  623d30:	e593f06c 	ldr	pc, [r3, #108]
  623d34:	e59f2088 	ldr	r2, [pc, #136]	; 623dc4 <_ZN7Vehicle8_setFireEi+0x3e4>
  623d38:	e1a03007 	mov	r3, r7
  623d3c:	e1a01006 	mov	r1, r6
  623d40:	e08f2002 	add	r2, pc, r2
  623d44:	e2846d07 	add	r6, r4, #448	; 0x1c0
  623d48:	e1a00005 	mov	r0, r5
  623d4c:	eddf7a1b 	flds	s15, [pc, #108]
  623d50:	e3a07001 	mov	r7, #1	; 0x1
  623d54:	edcd7a01 	fsts	s15, [sp, #4]
  623d58:	e58d7000 	str	r7, [sp]
  623d5c:	eb002d3e 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  623d60:	e1a01005 	mov	r1, r5
  623d64:	e1a00006 	mov	r0, r6
  623d68:	eb0bd305 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  623d6c:	e1a00005 	mov	r0, r5
  623d70:	eb0bd2a0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  623d74:	ebf5b3ed 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  623d78:	e1a01006 	mov	r1, r6
  623d7c:	ebfc7997 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  623d80:	e3500000 	cmp	r0, #0	; 0x0
  623d84:	15c471e8 	strbne	r7, [r4, #488]
  623d88:	eaffff53 	b	623adc <_ZN7Vehicle8_setFireEi+0xfc>
  623d8c:	e594c0dc 	ldr	ip, [r4, #220]
  623d90:	e28d604c 	add	r6, sp, #76	; 0x4c
  623d94:	e1a02003 	mov	r2, r3
  623d98:	e1a00006 	mov	r0, r6
  623d9c:	e1a0100c 	mov	r1, ip
  623da0:	e28d5054 	add	r5, sp, #84	; 0x54
  623da4:	e59c3000 	ldr	r3, [ip]
  623da8:	eaffff7c 	b	623ba0 <_ZN7Vehicle8_setFireEi+0x1c0>
  623dac:	e3a01001 	mov	r1, #1	; 0x1
  623db0:	e5c41793 	strb	r1, [r4, #1939]
  623db4:	eaffff4b 	b	623ae8 <_ZN7Vehicle8_setFireEi+0x108>
  623db8:	33333333 	.word	0x33333333
  623dbc:	3fd33333 	.word	0x3fd33333
  623dc0:	00000000 	.word	0x00000000
  623dc4:	0071fa98 	.word	0x0071fa98
