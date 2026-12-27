/* _ZN9GS3DStuff15streamingUpdateEi
 * GS3DStuff::streamingUpdate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33180
 * Address: 0x003b7af0  Size: 0x670
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 33180
 * Status: analysis listing
 */

003b7af0 <_ZN9GS3DStuff15streamingUpdateEi>:
  3b7af0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b7af4:	e59f45d0 	ldr	r4, [pc, #1488]	; 3b80cc <_ZN9GS3DStuff15streamingUpdateEi+0x5dc>
  3b7af8:	e59f55d0 	ldr	r5, [pc, #1488]	; 3b80d0 <_ZN9GS3DStuff15streamingUpdateEi+0x5e0>
  3b7afc:	e1a08000 	mov	r8, r0
  3b7b00:	e08f4004 	add	r4, pc, r4
  3b7b04:	e59f65c8 	ldr	r6, [pc, #1480]	; 3b80d4 <_ZN9GS3DStuff15streamingUpdateEi+0x5e4>
  3b7b08:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3b7b0c:	e7940005 	ldr	r0, [r4, r5]
  3b7b10:	e7942006 	ldr	r2, [r4, r6]
  3b7b14:	e5903000 	ldr	r3, [r0]
  3b7b18:	e5921000 	ldr	r1, [r2]
  3b7b1c:	e3530002 	cmp	r3, #2	; 0x2
  3b7b20:	e0681001 	rsb	r1, r8, r1
  3b7b24:	e5821000 	str	r1, [r2]
  3b7b28:	0a000020 	beq	3b7bb0 <_ZN9GS3DStuff15streamingUpdateEi+0xc0>
  3b7b2c:	e3530003 	cmp	r3, #3	; 0x3
  3b7b30:	0a00000f 	beq	3b7b74 <_ZN9GS3DStuff15streamingUpdateEi+0x84>
  3b7b34:	e3530001 	cmp	r3, #1	; 0x1
  3b7b38:	0a000001 	beq	3b7b44 <_ZN9GS3DStuff15streamingUpdateEi+0x54>
  3b7b3c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3b7b40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b7b44:	e3510000 	cmp	r1, #0	; 0x0
  3b7b48:	cafffffb 	bgt	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7b4c:	e3a01000 	mov	r1, #0	; 0x0
  3b7b50:	e5821000 	str	r1, [r2]
  3b7b54:	e59f257c 	ldr	r2, [pc, #1404]	; 3b80d8 <_ZN9GS3DStuff15streamingUpdateEi+0x5e8>
  3b7b58:	e5801000 	str	r1, [r0]
  3b7b5c:	e794c002 	ldr	ip, [r4, r2]
  3b7b60:	e59f2574 	ldr	r2, [pc, #1396]	; 3b80dc <_ZN9GS3DStuff15streamingUpdateEi+0x5ec>
  3b7b64:	e58c1000 	str	r1, [ip]
  3b7b68:	e7942002 	ldr	r2, [r4, r2]
  3b7b6c:	e5823000 	str	r3, [r2]
  3b7b70:	eafffff1 	b	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7b74:	e3510000 	cmp	r1, #0	; 0x0
  3b7b78:	aaffffef 	bge	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7b7c:	e59fc554 	ldr	ip, [pc, #1364]	; 3b80d8 <_ZN9GS3DStuff15streamingUpdateEi+0x5e8>
  3b7b80:	e3a03000 	mov	r3, #0	; 0x0
  3b7b84:	e59f1554 	ldr	r1, [pc, #1364]	; 3b80e0 <_ZN9GS3DStuff15streamingUpdateEi+0x5f0>
  3b7b88:	e59f2554 	ldr	r2, [pc, #1364]	; 3b80e4 <_ZN9GS3DStuff15streamingUpdateEi+0x5f4>
  3b7b8c:	e794c00c 	ldr	ip, [r4, ip]
  3b7b90:	e08f1001 	add	r1, pc, r1
  3b7b94:	e08f2002 	add	r2, pc, r2
  3b7b98:	e3a04002 	mov	r4, #2	; 0x2
  3b7b9c:	e5813000 	str	r3, [r1]
  3b7ba0:	e5804000 	str	r4, [r0]
  3b7ba4:	e5823000 	str	r3, [r2]
  3b7ba8:	e58c3000 	str	r3, [ip]
  3b7bac:	eaffffe2 	b	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7bb0:	e59f2530 	ldr	r2, [pc, #1328]	; 3b80e8 <_ZN9GS3DStuff15streamingUpdateEi+0x5f8>
  3b7bb4:	e59f3530 	ldr	r3, [pc, #1328]	; 3b80ec <_ZN9GS3DStuff15streamingUpdateEi+0x5fc>
  3b7bb8:	e59f1530 	ldr	r1, [pc, #1328]	; 3b80f0 <_ZN9GS3DStuff15streamingUpdateEi+0x600>
  3b7bbc:	e08f3003 	add	r3, pc, r3
  3b7bc0:	e7940002 	ldr	r0, [r4, r2]
  3b7bc4:	e08f1001 	add	r1, pc, r1
  3b7bc8:	e5932000 	ldr	r2, [r3]
  3b7bcc:	e5900000 	ldr	r0, [r0]
  3b7bd0:	e2822001 	add	r2, r2, #1	; 0x1
  3b7bd4:	e5832000 	str	r2, [r3]
  3b7bd8:	ebfee396 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b7bdc:	e3500000 	cmp	r0, #0	; 0x0
  3b7be0:	1a000050 	bne	3b7d28 <_ZN9GS3DStuff15streamingUpdateEi+0x238>
  3b7be4:	ebffc0aa 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  3b7be8:	e59f9504 	ldr	r9, [pc, #1284]	; 3b80f4 <_ZN9GS3DStuff15streamingUpdateEi+0x604>
  3b7bec:	e3a02001 	mov	r2, #1	; 0x1
  3b7bf0:	e7943009 	ldr	r3, [r4, r9]
  3b7bf4:	e5c32000 	strb	r2, [r3]
  3b7bf8:	e3500000 	cmp	r0, #0	; 0x0
  3b7bfc:	1a000040 	bne	3b7d04 <_ZN9GS3DStuff15streamingUpdateEi+0x214>
  3b7c00:	e59f34f0 	ldr	r3, [pc, #1264]	; 3b80f8 <_ZN9GS3DStuff15streamingUpdateEi+0x608>
  3b7c04:	e1a0b000 	mov	fp, r0
  3b7c08:	e08f3003 	add	r3, pc, r3
  3b7c0c:	e5830000 	str	r0, [r3]
  3b7c10:	e59fa4e4 	ldr	sl, [pc, #1252]	; 3b80fc <_ZN9GS3DStuff15streamingUpdateEi+0x60c>
  3b7c14:	e3a0000a 	mov	r0, #10	; 0xa
  3b7c18:	eb150d17 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  3b7c1c:	e3073abc 	movw	r3, #31420	; 0x7abc
  3b7c20:	e3403001 	movt	r3, #1	; 0x1
  3b7c24:	e794200a 	ldr	r2, [r4, sl]
  3b7c28:	e5922000 	ldr	r2, [r2]
  3b7c2c:	e7923003 	ldr	r3, [r2, r3]
  3b7c30:	e5933018 	ldr	r3, [r3, #24]
  3b7c34:	e59370d8 	ldr	r7, [r3, #216]
  3b7c38:	e3570000 	cmp	r7, #0	; 0x0
  3b7c3c:	0a000100 	beq	3b8044 <_ZN9GS3DStuff15streamingUpdateEi+0x554>
  3b7c40:	e5973000 	ldr	r3, [r7]
  3b7c44:	e3a01001 	mov	r1, #1	; 0x1
  3b7c48:	e513000c 	ldr	r0, [r3, #-12]
  3b7c4c:	e2800004 	add	r0, r0, #4	; 0x4
  3b7c50:	e0870000 	add	r0, r7, r0
  3b7c54:	ebff3bf9 	bl	386c40 <__aeabi_uwrite8+0x610>
  3b7c58:	e28d103c 	add	r1, sp, #60	; 0x3c
  3b7c5c:	e58d1010 	str	r1, [sp, #16]
  3b7c60:	e59d0010 	ldr	r0, [sp, #16]
  3b7c64:	e1a01007 	mov	r1, r7
  3b7c68:	eb0b831c 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3b7c6c:	e35b0000 	cmp	fp, #0	; 0x0
  3b7c70:	1a00002f 	bne	3b7d34 <_ZN9GS3DStuff15streamingUpdateEi+0x244>
  3b7c74:	e794100a 	ldr	r1, [r4, sl]
  3b7c78:	e3073abc 	movw	r3, #31420	; 0x7abc
  3b7c7c:	e59f247c 	ldr	r2, [pc, #1148]	; 3b8100 <_ZN9GS3DStuff15streamingUpdateEi+0x610>
  3b7c80:	e3403001 	movt	r3, #1	; 0x1
  3b7c84:	e3a00000 	mov	r0, #0	; 0x0
  3b7c88:	e5911000 	ldr	r1, [r1]
  3b7c8c:	e08f2002 	add	r2, pc, r2
  3b7c90:	e5820000 	str	r0, [r2]
  3b7c94:	e7913003 	ldr	r3, [r1, r3]
  3b7c98:	e5935018 	ldr	r5, [r3, #24]
  3b7c9c:	e59530d8 	ldr	r3, [r5, #216]
  3b7ca0:	e1530000 	cmp	r3, r0
  3b7ca4:	0a0000fd 	beq	3b80a0 <_ZN9GS3DStuff15streamingUpdateEi+0x5b0>
  3b7ca8:	e1a00003 	mov	r0, r3
  3b7cac:	e5933000 	ldr	r3, [r3]
  3b7cb0:	e1a0e00f 	mov	lr, pc
  3b7cb4:	e593f13c 	ldr	pc, [r3, #316]
  3b7cb8:	e59f3444 	ldr	r3, [pc, #1092]	; 3b8104 <_ZN9GS3DStuff15streamingUpdateEi+0x614>
  3b7cbc:	e7943003 	ldr	r3, [r4, r3]
  3b7cc0:	e5d33000 	ldrb	r3, [r3]
  3b7cc4:	e3530000 	cmp	r3, #0	; 0x0
  3b7cc8:	1a0000e6 	bne	3b8068 <_ZN9GS3DStuff15streamingUpdateEi+0x578>
  3b7ccc:	e59f3404 	ldr	r3, [pc, #1028]	; 3b80d8 <_ZN9GS3DStuff15streamingUpdateEi+0x5e8>
  3b7cd0:	e7943003 	ldr	r3, [r4, r3]
  3b7cd4:	e5932000 	ldr	r2, [r3]
  3b7cd8:	e0888002 	add	r8, r8, r2
  3b7cdc:	e5838000 	str	r8, [r3]
  3b7ce0:	e3580e7d 	cmp	r8, #2000	; 0x7d0
  3b7ce4:	aa0000d3 	bge	3b8038 <_ZN9GS3DStuff15streamingUpdateEi+0x548>
  3b7ce8:	e3570000 	cmp	r7, #0	; 0x0
  3b7cec:	0affff92 	beq	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7cf0:	e5973000 	ldr	r3, [r7]
  3b7cf4:	e513000c 	ldr	r0, [r3, #-12]
  3b7cf8:	e0870000 	add	r0, r7, r0
  3b7cfc:	ebff4636 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3b7d00:	eaffff8d 	b	3b7b3c <_ZN9GS3DStuff15streamingUpdateEi+0x4c>
  3b7d04:	e59f33fc 	ldr	r3, [pc, #1020]	; 3b8108 <_ZN9GS3DStuff15streamingUpdateEi+0x618>
  3b7d08:	e08f3003 	add	r3, pc, r3
  3b7d0c:	e593b000 	ldr	fp, [r3]
  3b7d10:	e08bb002 	add	fp, fp, r2
  3b7d14:	e583b000 	str	fp, [r3]
  3b7d18:	e35b0004 	cmp	fp, #4	; 0x4
  3b7d1c:	d3a0b000 	movle	fp, #0	; 0x0
  3b7d20:	c3a0b001 	movgt	fp, #1	; 0x1
  3b7d24:	eaffffb9 	b	3b7c10 <_ZN9GS3DStuff15streamingUpdateEi+0x120>
  3b7d28:	ebff63bc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b7d2c:	eb067b06 	bl	55694c <_ZN13ScriptManager11showLoadingEv>
  3b7d30:	eaffffab 	b	3b7be4 <_ZN9GS3DStuff15streamingUpdateEi+0xf4>
  3b7d34:	e59fb3d0 	ldr	fp, [pc, #976]	; 3b810c <_ZN9GS3DStuff15streamingUpdateEi+0x61c>
  3b7d38:	ebff6467 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3b7d3c:	eb00f867 	bl	3f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>
  3b7d40:	e794300b 	ldr	r3, [r4, fp]
  3b7d44:	e5d33000 	ldrb	r3, [r3]
  3b7d48:	e3530000 	cmp	r3, #0	; 0x0
  3b7d4c:	0a000063 	beq	3b7ee0 <_ZN9GS3DStuff15streamingUpdateEi+0x3f0>
  3b7d50:	e3500000 	cmp	r0, #0	; 0x0
  3b7d54:	0a000061 	beq	3b7ee0 <_ZN9GS3DStuff15streamingUpdateEi+0x3f0>
  3b7d58:	e59fc3b0 	ldr	ip, [pc, #944]	; 3b8110 <_ZN9GS3DStuff15streamingUpdateEi+0x620>
  3b7d5c:	e794300c 	ldr	r3, [r4, ip]
  3b7d60:	e5932000 	ldr	r2, [r3]
  3b7d64:	e3520004 	cmp	r2, #4	; 0x4
  3b7d68:	ca00005d 	bgt	3b7ee4 <_ZN9GS3DStuff15streamingUpdateEi+0x3f4>
  3b7d6c:	e2822001 	add	r2, r2, #1	; 0x1
  3b7d70:	e5832000 	str	r2, [r3]
  3b7d74:	e59f3398 	ldr	r3, [pc, #920]	; 3b8114 <_ZN9GS3DStuff15streamingUpdateEi+0x624>
  3b7d78:	e28d0024 	add	r0, sp, #36	; 0x24
  3b7d7c:	e7943003 	ldr	r3, [r4, r3]
  3b7d80:	e58d3014 	str	r3, [sp, #20]
  3b7d84:	e59d1014 	ldr	r1, [sp, #20]
  3b7d88:	e59f3388 	ldr	r3, [pc, #904]	; 3b8118 <_ZN9GS3DStuff15streamingUpdateEi+0x628>
  3b7d8c:	e7942003 	ldr	r2, [r4, r3]
  3b7d90:	ed927a00 	flds	s14, [r2]
  3b7d94:	e5913000 	ldr	r3, [r1]
  3b7d98:	edd27a02 	flds	s15, [r2, #8]
  3b7d9c:	ed8d7a0c 	fsts	s14, [sp, #48]
  3b7da0:	edcd7a0e 	fsts	s15, [sp, #56]
  3b7da4:	e1a01003 	mov	r1, r3
  3b7da8:	edd27a01 	flds	s15, [r2, #4]
  3b7dac:	edcd7a0d 	fsts	s15, [sp, #52]
  3b7db0:	e5933000 	ldr	r3, [r3]
  3b7db4:	e58dc00c 	str	ip, [sp, #12]
  3b7db8:	e1a0e00f 	mov	lr, pc
  3b7dbc:	e593f06c 	ldr	pc, [r3, #108]
  3b7dc0:	e28d0018 	add	r0, sp, #24	; 0x18
  3b7dc4:	e59d1010 	ldr	r1, [sp, #16]
  3b7dc8:	e28d2030 	add	r2, sp, #48	; 0x30
  3b7dcc:	eddd7a09 	flds	s15, [sp, #36]
  3b7dd0:	e3a03000 	mov	r3, #0	; 0x0
  3b7dd4:	edcd7a0f 	fsts	s15, [sp, #60]
  3b7dd8:	e58d3044 	str	r3, [sp, #68]
  3b7ddc:	eddd7a0a 	flds	s15, [sp, #40]
  3b7de0:	e58d3038 	str	r3, [sp, #56]
  3b7de4:	edcd7a10 	fsts	s15, [sp, #64]
  3b7de8:	eb00f2a0 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b7dec:	eddd7a07 	flds	s15, [sp, #28]
  3b7df0:	ee677aa7 	fmuls	s15, s15, s15
  3b7df4:	eddd6a06 	flds	s13, [sp, #24]
  3b7df8:	ed9d7a08 	flds	s14, [sp, #32]
  3b7dfc:	e59dc00c 	ldr	ip, [sp, #12]
  3b7e00:	ee467aa6 	fmacs	s15, s13, s13
  3b7e04:	ee477a07 	fmacs	s15, s14, s14
  3b7e08:	ed9f7aae 	flds	s14, [pc, #696]
  3b7e0c:	eef47ac7 	fcmpes	s15, s14
  3b7e10:	eef1fa10 	fmstat
  3b7e14:	da000032 	ble	3b7ee4 <_ZN9GS3DStuff15streamingUpdateEi+0x3f4>
  3b7e18:	e59d1014 	ldr	r1, [sp, #20]
  3b7e1c:	e3a05000 	mov	r5, #0	; 0x0
  3b7e20:	e5913000 	ldr	r3, [r1]
  3b7e24:	e3a01001 	mov	r1, #1	; 0x1
  3b7e28:	e5933024 	ldr	r3, [r3, #36]
  3b7e2c:	e1a00003 	mov	r0, r3
  3b7e30:	e59320f8 	ldr	r2, [r3, #248]
  3b7e34:	e5933000 	ldr	r3, [r3]
  3b7e38:	e2022018 	and	r2, r2, #24	; 0x18
  3b7e3c:	e3520018 	cmp	r2, #24	; 0x18
  3b7e40:	13a06000 	movne	r6, #0	; 0x0
  3b7e44:	03a06001 	moveq	r6, #1	; 0x1
  3b7e48:	e1a0e00f 	mov	lr, pc
  3b7e4c:	e593f054 	ldr	pc, [r3, #84]
  3b7e50:	eb0525d3 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3b7e54:	e59d3014 	ldr	r3, [sp, #20]
  3b7e58:	e1a01005 	mov	r1, r5
  3b7e5c:	e5932000 	ldr	r2, [r3]
  3b7e60:	e3a03000 	mov	r3, #0	; 0x0
  3b7e64:	e58d5000 	str	r5, [sp]
  3b7e68:	eb052914 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  3b7e6c:	eb0525cc 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3b7e70:	e3001000 	movw	r1, #0	; 0x0
  3b7e74:	e344147a 	movt	r1, #17530	; 0x447a
  3b7e78:	eb052bc4 	bl	502d90 <_ZN13CameraManager6updateEf>
  3b7e7c:	e59f3298 	ldr	r3, [pc, #664]	; 3b811c <_ZN9GS3DStuff15streamingUpdateEi+0x62c>
  3b7e80:	e59f2298 	ldr	r2, [pc, #664]	; 3b8120 <_ZN9GS3DStuff15streamingUpdateEi+0x630>
  3b7e84:	e59d1010 	ldr	r1, [sp, #16]
  3b7e88:	e7943003 	ldr	r3, [r4, r3]
  3b7e8c:	e7940002 	ldr	r0, [r4, r2]
  3b7e90:	e5933000 	ldr	r3, [r3]
  3b7e94:	ed937a39 	flds	s14, [r3, #228]
  3b7e98:	edd37a35 	flds	s15, [r3, #212]
  3b7e9c:	eeb87ac7 	fsitos	s14, s14
  3b7ea0:	eef87ae7 	fsitos	s15, s15
  3b7ea4:	ee173a10 	fmrs	r3, s14
  3b7ea8:	ee172a90 	fmrs	r2, s15
  3b7eac:	eb00dc1d 	bl	3eef28 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff>
  3b7eb0:	e59d1014 	ldr	r1, [sp, #20]
  3b7eb4:	e5913000 	ldr	r3, [r1]
  3b7eb8:	e1a01006 	mov	r1, r6
  3b7ebc:	e5933024 	ldr	r3, [r3, #36]
  3b7ec0:	e1a00003 	mov	r0, r3
  3b7ec4:	e5933000 	ldr	r3, [r3]
  3b7ec8:	e1a0e00f 	mov	lr, pc
  3b7ecc:	e593f054 	ldr	pc, [r3, #84]
  3b7ed0:	e59f324c 	ldr	r3, [pc, #588]	; 3b8124 <_ZN9GS3DStuff15streamingUpdateEi+0x634>
  3b7ed4:	e08f3003 	add	r3, pc, r3
  3b7ed8:	e5835000 	str	r5, [r3]
  3b7edc:	eaffff64 	b	3b7c74 <_ZN9GS3DStuff15streamingUpdateEi+0x184>
  3b7ee0:	e59fc228 	ldr	ip, [pc, #552]	; 3b8110 <_ZN9GS3DStuff15streamingUpdateEi+0x620>
  3b7ee4:	e59f223c 	ldr	r2, [pc, #572]	; 3b8128 <_ZN9GS3DStuff15streamingUpdateEi+0x638>
  3b7ee8:	e3a03000 	mov	r3, #0	; 0x0
  3b7eec:	e794000b 	ldr	r0, [r4, fp]
  3b7ef0:	e794c00c 	ldr	ip, [r4, ip]
  3b7ef4:	e7942002 	ldr	r2, [r4, r2]
  3b7ef8:	e5c03000 	strb	r3, [r0]
  3b7efc:	e7941009 	ldr	r1, [r4, r9]
  3b7f00:	e5d20000 	ldrb	r0, [r2]
  3b7f04:	e58c3000 	str	r3, [ip]
  3b7f08:	e1500003 	cmp	r0, r3
  3b7f0c:	e5c13000 	strb	r3, [r1]
  3b7f10:	1a000044 	bne	3b8028 <_ZN9GS3DStuff15streamingUpdateEi+0x538>
  3b7f14:	e59f21c0 	ldr	r2, [pc, #448]	; 3b80dc <_ZN9GS3DStuff15streamingUpdateEi+0x5ec>
  3b7f18:	e3a03f7d 	mov	r3, #500	; 0x1f4
  3b7f1c:	e7940005 	ldr	r0, [r4, r5]
  3b7f20:	e3a0c001 	mov	ip, #1	; 0x1
  3b7f24:	e7941006 	ldr	r1, [r4, r6]
  3b7f28:	e7942002 	ldr	r2, [r4, r2]
  3b7f2c:	e580c000 	str	ip, [r0]
  3b7f30:	e5813000 	str	r3, [r1]
  3b7f34:	e5823000 	str	r3, [r2]
  3b7f38:	ebff6338 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b7f3c:	eb067a9b 	bl	5569b0 <_ZN13ScriptManager11hideLoadingEv>
  3b7f40:	ebff4aec 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b7f44:	eb01b209 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3b7f48:	ebff4aea 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b7f4c:	eb01abc6 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3b7f50:	e59f31d4 	ldr	r3, [pc, #468]	; 3b812c <_ZN9GS3DStuff15streamingUpdateEi+0x63c>
  3b7f54:	e7943003 	ldr	r3, [r4, r3]
  3b7f58:	e5933000 	ldr	r3, [r3]
  3b7f5c:	e3530000 	cmp	r3, #0	; 0x0
  3b7f60:	0a000015 	beq	3b7fbc <_ZN9GS3DStuff15streamingUpdateEi+0x4cc>
  3b7f64:	e59f31c4 	ldr	r3, [pc, #452]	; 3b8130 <_ZN9GS3DStuff15streamingUpdateEi+0x640>
  3b7f68:	e7943003 	ldr	r3, [r4, r3]
  3b7f6c:	e5d33000 	ldrb	r3, [r3]
  3b7f70:	e3530000 	cmp	r3, #0	; 0x0
  3b7f74:	0a000010 	beq	3b7fbc <_ZN9GS3DStuff15streamingUpdateEi+0x4cc>
  3b7f78:	e59f31b4 	ldr	r3, [pc, #436]	; 3b8134 <_ZN9GS3DStuff15streamingUpdateEi+0x644>
  3b7f7c:	e7945003 	ldr	r5, [r4, r3]
  3b7f80:	e5d53000 	ldrb	r3, [r5]
  3b7f84:	e3530000 	cmp	r3, #0	; 0x0
  3b7f88:	1a00000b 	bne	3b7fbc <_ZN9GS3DStuff15streamingUpdateEi+0x4cc>
  3b7f8c:	ebfee841 	bl	372098 <_ZN3glf19AndroidGetWifiStateEv>
  3b7f90:	e3500001 	cmp	r0, #1	; 0x1
  3b7f94:	e1a06000 	mov	r6, r0
  3b7f98:	1a000007 	bne	3b7fbc <_ZN9GS3DStuff15streamingUpdateEi+0x4cc>
  3b7f9c:	e794200a 	ldr	r2, [r4, sl]
  3b7fa0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3b7fa4:	e3403001 	movt	r3, #1	; 0x1
  3b7fa8:	e5922000 	ldr	r2, [r2]
  3b7fac:	e7920003 	ldr	r0, [r2, r3]
  3b7fb0:	eb05a7ee 	bl	521f70 <_ZNK13StringManager20getCurrentPackStringEv>
  3b7fb4:	ebfee8c3 	bl	3722c8 <_ZN3glf23AndroidOpenWelcomScreenEPKc>
  3b7fb8:	e5c56000 	strb	r6, [r5]
  3b7fbc:	e59f3174 	ldr	r3, [pc, #372]	; 3b8138 <_ZN9GS3DStuff15streamingUpdateEi+0x648>
  3b7fc0:	e7943003 	ldr	r3, [r4, r3]
  3b7fc4:	e5933000 	ldr	r3, [r3]
  3b7fc8:	e3530002 	cmp	r3, #2	; 0x2
  3b7fcc:	daffff45 	ble	3b7ce8 <_ZN9GS3DStuff15streamingUpdateEi+0x1f8>
  3b7fd0:	e59f3164 	ldr	r3, [pc, #356]	; 3b813c <_ZN9GS3DStuff15streamingUpdateEi+0x64c>
  3b7fd4:	e7943003 	ldr	r3, [r4, r3]
  3b7fd8:	e5d35000 	ldrb	r5, [r3]
  3b7fdc:	e3550000 	cmp	r5, #0	; 0x0
  3b7fe0:	1affff40 	bne	3b7ce8 <_ZN9GS3DStuff15streamingUpdateEi+0x1f8>
  3b7fe4:	e59f3154 	ldr	r3, [pc, #340]	; 3b8140 <_ZN9GS3DStuff15streamingUpdateEi+0x650>
  3b7fe8:	e7946003 	ldr	r6, [r4, r3]
  3b7fec:	e5d63000 	ldrb	r3, [r6]
  3b7ff0:	e3530000 	cmp	r3, #0	; 0x0
  3b7ff4:	0affff3b 	beq	3b7ce8 <_ZN9GS3DStuff15streamingUpdateEi+0x1f8>
  3b7ff8:	ebff6283 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b7ffc:	e5900004 	ldr	r0, [r0, #4]
  3b8000:	eb081bc6 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3b8004:	ebff6280 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b8008:	e5900010 	ldr	r0, [r0, #16]
  3b800c:	eb081b22 	bl	5bec9c <_ZN14MainMenuLayout16showReviewPopup2Ev>
  3b8010:	e59f312c 	ldr	r3, [pc, #300]	; 3b8144 <_ZN9GS3DStuff15streamingUpdateEi+0x654>
  3b8014:	e3a02001 	mov	r2, #1	; 0x1
  3b8018:	e5c65000 	strb	r5, [r6]
  3b801c:	e7943003 	ldr	r3, [r4, r3]
  3b8020:	e5c32000 	strb	r2, [r3]
  3b8024:	eaffff2f 	b	3b7ce8 <_ZN9GS3DStuff15streamingUpdateEi+0x1f8>
  3b8028:	e7941005 	ldr	r1, [r4, r5]
  3b802c:	e5c23000 	strb	r3, [r2]
  3b8030:	e5813000 	str	r3, [r1]
  3b8034:	eaffffbf 	b	3b7f38 <_ZN9GS3DStuff15streamingUpdateEi+0x448>
  3b8038:	ebff62f8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b803c:	eb067a42 	bl	55694c <_ZN13ScriptManager11showLoadingEv>
  3b8040:	eaffff28 	b	3b7ce8 <_ZN9GS3DStuff15streamingUpdateEi+0x1f8>
  3b8044:	e59f00fc 	ldr	r0, [pc, #252]	; 3b8148 <_ZN9GS3DStuff15streamingUpdateEi+0x658>
  3b8048:	e3a010a6 	mov	r1, #166	; 0xa6
  3b804c:	e59f20f8 	ldr	r2, [pc, #248]	; 3b814c <_ZN9GS3DStuff15streamingUpdateEi+0x65c>
  3b8050:	e59f30f8 	ldr	r3, [pc, #248]	; 3b8150 <_ZN9GS3DStuff15streamingUpdateEi+0x660>
  3b8054:	e08f0000 	add	r0, pc, r0
  3b8058:	e08f2002 	add	r2, pc, r2
  3b805c:	e08f3003 	add	r3, pc, r3
  3b8060:	ebfee4c6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8064:	eafffefb 	b	3b7c58 <_ZN9GS3DStuff15streamingUpdateEi+0x168>
  3b8068:	e59f30ac 	ldr	r3, [pc, #172]	; 3b811c <_ZN9GS3DStuff15streamingUpdateEi+0x62c>
  3b806c:	e59f20ac 	ldr	r2, [pc, #172]	; 3b8120 <_ZN9GS3DStuff15streamingUpdateEi+0x630>
  3b8070:	e59d1010 	ldr	r1, [sp, #16]
  3b8074:	e7943003 	ldr	r3, [r4, r3]
  3b8078:	e7940002 	ldr	r0, [r4, r2]
  3b807c:	e5933000 	ldr	r3, [r3]
  3b8080:	ed937a39 	flds	s14, [r3, #228]
  3b8084:	edd37a35 	flds	s15, [r3, #212]
  3b8088:	eeb87ac7 	fsitos	s14, s14
  3b808c:	eef87ae7 	fsitos	s15, s15
  3b8090:	ee173a10 	fmrs	r3, s14
  3b8094:	ee172a90 	fmrs	r2, s15
  3b8098:	eb00dba2 	bl	3eef28 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff>
  3b809c:	eaffff0a 	b	3b7ccc <_ZN9GS3DStuff15streamingUpdateEi+0x1dc>
  3b80a0:	e59f00ac 	ldr	r0, [pc, #172]	; 3b8154 <_ZN9GS3DStuff15streamingUpdateEi+0x664>
  3b80a4:	e3a010a6 	mov	r1, #166	; 0xa6
  3b80a8:	e59f20a8 	ldr	r2, [pc, #168]	; 3b8158 <_ZN9GS3DStuff15streamingUpdateEi+0x668>
  3b80ac:	e59f30a8 	ldr	r3, [pc, #168]	; 3b815c <_ZN9GS3DStuff15streamingUpdateEi+0x66c>
  3b80b0:	e08f0000 	add	r0, pc, r0
  3b80b4:	e08f2002 	add	r2, pc, r2
  3b80b8:	e08f3003 	add	r3, pc, r3
  3b80bc:	ebfee4af 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b80c0:	e59530d8 	ldr	r3, [r5, #216]
  3b80c4:	eafffef7 	b	3b7ca8 <_ZN9GS3DStuff15streamingUpdateEi+0x1b8>
  3b80c8:	4a095440 	.word	0x4a095440
  3b80cc:	00acd9a4 	.word	0x00acd9a4
  3b80d0:	00000dbc 	.word	0x00000dbc
  3b80d4:	00003b78 	.word	0x00003b78
  3b80d8:	000012cc 	.word	0x000012cc
  3b80dc:	00002f28 	.word	0x00002f28
  3b80e0:	00ae6ae8 	.word	0x00ae6ae8
  3b80e4:	00ae6ae8 	.word	0x00ae6ae8
  3b80e8:	00001d3c 	.word	0x00001d3c
  3b80ec:	00ae6abc 	.word	0x00ae6abc
  3b80f0:	00972b3c 	.word	0x00972b3c
  3b80f4:	00003fd8 	.word	0x00003fd8
  3b80f8:	00ae6a74 	.word	0x00ae6a74
  3b80fc:	000047e0 	.word	0x000047e0
  3b8100:	00ae69ec 	.word	0x00ae69ec
  3b8104:	00003e78 	.word	0x00003e78
  3b8108:	00ae6974 	.word	0x00ae6974
  3b810c:	00000744 	.word	0x00000744
  3b8110:	00003cbc 	.word	0x00003cbc
  3b8114:	00003748 	.word	0x00003748
  3b8118:	00001998 	.word	0x00001998
  3b811c:	000019f8 	.word	0x000019f8
  3b8120:	000025b4 	.word	0x000025b4
  3b8124:	00ae67a8 	.word	0x00ae67a8
  3b8128:	00002d78 	.word	0x00002d78
  3b812c:	00001304 	.word	0x00001304
  3b8130:	0000469c 	.word	0x0000469c
  3b8134:	00001874 	.word	0x00001874
  3b8138:	00000a78 	.word	0x00000a78
  3b813c:	00001214 	.word	0x00001214
  3b8140:	000031a4 	.word	0x000031a4
  3b8144:	000030b8 	.word	0x000030b8
  3b8148:	00971d40 	.word	0x00971d40
  3b814c:	0097ac4c 	.word	0x0097ac4c
  3b8150:	00971d74 	.word	0x00971d74
  3b8154:	00971ce4 	.word	0x00971ce4
  3b8158:	0097abf0 	.word	0x0097abf0
  3b815c:	00971d18 	.word	0x00971d18
