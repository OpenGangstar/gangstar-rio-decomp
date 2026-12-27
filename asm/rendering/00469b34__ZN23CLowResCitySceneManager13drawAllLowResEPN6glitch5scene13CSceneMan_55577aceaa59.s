/* _ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE
 * CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20445
 * Address: 0x00469b34  Size: 0x4f4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20445
 * Status: analysis listing
 */

00469b34 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE>:
  469b34:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  469b38:	ed2d8b02 	vstmdb	sp!, {d8}
  469b3c:	e5903028 	ldr	r3, [r0, #40]
  469b40:	e3a07000 	mov	r7, #0	; 0x0
  469b44:	e24dd008 	sub	sp, sp, #8	; 0x8
  469b48:	e1a04000 	mov	r4, r0
  469b4c:	e1a05001 	mov	r5, r1
  469b50:	e5c37028 	strb	r7, [r3, #40]
  469b54:	e59f3450 	ldr	r3, [pc, #1104]	; 469fac <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x478>
  469b58:	e79f3003 	ldr	r3, [pc, r3]
  469b5c:	e5d33000 	ldrb	r3, [r3]
  469b60:	e1530007 	cmp	r3, r7
  469b64:	1a000002 	bne	469b74 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x40>
  469b68:	e28dd008 	add	sp, sp, #8	; 0x8
  469b6c:	ecbd8b02 	vldmia	sp!, {d8}
  469b70:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  469b74:	ebfffee5 	bl	469710 <_Z17GetLowResFarPlanev>
  469b78:	e1a01000 	mov	r1, r0
  469b7c:	e1a00004 	mov	r0, r4
  469b80:	ebffffe9 	bl	469b2c <_ZN23CLowResCitySceneManager11setFarPlaneEf>
  469b84:	e5943010 	ldr	r3, [r4, #16]
  469b88:	e5936078 	ldr	r6, [r3, #120]
  469b8c:	e7e060d6 	ubfx	r6, r6, #1, #1
  469b90:	e1560007 	cmp	r6, r7
  469b94:	1a000090 	bne	469ddc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x2a8>
  469b98:	e59530d8 	ldr	r3, [r5, #216]
  469b9c:	e3530000 	cmp	r3, #0	; 0x0
  469ba0:	e58d3004 	str	r3, [sp, #4]
  469ba4:	0a000082 	beq	469db4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x280>
  469ba8:	e5932000 	ldr	r2, [r3]
  469bac:	e3a01001 	mov	r1, #1	; 0x1
  469bb0:	e512000c 	ldr	r0, [r2, #-12]
  469bb4:	e2800004 	add	r0, r0, #4	; 0x4
  469bb8:	e0830000 	add	r0, r3, r0
  469bbc:	ebfc741f 	bl	386c40 <__aeabi_uwrite8+0x610>
  469bc0:	e59d3004 	ldr	r3, [sp, #4]
  469bc4:	e3530000 	cmp	r3, #0	; 0x0
  469bc8:	0a000079 	beq	469db4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x280>
  469bcc:	e28d1008 	add	r1, sp, #8	; 0x8
  469bd0:	e3a03000 	mov	r3, #0	; 0x0
  469bd4:	e1a00005 	mov	r0, r5
  469bd8:	e5213008 	str	r3, [r1, #-8]!
  469bdc:	e1a0100d 	mov	r1, sp
  469be0:	eb080d83 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  469be4:	e59d3000 	ldr	r3, [sp]
  469be8:	e3530000 	cmp	r3, #0	; 0x0
  469bec:	0a000003 	beq	469c00 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0xcc>
  469bf0:	e5932000 	ldr	r2, [r3]
  469bf4:	e512000c 	ldr	r0, [r2, #-12]
  469bf8:	e0830000 	add	r0, r3, r0
  469bfc:	ebfc7e76 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  469c00:	e59d3004 	ldr	r3, [sp, #4]
  469c04:	e3530000 	cmp	r3, #0	; 0x0
  469c08:	0a0000dc 	beq	469f80 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x44c>
  469c0c:	e1a00003 	mov	r0, r3
  469c10:	e5933000 	ldr	r3, [r3]
  469c14:	e1a0e00f 	mov	lr, pc
  469c18:	e593f114 	ldr	pc, [r3, #276]
  469c1c:	e59d3004 	ldr	r3, [sp, #4]
  469c20:	e3530000 	cmp	r3, #0	; 0x0
  469c24:	e1a08000 	mov	r8, r0
  469c28:	0a00007a 	beq	469e18 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x2e4>
  469c2c:	e1a00003 	mov	r0, r3
  469c30:	e5933000 	ldr	r3, [r3]
  469c34:	e1a0e00f 	mov	lr, pc
  469c38:	e593f118 	ldr	pc, [r3, #280]
  469c3c:	e59d3004 	ldr	r3, [sp, #4]
  469c40:	e3530000 	cmp	r3, #0	; 0x0
  469c44:	ee080a10 	fmsr	s16, r0
  469c48:	0a0000a4 	beq	469ee0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x3ac>
  469c4c:	eddf7ad5 	flds	s15, [pc, #852]
  469c50:	ee787a67 	fsubs	s15, s16, s15
  469c54:	e1a00003 	mov	r0, r3
  469c58:	e5933000 	ldr	r3, [r3]
  469c5c:	ee171a90 	fmrs	r1, s15
  469c60:	e1a0e00f 	mov	lr, pc
  469c64:	e593f128 	ldr	pc, [r3, #296]
  469c68:	e59d3004 	ldr	r3, [sp, #4]
  469c6c:	e3530000 	cmp	r3, #0	; 0x0
  469c70:	0a0000a4 	beq	469f08 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x3d4>
  469c74:	e1a00003 	mov	r0, r3
  469c78:	e594117c 	ldr	r1, [r4, #380]
  469c7c:	e5933000 	ldr	r3, [r3]
  469c80:	e1a0e00f 	mov	lr, pc
  469c84:	e593f12c 	ldr	pc, [r3, #300]
  469c88:	e59d3004 	ldr	r3, [sp, #4]
  469c8c:	e3530000 	cmp	r3, #0	; 0x0
  469c90:	0a0000a6 	beq	469f30 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x3fc>
  469c94:	e1a00003 	mov	r0, r3
  469c98:	e3a01000 	mov	r1, #0	; 0x0
  469c9c:	e5933000 	ldr	r3, [r3]
  469ca0:	e1a0e00f 	mov	lr, pc
  469ca4:	e593f010 	ldr	pc, [r3, #16]
  469ca8:	e59d3004 	ldr	r3, [sp, #4]
  469cac:	e3530000 	cmp	r3, #0	; 0x0
  469cb0:	0a0000a8 	beq	469f58 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x424>
  469cb4:	e1a00003 	mov	r0, r3
  469cb8:	e3a01000 	mov	r1, #0	; 0x0
  469cbc:	e5933000 	ldr	r3, [r3]
  469cc0:	e28d7004 	add	r7, sp, #4	; 0x4
  469cc4:	e1a0e00f 	mov	lr, pc
  469cc8:	e593f028 	ldr	pc, [r3, #40]
  469ccc:	e1a00004 	mov	r0, r4
  469cd0:	e1a01007 	mov	r1, r7
  469cd4:	e284a078 	add	sl, r4, #120	; 0x78
  469cd8:	eb080d45 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  469cdc:	e1a01004 	mov	r1, r4
  469ce0:	e1a00004 	mov	r0, r4
  469ce4:	e4913004 	ldr	r3, [r1], #4
  469ce8:	e1a0e00f 	mov	lr, pc
  469cec:	e593f02c 	ldr	pc, [r3, #44]
  469cf0:	e1a0000a 	mov	r0, sl
  469cf4:	eb008cf3 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  469cf8:	e3500001 	cmp	r0, #1	; 0x1
  469cfc:	9a000005 	bls	469d18 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x1e4>
  469d00:	e1a0000a 	mov	r0, sl
  469d04:	e5949078 	ldr	r9, [r4, #120]
  469d08:	eb008cee 	bl	48d0c8 <_ZNKSt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  469d0c:	e1a01000 	mov	r1, r0
  469d10:	e1a00009 	mov	r0, r9
  469d14:	eb008cf0 	bl	48d0dc <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  469d18:	e1a0100a 	mov	r1, sl
  469d1c:	e1a00004 	mov	r0, r4
  469d20:	e3a02001 	mov	r2, #1	; 0x1
  469d24:	eb00d86a 	bl	49fed4 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x2434>
  469d28:	e59d3004 	ldr	r3, [sp, #4]
  469d2c:	e3530000 	cmp	r3, #0	; 0x0
  469d30:	0a000042 	beq	469e40 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x30c>
  469d34:	e1a00003 	mov	r0, r3
  469d38:	e1a01008 	mov	r1, r8
  469d3c:	e5933000 	ldr	r3, [r3]
  469d40:	e1a0e00f 	mov	lr, pc
  469d44:	e593f128 	ldr	pc, [r3, #296]
  469d48:	e59d3004 	ldr	r3, [sp, #4]
  469d4c:	e3530000 	cmp	r3, #0	; 0x0
  469d50:	0a000044 	beq	469e68 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x334>
  469d54:	e1a00003 	mov	r0, r3
  469d58:	ee181a10 	fmrs	r1, s16
  469d5c:	e5933000 	ldr	r3, [r3]
  469d60:	e1a0e00f 	mov	lr, pc
  469d64:	e593f12c 	ldr	pc, [r3, #300]
  469d68:	e59d3004 	ldr	r3, [sp, #4]
  469d6c:	e3530000 	cmp	r3, #0	; 0x0
  469d70:	0a000046 	beq	469e90 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x35c>
  469d74:	e1a00003 	mov	r0, r3
  469d78:	e3a01000 	mov	r1, #0	; 0x0
  469d7c:	e5933000 	ldr	r3, [r3]
  469d80:	e1a0e00f 	mov	lr, pc
  469d84:	e593f010 	ldr	pc, [r3, #16]
  469d88:	e59d3004 	ldr	r3, [sp, #4]
  469d8c:	e3530000 	cmp	r3, #0	; 0x0
  469d90:	0a000048 	beq	469eb8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x384>
  469d94:	e1a00003 	mov	r0, r3
  469d98:	e3a01000 	mov	r1, #0	; 0x0
  469d9c:	e5933000 	ldr	r3, [r3]
  469da0:	e1a0e00f 	mov	lr, pc
  469da4:	e593f028 	ldr	pc, [r3, #40]
  469da8:	e1a00005 	mov	r0, r5
  469dac:	e1a01007 	mov	r1, r7
  469db0:	eb080d0f 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  469db4:	e3560000 	cmp	r6, #0	; 0x0
  469db8:	1a00000e 	bne	469df8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x2c4>
  469dbc:	e59d3004 	ldr	r3, [sp, #4]
  469dc0:	e3530000 	cmp	r3, #0	; 0x0
  469dc4:	0affff67 	beq	469b68 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x34>
  469dc8:	e5932000 	ldr	r2, [r3]
  469dcc:	e512000c 	ldr	r0, [r2, #-12]
  469dd0:	e0830000 	add	r0, r3, r0
  469dd4:	ebfc7e00 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  469dd8:	eaffff62 	b	469b68 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x34>
  469ddc:	e1a00003 	mov	r0, r3
  469de0:	e1a02007 	mov	r2, r7
  469de4:	e5933000 	ldr	r3, [r3]
  469de8:	e3a01002 	mov	r1, #2	; 0x2
  469dec:	e1a0e00f 	mov	lr, pc
  469df0:	e593f084 	ldr	pc, [r3, #132]
  469df4:	eaffff67 	b	469b98 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x64>
  469df8:	e5943010 	ldr	r3, [r4, #16]
  469dfc:	e3a01002 	mov	r1, #2	; 0x2
  469e00:	e3a02001 	mov	r2, #1	; 0x1
  469e04:	e1a00003 	mov	r0, r3
  469e08:	e5933000 	ldr	r3, [r3]
  469e0c:	e1a0e00f 	mov	lr, pc
  469e10:	e593f084 	ldr	pc, [r3, #132]
  469e14:	eaffffe8 	b	469dbc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x288>
  469e18:	e59f0190 	ldr	r0, [pc, #400]	; 469fb0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x47c>
  469e1c:	e3a010a6 	mov	r1, #166	; 0xa6
  469e20:	e59f218c 	ldr	r2, [pc, #396]	; 469fb4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x480>
  469e24:	e59f318c 	ldr	r3, [pc, #396]	; 469fb8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x484>
  469e28:	e08f0000 	add	r0, pc, r0
  469e2c:	e08f2002 	add	r2, pc, r2
  469e30:	e08f3003 	add	r3, pc, r3
  469e34:	ebfc1d51 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469e38:	e59d3004 	ldr	r3, [sp, #4]
  469e3c:	eaffff7a 	b	469c2c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0xf8>
  469e40:	e59f0174 	ldr	r0, [pc, #372]	; 469fbc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x488>
  469e44:	e3a010a6 	mov	r1, #166	; 0xa6
  469e48:	e59f2170 	ldr	r2, [pc, #368]	; 469fc0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x48c>
  469e4c:	e59f3170 	ldr	r3, [pc, #368]	; 469fc4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x490>
  469e50:	e08f0000 	add	r0, pc, r0
  469e54:	e08f2002 	add	r2, pc, r2
  469e58:	e08f3003 	add	r3, pc, r3
  469e5c:	ebfc1d47 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469e60:	e59d3004 	ldr	r3, [sp, #4]
  469e64:	eaffffb2 	b	469d34 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x200>
  469e68:	e59f0158 	ldr	r0, [pc, #344]	; 469fc8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x494>
  469e6c:	e3a010a6 	mov	r1, #166	; 0xa6
  469e70:	e59f2154 	ldr	r2, [pc, #340]	; 469fcc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x498>
  469e74:	e59f3154 	ldr	r3, [pc, #340]	; 469fd0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x49c>
  469e78:	e08f0000 	add	r0, pc, r0
  469e7c:	e08f2002 	add	r2, pc, r2
  469e80:	e08f3003 	add	r3, pc, r3
  469e84:	ebfc1d3d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469e88:	e59d3004 	ldr	r3, [sp, #4]
  469e8c:	eaffffb0 	b	469d54 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x220>
  469e90:	e59f013c 	ldr	r0, [pc, #316]	; 469fd4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4a0>
  469e94:	e3a010a6 	mov	r1, #166	; 0xa6
  469e98:	e59f2138 	ldr	r2, [pc, #312]	; 469fd8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4a4>
  469e9c:	e59f3138 	ldr	r3, [pc, #312]	; 469fdc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4a8>
  469ea0:	e08f0000 	add	r0, pc, r0
  469ea4:	e08f2002 	add	r2, pc, r2
  469ea8:	e08f3003 	add	r3, pc, r3
  469eac:	ebfc1d33 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469eb0:	e59d3004 	ldr	r3, [sp, #4]
  469eb4:	eaffffae 	b	469d74 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x240>
  469eb8:	e59f0120 	ldr	r0, [pc, #288]	; 469fe0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4ac>
  469ebc:	e3a010a6 	mov	r1, #166	; 0xa6
  469ec0:	e59f211c 	ldr	r2, [pc, #284]	; 469fe4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4b0>
  469ec4:	e59f311c 	ldr	r3, [pc, #284]	; 469fe8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4b4>
  469ec8:	e08f0000 	add	r0, pc, r0
  469ecc:	e08f2002 	add	r2, pc, r2
  469ed0:	e08f3003 	add	r3, pc, r3
  469ed4:	ebfc1d29 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469ed8:	e59d3004 	ldr	r3, [sp, #4]
  469edc:	eaffffac 	b	469d94 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x260>
  469ee0:	e59f0104 	ldr	r0, [pc, #260]	; 469fec <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4b8>
  469ee4:	e3a010a6 	mov	r1, #166	; 0xa6
  469ee8:	e59f2100 	ldr	r2, [pc, #256]	; 469ff0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4bc>
  469eec:	e59f3100 	ldr	r3, [pc, #256]	; 469ff4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4c0>
  469ef0:	e08f0000 	add	r0, pc, r0
  469ef4:	e08f2002 	add	r2, pc, r2
  469ef8:	e08f3003 	add	r3, pc, r3
  469efc:	ebfc1d1f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469f00:	e59d3004 	ldr	r3, [sp, #4]
  469f04:	eaffff50 	b	469c4c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x118>
  469f08:	e59f00e8 	ldr	r0, [pc, #232]	; 469ff8 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4c4>
  469f0c:	e3a010a6 	mov	r1, #166	; 0xa6
  469f10:	e59f20e4 	ldr	r2, [pc, #228]	; 469ffc <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4c8>
  469f14:	e59f30e4 	ldr	r3, [pc, #228]	; 46a000 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4cc>
  469f18:	e08f0000 	add	r0, pc, r0
  469f1c:	e08f2002 	add	r2, pc, r2
  469f20:	e08f3003 	add	r3, pc, r3
  469f24:	ebfc1d15 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469f28:	e59d3004 	ldr	r3, [sp, #4]
  469f2c:	eaffff50 	b	469c74 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x140>
  469f30:	e59f00cc 	ldr	r0, [pc, #204]	; 46a004 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4d0>
  469f34:	e3a010a6 	mov	r1, #166	; 0xa6
  469f38:	e59f20c8 	ldr	r2, [pc, #200]	; 46a008 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4d4>
  469f3c:	e59f30c8 	ldr	r3, [pc, #200]	; 46a00c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4d8>
  469f40:	e08f0000 	add	r0, pc, r0
  469f44:	e08f2002 	add	r2, pc, r2
  469f48:	e08f3003 	add	r3, pc, r3
  469f4c:	ebfc1d0b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469f50:	e59d3004 	ldr	r3, [sp, #4]
  469f54:	eaffff4e 	b	469c94 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x160>
  469f58:	e59f00b0 	ldr	r0, [pc, #176]	; 46a010 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4dc>
  469f5c:	e3a010a6 	mov	r1, #166	; 0xa6
  469f60:	e59f20ac 	ldr	r2, [pc, #172]	; 46a014 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4e0>
  469f64:	e59f30ac 	ldr	r3, [pc, #172]	; 46a018 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4e4>
  469f68:	e08f0000 	add	r0, pc, r0
  469f6c:	e08f2002 	add	r2, pc, r2
  469f70:	e08f3003 	add	r3, pc, r3
  469f74:	ebfc1d01 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469f78:	e59d3004 	ldr	r3, [sp, #4]
  469f7c:	eaffff4c 	b	469cb4 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x180>
  469f80:	e59f0094 	ldr	r0, [pc, #148]	; 46a01c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4e8>
  469f84:	e3a010a6 	mov	r1, #166	; 0xa6
  469f88:	e59f2090 	ldr	r2, [pc, #144]	; 46a020 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4ec>
  469f8c:	e59f3090 	ldr	r3, [pc, #144]	; 46a024 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x4f0>
  469f90:	e08f0000 	add	r0, pc, r0
  469f94:	e08f2002 	add	r2, pc, r2
  469f98:	e08f3003 	add	r3, pc, r3
  469f9c:	ebfc1cf7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469fa0:	e59d3004 	ldr	r3, [sp, #4]
  469fa4:	eaffff18 	b	469c0c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0xd8>
  469fa8:	44fa0000 	.word	0x44fa0000
  469fac:	00a1d178 	.word	0x00a1d178
  469fb0:	008bff6c 	.word	0x008bff6c
  469fb4:	008cf8ac 	.word	0x008cf8ac
  469fb8:	008bffa0 	.word	0x008bffa0
  469fbc:	008bff44 	.word	0x008bff44
  469fc0:	008cf884 	.word	0x008cf884
  469fc4:	008bff78 	.word	0x008bff78
  469fc8:	008bff1c 	.word	0x008bff1c
  469fcc:	008cf85c 	.word	0x008cf85c
  469fd0:	008bff50 	.word	0x008bff50
  469fd4:	008bfef4 	.word	0x008bfef4
  469fd8:	008cf834 	.word	0x008cf834
  469fdc:	008bff28 	.word	0x008bff28
  469fe0:	008bfecc 	.word	0x008bfecc
  469fe4:	008cf80c 	.word	0x008cf80c
  469fe8:	008bff00 	.word	0x008bff00
  469fec:	008bfea4 	.word	0x008bfea4
  469ff0:	008cf7e4 	.word	0x008cf7e4
  469ff4:	008bfed8 	.word	0x008bfed8
  469ff8:	008bfe7c 	.word	0x008bfe7c
  469ffc:	008cf7bc 	.word	0x008cf7bc
  46a000:	008bfeb0 	.word	0x008bfeb0
  46a004:	008bfe54 	.word	0x008bfe54
  46a008:	008cf794 	.word	0x008cf794
  46a00c:	008bfe88 	.word	0x008bfe88
  46a010:	008bfe2c 	.word	0x008bfe2c
  46a014:	008cf76c 	.word	0x008cf76c
  46a018:	008bfe60 	.word	0x008bfe60
  46a01c:	008bfe04 	.word	0x008bfe04
  46a020:	008cf744 	.word	0x008cf744
  46a024:	008bfe38 	.word	0x008bfe38
