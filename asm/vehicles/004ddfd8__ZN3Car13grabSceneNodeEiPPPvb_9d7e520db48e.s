/* _ZN3Car13grabSceneNodeEiPPPvb
 * Car::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34277
 * Address: 0x004ddfd8  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 34277
 * Status: analysis listing
 */

004ddfd8 <_ZN3Car13grabSceneNodeEiPPPvb>:
  4ddfd8:	e92d4070 	push	{r4, r5, r6, lr}
  4ddfdc:	e3510000 	cmp	r1, #0	; 0x0
  4ddfe0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4ddfe4:	03a01021 	moveq	r1, #33	; 0x21
  4ddfe8:	e28d2004 	add	r2, sp, #4	; 0x4
  4ddfec:	e1a04000 	mov	r4, r0
  4ddff0:	eb04f74f 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4ddff4:	e59d2004 	ldr	r2, [sp, #4]
  4ddff8:	e59432e0 	ldr	r3, [r4, #736]
  4ddffc:	e5922060 	ldr	r2, [r2, #96]
  4de000:	e5832000 	str	r2, [r3]
  4de004:	e59d2004 	ldr	r2, [sp, #4]
  4de008:	e59432e0 	ldr	r3, [r4, #736]
  4de00c:	e5922064 	ldr	r2, [r2, #100]
  4de010:	e5832050 	str	r2, [r3, #80]
  4de014:	e59d2004 	ldr	r2, [sp, #4]
  4de018:	e59432e0 	ldr	r3, [r4, #736]
  4de01c:	e5922068 	ldr	r2, [r2, #104]
  4de020:	e58320a0 	str	r2, [r3, #160]
  4de024:	e59d2004 	ldr	r2, [sp, #4]
  4de028:	e59432e0 	ldr	r3, [r4, #736]
  4de02c:	e592206c 	ldr	r2, [r2, #108]
  4de030:	e58320f0 	str	r2, [r3, #240]
  4de034:	e59d3004 	ldr	r3, [sp, #4]
  4de038:	e59422e0 	ldr	r2, [r4, #736]
  4de03c:	e5931070 	ldr	r1, [r3, #112]
  4de040:	e1a06000 	mov	r6, r0
  4de044:	e5841154 	str	r1, [r4, #340]
  4de048:	e5933074 	ldr	r3, [r3, #116]
  4de04c:	e5843150 	str	r3, [r4, #336]
  4de050:	e5923000 	ldr	r3, [r2]
  4de054:	e1a00003 	mov	r0, r3
  4de058:	e5933000 	ldr	r3, [r3]
  4de05c:	e1a0e00f 	mov	lr, pc
  4de060:	e593f044 	ldr	pc, [r3, #68]
  4de064:	e59d2004 	ldr	r2, [sp, #4]
  4de068:	edd07a01 	flds	s15, [r0, #4]
  4de06c:	ed907a04 	flds	s14, [r0, #16]
  4de070:	ee377a67 	fsubs	s14, s14, s15
  4de074:	eef67a00 	fconsts	s15, #96
  4de078:	ee677a27 	fmuls	s15, s14, s15
  4de07c:	eefc7ae7 	ftouizs	s15, s15
  4de080:	ee173a90 	fmrs	r3, s15
  4de084:	e5843488 	str	r3, [r4, #1160]
  4de088:	e592307c 	ldr	r3, [r2, #124]
  4de08c:	e3530000 	cmp	r3, #0	; 0x0
  4de090:	e584309c 	str	r3, [r4, #156]
  4de094:	0a00000d 	beq	4de0d0 <_ZN3Car13grabSceneNodeEiPPPvb+0xf8>
  4de098:	e1a01003 	mov	r1, r3
  4de09c:	e1a0000d 	mov	r0, sp
  4de0a0:	e5933000 	ldr	r3, [r3]
  4de0a4:	e1a0500d 	mov	r5, sp
  4de0a8:	e1a0e00f 	mov	lr, pc
  4de0ac:	e593f0f8 	ldr	pc, [r3, #248]
  4de0b0:	e28400a0 	add	r0, r4, #160	; 0xa0
  4de0b4:	e1a0100d 	mov	r1, sp
  4de0b8:	ebfc1569 	bl	3e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  4de0bc:	e59d0000 	ldr	r0, [sp]
  4de0c0:	e3500000 	cmp	r0, #0	; 0x0
  4de0c4:	0a000000 	beq	4de0cc <_ZN3Car13grabSceneNodeEiPPPvb+0xf4>
  4de0c8:	ebfaad43 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de0cc:	e59d2004 	ldr	r2, [sp, #4]
  4de0d0:	e5923080 	ldr	r3, [r2, #128]
  4de0d4:	e584381c 	str	r3, [r4, #2076]
  4de0d8:	eb107366 	bl	8fae78 <_ZN3glf6Thread7sIsMainEv>
  4de0dc:	e3500000 	cmp	r0, #0	; 0x0
  4de0e0:	1a000012 	bne	4de130 <_ZN3Car13grabSceneNodeEiPPPvb+0x158>
  4de0e4:	e3a01000 	mov	r1, #0	; 0x0
  4de0e8:	e1a00004 	mov	r0, r4
  4de0ec:	eb051c35 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  4de0f0:	e1a00004 	mov	r0, r4
  4de0f4:	e3a01001 	mov	r1, #1	; 0x1
  4de0f8:	eb051c36 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4de0fc:	e1a00004 	mov	r0, r4
  4de100:	e3a01000 	mov	r1, #0	; 0x0
  4de104:	eb0518bf 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4de108:	e5943008 	ldr	r3, [r4, #8]
  4de10c:	e3130001 	tst	r3, #1	; 0x1
  4de110:	0a000003 	beq	4de124 <_ZN3Car13grabSceneNodeEiPPPvb+0x14c>
  4de114:	e1a00004 	mov	r0, r4
  4de118:	e5943000 	ldr	r3, [r4]
  4de11c:	e1a0e00f 	mov	lr, pc
  4de120:	e593f138 	ldr	pc, [r3, #312]
  4de124:	e1a00006 	mov	r0, r6
  4de128:	e28dd008 	add	sp, sp, #8	; 0x8
  4de12c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4de130:	e1a00004 	mov	r0, r4
  4de134:	e3a01000 	mov	r1, #0	; 0x0
  4de138:	eb000000 	bl	4de140 <_ZN3Car8PostLoadEb>
  4de13c:	eaffffe8 	b	4de0e4 <_ZN3Car13grabSceneNodeEiPPPvb+0x10c>
