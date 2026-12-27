/* _ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib
 * CStreamTexture::getTextureFromStream(MemoryMappedFileRead&, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26086
 * Address: 0x0047815c  Size: 0x540
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 26086
 * Status: analysis listing
 */

0047815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>:
  47815c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  478160:	e59f94c0 	ldr	r9, [pc, #1216]	; 478628 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4cc>
  478164:	e1a05001 	mov	r5, r1
  478168:	e59f14bc 	ldr	r1, [pc, #1212]	; 47862c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4d0>
  47816c:	e08f9009 	add	r9, pc, r9
  478170:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  478174:	e1a0a000 	mov	sl, r0
  478178:	e1a0b002 	mov	fp, r2
  47817c:	e7990001 	ldr	r0, [r9, r1]
  478180:	e58d100c 	str	r1, [sp, #12]
  478184:	e58d3010 	str	r3, [sp, #16]
  478188:	e59d6074 	ldr	r6, [sp, #116]
  47818c:	eb120c2c 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  478190:	e5951088 	ldr	r1, [r5, #136]
  478194:	e3a00001 	mov	r0, #1	; 0x1
  478198:	e0663001 	rsb	r3, r6, r1
  47819c:	e1a02310 	lsl	r2, r0, r3
  4781a0:	e352000f 	cmp	r2, #15	; 0xf
  4781a4:	ca000004 	bgt	4781bc <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x60>
  4781a8:	e2466001 	sub	r6, r6, #1	; 0x1
  4781ac:	e0663001 	rsb	r3, r6, r1
  4781b0:	e1a02310 	lsl	r2, r0, r3
  4781b4:	e352000f 	cmp	r2, #15	; 0xf
  4781b8:	dafffffa 	ble	4781a8 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4c>
  4781bc:	e59f046c 	ldr	r0, [pc, #1132]	; 478630 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4d4>
  4781c0:	e3510000 	cmp	r1, #0	; 0x0
  4781c4:	a3560000 	cmpge	r6, #0	; 0x0
  4781c8:	e59bc000 	ldr	ip, [fp]
  4781cc:	e59510b8 	ldr	r1, [r5, #184]
  4781d0:	e08f0000 	add	r0, pc, r0
  4781d4:	e58dc014 	str	ip, [sp, #20]
  4781d8:	e7907101 	ldr	r7, [r0, r1, lsl #2]
  4781dc:	da000014 	ble	478234 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0xd8>
  4781e0:	e3a04000 	mov	r4, #0	; 0x0
  4781e4:	e1a08004 	mov	r8, r4
  4781e8:	e6ef3074 	uxtb	r3, r4
  4781ec:	e59520c0 	ldr	r2, [r5, #192]
  4781f0:	e59500c4 	ldr	r0, [r5, #196]
  4781f4:	e2844001 	add	r4, r4, #1	; 0x1
  4781f8:	e59510bc 	ldr	r1, [r5, #188]
  4781fc:	e58d8000 	str	r8, [sp]
  478200:	eb0722c3 	bl	640d14 <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  478204:	e5953088 	ldr	r3, [r5, #136]
  478208:	e1540006 	cmp	r4, r6
  47820c:	a3a02000 	movge	r2, #0	; 0x0
  478210:	b3a02001 	movlt	r2, #1	; 0x1
  478214:	e1530004 	cmp	r3, r4
  478218:	b3a02000 	movlt	r2, #0	; 0x0
  47821c:	e3520000 	cmp	r2, #0	; 0x0
  478220:	e0877000 	add	r7, r7, r0
  478224:	1affffef 	bne	4781e8 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x8c>
  478228:	e3a02001 	mov	r2, #1	; 0x1
  47822c:	e0663003 	rsb	r3, r6, r3
  478230:	e1a02312 	lsl	r2, r2, r3
  478234:	e595c0c4 	ldr	ip, [r5, #196]
  478238:	e3a01000 	mov	r1, #0	; 0x0
  47823c:	e59500c8 	ldr	r0, [r5, #200]
  478240:	e3530000 	cmp	r3, #0	; 0x0
  478244:	d3a03000 	movle	r3, #0	; 0x0
  478248:	c3a03001 	movgt	r3, #1	; 0x1
  47824c:	e3a04001 	mov	r4, #1	; 0x1
  478250:	e58d2028 	str	r2, [sp, #40]
  478254:	e58dc01c 	str	ip, [sp, #28]
  478258:	e5cd1036 	strb	r1, [sp, #54]
  47825c:	e5cd3034 	strb	r3, [sp, #52]
  478260:	e58d1024 	str	r1, [sp, #36]
  478264:	e5cd1035 	strb	r1, [sp, #53]
  478268:	e58d202c 	str	r2, [sp, #44]
  47826c:	e58d0020 	str	r0, [sp, #32]
  478270:	e58d4018 	str	r4, [sp, #24]
  478274:	e58d4030 	str	r4, [sp, #48]
  478278:	ebfc64d2 	bl	3915c8 <_Z14GetVideoDriverv>
  47827c:	e59d1010 	ldr	r1, [sp, #16]
  478280:	e28d2040 	add	r2, sp, #64	; 0x40
  478284:	e5913000 	ldr	r3, [r1]
  478288:	e28d103c 	add	r1, sp, #60	; 0x3c
  47828c:	e59050c8 	ldr	r5, [r0, #200]
  478290:	e243000c 	sub	r0, r3, #12	; 0xc
  478294:	ebfe3381 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  478298:	e28d3048 	add	r3, sp, #72	; 0x48
  47829c:	e59d1070 	ldr	r1, [sp, #112]
  4782a0:	e5230010 	str	r0, [r3, #-16]!
  4782a4:	e1a00003 	mov	r0, r3
  4782a8:	eb006837 	bl	49238c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendERKS3_>
  4782ac:	e28d3018 	add	r3, sp, #24	; 0x18
  4782b0:	e1a0000a 	mov	r0, sl
  4782b4:	e1a01005 	mov	r1, r5
  4782b8:	e59d2038 	ldr	r2, [sp, #56]
  4782bc:	e58d4000 	str	r4, [sp]
  4782c0:	eb0b8cf0 	bl	75b688 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  4782c4:	e59d0038 	ldr	r0, [sp, #56]
  4782c8:	e28d1044 	add	r1, sp, #68	; 0x44
  4782cc:	e240000c 	sub	r0, r0, #12	; 0xc
  4782d0:	ebfe3362 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4782d4:	e59a3000 	ldr	r3, [sl]
  4782d8:	e3530000 	cmp	r3, #0	; 0x0
  4782dc:	0a000053 	beq	478430 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x2d4>
  4782e0:	e59b4004 	ldr	r4, [fp, #4]
  4782e4:	e3a03002 	mov	r3, #2	; 0x2
  4782e8:	e59f1344 	ldr	r1, [pc, #836]	; 478634 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4d8>
  4782ec:	e3002509 	movw	r2, #1289	; 0x509
  4782f0:	e0674004 	rsb	r4, r7, r4
  4782f4:	e08f1001 	add	r1, pc, r1
  4782f8:	e1a00004 	mov	r0, r4
  4782fc:	ebfc4fea 	bl	38c2ac <_Z11CustomAllocjPKcii>
  478300:	e59d2014 	ldr	r2, [sp, #20]
  478304:	e0821007 	add	r1, r2, r7
  478308:	e1a02004 	mov	r2, r4
  47830c:	e1a06000 	mov	r6, r0
  478310:	ebfbe327 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  478314:	e1a0000b 	mov	r0, fp
  478318:	ebfc5227 	bl	38cbbc <_ZN20MemoryMappedFileRead5closeEv>
  47831c:	e59a3000 	ldr	r3, [sl]
  478320:	e3530000 	cmp	r3, #0	; 0x0
  478324:	0a0000b5 	beq	478600 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4a4>
  478328:	e1a00003 	mov	r0, r3
  47832c:	e593c000 	ldr	ip, [r3]
  478330:	e1a01006 	mov	r1, r6
  478334:	e3a02001 	mov	r2, #1	; 0x1
  478338:	e3a03000 	mov	r3, #0	; 0x0
  47833c:	e1a0e00f 	mov	lr, pc
  478340:	e59cf008 	ldr	pc, [ip, #8]
  478344:	e59a0000 	ldr	r0, [sl]
  478348:	e3500000 	cmp	r0, #0	; 0x0
  47834c:	0a00006f 	beq	478510 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x3b4>
  478350:	e3a01005 	mov	r1, #5	; 0x5
  478354:	e3a02000 	mov	r2, #0	; 0x0
  478358:	eb0b986f 	bl	75e51c <_ZN6glitch5video8ITexture4bindEjj>
  47835c:	e59a3000 	ldr	r3, [sl]
  478360:	e3530000 	cmp	r3, #0	; 0x0
  478364:	0a000073 	beq	478538 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x3dc>
  478368:	e1d313b4 	ldrh	r1, [r3, #52]
  47836c:	e1a00005 	mov	r0, r5
  478370:	e59d3070 	ldr	r3, [sp, #112]
  478374:	e5932000 	ldr	r2, [r3]
  478378:	eb0b8848 	bl	75a4a0 <_ZN6glitch5video15CTextureManager18setTextureFileNameEtPKc>
  47837c:	e59a0000 	ldr	r0, [sl]
  478380:	e3500000 	cmp	r0, #0	; 0x0
  478384:	0a000075 	beq	478560 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x404>
  478388:	e59f32a8 	ldr	r3, [pc, #680]	; 478638 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4dc>
  47838c:	e7993003 	ldr	r3, [r9, r3]
  478390:	e5931000 	ldr	r1, [r3]
  478394:	eb0b9a2b 	bl	75ec48 <_ZN6glitch5video8ITexture10setLODBiasEf>
  478398:	e59a0000 	ldr	r0, [sl]
  47839c:	e3500000 	cmp	r0, #0	; 0x0
  4783a0:	0a000078 	beq	478588 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x42c>
  4783a4:	e3a01001 	mov	r1, #1	; 0x1
  4783a8:	eb0b99c2 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  4783ac:	e59a0000 	ldr	r0, [sl]
  4783b0:	e3500000 	cmp	r0, #0	; 0x0
  4783b4:	0a00007d 	beq	4785b0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x454>
  4783b8:	e5dd1034 	ldrb	r1, [sp, #52]
  4783bc:	e3510000 	cmp	r1, #0	; 0x0
  4783c0:	13a01005 	movne	r1, #5	; 0x5
  4783c4:	03a01001 	moveq	r1, #1	; 0x1
  4783c8:	eb0b99a8 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  4783cc:	e59a0000 	ldr	r0, [sl]
  4783d0:	e3500000 	cmp	r0, #0	; 0x0
  4783d4:	0a00007f 	beq	4785d8 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x47c>
  4783d8:	e3001000 	movw	r1, #0	; 0x0
  4783dc:	e59f7258 	ldr	r7, [pc, #600]	; 47863c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4e0>
  4783e0:	e3441080 	movt	r1, #16512	; 0x4080
  4783e4:	eb0b9a0a 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  4783e8:	e59f0250 	ldr	r0, [pc, #592]	; 478640 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4e4>
  4783ec:	e08f0000 	add	r0, pc, r0
  4783f0:	eb120b93 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4783f4:	e7995007 	ldr	r5, [r9, r7]
  4783f8:	e5954000 	ldr	r4, [r5]
  4783fc:	e5953008 	ldr	r3, [r5, #8]
  478400:	e0643003 	rsb	r3, r4, r3
  478404:	e1a03143 	asr	r3, r3, #2
  478408:	e0832103 	add	r2, r3, r3, lsl #2
  47840c:	e0822202 	add	r2, r2, r2, lsl #4
  478410:	e0822402 	add	r2, r2, r2, lsl #8
  478414:	e0822802 	add	r2, r2, r2, lsl #16
  478418:	e0833082 	add	r3, r3, r2, lsl #1
  47841c:	e353001f 	cmp	r3, #31	; 0x1f
  478420:	9a000008 	bls	478448 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x2ec>
  478424:	e59f0218 	ldr	r0, [pc, #536]	; 478644 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4e8>
  478428:	e08f0000 	add	r0, pc, r0
  47842c:	eb120b8c 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  478430:	e59dc00c 	ldr	ip, [sp, #12]
  478434:	e799000c 	ldr	r0, [r9, ip]
  478438:	eb120b89 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47843c:	e1a0000a 	mov	r0, sl
  478440:	e28dd04c 	add	sp, sp, #76	; 0x4c
  478444:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  478448:	eb00a55c 	bl	4a19c0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3f20>
  47844c:	e5956004 	ldr	r6, [r5, #4]
  478450:	e1a0b000 	mov	fp, r0
  478454:	e3a00d06 	mov	r0, #384	; 0x180
  478458:	ebfc4fc2 	bl	38c368 <_Z11CustomAllocj>
  47845c:	e1540006 	cmp	r4, r6
  478460:	e1a08000 	mov	r8, r0
  478464:	0a000011 	beq	4784b0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x354>
  478468:	e1a05000 	mov	r5, r0
  47846c:	e3550000 	cmp	r5, #0	; 0x0
  478470:	e3a01001 	mov	r1, #1	; 0x1
  478474:	0a000009 	beq	4784a0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x344>
  478478:	e5943000 	ldr	r3, [r4]
  47847c:	e5853000 	str	r3, [r5]
  478480:	e5943004 	ldr	r3, [r4, #4]
  478484:	e5853004 	str	r3, [r5, #4]
  478488:	e5943008 	ldr	r3, [r4, #8]
  47848c:	e3530000 	cmp	r3, #0	; 0x0
  478490:	e2830004 	add	r0, r3, #4	; 0x4
  478494:	e5853008 	str	r3, [r5, #8]
  478498:	0a000000 	beq	4784a0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x344>
  47849c:	ebfc39e7 	bl	386c40 <__aeabi_uwrite8+0x610>
  4784a0:	e284400c 	add	r4, r4, #12	; 0xc
  4784a4:	e285500c 	add	r5, r5, #12	; 0xc
  4784a8:	e1560004 	cmp	r6, r4
  4784ac:	1affffee 	bne	47846c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x310>
  4784b0:	e7993007 	ldr	r3, [r9, r7]
  4784b4:	e8930030 	ldm	r3, {r4, r5}
  4784b8:	e1540005 	cmp	r4, r5
  4784bc:	0a000006 	beq	4784dc <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x380>
  4784c0:	e2840008 	add	r0, r4, #8	; 0x8
  4784c4:	e284400c 	add	r4, r4, #12	; 0xc
  4784c8:	ebfdf137 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4784cc:	e1550004 	cmp	r5, r4
  4784d0:	1afffffa 	bne	4784c0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x364>
  4784d4:	e7993007 	ldr	r3, [r9, r7]
  4784d8:	e5934000 	ldr	r4, [r3]
  4784dc:	e3540000 	cmp	r4, #0	; 0x0
  4784e0:	0a000002 	beq	4784f0 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x394>
  4784e4:	e1a00004 	mov	r0, r4
  4784e8:	e3a01000 	mov	r1, #0	; 0x0
  4784ec:	ebfc4fa3 	bl	38c380 <_Z10CustomFreePvi>
  4784f0:	e7993007 	ldr	r3, [r9, r7]
  4784f4:	e08bb08b 	add	fp, fp, fp, lsl #1
  4784f8:	e2881d06 	add	r1, r8, #384	; 0x180
  4784fc:	e088210b 	add	r2, r8, fp, lsl #2
  478500:	e5831008 	str	r1, [r3, #8]
  478504:	e5832004 	str	r2, [r3, #4]
  478508:	e5838000 	str	r8, [r3]
  47850c:	eaffffc4 	b	478424 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x2c8>
  478510:	e59f0130 	ldr	r0, [pc, #304]	; 478648 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4ec>
  478514:	e3a010a6 	mov	r1, #166	; 0xa6
  478518:	e59f212c 	ldr	r2, [pc, #300]	; 47864c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4f0>
  47851c:	e59f312c 	ldr	r3, [pc, #300]	; 478650 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4f4>
  478520:	e08f0000 	add	r0, pc, r0
  478524:	e08f2002 	add	r2, pc, r2
  478528:	e08f3003 	add	r3, pc, r3
  47852c:	ebfbe393 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478530:	e59a0000 	ldr	r0, [sl]
  478534:	eaffff85 	b	478350 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x1f4>
  478538:	e59f0114 	ldr	r0, [pc, #276]	; 478654 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4f8>
  47853c:	e3a010a6 	mov	r1, #166	; 0xa6
  478540:	e59f2110 	ldr	r2, [pc, #272]	; 478658 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x4fc>
  478544:	e59f3110 	ldr	r3, [pc, #272]	; 47865c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x500>
  478548:	e08f0000 	add	r0, pc, r0
  47854c:	e08f2002 	add	r2, pc, r2
  478550:	e08f3003 	add	r3, pc, r3
  478554:	ebfbe389 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478558:	e59a3000 	ldr	r3, [sl]
  47855c:	eaffff81 	b	478368 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x20c>
  478560:	e59f00f8 	ldr	r0, [pc, #248]	; 478660 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x504>
  478564:	e3a010a6 	mov	r1, #166	; 0xa6
  478568:	e59f20f4 	ldr	r2, [pc, #244]	; 478664 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x508>
  47856c:	e59f30f4 	ldr	r3, [pc, #244]	; 478668 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x50c>
  478570:	e08f0000 	add	r0, pc, r0
  478574:	e08f2002 	add	r2, pc, r2
  478578:	e08f3003 	add	r3, pc, r3
  47857c:	ebfbe37f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478580:	e59a0000 	ldr	r0, [sl]
  478584:	eaffff7f 	b	478388 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x22c>
  478588:	e59f00dc 	ldr	r0, [pc, #220]	; 47866c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x510>
  47858c:	e3a010a6 	mov	r1, #166	; 0xa6
  478590:	e59f20d8 	ldr	r2, [pc, #216]	; 478670 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x514>
  478594:	e59f30d8 	ldr	r3, [pc, #216]	; 478674 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x518>
  478598:	e08f0000 	add	r0, pc, r0
  47859c:	e08f2002 	add	r2, pc, r2
  4785a0:	e08f3003 	add	r3, pc, r3
  4785a4:	ebfbe375 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4785a8:	e59a0000 	ldr	r0, [sl]
  4785ac:	eaffff7c 	b	4783a4 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x248>
  4785b0:	e59f00c0 	ldr	r0, [pc, #192]	; 478678 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x51c>
  4785b4:	e3a010a6 	mov	r1, #166	; 0xa6
  4785b8:	e59f20bc 	ldr	r2, [pc, #188]	; 47867c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x520>
  4785bc:	e59f30bc 	ldr	r3, [pc, #188]	; 478680 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x524>
  4785c0:	e08f0000 	add	r0, pc, r0
  4785c4:	e08f2002 	add	r2, pc, r2
  4785c8:	e08f3003 	add	r3, pc, r3
  4785cc:	ebfbe36b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4785d0:	e59a0000 	ldr	r0, [sl]
  4785d4:	eaffff77 	b	4783b8 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x25c>
  4785d8:	e59f00a4 	ldr	r0, [pc, #164]	; 478684 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x528>
  4785dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4785e0:	e59f20a0 	ldr	r2, [pc, #160]	; 478688 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x52c>
  4785e4:	e59f30a0 	ldr	r3, [pc, #160]	; 47868c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x530>
  4785e8:	e08f0000 	add	r0, pc, r0
  4785ec:	e08f2002 	add	r2, pc, r2
  4785f0:	e08f3003 	add	r3, pc, r3
  4785f4:	ebfbe361 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4785f8:	e59a0000 	ldr	r0, [sl]
  4785fc:	eaffff75 	b	4783d8 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x27c>
  478600:	e59f0088 	ldr	r0, [pc, #136]	; 478690 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x534>
  478604:	e3a010a6 	mov	r1, #166	; 0xa6
  478608:	e59f2084 	ldr	r2, [pc, #132]	; 478694 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x538>
  47860c:	e59f3084 	ldr	r3, [pc, #132]	; 478698 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x53c>
  478610:	e08f0000 	add	r0, pc, r0
  478614:	e08f2002 	add	r2, pc, r2
  478618:	e08f3003 	add	r3, pc, r3
  47861c:	ebfbe357 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478620:	e59a3000 	ldr	r3, [sl]
  478624:	eaffff3f 	b	478328 <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib+0x1cc>
  478628:	00a0d338 	.word	0x00a0d338
  47862c:	00002258 	.word	0x00002258
  478630:	008c10f8 	.word	0x008c10f8
  478634:	008c039c 	.word	0x008c039c
  478638:	00000fc4 	.word	0x00000fc4
  47863c:	000047d4 	.word	0x000047d4
  478640:	00ba75a8 	.word	0x00ba75a8
  478644:	00ba756c 	.word	0x00ba756c
  478648:	008b1874 	.word	0x008b1874
  47864c:	008c12dc 	.word	0x008c12dc
  478650:	008b18a8 	.word	0x008b18a8
  478654:	008b184c 	.word	0x008b184c
  478658:	008c12b4 	.word	0x008c12b4
  47865c:	008b1880 	.word	0x008b1880
  478660:	008b1824 	.word	0x008b1824
  478664:	008c128c 	.word	0x008c128c
  478668:	008b1858 	.word	0x008b1858
  47866c:	008b17fc 	.word	0x008b17fc
  478670:	008c1264 	.word	0x008c1264
  478674:	008b1830 	.word	0x008b1830
  478678:	008b17d4 	.word	0x008b17d4
  47867c:	008c123c 	.word	0x008c123c
  478680:	008b1808 	.word	0x008b1808
  478684:	008b17ac 	.word	0x008b17ac
  478688:	008c1214 	.word	0x008c1214
  47868c:	008b17e0 	.word	0x008b17e0
  478690:	008b1784 	.word	0x008b1784
  478694:	008c11ec 	.word	0x008c11ec
  478698:	008b17b8 	.word	0x008b17b8
