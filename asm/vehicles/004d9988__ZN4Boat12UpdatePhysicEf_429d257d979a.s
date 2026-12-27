/* _ZN4Boat12UpdatePhysicEf
 * Boat::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36173
 * Address: 0x004d9988  Size: 0x1d10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 36173
 * Status: analysis listing
 */

004d9988 <_ZN4Boat12UpdatePhysicEf>:
  4d9988:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4d998c:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  4d9990:	ee091a90 	fmsr	s19, r1
  4d9994:	e59032e0 	ldr	r3, [r0, #736]
  4d9998:	ee192a90 	fmrs	r2, s19
  4d999c:	e5802840 	str	r2, [r0, #2112]
  4d99a0:	edd37a0b 	flds	s15, [r3, #44]
  4d99a4:	eef57ac0 	fcmpezs	s15
  4d99a8:	e24ddf47 	sub	sp, sp, #284	; 0x11c
  4d99ac:	e59f121c 	ldr	r1, [pc, #540]	; 4d9bd0 <_ZN4Boat12UpdatePhysicEf+0x248>
  4d99b0:	e1a04000 	mov	r4, r0
  4d99b4:	e08f1001 	add	r1, pc, r1
  4d99b8:	e58d100c 	str	r1, [sp, #12]
  4d99bc:	eef1fa10 	fmstat
  4d99c0:	53a02000 	movpl	r2, #0	; 0x0
  4d99c4:	43a02001 	movmi	r2, #1	; 0x1
  4d99c8:	5a000003 	bpl	4d99dc <_ZN4Boat12UpdatePhysicEf+0x54>
  4d99cc:	ed937a47 	flds	s14, [r3, #284]
  4d99d0:	eeb57ac0 	fcmpezs	s14
  4d99d4:	eef1fa10 	fmstat
  4d99d8:	4a000086 	bmi	4d9bf8 <_ZN4Boat12UpdatePhysicEf+0x270>
  4d99dc:	ed937a1f 	flds	s14, [r3, #124]
  4d99e0:	eeb57ac0 	fcmpezs	s14
  4d99e4:	eef1fa10 	fmstat
  4d99e8:	53a01000 	movpl	r1, #0	; 0x0
  4d99ec:	43a01001 	movmi	r1, #1	; 0x1
  4d99f0:	5a00000a 	bpl	4d9a20 <_ZN4Boat12UpdatePhysicEf+0x98>
  4d99f4:	edd36a33 	flds	s13, [r3, #204]
  4d99f8:	eef56ac0 	fcmpezs	s13
  4d99fc:	eef1fa10 	fmstat
  4d9a00:	5a000006 	bpl	4d9a20 <_ZN4Boat12UpdatePhysicEf+0x98>
  4d9a04:	eef57ac0 	fcmpezs	s15
  4d9a08:	eef1fa10 	fmstat
  4d9a0c:	da000003 	ble	4d9a20 <_ZN4Boat12UpdatePhysicEf+0x98>
  4d9a10:	edd36a47 	flds	s13, [r3, #284]
  4d9a14:	eef56ac0 	fcmpezs	s13
  4d9a18:	eef1fa10 	fmstat
  4d9a1c:	ca00007d 	bgt	4d9c18 <_ZN4Boat12UpdatePhysicEf+0x290>
  4d9a20:	e3520000 	cmp	r2, #0	; 0x0
  4d9a24:	0a00000a 	beq	4d9a54 <_ZN4Boat12UpdatePhysicEf+0xcc>
  4d9a28:	edd36a33 	flds	s13, [r3, #204]
  4d9a2c:	eef56ac0 	fcmpezs	s13
  4d9a30:	eef1fa10 	fmstat
  4d9a34:	5a000006 	bpl	4d9a54 <_ZN4Boat12UpdatePhysicEf+0xcc>
  4d9a38:	edd36a47 	flds	s13, [r3, #284]
  4d9a3c:	eef56ac0 	fcmpezs	s13
  4d9a40:	eef1fa10 	fmstat
  4d9a44:	da000002 	ble	4d9a54 <_ZN4Boat12UpdatePhysicEf+0xcc>
  4d9a48:	eeb57ac0 	fcmpezs	s14
  4d9a4c:	eef1fa10 	fmstat
  4d9a50:	ca000070 	bgt	4d9c18 <_ZN4Boat12UpdatePhysicEf+0x290>
  4d9a54:	e3510000 	cmp	r1, #0	; 0x0
  4d9a58:	0a00000a 	beq	4d9a88 <_ZN4Boat12UpdatePhysicEf+0x100>
  4d9a5c:	ed937a47 	flds	s14, [r3, #284]
  4d9a60:	eeb57ac0 	fcmpezs	s14
  4d9a64:	eef1fa10 	fmstat
  4d9a68:	5a000006 	bpl	4d9a88 <_ZN4Boat12UpdatePhysicEf+0x100>
  4d9a6c:	ed937a33 	flds	s14, [r3, #204]
  4d9a70:	eeb57ac0 	fcmpezs	s14
  4d9a74:	eef1fa10 	fmstat
  4d9a78:	da000002 	ble	4d9a88 <_ZN4Boat12UpdatePhysicEf+0x100>
  4d9a7c:	eef57ac0 	fcmpezs	s15
  4d9a80:	eef1fa10 	fmstat
  4d9a84:	ca000063 	bgt	4d9c18 <_ZN4Boat12UpdatePhysicEf+0x290>
  4d9a88:	ed947a26 	flds	s14, [r4, #152]
  4d9a8c:	eddf7a4d 	flds	s15, [pc, #308]
  4d9a90:	eeb47ae7 	fcmpes	s14, s15
  4d9a94:	eef1fa10 	fmstat
  4d9a98:	da00005e 	ble	4d9c18 <_ZN4Boat12UpdatePhysicEf+0x290>
  4d9a9c:	e2843e6d 	add	r3, r4, #1744	; 0x6d0
  4d9aa0:	e2833004 	add	r3, r3, #4	; 0x4
  4d9aa4:	edd37a00 	flds	s15, [r3]
  4d9aa8:	ed9f7a47 	flds	s14, [pc, #284]
  4d9aac:	ee497a87 	fmacs	s15, s19, s14
  4d9ab0:	eef57ac0 	fcmpezs	s15
  4d9ab4:	ee172a90 	fmrs	r2, s15
  4d9ab8:	e58426d4 	str	r2, [r4, #1748]
  4d9abc:	eef1fa10 	fmstat
  4d9ac0:	4ddf7a46 	fldsmi	s15, [pc, #280]
  4d9ac4:	4e173a90 	fmrsmi	r3, s15
  4d9ac8:	458436d4 	strmi	r3, [r4, #1748]
  4d9acc:	e59432dc 	ldr	r3, [r4, #732]
  4d9ad0:	e3530000 	cmp	r3, #0	; 0x0
  4d9ad4:	da000055 	ble	4d9c30 <_ZN4Boat12UpdatePhysicEf+0x2a8>
  4d9ad8:	e59f70f4 	ldr	r7, [pc, #244]	; 4d9bd4 <_ZN4Boat12UpdatePhysicEf+0x24c>
  4d9adc:	e3a05000 	mov	r5, #0	; 0x0
  4d9ae0:	e59f80f0 	ldr	r8, [pc, #240]	; 4d9bd8 <_ZN4Boat12UpdatePhysicEf+0x250>
  4d9ae4:	e1a06005 	mov	r6, r5
  4d9ae8:	e59fa0ec 	ldr	sl, [pc, #236]	; 4d9bdc <_ZN4Boat12UpdatePhysicEf+0x254>
  4d9aec:	e08f7007 	add	r7, pc, r7
  4d9af0:	e08f8008 	add	r8, pc, r8
  4d9af4:	e08fa00a 	add	sl, pc, sl
  4d9af8:	ea000027 	b	4d9b9c <_ZN4Boat12UpdatePhysicEf+0x214>
  4d9afc:	e1a00003 	mov	r0, r3
  4d9b00:	e5933000 	ldr	r3, [r3]
  4d9b04:	e1a0e00f 	mov	lr, pc
  4d9b08:	e593f050 	ldr	pc, [r3, #80]
  4d9b0c:	e59432e0 	ldr	r3, [r4, #736]
  4d9b10:	e0833005 	add	r3, r3, r5
  4d9b14:	ed936a07 	flds	s12, [r3, #28]
  4d9b18:	edd36a06 	flds	s13, [r3, #24]
  4d9b1c:	ed937a08 	flds	s14, [r3, #32]
  4d9b20:	e2855050 	add	r5, r5, #80	; 0x50
  4d9b24:	edd07a04 	flds	s15, [r0, #16]
  4d9b28:	ee667a27 	fmuls	s15, s12, s15
  4d9b2c:	edd04a00 	flds	s9, [r0]
  4d9b30:	ed905a08 	flds	s10, [r0, #32]
  4d9b34:	edd05a0c 	flds	s11, [r0, #48]
  4d9b38:	ee467aa4 	fmacs	s15, s13, s9
  4d9b3c:	ee477a05 	fmacs	s15, s14, s10
  4d9b40:	ee777aa5 	fadds	s15, s15, s11
  4d9b44:	edc37a03 	fsts	s15, [r3, #12]
  4d9b48:	edd07a05 	flds	s15, [r0, #20]
  4d9b4c:	ee667a27 	fmuls	s15, s12, s15
  4d9b50:	edd04a01 	flds	s9, [r0, #4]
  4d9b54:	ed905a09 	flds	s10, [r0, #36]
  4d9b58:	edd05a0d 	flds	s11, [r0, #52]
  4d9b5c:	ee467aa4 	fmacs	s15, s13, s9
  4d9b60:	ee477a05 	fmacs	s15, s14, s10
  4d9b64:	ee777aa5 	fadds	s15, s15, s11
  4d9b68:	edc37a04 	fsts	s15, [r3, #16]
  4d9b6c:	edd07a06 	flds	s15, [r0, #24]
  4d9b70:	ee667a27 	fmuls	s15, s12, s15
  4d9b74:	ed905a02 	flds	s10, [r0, #8]
  4d9b78:	edd05a0a 	flds	s11, [r0, #40]
  4d9b7c:	ed906a0e 	flds	s12, [r0, #56]
  4d9b80:	ee467a85 	fmacs	s15, s13, s10
  4d9b84:	ee477a25 	fmacs	s15, s14, s11
  4d9b88:	ee777a86 	fadds	s15, s15, s12
  4d9b8c:	edc37a05 	fsts	s15, [r3, #20]
  4d9b90:	e59432dc 	ldr	r3, [r4, #732]
  4d9b94:	e1530006 	cmp	r3, r6
  4d9b98:	da000024 	ble	4d9c30 <_ZN4Boat12UpdatePhysicEf+0x2a8>
  4d9b9c:	e5943024 	ldr	r3, [r4, #36]
  4d9ba0:	e2866001 	add	r6, r6, #1	; 0x1
  4d9ba4:	e3530000 	cmp	r3, #0	; 0x0
  4d9ba8:	1affffd3 	bne	4d9afc <_ZN4Boat12UpdatePhysicEf+0x174>
  4d9bac:	e1a0300a 	mov	r3, sl
  4d9bb0:	e1a00007 	mov	r0, r7
  4d9bb4:	e3a010a6 	mov	r1, #166	; 0xa6
  4d9bb8:	e1a02008 	mov	r2, r8
  4d9bbc:	ebfa5def 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d9bc0:	e5943024 	ldr	r3, [r4, #36]
  4d9bc4:	eaffffcc 	b	4d9afc <_ZN4Boat12UpdatePhysicEf+0x174>
  4d9bc8:	3c23d70a 	.word	0x3c23d70a
  4d9bcc:	c47a0000 	.word	0xc47a0000
  4d9bd0:	009abaf0 	.word	0x009abaf0
  4d9bd4:	008502a8 	.word	0x008502a8
  4d9bd8:	0086af90 	.word	0x0086af90
  4d9bdc:	008502dc 	.word	0x008502dc
  4d9be0:	00000000 	.word	0x00000000
  4d9be4:	3e99999a 	.word	0x3e99999a
  4d9be8:	bf333333 	.word	0xbf333333
  4d9bec:	bf99999a 	.word	0xbf99999a
  4d9bf0:	3e19999a 	.word	0x3e19999a
  4d9bf4:	42c80000 	.word	0x42c80000
  4d9bf8:	ed937a1f 	flds	s14, [r3, #124]
  4d9bfc:	eeb57ac0 	fcmpezs	s14
  4d9c00:	eef1fa10 	fmstat
  4d9c04:	daffff75 	ble	4d99e0 <_ZN4Boat12UpdatePhysicEf+0x58>
  4d9c08:	edd36a33 	flds	s13, [r3, #204]
  4d9c0c:	eef56ac0 	fcmpezs	s13
  4d9c10:	eef1fa10 	fmstat
  4d9c14:	daffff71 	ble	4d99e0 <_ZN4Boat12UpdatePhysicEf+0x58>
  4d9c18:	e2841e6d 	add	r1, r4, #1744	; 0x6d0
  4d9c1c:	e2811004 	add	r1, r1, #4	; 0x4
  4d9c20:	edd17a00 	flds	s15, [r1]
  4d9c24:	eef57ac0 	fcmpezs	s15
  4d9c28:	eef1fa10 	fmstat
  4d9c2c:	caffff9d 	bgt	4d9aa8 <_ZN4Boat12UpdatePhysicEf+0x120>
  4d9c30:	e59457d0 	ldr	r5, [r4, #2000]
  4d9c34:	e3550000 	cmp	r5, #0	; 0x0
  4d9c38:	da0003fe 	ble	4dac38 <_ZN4Boat12UpdatePhysicEf+0x12b0>
  4d9c3c:	e59437dc 	ldr	r3, [r4, #2012]
  4d9c40:	e5933000 	ldr	r3, [r3]
  4d9c44:	e3530000 	cmp	r3, #0	; 0x0
  4d9c48:	0a0003fa 	beq	4dac38 <_ZN4Boat12UpdatePhysicEf+0x12b0>
  4d9c4c:	e1a00004 	mov	r0, r4
  4d9c50:	eb051c20 	bl	620cd8 <_ZN7Vehicle17_handleDriverLeanEv>
  4d9c54:	e59457d0 	ldr	r5, [r4, #2000]
  4d9c58:	e5943824 	ldr	r3, [r4, #2084]
  4d9c5c:	e3530000 	cmp	r3, #0	; 0x0
  4d9c60:	0a000014 	beq	4d9cb8 <_ZN4Boat12UpdatePhysicEf+0x330>
  4d9c64:	e5943848 	ldr	r3, [r4, #2120]
  4d9c68:	e3530001 	cmp	r3, #1	; 0x1
  4d9c6c:	13530003 	cmpne	r3, #3	; 0x3
  4d9c70:	1a000010 	bne	4d9cb8 <_ZN4Boat12UpdatePhysicEf+0x330>
  4d9c74:	e3530001 	cmp	r3, #1	; 0x1
  4d9c78:	0a000594 	beq	4db2d0 <_ZN4Boat12UpdatePhysicEf+0x1948>
  4d9c7c:	eef77a00 	fconsts	s15, #112
  4d9c80:	e3530003 	cmp	r3, #3	; 0x3
  4d9c84:	ed1f7a2b 	flds	s14, [pc, #-172]
  4d9c88:	0ef07a47 	fcpyseq	s15, s14
  4d9c8c:	e2842e52 	add	r2, r4, #1312	; 0x520
  4d9c90:	e2841e51 	add	r1, r4, #1296	; 0x510
  4d9c94:	e2822004 	add	r2, r2, #4	; 0x4
  4d9c98:	ed917a00 	flds	s14, [r1]
  4d9c9c:	edd26a00 	flds	s13, [r2]
  4d9ca0:	ee277a27 	fmuls	s14, s14, s15
  4d9ca4:	ee667aa7 	fmuls	s15, s13, s15
  4d9ca8:	ee173a10 	fmrs	r3, s14
  4d9cac:	e5843510 	str	r3, [r4, #1296]
  4d9cb0:	ee171a90 	fmrs	r1, s15
  4d9cb4:	e5841524 	str	r1, [r4, #1316]
  4d9cb8:	e3550000 	cmp	r5, #0	; 0x0
  4d9cbc:	da000007 	ble	4d9ce0 <_ZN4Boat12UpdatePhysicEf+0x358>
  4d9cc0:	e59437dc 	ldr	r3, [r4, #2012]
  4d9cc4:	e5930000 	ldr	r0, [r3]
  4d9cc8:	e3500000 	cmp	r0, #0	; 0x0
  4d9ccc:	0a000003 	beq	4d9ce0 <_ZN4Boat12UpdatePhysicEf+0x358>
  4d9cd0:	eb02440b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4d9cd4:	e3500000 	cmp	r0, #0	; 0x0
  4d9cd8:	159457d0 	ldrne	r5, [r4, #2000]
  4d9cdc:	0a00018f 	beq	4da320 <_ZN4Boat12UpdatePhysicEf+0x998>
  4d9ce0:	ed5f7a41 	flds	s15, [pc, #-260]
  4d9ce4:	ed949a66 	flds	s18, [r4, #408]
  4d9ce8:	ee298a27 	fmuls	s16, s18, s15
  4d9cec:	ee180a10 	fmrs	r0, s16
  4d9cf0:	ebfa5c67 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d9cf4:	ee0a0a10 	fmsr	s20, r0
  4d9cf8:	ee180a10 	fmrs	r0, s16
  4d9cfc:	ebfa5d51 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d9d00:	ed5f7a48 	flds	s15, [pc, #-288]
  4d9d04:	ee298a27 	fmuls	s16, s18, s15
  4d9d08:	ee080a90 	fmsr	s17, r0
  4d9d0c:	ee180a10 	fmrs	r0, s16
  4d9d10:	ebfa5c5f 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d9d14:	ee090a10 	fmsr	s18, r0
  4d9d18:	ee180a10 	fmrs	r0, s16
  4d9d1c:	ebfa5d49 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d9d20:	ee050a90 	fmsr	s11, r0
  4d9d24:	e5943184 	ldr	r3, [r4, #388]
  4d9d28:	edd37a07 	flds	s15, [r3, #28]
  4d9d2c:	ed937a08 	flds	s14, [r3, #32]
  4d9d30:	ee687aa7 	fmuls	s15, s17, s15
  4d9d34:	ed936a05 	flds	s12, [r3, #20]
  4d9d38:	ed935a06 	flds	s10, [r3, #24]
  4d9d3c:	e59422e0 	ldr	r2, [r4, #736]
  4d9d40:	ed5f6a55 	flds	s13, [pc, #-340]
  4d9d44:	e3550000 	cmp	r5, #0	; 0x0
  4d9d48:	e28210f0 	add	r1, r2, #240	; 0xf0
  4d9d4c:	e28200a0 	add	r0, r2, #160	; 0xa0
  4d9d50:	e282c050 	add	ip, r2, #80	; 0x50
  4d9d54:	ee287a87 	fmuls	s14, s17, s14
  4d9d58:	ee4a7a06 	fmacs	s15, s20, s12
  4d9d5c:	ee0a7a05 	fmacs	s14, s20, s10
  4d9d60:	edcd7a44 	fsts	s15, [sp, #272]
  4d9d64:	ed8d7a45 	fsts	s14, [sp, #276]
  4d9d68:	ed934a07 	flds	s8, [r3, #28]
  4d9d6c:	ed936a08 	flds	s12, [r3, #32]
  4d9d70:	ee256a86 	fmuls	s12, s11, s12
  4d9d74:	ed935a06 	flds	s10, [r3, #24]
  4d9d78:	edd34a05 	flds	s9, [r3, #20]
  4d9d7c:	ee655a84 	fmuls	s11, s11, s8
  4d9d80:	ee096a05 	fmacs	s12, s18, s10
  4d9d84:	ee495a24 	fmacs	s11, s18, s9
  4d9d88:	ed8d6a43 	fsts	s12, [sp, #268]
  4d9d8c:	edcd5a42 	fsts	s11, [sp, #264]
  4d9d90:	ed916a03 	flds	s12, [r1, #12]
  4d9d94:	edd02a03 	flds	s5, [r0, #12]
  4d9d98:	edd03a04 	flds	s7, [r0, #16]
  4d9d9c:	ee722a86 	fadds	s5, s5, s12
  4d9da0:	ed916a04 	flds	s12, [r1, #16]
  4d9da4:	ed9c3a03 	flds	s6, [ip, #12]
  4d9da8:	ed922a03 	flds	s4, [r2, #12]
  4d9dac:	edd21a04 	flds	s3, [r2, #16]
  4d9db0:	ed9c4a04 	flds	s8, [ip, #16]
  4d9db4:	ed935a11 	flds	s10, [r3, #68]
  4d9db8:	ed938a16 	flds	s16, [r3, #88]
  4d9dbc:	edd35a17 	flds	s11, [r3, #92]
  4d9dc0:	edd34a12 	flds	s9, [r3, #72]
  4d9dc4:	ed939a15 	flds	s18, [r3, #84]
  4d9dc8:	ee733a86 	fadds	s7, s7, s12
  4d9dcc:	eeb66a00 	fconsts	s12, #96
  4d9dd0:	ee323a03 	fadds	s6, s4, s6
  4d9dd4:	ee622a86 	fmuls	s5, s5, s12
  4d9dd8:	ee233a06 	fmuls	s6, s6, s12
  4d9ddc:	ee314a84 	fadds	s8, s3, s8
  4d9de0:	eec28aa6 	fdivs	s17, s5, s13
  4d9de4:	ee244a06 	fmuls	s8, s8, s12
  4d9de8:	ee633a86 	fmuls	s7, s7, s12
  4d9dec:	ee836a26 	fdivs	s12, s6, s13
  4d9df0:	ee83aaa6 	fdivs	s20, s7, s13
  4d9df4:	ee788ac5 	fsubs	s17, s17, s10
  4d9df8:	ee365a45 	fsubs	s10, s12, s10
  4d9dfc:	eeb06a48 	fcpys	s12, s16
  4d9e00:	ee844a26 	fdivs	s8, s8, s13
  4d9e04:	ee056aa8 	fmacs	s12, s11, s17
  4d9e08:	ee3aaa64 	fsubs	s20, s20, s9
  4d9e0c:	eef16a65 	fnegs	s13, s11
  4d9e10:	eef08a46 	fcpys	s17, s12
  4d9e14:	eeb06a49 	fcpys	s12, s18
  4d9e18:	ee066a8a 	fmacs	s12, s13, s20
  4d9e1c:	ee744a64 	fsubs	s9, s8, s9
  4d9e20:	eeb0aa46 	fcpys	s20, s12
  4d9e24:	ee049aa6 	fmacs	s18, s9, s13
  4d9e28:	ee058a85 	fmacs	s16, s11, s10
  4d9e2c:	da0003bd 	ble	4dad28 <_ZN4Boat12UpdatePhysicEf+0x13a0>
  4d9e30:	e59427dc 	ldr	r2, [r4, #2012]
  4d9e34:	e5920000 	ldr	r0, [r2]
  4d9e38:	e3500000 	cmp	r0, #0	; 0x0
  4d9e3c:	0a0003b9 	beq	4dad28 <_ZN4Boat12UpdatePhysicEf+0x13a0>
  4d9e40:	eb0243af 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4d9e44:	e3500000 	cmp	r0, #0	; 0x0
  4d9e48:	0a000113 	beq	4da29c <_ZN4Boat12UpdatePhysicEf+0x914>
  4d9e4c:	ed9d4a45 	flds	s8, [sp, #276]
  4d9e50:	eeb07a44 	fcpys	s14, s8
  4d9e54:	e5943184 	ldr	r3, [r4, #388]
  4d9e58:	eddd7a44 	flds	s15, [sp, #272]
  4d9e5c:	eddd5a43 	flds	s11, [sp, #268]
  4d9e60:	ee287a07 	fmuls	s14, s16, s14
  4d9e64:	ed9d6a42 	flds	s12, [sp, #264]
  4d9e68:	ed5f4aa1 	flds	s9, [pc, #-644]
  4d9e6c:	ed943abc 	flds	s6, [r4, #752]
  4d9e70:	ed1f5aa2 	flds	s10, [pc, #-648]
  4d9e74:	ee686aa5 	fmuls	s13, s17, s11
  4d9e78:	ee077a89 	fmacs	s14, s15, s18
  4d9e7c:	ee466a0a 	fmacs	s13, s12, s20
  4d9e80:	ee663aa4 	fmuls	s7, s13, s9
  4d9e84:	ee676a24 	fmuls	s13, s14, s9
  4d9e88:	eeb87a43 	fuitos	s14, s6
  4d9e8c:	ee666a87 	fmuls	s13, s13, s14
  4d9e90:	ee634a87 	fmuls	s9, s7, s14
  4d9e94:	ee666a85 	fmuls	s13, s13, s10
  4d9e98:	ee247a85 	fmuls	s14, s9, s10
  4d9e9c:	ee255a87 	fmuls	s10, s11, s14
  4d9ea0:	ee645a26 	fmuls	s11, s8, s13
  4d9ea4:	ed8d5a43 	fsts	s10, [sp, #268]
  4d9ea8:	ee666aa7 	fmuls	s13, s13, s15
  4d9eac:	edcd5a45 	fsts	s11, [sp, #276]
  4d9eb0:	ee677a06 	fmuls	s15, s14, s12
  4d9eb4:	edcd6a44 	fsts	s13, [sp, #272]
  4d9eb8:	edcd7a42 	fsts	s15, [sp, #264]
  4d9ebc:	e5d4254e 	ldrb	r2, [r4, #1358]
  4d9ec0:	e3520000 	cmp	r2, #0	; 0x0
  4d9ec4:	0a000112 	beq	4da314 <_ZN4Boat12UpdatePhysicEf+0x98c>
  4d9ec8:	eef67a00 	fconsts	s15, #96
  4d9ecc:	ed947a26 	flds	s14, [r4, #152]
  4d9ed0:	eeb47ae7 	fcmpes	s14, s15
  4d9ed4:	eef1fa10 	fmstat
  4d9ed8:	da00010d 	ble	4da314 <_ZN4Boat12UpdatePhysicEf+0x98c>
  4d9edc:	e59412e0 	ldr	r1, [r4, #736]
  4d9ee0:	ed5f6abd 	flds	s13, [pc, #-756]
  4d9ee4:	edd35a11 	flds	s11, [r3, #68]
  4d9ee8:	ed937a17 	flds	s14, [r3, #92]
  4d9eec:	e28120f0 	add	r2, r1, #240	; 0xf0
  4d9ef0:	e28110a0 	add	r1, r1, #160	; 0xa0
  4d9ef4:	ed926a03 	flds	s12, [r2, #12]
  4d9ef8:	ed915a03 	flds	s10, [r1, #12]
  4d9efc:	ee355a06 	fadds	s10, s10, s12
  4d9f00:	ed914a04 	flds	s8, [r1, #16]
  4d9f04:	edd24a04 	flds	s9, [r2, #16]
  4d9f08:	ed939a16 	flds	s18, [r3, #88]
  4d9f0c:	ed936a12 	flds	s12, [r3, #72]
  4d9f10:	edd38a15 	flds	s17, [r3, #84]
  4d9f14:	ee255a27 	fmuls	s10, s10, s15
  4d9f18:	ee744a24 	fadds	s9, s8, s9
  4d9f1c:	ee855a26 	fdivs	s10, s10, s13
  4d9f20:	ee647aa7 	fmuls	s15, s9, s15
  4d9f24:	eec77aa6 	fdivs	s15, s15, s13
  4d9f28:	ee756a65 	fsubs	s13, s10, s11
  4d9f2c:	ee079a26 	fmacs	s18, s14, s13
  4d9f30:	ee777ac6 	fsubs	s15, s15, s12
  4d9f34:	ee478a67 	fnmacs	s17, s14, s15
  4d9f38:	ee297a09 	fmuls	s14, s18, s18
  4d9f3c:	ee087aa8 	fmacs	s14, s17, s17
  4d9f40:	eeb17ac7 	fsqrts	s14, s14
  4d9f44:	eeb57a40 	fcmpzs	s14
  4d9f48:	eef1fa10 	fmstat
  4d9f4c:	1dd47ac5 	fldsne	s15, [r4, #788]
  4d9f50:	1ec77a87 	fdivsne	s15, s15, s14
  4d9f54:	1e299a27 	fmulsne	s18, s18, s15
  4d9f58:	1e688aa7 	fmulsne	s17, s17, s15
  4d9f5c:	e2841e55 	add	r1, r4, #1360	; 0x550
  4d9f60:	ed917a00 	flds	s14, [r1]
  4d9f64:	ee377a07 	fadds	s14, s14, s14
  4d9f68:	ed936a07 	flds	s12, [r3, #28]
  4d9f6c:	edd36a08 	flds	s13, [r3, #32]
  4d9f70:	e594302c 	ldr	r3, [r4, #44]
  4d9f74:	e28d00bc 	add	r0, sp, #188	; 0xbc
  4d9f78:	ee666ac7 	fnmuls	s13, s13, s14
  4d9f7c:	ee267a47 	fnmuls	s14, s12, s14
  4d9f80:	edc46a58 	fsts	s13, [r4, #352]
  4d9f84:	ed847a57 	fsts	s14, [r4, #348]
  4d9f88:	e5933094 	ldr	r3, [r3, #148]
  4d9f8c:	eef57a00 	fconsts	s15, #80
  4d9f90:	e2831e4f 	add	r1, r3, #1264	; 0x4f0
  4d9f94:	e2832f9a 	add	r2, r3, #616	; 0x268
  4d9f98:	e2811008 	add	r1, r1, #8	; 0x8
  4d9f9c:	ed917a00 	flds	s14, [r1]
  4d9fa0:	e2831e4f 	add	r1, r3, #1264	; 0x4f0
  4d9fa4:	edd25a0a 	flds	s11, [r2, #40]
  4d9fa8:	edd22a0c 	flds	s5, [r2, #48]
  4d9fac:	ed922a0b 	flds	s4, [r2, #44]
  4d9fb0:	e281100c 	add	r1, r1, #12	; 0xc
  4d9fb4:	e2832c05 	add	r2, r3, #1280	; 0x500
  4d9fb8:	edd16a00 	flds	s13, [r1]
  4d9fbc:	ed926a00 	flds	s12, [r2]
  4d9fc0:	e2832e73 	add	r2, r3, #1840	; 0x730
  4d9fc4:	e2831e9d 	add	r1, r3, #2512	; 0x9d0
  4d9fc8:	e2822008 	add	r2, r2, #8	; 0x8
  4d9fcc:	ed924a0c 	flds	s8, [r2, #48]
  4d9fd0:	ed923a0a 	flds	s6, [r2, #40]
  4d9fd4:	edd23a0b 	flds	s7, [r2, #44]
  4d9fd8:	ee357a87 	fadds	s14, s11, s14
  4d9fdc:	e2832d27 	add	r2, r3, #2496	; 0x9c0
  4d9fe0:	e2833d27 	add	r3, r3, #2496	; 0x9c0
  4d9fe4:	edd15a00 	flds	s11, [r1]
  4d9fe8:	e283300c 	add	r3, r3, #12	; 0xc
  4d9fec:	e2822008 	add	r2, r2, #8	; 0x8
  4d9ff0:	ed935a00 	flds	s10, [r3]
  4d9ff4:	edd24a00 	flds	s9, [r2]
  4d9ff8:	ee726a26 	fadds	s13, s4, s13
  4d9ffc:	ee326a86 	fadds	s12, s5, s12
  4da000:	ee377a03 	fadds	s14, s14, s6
  4da004:	ee766aa3 	fadds	s13, s13, s7
  4da008:	ee366a04 	fadds	s12, s12, s8
  4da00c:	ee766a85 	fadds	s13, s13, s10
  4da010:	ee366a25 	fadds	s12, s12, s11
  4da014:	ee377a24 	fadds	s14, s14, s9
  4da018:	ee266a27 	fmuls	s12, s12, s15
  4da01c:	ee277a27 	fmuls	s14, s14, s15
  4da020:	ed8d6a31 	fsts	s12, [sp, #196]
  4da024:	ee667aa7 	fmuls	s15, s13, s15
  4da028:	ed8d7a2f 	fsts	s14, [sp, #188]
  4da02c:	edcd7a30 	fsts	s15, [sp, #192]
  4da030:	ebfc69e8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4da034:	ed9d7a30 	flds	s14, [sp, #192]
  4da038:	eddf5ad6 	flds	s11, [pc, #856]
  4da03c:	ee677a25 	fmuls	s15, s14, s11
  4da040:	eddd6a2f 	flds	s13, [sp, #188]
  4da044:	ed945abc 	flds	s10, [r4, #752]
  4da048:	ed9d6a31 	flds	s12, [sp, #196]
  4da04c:	e5d430fc 	ldrb	r3, [r4, #252]
  4da050:	e2133001 	ands	r3, r3, #1	; 0x1
  4da054:	ee467aa5 	fmacs	s15, s13, s11
  4da058:	eddf5ac1 	flds	s11, [pc, #772]
  4da05c:	eeb85a45 	fuitos	s10, s10
  4da060:	ee655a25 	fmuls	s11, s10, s11
  4da064:	ee457a86 	fmacs	s15, s11, s12
  4da068:	ee266a27 	fmuls	s12, s12, s15
  4da06c:	ee666aa7 	fmuls	s13, s13, s15
  4da070:	ed8d6a31 	fsts	s12, [sp, #196]
  4da074:	ee677a27 	fmuls	s15, s14, s15
  4da078:	edcd6a2f 	fsts	s13, [sp, #188]
  4da07c:	edcd7a30 	fsts	s15, [sp, #192]
  4da080:	1a000002 	bne	4da090 <_ZN4Boat12UpdatePhysicEf+0x708>
  4da084:	e5942518 	ldr	r2, [r4, #1304]
  4da088:	e3120020 	tst	r2, #32	; 0x20
  4da08c:	0a0003d2 	beq	4dafdc <_ZN4Boat12UpdatePhysicEf+0x1654>
  4da090:	e3530000 	cmp	r3, #0	; 0x0
  4da094:	0a00004d 	beq	4da1d0 <_ZN4Boat12UpdatePhysicEf+0x848>
  4da098:	e594c2dc 	ldr	ip, [r4, #732]
  4da09c:	e35c0000 	cmp	ip, #0	; 0x0
  4da0a0:	d3a00000 	movle	r0, #0	; 0x0
  4da0a4:	da00000e 	ble	4da0e4 <_ZN4Boat12UpdatePhysicEf+0x75c>
  4da0a8:	e3a02000 	mov	r2, #0	; 0x0
  4da0ac:	e59432e0 	ldr	r3, [r4, #736]
  4da0b0:	e1a00002 	mov	r0, r2
  4da0b4:	e5d31034 	ldrb	r1, [r3, #52]
  4da0b8:	e2822001 	add	r2, r2, #1	; 0x1
  4da0bc:	e3510000 	cmp	r1, #0	; 0x0
  4da0c0:	1a000003 	bne	4da0d4 <_ZN4Boat12UpdatePhysicEf+0x74c>
  4da0c4:	edd37a09 	flds	s15, [r3, #36]
  4da0c8:	eef57ac0 	fcmpezs	s15
  4da0cc:	eef1fa10 	fmstat
  4da0d0:	5a000000 	bpl	4da0d8 <_ZN4Boat12UpdatePhysicEf+0x750>
  4da0d4:	e2800001 	add	r0, r0, #1	; 0x1
  4da0d8:	e152000c 	cmp	r2, ip
  4da0dc:	e2833050 	add	r3, r3, #80	; 0x50
  4da0e0:	1afffff3 	bne	4da0b4 <_ZN4Boat12UpdatePhysicEf+0x72c>
  4da0e4:	eef57a00 	fconsts	s15, #80
  4da0e8:	ee050a90 	fmsr	s11, r0
  4da0ec:	eeb87ae5 	fsitos	s14, s11
  4da0f0:	ee677a27 	fmuls	s15, s14, s15
  4da0f4:	eeb77a00 	fconsts	s14, #112
  4da0f8:	ee696aa7 	fmuls	s13, s19, s15
  4da0fc:	eeff7a08 	fconsts	s15, #248
  4da100:	eeb06a47 	fcpys	s12, s14
  4da104:	ee066aa7 	fmacs	s12, s13, s15
  4da108:	eeb46ac7 	fcmpes	s12, s14
  4da10c:	eef07a46 	fcpys	s15, s12
  4da110:	eef1fa10 	fmstat
  4da114:	5ef07a47 	fcpyspl	s15, s14
  4da118:	5eb09a67 	fcpyspl	s18, s15
  4da11c:	5a000003 	bpl	4da130 <_ZN4Boat12UpdatePhysicEf+0x7a8>
  4da120:	eef57ac0 	fcmpezs	s15
  4da124:	eef1fa10 	fmstat
  4da128:	4ddf7a9a 	fldsmi	s15, [pc, #616]
  4da12c:	eeb09a67 	fcpys	s18, s15
  4da130:	e5945184 	ldr	r5, [r4, #388]
  4da134:	edd56a16 	flds	s13, [r5, #88]
  4da138:	ed957a15 	flds	s14, [r5, #84]
  4da13c:	e5953000 	ldr	r3, [r5]
  4da140:	e3530000 	cmp	r3, #0	; 0x0
  4da144:	0d956a17 	fldseq	s12, [r5, #92]
  4da148:	0a000019 	beq	4da1b4 <_ZN4Boat12UpdatePhysicEf+0x82c>
  4da14c:	ee668aa7 	fmuls	s17, s13, s15
  4da150:	ee278a27 	fmuls	s16, s14, s15
  4da154:	ee687aa8 	fmuls	s15, s17, s17
  4da158:	ee487a08 	fmacs	s15, s16, s16
  4da15c:	eef57ac0 	fcmpezs	s15
  4da160:	eef1fa10 	fmstat
  4da164:	ca000464 	bgt	4db2fc <_ZN4Boat12UpdatePhysicEf+0x1974>
  4da168:	ed858a15 	fsts	s16, [r5, #84]
  4da16c:	edc58a16 	fsts	s17, [r5, #88]
  4da170:	e5945184 	ldr	r5, [r4, #388]
  4da174:	ed956a17 	flds	s12, [r5, #92]
  4da178:	e5953000 	ldr	r3, [r5]
  4da17c:	e3530000 	cmp	r3, #0	; 0x0
  4da180:	0d957a15 	fldseq	s14, [r5, #84]
  4da184:	0dd56a16 	fldseq	s13, [r5, #88]
  4da188:	0a000009 	beq	4da1b4 <_ZN4Boat12UpdatePhysicEf+0x82c>
  4da18c:	ee298a06 	fmuls	s16, s18, s12
  4da190:	ee687a08 	fmuls	s15, s16, s16
  4da194:	eef57ac0 	fcmpezs	s15
  4da198:	eef1fa10 	fmstat
  4da19c:	ca000459 	bgt	4db308 <_ZN4Boat12UpdatePhysicEf+0x1980>
  4da1a0:	ed858a17 	fsts	s16, [r5, #92]
  4da1a4:	e5945184 	ldr	r5, [r4, #388]
  4da1a8:	ed956a17 	flds	s12, [r5, #92]
  4da1ac:	edd56a16 	flds	s13, [r5, #88]
  4da1b0:	ed957a15 	flds	s14, [r5, #84]
  4da1b4:	ee667aa6 	fmuls	s15, s13, s13
  4da1b8:	ee477a07 	fmacs	s15, s14, s14
  4da1bc:	ed9f7a69 	flds	s14, [pc, #420]
  4da1c0:	ee777a86 	fadds	s15, s15, s12
  4da1c4:	eef47ac7 	fcmpes	s15, s14
  4da1c8:	eef1fa10 	fmstat
  4da1cc:	4a000438 	bmi	4db2b4 <_ZN4Boat12UpdatePhysicEf+0x192c>
  4da1d0:	e3a07000 	mov	r7, #0	; 0x0
  4da1d4:	ed9f9a6f 	flds	s18, [pc, #444]
  4da1d8:	e59422dc 	ldr	r2, [r4, #732]
  4da1dc:	e3a06f9a 	mov	r6, #616	; 0x268
  4da1e0:	eeb0aa49 	fcpys	s20, s18
  4da1e4:	e1a05007 	mov	r5, r7
  4da1e8:	e1a08007 	mov	r8, r7
  4da1ec:	eddf8a5e 	flds	s17, [pc, #376]
  4da1f0:	eddfaa5e 	flds	s21, [pc, #376]
  4da1f4:	ea000001 	b	4da200 <_ZN4Boat12UpdatePhysicEf+0x878>
  4da1f8:	e2866f9a 	add	r6, r6, #616	; 0x268
  4da1fc:	e2877050 	add	r7, r7, #80	; 0x50
  4da200:	e1550002 	cmp	r5, r2
  4da204:	e2855001 	add	r5, r5, #1	; 0x1
  4da208:	aa000063 	bge	4da39c <_ZN4Boat12UpdatePhysicEf+0xa14>
  4da20c:	e594302c 	ldr	r3, [r4, #44]
  4da210:	e5930094 	ldr	r0, [r3, #148]
  4da214:	e0800006 	add	r0, r0, r6
  4da218:	ed908a0c 	flds	s16, [r0, #48]
  4da21c:	eeb48ae8 	fcmpes	s16, s17
  4da220:	eef1fa10 	fmstat
  4da224:	5afffff3 	bpl	4da1f8 <_ZN4Boat12UpdatePhysicEf+0x870>
  4da228:	e59432e0 	ldr	r3, [r4, #736]
  4da22c:	e0833007 	add	r3, r3, r7
  4da230:	e5d33034 	ldrb	r3, [r3, #52]
  4da234:	e3530000 	cmp	r3, #0	; 0x0
  4da238:	0affffee 	beq	4da1f8 <_ZN4Boat12UpdatePhysicEf+0x870>
  4da23c:	e3a01007 	mov	r1, #7	; 0x7
  4da240:	ebfbd694 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4da244:	e2501000 	subs	r1, r0, #0	; 0x0
  4da248:	0a000001 	beq	4da254 <_ZN4Boat12UpdatePhysicEf+0x8cc>
  4da24c:	e59422dc 	ldr	r2, [r4, #732]
  4da250:	eaffffe8 	b	4da1f8 <_ZN4Boat12UpdatePhysicEf+0x870>
  4da254:	e594302c 	ldr	r3, [r4, #44]
  4da258:	e5930094 	ldr	r0, [r3, #148]
  4da25c:	e0800006 	add	r0, r0, r6
  4da260:	ebfbd68c 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4da264:	e3500000 	cmp	r0, #0	; 0x0
  4da268:	1afffff7 	bne	4da24c <_ZN4Boat12UpdatePhysicEf+0x8c4>
  4da26c:	ee388ac8 	fsubs	s16, s17, s16
  4da270:	e594302c 	ldr	r3, [r4, #44]
  4da274:	e59422dc 	ldr	r2, [r4, #732]
  4da278:	e2888001 	add	r8, r8, #1	; 0x1
  4da27c:	e5933094 	ldr	r3, [r3, #148]
  4da280:	e0833006 	add	r3, r3, r6
  4da284:	edd36a0b 	flds	s13, [r3, #44]
  4da288:	ed937a0a 	flds	s14, [r3, #40]
  4da28c:	eec87a2a 	fdivs	s15, s16, s21
  4da290:	ee07aaa6 	fmacs	s20, s15, s13
  4da294:	ee079a87 	fmacs	s18, s15, s14
  4da298:	eaffffd6 	b	4da1f8 <_ZN4Boat12UpdatePhysicEf+0x870>
  4da29c:	eddd5a45 	flds	s11, [sp, #276]
  4da2a0:	ed9d5a43 	flds	s10, [sp, #268]
  4da2a4:	ee687a25 	fmuls	s15, s16, s11
  4da2a8:	ed9d6a44 	flds	s12, [sp, #272]
  4da2ac:	eddd6a42 	flds	s13, [sp, #264]
  4da2b0:	ed943abc 	flds	s6, [r4, #752]
  4da2b4:	eddf4a2e 	flds	s9, [pc, #184]
  4da2b8:	e5943184 	ldr	r3, [r4, #388]
  4da2bc:	ee287a85 	fmuls	s14, s17, s10
  4da2c0:	ee467a09 	fmacs	s15, s12, s18
  4da2c4:	ee067a8a 	fmacs	s14, s13, s20
  4da2c8:	eebf4a08 	fconsts	s8, #248
  4da2cc:	ee673a04 	fmuls	s7, s14, s8
  4da2d0:	ee277a84 	fmuls	s14, s15, s8
  4da2d4:	eef87a43 	fuitos	s15, s6
  4da2d8:	ee277a27 	fmuls	s14, s14, s15
  4da2dc:	ee234aa7 	fmuls	s8, s7, s15
  4da2e0:	ee277a24 	fmuls	s14, s14, s9
  4da2e4:	ee647a24 	fmuls	s15, s8, s9
  4da2e8:	ee655a87 	fmuls	s11, s11, s14
  4da2ec:	ee255a27 	fmuls	s10, s10, s15
  4da2f0:	edcd5a45 	fsts	s11, [sp, #276]
  4da2f4:	ee277a06 	fmuls	s14, s14, s12
  4da2f8:	ed8d5a43 	fsts	s10, [sp, #268]
  4da2fc:	ee677aa6 	fmuls	s15, s15, s13
  4da300:	ed8d7a44 	fsts	s14, [sp, #272]
  4da304:	edcd7a42 	fsts	s15, [sp, #264]
  4da308:	e5d4254e 	ldrb	r2, [r4, #1358]
  4da30c:	e3520000 	cmp	r2, #0	; 0x0
  4da310:	1afffeec 	bne	4d9ec8 <_ZN4Boat12UpdatePhysicEf+0x540>
  4da314:	eddf8a1f 	flds	s17, [pc, #124]
  4da318:	eeb09a68 	fcpys	s18, s17
  4da31c:	eaffff0e 	b	4d9f5c <_ZN4Boat12UpdatePhysicEf+0x5d4>
  4da320:	ed948a66 	flds	s16, [r4, #408]
  4da324:	ee180a10 	fmrs	r0, s16
  4da328:	ebfa5ad9 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4da32c:	ee0a0a10 	fmsr	s20, r0
  4da330:	ee180a10 	fmrs	r0, s16
  4da334:	ebfa5bc3 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4da338:	eddf7a0e 	flds	s15, [pc, #56]
  4da33c:	ee288a27 	fmuls	s16, s16, s15
  4da340:	ee080a90 	fmsr	s17, r0
  4da344:	ee180a10 	fmrs	r0, s16
  4da348:	ebfa5ad1 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4da34c:	ee090a10 	fmsr	s18, r0
  4da350:	ee180a10 	fmrs	r0, s16
  4da354:	ebfa5bbb 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4da358:	e59457d0 	ldr	r5, [r4, #2000]
  4da35c:	ee050a90 	fmsr	s11, r0
  4da360:	eafffe6f 	b	4d9d24 <_ZN4Boat12UpdatePhysicEf+0x39c>
  4da364:	411ccccd 	.word	0x411ccccd
  4da368:	3a83126f 	.word	0x3a83126f
  4da36c:	3f441893 	.word	0x3f441893
  4da370:	3ed91686 	.word	0x3ed91686
  4da374:	3e19999a 	.word	0x3e19999a
  4da378:	80000000 	.word	0x80000000
  4da37c:	47b79800 	.word	0x47b79800
  4da380:	3c8efa35 	.word	0x3c8efa35
  4da384:	c4f52a8f 	.word	0xc4f52a8f
  4da388:	42c80000 	.word	0x42c80000
  4da38c:	44160000 	.word	0x44160000
  4da390:	c43b8000 	.word	0xc43b8000
  4da394:	443b8000 	.word	0x443b8000
  4da398:	00000000 	.word	0x00000000
  4da39c:	e3580000 	cmp	r8, #0	; 0x0
  4da3a0:	0a000014 	beq	4da3f8 <_ZN4Boat12UpdatePhysicEf+0xa70>
  4da3a4:	e5945184 	ldr	r5, [r4, #388]
  4da3a8:	edd56a16 	flds	s13, [r5, #88]
  4da3ac:	ed957a15 	flds	s14, [r5, #84]
  4da3b0:	e5953000 	ldr	r3, [r5]
  4da3b4:	e3530000 	cmp	r3, #0	; 0x0
  4da3b8:	0a00000e 	beq	4da3f8 <_ZN4Boat12UpdatePhysicEf+0xa70>
  4da3bc:	eeb76a00 	fconsts	s12, #112
  4da3c0:	ee058a10 	fmsr	s10, r8
  4da3c4:	eef87ac5 	fsitos	s15, s10
  4da3c8:	eec67a27 	fdivs	s15, s12, s15
  4da3cc:	ee476a8a 	fmacs	s13, s15, s20
  4da3d0:	ee077a89 	fmacs	s14, s15, s18
  4da3d4:	ee667aa6 	fmuls	s15, s13, s13
  4da3d8:	ee477a07 	fmacs	s15, s14, s14
  4da3dc:	eef57ac0 	fcmpezs	s15
  4da3e0:	eeb0aa66 	fcpys	s20, s13
  4da3e4:	eef1fa10 	fmstat
  4da3e8:	eeb09a47 	fcpys	s18, s14
  4da3ec:	ca0003bf 	bgt	4db2f0 <_ZN4Boat12UpdatePhysicEf+0x1968>
  4da3f0:	ed859a15 	fsts	s18, [r5, #84]
  4da3f4:	ed85aa16 	fsts	s20, [r5, #88]
  4da3f8:	e28d008c 	add	r0, sp, #140	; 0x8c
  4da3fc:	e1a01004 	mov	r1, r4
  4da400:	e5943000 	ldr	r3, [r4]
  4da404:	e1a0e00f 	mov	lr, pc
  4da408:	e593f06c 	ldr	pc, [r3, #108]
  4da40c:	ed9d8a23 	flds	s16, [sp, #140]
  4da410:	eeb08ac8 	fabss	s16, s16
  4da414:	ed5f7a28 	flds	s15, [pc, #-160]
  4da418:	e5943000 	ldr	r3, [r4]
  4da41c:	e28d0080 	add	r0, sp, #128	; 0x80
  4da420:	e1a01004 	mov	r1, r4
  4da424:	ee388a67 	fsubs	s16, s16, s15
  4da428:	e1a0e00f 	mov	lr, pc
  4da42c:	e593f06c 	ldr	pc, [r3, #108]
  4da430:	eddd8a21 	flds	s17, [sp, #132]
  4da434:	eeb58ac0 	fcmpezs	s16
  4da438:	eef1fa10 	fmstat
  4da43c:	ca000204 	bgt	4dac54 <_ZN4Boat12UpdatePhysicEf+0x12cc>
  4da440:	eeb08ae8 	fabss	s16, s17
  4da444:	ed5f7a34 	flds	s15, [pc, #-208]
  4da448:	ee388a67 	fsubs	s16, s16, s15
  4da44c:	eeb58ac0 	fcmpezs	s16
  4da450:	eef1fa10 	fmstat
  4da454:	ca00029a 	bgt	4daec4 <_ZN4Boat12UpdatePhysicEf+0x153c>
  4da458:	e5d430fc 	ldrb	r3, [r4, #252]
  4da45c:	e3130001 	tst	r3, #1	; 0x1
  4da460:	1a00002a 	bne	4da510 <_ZN4Boat12UpdatePhysicEf+0xb88>
  4da464:	e59437d0 	ldr	r3, [r4, #2000]
  4da468:	e3530000 	cmp	r3, #0	; 0x0
  4da46c:	da0003fa 	ble	4db45c <_ZN4Boat12UpdatePhysicEf+0x1ad4>
  4da470:	e59437dc 	ldr	r3, [r4, #2012]
  4da474:	e5930000 	ldr	r0, [r3]
  4da478:	e3500000 	cmp	r0, #0	; 0x0
  4da47c:	0a0003f6 	beq	4db45c <_ZN4Boat12UpdatePhysicEf+0x1ad4>
  4da480:	eb02421f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4da484:	e3500000 	cmp	r0, #0	; 0x0
  4da488:	0a000228 	beq	4dad30 <_ZN4Boat12UpdatePhysicEf+0x13a8>
  4da48c:	e2841e51 	add	r1, r4, #1296	; 0x510
  4da490:	edd17a00 	flds	s15, [r1]
  4da494:	eef57a40 	fcmpzs	s15
  4da498:	eef1fa10 	fmstat
  4da49c:	0a0002c3 	beq	4dafb0 <_ZN4Boat12UpdatePhysicEf+0x1628>
  4da4a0:	eeb75a00 	fconsts	s10, #112
  4da4a4:	eef47a45 	fcmps	s15, s10
  4da4a8:	eef1fa10 	fmstat
  4da4ac:	1a0003ed 	bne	4db468 <_ZN4Boat12UpdatePhysicEf+0x1ae0>
  4da4b0:	ed947a26 	flds	s14, [r4, #152]
  4da4b4:	edd47a3d 	flds	s15, [r4, #244]
  4da4b8:	eec75a27 	fdivs	s11, s14, s15
  4da4bc:	ed946ac0 	flds	s12, [r4, #768]
  4da4c0:	ed5f7a52 	flds	s15, [pc, #-328]
  4da4c4:	e2841e49 	add	r1, r4, #1168	; 0x490
  4da4c8:	e2811004 	add	r1, r1, #4	; 0x4
  4da4cc:	edd16a00 	flds	s13, [r1]
  4da4d0:	e5d4350c 	ldrb	r3, [r4, #1292]
  4da4d4:	e2842e49 	add	r2, r4, #1168	; 0x490
  4da4d8:	e2822008 	add	r2, r2, #8	; 0x8
  4da4dc:	ed927a00 	flds	s14, [r2]
  4da4e0:	e3530000 	cmp	r3, #0	; 0x0
  4da4e4:	ee266a27 	fmuls	s12, s12, s15
  4da4e8:	eef77a00 	fconsts	s15, #112
  4da4ec:	ee256a06 	fmuls	s12, s10, s12
  4da4f0:	eeb05a67 	fcpys	s10, s15
  4da4f4:	ee055ae6 	fnmacs	s10, s11, s13
  4da4f8:	eeff5a00 	fconsts	s11, #240
  4da4fc:	0ef07a65 	fcpyseq	s15, s11
  4da500:	ee667a27 	fmuls	s15, s12, s15
  4da504:	ee677a85 	fmuls	s15, s15, s10
  4da508:	ee677ac7 	fnmuls	s15, s15, s14
  4da50c:	edc47a66 	fsts	s15, [r4, #408]
  4da510:	e59432dc 	ldr	r3, [r4, #732]
  4da514:	edd47a4e 	flds	s15, [r4, #312]
  4da518:	edd4aa51 	flds	s21, [r4, #324]
  4da51c:	ed94ba52 	flds	s22, [r4, #328]
  4da520:	e3530000 	cmp	r3, #0	; 0x0
  4da524:	edd4ba53 	flds	s23, [r4, #332]
  4da528:	ee7aaae7 	fsubs	s21, s21, s15
  4da52c:	ed947a4f 	flds	s14, [r4, #316]
  4da530:	edd47a50 	flds	s15, [r4, #320]
  4da534:	ee3bba47 	fsubs	s22, s22, s14
  4da538:	ee7bbae7 	fsubs	s23, s23, s15
  4da53c:	da00005c 	ble	4da6b4 <_ZN4Boat12UpdatePhysicEf+0xd2c>
  4da540:	ed5f7a71 	flds	s15, [pc, #-452]
  4da544:	ed1f8a6d 	flds	s16, [pc, #-436]
  4da548:	ee29aaa7 	fmuls	s20, s19, s15
  4da54c:	e3a07f9a 	mov	r7, #616	; 0x268
  4da550:	e3a06001 	mov	r6, #1	; 0x1
  4da554:	e3a05000 	mov	r5, #0	; 0x0
  4da558:	ed1fca76 	flds	s24, [pc, #-472]
  4da55c:	ed1fda76 	flds	s26, [pc, #-472]
  4da560:	ed5fda76 	flds	s27, [pc, #-472]
  4da564:	ed1fea76 	flds	s28, [pc, #-472]
  4da568:	eef0ca48 	fcpys	s25, s16
  4da56c:	ea000014 	b	4da5c4 <_ZN4Boat12UpdatePhysicEf+0xc3c>
  4da570:	ed949ac8 	flds	s18, [r4, #800]
  4da574:	ee777a89 	fadds	s15, s15, s18
  4da578:	e59432e0 	ldr	r3, [r4, #736]
  4da57c:	e0833005 	add	r3, r3, r5
  4da580:	eeb17a68 	fnegs	s14, s17
  4da584:	edc37a05 	fsts	s15, [r3, #20]
  4da588:	e59432e0 	ldr	r3, [r4, #736]
  4da58c:	e0833005 	add	r3, r3, r5
  4da590:	edc3ca0c 	fsts	s25, [r3, #48]
  4da594:	e59432e0 	ldr	r3, [r4, #736]
  4da598:	e0833005 	add	r3, r3, r5
  4da59c:	edd37a0c 	flds	s15, [r3, #48]
  4da5a0:	ee788a87 	fadds	s17, s17, s14
  4da5a4:	e2855050 	add	r5, r5, #80	; 0x50
  4da5a8:	e2866001 	add	r6, r6, #1	; 0x1
  4da5ac:	e2877f9a 	add	r7, r7, #616	; 0x268
  4da5b0:	ee777aa8 	fadds	s15, s15, s17
  4da5b4:	edc37a0c 	fsts	s15, [r3, #48]
  4da5b8:	e59432dc 	ldr	r3, [r4, #732]
  4da5bc:	e1530008 	cmp	r3, r8
  4da5c0:	da00003b 	ble	4da6b4 <_ZN4Boat12UpdatePhysicEf+0xd2c>
  4da5c4:	e594002c 	ldr	r0, [r4, #44]
  4da5c8:	e3500000 	cmp	r0, #0	; 0x0
  4da5cc:	01a08006 	moveq	r8, r6
  4da5d0:	0a00000a 	beq	4da600 <_ZN4Boat12UpdatePhysicEf+0xc78>
  4da5d4:	e5903094 	ldr	r3, [r0, #148]
  4da5d8:	e1a08006 	mov	r8, r6
  4da5dc:	e0833007 	add	r3, r3, r7
  4da5e0:	edd37a0b 	flds	s15, [r3, #44]
  4da5e4:	ee677acb 	fnmuls	s15, s15, s22
  4da5e8:	edd36a0a 	flds	s13, [r3, #40]
  4da5ec:	ed937a0c 	flds	s14, [r3, #48]
  4da5f0:	ee467aea 	fnmacs	s15, s13, s21
  4da5f4:	ee477a6b 	fnmacs	s15, s14, s23
  4da5f8:	ee677a8c 	fmuls	s15, s15, s24
  4da5fc:	ee278aa9 	fmuls	s16, s15, s19
  4da600:	e59412e0 	ldr	r1, [r4, #736]
  4da604:	ee7a8a08 	fadds	s17, s20, s16
  4da608:	e0811005 	add	r1, r1, r5
  4da60c:	ed919a05 	flds	s18, [r1, #20]
  4da610:	e281100c 	add	r1, r1, #12	; 0xc
  4da614:	ebfbf3ae 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4da618:	e5d43544 	ldrb	r3, [r4, #1348]
  4da61c:	e3530000 	cmp	r3, #0	; 0x0
  4da620:	ee070a90 	fmsr	s15, r0
  4da624:	1affffd1 	bne	4da570 <_ZN4Boat12UpdatePhysicEf+0xbe8>
  4da628:	eeb49ae7 	fcmpes	s18, s15
  4da62c:	eef1fa10 	fmstat
  4da630:	4a000004 	bmi	4da648 <_ZN4Boat12UpdatePhysicEf+0xcc0>
  4da634:	e59432e0 	ldr	r3, [r4, #736]
  4da638:	ed1f7aaa 	flds	s14, [pc, #-680]
  4da63c:	e0833005 	add	r3, r3, r5
  4da640:	edd37a0c 	flds	s15, [r3, #48]
  4da644:	eaffffd5 	b	4da5a0 <_ZN4Boat12UpdatePhysicEf+0xc18>
  4da648:	ee399a67 	fsubs	s18, s18, s15
  4da64c:	e59432e0 	ldr	r3, [r4, #736]
  4da650:	ed947ac8 	flds	s14, [r4, #800]
  4da654:	e0833005 	add	r3, r3, r5
  4da658:	edd37a0c 	flds	s15, [r3, #48]
  4da65c:	ee686ac9 	fnmuls	s13, s17, s18
  4da660:	eeb06ae7 	fabss	s12, s15
  4da664:	eeb56ac0 	fcmpezs	s12
  4da668:	ee867a87 	fdivs	s14, s13, s14
  4da66c:	eef1fa10 	fmstat
  4da670:	daffffca 	ble	4da5a0 <_ZN4Boat12UpdatePhysicEf+0xc18>
  4da674:	eef57ac0 	fcmpezs	s15
  4da678:	ee696a8d 	fmuls	s13, s19, s26
  4da67c:	eef1fa10 	fmstat
  4da680:	da000160 	ble	4dac08 <_ZN4Boat12UpdatePhysicEf+0x1280>
  4da684:	ee777ae6 	fsubs	s15, s15, s13
  4da688:	edc37a0c 	fsts	s15, [r3, #48]
  4da68c:	e59432e0 	ldr	r3, [r4, #736]
  4da690:	e0833005 	add	r3, r3, r5
  4da694:	edd37a0c 	flds	s15, [r3, #48]
  4da698:	eef47ace 	fcmpes	s15, s28
  4da69c:	eef1fa10 	fmstat
  4da6a0:	cd83ea0c 	fstsgt	s28, [r3, #48]
  4da6a4:	c59432e0 	ldrgt	r3, [r4, #736]
  4da6a8:	c0833005 	addgt	r3, r3, r5
  4da6ac:	cdd37a0c 	fldsgt	s15, [r3, #48]
  4da6b0:	eaffffba 	b	4da5a0 <_ZN4Boat12UpdatePhysicEf+0xc18>
  4da6b4:	e59422e0 	ldr	r2, [r4, #736]
  4da6b8:	ed927a0a 	flds	s14, [r2, #40]
  4da6bc:	eeb57ac0 	fcmpezs	s14
  4da6c0:	eef1fa10 	fmstat
  4da6c4:	53a00000 	movpl	r0, #0	; 0x0
  4da6c8:	43a00001 	movmi	r0, #1	; 0x1
  4da6cc:	5a0000ce 	bpl	4daa0c <_ZN4Boat12UpdatePhysicEf+0x1084>
  4da6d0:	edd27a46 	flds	s15, [r2, #280]
  4da6d4:	eef57ac0 	fcmpezs	s15
  4da6d8:	eef1fa10 	fmstat
  4da6dc:	5a0000ca 	bpl	4daa0c <_ZN4Boat12UpdatePhysicEf+0x1084>
  4da6e0:	e2821050 	add	r1, r2, #80	; 0x50
  4da6e4:	edd17a0a 	flds	s15, [r1, #40]
  4da6e8:	eef57ac0 	fcmpezs	s15
  4da6ec:	e1a0c001 	mov	ip, r1
  4da6f0:	eef1fa10 	fmstat
  4da6f4:	da0000c7 	ble	4daa18 <_ZN4Boat12UpdatePhysicEf+0x1090>
  4da6f8:	edd26a32 	flds	s13, [r2, #200]
  4da6fc:	eef56ac0 	fcmpezs	s13
  4da700:	eef1fa10 	fmstat
  4da704:	da0000c3 	ble	4daa18 <_ZN4Boat12UpdatePhysicEf+0x1090>
  4da708:	e3530000 	cmp	r3, #0	; 0x0
  4da70c:	da0003c4 	ble	4db624 <_ZN4Boat12UpdatePhysicEf+0x1c9c>
  4da710:	e3a03000 	mov	r3, #0	; 0x0
  4da714:	ed5f7ae1 	flds	s15, [pc, #-900]
  4da718:	e1a01003 	mov	r1, r3
  4da71c:	ea000000 	b	4da724 <_ZN4Boat12UpdatePhysicEf+0xd9c>
  4da720:	e59422e0 	ldr	r2, [r4, #736]
  4da724:	e0822003 	add	r2, r2, r3
  4da728:	edc27a0c 	fsts	s15, [r2, #48]
  4da72c:	e59422dc 	ldr	r2, [r4, #732]
  4da730:	e2811001 	add	r1, r1, #1	; 0x1
  4da734:	e2833050 	add	r3, r3, #80	; 0x50
  4da738:	e1520001 	cmp	r2, r1
  4da73c:	cafffff7 	bgt	4da720 <_ZN4Boat12UpdatePhysicEf+0xd98>
  4da740:	e59422e0 	ldr	r2, [r4, #736]
  4da744:	edd27a0a 	flds	s15, [r2, #40]
  4da748:	eef57ac0 	fcmpezs	s15
  4da74c:	e282c050 	add	ip, r2, #80	; 0x50
  4da750:	eddc7a0a 	flds	s15, [ip, #40]
  4da754:	eef1fa10 	fmstat
  4da758:	53a00000 	movpl	r0, #0	; 0x0
  4da75c:	43a00001 	movmi	r0, #1	; 0x1
  4da760:	e3500000 	cmp	r0, #0	; 0x0
  4da764:	0a00000a 	beq	4da794 <_ZN4Boat12UpdatePhysicEf+0xe0c>
  4da768:	ed927a32 	flds	s14, [r2, #200]
  4da76c:	eeb57ac0 	fcmpezs	s14
  4da770:	ed1f7af8 	flds	s14, [pc, #-992]
  4da774:	eef1fa10 	fmstat
  4da778:	5a000004 	bpl	4da790 <_ZN4Boat12UpdatePhysicEf+0xe08>
  4da77c:	e28230f0 	add	r3, r2, #240	; 0xf0
  4da780:	edd36a0a 	flds	s13, [r3, #40]
  4da784:	eef56ac0 	fcmpezs	s13
  4da788:	eef1fa10 	fmstat
  4da78c:	ca000200 	bgt	4daf94 <_ZN4Boat12UpdatePhysicEf+0x160c>
  4da790:	edd27a1e 	flds	s15, [r2, #120]
  4da794:	eef57ac0 	fcmpezs	s15
  4da798:	eddf7ac3 	flds	s15, [pc, #780]
  4da79c:	eef1fa10 	fmstat
  4da7a0:	5a000008 	bpl	4da7c8 <_ZN4Boat12UpdatePhysicEf+0xe40>
  4da7a4:	ed927a46 	flds	s14, [r2, #280]
  4da7a8:	eeb47ae7 	fcmpes	s14, s15
  4da7ac:	eef1fa10 	fmstat
  4da7b0:	5a000004 	bpl	4da7c8 <_ZN4Boat12UpdatePhysicEf+0xe40>
  4da7b4:	e28230a0 	add	r3, r2, #160	; 0xa0
  4da7b8:	ed937a0a 	flds	s14, [r3, #40]
  4da7bc:	eeb47ae7 	fcmpes	s14, s15
  4da7c0:	eef1fa10 	fmstat
  4da7c4:	ca0001ec 	bgt	4daf7c <_ZN4Boat12UpdatePhysicEf+0x15f4>
  4da7c8:	e28d5014 	add	r5, sp, #20	; 0x14
  4da7cc:	e1a01004 	mov	r1, r4
  4da7d0:	e1a00005 	mov	r0, r5
  4da7d4:	e5943000 	ldr	r3, [r4]
  4da7d8:	e594602c 	ldr	r6, [r4, #44]
  4da7dc:	e1a0e00f 	mov	lr, pc
  4da7e0:	e593f06c 	ldr	pc, [r3, #108]
  4da7e4:	e5943000 	ldr	r3, [r4]
  4da7e8:	e1a00004 	mov	r0, r4
  4da7ec:	e1a0e00f 	mov	lr, pc
  4da7f0:	e593f0bc 	ldr	pc, [r3, #188]
  4da7f4:	e1a01005 	mov	r1, r5
  4da7f8:	eddf8aab 	flds	s17, [pc, #684]
  4da7fc:	edd07a02 	flds	s15, [r0, #8]
  4da800:	e1a03000 	mov	r3, r0
  4da804:	ed937a05 	flds	s14, [r3, #20]
  4da808:	ee777a67 	fsubs	s15, s14, s15
  4da80c:	e3a03000 	mov	r3, #0	; 0x0
  4da810:	e1a00006 	mov	r0, r6
  4da814:	edcd8a00 	fsts	s17, [sp]
  4da818:	ee172a90 	fmrs	r2, s15
  4da81c:	ebfbf1ff 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4da820:	e59432dc 	ldr	r3, [r4, #732]
  4da824:	e3530000 	cmp	r3, #0	; 0x0
  4da828:	e584019c 	str	r0, [r4, #412]
  4da82c:	da00009f 	ble	4daab0 <_ZN4Boat12UpdatePhysicEf+0x1128>
  4da830:	e3a06001 	mov	r6, #1	; 0x1
  4da834:	e3a08000 	mov	r8, #0	; 0x0
  4da838:	ed9f9a99 	flds	s18, [pc, #612]
  4da83c:	e3a07f9a 	mov	r7, #616	; 0x268
  4da840:	eeb0aa68 	fcpys	s20, s17
  4da844:	e1a0a008 	mov	sl, r8
  4da848:	e1a09006 	mov	r9, r6
  4da84c:	eef0ba68 	fcpys	s23, s17
  4da850:	eeb0ba49 	fcpys	s22, s18
  4da854:	eef7aa00 	fconsts	s21, #112
  4da858:	ea000051 	b	4da9a4 <_ZN4Boat12UpdatePhysicEf+0x101c>
  4da85c:	e285100c 	add	r1, r5, #12	; 0xc
  4da860:	e5943000 	ldr	r3, [r4]
  4da864:	e1a00004 	mov	r0, r4
  4da868:	e58d1008 	str	r1, [sp, #8]
  4da86c:	e1a0e00f 	mov	lr, pc
  4da870:	e593f0bc 	ldr	pc, [r3, #188]
  4da874:	e59d1008 	ldr	r1, [sp, #8]
  4da878:	edd07a02 	flds	s15, [r0, #8]
  4da87c:	e1a03000 	mov	r3, r0
  4da880:	ed937a05 	flds	s14, [r3, #20]
  4da884:	ee777a67 	fsubs	s15, s14, s15
  4da888:	e1a0000b 	mov	r0, fp
  4da88c:	e1a03006 	mov	r3, r6
  4da890:	edcdba00 	fsts	s23, [sp]
  4da894:	ee172a90 	fmrs	r2, s15
  4da898:	ebfbf1e0 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4da89c:	ee070a90 	fmsr	s15, r0
  4da8a0:	ed958a05 	flds	s16, [r5, #20]
  4da8a4:	ee776ac8 	fsubs	s13, s15, s16
  4da8a8:	edc57a09 	fsts	s15, [r5, #36]
  4da8ac:	e594302c 	ldr	r3, [r4, #44]
  4da8b0:	e2842e47 	add	r2, r4, #1136	; 0x470
  4da8b4:	e2822008 	add	r2, r2, #8	; 0x8
  4da8b8:	e5933094 	ldr	r3, [r3, #148]
  4da8bc:	e0833007 	add	r3, r3, r7
  4da8c0:	ed937a0c 	flds	s14, [r3, #48]
  4da8c4:	ee267a87 	fmuls	s14, s13, s14
  4da8c8:	ed857a0a 	fsts	s14, [r5, #40]
  4da8cc:	edd26a00 	flds	s13, [r2]
  4da8d0:	ee399a26 	fadds	s18, s18, s13
  4da8d4:	eeb47ac9 	fcmpes	s14, s18
  4da8d8:	eef1fa10 	fmstat
  4da8dc:	ca000003 	bgt	4da8f0 <_ZN4Boat12UpdatePhysicEf+0xf68>
  4da8e0:	eeb19a4a 	fnegs	s18, s20
  4da8e4:	eeb47ac9 	fcmpes	s14, s18
  4da8e8:	eef1fa10 	fmstat
  4da8ec:	5eb09a47 	fcpyspl	s18, s14
  4da8f0:	ed957a0c 	flds	s14, [r5, #48]
  4da8f4:	ee098a87 	fmacs	s16, s19, s14
  4da8f8:	ed859a0a 	fsts	s18, [r5, #40]
  4da8fc:	e5c5a034 	strb	sl, [r5, #52]
  4da900:	eef47ac8 	fcmpes	s15, s16
  4da904:	ed858a05 	fsts	s16, [r5, #20]
  4da908:	eef1fa10 	fmstat
  4da90c:	da000050 	ble	4daa54 <_ZN4Boat12UpdatePhysicEf+0x10cc>
  4da910:	edc57a05 	fsts	s15, [r5, #20]
  4da914:	e594302c 	ldr	r3, [r4, #44]
  4da918:	e3530000 	cmp	r3, #0	; 0x0
  4da91c:	0a00000b 	beq	4da950 <_ZN4Boat12UpdatePhysicEf+0xfc8>
  4da920:	e5933094 	ldr	r3, [r3, #148]
  4da924:	ed947a52 	flds	s14, [r4, #328]
  4da928:	edd45a51 	flds	s11, [r4, #324]
  4da92c:	edd46a53 	flds	s13, [r4, #332]
  4da930:	e0833007 	add	r3, r3, r7
  4da934:	ed936a0b 	flds	s12, [r3, #44]
  4da938:	ee267a47 	fnmuls	s14, s12, s14
  4da93c:	ed935a0a 	flds	s10, [r3, #40]
  4da940:	ed936a0c 	flds	s12, [r3, #48]
  4da944:	ee057a65 	fnmacs	s14, s10, s11
  4da948:	ee067a66 	fnmacs	s14, s12, s13
  4da94c:	ee678a0b 	fmuls	s17, s14, s22
  4da950:	eeb07a67 	fcpys	s14, s15
  4da954:	edc58a0c 	fsts	s17, [r5, #48]
  4da958:	ee377a2a 	fadds	s14, s14, s21
  4da95c:	eeb47ae7 	fcmpes	s14, s15
  4da960:	edd57a0a 	flds	s15, [r5, #40]
  4da964:	edc57a0b 	fsts	s15, [r5, #44]
  4da968:	eef1fa10 	fmstat
  4da96c:	a5c59034 	strbge	r9, [r5, #52]
  4da970:	e59432dc 	ldr	r3, [r4, #732]
  4da974:	e1530006 	cmp	r3, r6
  4da978:	da00004c 	ble	4daab0 <_ZN4Boat12UpdatePhysicEf+0x1128>
  4da97c:	e3560001 	cmp	r6, #1	; 0x1
  4da980:	e2888050 	add	r8, r8, #80	; 0x50
  4da984:	e2866001 	add	r6, r6, #1	; 0x1
  4da988:	e2877f9a 	add	r7, r7, #616	; 0x268
  4da98c:	82841e47 	addhi	r1, r4, #1136	; 0x470
  4da990:	9d9faa45 	fldsls	s20, [pc, #276]
  4da994:	8281100c 	addhi	r1, r1, #12	; 0xc
  4da998:	9d9f9a41 	fldsls	s18, [pc, #260]
  4da99c:	8d91aa00 	fldshi	s20, [r1]
  4da9a0:	8d9f9a41 	fldshi	s18, [pc, #260]
  4da9a4:	e59452e0 	ldr	r5, [r4, #736]
  4da9a8:	e0855008 	add	r5, r5, r8
  4da9ac:	e5d53034 	ldrb	r3, [r5, #52]
  4da9b0:	e3530000 	cmp	r3, #0	; 0x0
  4da9b4:	0a000038 	beq	4daa9c <_ZN4Boat12UpdatePhysicEf+0x1114>
  4da9b8:	e594b02c 	ldr	fp, [r4, #44]
  4da9bc:	e59b3094 	ldr	r3, [fp, #148]
  4da9c0:	e7933007 	ldr	r3, [r3, r7]
  4da9c4:	e3730001 	cmn	r3, #1	; 0x1
  4da9c8:	1affffa3 	bne	4da85c <_ZN4Boat12UpdatePhysicEf+0xed4>
  4da9cc:	e5943000 	ldr	r3, [r4]
  4da9d0:	e1a00004 	mov	r0, r4
  4da9d4:	e1a0e00f 	mov	lr, pc
  4da9d8:	e593f0bc 	ldr	pc, [r3, #188]
  4da9dc:	e3a01000 	mov	r1, #0	; 0x0
  4da9e0:	e1a03000 	mov	r3, r0
  4da9e4:	edd37a02 	flds	s15, [r3, #8]
  4da9e8:	ed937a05 	flds	s14, [r3, #20]
  4da9ec:	ee777a67 	fsubs	s15, s14, s15
  4da9f0:	e1a0000b 	mov	r0, fp
  4da9f4:	e285300c 	add	r3, r5, #12	; 0xc
  4da9f8:	e58d6000 	str	r6, [sp]
  4da9fc:	ee172a90 	fmrs	r2, s15
  4daa00:	ebfbf284 	bl	3d7418 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  4daa04:	ee070a90 	fmsr	s15, r0
  4daa08:	eaffffa4 	b	4da8a0 <_ZN4Boat12UpdatePhysicEf+0xf18>
  4daa0c:	e2821050 	add	r1, r2, #80	; 0x50
  4daa10:	edd17a0a 	flds	s15, [r1, #40]
  4daa14:	e1a0c001 	mov	ip, r1
  4daa18:	eef57ac0 	fcmpezs	s15
  4daa1c:	eef1fa10 	fmstat
  4daa20:	5affff4e 	bpl	4da760 <_ZN4Boat12UpdatePhysicEf+0xdd8>
  4daa24:	edd26a32 	flds	s13, [r2, #200]
  4daa28:	eef56ac0 	fcmpezs	s13
  4daa2c:	eef1fa10 	fmstat
  4daa30:	5affff4a 	bpl	4da760 <_ZN4Boat12UpdatePhysicEf+0xdd8>
  4daa34:	eeb57ac0 	fcmpezs	s14
  4daa38:	eef1fa10 	fmstat
  4daa3c:	daffff47 	ble	4da760 <_ZN4Boat12UpdatePhysicEf+0xdd8>
  4daa40:	ed927a46 	flds	s14, [r2, #280]
  4daa44:	eeb57ac0 	fcmpezs	s14
  4daa48:	eef1fa10 	fmstat
  4daa4c:	caffff2d 	bgt	4da708 <_ZN4Boat12UpdatePhysicEf+0xd80>
  4daa50:	eaffff42 	b	4da760 <_ZN4Boat12UpdatePhysicEf+0xdd8>
  4daa54:	e5943000 	ldr	r3, [r4]
  4daa58:	e1a00004 	mov	r0, r4
  4daa5c:	e1a0e00f 	mov	lr, pc
  4daa60:	e593f0bc 	ldr	pc, [r3, #188]
  4daa64:	e594302c 	ldr	r3, [r4, #44]
  4daa68:	e5933094 	ldr	r3, [r3, #148]
  4daa6c:	e0833007 	add	r3, r3, r7
  4daa70:	ed939a95 	flds	s18, [r3, #596]
  4daa74:	edd07a02 	flds	s15, [r0, #8]
  4daa78:	ed907a05 	flds	s14, [r0, #20]
  4daa7c:	ee777a67 	fsubs	s15, s14, s15
  4daa80:	ee388a27 	fadds	s16, s16, s15
  4daa84:	eeb48ac9 	fcmpes	s16, s18
  4daa88:	eef1fa10 	fmstat
  4daa8c:	ca000052 	bgt	4dabdc <_ZN4Boat12UpdatePhysicEf+0x1254>
  4daa90:	edd57a05 	flds	s15, [r5, #20]
  4daa94:	ed957a09 	flds	s14, [r5, #36]
  4daa98:	eaffffae 	b	4da958 <_ZN4Boat12UpdatePhysicEf+0xfd0>
  4daa9c:	e594b02c 	ldr	fp, [r4, #44]
  4daaa0:	eaffffc9 	b	4da9cc <_ZN4Boat12UpdatePhysicEf+0x1044>
  4daaa4:	42c80000 	.word	0x42c80000
  4daaa8:	00003748 	.word	0x00003748
  4daaac:	00000000 	.word	0x00000000
  4daab0:	e1a00004 	mov	r0, r4
  4daab4:	eb0539ad 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4daab8:	e3500000 	cmp	r0, #0	; 0x0
  4daabc:	1a000092 	bne	4dad0c <_ZN4Boat12UpdatePhysicEf+0x1384>
  4daac0:	e5d435c9 	ldrb	r3, [r4, #1481]
  4daac4:	e3530000 	cmp	r3, #0	; 0x0
  4daac8:	0a00000c 	beq	4dab00 <_ZN4Boat12UpdatePhysicEf+0x1178>
  4daacc:	e59437d0 	ldr	r3, [r4, #2000]
  4daad0:	e3a02000 	mov	r2, #0	; 0x0
  4daad4:	e5c425c9 	strb	r2, [r4, #1481]
  4daad8:	e1530002 	cmp	r3, r2
  4daadc:	da000007 	ble	4dab00 <_ZN4Boat12UpdatePhysicEf+0x1178>
  4daae0:	e51f3040 	ldr	r3, [pc, #-64]	; 4daaa8 <_ZN4Boat12UpdatePhysicEf+0x1120>
  4daae4:	e59d100c 	ldr	r1, [sp, #12]
  4daae8:	e59427dc 	ldr	r2, [r4, #2012]
  4daaec:	e7913003 	ldr	r3, [r1, r3]
  4daaf0:	e5920000 	ldr	r0, [r2]
  4daaf4:	e5933000 	ldr	r3, [r3]
  4daaf8:	e1500003 	cmp	r0, r3
  4daafc:	0a000247 	beq	4db420 <_ZN4Boat12UpdatePhysicEf+0x1a98>
  4dab00:	e1a00004 	mov	r0, r4
  4dab04:	eb054def 	bl	62e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>
  4dab08:	e3500000 	cmp	r0, #0	; 0x0
  4dab0c:	1a00000e 	bne	4dab4c <_ZN4Boat12UpdatePhysicEf+0x11c4>
  4dab10:	e59412dc 	ldr	r1, [r4, #732]
  4dab14:	e3510000 	cmp	r1, #0	; 0x0
  4dab18:	da00000b 	ble	4dab4c <_ZN4Boat12UpdatePhysicEf+0x11c4>
  4dab1c:	e3a0c001 	mov	ip, #1	; 0x1
  4dab20:	e1a03000 	mov	r3, r0
  4dab24:	e59422e0 	ldr	r2, [r4, #736]
  4dab28:	e2833001 	add	r3, r3, #1	; 0x1
  4dab2c:	e0822000 	add	r2, r2, r0
  4dab30:	e2800050 	add	r0, r0, #80	; 0x50
  4dab34:	e5922044 	ldr	r2, [r2, #68]
  4dab38:	e3520000 	cmp	r2, #0	; 0x0
  4dab3c:	15c2c044 	strbne	ip, [r2, #68]
  4dab40:	159412dc 	ldrne	r1, [r4, #732]
  4dab44:	e1530001 	cmp	r3, r1
  4dab48:	bafffff5 	blt	4dab24 <_ZN4Boat12UpdatePhysicEf+0x119c>
  4dab4c:	e1a00004 	mov	r0, r4
  4dab50:	ee191a90 	fmrs	r1, s19
  4dab54:	eb05067b 	bl	61c548 <_ZN7Vehicle12HandleLightsEf>
  4dab58:	e2842e52 	add	r2, r4, #1312	; 0x520
  4dab5c:	e2822004 	add	r2, r2, #4	; 0x4
  4dab60:	edd27a00 	flds	s15, [r2]
  4dab64:	eef57a40 	fcmpzs	s15
  4dab68:	eef1fa10 	fmstat
  4dab6c:	1a000015 	bne	4dabc8 <_ZN4Boat12UpdatePhysicEf+0x1240>
  4dab70:	e2843e52 	add	r3, r4, #1312	; 0x520
  4dab74:	e283300c 	add	r3, r3, #12	; 0xc
  4dab78:	edd37a00 	flds	s15, [r3]
  4dab7c:	eef57a40 	fcmpzs	s15
  4dab80:	eef1fa10 	fmstat
  4dab84:	1a00000f 	bne	4dabc8 <_ZN4Boat12UpdatePhysicEf+0x1240>
  4dab88:	e2841e51 	add	r1, r4, #1296	; 0x510
  4dab8c:	edd17a00 	flds	s15, [r1]
  4dab90:	eef57a40 	fcmpzs	s15
  4dab94:	eef1fa10 	fmstat
  4dab98:	1a00000a 	bne	4dabc8 <_ZN4Boat12UpdatePhysicEf+0x1240>
  4dab9c:	e5945184 	ldr	r5, [r4, #388]
  4daba0:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  4daba4:	e1a00004 	mov	r0, r4
  4daba8:	e3a02000 	mov	r2, #0	; 0x0
  4dabac:	e3433e4c 	movt	r3, #15948	; 0x3e4c
  4dabb0:	e595105c 	ldr	r1, [r5, #92]
  4dabb4:	edcd9a00 	fsts	s19, [sp]
  4dabb8:	eb053f0c 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4dabbc:	e1a01000 	mov	r1, r0
  4dabc0:	e1a00005 	mov	r0, r5
  4dabc4:	ebff22ce 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4dabc8:	e3a03000 	mov	r3, #0	; 0x0
  4dabcc:	e5c43544 	strb	r3, [r4, #1348]
  4dabd0:	e28ddf47 	add	sp, sp, #284	; 0x11c
  4dabd4:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  4dabd8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4dabdc:	e5943000 	ldr	r3, [r4]
  4dabe0:	e1a00004 	mov	r0, r4
  4dabe4:	e1a0e00f 	mov	lr, pc
  4dabe8:	e593f0bc 	ldr	pc, [r3, #188]
  4dabec:	ed907a05 	flds	s14, [r0, #20]
  4dabf0:	edd07a02 	flds	s15, [r0, #8]
  4dabf4:	ee777a67 	fsubs	s15, s14, s15
  4dabf8:	ed957a09 	flds	s14, [r5, #36]
  4dabfc:	ee797a67 	fsubs	s15, s18, s15
  4dac00:	edc57a05 	fsts	s15, [r5, #20]
  4dac04:	eaffff53 	b	4da958 <_ZN4Boat12UpdatePhysicEf+0xfd0>
  4dac08:	ee777aa6 	fadds	s15, s15, s13
  4dac0c:	edc37a0c 	fsts	s15, [r3, #48]
  4dac10:	e59432e0 	ldr	r3, [r4, #736]
  4dac14:	e0833005 	add	r3, r3, r5
  4dac18:	edd37a0c 	flds	s15, [r3, #48]
  4dac1c:	eef47aed 	fcmpes	s15, s27
  4dac20:	eef1fa10 	fmstat
  4dac24:	4dc3da0c 	fstsmi	s27, [r3, #48]
  4dac28:	459432e0 	ldrmi	r3, [r4, #736]
  4dac2c:	40833005 	addmi	r3, r3, r5
  4dac30:	4dd37a0c 	fldsmi	s15, [r3, #48]
  4dac34:	eafffe59 	b	4da5a0 <_ZN4Boat12UpdatePhysicEf+0xc18>
  4dac38:	ed5f7a65 	flds	s15, [pc, #-404]
  4dac3c:	ee171a90 	fmrs	r1, s15
  4dac40:	e5841514 	str	r1, [r4, #1300]
  4dac44:	e5841524 	str	r1, [r4, #1316]
  4dac48:	e5841510 	str	r1, [r4, #1296]
  4dac4c:	e584152c 	str	r1, [r4, #1324]
  4dac50:	eafffc00 	b	4d9c58 <_ZN4Boat12UpdatePhysicEf+0x2d0>
  4dac54:	e5943000 	ldr	r3, [r4]
  4dac58:	e28d0074 	add	r0, sp, #116	; 0x74
  4dac5c:	e1a01004 	mov	r1, r4
  4dac60:	e1a0e00f 	mov	lr, pc
  4dac64:	e593f06c 	ldr	pc, [r3, #108]
  4dac68:	ed9d6a1d 	flds	s12, [sp, #116]
  4dac6c:	eeb06ac6 	fabss	s12, s12
  4dac70:	ed9f7bd0 	vldr	d7, [pc, #832]	; 4dafb8 <_ZN4Boat12UpdatePhysicEf+0x1630>
  4dac74:	eeb76ac6 	fcvtds	d6, s12
  4dac78:	ee367b47 	fsubd	d7, d6, d7
  4dac7c:	eeb57bc0 	fcmpezd	d7
  4dac80:	eef1fa10 	fmstat
  4dac84:	5afffded 	bpl	4da440 <_ZN4Boat12UpdatePhysicEf+0xab8>
  4dac88:	e1a01004 	mov	r1, r4
  4dac8c:	e28d0068 	add	r0, sp, #104	; 0x68
  4dac90:	e5943000 	ldr	r3, [r4]
  4dac94:	e1a0e00f 	mov	lr, pc
  4dac98:	e593f06c 	ldr	pc, [r3, #108]
  4dac9c:	eddd7a1b 	flds	s15, [sp, #108]
  4daca0:	eef17a67 	fnegs	s15, s15
  4daca4:	ed9d7a1c 	flds	s14, [sp, #112]
  4daca8:	e28d0044 	add	r0, sp, #68	; 0x44
  4dacac:	eeb17a47 	fnegs	s14, s14
  4dacb0:	edcd7a12 	fsts	s15, [sp, #72]
  4dacb4:	eddd7a1a 	flds	s15, [sp, #104]
  4dacb8:	eef17a67 	fnegs	s15, s15
  4dacbc:	ed8d7a13 	fsts	s14, [sp, #76]
  4dacc0:	edcd7a11 	fsts	s15, [sp, #68]
  4dacc4:	ebfc66c3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4dacc8:	eddd6a11 	flds	s13, [sp, #68]
  4daccc:	ed9d6a12 	flds	s12, [sp, #72]
  4dacd0:	ee685a26 	fmuls	s11, s16, s13
  4dacd4:	eddf7ab9 	flds	s15, [pc, #740]
  4dacd8:	e5940184 	ldr	r0, [r4, #388]
  4dacdc:	ed907a16 	flds	s14, [r0, #88]
  4dace0:	edd06a15 	flds	s13, [r0, #84]
  4dace4:	e28d10d0 	add	r1, sp, #208	; 0xd0
  4dace8:	ee286a06 	fmuls	s12, s16, s12
  4dacec:	ee866a27 	fdivs	s12, s12, s15
  4dacf0:	eec57aa7 	fdivs	s15, s11, s15
  4dacf4:	ee367a07 	fadds	s14, s12, s14
  4dacf8:	ee777aa6 	fadds	s15, s15, s13
  4dacfc:	ed8d7a35 	fsts	s14, [sp, #212]
  4dad00:	edcd7a34 	fsts	s15, [sp, #208]
  4dad04:	ebfd109c 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4dad08:	eafffdd2 	b	4da458 <_ZN4Boat12UpdatePhysicEf+0xad0>
  4dad0c:	e1a00004 	mov	r0, r4
  4dad10:	eb053957 	bl	629274 <_ZNK7Vehicle9isInWaterEv>
  4dad14:	e3500000 	cmp	r0, #0	; 0x0
  4dad18:	03a03001 	moveq	r3, #1	; 0x1
  4dad1c:	05c435c9 	strbeq	r3, [r4, #1481]
  4dad20:	0affff76 	beq	4dab00 <_ZN4Boat12UpdatePhysicEf+0x1178>
  4dad24:	eaffff65 	b	4daac0 <_ZN4Boat12UpdatePhysicEf+0x1138>
  4dad28:	eeb04a47 	fcpys	s8, s14
  4dad2c:	eafffc4a 	b	4d9e5c <_ZN4Boat12UpdatePhysicEf+0x4d4>
  4dad30:	e59437d0 	ldr	r3, [r4, #2000]
  4dad34:	e3530000 	cmp	r3, #0	; 0x0
  4dad38:	c59427dc 	ldrgt	r2, [r4, #2012]
  4dad3c:	c5920000 	ldrgt	r0, [r2]
  4dad40:	e59026d0 	ldr	r2, [r0, #1744]
  4dad44:	e3520002 	cmp	r2, #2	; 0x2
  4dad48:	1afffdcf 	bne	4da48c <_ZN4Boat12UpdatePhysicEf+0xb04>
  4dad4c:	e3530000 	cmp	r3, #0	; 0x0
  4dad50:	da0001c1 	ble	4db45c <_ZN4Boat12UpdatePhysicEf+0x1ad4>
  4dad54:	e59437dc 	ldr	r3, [r4, #2012]
  4dad58:	e5935000 	ldr	r5, [r3]
  4dad5c:	e3550000 	cmp	r5, #0	; 0x0
  4dad60:	0a0001bd 	beq	4db45c <_ZN4Boat12UpdatePhysicEf+0x1ad4>
  4dad64:	e5943000 	ldr	r3, [r4]
  4dad68:	e1a01004 	mov	r1, r4
  4dad6c:	e28d0038 	add	r0, sp, #56	; 0x38
  4dad70:	e28d602c 	add	r6, sp, #44	; 0x2c
  4dad74:	e1a0e00f 	mov	lr, pc
  4dad78:	e593f06c 	ldr	pc, [r3, #108]
  4dad7c:	e2851e85 	add	r1, r5, #2128	; 0x850
  4dad80:	e281100c 	add	r1, r1, #12	; 0xc
  4dad84:	eddd6a0e 	flds	s13, [sp, #56]
  4dad88:	ed917a00 	flds	s14, [r1]
  4dad8c:	e2855e86 	add	r5, r5, #2144	; 0x860
  4dad90:	ed8d7a11 	fsts	s14, [sp, #68]
  4dad94:	ee377a66 	fsubs	s14, s14, s13
  4dad98:	edd57a00 	flds	s15, [r5]
  4dad9c:	eddd6a0f 	flds	s13, [sp, #60]
  4dada0:	e28d0044 	add	r0, sp, #68	; 0x44
  4dada4:	ed9f8a8b 	flds	s16, [pc, #556]
  4dada8:	ed8d8a13 	fsts	s16, [sp, #76]
  4dadac:	ee777ae6 	fsubs	s15, s15, s13
  4dadb0:	ed8d7a11 	fsts	s14, [sp, #68]
  4dadb4:	edcd7a12 	fsts	s15, [sp, #72]
  4dadb8:	ebfc6686 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4dadbc:	e1a01004 	mov	r1, r4
  4dadc0:	e5943000 	ldr	r3, [r4]
  4dadc4:	e1a00006 	mov	r0, r6
  4dadc8:	e1a0e00f 	mov	lr, pc
  4dadcc:	e593f078 	ldr	pc, [r3, #120]
  4dadd0:	e1a00006 	mov	r0, r6
  4dadd4:	ed8d8a0d 	fsts	s16, [sp, #52]
  4dadd8:	ebfc667e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4daddc:	e5943000 	ldr	r3, [r4]
  4dade0:	e28d0020 	add	r0, sp, #32	; 0x20
  4dade4:	e1a01004 	mov	r1, r4
  4dade8:	e1a0e00f 	mov	lr, pc
  4dadec:	e593f074 	ldr	pc, [r3, #116]
  4dadf0:	eddd7a12 	flds	s15, [sp, #72]
  4dadf4:	ed9d7a09 	flds	s14, [sp, #36]
  4dadf8:	ee277a27 	fmuls	s14, s14, s15
  4dadfc:	ed9d5a0c 	flds	s10, [sp, #48]
  4dae00:	ed9d6a11 	flds	s12, [sp, #68]
  4dae04:	eddd6a13 	flds	s13, [sp, #76]
  4dae08:	ed8d8a0a 	fsts	s16, [sp, #40]
  4dae0c:	ee657a27 	fmuls	s15, s10, s15
  4dae10:	ed9d5a08 	flds	s10, [sp, #32]
  4dae14:	ee057a06 	fmacs	s14, s10, s12
  4dae18:	ed9d5a0b 	flds	s10, [sp, #44]
  4dae1c:	ee457a06 	fmacs	s15, s10, s12
  4dae20:	ed9d6a0d 	flds	s12, [sp, #52]
  4dae24:	ee067a88 	fmacs	s14, s13, s16
  4dae28:	ee467a26 	fmacs	s15, s12, s13
  4dae2c:	eef75a00 	fconsts	s11, #112
  4dae30:	eeb47ac8 	fcmpes	s14, s16
  4dae34:	eef1fa10 	fmstat
  4dae38:	eef47ae5 	fcmpes	s15, s11
  4dae3c:	d3a03000 	movle	r3, #0	; 0x0
  4dae40:	c3a03001 	movgt	r3, #1	; 0x1
  4dae44:	e5c4350c 	strb	r3, [r4, #1292]
  4dae48:	eef1fa10 	fmstat
  4dae4c:	cef07a65 	fcpysgt	s15, s11
  4dae50:	ca000003 	bgt	4dae64 <_ZN4Boat12UpdatePhysicEf+0x14dc>
  4dae54:	eebf7a00 	fconsts	s14, #240
  4dae58:	eef47a47 	fcmps	s15, s14
  4dae5c:	eef1fa10 	fmstat
  4dae60:	4ef07a47 	fcpysmi	s15, s14
  4dae64:	eeb75ae7 	fcvtds	d5, s15
  4dae68:	ec510b15 	vmov	r0, r1, d5
  4dae6c:	ebfa5838 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4dae70:	edd46ac0 	flds	s13, [r4, #768]
  4dae74:	eddf7a52 	flds	s15, [pc, #328]
  4dae78:	ee667aa7 	fmuls	s15, s13, s15
  4dae7c:	ec410b15 	vmov	d5, r0, r1
  4dae80:	eeb77bc5 	fcvtsd	s14, d5
  4dae84:	eeb47ae7 	fcmpes	s14, s15
  4dae88:	eef1fa10 	fmstat
  4dae8c:	ca000004 	bgt	4daea4 <_ZN4Boat12UpdatePhysicEf+0x151c>
  4dae90:	eddf7a4c 	flds	s15, [pc, #304]
  4dae94:	ee667aa7 	fmuls	s15, s13, s15
  4dae98:	eeb47ae7 	fcmpes	s14, s15
  4dae9c:	eef1fa10 	fmstat
  4daea0:	5ef07a47 	fcpyspl	s15, s14
  4daea4:	eebf7a00 	fconsts	s14, #240
  4daea8:	e5d4350c 	ldrb	r3, [r4, #1292]
  4daeac:	e3530000 	cmp	r3, #0	; 0x0
  4daeb0:	eef76a00 	fconsts	s13, #112
  4daeb4:	1eb07a66 	fcpysne	s14, s13
  4daeb8:	ee677a67 	fnmuls	s15, s14, s15
  4daebc:	edc47a66 	fsts	s15, [r4, #408]
  4daec0:	eafffd92 	b	4da510 <_ZN4Boat12UpdatePhysicEf+0xb88>
  4daec4:	e5943000 	ldr	r3, [r4]
  4daec8:	e28d005c 	add	r0, sp, #92	; 0x5c
  4daecc:	e1a01004 	mov	r1, r4
  4daed0:	e1a0e00f 	mov	lr, pc
  4daed4:	e593f06c 	ldr	pc, [r3, #108]
  4daed8:	ed9d6a18 	flds	s12, [sp, #96]
  4daedc:	eeb06ac6 	fabss	s12, s12
  4daee0:	ed9f7b34 	vldr	d7, [pc, #208]	; 4dafb8 <_ZN4Boat12UpdatePhysicEf+0x1630>
  4daee4:	eeb76ac6 	fcvtds	d6, s12
  4daee8:	ee367b47 	fsubd	d7, d6, d7
  4daeec:	eeb57bc0 	fcmpezd	d7
  4daef0:	eef1fa10 	fmstat
  4daef4:	5afffd57 	bpl	4da458 <_ZN4Boat12UpdatePhysicEf+0xad0>
  4daef8:	e1a01004 	mov	r1, r4
  4daefc:	e28d0050 	add	r0, sp, #80	; 0x50
  4daf00:	e5943000 	ldr	r3, [r4]
  4daf04:	e1a0e00f 	mov	lr, pc
  4daf08:	e593f06c 	ldr	pc, [r3, #108]
  4daf0c:	eddd7a15 	flds	s15, [sp, #84]
  4daf10:	eef17a67 	fnegs	s15, s15
  4daf14:	ed9d7a16 	flds	s14, [sp, #88]
  4daf18:	e28d0044 	add	r0, sp, #68	; 0x44
  4daf1c:	eeb17a47 	fnegs	s14, s14
  4daf20:	edcd7a12 	fsts	s15, [sp, #72]
  4daf24:	eddd7a14 	flds	s15, [sp, #80]
  4daf28:	eef17a67 	fnegs	s15, s15
  4daf2c:	ed8d7a13 	fsts	s14, [sp, #76]
  4daf30:	edcd7a11 	fsts	s15, [sp, #68]
  4daf34:	ebfc6627 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4daf38:	eddd6a11 	flds	s13, [sp, #68]
  4daf3c:	ed9d6a12 	flds	s12, [sp, #72]
  4daf40:	ee685a26 	fmuls	s11, s16, s13
  4daf44:	eddf7a1d 	flds	s15, [pc, #116]
  4daf48:	e5940184 	ldr	r0, [r4, #388]
  4daf4c:	ed907a16 	flds	s14, [r0, #88]
  4daf50:	edd06a15 	flds	s13, [r0, #84]
  4daf54:	e28d10c8 	add	r1, sp, #200	; 0xc8
  4daf58:	ee286a06 	fmuls	s12, s16, s12
  4daf5c:	ee866a27 	fdivs	s12, s12, s15
  4daf60:	eec57aa7 	fdivs	s15, s11, s15
  4daf64:	ee367a07 	fadds	s14, s12, s14
  4daf68:	ee777aa6 	fadds	s15, s15, s13
  4daf6c:	ed8d7a33 	fsts	s14, [sp, #204]
  4daf70:	edcd7a32 	fsts	s15, [sp, #200]
  4daf74:	ebfd1000 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4daf78:	eafffd36 	b	4da458 <_ZN4Boat12UpdatePhysicEf+0xad0>
  4daf7c:	ed927a0a 	flds	s14, [r2, #40]
  4daf80:	eeb47ae7 	fcmpes	s14, s15
  4daf84:	eef1fa10 	fmstat
  4daf88:	cdc27a0c 	fstsgt	s15, [r2, #48]
  4daf8c:	cdc37a0c 	fstsgt	s15, [r3, #48]
  4daf90:	eafffe0c 	b	4da7c8 <_ZN4Boat12UpdatePhysicEf+0xe40>
  4daf94:	eef57ac0 	fcmpezs	s15
  4daf98:	eef1fa10 	fmstat
  4daf9c:	dafffdfc 	ble	4da794 <_ZN4Boat12UpdatePhysicEf+0xe0c>
  4dafa0:	ed8c7a0c 	fsts	s14, [ip, #48]
  4dafa4:	ed837a0c 	fsts	s14, [r3, #48]
  4dafa8:	e59422e0 	ldr	r2, [r4, #736]
  4dafac:	eafffdf7 	b	4da790 <_ZN4Boat12UpdatePhysicEf+0xe08>
  4dafb0:	ed9f5a08 	flds	s10, [pc, #32]
  4dafb4:	eafffd3d 	b	4da4b0 <_ZN4Boat12UpdatePhysicEf+0xb28>
  4dafb8:	00000000 	.word	0x00000000
  4dafbc:	40f7ed00 	.word	0x40f7ed00
  4dafc0:	447a0000 	.word	0x447a0000
  4dafc4:	3c8efa35 	.word	0x3c8efa35
  4dafc8:	bc8efa35 	.word	0xbc8efa35
  4dafcc:	00001740 	.word	0x00001740
  4dafd0:	3e99999a 	.word	0x3e99999a
  4dafd4:	42c80000 	.word	0x42c80000
  4dafd8:	00000000 	.word	0x00000000
  4dafdc:	e59432e0 	ldr	r3, [r4, #736]
  4dafe0:	e28d502c 	add	r5, sp, #44	; 0x2c
  4dafe4:	e3a01101 	mov	r1, #1073741824	; 0x40000000
  4dafe8:	e1a00005 	mov	r0, r5
  4dafec:	e28320f0 	add	r2, r3, #240	; 0xf0
  4daff0:	e28330a0 	add	r3, r3, #160	; 0xa0
  4daff4:	edd26a05 	flds	s13, [r2, #20]
  4daff8:	ed927a03 	flds	s14, [r2, #12]
  4daffc:	edd27a04 	flds	s15, [r2, #16]
  4db000:	ed936a05 	flds	s12, [r3, #20]
  4db004:	edd35a03 	flds	s11, [r3, #12]
  4db008:	ee366a26 	fadds	s12, s12, s13
  4db00c:	edd36a04 	flds	s13, [r3, #16]
  4db010:	ee357a87 	fadds	s14, s11, s14
  4db014:	ed8d6a0d 	fsts	s12, [sp, #52]
  4db018:	ee767aa7 	fadds	s15, s13, s15
  4db01c:	ed8d7a0b 	fsts	s14, [sp, #44]
  4db020:	edcd7a0c 	fsts	s15, [sp, #48]
  4db024:	eb00e735 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4db028:	e1a01005 	mov	r1, r5
  4db02c:	e594002c 	ldr	r0, [r4, #44]
  4db030:	ed9d8a0d 	flds	s16, [sp, #52]
  4db034:	ebfbf126 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4db038:	ee050a10 	fmsr	s10, r0
  4db03c:	eeb48a45 	fcmps	s16, s10
  4db040:	eef1fa10 	fmstat
  4db044:	4a0000b7 	bmi	4db328 <_ZN4Boat12UpdatePhysicEf+0x19a0>
  4db048:	e3a05000 	mov	r5, #0	; 0x0
  4db04c:	e1a00004 	mov	r0, r4
  4db050:	eb05386d 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4db054:	e3500000 	cmp	r0, #0	; 0x0
  4db058:	0a0000ad 	beq	4db314 <_ZN4Boat12UpdatePhysicEf+0x198c>
  4db05c:	e59415dc 	ldr	r1, [r4, #1500]
  4db060:	ee071a10 	fmsr	s14, r1
  4db064:	e59425d8 	ldr	r2, [r4, #1496]
  4db068:	eeb87ac7 	fsitos	s14, s14
  4db06c:	ee072a90 	fmsr	s15, r2
  4db070:	eef87ae7 	fsitos	s15, s15
  4db074:	eec77a27 	fdivs	s15, s14, s15
  4db078:	ed1f7a2c 	flds	s14, [pc, #-176]
  4db07c:	eef47ac7 	fcmpes	s15, s14
  4db080:	eef1fa10 	fmstat
  4db084:	cdd4aa3d 	fldsgt	s21, [r4, #244]
  4db088:	da0000eb 	ble	4db43c <_ZN4Boat12UpdatePhysicEf+0x1ab4>
  4db08c:	e5943518 	ldr	r3, [r4, #1304]
  4db090:	e3130201 	tst	r3, #268435456	; 0x10000000
  4db094:	1a00011b 	bne	4db508 <_ZN4Boat12UpdatePhysicEf+0x1b80>
  4db098:	e59432e0 	ldr	r3, [r4, #736]
  4db09c:	eeb67a00 	fconsts	s14, #96
  4db0a0:	ed5f7a35 	flds	s15, [pc, #-212]
  4db0a4:	e594002c 	ldr	r0, [r4, #44]
  4db0a8:	e28320a0 	add	r2, r3, #160	; 0xa0
  4db0ac:	edd25a03 	flds	s11, [r2, #12]
  4db0b0:	ed925a04 	flds	s10, [r2, #16]
  4db0b4:	e28320f0 	add	r2, r3, #240	; 0xf0
  4db0b8:	edd26a03 	flds	s13, [r2, #12]
  4db0bc:	ed926a04 	flds	s12, [r2, #16]
  4db0c0:	e2832050 	add	r2, r3, #80	; 0x50
  4db0c4:	e3a01006 	mov	r1, #6	; 0x6
  4db0c8:	ee356a06 	fadds	s12, s10, s12
  4db0cc:	ee756aa6 	fadds	s13, s11, s13
  4db0d0:	ee266a07 	fmuls	s12, s12, s14
  4db0d4:	ee666a87 	fmuls	s13, s13, s14
  4db0d8:	ee866a27 	fdivs	s12, s12, s15
  4db0dc:	eec66aa7 	fdivs	s13, s13, s15
  4db0e0:	ed8d6a3f 	fsts	s12, [sp, #252]
  4db0e4:	edcd6a3e 	fsts	s13, [sp, #248]
  4db0e8:	edd26a03 	flds	s13, [r2, #12]
  4db0ec:	ed936a03 	flds	s12, [r3, #12]
  4db0f0:	edd35a04 	flds	s11, [r3, #16]
  4db0f4:	ee366a26 	fadds	s12, s12, s13
  4db0f8:	edd26a04 	flds	s13, [r2, #16]
  4db0fc:	ee756aa6 	fadds	s13, s11, s13
  4db100:	ee266a07 	fmuls	s12, s12, s14
  4db104:	ee666a87 	fmuls	s13, s13, s14
  4db108:	ee867a27 	fdivs	s14, s12, s15
  4db10c:	eec67aa7 	fdivs	s15, s13, s15
  4db110:	ed8d7a08 	fsts	s14, [sp, #32]
  4db114:	edcd7a09 	fsts	s15, [sp, #36]
  4db118:	e5900094 	ldr	r0, [r0, #148]
  4db11c:	ebfbd2dd 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4db120:	e3500000 	cmp	r0, #0	; 0x0
  4db124:	1a00001e 	bne	4db1a4 <_ZN4Boat12UpdatePhysicEf+0x181c>
  4db128:	e3550000 	cmp	r5, #0	; 0x0
  4db12c:	1a00001c 	bne	4db1a4 <_ZN4Boat12UpdatePhysicEf+0x181c>
  4db130:	e5d4383c 	ldrb	r3, [r4, #2108]
  4db134:	e3530000 	cmp	r3, #0	; 0x0
  4db138:	1a000019 	bne	4db1a4 <_ZN4Boat12UpdatePhysicEf+0x181c>
  4db13c:	eeb68a08 	fconsts	s16, #104
  4db140:	e2843e51 	add	r3, r4, #1296	; 0x510
  4db144:	edd37a00 	flds	s15, [r3]
  4db148:	e28d0c01 	add	r0, sp, #256	; 0x100
  4db14c:	e5941184 	ldr	r1, [r4, #388]
  4db150:	e28d20f8 	add	r2, sp, #248	; 0xf8
  4db154:	ee677a88 	fmuls	s15, s15, s16
  4db158:	ee173a90 	fmrs	r3, s15
  4db15c:	e5843510 	str	r3, [r4, #1296]
  4db160:	ebff2177 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4db164:	ed9d9a41 	flds	s18, [sp, #260]
  4db168:	ee697a09 	fmuls	s15, s18, s18
  4db16c:	eddd8a40 	flds	s17, [sp, #256]
  4db170:	ee487aa8 	fmacs	s15, s17, s17
  4db174:	eef17ae7 	fsqrts	s15, s15
  4db178:	eef57ac0 	fcmpezs	s15
  4db17c:	eef1fa10 	fmstat
  4db180:	ceb17a04 	fconstsgt	s14, #20
  4db184:	cdd46ac5 	fldsgt	s13, [r4, #788]
  4db188:	dd5faa6e 	fldsle	s21, [pc, #-440]
  4db18c:	cd5faa6f 	fldsgt	s21, [pc, #-444]
  4db190:	ce267a87 	fmulsgt	s14, s13, s14
  4db194:	cec77a27 	fdivsgt	s15, s14, s15
  4db198:	ce677a88 	fmulsgt	s15, s15, s16
  4db19c:	ce299a27 	fmulsgt	s18, s18, s15
  4db1a0:	ce688aa7 	fmulsgt	s17, s17, s15
  4db1a4:	e594302c 	ldr	r3, [r4, #44]
  4db1a8:	e3530000 	cmp	r3, #0	; 0x0
  4db1ac:	0a000065 	beq	4db348 <_ZN4Boat12UpdatePhysicEf+0x19c0>
  4db1b0:	e5d3202c 	ldrb	r2, [r3, #44]
  4db1b4:	e3520000 	cmp	r2, #0	; 0x0
  4db1b8:	1a000062 	bne	4db348 <_ZN4Boat12UpdatePhysicEf+0x19c0>
  4db1bc:	e59437d0 	ldr	r3, [r4, #2000]
  4db1c0:	e3530000 	cmp	r3, #0	; 0x0
  4db1c4:	da00000c 	ble	4db1fc <_ZN4Boat12UpdatePhysicEf+0x1874>
  4db1c8:	e59437dc 	ldr	r3, [r4, #2012]
  4db1cc:	e5930000 	ldr	r0, [r3]
  4db1d0:	e3500000 	cmp	r0, #0	; 0x0
  4db1d4:	0a000008 	beq	4db1fc <_ZN4Boat12UpdatePhysicEf+0x1874>
  4db1d8:	e5903698 	ldr	r3, [r0, #1688]
  4db1dc:	e3530000 	cmp	r3, #0	; 0x0
  4db1e0:	0a000005 	beq	4db1fc <_ZN4Boat12UpdatePhysicEf+0x1874>
  4db1e4:	e59411b8 	ldr	r1, [r4, #440]
  4db1e8:	eb02e063 	bl	59337c <_ZN9Character13updateCatchUpEf>
  4db1ec:	ee070a90 	fmsr	s15, r0
  4db1f0:	eef57ac0 	fcmpezs	s15
  4db1f4:	eef1fa10 	fmstat
  4db1f8:	aa000118 	bge	4db660 <_ZN4Boat12UpdatePhysicEf+0x1cd8>
  4db1fc:	e5943184 	ldr	r3, [r4, #388]
  4db200:	edd37a16 	flds	s15, [r3, #88]
  4db204:	ee27aaa7 	fmuls	s20, s15, s15
  4db208:	e1a00004 	mov	r0, r4
  4db20c:	edd37a15 	flds	s15, [r3, #84]
  4db210:	ee07aaa7 	fmacs	s20, s15, s15
  4db214:	eb054807 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4db218:	ee080a10 	fmsr	s16, r0
  4db21c:	e1a00004 	mov	r0, r4
  4db220:	eb054804 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4db224:	ee050a10 	fmsr	s10, r0
  4db228:	ee687a05 	fmuls	s15, s16, s10
  4db22c:	eef47aca 	fcmpes	s15, s20
  4db230:	eef1fa10 	fmstat
  4db234:	4a0000fd 	bmi	4db630 <_ZN4Boat12UpdatePhysicEf+0x1ca8>
  4db238:	eef47a4a 	fcmps	s15, s20
  4db23c:	eef1fa10 	fmstat
  4db240:	028d50f8 	addeq	r5, sp, #248	; 0xf8
  4db244:	0a00000f 	beq	4db288 <_ZN4Boat12UpdatePhysicEf+0x1900>
  4db248:	edd47a26 	flds	s15, [r4, #152]
  4db24c:	eef47aea 	fcmpes	s15, s21
  4db250:	e28d50f8 	add	r5, sp, #248	; 0xf8
  4db254:	e5940184 	ldr	r0, [r4, #388]
  4db258:	e28d10e8 	add	r1, sp, #232	; 0xe8
  4db25c:	e1a02005 	mov	r2, r5
  4db260:	eef1fa10 	fmstat
  4db264:	5d5f7aa5 	fldspl	s15, [pc, #-660]
  4db268:	5eb07a67 	fcpyspl	s14, s15
  4db26c:	4d947a58 	fldsmi	s14, [r4, #352]
  4db270:	4dd47a57 	fldsmi	s15, [r4, #348]
  4db274:	ee377a49 	fsubs	s14, s14, s18
  4db278:	ee777ae8 	fsubs	s15, s15, s17
  4db27c:	ed8d7a3b 	fsts	s14, [sp, #236]
  4db280:	edcd7a3a 	fsts	s15, [sp, #232]
  4db284:	ebff213c 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4db288:	e1a02005 	mov	r2, r5
  4db28c:	e5940184 	ldr	r0, [r4, #388]
  4db290:	e28d1f42 	add	r1, sp, #264	; 0x108
  4db294:	ebff215f 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4db298:	e5940184 	ldr	r0, [r4, #388]
  4db29c:	e28d1e11 	add	r1, sp, #272	; 0x110
  4db2a0:	e28d2020 	add	r2, sp, #32	; 0x20
  4db2a4:	ebff215b 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4db2a8:	e5d430fc 	ldrb	r3, [r4, #252]
  4db2ac:	e2033001 	and	r3, r3, #1	; 0x1
  4db2b0:	eafffb76 	b	4da090 <_ZN4Boat12UpdatePhysicEf+0x708>
  4db2b4:	e5943000 	ldr	r3, [r4]
  4db2b8:	e1a00004 	mov	r0, r4
  4db2bc:	e1a0e00f 	mov	lr, pc
  4db2c0:	e593f0c4 	ldr	pc, [r3, #196]
  4db2c4:	e3a03000 	mov	r3, #0	; 0x0
  4db2c8:	e5c430fc 	strb	r3, [r4, #252]
  4db2cc:	eafffbbf 	b	4da1d0 <_ZN4Boat12UpdatePhysicEf+0x848>
  4db2d0:	e2842d21 	add	r2, r4, #2112	; 0x840
  4db2d4:	e2843d21 	add	r3, r4, #2112	; 0x840
  4db2d8:	e282200c 	add	r2, r2, #12	; 0xc
  4db2dc:	e2833004 	add	r3, r3, #4	; 0x4
  4db2e0:	ed927a00 	flds	s14, [r2]
  4db2e4:	edd37a00 	flds	s15, [r3]
  4db2e8:	eec77a27 	fdivs	s15, s14, s15
  4db2ec:	eafffa66 	b	4d9c8c <_ZN4Boat12UpdatePhysicEf+0x304>
  4db2f0:	e1a00005 	mov	r0, r5
  4db2f4:	eb0106d3 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4db2f8:	eafffc3c 	b	4da3f0 <_ZN4Boat12UpdatePhysicEf+0xa68>
  4db2fc:	e1a00005 	mov	r0, r5
  4db300:	eb0106d0 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4db304:	eafffb97 	b	4da168 <_ZN4Boat12UpdatePhysicEf+0x7e0>
  4db308:	e1a00005 	mov	r0, r5
  4db30c:	eb0106cd 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4db310:	eafffba2 	b	4da1a0 <_ZN4Boat12UpdatePhysicEf+0x818>
  4db314:	e3550000 	cmp	r5, #0	; 0x0
  4db318:	1affff4f 	bne	4db05c <_ZN4Boat12UpdatePhysicEf+0x16d4>
  4db31c:	e5d430fc 	ldrb	r3, [r4, #252]
  4db320:	e2033001 	and	r3, r3, #1	; 0x1
  4db324:	eafffb59 	b	4da090 <_ZN4Boat12UpdatePhysicEf+0x708>
  4db328:	e594302c 	ldr	r3, [r4, #44]
  4db32c:	e3a01006 	mov	r1, #6	; 0x6
  4db330:	e5930094 	ldr	r0, [r3, #148]
  4db334:	ebfbd257 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4db338:	e3500000 	cmp	r0, #0	; 0x0
  4db33c:	13a05001 	movne	r5, #1	; 0x1
  4db340:	1affff41 	bne	4db04c <_ZN4Boat12UpdatePhysicEf+0x16c4>
  4db344:	eaffff3f 	b	4db048 <_ZN4Boat12UpdatePhysicEf+0x16c0>
  4db348:	e5932094 	ldr	r2, [r3, #148]
  4db34c:	edd27a96 	flds	s15, [r2, #600]
  4db350:	edcd7a11 	fsts	s15, [sp, #68]
  4db354:	edd27a97 	flds	s15, [r2, #604]
  4db358:	edcd7a12 	fsts	s15, [sp, #72]
  4db35c:	edd27a98 	flds	s15, [r2, #608]
  4db360:	eeb17a67 	fnegs	s14, s15
  4db364:	edcd7a13 	fsts	s15, [sp, #76]
  4db368:	e5933094 	ldr	r3, [r3, #148]
  4db36c:	edd37a0c 	flds	s15, [r3, #48]
  4db370:	eeb47ae7 	fcmpes	s14, s15
  4db374:	eef1fa10 	fmstat
  4db378:	da000005 	ble	4db394 <_ZN4Boat12UpdatePhysicEf+0x1a0c>
  4db37c:	edd37a0a 	flds	s15, [r3, #40]
  4db380:	edcd7a11 	fsts	s15, [sp, #68]
  4db384:	edd37a0b 	flds	s15, [r3, #44]
  4db388:	edcd7a12 	fsts	s15, [sp, #72]
  4db38c:	edd37a0c 	flds	s15, [r3, #48]
  4db390:	edcd7a13 	fsts	s15, [sp, #76]
  4db394:	e28d0044 	add	r0, sp, #68	; 0x44
  4db398:	e5943184 	ldr	r3, [r4, #388]
  4db39c:	edd48a57 	flds	s17, [r4, #348]
  4db3a0:	ed949a58 	flds	s18, [r4, #352]
  4db3a4:	ed1f8af5 	flds	s16, [pc, #-980]
  4db3a8:	ed93aa16 	flds	s20, [r3, #88]
  4db3ac:	edd3aa15 	flds	s21, [r3, #84]
  4db3b0:	ed8d8a13 	fsts	s16, [sp, #76]
  4db3b4:	ebfc6507 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4db3b8:	ed9d6a12 	flds	s12, [sp, #72]
  4db3bc:	ee697a06 	fmuls	s15, s18, s12
  4db3c0:	eddd6a11 	flds	s13, [sp, #68]
  4db3c4:	ed9d7a13 	flds	s14, [sp, #76]
  4db3c8:	ee487aa6 	fmacs	s15, s17, s13
  4db3cc:	ee277a08 	fmuls	s14, s14, s16
  4db3d0:	ee777a87 	fadds	s15, s15, s14
  4db3d4:	eef47ac8 	fcmpes	s15, s16
  4db3d8:	eef1fa10 	fmstat
  4db3dc:	4a00002a 	bmi	4db48c <_ZN4Boat12UpdatePhysicEf+0x1b04>
  4db3e0:	ee6a7a06 	fmuls	s15, s20, s12
  4db3e4:	ee467aaa 	fmacs	s15, s13, s21
  4db3e8:	ee777a27 	fadds	s15, s14, s15
  4db3ec:	eef47ac8 	fcmpes	s15, s16
  4db3f0:	eef1fa10 	fmstat
  4db3f4:	4a000024 	bmi	4db48c <_ZN4Boat12UpdatePhysicEf+0x1b04>
  4db3f8:	e5940184 	ldr	r0, [r4, #388]
  4db3fc:	e28d10d8 	add	r1, sp, #216	; 0xd8
  4db400:	e28d20f8 	add	r2, sp, #248	; 0xf8
  4db404:	edcd8a36 	fsts	s17, [sp, #216]
  4db408:	ed8d9a37 	fsts	s18, [sp, #220]
  4db40c:	ebff20da 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4db410:	e594302c 	ldr	r3, [r4, #44]
  4db414:	e3a02000 	mov	r2, #0	; 0x0
  4db418:	e5c3202c 	strb	r2, [r3, #44]
  4db41c:	eaffffbe 	b	4db31c <_ZN4Boat12UpdatePhysicEf+0x1994>
  4db420:	e51f345c 	ldr	r3, [pc, #-1116]	; 4dafcc <_ZN4Boat12UpdatePhysicEf+0x1644>
  4db424:	e7913003 	ldr	r3, [r1, r3]
  4db428:	e5d33000 	ldrb	r3, [r3]
  4db42c:	e3530000 	cmp	r3, #0	; 0x0
  4db430:	1afffdb2 	bne	4dab00 <_ZN4Boat12UpdatePhysicEf+0x1178>
  4db434:	ebff6958 	bl	4b599c <_ZN6Player12jumpFinishedEv>
  4db438:	eafffdb0 	b	4dab00 <_ZN4Boat12UpdatePhysicEf+0x1178>
  4db43c:	ed9f7a8f 	flds	s14, [pc, #572]
  4db440:	eef47ac7 	fcmpes	s15, s14
  4db444:	eef1fa10 	fmstat
  4db448:	4dd47a3d 	fldsmi	s15, [r4, #244]
  4db44c:	5d947a3d 	fldspl	s14, [r4, #244]
  4db450:	ee67aa87 	fmuls	s21, s15, s14
  4db454:	ee7aaaaa 	fadds	s21, s21, s21
  4db458:	eaffff0b 	b	4db08c <_ZN4Boat12UpdatePhysicEf+0x1704>
  4db45c:	eddf7a88 	flds	s15, [pc, #544]
  4db460:	edc47a66 	fsts	s15, [r4, #408]
  4db464:	eafffc29 	b	4da510 <_ZN4Boat12UpdatePhysicEf+0xb88>
  4db468:	eeb75ae7 	fcvtds	d5, s15
  4db46c:	e30e3377 	movw	r3, #58231	; 0xe377
  4db470:	e3a0220a 	mov	r2, #-1610612736	; 0xa0000000
  4db474:	e3433ff9 	movt	r3, #16377	; 0x3ff9
  4db478:	ec510b15 	vmov	r0, r1, d5
  4db47c:	ebfa5717 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  4db480:	ec410b16 	vmov	d6, r0, r1
  4db484:	eeb75bc6 	fcvtsd	s10, d6
  4db488:	eafffc08 	b	4da4b0 <_ZN4Boat12UpdatePhysicEf+0xb28>
  4db48c:	e5940184 	ldr	r0, [r4, #388]
  4db490:	e3a05000 	mov	r5, #0	; 0x0
  4db494:	e28d10e0 	add	r1, sp, #224	; 0xe0
  4db498:	e58d50e0 	str	r5, [sp, #224]
  4db49c:	e58d50e4 	str	r5, [sp, #228]
  4db4a0:	ebfd0eb5 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4db4a4:	e5940184 	ldr	r0, [r4, #388]
  4db4a8:	e1a01005 	mov	r1, r5
  4db4ac:	ebff2094 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4db4b0:	e59432dc 	ldr	r3, [r4, #732]
  4db4b4:	e3530000 	cmp	r3, #0	; 0x0
  4db4b8:	da00000a 	ble	4db4e8 <_ZN4Boat12UpdatePhysicEf+0x1b60>
  4db4bc:	e3a03000 	mov	r3, #0	; 0x0
  4db4c0:	ee075a90 	fmsr	s15, r5
  4db4c4:	e1a02003 	mov	r2, r3
  4db4c8:	e59412e0 	ldr	r1, [r4, #736]
  4db4cc:	e2822001 	add	r2, r2, #1	; 0x1
  4db4d0:	e0811003 	add	r1, r1, r3
  4db4d4:	edc17a0c 	fsts	s15, [r1, #48]
  4db4d8:	e59412dc 	ldr	r1, [r4, #732]
  4db4dc:	e2833050 	add	r3, r3, #80	; 0x50
  4db4e0:	e1510002 	cmp	r1, r2
  4db4e4:	cafffff7 	bgt	4db4c8 <_ZN4Boat12UpdatePhysicEf+0x1b40>
  4db4e8:	eddf7a66 	flds	s15, [pc, #408]
  4db4ec:	edc47a50 	fsts	s15, [r4, #320]
  4db4f0:	edc47a51 	fsts	s15, [r4, #324]
  4db4f4:	edc47a52 	fsts	s15, [r4, #328]
  4db4f8:	edc47a53 	fsts	s15, [r4, #332]
  4db4fc:	edc47a4e 	fsts	s15, [r4, #312]
  4db500:	edc47a4f 	fsts	s15, [r4, #316]
  4db504:	eaffffc1 	b	4db410 <_ZN4Boat12UpdatePhysicEf+0x1a88>
  4db508:	e59f3184 	ldr	r3, [pc, #388]	; 4db694 <_ZN4Boat12UpdatePhysicEf+0x1d0c>
  4db50c:	e59d100c 	ldr	r1, [sp, #12]
  4db510:	e7916003 	ldr	r6, [r1, r3]
  4db514:	e5963000 	ldr	r3, [r6]
  4db518:	e1a00003 	mov	r0, r3
  4db51c:	e5933000 	ldr	r3, [r3]
  4db520:	e1a0e00f 	mov	lr, pc
  4db524:	e593f140 	ldr	pc, [r3, #320]
  4db528:	e3500000 	cmp	r0, #0	; 0x0
  4db52c:	0afffed9 	beq	4db098 <_ZN4Boat12UpdatePhysicEf+0x1710>
  4db530:	eeb77b00 	fconstd	d7, #112
  4db534:	e2842e51 	add	r2, r4, #1296	; 0x510
  4db538:	ed925a00 	flds	s10, [r2]
  4db53c:	ed9f6b4d 	vldr	d6, [pc, #308]	; 4db678 <_ZN4Boat12UpdatePhysicEf+0x1cf0>
  4db540:	e5963000 	ldr	r3, [r6]
  4db544:	e28d70b0 	add	r7, sp, #176	; 0xb0
  4db548:	e28d60a4 	add	r6, sp, #164	; 0xa4
  4db54c:	e1a00003 	mov	r0, r3
  4db550:	e5933000 	ldr	r3, [r3]
  4db554:	eeb75ac5 	fcvtds	d5, s10
  4db558:	ee057b06 	fmacd	d7, d5, d6
  4db55c:	eeb76aea 	fcvtds	d6, s21
  4db560:	ee267b07 	fmuld	d7, d6, d7
  4db564:	eeb78bc7 	fcvtsd	s16, d7
  4db568:	e1a0e00f 	mov	lr, pc
  4db56c:	e593f140 	ldr	pc, [r3, #320]
  4db570:	e1a03000 	mov	r3, r0
  4db574:	e1a00007 	mov	r0, r7
  4db578:	e1a01003 	mov	r1, r3
  4db57c:	e5933000 	ldr	r3, [r3]
  4db580:	e1a0e00f 	mov	lr, pc
  4db584:	e593f06c 	ldr	pc, [r3, #108]
  4db588:	e5943000 	ldr	r3, [r4]
  4db58c:	e1a00006 	mov	r0, r6
  4db590:	e1a01004 	mov	r1, r4
  4db594:	e1a0e00f 	mov	lr, pc
  4db598:	e593f06c 	ldr	pc, [r3, #108]
  4db59c:	e1a01007 	mov	r1, r7
  4db5a0:	e1a02006 	mov	r2, r6
  4db5a4:	e28d0044 	add	r0, sp, #68	; 0x44
  4db5a8:	ebfc64b0 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4db5ac:	e5943000 	ldr	r3, [r4]
  4db5b0:	e28d0098 	add	r0, sp, #152	; 0x98
  4db5b4:	e1a01004 	mov	r1, r4
  4db5b8:	e1a0e00f 	mov	lr, pc
  4db5bc:	e593f078 	ldr	pc, [r3, #120]
  4db5c0:	eddd6a27 	flds	s13, [sp, #156]
  4db5c4:	eddd7a12 	flds	s15, [sp, #72]
  4db5c8:	ee667aa7 	fmuls	s15, s13, s15
  4db5cc:	ed9d6a26 	flds	s12, [sp, #152]
  4db5d0:	eddd6a11 	flds	s13, [sp, #68]
  4db5d4:	ee467a26 	fmacs	s15, s12, s13
  4db5d8:	eddd6a13 	flds	s13, [sp, #76]
  4db5dc:	ed9d6a28 	flds	s12, [sp, #160]
  4db5e0:	ee467a26 	fmacs	s15, s12, s13
  4db5e4:	eddf6a28 	flds	s13, [pc, #160]
  4db5e8:	eec77aa6 	fdivs	s15, s15, s13
  4db5ec:	eeb77a00 	fconsts	s14, #112
  4db5f0:	eef47ac7 	fcmpes	s15, s14
  4db5f4:	eef1fa10 	fmstat
  4db5f8:	cef07a47 	fcpysgt	s15, s14
  4db5fc:	ca000003 	bgt	4db610 <_ZN4Boat12UpdatePhysicEf+0x1c88>
  4db600:	eebf7a00 	fconsts	s14, #240
  4db604:	eef47a47 	fcmps	s15, s14
  4db608:	eef1fa10 	fmstat
  4db60c:	4ef07a47 	fcpysmi	s15, s14
  4db610:	ee68aa27 	fmuls	s21, s16, s15
  4db614:	eddf7a1d 	flds	s15, [pc, #116]
  4db618:	ee0a8aa7 	fmacs	s16, s21, s15
  4db61c:	eef0aa48 	fcpys	s21, s16
  4db620:	eafffe9c 	b	4db098 <_ZN4Boat12UpdatePhysicEf+0x1710>
  4db624:	e1a0c001 	mov	ip, r1
  4db628:	edd17a0a 	flds	s15, [r1, #40]
  4db62c:	eafffc4b 	b	4da760 <_ZN4Boat12UpdatePhysicEf+0xdd8>
  4db630:	eec77a8a 	fdivs	s15, s15, s20
  4db634:	e5940184 	ldr	r0, [r4, #388]
  4db638:	edd06a16 	flds	s13, [r0, #88]
  4db63c:	ed907a15 	flds	s14, [r0, #84]
  4db640:	e28d10f0 	add	r1, sp, #240	; 0xf0
  4db644:	e28d50f8 	add	r5, sp, #248	; 0xf8
  4db648:	ee277a87 	fmuls	s14, s15, s14
  4db64c:	ee677aa6 	fmuls	s15, s15, s13
  4db650:	ed8d7a3c 	fsts	s14, [sp, #240]
  4db654:	edcd7a3d 	fsts	s15, [sp, #244]
  4db658:	ebfd0e47 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4db65c:	eaffff09 	b	4db288 <_ZN4Boat12UpdatePhysicEf+0x1900>
  4db660:	e1a01000 	mov	r1, r0
  4db664:	e3a02001 	mov	r2, #1	; 0x1
  4db668:	e1a00004 	mov	r0, r4
  4db66c:	eb0546ea 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  4db670:	eafffee1 	b	4db1fc <_ZN4Boat12UpdatePhysicEf+0x1874>
  4db674:	e320f000 	nop	{0}
  4db678:	66666666 	.word	0x66666666
  4db67c:	bfe66666 	.word	0xbfe66666
  4db680:	3e19999a 	.word	0x3e19999a
  4db684:	80000000 	.word	0x80000000
  4db688:	00000000 	.word	0x00000000
  4db68c:	458ca000 	.word	0x458ca000
  4db690:	3f2b851f 	.word	0x3f2b851f
  4db694:	00003748 	.word	0x00003748
