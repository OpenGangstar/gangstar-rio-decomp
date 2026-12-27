/* _ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb
 * PhysicAttributes::GetHeight(int, glitch::core::vector3d<float> const&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17736
 * Address: 0x003d7d3c  Size: 0x574
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 17736
 * Status: analysis listing
 */

003d7d3c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>:
  3d7d3c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d7d40:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  3d7d44:	e3a08f9a 	mov	r8, #616	; 0x268
  3d7d48:	ed92aa00 	flds	s20, [r2]
  3d7d4c:	e1a0a001 	mov	sl, r1
  3d7d50:	e5907094 	ldr	r7, [r0, #148]
  3d7d54:	e0080198 	mul	r8, r8, r1
  3d7d58:	edd2aa01 	flds	s21, [r2, #4]
  3d7d5c:	e59f153c 	ldr	r1, [pc, #1340]	; 3d82a0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x564>
  3d7d60:	e24dd064 	sub	sp, sp, #100	; 0x64
  3d7d64:	e59f5538 	ldr	r5, [pc, #1336]	; 3d82a4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x568>
  3d7d68:	e1a09000 	mov	r9, r0
  3d7d6c:	e1a0b003 	mov	fp, r3
  3d7d70:	e58d1028 	str	r1, [sp, #40]
  3d7d74:	e0874008 	add	r4, r7, r8
  3d7d78:	edd48a01 	flds	s17, [r4, #4]
  3d7d7c:	ed948a02 	flds	s16, [r4, #8]
  3d7d80:	ed949a05 	flds	s18, [r4, #20]
  3d7d84:	ee7a7a68 	fsubs	s15, s20, s17
  3d7d88:	edd49a04 	flds	s19, [r4, #16]
  3d7d8c:	e1d400b2 	ldrh	r0, [r4, #2]
  3d7d90:	e08f5005 	add	r5, pc, r5
  3d7d94:	e197c0b8 	ldrh	ip, [r7, r8]
  3d7d98:	e1a06002 	mov	r6, r2
  3d7d9c:	e5d42002 	ldrb	r2, [r4, #2]
  3d7da0:	e7953001 	ldr	r3, [r5, r1]
  3d7da4:	e1a001a0 	lsr	r0, r0, #3
  3d7da8:	ed94da03 	flds	s26, [r4, #12]
  3d7dac:	edd4da06 	flds	s27, [r4, #24]
  3d7db0:	e0800180 	add	r0, r0, r0, lsl #3
  3d7db4:	e58dc024 	str	ip, [sp, #36]
  3d7db8:	e593100c 	ldr	r1, [r3, #12]
  3d7dbc:	e2022007 	and	r2, r2, #7	; 0x7
  3d7dc0:	edd4ba07 	flds	s23, [r4, #28]
  3d7dc4:	e593302c 	ldr	r3, [r3, #44]
  3d7dc8:	e0810100 	add	r0, r1, r0, lsl #2
  3d7dcc:	e59d1024 	ldr	r1, [sp, #36]
  3d7dd0:	ee39ca48 	fsubs	s24, s18, s16
  3d7dd4:	e1a0c282 	lsl	ip, r2, #5
  3d7dd8:	e1a010a1 	lsr	r1, r1, #1
  3d7ddc:	e04c2102 	sub	r2, ip, r2, lsl #2
  3d7de0:	e58d102c 	str	r1, [sp, #44]
  3d7de4:	ed94ba08 	flds	s22, [r4, #32]
  3d7de8:	e590c008 	ldr	ip, [r0, #8]
  3d7dec:	e5dd10c0 	ldrb	r1, [sp, #192]
  3d7df0:	e59f04b0 	ldr	r0, [pc, #1200]	; 3d82a8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x56c>
  3d7df4:	e58d1024 	str	r1, [sp, #36]
  3d7df8:	ed94ea09 	flds	s28, [r4, #36]
  3d7dfc:	e79c2002 	ldr	r2, [ip, r2]
  3d7e00:	ee677a8c 	fmuls	s15, s15, s24
  3d7e04:	e59dc02c 	ldr	ip, [sp, #44]
  3d7e08:	e7950000 	ldr	r0, [r5, r0]
  3d7e0c:	e082128c 	add	r1, r2, ip, lsl #5
  3d7e10:	e1d000b0 	ldrh	r0, [r0]
  3d7e14:	e5912014 	ldr	r2, [r1, #20]
  3d7e18:	e1a02082 	lsl	r2, r2, #1
  3d7e1c:	e19310b2 	ldrh	r1, [r3, r2]
  3d7e20:	ee3a7ac8 	fsubs	s14, s21, s16
  3d7e24:	e7cf1310 	bfi	r1, r0, #6, #10
  3d7e28:	e18310b2 	strh	r1, [r3, r2]
  3d7e2c:	ee79cae8 	fsubs	s25, s19, s17
  3d7e30:	ee577a2c 	fmscs	s15, s14, s25
  3d7e34:	eef57ac0 	fcmpezs	s15
  3d7e38:	eef1fa10 	fmstat
  3d7e3c:	5a000030 	bpl	3d7f04 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1c8>
  3d7e40:	e35b0000 	cmp	fp, #0	; 0x0
  3d7e44:	1a0000fc 	bne	3d823c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x500>
  3d7e48:	e59de028 	ldr	lr, [sp, #40]
  3d7e4c:	e28dc060 	add	ip, sp, #96	; 0x60
  3d7e50:	e5d41002 	ldrb	r1, [r4, #2]
  3d7e54:	e1a00009 	mov	r0, r9
  3d7e58:	e1d430b2 	ldrh	r3, [r4, #2]
  3d7e5c:	e795200e 	ldr	r2, [r5, lr]
  3d7e60:	e58d1034 	str	r1, [sp, #52]
  3d7e64:	e1a0100a 	mov	r1, sl
  3d7e68:	e197e0b8 	ldrh	lr, [r7, r8]
  3d7e6c:	e1a031a3 	lsr	r3, r3, #3
  3d7e70:	e592200c 	ldr	r2, [r2, #12]
  3d7e74:	e0833183 	add	r3, r3, r3, lsl #3
  3d7e78:	e58d301c 	str	r3, [sp, #28]
  3d7e7c:	e58de030 	str	lr, [sp, #48]
  3d7e80:	e1a03004 	mov	r3, r4
  3d7e84:	e58d202c 	str	r2, [sp, #44]
  3d7e88:	e59d2034 	ldr	r2, [sp, #52]
  3d7e8c:	e2022007 	and	r2, r2, #7	; 0x7
  3d7e90:	e58d2014 	str	r2, [sp, #20]
  3d7e94:	e1a0e282 	lsl	lr, r2, #5
  3d7e98:	e59d2030 	ldr	r2, [sp, #48]
  3d7e9c:	e58de034 	str	lr, [sp, #52]
  3d7ea0:	e59de02c 	ldr	lr, [sp, #44]
  3d7ea4:	e1a020a2 	lsr	r2, r2, #1
  3d7ea8:	e58d2030 	str	r2, [sp, #48]
  3d7eac:	e59d201c 	ldr	r2, [sp, #28]
  3d7eb0:	e08ee102 	add	lr, lr, r2, lsl #2
  3d7eb4:	e59d2014 	ldr	r2, [sp, #20]
  3d7eb8:	e58de02c 	str	lr, [sp, #44]
  3d7ebc:	e59de034 	ldr	lr, [sp, #52]
  3d7ec0:	e04ee102 	sub	lr, lr, r2, lsl #2
  3d7ec4:	e58de034 	str	lr, [sp, #52]
  3d7ec8:	e59de02c 	ldr	lr, [sp, #44]
  3d7ecc:	e59e2008 	ldr	r2, [lr, #8]
  3d7ed0:	e59de034 	ldr	lr, [sp, #52]
  3d7ed4:	e792200e 	ldr	r2, [r2, lr]
  3d7ed8:	e59de030 	ldr	lr, [sp, #48]
  3d7edc:	e792228e 	ldr	r2, [r2, lr, lsl #5]
  3d7ee0:	e88d0840 	stm	sp, {r6, fp}
  3d7ee4:	e52c2004 	str	r2, [ip, #-4]!
  3d7ee8:	e1a0200c 	mov	r2, ip
  3d7eec:	ebfffe15 	bl	3d7748 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb>
  3d7ef0:	eddf7ae9 	flds	s15, [pc, #932]
  3d7ef4:	ee050a10 	fmsr	s10, r0
  3d7ef8:	eeb45a67 	fcmps	s10, s15
  3d7efc:	eef1fa10 	fmstat
  3d7f00:	1a0000aa 	bne	3d81b0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x474>
  3d7f04:	ee3a7a69 	fsubs	s14, s20, s19
  3d7f08:	ee7b7a49 	fsubs	s15, s22, s18
  3d7f0c:	ee677a27 	fmuls	s15, s14, s15
  3d7f10:	ee3a9ac9 	fsubs	s18, s21, s18
  3d7f14:	ee7b9ae9 	fsubs	s19, s23, s19
  3d7f18:	ee597a29 	fmscs	s15, s18, s19
  3d7f1c:	eef57ac0 	fcmpezs	s15
  3d7f20:	eef1fa10 	fmstat
  3d7f24:	5a000031 	bpl	3d7ff0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x2b4>
  3d7f28:	e35b0000 	cmp	fp, #0	; 0x0
  3d7f2c:	1a0000ca 	bne	3d825c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x520>
  3d7f30:	e59d1028 	ldr	r1, [sp, #40]
  3d7f34:	e28dc060 	add	ip, sp, #96	; 0x60
  3d7f38:	e5d4e002 	ldrb	lr, [r4, #2]
  3d7f3c:	e1a00009 	mov	r0, r9
  3d7f40:	e1d430b2 	ldrh	r3, [r4, #2]
  3d7f44:	e7952001 	ldr	r2, [r5, r1]
  3d7f48:	e1a0100a 	mov	r1, sl
  3d7f4c:	e58de034 	str	lr, [sp, #52]
  3d7f50:	e197e0b8 	ldrh	lr, [r7, r8]
  3d7f54:	e1a031a3 	lsr	r3, r3, #3
  3d7f58:	e592200c 	ldr	r2, [r2, #12]
  3d7f5c:	e0833183 	add	r3, r3, r3, lsl #3
  3d7f60:	e58d301c 	str	r3, [sp, #28]
  3d7f64:	e58de030 	str	lr, [sp, #48]
  3d7f68:	e1a03004 	mov	r3, r4
  3d7f6c:	e58d202c 	str	r2, [sp, #44]
  3d7f70:	e59d2034 	ldr	r2, [sp, #52]
  3d7f74:	e2022007 	and	r2, r2, #7	; 0x7
  3d7f78:	e58d2014 	str	r2, [sp, #20]
  3d7f7c:	e1a0e282 	lsl	lr, r2, #5
  3d7f80:	e59d2030 	ldr	r2, [sp, #48]
  3d7f84:	e58de034 	str	lr, [sp, #52]
  3d7f88:	e59de02c 	ldr	lr, [sp, #44]
  3d7f8c:	e1a020a2 	lsr	r2, r2, #1
  3d7f90:	e58d2030 	str	r2, [sp, #48]
  3d7f94:	e59d201c 	ldr	r2, [sp, #28]
  3d7f98:	e08ee102 	add	lr, lr, r2, lsl #2
  3d7f9c:	e59d2014 	ldr	r2, [sp, #20]
  3d7fa0:	e58de02c 	str	lr, [sp, #44]
  3d7fa4:	e59de034 	ldr	lr, [sp, #52]
  3d7fa8:	e04ee102 	sub	lr, lr, r2, lsl #2
  3d7fac:	e58de034 	str	lr, [sp, #52]
  3d7fb0:	e59de02c 	ldr	lr, [sp, #44]
  3d7fb4:	e59e2008 	ldr	r2, [lr, #8]
  3d7fb8:	e59de034 	ldr	lr, [sp, #52]
  3d7fbc:	e792200e 	ldr	r2, [r2, lr]
  3d7fc0:	e59de030 	ldr	lr, [sp, #48]
  3d7fc4:	e082228e 	add	r2, r2, lr, lsl #5
  3d7fc8:	e5922004 	ldr	r2, [r2, #4]
  3d7fcc:	e88d0840 	stm	sp, {r6, fp}
  3d7fd0:	e52c2008 	str	r2, [ip, #-8]!
  3d7fd4:	e1a0200c 	mov	r2, ip
  3d7fd8:	ebfffdda 	bl	3d7748 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb>
  3d7fdc:	eddf7aae 	flds	s15, [pc, #696]
  3d7fe0:	ee050a10 	fmsr	s10, r0
  3d7fe4:	eeb45a67 	fcmps	s10, s15
  3d7fe8:	eef1fa10 	fmstat
  3d7fec:	1a00006f 	bne	3d81b0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x474>
  3d7ff0:	ee3aaa6b 	fsubs	s20, s20, s23
  3d7ff4:	ee388a4b 	fsubs	s16, s16, s22
  3d7ff8:	ee6a7a08 	fmuls	s15, s20, s16
  3d7ffc:	ee7aaacb 	fsubs	s21, s21, s22
  3d8000:	ee788aeb 	fsubs	s17, s17, s23
  3d8004:	ee5a7aa8 	fmscs	s15, s21, s17
  3d8008:	eef57ac0 	fcmpezs	s15
  3d800c:	eef1fa10 	fmstat
  3d8010:	5a00001e 	bpl	3d8090 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x354>
  3d8014:	e35b0000 	cmp	fp, #0	; 0x0
  3d8018:	1a000097 	bne	3d827c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x540>
  3d801c:	e59d1028 	ldr	r1, [sp, #40]
  3d8020:	e28d2060 	add	r2, sp, #96	; 0x60
  3d8024:	e1d430b2 	ldrh	r3, [r4, #2]
  3d8028:	e1a00009 	mov	r0, r9
  3d802c:	e5d4e002 	ldrb	lr, [r4, #2]
  3d8030:	e795c001 	ldr	ip, [r5, r1]
  3d8034:	e1a0100a 	mov	r1, sl
  3d8038:	e1a031a3 	lsr	r3, r3, #3
  3d803c:	e19780b8 	ldrh	r8, [r7, r8]
  3d8040:	e59c700c 	ldr	r7, [ip, #12]
  3d8044:	e20ec007 	and	ip, lr, #7	; 0x7
  3d8048:	e083e183 	add	lr, r3, r3, lsl #3
  3d804c:	e1a080a8 	lsr	r8, r8, #1
  3d8050:	e1a0528c 	lsl	r5, ip, #5
  3d8054:	e1a03004 	mov	r3, r4
  3d8058:	e087710e 	add	r7, r7, lr, lsl #2
  3d805c:	e045e10c 	sub	lr, r5, ip, lsl #2
  3d8060:	e597c008 	ldr	ip, [r7, #8]
  3d8064:	e79cc00e 	ldr	ip, [ip, lr]
  3d8068:	e08c8288 	add	r8, ip, r8, lsl #5
  3d806c:	e598c008 	ldr	ip, [r8, #8]
  3d8070:	e88d0840 	stm	sp, {r6, fp}
  3d8074:	e522c00c 	str	ip, [r2, #-12]!
  3d8078:	ebfffdb2 	bl	3d7748 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb>
  3d807c:	eddf7a86 	flds	s15, [pc, #536]
  3d8080:	ee050a10 	fmsr	s10, r0
  3d8084:	eeb45a67 	fcmps	s10, s15
  3d8088:	eef1fa10 	fmstat
  3d808c:	1a000047 	bne	3d81b0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x474>
  3d8090:	ee6c7a28 	fmuls	s15, s24, s17
  3d8094:	edd46a04 	flds	s13, [r4, #16]
  3d8098:	ed947a05 	flds	s14, [r4, #20]
  3d809c:	ed945a07 	flds	s10, [r4, #28]
  3d80a0:	edd63a01 	flds	s7, [r6, #4]
  3d80a4:	ed964a00 	flds	s8, [r6]
  3d80a8:	edd45a08 	flds	s11, [r4, #32]
  3d80ac:	ed942a02 	flds	s4, [r4, #8]
  3d80b0:	edd41a01 	flds	s3, [r4, #4]
  3d80b4:	ee487a6c 	fnmacs	s15, s16, s25
  3d80b8:	eeb76a00 	fconsts	s12, #112
  3d80bc:	ee762ac5 	fsubs	s5, s13, s10
  3d80c0:	ee333ac7 	fsubs	s6, s7, s14
  3d80c4:	eec64a27 	fdivs	s9, s12, s15
  3d80c8:	ee627a83 	fmuls	s15, s5, s6
  3d80cc:	ee742a66 	fsubs	s5, s8, s13
  3d80d0:	ee373a65 	fsubs	s6, s14, s11
  3d80d4:	ee527a83 	fmscs	s15, s5, s6
  3d80d8:	ee677aa4 	fmuls	s15, s15, s9
  3d80dc:	eef57ac0 	fcmpezs	s15
  3d80e0:	eef1fa10 	fmstat
  3d80e4:	5a000034 	bpl	3d81bc <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x480>
  3d80e8:	e35a0000 	cmp	sl, #0	; 0x0
  3d80ec:	0a000002 	beq	3d80fc <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3c0>
  3d80f0:	e59d1024 	ldr	r1, [sp, #36]
  3d80f4:	e3510000 	cmp	r1, #0	; 0x0
  3d80f8:	1a00002a 	bne	3d81a8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x46c>
  3d80fc:	ed946a03 	flds	s12, [r4, #12]
  3d8100:	edd47a06 	flds	s15, [r4, #24]
  3d8104:	ee766aa1 	fadds	s13, s13, s3
  3d8108:	e3002000 	movw	r2, #0	; 0x0
  3d810c:	e28d1038 	add	r1, sp, #56	; 0x38
  3d8110:	e28d0044 	add	r0, sp, #68	; 0x44
  3d8114:	e3442040 	movt	r2, #16448	; 0x4040
  3d8118:	ee767a27 	fadds	s15, s12, s15
  3d811c:	edcd6a0e 	fsts	s13, [sp, #56]
  3d8120:	ee377a02 	fadds	s14, s14, s4
  3d8124:	edcd7a10 	fsts	s15, [sp, #64]
  3d8128:	ed8d7a0f 	fsts	s14, [sp, #60]
  3d812c:	edd41a07 	flds	s3, [r4, #28]
  3d8130:	ee766aa1 	fadds	s13, s13, s3
  3d8134:	edcd6a0e 	fsts	s13, [sp, #56]
  3d8138:	ed942a08 	flds	s4, [r4, #32]
  3d813c:	ee377a02 	fadds	s14, s14, s4
  3d8140:	ed8d7a0f 	fsts	s14, [sp, #60]
  3d8144:	ed947a09 	flds	s14, [r4, #36]
  3d8148:	ee777a87 	fadds	s15, s15, s14
  3d814c:	edcd7a10 	fsts	s15, [sp, #64]
  3d8150:	eb007954 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3d8154:	ed9d6a12 	flds	s12, [sp, #72]
  3d8158:	eeb76ac6 	fcvtds	d6, s12
  3d815c:	ed9d7a13 	flds	s14, [sp, #76]
  3d8160:	e59f0144 	ldr	r0, [pc, #324]	; 3d82ac <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x570>
  3d8164:	e08f0000 	add	r0, pc, r0
  3d8168:	ed8d6b00 	vstr	d6, [sp]
  3d816c:	eddd6a11 	flds	s13, [sp, #68]
  3d8170:	eeb75ae6 	fcvtds	d5, s13
  3d8174:	eeb77ac7 	fcvtds	d7, s14
  3d8178:	ec532b15 	vmov	r2, r3, d5
  3d817c:	ed8d7b02 	vstr	d7, [sp, #8]
  3d8180:	eb14b360 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3d8184:	e28dc060 	add	ip, sp, #96	; 0x60
  3d8188:	e3a0e000 	mov	lr, #0	; 0x0
  3d818c:	e1a00009 	mov	r0, r9
  3d8190:	e1a01006 	mov	r1, r6
  3d8194:	e52ce010 	str	lr, [ip, #-16]!
  3d8198:	e1a02004 	mov	r2, r4
  3d819c:	e3a03000 	mov	r3, #0	; 0x0
  3d81a0:	e58dc000 	str	ip, [sp]
  3d81a4:	eb000183 	bl	3d87b8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi>
  3d81a8:	e30203f0 	movw	r0, #9200	; 0x23f0
  3d81ac:	e3440974 	movt	r0, #18804	; 0x4974
  3d81b0:	e28dd064 	add	sp, sp, #100	; 0x64
  3d81b4:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  3d81b8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d81bc:	eef47ac6 	fcmpes	s15, s12
  3d81c0:	eef1fa10 	fmstat
  3d81c4:	caffffc7 	bgt	3d80e8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>
  3d81c8:	ee733ae5 	fsubs	s7, s7, s11
  3d81cc:	ee353a61 	fsubs	s6, s10, s3
  3d81d0:	ee633a23 	fmuls	s7, s6, s7
  3d81d4:	ee755ac2 	fsubs	s11, s11, s4
  3d81d8:	ee345a45 	fsubs	s10, s8, s10
  3d81dc:	ee553a25 	fmscs	s7, s10, s11
  3d81e0:	ee635aa4 	fmuls	s11, s7, s9
  3d81e4:	eef55ac0 	fcmpezs	s11
  3d81e8:	eef1fa10 	fmstat
  3d81ec:	4affffbd 	bmi	3d80e8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>
  3d81f0:	eef45ac6 	fcmpes	s11, s12
  3d81f4:	eef1fa10 	fmstat
  3d81f8:	caffffba 	bgt	3d80e8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>
  3d81fc:	ee365a65 	fsubs	s10, s12, s11
  3d8200:	ee757a67 	fsubs	s15, s10, s15
  3d8204:	eef57ac0 	fcmpezs	s15
  3d8208:	eef1fa10 	fmstat
  3d820c:	4affffb5 	bmi	3d80e8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>
  3d8210:	eef47ac6 	fcmpes	s15, s12
  3d8214:	eef1fa10 	fmstat
  3d8218:	caffffb2 	bgt	3d80e8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>
  3d821c:	ee7ddacd 	fsubs	s27, s27, s26
  3d8220:	e594000c 	ldr	r0, [r4, #12]
  3d8224:	ee070a10 	fmsr	s14, r0
  3d8228:	ee057aad 	fmacs	s14, s11, s27
  3d822c:	ee3dda4e 	fsubs	s26, s26, s28
  3d8230:	ee077acd 	fnmacs	s14, s15, s26
  3d8234:	ee170a10 	fmrs	r0, s14
  3d8238:	eaffffdc 	b	3d81b0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x474>
  3d823c:	e2840038 	add	r0, r4, #56	; 0x38
  3d8240:	e1a01006 	mov	r1, r6
  3d8244:	e2842004 	add	r2, r4, #4	; 0x4
  3d8248:	e2843010 	add	r3, r4, #16	; 0x10
  3d824c:	eb000447 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d8250:	e3500000 	cmp	r0, #0	; 0x0
  3d8254:	0affff2a 	beq	3d7f04 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1c8>
  3d8258:	eafffefa 	b	3d7e48 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x10c>
  3d825c:	e2840038 	add	r0, r4, #56	; 0x38
  3d8260:	e1a01006 	mov	r1, r6
  3d8264:	e2842010 	add	r2, r4, #16	; 0x10
  3d8268:	e284301c 	add	r3, r4, #28	; 0x1c
  3d826c:	eb00043f 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d8270:	e3500000 	cmp	r0, #0	; 0x0
  3d8274:	0affff5d 	beq	3d7ff0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x2b4>
  3d8278:	eaffff2c 	b	3d7f30 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1f4>
  3d827c:	e2840038 	add	r0, r4, #56	; 0x38
  3d8280:	e1a01006 	mov	r1, r6
  3d8284:	e284201c 	add	r2, r4, #28	; 0x1c
  3d8288:	e2843004 	add	r3, r4, #4	; 0x4
  3d828c:	eb000437 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d8290:	e3500000 	cmp	r0, #0	; 0x0
  3d8294:	0affff7d 	beq	3d8090 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x354>
  3d8298:	eaffff5f 	b	3d801c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x2e0>
  3d829c:	497423f0 	.word	0x497423f0
  3d82a0:	00004680 	.word	0x00004680
  3d82a4:	00aad714 	.word	0x00aad714
  3d82a8:	000037ec 	.word	0x000037ec
  3d82ac:	00955a88 	.word	0x00955a88
