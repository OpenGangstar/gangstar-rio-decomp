/* _ZN8Airplane13grabSceneNodeEiPPPvb
 * Airplane::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23479
 * Address: 0x004cfd58  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 23479
 * Status: analysis listing
 */

004cfd58 <_ZN8Airplane13grabSceneNodeEiPPPvb>:
  4cfd58:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4cfd5c:	e3510000 	cmp	r1, #0	; 0x0
  4cfd60:	e24dd014 	sub	sp, sp, #20	; 0x14
  4cfd64:	03a01020 	moveq	r1, #32	; 0x20
  4cfd68:	e28d2008 	add	r2, sp, #8	; 0x8
  4cfd6c:	e1a04000 	mov	r4, r0
  4cfd70:	eb052fef 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4cfd74:	e59d2008 	ldr	r2, [sp, #8]
  4cfd78:	e59432e0 	ldr	r3, [r4, #736]
  4cfd7c:	e5922064 	ldr	r2, [r2, #100]
  4cfd80:	e5832000 	str	r2, [r3]
  4cfd84:	e59d2008 	ldr	r2, [sp, #8]
  4cfd88:	e59432e0 	ldr	r3, [r4, #736]
  4cfd8c:	e5922068 	ldr	r2, [r2, #104]
  4cfd90:	e5832050 	str	r2, [r3, #80]
  4cfd94:	e59d2008 	ldr	r2, [sp, #8]
  4cfd98:	e59432e0 	ldr	r3, [r4, #736]
  4cfd9c:	e592206c 	ldr	r2, [r2, #108]
  4cfda0:	e58320a0 	str	r2, [r3, #160]
  4cfda4:	e59d2008 	ldr	r2, [sp, #8]
  4cfda8:	e59432e0 	ldr	r3, [r4, #736]
  4cfdac:	e5922070 	ldr	r2, [r2, #112]
  4cfdb0:	e58320f0 	str	r2, [r3, #240]
  4cfdb4:	e59d3008 	ldr	r3, [sp, #8]
  4cfdb8:	e59422e0 	ldr	r2, [r4, #736]
  4cfdbc:	e5931060 	ldr	r1, [r3, #96]
  4cfdc0:	e1a06000 	mov	r6, r0
  4cfdc4:	e5841154 	str	r1, [r4, #340]
  4cfdc8:	e5933074 	ldr	r3, [r3, #116]
  4cfdcc:	e5843150 	str	r3, [r4, #336]
  4cfdd0:	e5923000 	ldr	r3, [r2]
  4cfdd4:	e1a00003 	mov	r0, r3
  4cfdd8:	e5933000 	ldr	r3, [r3]
  4cfddc:	e1a0e00f 	mov	lr, pc
  4cfde0:	e593f044 	ldr	pc, [r3, #68]
  4cfde4:	e59d2008 	ldr	r2, [sp, #8]
  4cfde8:	edd07a01 	flds	s15, [r0, #4]
  4cfdec:	ed907a04 	flds	s14, [r0, #16]
  4cfdf0:	ee377a67 	fsubs	s14, s14, s15
  4cfdf4:	eef67a00 	fconsts	s15, #96
  4cfdf8:	ee677a27 	fmuls	s15, s14, s15
  4cfdfc:	eefc7ae7 	ftouizs	s15, s15
  4cfe00:	ee173a90 	fmrs	r3, s15
  4cfe04:	e5843488 	str	r3, [r4, #1160]
  4cfe08:	e5923078 	ldr	r3, [r2, #120]
  4cfe0c:	e3530000 	cmp	r3, #0	; 0x0
  4cfe10:	e584309c 	str	r3, [r4, #156]
  4cfe14:	0a00000d 	beq	4cfe50 <_ZN8Airplane13grabSceneNodeEiPPPvb+0xf8>
  4cfe18:	e28d5004 	add	r5, sp, #4	; 0x4
  4cfe1c:	e1a01003 	mov	r1, r3
  4cfe20:	e1a00005 	mov	r0, r5
  4cfe24:	e5933000 	ldr	r3, [r3]
  4cfe28:	e1a0e00f 	mov	lr, pc
  4cfe2c:	e593f0f8 	ldr	pc, [r3, #248]
  4cfe30:	e28400a0 	add	r0, r4, #160	; 0xa0
  4cfe34:	e1a01005 	mov	r1, r5
  4cfe38:	ebfc4e09 	bl	3e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  4cfe3c:	e59d0004 	ldr	r0, [sp, #4]
  4cfe40:	e3500000 	cmp	r0, #0	; 0x0
  4cfe44:	0a000000 	beq	4cfe4c <_ZN8Airplane13grabSceneNodeEiPPPvb+0xf4>
  4cfe48:	ebfae5e3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cfe4c:	e59d2008 	ldr	r2, [sp, #8]
  4cfe50:	e592307c 	ldr	r3, [r2, #124]
  4cfe54:	e1a0000d 	mov	r0, sp
  4cfe58:	e59f10a8 	ldr	r1, [pc, #168]	; 4cff08 <_ZN8Airplane13grabSceneNodeEiPPPvb+0x1b0>
  4cfe5c:	e28d200c 	add	r2, sp, #12	; 0xc
  4cfe60:	e5947024 	ldr	r7, [r4, #36]
  4cfe64:	e584395c 	str	r3, [r4, #2396]
  4cfe68:	e08f1001 	add	r1, pc, r1
  4cfe6c:	ebfc9475 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4cfe70:	e1a00007 	mov	r0, r7
  4cfe74:	e1a0100d 	mov	r1, sp
  4cfe78:	e3a02000 	mov	r2, #0	; 0x0
  4cfe7c:	ebfb660e 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4cfe80:	e59d5000 	ldr	r5, [sp]
  4cfe84:	e59f3080 	ldr	r3, [pc, #128]	; 4cff0c <_ZN8Airplane13grabSceneNodeEiPPPvb+0x1b4>
  4cfe88:	e245500c 	sub	r5, r5, #12	; 0xc
  4cfe8c:	e79f3003 	ldr	r3, [pc, r3]
  4cfe90:	e1550003 	cmp	r5, r3
  4cfe94:	1a000012 	bne	4cfee4 <_ZN8Airplane13grabSceneNodeEiPPPvb+0x18c>
  4cfe98:	e3a01000 	mov	r1, #0	; 0x0
  4cfe9c:	e1a00004 	mov	r0, r4
  4cfea0:	eb0554c8 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  4cfea4:	e1a00004 	mov	r0, r4
  4cfea8:	e3a01001 	mov	r1, #1	; 0x1
  4cfeac:	eb0554c9 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4cfeb0:	e1a00004 	mov	r0, r4
  4cfeb4:	e3a01000 	mov	r1, #0	; 0x0
  4cfeb8:	eb055152 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4cfebc:	e5943008 	ldr	r3, [r4, #8]
  4cfec0:	e3130001 	tst	r3, #1	; 0x1
  4cfec4:	0a000003 	beq	4cfed8 <_ZN8Airplane13grabSceneNodeEiPPPvb+0x180>
  4cfec8:	e1a00004 	mov	r0, r4
  4cfecc:	e5943000 	ldr	r3, [r4]
  4cfed0:	e1a0e00f 	mov	lr, pc
  4cfed4:	e593f138 	ldr	pc, [r3, #312]
  4cfed8:	e1a00006 	mov	r0, r6
  4cfedc:	e28dd014 	add	sp, sp, #20	; 0x14
  4cfee0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4cfee4:	e2850008 	add	r0, r5, #8	; 0x8
  4cfee8:	e3e01000 	mvn	r1, #0	; 0x0
  4cfeec:	eb1ecffb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4cfef0:	e3500000 	cmp	r0, #0	; 0x0
  4cfef4:	caffffe7 	bgt	4cfe98 <_ZN8Airplane13grabSceneNodeEiPPPvb+0x140>
  4cfef8:	e1a00005 	mov	r0, r5
  4cfefc:	e3a01000 	mov	r1, #0	; 0x0
  4cff00:	ebfaf11e 	bl	38c380 <_Z10CustomFreePvi>
  4cff04:	eaffffe3 	b	4cfe98 <_ZN8Airplane13grabSceneNodeEiPPPvb+0x140>
  4cff08:	008735b4 	.word	0x008735b4
  4cff0c:	009b97d0 	.word	0x009b97d0
