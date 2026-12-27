/* _ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE
 * MeshCollision::isRayCollideMesh(glitch::core::line3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28825
 * Address: 0x003cefa0  Size: 0x694
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MeshCollision
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28825
 * Status: analysis listing
 */

003cefa0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE>:
  3cefa0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cefa4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3cefa8:	e24dd0bc 	sub	sp, sp, #188	; 0xbc
  3cefac:	e1a04000 	mov	r4, r0
  3cefb0:	e28d6034 	add	r6, sp, #52	; 0x34
  3cefb4:	e1a00006 	mov	r0, r6
  3cefb8:	e1a05001 	mov	r5, r1
  3cefbc:	e3a03000 	mov	r3, #0	; 0x0
  3cefc0:	e5cd3074 	strb	r3, [sp, #116]
  3cefc4:	eb009771 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3cefc8:	e5943000 	ldr	r3, [r4]
  3cefcc:	e1a00003 	mov	r0, r3
  3cefd0:	e5933000 	ldr	r3, [r3]
  3cefd4:	e1a0e00f 	mov	lr, pc
  3cefd8:	e593f050 	ldr	pc, [r3, #80]
  3cefdc:	e1a01006 	mov	r1, r6
  3cefe0:	eb00a13a 	bl	3f74d0 <_ZNK6glitch4core8CMatrix4IfE10getInverseERS2_>
  3cefe4:	edd56a04 	flds	s13, [r5, #16]
  3cefe8:	ed9d6a12 	flds	s12, [sp, #72]
  3cefec:	ee665a86 	fmuls	s11, s13, s12
  3ceff0:	ed952a01 	flds	s4, [r5, #4]
  3ceff4:	edd52a03 	flds	s5, [r5, #12]
  3ceff8:	ed9d5a0e 	flds	s10, [sp, #56]
  3ceffc:	edd53a00 	flds	s7, [r5]
  3cf000:	eddd7a11 	flds	s15, [sp, #68]
  3cf004:	ed9d9a0d 	flds	s18, [sp, #52]
  3cf008:	ed954a05 	flds	s8, [r5, #20]
  3cf00c:	eddd8a16 	flds	s17, [sp, #88]
  3cf010:	ed9d7a13 	flds	s14, [sp, #76]
  3cf014:	edd54a02 	flds	s9, [r5, #8]
  3cf018:	ed9d8a0f 	flds	s16, [sp, #60]
  3cf01c:	ed9d0a15 	flds	s0, [sp, #84]
  3cf020:	eddd0a1a 	flds	s1, [sp, #104]
  3cf024:	ed9d1a17 	flds	s2, [sp, #92]
  3cf028:	ed9d3a19 	flds	s6, [sp, #100]
  3cf02c:	eddd1a1b 	flds	s3, [sp, #108]
  3cf030:	ee226a06 	fmuls	s12, s4, s12
  3cf034:	ee425a85 	fmacs	s11, s5, s10
  3cf038:	ee036a85 	fmacs	s12, s7, s10
  3cf03c:	ee265aa7 	fmuls	s10, s13, s15
  3cf040:	ee627a27 	fmuls	s15, s4, s15
  3cf044:	ee025a89 	fmacs	s10, s5, s18
  3cf048:	ee437a89 	fmacs	s15, s7, s18
  3cf04c:	ee445a28 	fmacs	s11, s8, s17
  3cf050:	ee666a87 	fmuls	s13, s13, s14
  3cf054:	ee046aa8 	fmacs	s12, s9, s17
  3cf058:	ee227a07 	fmuls	s14, s4, s14
  3cf05c:	ee426a88 	fmacs	s13, s5, s16
  3cf060:	ee037a88 	fmacs	s14, s7, s16
  3cf064:	ee045a00 	fmacs	s10, s8, s0
  3cf068:	ee447a80 	fmacs	s15, s9, s0
  3cf06c:	ee705aa5 	fadds	s11, s1, s11
  3cf070:	ee763a20 	fadds	s7, s12, s1
  3cf074:	edcd5a2b 	fsts	s11, [sp, #172]
  3cf078:	eeb06a65 	fcpys	s12, s11
  3cf07c:	edcd3a28 	fsts	s7, [sp, #160]
  3cf080:	ee446a01 	fmacs	s13, s8, s2
  3cf084:	ee768a63 	fsubs	s17, s12, s7
  3cf088:	ee374a83 	fadds	s8, s15, s6
  3cf08c:	eef05a63 	fcpys	s11, s7
  3cf090:	ed8d4a27 	fsts	s8, [sp, #156]
  3cf094:	ee733a05 	fadds	s7, s6, s10
  3cf098:	ee047a81 	fmacs	s14, s9, s2
  3cf09c:	edcd3a2a 	fsts	s7, [sp, #168]
  3cf0a0:	ee285aa8 	fmuls	s10, s17, s17
  3cf0a4:	ee338ac4 	fsubs	s16, s7, s8
  3cf0a8:	ee716aa6 	fadds	s13, s3, s13
  3cf0ac:	ee085a08 	fmacs	s10, s16, s16
  3cf0b0:	edcd6a2c 	fsts	s13, [sp, #176]
  3cf0b4:	ee772a21 	fadds	s5, s14, s3
  3cf0b8:	eeb07a66 	fcpys	s14, s13
  3cf0bc:	edcd2a29 	fsts	s5, [sp, #164]
  3cf0c0:	ee379a62 	fsubs	s18, s14, s5
  3cf0c4:	ee095a09 	fmacs	s10, s18, s18
  3cf0c8:	eeb44ae3 	fcmpes	s8, s7
  3cf0cc:	eef07a44 	fcpys	s15, s8
  3cf0d0:	eef1fa10 	fmstat
  3cf0d4:	5ef07a63 	fcpyspl	s15, s7
  3cf0d8:	eef45ac6 	fcmpes	s11, s12
  3cf0dc:	edc47a02 	fsts	s15, [r4, #8]
  3cf0e0:	5ef07a44 	fcpyspl	s15, s8
  3cf0e4:	4ef07a63 	fcpysmi	s15, s7
  3cf0e8:	eef1fa10 	fmstat
  3cf0ec:	edc47a03 	fsts	s15, [r4, #12]
  3cf0f0:	eef42ac7 	fcmpes	s5, s14
  3cf0f4:	5ef07a65 	fcpyspl	s15, s11
  3cf0f8:	4ef07a46 	fcpysmi	s15, s12
  3cf0fc:	eef04a63 	fcpys	s9, s7
  3cf100:	edc47a05 	fsts	s15, [r4, #20]
  3cf104:	5ef03a46 	fcpyspl	s7, s12
  3cf108:	4ef03a65 	fcpysmi	s7, s11
  3cf10c:	eef1fa10 	fmstat
  3cf110:	5ef07a62 	fcpyspl	s15, s5
  3cf114:	4ef07a47 	fcpysmi	s15, s14
  3cf118:	edc43a04 	fsts	s7, [r4, #16]
  3cf11c:	eeb55a40 	fcmpzs	s10
  3cf120:	edc47a07 	fsts	s15, [r4, #28]
  3cf124:	5ef07a47 	fcpyspl	s15, s14
  3cf128:	4ef07a62 	fcpysmi	s15, s5
  3cf12c:	eef1fa10 	fmstat
  3cf130:	eef06a62 	fcpys	s13, s5
  3cf134:	edc47a06 	fsts	s15, [r4, #24]
  3cf138:	0a00000b 	beq	3cf16c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x1cc>
  3cf13c:	ee150a10 	fmrs	r0, s10
  3cf140:	ebfee807 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  3cf144:	ed9d4a27 	flds	s8, [sp, #156]
  3cf148:	eddd4a2a 	flds	s9, [sp, #168]
  3cf14c:	eddd5a28 	flds	s11, [sp, #160]
  3cf150:	ed9d6a2b 	flds	s12, [sp, #172]
  3cf154:	eddd6a29 	flds	s13, [sp, #164]
  3cf158:	ed9d7a2c 	flds	s14, [sp, #176]
  3cf15c:	ee070a90 	fmsr	s15, r0
  3cf160:	ee299a27 	fmuls	s18, s18, s15
  3cf164:	ee288a27 	fmuls	s16, s16, s15
  3cf168:	ee688aa7 	fmuls	s17, s17, s15
  3cf16c:	ee356ac6 	fsubs	s12, s11, s12
  3cf170:	e5943004 	ldr	r3, [r4, #4]
  3cf174:	ed848a09 	fsts	s16, [r4, #36]
  3cf178:	edc48a0a 	fsts	s17, [r4, #40]
  3cf17c:	ed849a0b 	fsts	s18, [r4, #44]
  3cf180:	e1a00003 	mov	r0, r3
  3cf184:	ee667a06 	fmuls	s15, s12, s12
  3cf188:	ee744a64 	fsubs	s9, s8, s9
  3cf18c:	ee447aa4 	fmacs	s15, s9, s9
  3cf190:	ee367ac7 	fsubs	s14, s13, s14
  3cf194:	ee477a07 	fmacs	s15, s14, s14
  3cf198:	edc47a08 	fsts	s15, [r4, #32]
  3cf19c:	e5933000 	ldr	r3, [r3]
  3cf1a0:	e1a0e00f 	mov	lr, pc
  3cf1a4:	e593f010 	ldr	pc, [r3, #16]
  3cf1a8:	e58d0014 	str	r0, [sp, #20]
  3cf1ac:	e5942004 	ldr	r2, [r4, #4]
  3cf1b0:	e3520000 	cmp	r2, #0	; 0x0
  3cf1b4:	e58d2008 	str	r2, [sp, #8]
  3cf1b8:	0a000002 	beq	3cf1c8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x228>
  3cf1bc:	e2820004 	add	r0, r2, #4	; 0x4
  3cf1c0:	e3a01001 	mov	r1, #1	; 0x1
  3cf1c4:	ebfede9d 	bl	386c40 <__aeabi_uwrite8+0x610>
  3cf1c8:	e59d3014 	ldr	r3, [sp, #20]
  3cf1cc:	e3530000 	cmp	r3, #0	; 0x0
  3cf1d0:	0a00009c 	beq	3cf448 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4a8>
  3cf1d4:	e28d30b4 	add	r3, sp, #180	; 0xb4
  3cf1d8:	e58d3018 	str	r3, [sp, #24]
  3cf1dc:	e59f33e4 	ldr	r3, [pc, #996]	; 3cf5c8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x628>
  3cf1e0:	e3a02000 	mov	r2, #0	; 0x0
  3cf1e4:	e58d200c 	str	r2, [sp, #12]
  3cf1e8:	e08f3003 	add	r3, pc, r3
  3cf1ec:	e58d3024 	str	r3, [sp, #36]
  3cf1f0:	e59f33d4 	ldr	r3, [pc, #980]	; 3cf5cc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x62c>
  3cf1f4:	e59f23d4 	ldr	r2, [pc, #980]	; 3cf5d0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x630>
  3cf1f8:	e08f3003 	add	r3, pc, r3
  3cf1fc:	e58d3028 	str	r3, [sp, #40]
  3cf200:	e59f33cc 	ldr	r3, [pc, #972]	; 3cf5d4 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x634>
  3cf204:	e58d2020 	str	r2, [sp, #32]
  3cf208:	e08f3003 	add	r3, pc, r3
  3cf20c:	e58d302c 	str	r3, [sp, #44]
  3cf210:	e59f33c0 	ldr	r3, [pc, #960]	; 3cf5d8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x638>
  3cf214:	e58d4000 	str	r4, [sp]
  3cf218:	e08f3003 	add	r3, pc, r3
  3cf21c:	e58d301c 	str	r3, [sp, #28]
  3cf220:	e59d3008 	ldr	r3, [sp, #8]
  3cf224:	e3530000 	cmp	r3, #0	; 0x0
  3cf228:	0a0000e0 	beq	3cf5b0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x610>
  3cf22c:	e59d2008 	ldr	r2, [sp, #8]
  3cf230:	e59d0018 	ldr	r0, [sp, #24]
  3cf234:	e1a01002 	mov	r1, r2
  3cf238:	e5923000 	ldr	r3, [r2]
  3cf23c:	e59d200c 	ldr	r2, [sp, #12]
  3cf240:	e1a0e00f 	mov	lr, pc
  3cf244:	e593f014 	ldr	pc, [r3, #20]
  3cf248:	e59d30b4 	ldr	r3, [sp, #180]
  3cf24c:	e3530000 	cmp	r3, #0	; 0x0
  3cf250:	e58d3004 	str	r3, [sp, #4]
  3cf254:	0a0000a7 	beq	3cf4f8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x558>
  3cf258:	e2830004 	add	r0, r3, #4	; 0x4
  3cf25c:	e3a01001 	mov	r1, #1	; 0x1
  3cf260:	ebfede76 	bl	386c40 <__aeabi_uwrite8+0x610>
  3cf264:	e59d00b4 	ldr	r0, [sp, #180]
  3cf268:	e3500000 	cmp	r0, #0	; 0x0
  3cf26c:	0a000000 	beq	3cf274 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x2d4>
  3cf270:	ebfee8d9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3cf274:	e59d2004 	ldr	r2, [sp, #4]
  3cf278:	e592000c 	ldr	r0, [r2, #12]
  3cf27c:	e3500000 	cmp	r0, #0	; 0x0
  3cf280:	0a0000a7 	beq	3cf524 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x584>
  3cf284:	e3a01001 	mov	r1, #1	; 0x1
  3cf288:	eb0dc780 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  3cf28c:	e59d2004 	ldr	r2, [sp, #4]
  3cf290:	e5924008 	ldr	r4, [r2, #8]
  3cf294:	e5923010 	ldr	r3, [r2, #16]
  3cf298:	e3540000 	cmp	r4, #0	; 0x0
  3cf29c:	e0803003 	add	r3, r0, r3
  3cf2a0:	e58d3010 	str	r3, [sp, #16]
  3cf2a4:	0a0000a9 	beq	3cf550 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x5b0>
  3cf2a8:	e5940014 	ldr	r0, [r4, #20]
  3cf2ac:	e284a014 	add	sl, r4, #20	; 0x14
  3cf2b0:	e3500000 	cmp	r0, #0	; 0x0
  3cf2b4:	0a0000b3 	beq	3cf588 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x5e8>
  3cf2b8:	e3a01001 	mov	r1, #1	; 0x1
  3cf2bc:	eb0dc773 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  3cf2c0:	e59d2004 	ldr	r2, [sp, #4]
  3cf2c4:	e59a5004 	ldr	r5, [sl, #4]
  3cf2c8:	e5928014 	ldr	r8, [r2, #20]
  3cf2cc:	e3580000 	cmp	r8, #0	; 0x0
  3cf2d0:	e0805005 	add	r5, r0, r5
  3cf2d4:	0a000044 	beq	3cf3ec <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x44c>
  3cf2d8:	e3a0e000 	mov	lr, #0	; 0x0
  3cf2dc:	e1dac0be 	ldrh	ip, [sl, #14]
  3cf2e0:	e1a0400e 	mov	r4, lr
  3cf2e4:	e28d9078 	add	r9, sp, #120	; 0x78
  3cf2e8:	e28db09c 	add	fp, sp, #156	; 0x9c
  3cf2ec:	ea000002 	b	3cf2fc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x35c>
  3cf2f0:	e1580004 	cmp	r8, r4
  3cf2f4:	9a00003c 	bls	3cf3ec <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x44c>
  3cf2f8:	e1dac0be 	ldrh	ip, [sl, #14]
  3cf2fc:	e2843002 	add	r3, r4, #2	; 0x2
  3cf300:	e59d0000 	ldr	r0, [sp]
  3cf304:	e026cc94 	mla	r6, r4, ip, ip
  3cf308:	e1a01009 	mov	r1, r9
  3cf30c:	e00e0c9e 	mul	lr, lr, ip
  3cf310:	e1a0200b 	mov	r2, fp
  3cf314:	e0030c93 	mul	r3, r3, ip
  3cf318:	e085c006 	add	ip, r5, r6
  3cf31c:	e1a0600c 	mov	r6, ip
  3cf320:	e2844003 	add	r4, r4, #3	; 0x3
  3cf324:	e0857003 	add	r7, r5, r3
  3cf328:	e085300e 	add	r3, r5, lr
  3cf32c:	edd77a00 	flds	s15, [r7]
  3cf330:	edcd7a1e 	fsts	s15, [sp, #120]
  3cf334:	edd77a01 	flds	s15, [r7, #4]
  3cf338:	edcd7a1f 	fsts	s15, [sp, #124]
  3cf33c:	edd77a02 	flds	s15, [r7, #8]
  3cf340:	edcd7a20 	fsts	s15, [sp, #128]
  3cf344:	eddc7a00 	flds	s15, [ip]
  3cf348:	edcd7a21 	fsts	s15, [sp, #132]
  3cf34c:	eddc7a01 	flds	s15, [ip, #4]
  3cf350:	edcd7a22 	fsts	s15, [sp, #136]
  3cf354:	eddc7a02 	flds	s15, [ip, #8]
  3cf358:	edcd7a23 	fsts	s15, [sp, #140]
  3cf35c:	edd37a00 	flds	s15, [r3]
  3cf360:	edcd7a24 	fsts	s15, [sp, #144]
  3cf364:	edd37a01 	flds	s15, [r3, #4]
  3cf368:	edcd7a25 	fsts	s15, [sp, #148]
  3cf36c:	edd37a02 	flds	s15, [r3, #8]
  3cf370:	edcd7a26 	fsts	s15, [sp, #152]
  3cf374:	eb0000ae 	bl	3cf634 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE>
  3cf378:	e1a0e004 	mov	lr, r4
  3cf37c:	e3500000 	cmp	r0, #0	; 0x0
  3cf380:	0affffda 	beq	3cf2f0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x350>
  3cf384:	e3550000 	cmp	r5, #0	; 0x0
  3cf388:	0a000003 	beq	3cf39c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3fc>
  3cf38c:	e59a0000 	ldr	r0, [sl]
  3cf390:	e3500000 	cmp	r0, #0	; 0x0
  3cf394:	0a00004d 	beq	3cf4d0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x530>
  3cf398:	ebfee89f 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  3cf39c:	e59d3010 	ldr	r3, [sp, #16]
  3cf3a0:	e3530000 	cmp	r3, #0	; 0x0
  3cf3a4:	0a000004 	beq	3cf3bc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x41c>
  3cf3a8:	e59d2004 	ldr	r2, [sp, #4]
  3cf3ac:	e592000c 	ldr	r0, [r2, #12]
  3cf3b0:	e3500000 	cmp	r0, #0	; 0x0
  3cf3b4:	0a00003a 	beq	3cf4a4 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x504>
  3cf3b8:	ebfee897 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  3cf3bc:	e59d0004 	ldr	r0, [sp, #4]
  3cf3c0:	e3a04001 	mov	r4, #1	; 0x1
  3cf3c4:	ebfee884 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3cf3c8:	e59d2008 	ldr	r2, [sp, #8]
  3cf3cc:	e3520000 	cmp	r2, #0	; 0x0
  3cf3d0:	0a000001 	beq	3cf3dc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x43c>
  3cf3d4:	e1a00002 	mov	r0, r2
  3cf3d8:	ebfee87f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3cf3dc:	e1a00004 	mov	r0, r4
  3cf3e0:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  3cf3e4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3cf3e8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cf3ec:	e3550000 	cmp	r5, #0	; 0x0
  3cf3f0:	0a000003 	beq	3cf404 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x464>
  3cf3f4:	e59a0000 	ldr	r0, [sl]
  3cf3f8:	e3500000 	cmp	r0, #0	; 0x0
  3cf3fc:	0a00001e 	beq	3cf47c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4dc>
  3cf400:	ebfee885 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  3cf404:	e59d2010 	ldr	r2, [sp, #16]
  3cf408:	e3520000 	cmp	r2, #0	; 0x0
  3cf40c:	0a000004 	beq	3cf424 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x484>
  3cf410:	e59d3004 	ldr	r3, [sp, #4]
  3cf414:	e593000c 	ldr	r0, [r3, #12]
  3cf418:	e3500000 	cmp	r0, #0	; 0x0
  3cf41c:	0a00000b 	beq	3cf450 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4b0>
  3cf420:	ebfee87d 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  3cf424:	e59d300c 	ldr	r3, [sp, #12]
  3cf428:	e59d0004 	ldr	r0, [sp, #4]
  3cf42c:	e2833001 	add	r3, r3, #1	; 0x1
  3cf430:	e58d300c 	str	r3, [sp, #12]
  3cf434:	ebfee868 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3cf438:	e59d200c 	ldr	r2, [sp, #12]
  3cf43c:	e59d3014 	ldr	r3, [sp, #20]
  3cf440:	e1520003 	cmp	r2, r3
  3cf444:	1affff75 	bne	3cf220 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x280>
  3cf448:	e3a04000 	mov	r4, #0	; 0x0
  3cf44c:	eaffffdd 	b	3cf3c8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x428>
  3cf450:	e59f0184 	ldr	r0, [pc, #388]	; 3cf5dc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x63c>
  3cf454:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf458:	e59f2180 	ldr	r2, [pc, #384]	; 3cf5e0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x640>
  3cf45c:	e59f3180 	ldr	r3, [pc, #384]	; 3cf5e4 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x644>
  3cf460:	e08f0000 	add	r0, pc, r0
  3cf464:	e08f2002 	add	r2, pc, r2
  3cf468:	e08f3003 	add	r3, pc, r3
  3cf46c:	ebfe87c3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf470:	e59d2004 	ldr	r2, [sp, #4]
  3cf474:	e592000c 	ldr	r0, [r2, #12]
  3cf478:	eaffffe8 	b	3cf420 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x480>
  3cf47c:	e59f0164 	ldr	r0, [pc, #356]	; 3cf5e8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x648>
  3cf480:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf484:	e59f2160 	ldr	r2, [pc, #352]	; 3cf5ec <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x64c>
  3cf488:	e59f3160 	ldr	r3, [pc, #352]	; 3cf5f0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x650>
  3cf48c:	e08f0000 	add	r0, pc, r0
  3cf490:	e08f2002 	add	r2, pc, r2
  3cf494:	e08f3003 	add	r3, pc, r3
  3cf498:	ebfe87b8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf49c:	e59a0000 	ldr	r0, [sl]
  3cf4a0:	eaffffd6 	b	3cf400 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x460>
  3cf4a4:	e59f0148 	ldr	r0, [pc, #328]	; 3cf5f4 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x654>
  3cf4a8:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf4ac:	e59f2144 	ldr	r2, [pc, #324]	; 3cf5f8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x658>
  3cf4b0:	e59f3144 	ldr	r3, [pc, #324]	; 3cf5fc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x65c>
  3cf4b4:	e08f0000 	add	r0, pc, r0
  3cf4b8:	e08f2002 	add	r2, pc, r2
  3cf4bc:	e08f3003 	add	r3, pc, r3
  3cf4c0:	ebfe87ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf4c4:	e59d3004 	ldr	r3, [sp, #4]
  3cf4c8:	e593000c 	ldr	r0, [r3, #12]
  3cf4cc:	eaffffb9 	b	3cf3b8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x418>
  3cf4d0:	e59f0128 	ldr	r0, [pc, #296]	; 3cf600 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x660>
  3cf4d4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf4d8:	e59f2124 	ldr	r2, [pc, #292]	; 3cf604 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x664>
  3cf4dc:	e59f3124 	ldr	r3, [pc, #292]	; 3cf608 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x668>
  3cf4e0:	e08f0000 	add	r0, pc, r0
  3cf4e4:	e08f2002 	add	r2, pc, r2
  3cf4e8:	e08f3003 	add	r3, pc, r3
  3cf4ec:	ebfe87a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf4f0:	e59a0000 	ldr	r0, [sl]
  3cf4f4:	eaffffa7 	b	3cf398 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3f8>
  3cf4f8:	e59d3020 	ldr	r3, [sp, #32]
  3cf4fc:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf500:	e59d001c 	ldr	r0, [sp, #28]
  3cf504:	e08f2003 	add	r2, pc, r3
  3cf508:	e59f30fc 	ldr	r3, [pc, #252]	; 3cf60c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x66c>
  3cf50c:	e08f3003 	add	r3, pc, r3
  3cf510:	ebfe879a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf514:	e59d2004 	ldr	r2, [sp, #4]
  3cf518:	e592000c 	ldr	r0, [r2, #12]
  3cf51c:	e3500000 	cmp	r0, #0	; 0x0
  3cf520:	1affff57 	bne	3cf284 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x2e4>
  3cf524:	e59f00e4 	ldr	r0, [pc, #228]	; 3cf610 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x670>
  3cf528:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf52c:	e59f20e0 	ldr	r2, [pc, #224]	; 3cf614 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x674>
  3cf530:	e59f30e0 	ldr	r3, [pc, #224]	; 3cf618 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x678>
  3cf534:	e08f0000 	add	r0, pc, r0
  3cf538:	e08f2002 	add	r2, pc, r2
  3cf53c:	e08f3003 	add	r3, pc, r3
  3cf540:	ebfe878e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf544:	e59d3004 	ldr	r3, [sp, #4]
  3cf548:	e593000c 	ldr	r0, [r3, #12]
  3cf54c:	eaffff4c 	b	3cf284 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x2e4>
  3cf550:	e59f00c4 	ldr	r0, [pc, #196]	; 3cf61c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x67c>
  3cf554:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf558:	e59f20c0 	ldr	r2, [pc, #192]	; 3cf620 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x680>
  3cf55c:	e59f30c0 	ldr	r3, [pc, #192]	; 3cf624 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x684>
  3cf560:	e08f0000 	add	r0, pc, r0
  3cf564:	e08f2002 	add	r2, pc, r2
  3cf568:	e08f3003 	add	r3, pc, r3
  3cf56c:	ebfe8783 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf570:	e59d3004 	ldr	r3, [sp, #4]
  3cf574:	e5934008 	ldr	r4, [r3, #8]
  3cf578:	e284a014 	add	sl, r4, #20	; 0x14
  3cf57c:	e5940014 	ldr	r0, [r4, #20]
  3cf580:	e3500000 	cmp	r0, #0	; 0x0
  3cf584:	1affff4b 	bne	3cf2b8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x318>
  3cf588:	e59f0098 	ldr	r0, [pc, #152]	; 3cf628 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x688>
  3cf58c:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf590:	e59f2094 	ldr	r2, [pc, #148]	; 3cf62c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x68c>
  3cf594:	e59f3094 	ldr	r3, [pc, #148]	; 3cf630 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x690>
  3cf598:	e08f0000 	add	r0, pc, r0
  3cf59c:	e08f2002 	add	r2, pc, r2
  3cf5a0:	e08f3003 	add	r3, pc, r3
  3cf5a4:	ebfe8775 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf5a8:	e5940014 	ldr	r0, [r4, #20]
  3cf5ac:	eaffff41 	b	3cf2b8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x318>
  3cf5b0:	e59d0024 	ldr	r0, [sp, #36]
  3cf5b4:	e3a010a6 	mov	r1, #166	; 0xa6
  3cf5b8:	e59d2028 	ldr	r2, [sp, #40]
  3cf5bc:	e59d302c 	ldr	r3, [sp, #44]
  3cf5c0:	ebfe876e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cf5c4:	eaffff18 	b	3cf22c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x28c>
  3cf5c8:	0095abac 	.word	0x0095abac
  3cf5cc:	00966dfc 	.word	0x00966dfc
  3cf5d0:	0095fabc 	.word	0x0095fabc
  3cf5d4:	0095abc8 	.word	0x0095abc8
  3cf5d8:	0095ab7c 	.word	0x0095ab7c
  3cf5dc:	0095a934 	.word	0x0095a934
  3cf5e0:	0095fbb4 	.word	0x0095fbb4
  3cf5e4:	0095a968 	.word	0x0095a968
  3cf5e8:	0095a908 	.word	0x0095a908
  3cf5ec:	0095fb88 	.word	0x0095fb88
  3cf5f0:	0095a93c 	.word	0x0095a93c
  3cf5f4:	0095a8e0 	.word	0x0095a8e0
  3cf5f8:	0095fb60 	.word	0x0095fb60
  3cf5fc:	0095a914 	.word	0x0095a914
  3cf600:	0095a8b4 	.word	0x0095a8b4
  3cf604:	0095fb34 	.word	0x0095fb34
  3cf608:	0095a8e8 	.word	0x0095a8e8
  3cf60c:	0095a8c4 	.word	0x0095a8c4
  3cf610:	0095a860 	.word	0x0095a860
  3cf614:	0095fae0 	.word	0x0095fae0
  3cf618:	0095a894 	.word	0x0095a894
  3cf61c:	0095a834 	.word	0x0095a834
  3cf620:	0095fb08 	.word	0x0095fb08
  3cf624:	0095a868 	.word	0x0095a868
  3cf628:	0095a7fc 	.word	0x0095a7fc
  3cf62c:	0095fa7c 	.word	0x0095fa7c
  3cf630:	0095a830 	.word	0x0095a830
