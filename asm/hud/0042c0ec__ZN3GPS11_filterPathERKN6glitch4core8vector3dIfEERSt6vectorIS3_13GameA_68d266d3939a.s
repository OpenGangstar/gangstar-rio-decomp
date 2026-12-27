/* _ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE
 * GPS::_filterPath(glitch::core::vector3d<float> const&, std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13100
 * Address: 0x0042c0ec  Size: 0xe14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 13100
 * Status: analysis listing
 */

0042c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>:
  42c0ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  42c0f0:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  42c0f4:	e1a04002 	mov	r4, r2
  42c0f8:	e24dd054 	sub	sp, sp, #84	; 0x54
  42c0fc:	e1a06000 	mov	r6, r0
  42c100:	e58d100c 	str	r1, [sp, #12]
  42c104:	e5922004 	ldr	r2, [r2, #4]
  42c108:	e5943000 	ldr	r3, [r4]
  42c10c:	e0633002 	rsb	r3, r3, r2
  42c110:	e1a03143 	asr	r3, r3, #2
  42c114:	e0832103 	add	r2, r3, r3, lsl #2
  42c118:	e0822202 	add	r2, r2, r2, lsl #4
  42c11c:	e0822402 	add	r2, r2, r2, lsl #8
  42c120:	e0822802 	add	r2, r2, r2, lsl #16
  42c124:	e0833082 	add	r3, r3, r2, lsl #1
  42c128:	e3530001 	cmp	r3, #1	; 0x1
  42c12c:	da0000af 	ble	42c3f0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x304>
  42c130:	e0833083 	add	r3, r3, r3, lsl #1
  42c134:	e3a02000 	mov	r2, #0	; 0x0
  42c138:	e58d2044 	str	r2, [sp, #68]
  42c13c:	e1a05103 	lsl	r5, r3, #2
  42c140:	e58d203c 	str	r2, [sp, #60]
  42c144:	e1a00005 	mov	r0, r5
  42c148:	e58d2040 	str	r2, [sp, #64]
  42c14c:	ebfd8085 	bl	38c368 <_Z11CustomAllocj>
  42c150:	e594c000 	ldr	ip, [r4]
  42c154:	e5941004 	ldr	r1, [r4, #4]
  42c158:	e15c0001 	cmp	ip, r1
  42c15c:	e0805005 	add	r5, r0, r5
  42c160:	e58d003c 	str	r0, [sp, #60]
  42c164:	e58d5044 	str	r5, [sp, #68]
  42c168:	e58d0040 	str	r0, [sp, #64]
  42c16c:	0a000017 	beq	42c1d0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xe4>
  42c170:	e1a0200c 	mov	r2, ip
  42c174:	e1a03000 	mov	r3, r0
  42c178:	e3530000 	cmp	r3, #0	; 0x0
  42c17c:	0a000005 	beq	42c198 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xac>
  42c180:	edd27a00 	flds	s15, [r2]
  42c184:	edc37a00 	fsts	s15, [r3]
  42c188:	edd27a01 	flds	s15, [r2, #4]
  42c18c:	edc37a01 	fsts	s15, [r3, #4]
  42c190:	edd27a02 	flds	s15, [r2, #8]
  42c194:	edc37a02 	fsts	s15, [r3, #8]
  42c198:	e282200c 	add	r2, r2, #12	; 0xc
  42c19c:	e283300c 	add	r3, r3, #12	; 0xc
  42c1a0:	e1510002 	cmp	r1, r2
  42c1a4:	1afffff3 	bne	42c178 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x8c>
  42c1a8:	e28c200c 	add	r2, ip, #12	; 0xc
  42c1ac:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42c1b0:	e0622001 	rsb	r2, r2, r1
  42c1b4:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  42c1b8:	e1a02122 	lsr	r2, r2, #2
  42c1bc:	e0030293 	mul	r3, r3, r2
  42c1c0:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42c1c4:	e2833001 	add	r3, r3, #1	; 0x1
  42c1c8:	e0833083 	add	r3, r3, r3, lsl #1
  42c1cc:	e0800103 	add	r0, r0, r3, lsl #2
  42c1d0:	e28d5050 	add	r5, sp, #80	; 0x50
  42c1d4:	eeb69a00 	fconsts	s18, #96
  42c1d8:	e58d0040 	str	r0, [sp, #64]
  42c1dc:	eddf8ac9 	flds	s17, [pc, #804]
  42c1e0:	e5353014 	ldr	r3, [r5, #-20]!
  42c1e4:	e0632000 	rsb	r2, r3, r0
  42c1e8:	e1a02142 	asr	r2, r2, #2
  42c1ec:	e082b102 	add	fp, r2, r2, lsl #2
  42c1f0:	e08bb20b 	add	fp, fp, fp, lsl #4
  42c1f4:	e08bb40b 	add	fp, fp, fp, lsl #8
  42c1f8:	e08bb80b 	add	fp, fp, fp, lsl #16
  42c1fc:	e082b08b 	add	fp, r2, fp, lsl #1
  42c200:	ea000008 	b	42c228 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x13c>
  42c204:	e3a07000 	mov	r7, #0	; 0x0
  42c208:	e1a0b001 	mov	fp, r1
  42c20c:	e1a08007 	mov	r8, r7
  42c210:	e24b1001 	sub	r1, fp, #1	; 0x1
  42c214:	e1510008 	cmp	r1, r8
  42c218:	e1a0a001 	mov	sl, r1
  42c21c:	ca000076 	bgt	42c3fc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x310>
  42c220:	e3500000 	cmp	r0, #0	; 0x0
  42c224:	0a00008b 	beq	42c458 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x36c>
  42c228:	e35b0002 	cmp	fp, #2	; 0x2
  42c22c:	d1a0100b 	movle	r1, fp
  42c230:	d3a00000 	movle	r0, #0	; 0x0
  42c234:	dafffff2 	ble	42c204 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x118>
  42c238:	e283200c 	add	r2, r3, #12	; 0xc
  42c23c:	ed937a01 	flds	s14, [r3, #4]
  42c240:	edd27a01 	flds	s15, [r2, #4]
  42c244:	ee777a67 	fsubs	s15, s14, s15
  42c248:	edd35a00 	flds	s11, [r3]
  42c24c:	edd36a03 	flds	s13, [r3, #12]
  42c250:	ed927a02 	flds	s14, [r2, #8]
  42c254:	ed936a02 	flds	s12, [r3, #8]
  42c258:	ee677aa7 	fmuls	s15, s15, s15
  42c25c:	ee756ae6 	fsubs	s13, s11, s13
  42c260:	ee467aa6 	fmacs	s15, s13, s13
  42c264:	ee367a47 	fsubs	s14, s12, s14
  42c268:	ee477a07 	fmacs	s15, s14, s14
  42c26c:	eef47ae8 	fcmpes	s15, s17
  42c270:	eef1fa10 	fmstat
  42c274:	53a00000 	movpl	r0, #0	; 0x0
  42c278:	5a00001b 	bpl	42c2ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x200>
  42c27c:	e59dc040 	ldr	ip, [sp, #64]
  42c280:	e2832018 	add	r2, r3, #24	; 0x18
  42c284:	e152000c 	cmp	r2, ip
  42c288:	0a000013 	beq	42c2dc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x1f0>
  42c28c:	e062200c 	rsb	r2, r2, ip
  42c290:	e1a01142 	asr	r1, r2, #2
  42c294:	e0812101 	add	r2, r1, r1, lsl #2
  42c298:	e0822202 	add	r2, r2, r2, lsl #4
  42c29c:	e0822402 	add	r2, r2, r2, lsl #8
  42c2a0:	e0822802 	add	r2, r2, r2, lsl #16
  42c2a4:	e0812082 	add	r2, r1, r2, lsl #1
  42c2a8:	e3520000 	cmp	r2, #0	; 0x0
  42c2ac:	da00000a 	ble	42c2dc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x1f0>
  42c2b0:	e2522001 	subs	r2, r2, #1	; 0x1
  42c2b4:	edd37a06 	flds	s15, [r3, #24]
  42c2b8:	edc37a03 	fsts	s15, [r3, #12]
  42c2bc:	edd37a07 	flds	s15, [r3, #28]
  42c2c0:	edc37a04 	fsts	s15, [r3, #16]
  42c2c4:	edd37a08 	flds	s15, [r3, #32]
  42c2c8:	edc37a05 	fsts	s15, [r3, #20]
  42c2cc:	e283300c 	add	r3, r3, #12	; 0xc
  42c2d0:	1afffff6 	bne	42c2b0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x1c4>
  42c2d4:	e59d303c 	ldr	r3, [sp, #60]
  42c2d8:	e59dc040 	ldr	ip, [sp, #64]
  42c2dc:	e24bb001 	sub	fp, fp, #1	; 0x1
  42c2e0:	e3a00001 	mov	r0, #1	; 0x1
  42c2e4:	e24cc00c 	sub	ip, ip, #12	; 0xc
  42c2e8:	e58dc040 	str	ip, [sp, #64]
  42c2ec:	e24b1001 	sub	r1, fp, #1	; 0x1
  42c2f0:	e24be002 	sub	lr, fp, #2	; 0x2
  42c2f4:	e0817081 	add	r7, r1, r1, lsl #1
  42c2f8:	e08ee08e 	add	lr, lr, lr, lsl #1
  42c2fc:	e083c107 	add	ip, r3, r7, lsl #2
  42c300:	e083210e 	add	r2, r3, lr, lsl #2
  42c304:	ed9c7a01 	flds	s14, [ip, #4]
  42c308:	edd27a01 	flds	s15, [r2, #4]
  42c30c:	ee777a67 	fsubs	s15, s14, s15
  42c310:	eddc5a00 	flds	s11, [ip]
  42c314:	edd26a00 	flds	s13, [r2]
  42c318:	ed9c6a02 	flds	s12, [ip, #8]
  42c31c:	ed927a02 	flds	s14, [r2, #8]
  42c320:	ee677aa7 	fmuls	s15, s15, s15
  42c324:	ee756ae6 	fsubs	s13, s11, s13
  42c328:	ee467aa6 	fmacs	s15, s13, s13
  42c32c:	ee367a47 	fsubs	s14, s12, s14
  42c330:	ee477a07 	fmacs	s15, s14, s14
  42c334:	eef47ae8 	fcmpes	s15, s17
  42c338:	eef1fa10 	fmstat
  42c33c:	51a0100b 	movpl	r1, fp
  42c340:	5affffaf 	bpl	42c204 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x118>
  42c344:	e08bb08b 	add	fp, fp, fp, lsl #1
  42c348:	e59dc040 	ldr	ip, [sp, #64]
  42c34c:	e083e10b 	add	lr, r3, fp, lsl #2
  42c350:	e24e200c 	sub	r2, lr, #12	; 0xc
  42c354:	e152000c 	cmp	r2, ip
  42c358:	0a000014 	beq	42c3b0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x2c4>
  42c35c:	e062200c 	rsb	r2, r2, ip
  42c360:	e1a00142 	asr	r0, r2, #2
  42c364:	e0802100 	add	r2, r0, r0, lsl #2
  42c368:	e0822202 	add	r2, r2, r2, lsl #4
  42c36c:	e0822402 	add	r2, r2, r2, lsl #8
  42c370:	e0822802 	add	r2, r2, r2, lsl #16
  42c374:	e0802082 	add	r2, r0, r2, lsl #1
  42c378:	e3520000 	cmp	r2, #0	; 0x0
  42c37c:	da00000b 	ble	42c3b0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x2c4>
  42c380:	e1a0300e 	mov	r3, lr
  42c384:	e2522001 	subs	r2, r2, #1	; 0x1
  42c388:	ed537a03 	flds	s15, [r3, #-12]
  42c38c:	ed437a06 	fsts	s15, [r3, #-24]
  42c390:	ed537a02 	flds	s15, [r3, #-8]
  42c394:	ed437a05 	fsts	s15, [r3, #-20]
  42c398:	ed537a01 	flds	s15, [r3, #-4]
  42c39c:	ed437a04 	fsts	s15, [r3, #-16]
  42c3a0:	e283300c 	add	r3, r3, #12	; 0xc
  42c3a4:	1afffff6 	bne	42c384 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x298>
  42c3a8:	e59d303c 	ldr	r3, [sp, #60]
  42c3ac:	e59dc040 	ldr	ip, [sp, #64]
  42c3b0:	e24cc00c 	sub	ip, ip, #12	; 0xc
  42c3b4:	e3a00001 	mov	r0, #1	; 0x1
  42c3b8:	e58dc040 	str	ip, [sp, #64]
  42c3bc:	eaffff90 	b	42c204 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x118>
  42c3c0:	e59d4014 	ldr	r4, [sp, #20]
  42c3c4:	e59d5040 	ldr	r5, [sp, #64]
  42c3c8:	e59dc044 	ldr	ip, [sp, #68]
  42c3cc:	e8940007 	ldm	r4, {r0, r1, r2}
  42c3d0:	e3500000 	cmp	r0, #0	; 0x0
  42c3d4:	e8841028 	stm	r4, {r3, r5, ip}
  42c3d8:	e58d1040 	str	r1, [sp, #64]
  42c3dc:	e58d2044 	str	r2, [sp, #68]
  42c3e0:	e58d003c 	str	r0, [sp, #60]
  42c3e4:	0a000001 	beq	42c3f0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x304>
  42c3e8:	e3a01000 	mov	r1, #0	; 0x0
  42c3ec:	ebfd7fe3 	bl	38c380 <_Z10CustomFreePvi>
  42c3f0:	e28dd054 	add	sp, sp, #84	; 0x54
  42c3f4:	ecbd8b08 	vldmia	sp!, {d8-d11}
  42c3f8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  42c3fc:	e287900c 	add	r9, r7, #12	; 0xc
  42c400:	e0832007 	add	r2, r3, r7
  42c404:	e0831009 	add	r1, r3, r9
  42c408:	ed925a01 	flds	s10, [r2, #4]
  42c40c:	edd15a01 	flds	s11, [r1, #4]
  42c410:	ee757a65 	fsubs	s15, s10, s11
  42c414:	ed924a00 	flds	s8, [r2]
  42c418:	edd14a00 	flds	s9, [r1]
  42c41c:	edd16a02 	flds	s13, [r1, #8]
  42c420:	ed926a02 	flds	s12, [r2, #8]
  42c424:	e2888001 	add	r8, r8, #1	; 0x1
  42c428:	ee677aa7 	fmuls	s15, s15, s15
  42c42c:	ee347a64 	fsubs	s14, s8, s9
  42c430:	ee477a07 	fmacs	s15, s14, s14
  42c434:	ee367a66 	fsubs	s14, s12, s13
  42c438:	ee477a07 	fmacs	s15, s14, s14
  42c43c:	eef47ae8 	fcmpes	s15, s17
  42c440:	eef1fa10 	fmstat
  42c444:	51a0a00b 	movpl	sl, fp
  42c448:	4a000299 	bmi	42ceb4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xdc8>
  42c44c:	e1a07009 	mov	r7, r9
  42c450:	e1a0b00a 	mov	fp, sl
  42c454:	eaffff6d 	b	42c210 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x124>
  42c458:	e35b0002 	cmp	fp, #2	; 0x2
  42c45c:	cef7ba00 	fconstsgt	s23, #112
  42c460:	cef69a00 	fconstsgt	s19, #96
  42c464:	da000007 	ble	42c488 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x39c>
  42c468:	e3a08000 	mov	r8, #0	; 0x0
  42c46c:	e3a07001 	mov	r7, #1	; 0x1
  42c470:	e1a09008 	mov	r9, r8
  42c474:	e1510007 	cmp	r1, r7
  42c478:	e1a0a001 	mov	sl, r1
  42c47c:	da0001e9 	ble	42cc28 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb3c>
  42c480:	e35b0002 	cmp	fp, #2	; 0x2
  42c484:	ca0001ee 	bgt	42cc44 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb58>
  42c488:	e0812081 	add	r2, r1, r1, lsl #1
  42c48c:	e35b0002 	cmp	fp, #2	; 0x2
  42c490:	ed936a00 	flds	s12, [r3]
  42c494:	ed935a01 	flds	s10, [r3, #4]
  42c498:	e0830102 	add	r0, r3, r2, lsl #2
  42c49c:	ed937a02 	flds	s14, [r3, #8]
  42c4a0:	edd06a00 	flds	s13, [r0]
  42c4a4:	eddf2a15 	flds	s5, [pc, #84]
  42c4a8:	edd07a02 	flds	s15, [r0, #8]
  42c4ac:	edd05a01 	flds	s11, [r0, #4]
  42c4b0:	edcd2a0c 	fsts	s5, [sp, #48]
  42c4b4:	edcd2a0d 	fsts	s5, [sp, #52]
  42c4b8:	edcd2a0e 	fsts	s5, [sp, #56]
  42c4bc:	da00007d 	ble	42c6b8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x5cc>
  42c4c0:	e3510000 	cmp	r1, #0	; 0x0
  42c4c4:	da00007b 	ble	42c6b8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x5cc>
  42c4c8:	ee755a65 	fsubs	s11, s10, s11
  42c4cc:	e3a00000 	mov	r0, #0	; 0x0
  42c4d0:	e3e02000 	mvn	r2, #0	; 0x0
  42c4d4:	e1a07000 	mov	r7, r0
  42c4d8:	e1a08000 	mov	r8, r0
  42c4dc:	eddf9a09 	flds	s19, [pc, #36]
  42c4e0:	ed9f9a07 	flds	s18, [pc, #28]
  42c4e4:	ee250aa5 	fmuls	s0, s11, s11
  42c4e8:	ee766a66 	fsubs	s13, s12, s13
  42c4ec:	ee060aa6 	fmacs	s0, s13, s13
  42c4f0:	ee777a67 	fsubs	s15, s14, s15
  42c4f4:	eef78a00 	fconsts	s17, #112
  42c4f8:	ee070aa7 	fmacs	s0, s15, s15
  42c4fc:	ea000025 	b	42c598 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x4ac>
  42c500:	00000000 	.word	0x00000000
  42c504:	47afc800 	.word	0x47afc800
  42c508:	49742400 	.word	0x49742400
  42c50c:	eeb06a43 	fcpys	s12, s6
  42c510:	eef06a63 	fcpys	s13, s7
  42c514:	eeb07a44 	fcpys	s14, s8
  42c518:	edd37a01 	flds	s15, [r3, #4]
  42c51c:	ee767ae7 	fsubs	s15, s13, s15
  42c520:	ed935a00 	flds	s10, [r3]
  42c524:	edd35a02 	flds	s11, [r3, #8]
  42c528:	e3580000 	cmp	r8, #0	; 0x0
  42c52c:	ee677aa7 	fmuls	s15, s15, s15
  42c530:	ee365a45 	fsubs	s10, s12, s10
  42c534:	ee457a05 	fmacs	s15, s10, s10
  42c538:	ee775a65 	fsubs	s11, s14, s11
  42c53c:	ee457aa5 	fmacs	s15, s11, s11
  42c540:	1a000006 	bne	42c560 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x474>
  42c544:	eef42ae7 	fcmpes	s5, s15
  42c548:	eef1fa10 	fmstat
  42c54c:	da00000d 	ble	42c588 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x49c>
  42c550:	eef42ac9 	fcmpes	s5, s18
  42c554:	eef1fa10 	fmstat
  42c558:	da00000a 	ble	42c588 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x49c>
  42c55c:	e3a08001 	mov	r8, #1	; 0x1
  42c560:	eeb40ae7 	fcmpes	s0, s15
  42c564:	eef1fa10 	fmstat
  42c568:	da000006 	ble	42c588 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x49c>
  42c56c:	eef47ae9 	fcmpes	s15, s19
  42c570:	eef1fa10 	fmstat
  42c574:	4eb00a67 	fcpysmi	s0, s15
  42c578:	41a02007 	movmi	r2, r7
  42c57c:	4d8d6a0c 	fstsmi	s12, [sp, #48]
  42c580:	4dcd6a0d 	fstsmi	s13, [sp, #52]
  42c584:	4d8d7a0e 	fstsmi	s14, [sp, #56]
  42c588:	e15c0001 	cmp	ip, r1
  42c58c:	eef02a67 	fcpys	s5, s15
  42c590:	0a00002b 	beq	42c644 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x558>
  42c594:	e1a0700c 	mov	r7, ip
  42c598:	e083c000 	add	ip, r3, r0
  42c59c:	e280000c 	add	r0, r0, #12	; 0xc
  42c5a0:	e083e000 	add	lr, r3, r0
  42c5a4:	eddc6a01 	flds	s13, [ip, #4]
  42c5a8:	edde3a01 	flds	s7, [lr, #4]
  42c5ac:	ee734ae6 	fsubs	s9, s7, s13
  42c5b0:	ed9c6a00 	flds	s12, [ip]
  42c5b4:	ed9e3a00 	flds	s6, [lr]
  42c5b8:	ed9c7a02 	flds	s14, [ip, #8]
  42c5bc:	ed9e4a02 	flds	s8, [lr, #8]
  42c5c0:	e287c001 	add	ip, r7, #1	; 0x1
  42c5c4:	ed931a00 	flds	s2, [r3]
  42c5c8:	edd30a01 	flds	s1, [r3, #4]
  42c5cc:	edd31a02 	flds	s3, [r3, #8]
  42c5d0:	ee647aa4 	fmuls	s15, s9, s9
  42c5d4:	ee335a46 	fsubs	s10, s6, s12
  42c5d8:	ee457a05 	fmacs	s15, s10, s10
  42c5dc:	ee745a47 	fsubs	s11, s8, s14
  42c5e0:	ee457aa5 	fmacs	s15, s11, s11
  42c5e4:	eef17ae7 	fsqrts	s15, s15
  42c5e8:	eef57a40 	fcmpzs	s15
  42c5ec:	eef1fa10 	fmstat
  42c5f0:	0affffc5 	beq	42c50c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x420>
  42c5f4:	ee882aa7 	fdivs	s4, s17, s15
  42c5f8:	ee644a82 	fmuls	s9, s9, s4
  42c5fc:	ee700ae6 	fsubs	s1, s1, s13
  42c600:	ee258a02 	fmuls	s16, s10, s4
  42c604:	ee205aa4 	fmuls	s10, s1, s9
  42c608:	ee311a46 	fsubs	s2, s2, s12
  42c60c:	ee015a08 	fmacs	s10, s2, s16
  42c610:	ee655a82 	fmuls	s11, s11, s4
  42c614:	ee711ac7 	fsubs	s3, s3, s14
  42c618:	ee015aa5 	fmacs	s10, s3, s11
  42c61c:	eeb55ac0 	fcmpezs	s10
  42c620:	eef1fa10 	fmstat
  42c624:	4affffbb 	bmi	42c518 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x42c>
  42c628:	eeb45ae7 	fcmpes	s10, s15
  42c62c:	eef1fa10 	fmstat
  42c630:	de057a25 	fmacsle	s14, s10, s11
  42c634:	de056a08 	fmacsle	s12, s10, s16
  42c638:	de456a24 	fmacsle	s13, s10, s9
  42c63c:	caffffb2 	bgt	42c50c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x420>
  42c640:	eaffffb4 	b	42c518 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x42c>
  42c644:	e3720001 	cmn	r2, #1	; 0x1
  42c648:	0a00001a 	beq	42c6b8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x5cc>
  42c64c:	e24bb002 	sub	fp, fp, #2	; 0x2
  42c650:	e15b0002 	cmp	fp, r2
  42c654:	da000017 	ble	42c6b8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x5cc>
  42c658:	e1a01003 	mov	r1, r3
  42c65c:	e3a0300c 	mov	r3, #12	; 0xc
  42c660:	e1a00005 	mov	r0, r5
  42c664:	e0221293 	mla	r2, r3, r2, r1
  42c668:	eb009920 	bl	452af0 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EESA_>
  42c66c:	e28d0030 	add	r0, sp, #48	; 0x30
  42c670:	e59d103c 	ldr	r1, [sp, #60]
  42c674:	ebff21d5 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  42c678:	ed5f7a5e 	flds	s15, [pc, #-376]
  42c67c:	ee070a10 	fmsr	s14, r0
  42c680:	eeb47a67 	fcmps	s14, s15
  42c684:	eef1fa10 	fmstat
  42c688:	5a000002 	bpl	42c698 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x5ac>
  42c68c:	e1a00005 	mov	r0, r5
  42c690:	e59d103c 	ldr	r1, [sp, #60]
  42c694:	eb0098f7 	bl	452a78 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EE>
  42c698:	e59d303c 	ldr	r3, [sp, #60]
  42c69c:	eddd7a0c 	flds	s15, [sp, #48]
  42c6a0:	edc37a00 	fsts	s15, [r3]
  42c6a4:	eddd7a0d 	flds	s15, [sp, #52]
  42c6a8:	edc37a01 	fsts	s15, [r3, #4]
  42c6ac:	eddd7a0e 	flds	s15, [sp, #56]
  42c6b0:	edc37a02 	fsts	s15, [r3, #8]
  42c6b4:	e59d303c 	ldr	r3, [sp, #60]
  42c6b8:	e59db040 	ldr	fp, [sp, #64]
  42c6bc:	ed937a00 	flds	s14, [r3]
  42c6c0:	edd36a01 	flds	s13, [r3, #4]
  42c6c4:	edd37a02 	flds	s15, [r3, #8]
  42c6c8:	e063100b 	rsb	r1, r3, fp
  42c6cc:	e1a01141 	asr	r1, r1, #2
  42c6d0:	e0812101 	add	r2, r1, r1, lsl #2
  42c6d4:	e0822202 	add	r2, r2, r2, lsl #4
  42c6d8:	e0822402 	add	r2, r2, r2, lsl #8
  42c6dc:	e0822802 	add	r2, r2, r2, lsl #16
  42c6e0:	e0812082 	add	r2, r1, r2, lsl #1
  42c6e4:	e242c001 	sub	ip, r2, #1	; 0x1
  42c6e8:	e3520002 	cmp	r2, #2	; 0x2
  42c6ec:	e08c108c 	add	r1, ip, ip, lsl #1
  42c6f0:	e1a0e101 	lsl	lr, r1, #2
  42c6f4:	e0831101 	add	r1, r3, r1, lsl #2
  42c6f8:	e083000e 	add	r0, r3, lr
  42c6fc:	edd11a00 	flds	s3, [r1]
  42c700:	ed901a01 	flds	s2, [r0, #4]
  42c704:	ed902a02 	flds	s4, [r0, #8]
  42c708:	da00008a 	ble	42c938 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x84c>
  42c70c:	ee766ac1 	fsubs	s13, s13, s2
  42c710:	e2427002 	sub	r7, r2, #2	; 0x2
  42c714:	e3e01000 	mvn	r1, #0	; 0x0
  42c718:	e3a09000 	mov	r9, #0	; 0x0
  42c71c:	e087c087 	add	ip, r7, r7, lsl #1
  42c720:	ed5f2a8a 	flds	s5, [pc, #-552]
  42c724:	ed5f9a89 	flds	s19, [pc, #-548]
  42c728:	ed1f9a8b 	flds	s18, [pc, #-556]
  42c72c:	e1a0c10c 	lsl	ip, ip, #2
  42c730:	e58d2010 	str	r2, [sp, #16]
  42c734:	ee260aa6 	fmuls	s0, s13, s13
  42c738:	ee377a61 	fsubs	s14, s14, s3
  42c73c:	ee070a07 	fmacs	s0, s14, s14
  42c740:	ee777ac2 	fsubs	s15, s15, s4
  42c744:	eef78a00 	fconsts	s17, #112
  42c748:	ee070aa7 	fmacs	s0, s15, s15
  42c74c:	ea000027 	b	42c7f0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x704>
  42c750:	eeb06a43 	fcpys	s12, s6
  42c754:	eef06a63 	fcpys	s13, s7
  42c758:	eeb07a44 	fcpys	s14, s8
  42c75c:	edd07a01 	flds	s15, [r0, #4]
  42c760:	ee767ae7 	fsubs	s15, s13, s15
  42c764:	ed905a00 	flds	s10, [r0]
  42c768:	edd05a02 	flds	s11, [r0, #8]
  42c76c:	e3590000 	cmp	r9, #0	; 0x0
  42c770:	ee677aa7 	fmuls	s15, s15, s15
  42c774:	ee365a45 	fsubs	s10, s12, s10
  42c778:	ee457a05 	fmacs	s15, s10, s10
  42c77c:	ee775a65 	fsubs	s11, s14, s11
  42c780:	ee457aa5 	fmacs	s15, s11, s11
  42c784:	1a000006 	bne	42c7a4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x6b8>
  42c788:	eef42ae7 	fcmpes	s5, s15
  42c78c:	eef1fa10 	fmstat
  42c790:	da00000d 	ble	42c7cc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x6e0>
  42c794:	eef42ac9 	fcmpes	s5, s18
  42c798:	eef1fa10 	fmstat
  42c79c:	da00000a 	ble	42c7cc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x6e0>
  42c7a0:	e3a09001 	mov	r9, #1	; 0x1
  42c7a4:	eeb40ae7 	fcmpes	s0, s15
  42c7a8:	eef1fa10 	fmstat
  42c7ac:	da000006 	ble	42c7cc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x6e0>
  42c7b0:	eef47ae9 	fcmpes	s15, s19
  42c7b4:	eef1fa10 	fmstat
  42c7b8:	4eb00a67 	fcpysmi	s0, s15
  42c7bc:	41a01007 	movmi	r1, r7
  42c7c0:	4d8d6a0c 	fstsmi	s12, [sp, #48]
  42c7c4:	4dcd6a0d 	fstsmi	s13, [sp, #52]
  42c7c8:	4d8d7a0e 	fstsmi	s14, [sp, #56]
  42c7cc:	e2477001 	sub	r7, r7, #1	; 0x1
  42c7d0:	e24cc00c 	sub	ip, ip, #12	; 0xc
  42c7d4:	e3770001 	cmn	r7, #1	; 0x1
  42c7d8:	e24ee00c 	sub	lr, lr, #12	; 0xc
  42c7dc:	0a000029 	beq	42c888 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x79c>
  42c7e0:	eef02a67 	fcpys	s5, s15
  42c7e4:	edd01a00 	flds	s3, [r0]
  42c7e8:	ed901a01 	flds	s2, [r0, #4]
  42c7ec:	ed902a02 	flds	s4, [r0, #8]
  42c7f0:	e083a00c 	add	sl, r3, ip
  42c7f4:	e083800e 	add	r8, r3, lr
  42c7f8:	edda6a01 	flds	s13, [sl, #4]
  42c7fc:	edd83a01 	flds	s7, [r8, #4]
  42c800:	ee734ae6 	fsubs	s9, s7, s13
  42c804:	ed9a6a00 	flds	s12, [sl]
  42c808:	ed983a00 	flds	s6, [r8]
  42c80c:	ed9a7a02 	flds	s14, [sl, #8]
  42c810:	ed984a02 	flds	s8, [r8, #8]
  42c814:	ee647aa4 	fmuls	s15, s9, s9
  42c818:	ee335a46 	fsubs	s10, s6, s12
  42c81c:	ee457a05 	fmacs	s15, s10, s10
  42c820:	ee745a47 	fsubs	s11, s8, s14
  42c824:	ee457aa5 	fmacs	s15, s11, s11
  42c828:	eef17ae7 	fsqrts	s15, s15
  42c82c:	eef57a40 	fcmpzs	s15
  42c830:	eef1fa10 	fmstat
  42c834:	0affffc5 	beq	42c750 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x664>
  42c838:	eec80aa7 	fdivs	s1, s17, s15
  42c83c:	ee644aa0 	fmuls	s9, s9, s1
  42c840:	ee311a66 	fsubs	s2, s2, s13
  42c844:	ee258a20 	fmuls	s16, s10, s1
  42c848:	ee215a24 	fmuls	s10, s2, s9
  42c84c:	ee711ac6 	fsubs	s3, s3, s12
  42c850:	ee015a88 	fmacs	s10, s3, s16
  42c854:	ee655aa0 	fmuls	s11, s11, s1
  42c858:	ee322a47 	fsubs	s4, s4, s14
  42c85c:	ee025a25 	fmacs	s10, s4, s11
  42c860:	eeb55ac0 	fcmpezs	s10
  42c864:	eef1fa10 	fmstat
  42c868:	4affffbb 	bmi	42c75c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x670>
  42c86c:	eeb45ae7 	fcmpes	s10, s15
  42c870:	eef1fa10 	fmstat
  42c874:	de057a25 	fmacsle	s14, s10, s11
  42c878:	de056a08 	fmacsle	s12, s10, s16
  42c87c:	de456a24 	fmacsle	s13, s10, s9
  42c880:	caffffb2 	bgt	42c750 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x664>
  42c884:	eaffffb4 	b	42c75c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x670>
  42c888:	e3510001 	cmp	r1, #1	; 0x1
  42c88c:	e59d2010 	ldr	r2, [sp, #16]
  42c890:	da000180 	ble	42ce98 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xdac>
  42c894:	e1510002 	cmp	r1, r2
  42c898:	aa00017e 	bge	42ce98 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xdac>
  42c89c:	e3a0700c 	mov	r7, #12	; 0xc
  42c8a0:	e1a00005 	mov	r0, r5
  42c8a4:	e28d8030 	add	r8, sp, #48	; 0x30
  42c8a8:	e0223297 	mla	r2, r7, r2, r3
  42c8ac:	e0213197 	mla	r1, r7, r1, r3
  42c8b0:	e242200c 	sub	r2, r2, #12	; 0xc
  42c8b4:	e0811007 	add	r1, r1, r7
  42c8b8:	eb00988c 	bl	452af0 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EESA_>
  42c8bc:	e59d203c 	ldr	r2, [sp, #60]
  42c8c0:	e59d1040 	ldr	r1, [sp, #64]
  42c8c4:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42c8c8:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  42c8cc:	e1a00008 	mov	r0, r8
  42c8d0:	e0621001 	rsb	r1, r2, r1
  42c8d4:	e1a01141 	asr	r1, r1, #2
  42c8d8:	e0030193 	mul	r3, r3, r1
  42c8dc:	e2431001 	sub	r1, r3, #1	; 0x1
  42c8e0:	e0212197 	mla	r1, r7, r1, r2
  42c8e4:	ebff2139 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  42c8e8:	ed5f7afa 	flds	s15, [pc, #-1000]
  42c8ec:	ee070a10 	fmsr	s14, r0
  42c8f0:	eeb47a67 	fcmps	s14, s15
  42c8f4:	eef1fa10 	fmstat
  42c8f8:	5a000003 	bpl	42c90c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x820>
  42c8fc:	e59d1040 	ldr	r1, [sp, #64]
  42c900:	e1a00005 	mov	r0, r5
  42c904:	e241100c 	sub	r1, r1, #12	; 0xc
  42c908:	eb00985a 	bl	452a78 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EE>
  42c90c:	e1a01008 	mov	r1, r8
  42c910:	e1a00005 	mov	r0, r5
  42c914:	ebff27ba 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42c918:	e59d1040 	ldr	r1, [sp, #64]
  42c91c:	e59d203c 	ldr	r2, [sp, #60]
  42c920:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42c924:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  42c928:	e0622001 	rsb	r2, r2, r1
  42c92c:	e1a02142 	asr	r2, r2, #2
  42c930:	e0020293 	mul	r2, r3, r2
  42c934:	e242c001 	sub	ip, r2, #1	; 0x1
  42c938:	e3a01000 	mov	r1, #0	; 0x0
  42c93c:	e1a0e001 	mov	lr, r1
  42c940:	e15c000e 	cmp	ip, lr
  42c944:	da000031 	ble	42ca10 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x924>
  42c948:	e59d003c 	ldr	r0, [sp, #60]
  42c94c:	e28ee001 	add	lr, lr, #1	; 0x1
  42c950:	e0803001 	add	r3, r0, r1
  42c954:	e281100c 	add	r1, r1, #12	; 0xc
  42c958:	ed937a00 	flds	s14, [r3]
  42c95c:	e0807001 	add	r7, r0, r1
  42c960:	edd77a00 	flds	s15, [r7]
  42c964:	eeb47a67 	fcmps	s14, s15
  42c968:	eef1fa10 	fmstat
  42c96c:	1a0000b2 	bne	42cc3c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb50>
  42c970:	ed937a01 	flds	s14, [r3, #4]
  42c974:	edd77a01 	flds	s15, [r7, #4]
  42c978:	eeb47a67 	fcmps	s14, s15
  42c97c:	eef1fa10 	fmstat
  42c980:	1a0000ad 	bne	42cc3c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb50>
  42c984:	edd77a02 	flds	s15, [r7, #8]
  42c988:	ed937a02 	flds	s14, [r3, #8]
  42c98c:	eeb47a67 	fcmps	s14, s15
  42c990:	eef1fa10 	fmstat
  42c994:	1a0000a8 	bne	42cc3c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb50>
  42c998:	e59d7040 	ldr	r7, [sp, #64]
  42c99c:	e283200c 	add	r2, r3, #12	; 0xc
  42c9a0:	e1520007 	cmp	r2, r7
  42c9a4:	0a000013 	beq	42c9f8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x90c>
  42c9a8:	e0622007 	rsb	r2, r2, r7
  42c9ac:	e1a00142 	asr	r0, r2, #2
  42c9b0:	e0802100 	add	r2, r0, r0, lsl #2
  42c9b4:	e0822202 	add	r2, r2, r2, lsl #4
  42c9b8:	e0822402 	add	r2, r2, r2, lsl #8
  42c9bc:	e0822802 	add	r2, r2, r2, lsl #16
  42c9c0:	e0802082 	add	r2, r0, r2, lsl #1
  42c9c4:	e3520000 	cmp	r2, #0	; 0x0
  42c9c8:	d1a02007 	movle	r2, r7
  42c9cc:	da000009 	ble	42c9f8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x90c>
  42c9d0:	e2522001 	subs	r2, r2, #1	; 0x1
  42c9d4:	edd37a03 	flds	s15, [r3, #12]
  42c9d8:	edc37a00 	fsts	s15, [r3]
  42c9dc:	edd37a04 	flds	s15, [r3, #16]
  42c9e0:	edc37a01 	fsts	s15, [r3, #4]
  42c9e4:	edd37a05 	flds	s15, [r3, #20]
  42c9e8:	edc37a02 	fsts	s15, [r3, #8]
  42c9ec:	e283300c 	add	r3, r3, #12	; 0xc
  42c9f0:	1afffff6 	bne	42c9d0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x8e4>
  42c9f4:	e59d2040 	ldr	r2, [sp, #64]
  42c9f8:	e242200c 	sub	r2, r2, #12	; 0xc
  42c9fc:	e58d2040 	str	r2, [sp, #64]
  42ca00:	e1a0200c 	mov	r2, ip
  42ca04:	e24cc001 	sub	ip, ip, #1	; 0x1
  42ca08:	e15c000e 	cmp	ip, lr
  42ca0c:	caffffcd 	bgt	42c948 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x85c>
  42ca10:	e1a02005 	mov	r2, r5
  42ca14:	e1a00006 	mov	r0, r6
  42ca18:	e59d100c 	ldr	r1, [sp, #12]
  42ca1c:	e28d3024 	add	r3, sp, #36	; 0x24
  42ca20:	eddf7af8 	flds	s15, [pc, #992]
  42ca24:	e3a0c000 	mov	ip, #0	; 0x0
  42ca28:	edcd7a0b 	fsts	s15, [sp, #44]
  42ca2c:	e58dc048 	str	ip, [sp, #72]
  42ca30:	edcd7a09 	fsts	s15, [sp, #36]
  42ca34:	e28dc048 	add	ip, sp, #72	; 0x48
  42ca38:	edcd7a0a 	fsts	s15, [sp, #40]
  42ca3c:	e58dc000 	str	ip, [sp]
  42ca40:	eb000f44 	bl	430758 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj>
  42ca44:	e59d2048 	ldr	r2, [sp, #72]
  42ca48:	e3520000 	cmp	r2, #0	; 0x0
  42ca4c:	1a0000e6 	bne	42cdec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xd00>
  42ca50:	e59d303c 	ldr	r3, [sp, #60]
  42ca54:	eddd7a09 	flds	s15, [sp, #36]
  42ca58:	e59d2040 	ldr	r2, [sp, #64]
  42ca5c:	edc37a00 	fsts	s15, [r3]
  42ca60:	eddd7a0a 	flds	s15, [sp, #40]
  42ca64:	edc37a01 	fsts	s15, [r3, #4]
  42ca68:	e0632002 	rsb	r2, r3, r2
  42ca6c:	eddd7a0b 	flds	s15, [sp, #44]
  42ca70:	edc37a02 	fsts	s15, [r3, #8]
  42ca74:	e3a0c000 	mov	ip, #0	; 0x0
  42ca78:	e1a02142 	asr	r2, r2, #2
  42ca7c:	e59d303c 	ldr	r3, [sp, #60]
  42ca80:	e1a0600c 	mov	r6, ip
  42ca84:	e1a0100c 	mov	r1, ip
  42ca88:	e0820102 	add	r0, r2, r2, lsl #2
  42ca8c:	e1a0b00c 	mov	fp, ip
  42ca90:	eddf0add 	flds	s1, [pc, #884]
  42ca94:	e58d4014 	str	r4, [sp, #20]
  42ca98:	e0800200 	add	r0, r0, r0, lsl #4
  42ca9c:	e0800400 	add	r0, r0, r0, lsl #8
  42caa0:	e0800800 	add	r0, r0, r0, lsl #16
  42caa4:	e0822080 	add	r2, r2, r0, lsl #1
  42caa8:	e2420002 	sub	r0, r2, #2	; 0x2
  42caac:	e2422001 	sub	r2, r2, #1	; 0x1
  42cab0:	e58d2010 	str	r2, [sp, #16]
  42cab4:	e0802080 	add	r2, r0, r0, lsl #1
  42cab8:	e58d0018 	str	r0, [sp, #24]
  42cabc:	e1a02102 	lsl	r2, r2, #2
  42cac0:	e58d201c 	str	r2, [sp, #28]
  42cac4:	e59da010 	ldr	sl, [sp, #16]
  42cac8:	e156000a 	cmp	r6, sl
  42cacc:	aafffe3b 	bge	42c3c0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x2d4>
  42cad0:	e3510000 	cmp	r1, #0	; 0x0
  42cad4:	1afffe39 	bne	42c3c0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x2d4>
  42cad8:	e59dc018 	ldr	ip, [sp, #24]
  42cadc:	e28b000c 	add	r0, fp, #12	; 0xc
  42cae0:	e083800b 	add	r8, r3, fp
  42cae4:	e58d000c 	str	r0, [sp, #12]
  42cae8:	e35c0000 	cmp	ip, #0	; 0x0
  42caec:	e0839000 	add	r9, r3, r0
  42caf0:	e286c001 	add	ip, r6, #1	; 0x1
  42caf4:	da000048 	ble	42cc1c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb30>
  42caf8:	e59d2018 	ldr	r2, [sp, #24]
  42cafc:	e15c0002 	cmp	ip, r2
  42cb00:	aa000045 	bge	42cc1c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb30>
  42cb04:	eeb71a00 	fconsts	s2, #112
  42cb08:	e59d001c 	ldr	r0, [sp, #28]
  42cb0c:	e0831000 	add	r1, r3, r0
  42cb10:	ed985a01 	flds	s10, [r8, #4]
  42cb14:	ed916a01 	flds	s12, [r1, #4]
  42cb18:	ee754a46 	fsubs	s9, s10, s12
  42cb1c:	edd17a00 	flds	s15, [r1]
  42cb20:	edd85a00 	flds	s11, [r8]
  42cb24:	edd81a02 	flds	s3, [r8, #8]
  42cb28:	ed912a02 	flds	s4, [r1, #8]
  42cb2c:	e280400c 	add	r4, r0, #12	; 0xc
  42cb30:	edd92a00 	flds	s5, [r9]
  42cb34:	e0835004 	add	r5, r3, r4
  42cb38:	ed993a01 	flds	s6, [r9, #4]
  42cb3c:	edd53a01 	flds	s7, [r5, #4]
  42cb40:	edd56a00 	flds	s13, [r5]
  42cb44:	ee247aa4 	fmuls	s14, s9, s9
  42cb48:	ee354ae7 	fsubs	s8, s11, s15
  42cb4c:	ee047a04 	fmacs	s14, s8, s8
  42cb50:	ee312ac2 	fsubs	s4, s3, s4
  42cb54:	ee027a02 	fmacs	s14, s4, s4
  42cb58:	eeb47ae0 	fcmpes	s14, s1
  42cb5c:	eef1fa10 	fmstat
  42cb60:	5a000080 	bpl	42cd68 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xc7c>
  42cb64:	e1560002 	cmp	r6, r2
  42cb68:	aa000099 	bge	42cdd4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xce8>
  42cb6c:	e59d4040 	ldr	r4, [sp, #64]
  42cb70:	e083500b 	add	r5, r3, fp
  42cb74:	e285a00c 	add	sl, r5, #12	; 0xc
  42cb78:	e1510004 	cmp	r1, r4
  42cb7c:	03a07000 	moveq	r7, #0	; 0x0
  42cb80:	0a00001d 	beq	42cbfc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb10>
  42cb84:	e0614004 	rsb	r4, r1, r4
  42cb88:	e1a04144 	asr	r4, r4, #2
  42cb8c:	e0847104 	add	r7, r4, r4, lsl #2
  42cb90:	e0877207 	add	r7, r7, r7, lsl #4
  42cb94:	e0877407 	add	r7, r7, r7, lsl #8
  42cb98:	e0877807 	add	r7, r7, r7, lsl #16
  42cb9c:	e0847087 	add	r7, r4, r7, lsl #1
  42cba0:	e3570000 	cmp	r7, #0	; 0x0
  42cba4:	da000014 	ble	42cbfc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb10>
  42cba8:	e1a03001 	mov	r3, r1
  42cbac:	ea000001 	b	42cbb8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xacc>
  42cbb0:	e283300c 	add	r3, r3, #12	; 0xc
  42cbb4:	edd37a00 	flds	s15, [r3]
  42cbb8:	e2577001 	subs	r7, r7, #1	; 0x1
  42cbbc:	edc57a03 	fsts	s15, [r5, #12]
  42cbc0:	edd37a01 	flds	s15, [r3, #4]
  42cbc4:	edc57a04 	fsts	s15, [r5, #16]
  42cbc8:	edd37a02 	flds	s15, [r3, #8]
  42cbcc:	edc57a05 	fsts	s15, [r5, #20]
  42cbd0:	e285500c 	add	r5, r5, #12	; 0xc
  42cbd4:	1afffff5 	bne	42cbb0 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xac4>
  42cbd8:	e59d7040 	ldr	r7, [sp, #64]
  42cbdc:	e59d303c 	ldr	r3, [sp, #60]
  42cbe0:	e0611007 	rsb	r1, r1, r7
  42cbe4:	e1a01141 	asr	r1, r1, #2
  42cbe8:	e0817101 	add	r7, r1, r1, lsl #2
  42cbec:	e0877207 	add	r7, r7, r7, lsl #4
  42cbf0:	e0877407 	add	r7, r7, r7, lsl #8
  42cbf4:	e0877807 	add	r7, r7, r7, lsl #16
  42cbf8:	e0817087 	add	r7, r1, r7, lsl #1
  42cbfc:	e0877087 	add	r7, r7, r7, lsl #1
  42cc00:	e3a01001 	mov	r1, #1	; 0x1
  42cc04:	e08a7107 	add	r7, sl, r7, lsl #2
  42cc08:	e58d7040 	str	r7, [sp, #64]
  42cc0c:	e2522001 	subs	r2, r2, #1	; 0x1
  42cc10:	0a000001 	beq	42cc1c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb30>
  42cc14:	e15c0002 	cmp	ip, r2
  42cc18:	ba00006f 	blt	42cddc <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xcf0>
  42cc1c:	e59db00c 	ldr	fp, [sp, #12]
  42cc20:	e1a0600c 	mov	r6, ip
  42cc24:	eaffffa6 	b	42cac4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x9d8>
  42cc28:	e35b0002 	cmp	fp, #2	; 0x2
  42cc2c:	dafffe15 	ble	42c488 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x39c>
  42cc30:	e3580000 	cmp	r8, #0	; 0x0
  42cc34:	0afffe13 	beq	42c488 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x39c>
  42cc38:	eafffe0a 	b	42c468 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x37c>
  42cc3c:	e1a0c002 	mov	ip, r2
  42cc40:	eaffff6e 	b	42ca00 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x914>
  42cc44:	e289c018 	add	ip, r9, #24	; 0x18
  42cc48:	e289200c 	add	r2, r9, #12	; 0xc
  42cc4c:	e083000c 	add	r0, r3, ip
  42cc50:	e0831002 	add	r1, r3, r2
  42cc54:	edd08a01 	flds	s17, [r0, #4]
  42cc58:	ed916a01 	flds	s12, [r1, #4]
  42cc5c:	ee788ac6 	fsubs	s17, s17, s12
  42cc60:	ed909a00 	flds	s18, [r0]
  42cc64:	edd16a00 	flds	s13, [r1]
  42cc68:	ed908a02 	flds	s16, [r0, #8]
  42cc6c:	ed917a02 	flds	s14, [r1, #8]
  42cc70:	e2877001 	add	r7, r7, #1	; 0x1
  42cc74:	ee687aa8 	fmuls	s15, s17, s17
  42cc78:	ee399a66 	fsubs	s18, s18, s13
  42cc7c:	ee497a09 	fmacs	s15, s18, s18
  42cc80:	ee388a47 	fsubs	s16, s16, s14
  42cc84:	ee487a08 	fmacs	s15, s16, s16
  42cc88:	eef57a40 	fcmpzs	s15
  42cc8c:	eef1fa10 	fmstat
  42cc90:	1a00006d 	bne	42ce4c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xd60>
  42cc94:	e0831009 	add	r1, r3, r9
  42cc98:	ed91aa01 	flds	s20, [r1, #4]
  42cc9c:	ee3aaa46 	fsubs	s20, s20, s12
  42cca0:	edd1aa00 	flds	s21, [r1]
  42cca4:	ed91ba02 	flds	s22, [r1, #8]
  42cca8:	ee6a7a0a 	fmuls	s15, s20, s20
  42ccac:	ee7aaae6 	fsubs	s21, s21, s13
  42ccb0:	ee4a7aaa 	fmacs	s15, s21, s21
  42ccb4:	ee3bba47 	fsubs	s22, s22, s14
  42ccb8:	ee4b7a0b 	fmacs	s15, s22, s22
  42ccbc:	eef57a40 	fcmpzs	s15
  42ccc0:	eef1fa10 	fmstat
  42ccc4:	1a000051 	bne	42ce10 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xd24>
  42ccc8:	ee6a7a28 	fmuls	s15, s20, s17
  42cccc:	ee4a7a89 	fmacs	s15, s21, s18
  42ccd0:	ee4b7a08 	fmacs	s15, s22, s16
  42ccd4:	eef47ae9 	fcmpes	s15, s19
  42ccd8:	eef1fa10 	fmstat
  42ccdc:	d1a0a00b 	movle	sl, fp
  42cce0:	da00001c 	ble	42cd58 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xc6c>
  42cce4:	e083e002 	add	lr, r3, r2
  42cce8:	e59d0040 	ldr	r0, [sp, #64]
  42ccec:	e28e100c 	add	r1, lr, #12	; 0xc
  42ccf0:	e1510000 	cmp	r1, r0
  42ccf4:	0a000014 	beq	42cd4c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xc60>
  42ccf8:	e0611000 	rsb	r1, r1, r0
  42ccfc:	e1a0c141 	asr	ip, r1, #2
  42cd00:	e08c110c 	add	r1, ip, ip, lsl #2
  42cd04:	e0811201 	add	r1, r1, r1, lsl #4
  42cd08:	e0811401 	add	r1, r1, r1, lsl #8
  42cd0c:	e0811801 	add	r1, r1, r1, lsl #16
  42cd10:	e08c1081 	add	r1, ip, r1, lsl #1
  42cd14:	e3510000 	cmp	r1, #0	; 0x0
  42cd18:	da00000b 	ble	42cd4c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xc60>
  42cd1c:	e1a0300e 	mov	r3, lr
  42cd20:	e2511001 	subs	r1, r1, #1	; 0x1
  42cd24:	edd37a03 	flds	s15, [r3, #12]
  42cd28:	edc37a00 	fsts	s15, [r3]
  42cd2c:	edd37a04 	flds	s15, [r3, #16]
  42cd30:	edc37a01 	fsts	s15, [r3, #4]
  42cd34:	edd37a05 	flds	s15, [r3, #20]
  42cd38:	edc37a02 	fsts	s15, [r3, #8]
  42cd3c:	e283300c 	add	r3, r3, #12	; 0xc
  42cd40:	1afffff6 	bne	42cd20 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xc34>
  42cd44:	e59d303c 	ldr	r3, [sp, #60]
  42cd48:	e59d0040 	ldr	r0, [sp, #64]
  42cd4c:	e3a08001 	mov	r8, #1	; 0x1
  42cd50:	e240000c 	sub	r0, r0, #12	; 0xc
  42cd54:	e58d0040 	str	r0, [sp, #64]
  42cd58:	e1a0b00a 	mov	fp, sl
  42cd5c:	e1a09002 	mov	r9, r2
  42cd60:	e24a1001 	sub	r1, sl, #1	; 0x1
  42cd64:	eafffdc2 	b	42c474 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x388>
  42cd68:	ee335a45 	fsubs	s10, s6, s10
  42cd6c:	ee766ae7 	fsubs	s13, s13, s15
  42cd70:	ee267a85 	fmuls	s14, s13, s10
  42cd74:	ee336ac6 	fsubs	s12, s7, s12
  42cd78:	ee725ae5 	fsubs	s11, s5, s11
  42cd7c:	ee167a25 	fmscs	s14, s12, s11
  42cd80:	eeb57a40 	fcmpzs	s14
  42cd84:	eef1fa10 	fmstat
  42cd88:	0affff75 	beq	42cb64 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xa78>
  42cd8c:	ee266a04 	fmuls	s12, s12, s8
  42cd90:	ee166aa4 	fmscs	s12, s13, s9
  42cd94:	eec66a07 	fdivs	s13, s12, s14
  42cd98:	eef46ac1 	fcmpes	s13, s2
  42cd9c:	eef1fa10 	fmstat
  42cda0:	8a00000b 	bhi	42cdd4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xce8>
  42cda4:	eef56ac0 	fcmpezs	s13
  42cda8:	eef1fa10 	fmstat
  42cdac:	ba000008 	blt	42cdd4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xce8>
  42cdb0:	ee656a04 	fmuls	s13, s10, s8
  42cdb4:	ee556aa4 	fmscs	s13, s11, s9
  42cdb8:	ee867a87 	fdivs	s14, s13, s14
  42cdbc:	eeb47ac1 	fcmpes	s14, s2
  42cdc0:	eef1fa10 	fmstat
  42cdc4:	8a000002 	bhi	42cdd4 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xce8>
  42cdc8:	eeb57ac0 	fcmpezs	s14
  42cdcc:	eef1fa10 	fmstat
  42cdd0:	aaffff63 	bge	42cb64 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xa78>
  42cdd4:	e3a01000 	mov	r1, #0	; 0x0
  42cdd8:	eaffff8b 	b	42cc0c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb20>
  42cddc:	e3510000 	cmp	r1, #0	; 0x0
  42cde0:	e240000c 	sub	r0, r0, #12	; 0xc
  42cde4:	1affff8c 	bne	42cc1c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xb30>
  42cde8:	eaffff47 	b	42cb0c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xa20>
  42cdec:	e59d103c 	ldr	r1, [sp, #60]
  42cdf0:	e0822082 	add	r2, r2, r2, lsl #1
  42cdf4:	e1a00005 	mov	r0, r5
  42cdf8:	e0812102 	add	r2, r1, r2, lsl #2
  42cdfc:	e242200c 	sub	r2, r2, #12	; 0xc
  42ce00:	eb00973a 	bl	452af0 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EESA_>
  42ce04:	eaffff11 	b	42ca50 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x964>
  42ce08:	00000000 	.word	0x00000000
  42ce0c:	4a095440 	.word	0x4a095440
  42ce10:	eeb17ae7 	fsqrts	s14, s15
  42ce14:	eeb47a47 	fcmps	s14, s14
  42ce18:	eef1fa10 	fmstat
  42ce1c:	0a000005 	beq	42ce38 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xd4c>
  42ce20:	ee170a90 	fmrs	r0, s15
  42ce24:	e58d2008 	str	r2, [sp, #8]
  42ce28:	ebfd0e7e 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  42ce2c:	e59d303c 	ldr	r3, [sp, #60]
  42ce30:	e59d2008 	ldr	r2, [sp, #8]
  42ce34:	ee070a10 	fmsr	s14, r0
  42ce38:	eecb7a87 	fdivs	s15, s23, s14
  42ce3c:	ee2bba27 	fmuls	s22, s22, s15
  42ce40:	ee6aaaa7 	fmuls	s21, s21, s15
  42ce44:	ee2aaa27 	fmuls	s20, s20, s15
  42ce48:	eaffff9e 	b	42ccc8 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xbdc>
  42ce4c:	eeb17ae7 	fsqrts	s14, s15
  42ce50:	eeb47a47 	fcmps	s14, s14
  42ce54:	eef1fa10 	fmstat
  42ce58:	0a000005 	beq	42ce74 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xd88>
  42ce5c:	ee170a90 	fmrs	r0, s15
  42ce60:	e58d2008 	str	r2, [sp, #8]
  42ce64:	ebfd0e6f 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  42ce68:	e59d303c 	ldr	r3, [sp, #60]
  42ce6c:	e59d2008 	ldr	r2, [sp, #8]
  42ce70:	ee070a10 	fmsr	s14, r0
  42ce74:	eecb7a87 	fdivs	s15, s23, s14
  42ce78:	e0830002 	add	r0, r3, r2
  42ce7c:	edd06a00 	flds	s13, [r0]
  42ce80:	ed907a02 	flds	s14, [r0, #8]
  42ce84:	ed906a01 	flds	s12, [r0, #4]
  42ce88:	ee288a27 	fmuls	s16, s16, s15
  42ce8c:	ee299a27 	fmuls	s18, s18, s15
  42ce90:	ee688aa7 	fmuls	s17, s17, s15
  42ce94:	eaffff7e 	b	42cc94 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0xba8>
  42ce98:	e063300b 	rsb	r3, r3, fp
  42ce9c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42cea0:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42cea4:	e1a03143 	asr	r3, r3, #2
  42cea8:	e0020392 	mul	r2, r2, r3
  42ceac:	e242c001 	sub	ip, r2, #1	; 0x1
  42ceb0:	eafffea0 	b	42c938 <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x84c>
  42ceb4:	ee744a24 	fadds	s9, s8, s9
  42ceb8:	e1a01002 	mov	r1, r2
  42cebc:	e1a00005 	mov	r0, r5
  42cec0:	e58d204c 	str	r2, [sp, #76]
  42cec4:	ee755a25 	fadds	s11, s10, s11
  42cec8:	ee766a26 	fadds	s13, s12, s13
  42cecc:	ee649a89 	fmuls	s19, s9, s18
  42ced0:	ee25aa89 	fmuls	s20, s11, s18
  42ced4:	ee268a89 	fmuls	s16, s13, s18
  42ced8:	eb0096e6 	bl	452a78 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EE>
  42cedc:	e59d203c 	ldr	r2, [sp, #60]
  42cee0:	ee19ca90 	fmrs	ip, s19
  42cee4:	e3a00001 	mov	r0, #1	; 0x1
  42cee8:	e0823007 	add	r3, r2, r7
  42ceec:	e782c007 	str	ip, [r2, r7]
  42cef0:	ed83aa01 	fsts	s20, [r3, #4]
  42cef4:	ed838a02 	fsts	s16, [r3, #8]
  42cef8:	e59d303c 	ldr	r3, [sp, #60]
  42cefc:	eafffd52 	b	42c44c <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE+0x360>
