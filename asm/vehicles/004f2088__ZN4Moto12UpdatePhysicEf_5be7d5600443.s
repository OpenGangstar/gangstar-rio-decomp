/* _ZN4Moto12UpdatePhysicEf
 * Moto::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22321
 * Address: 0x004f2088  Size: 0x237c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 22321
 * Status: analysis listing
 */

004f2088 <_ZN4Moto12UpdatePhysicEf>:
  4f2088:	e59f21ac 	ldr	r2, [pc, #428]	; 4f223c <_ZN4Moto12UpdatePhysicEf+0x1b4>
  4f208c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4f2090:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4f2094:	e24ddfa5 	sub	sp, sp, #660	; 0x294
  4f2098:	ee081a90 	fmsr	s17, r1
  4f209c:	e59fa19c 	ldr	sl, [pc, #412]	; 4f2240 <_ZN4Moto12UpdatePhysicEf+0x1b8>
  4f20a0:	e1a04000 	mov	r4, r0
  4f20a4:	e58d2014 	str	r2, [sp, #20]
  4f20a8:	e59d1014 	ldr	r1, [sp, #20]
  4f20ac:	e08fa00a 	add	sl, pc, sl
  4f20b0:	e59027d0 	ldr	r2, [r0, #2000]
  4f20b4:	e79a3001 	ldr	r3, [sl, r1]
  4f20b8:	e3520000 	cmp	r2, #0	; 0x0
  4f20bc:	ee182a90 	fmrs	r2, s17
  4f20c0:	e5933000 	ldr	r3, [r3]
  4f20c4:	e580281c 	str	r2, [r0, #2076]
  4f20c8:	e58d328c 	str	r3, [sp, #652]
  4f20cc:	da000006 	ble	4f20ec <_ZN4Moto12UpdatePhysicEf+0x64>
  4f20d0:	e59037dc 	ldr	r3, [r0, #2012]
  4f20d4:	e5930000 	ldr	r0, [r3]
  4f20d8:	e3500000 	cmp	r0, #0	; 0x0
  4f20dc:	0a000002 	beq	4f20ec <_ZN4Moto12UpdatePhysicEf+0x64>
  4f20e0:	eb01e307 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f20e4:	e3500000 	cmp	r0, #0	; 0x0
  4f20e8:	1a0004a0 	bne	4f3370 <_ZN4Moto12UpdatePhysicEf+0x12e8>
  4f20ec:	e1a00004 	mov	r0, r4
  4f20f0:	e59452f0 	ldr	r5, [r4, #752]
  4f20f4:	ed94bac0 	flds	s22, [r4, #768]
  4f20f8:	ebfffd67 	bl	4f169c <_ZN4Moto19UseTweakerOverridesEv>
  4f20fc:	e3500000 	cmp	r0, #0	; 0x0
  4f2100:	1a00046f 	bne	4f32c4 <_ZN4Moto12UpdatePhysicEf+0x123c>
  4f2104:	ee055a90 	fmsr	s11, r5
  4f2108:	eeb8aa65 	fuitos	s20, s11
  4f210c:	e2841e6d 	add	r1, r4, #1744	; 0x6d0
  4f2110:	ed9f7a48 	flds	s14, [pc, #288]
  4f2114:	e2811004 	add	r1, r1, #4	; 0x4
  4f2118:	edd17a00 	flds	s15, [r1]
  4f211c:	ee487a87 	fmacs	s15, s17, s14
  4f2120:	eef57ac0 	fcmpezs	s15
  4f2124:	ee172a90 	fmrs	r2, s15
  4f2128:	e58426d4 	str	r2, [r4, #1748]
  4f212c:	eef1fa10 	fmstat
  4f2130:	4ddf7a4d 	fldsmi	s15, [pc, #308]
  4f2134:	4e173a90 	fmrsmi	r3, s15
  4f2138:	458436d4 	strmi	r3, [r4, #1748]
  4f213c:	e59432dc 	ldr	r3, [r4, #732]
  4f2140:	e3530000 	cmp	r3, #0	; 0x0
  4f2144:	da00004a 	ble	4f2274 <_ZN4Moto12UpdatePhysicEf+0x1ec>
  4f2148:	e59f70f4 	ldr	r7, [pc, #244]	; 4f2244 <_ZN4Moto12UpdatePhysicEf+0x1bc>
  4f214c:	e3a05000 	mov	r5, #0	; 0x0
  4f2150:	e59f80f0 	ldr	r8, [pc, #240]	; 4f2248 <_ZN4Moto12UpdatePhysicEf+0x1c0>
  4f2154:	e1a06005 	mov	r6, r5
  4f2158:	e59f90ec 	ldr	r9, [pc, #236]	; 4f224c <_ZN4Moto12UpdatePhysicEf+0x1c4>
  4f215c:	e08f7007 	add	r7, pc, r7
  4f2160:	e08f8008 	add	r8, pc, r8
  4f2164:	e08f9009 	add	r9, pc, r9
  4f2168:	ea000028 	b	4f2210 <_ZN4Moto12UpdatePhysicEf+0x188>
  4f216c:	e1a00003 	mov	r0, r3
  4f2170:	e5933000 	ldr	r3, [r3]
  4f2174:	e1a0e00f 	mov	lr, pc
  4f2178:	e593f050 	ldr	pc, [r3, #80]
  4f217c:	e59432e0 	ldr	r3, [r4, #736]
  4f2180:	e2866001 	add	r6, r6, #1	; 0x1
  4f2184:	e0833005 	add	r3, r3, r5
  4f2188:	ed936a07 	flds	s12, [r3, #28]
  4f218c:	edd36a06 	flds	s13, [r3, #24]
  4f2190:	ed937a08 	flds	s14, [r3, #32]
  4f2194:	e2855050 	add	r5, r5, #80	; 0x50
  4f2198:	edd07a04 	flds	s15, [r0, #16]
  4f219c:	ee667a27 	fmuls	s15, s12, s15
  4f21a0:	edd04a00 	flds	s9, [r0]
  4f21a4:	ed905a08 	flds	s10, [r0, #32]
  4f21a8:	edd05a0c 	flds	s11, [r0, #48]
  4f21ac:	ee467aa4 	fmacs	s15, s13, s9
  4f21b0:	ee477a05 	fmacs	s15, s14, s10
  4f21b4:	ee777aa5 	fadds	s15, s15, s11
  4f21b8:	edc37a03 	fsts	s15, [r3, #12]
  4f21bc:	edd07a05 	flds	s15, [r0, #20]
  4f21c0:	ee667a27 	fmuls	s15, s12, s15
  4f21c4:	edd04a01 	flds	s9, [r0, #4]
  4f21c8:	ed905a09 	flds	s10, [r0, #36]
  4f21cc:	edd05a0d 	flds	s11, [r0, #52]
  4f21d0:	ee467aa4 	fmacs	s15, s13, s9
  4f21d4:	ee477a05 	fmacs	s15, s14, s10
  4f21d8:	ee777aa5 	fadds	s15, s15, s11
  4f21dc:	edc37a04 	fsts	s15, [r3, #16]
  4f21e0:	edd07a06 	flds	s15, [r0, #24]
  4f21e4:	ee667a27 	fmuls	s15, s12, s15
  4f21e8:	ed905a02 	flds	s10, [r0, #8]
  4f21ec:	edd05a0a 	flds	s11, [r0, #40]
  4f21f0:	ed906a0e 	flds	s12, [r0, #56]
  4f21f4:	ee467a85 	fmacs	s15, s13, s10
  4f21f8:	ee477a25 	fmacs	s15, s14, s11
  4f21fc:	ee777a86 	fadds	s15, s15, s12
  4f2200:	edc37a05 	fsts	s15, [r3, #20]
  4f2204:	e59432dc 	ldr	r3, [r4, #732]
  4f2208:	e1530006 	cmp	r3, r6
  4f220c:	da000018 	ble	4f2274 <_ZN4Moto12UpdatePhysicEf+0x1ec>
  4f2210:	e5943024 	ldr	r3, [r4, #36]
  4f2214:	e3530000 	cmp	r3, #0	; 0x0
  4f2218:	1affffd3 	bne	4f216c <_ZN4Moto12UpdatePhysicEf+0xe4>
  4f221c:	e1a03009 	mov	r3, r9
  4f2220:	e1a00007 	mov	r0, r7
  4f2224:	e3a010a6 	mov	r1, #166	; 0xa6
  4f2228:	e1a02008 	mov	r2, r8
  4f222c:	ebf9fc53 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f2230:	e5943024 	ldr	r3, [r4, #36]
  4f2234:	eaffffcc 	b	4f216c <_ZN4Moto12UpdatePhysicEf+0xe4>
  4f2238:	c47a0000 	.word	0xc47a0000
  4f223c:	00004038 	.word	0x00004038
  4f2240:	009933f8 	.word	0x009933f8
  4f2244:	00837c38 	.word	0x00837c38
  4f2248:	00852920 	.word	0x00852920
  4f224c:	00837c6c 	.word	0x00837c6c
  4f2250:	00b3c08c 	.word	0x00b3c08c
  4f2254:	00b3c068 	.word	0x00b3c068
  4f2258:	000010b0 	.word	0x000010b0
  4f225c:	00004930 	.word	0x00004930
  4f2260:	00002974 	.word	0x00002974
  4f2264:	42c80000 	.word	0x42c80000
  4f2268:	bdcccccd 	.word	0xbdcccccd
  4f226c:	00000000 	.word	0x00000000
  4f2270:	437a0000 	.word	0x437a0000
  4f2274:	e59437d0 	ldr	r3, [r4, #2000]
  4f2278:	e3530000 	cmp	r3, #0	; 0x0
  4f227c:	da0004bc 	ble	4f3574 <_ZN4Moto12UpdatePhysicEf+0x14ec>
  4f2280:	e59437dc 	ldr	r3, [r4, #2012]
  4f2284:	e5933000 	ldr	r3, [r3]
  4f2288:	e3530000 	cmp	r3, #0	; 0x0
  4f228c:	0a0004b8 	beq	4f3574 <_ZN4Moto12UpdatePhysicEf+0x14ec>
  4f2290:	e1a00004 	mov	r0, r4
  4f2294:	eb04ba8f 	bl	620cd8 <_ZN7Vehicle17_handleDriverLeanEv>
  4f2298:	e59432e0 	ldr	r3, [r4, #736]
  4f229c:	e28d0f42 	add	r0, sp, #264	; 0x108
  4f22a0:	ed1f8a11 	flds	s16, [pc, #-68]
  4f22a4:	e28d5f5d 	add	r5, sp, #372	; 0x174
  4f22a8:	e5931000 	ldr	r1, [r3]
  4f22ac:	e5d36084 	ldrb	r6, [r3, #132]
  4f22b0:	eb06998a 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4f22b4:	e59432e0 	ldr	r3, [r4, #736]
  4f22b8:	e28d00fc 	add	r0, sp, #252	; 0xfc
  4f22bc:	eddd7a42 	flds	s15, [sp, #264]
  4f22c0:	ee879a88 	fdivs	s18, s15, s16
  4f22c4:	e5931000 	ldr	r1, [r3]
  4f22c8:	eb069984 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4f22cc:	eddd7a40 	flds	s15, [sp, #256]
  4f22d0:	e1a01006 	mov	r1, r6
  4f22d4:	e28d2f61 	add	r2, sp, #388	; 0x184
  4f22d8:	e1a00004 	mov	r0, r4
  4f22dc:	eec77a88 	fdivs	s15, s15, s16
  4f22e0:	ed8d9a61 	fsts	s18, [sp, #388]
  4f22e4:	edcd7a62 	fsts	s15, [sp, #392]
  4f22e8:	eb04bbb8 	bl	6211d0 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2>
  4f22ec:	e5946198 	ldr	r6, [r4, #408]
  4f22f0:	e1a00006 	mov	r0, r6
  4f22f4:	ebf9fae6 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f22f8:	ee090a10 	fmsr	s18, r0
  4f22fc:	e1a00006 	mov	r0, r6
  4f2300:	ebf9fbd0 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f2304:	e5943184 	ldr	r3, [r4, #388]
  4f2308:	edd35a07 	flds	s11, [r3, #28]
  4f230c:	edd37a08 	flds	s15, [r3, #32]
  4f2310:	edd36a06 	flds	s13, [r3, #24]
  4f2314:	ed936a05 	flds	s12, [r3, #20]
  4f2318:	e2831014 	add	r1, r3, #20	; 0x14
  4f231c:	e594c2e0 	ldr	ip, [r4, #736]
  4f2320:	e59427d0 	ldr	r2, [r4, #2000]
  4f2324:	e28ce050 	add	lr, ip, #80	; 0x50
  4f2328:	e3520000 	cmp	r2, #0	; 0x0
  4f232c:	ee070a10 	fmsr	s14, r0
  4f2330:	ee677a27 	fmuls	s15, s14, s15
  4f2334:	ee277a25 	fmuls	s14, s14, s11
  4f2338:	ee497a26 	fmacs	s15, s18, s13
  4f233c:	ee097a06 	fmacs	s14, s18, s12
  4f2340:	edcd7a60 	fsts	s15, [sp, #384]
  4f2344:	ed8d7a5f 	fsts	s14, [sp, #380]
  4f2348:	e8910003 	ldm	r1, {r0, r1}
  4f234c:	e8850003 	stm	r5, {r0, r1}
  4f2350:	edde7a03 	flds	s15, [lr, #12]
  4f2354:	ee875a88 	fdivs	s10, s15, s16
  4f2358:	eddc5a04 	flds	s11, [ip, #16]
  4f235c:	edde4a04 	flds	s9, [lr, #16]
  4f2360:	ed9c6a03 	flds	s12, [ip, #12]
  4f2364:	ed937a11 	flds	s14, [r3, #68]
  4f2368:	edd36a12 	flds	s13, [r3, #72]
  4f236c:	edd39a16 	flds	s19, [r3, #88]
  4f2370:	edd37a17 	flds	s15, [r3, #92]
  4f2374:	edd3aa15 	flds	s21, [r3, #84]
  4f2378:	eec55a88 	fdivs	s11, s11, s16
  4f237c:	ee849a88 	fdivs	s18, s9, s16
  4f2380:	ee866a08 	fdivs	s12, s12, s16
  4f2384:	ee358a47 	fsubs	s16, s10, s14
  4f2388:	ee399a66 	fsubs	s18, s18, s13
  4f238c:	ee756ae6 	fsubs	s13, s11, s13
  4f2390:	eef05a69 	fcpys	s11, s19
  4f2394:	ee475a88 	fmacs	s11, s15, s16
  4f2398:	ee366a47 	fsubs	s12, s12, s14
  4f239c:	eeb08a65 	fcpys	s16, s11
  4f23a0:	eeb17a67 	fnegs	s14, s15
  4f23a4:	eef05a6a 	fcpys	s11, s21
  4f23a8:	ee475a09 	fmacs	s11, s14, s18
  4f23ac:	ee46aa87 	fmacs	s21, s13, s14
  4f23b0:	eeb09a65 	fcpys	s18, s11
  4f23b4:	ee479a86 	fmacs	s19, s15, s12
  4f23b8:	da000007 	ble	4f23dc <_ZN4Moto12UpdatePhysicEf+0x354>
  4f23bc:	e59437dc 	ldr	r3, [r4, #2012]
  4f23c0:	e5930000 	ldr	r0, [r3]
  4f23c4:	e3500000 	cmp	r0, #0	; 0x0
  4f23c8:	0a000003 	beq	4f23dc <_ZN4Moto12UpdatePhysicEf+0x354>
  4f23cc:	eb01e24c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f23d0:	e3500000 	cmp	r0, #0	; 0x0
  4f23d4:	159427d0 	ldrne	r2, [r4, #2000]
  4f23d8:	0a0003d2 	beq	4f3328 <_ZN4Moto12UpdatePhysicEf+0x12a0>
  4f23dc:	ed9d5a5e 	flds	s10, [sp, #376]
  4f23e0:	ee287a05 	fmuls	s14, s16, s10
  4f23e4:	eddd5a60 	flds	s11, [sp, #384]
  4f23e8:	eddd6a5d 	flds	s13, [sp, #372]
  4f23ec:	ed9d6a5f 	flds	s12, [sp, #380]
  4f23f0:	ed5f4a64 	flds	s9, [pc, #-400]
  4f23f4:	ee067a89 	fmacs	s14, s13, s18
  4f23f8:	ee697aa5 	fmuls	s15, s19, s11
  4f23fc:	ee467a2a 	fmacs	s15, s12, s21
  4f2400:	ee274a24 	fmuls	s8, s14, s9
  4f2404:	ee277aa4 	fmuls	s14, s15, s9
  4f2408:	ee644a0a 	fmuls	s9, s8, s20
  4f240c:	eef17a0c 	fconsts	s15, #28
  4f2410:	ee277a0a 	fmuls	s14, s14, s20
  4f2414:	ee647aa7 	fmuls	s15, s9, s15
  4f2418:	ee255a27 	fmuls	s10, s10, s15
  4f241c:	e3520000 	cmp	r2, #0	; 0x0
  4f2420:	ee655a87 	fmuls	s11, s11, s14
  4f2424:	ed8d5a5e 	fsts	s10, [sp, #376]
  4f2428:	ee277a06 	fmuls	s14, s14, s12
  4f242c:	edcd5a60 	fsts	s11, [sp, #384]
  4f2430:	ee677aa6 	fmuls	s15, s15, s13
  4f2434:	ed8d7a5f 	fsts	s14, [sp, #380]
  4f2438:	edcd7a5d 	fsts	s15, [sp, #372]
  4f243c:	da0000fc 	ble	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f2440:	e59437dc 	ldr	r3, [r4, #2012]
  4f2444:	e5930000 	ldr	r0, [r3]
  4f2448:	e3500000 	cmp	r0, #0	; 0x0
  4f244c:	0a0000f8 	beq	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f2450:	eb01e22b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f2454:	e3500000 	cmp	r0, #0	; 0x0
  4f2458:	0a0000f5 	beq	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f245c:	e5943518 	ldr	r3, [r4, #1304]
  4f2460:	ed948ac4 	flds	s16, [r4, #784]
  4f2464:	e3130002 	tst	r3, #2	; 0x2
  4f2468:	1a000520 	bne	4f38f0 <_ZN4Moto12UpdatePhysicEf+0x1868>
  4f246c:	e51f3224 	ldr	r3, [pc, #-548]	; 4f2250 <_ZN4Moto12UpdatePhysicEf+0x1c8>
  4f2470:	e08f3003 	add	r3, pc, r3
  4f2474:	edd37a00 	flds	s15, [r3]
  4f2478:	eef57ac0 	fcmpezs	s15
  4f247c:	ed5f6a86 	flds	s13, [pc, #-536]
  4f2480:	eef1fa10 	fmstat
  4f2484:	deb07a66 	fcpysle	s14, s13
  4f2488:	da000007 	ble	4f24ac <_ZN4Moto12UpdatePhysicEf+0x424>
  4f248c:	ee877a88 	fdivs	s14, s15, s16
  4f2490:	e51f3244 	ldr	r3, [pc, #-580]	; 4f2254 <_ZN4Moto12UpdatePhysicEf+0x1cc>
  4f2494:	e08f3003 	add	r3, pc, r3
  4f2498:	ee777ae8 	fsubs	s15, s15, s17
  4f249c:	eef57a40 	fcmpzs	s15
  4f24a0:	eef1fa10 	fmstat
  4f24a4:	4ef07a66 	fcpysmi	s15, s13
  4f24a8:	edc37a00 	fsts	s15, [r3]
  4f24ac:	eef77a00 	fconsts	s15, #112
  4f24b0:	e51f9260 	ldr	r9, [pc, #-608]	; 4f2258 <_ZN4Moto12UpdatePhysicEf+0x1d0>
  4f24b4:	ed946ac2 	flds	s12, [r4, #776]
  4f24b8:	edd46ac3 	flds	s13, [r4, #780]
  4f24bc:	e79a3009 	ldr	r3, [sl, r9]
  4f24c0:	e5d33000 	ldrb	r3, [r3]
  4f24c4:	e3530000 	cmp	r3, #0	; 0x0
  4f24c8:	ee777ac7 	fsubs	s15, s15, s14
  4f24cc:	0e278a86 	fmulseq	s16, s15, s12
  4f24d0:	0e068a87 	fmacseq	s16, s13, s14
  4f24d4:	0a000007 	beq	4f24f8 <_ZN4Moto12UpdatePhysicEf+0x470>
  4f24d8:	e51f3284 	ldr	r3, [pc, #-644]	; 4f225c <_ZN4Moto12UpdatePhysicEf+0x1d4>
  4f24dc:	e79a3003 	ldr	r3, [sl, r3]
  4f24e0:	edd36a00 	flds	s13, [r3]
  4f24e4:	ee278aa6 	fmuls	s16, s15, s13
  4f24e8:	e51f3290 	ldr	r3, [pc, #-656]	; 4f2260 <_ZN4Moto12UpdatePhysicEf+0x1d8>
  4f24ec:	e79a3003 	ldr	r3, [sl, r3]
  4f24f0:	edd37a00 	flds	s15, [r3]
  4f24f4:	ee078a27 	fmacs	s16, s14, s15
  4f24f8:	e5943000 	ldr	r3, [r4]
  4f24fc:	e1a00004 	mov	r0, r4
  4f2500:	e1a0e00f 	mov	lr, pc
  4f2504:	e593f1d4 	ldr	pc, [r3, #468]
  4f2508:	e5943000 	ldr	r3, [r4]
  4f250c:	ee090a90 	fmsr	s19, r0
  4f2510:	e1a00004 	mov	r0, r4
  4f2514:	e1a0e00f 	mov	lr, pc
  4f2518:	e593f1d4 	ldr	pc, [r3, #468]
  4f251c:	e5943000 	ldr	r3, [r4]
  4f2520:	ee0a0a90 	fmsr	s21, r0
  4f2524:	e1a00004 	mov	r0, r4
  4f2528:	e1a0e00f 	mov	lr, pc
  4f252c:	e593f1d4 	ldr	pc, [r3, #468]
  4f2530:	ed5f7ab2 	flds	s15, [pc, #-712]
  4f2534:	ee876a8a 	fdivs	s12, s15, s20
  4f2538:	eddd6a5e 	flds	s13, [sp, #376]
  4f253c:	ed9d7a5d 	flds	s14, [sp, #372]
  4f2540:	ed949a40 	flds	s18, [r4, #256]
  4f2544:	ee040a90 	fmsr	s9, r0
  4f2548:	ee667aa6 	fmuls	s15, s13, s13
  4f254c:	ee477a07 	fmacs	s15, s14, s14
  4f2550:	ee667a27 	fmuls	s15, s12, s15
  4f2554:	eeb59ac0 	fcmpezs	s18
  4f2558:	ee265a27 	fmuls	s10, s12, s15
  4f255c:	eef1fa10 	fmstat
  4f2560:	da000441 	ble	4f366c <_ZN4Moto12UpdatePhysicEf+0x15e4>
  4f2564:	eeb71aca 	fcvtds	d1, s20
  4f2568:	ed9f2b44 	vldr	d2, [pc, #272]	; 4f2680 <_ZN4Moto12UpdatePhysicEf+0x5f8>
  4f256c:	ee211b02 	fmuld	d1, d1, d2
  4f2570:	ed9f2b44 	vldr	d2, [pc, #272]	; 4f2688 <_ZN4Moto12UpdatePhysicEf+0x600>
  4f2574:	ee812b02 	fdivd	d2, d1, d2
  4f2578:	eef67a00 	fconsts	s15, #96
  4f257c:	eeb06a49 	fcpys	s12, s18
  4f2580:	ee086aa7 	fmacs	s12, s17, s15
  4f2584:	eef07a46 	fcpys	s15, s12
  4f2588:	eeb76a00 	fconsts	s12, #112
  4f258c:	edc47a40 	fsts	s15, [r4, #256]
  4f2590:	eef75a00 	fconsts	s11, #112
  4f2594:	eeb74bc2 	fcvtsd	s8, d2
  4f2598:	eef47ac6 	fcmpes	s15, s12
  4f259c:	eef1fa10 	fmstat
  4f25a0:	cef07a46 	fcpysgt	s15, s12
  4f25a4:	cd846a40 	fstsgt	s12, [r4, #256]
  4f25a8:	edd43a40 	flds	s7, [r4, #256]
  4f25ac:	ee283a04 	fmuls	s6, s16, s8
  4f25b0:	ee356ae3 	fsubs	s12, s11, s7
  4f25b4:	ee755ae7 	fsubs	s11, s11, s15
  4f25b8:	ee036a23 	fmacs	s12, s6, s7
  4f25bc:	ee445a27 	fmacs	s11, s8, s15
  4f25c0:	eddf7a32 	flds	s15, [pc, #200]
  4f25c4:	ee644aa7 	fmuls	s9, s9, s15
  4f25c8:	eddd7a60 	flds	s15, [sp, #384]
  4f25cc:	ee274aa5 	fmuls	s8, s15, s11
  4f25d0:	ee667a86 	fmuls	s15, s13, s12
  4f25d4:	eddd6a5f 	flds	s13, [sp, #380]
  4f25d8:	ed8d4a60 	fsts	s8, [sp, #384]
  4f25dc:	ee666aa5 	fmuls	s13, s13, s11
  4f25e0:	edcd7a5e 	fsts	s15, [sp, #376]
  4f25e4:	ee677a06 	fmuls	s15, s14, s12
  4f25e8:	edcd6a5f 	fsts	s13, [sp, #380]
  4f25ec:	eeb45ae4 	fcmpes	s10, s9
  4f25f0:	edcd7a5d 	fsts	s15, [sp, #372]
  4f25f4:	eef1fa10 	fmstat
  4f25f8:	4a0004ab 	bmi	4f38ac <_ZN4Moto12UpdatePhysicEf+0x1824>
  4f25fc:	edd47abf 	flds	s15, [r4, #764]
  4f2600:	ed947a26 	flds	s14, [r4, #152]
  4f2604:	eeb47ae7 	fcmpes	s14, s15
  4f2608:	e1a00004 	mov	r0, r4
  4f260c:	eef1fa10 	fmstat
  4f2610:	4ddf7a24 	fldsmi	s15, [pc, #144]
  4f2614:	4dc47a40 	fstsmi	s15, [r4, #256]
  4f2618:	eb04dad4 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4f261c:	e3500000 	cmp	r0, #0	; 0x0
  4f2620:	0a000023 	beq	4f26b4 <_ZN4Moto12UpdatePhysicEf+0x62c>
  4f2624:	eddf7a1f 	flds	s15, [pc, #124]
  4f2628:	edc47a40 	fsts	s15, [r4, #256]
  4f262c:	eddf7a1a 	flds	s15, [pc, #104]
  4f2630:	eeb49ae7 	fcmpes	s18, s15
  4f2634:	eef1fa10 	fmstat
  4f2638:	ca000490 	bgt	4f3880 <_ZN4Moto12UpdatePhysicEf+0x17f8>
  4f263c:	e59f3050 	ldr	r3, [pc, #80]	; 4f2694 <_ZN4Moto12UpdatePhysicEf+0x60c>
  4f2640:	e08f3003 	add	r3, pc, r3
  4f2644:	edd37a00 	flds	s15, [r3]
  4f2648:	eef57ac0 	fcmpezs	s15
  4f264c:	eef1fa10 	fmstat
  4f2650:	da00001c 	ble	4f26c8 <_ZN4Moto12UpdatePhysicEf+0x640>
  4f2654:	ee777ae8 	fsubs	s15, s15, s17
  4f2658:	eef57ac0 	fcmpezs	s15
  4f265c:	edc37a00 	fsts	s15, [r3]
  4f2660:	eef1fa10 	fmstat
  4f2664:	5a000017 	bpl	4f26c8 <_ZN4Moto12UpdatePhysicEf+0x640>
  4f2668:	e59f3028 	ldr	r3, [pc, #40]	; 4f2698 <_ZN4Moto12UpdatePhysicEf+0x610>
  4f266c:	e79a3003 	ldr	r3, [sl, r3]
  4f2670:	e5930000 	ldr	r0, [r3]
  4f2674:	ebff0c3d 	bl	4b5770 <_ZN6Player13driftFinishedEv>
  4f2678:	ea000012 	b	4f26c8 <_ZN4Moto12UpdatePhysicEf+0x640>
  4f267c:	e320f000 	nop	{0}
  4f2680:	00000000 	.word	0x00000000
  4f2684:	3fceb852 	.word	0x3fceb852
  4f2688:	00000000 	.word	0x00000000
  4f268c:	406f4000 	.word	0x406f4000
  4f2690:	469c4000 	.word	0x469c4000
  4f2694:	00b3bec0 	.word	0x00b3bec0
  4f2698:	00003748 	.word	0x00003748
  4f269c:	3f19999a 	.word	0x3f19999a
  4f26a0:	411ccccd 	.word	0x411ccccd
  4f26a4:	3a83126f 	.word	0x3a83126f
  4f26a8:	00000000 	.word	0x00000000
  4f26ac:	3f441893 	.word	0x3f441893
  4f26b0:	3ed91686 	.word	0x3ed91686
  4f26b4:	ed947a40 	flds	s14, [r4, #256]
  4f26b8:	ed5f7a09 	flds	s15, [pc, #-36]
  4f26bc:	eeb47ae7 	fcmpes	s14, s15
  4f26c0:	eef1fa10 	fmstat
  4f26c4:	9affffd8 	bls	4f262c <_ZN4Moto12UpdatePhysicEf+0x5a4>
  4f26c8:	e59432e0 	ldr	r3, [r4, #736]
  4f26cc:	e5930004 	ldr	r0, [r3, #4]
  4f26d0:	eb0697ed 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4f26d4:	e5906000 	ldr	r6, [r0]
  4f26d8:	e5963008 	ldr	r3, [r6, #8]
  4f26dc:	e3530000 	cmp	r3, #0	; 0x0
  4f26e0:	0a000565 	beq	4f3c7c <_ZN4Moto12UpdatePhysicEf+0x1bf4>
  4f26e4:	e1a00003 	mov	r0, r3
  4f26e8:	e5933000 	ldr	r3, [r3]
  4f26ec:	e1a0e00f 	mov	lr, pc
  4f26f0:	e593f044 	ldr	pc, [r3, #68]
  4f26f4:	e5906000 	ldr	r6, [r0]
  4f26f8:	e3560000 	cmp	r6, #0	; 0x0
  4f26fc:	0a000020 	beq	4f2784 <_ZN4Moto12UpdatePhysicEf+0x6fc>
  4f2700:	e5d43350 	ldrb	r3, [r4, #848]
  4f2704:	e3530000 	cmp	r3, #0	; 0x0
  4f2708:	1a00001d 	bne	4f2784 <_ZN4Moto12UpdatePhysicEf+0x6fc>
  4f270c:	e59432e0 	ldr	r3, [r4, #736]
  4f2710:	e5d32008 	ldrb	r2, [r3, #8]
  4f2714:	e3520000 	cmp	r2, #0	; 0x0
  4f2718:	1a000002 	bne	4f2728 <_ZN4Moto12UpdatePhysicEf+0x6a0>
  4f271c:	e5d32034 	ldrb	r2, [r3, #52]
  4f2720:	e3520000 	cmp	r2, #0	; 0x0
  4f2724:	1a00052e 	bne	4f3be4 <_ZN4Moto12UpdatePhysicEf+0x1b5c>
  4f2728:	edd47a40 	flds	s15, [r4, #256]
  4f272c:	eef57a40 	fcmpzs	s15
  4f2730:	eef1fa10 	fmstat
  4f2734:	1a0004c3 	bne	4f3a48 <_ZN4Moto12UpdatePhysicEf+0x19c0>
  4f2738:	e5942518 	ldr	r2, [r4, #1304]
  4f273c:	e3120002 	tst	r2, #2	; 0x2
  4f2740:	0a000002 	beq	4f2750 <_ZN4Moto12UpdatePhysicEf+0x6c8>
  4f2744:	e59422c4 	ldr	r2, [r4, #708]
  4f2748:	e3520001 	cmp	r2, #1	; 0x1
  4f274c:	0a0004bd 	beq	4f3a48 <_ZN4Moto12UpdatePhysicEf+0x19c0>
  4f2750:	e1a00006 	mov	r0, r6
  4f2754:	e5961010 	ldr	r1, [r6, #16]
  4f2758:	e5963000 	ldr	r3, [r6]
  4f275c:	e1a0e00f 	mov	lr, pc
  4f2760:	e593f010 	ldr	pc, [r3, #16]
  4f2764:	e5963000 	ldr	r3, [r6]
  4f2768:	e1a00006 	mov	r0, r6
  4f276c:	e3a01000 	mov	r1, #0	; 0x0
  4f2770:	e1a0e00f 	mov	lr, pc
  4f2774:	e593f04c 	ldr	pc, [r3, #76]
  4f2778:	e59432e0 	ldr	r3, [r4, #736]
  4f277c:	e3a02000 	mov	r2, #0	; 0x0
  4f2780:	e5c32008 	strb	r2, [r3, #8]
  4f2784:	e59432e0 	ldr	r3, [r4, #736]
  4f2788:	e5930054 	ldr	r0, [r3, #84]
  4f278c:	eb0697be 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4f2790:	e5906000 	ldr	r6, [r0]
  4f2794:	e5963008 	ldr	r3, [r6, #8]
  4f2798:	e3530000 	cmp	r3, #0	; 0x0
  4f279c:	0a000540 	beq	4f3ca4 <_ZN4Moto12UpdatePhysicEf+0x1c1c>
  4f27a0:	e1a00003 	mov	r0, r3
  4f27a4:	e5933000 	ldr	r3, [r3]
  4f27a8:	e1a0e00f 	mov	lr, pc
  4f27ac:	e593f044 	ldr	pc, [r3, #68]
  4f27b0:	e5906000 	ldr	r6, [r0]
  4f27b4:	e3560000 	cmp	r6, #0	; 0x0
  4f27b8:	0a00001d 	beq	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f27bc:	e59432e0 	ldr	r3, [r4, #736]
  4f27c0:	e2833050 	add	r3, r3, #80	; 0x50
  4f27c4:	e5d32008 	ldrb	r2, [r3, #8]
  4f27c8:	e3520000 	cmp	r2, #0	; 0x0
  4f27cc:	0a0003e4 	beq	4f3764 <_ZN4Moto12UpdatePhysicEf+0x16dc>
  4f27d0:	edd47a40 	flds	s15, [r4, #256]
  4f27d4:	eef57a40 	fcmpzs	s15
  4f27d8:	eef1fa10 	fmstat
  4f27dc:	0a000403 	beq	4f37f0 <_ZN4Moto12UpdatePhysicEf+0x1768>
  4f27e0:	ed947a26 	flds	s14, [r4, #152]
  4f27e4:	edd47ac7 	flds	s15, [r4, #796]
  4f27e8:	eeb47ae7 	fcmpes	s14, s15
  4f27ec:	eef1fa10 	fmstat
  4f27f0:	5a00000f 	bpl	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f27f4:	e5d43350 	ldrb	r3, [r4, #848]
  4f27f8:	e3530000 	cmp	r3, #0	; 0x0
  4f27fc:	1a00000c 	bne	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f2800:	e1a00006 	mov	r0, r6
  4f2804:	e5961010 	ldr	r1, [r6, #16]
  4f2808:	e5963000 	ldr	r3, [r6]
  4f280c:	e1a0e00f 	mov	lr, pc
  4f2810:	e593f010 	ldr	pc, [r3, #16]
  4f2814:	e5963000 	ldr	r3, [r6]
  4f2818:	e1a00006 	mov	r0, r6
  4f281c:	e3a01000 	mov	r1, #0	; 0x0
  4f2820:	e1a0e00f 	mov	lr, pc
  4f2824:	e593f04c 	ldr	pc, [r3, #76]
  4f2828:	e59432e0 	ldr	r3, [r4, #736]
  4f282c:	e3a02000 	mov	r2, #0	; 0x0
  4f2830:	e5c32058 	strb	r2, [r3, #88]
  4f2834:	e5d4354e 	ldrb	r3, [r4, #1358]
  4f2838:	e3530000 	cmp	r3, #0	; 0x0
  4f283c:	0a000004 	beq	4f2854 <_ZN4Moto12UpdatePhysicEf+0x7cc>
  4f2840:	eef67a00 	fconsts	s15, #96
  4f2844:	ed947a26 	flds	s14, [r4, #152]
  4f2848:	eeb47ae7 	fcmpes	s14, s15
  4f284c:	eef1fa10 	fmstat
  4f2850:	ca0002ea 	bgt	4f3400 <_ZN4Moto12UpdatePhysicEf+0x1378>
  4f2854:	ed1f9a6d 	flds	s18, [pc, #-436]
  4f2858:	eef09a49 	fcpys	s19, s18
  4f285c:	e5943184 	ldr	r3, [r4, #388]
  4f2860:	e594202c 	ldr	r2, [r4, #44]
  4f2864:	edd3aa08 	flds	s21, [r3, #32]
  4f2868:	edd3ba07 	flds	s23, [r3, #28]
  4f286c:	e2841e55 	add	r1, r4, #1360	; 0x550
  4f2870:	ed918a00 	flds	s16, [r1]
  4f2874:	eef67a00 	fconsts	s15, #96
  4f2878:	e5923094 	ldr	r3, [r2, #148]
  4f287c:	e28d00f0 	add	r0, sp, #240	; 0xf0
  4f2880:	e2832f9a 	add	r2, r3, #616	; 0x268
  4f2884:	e2831c05 	add	r1, r3, #1280	; 0x500
  4f2888:	ed916a00 	flds	s12, [r1]
  4f288c:	e2831e4f 	add	r1, r3, #1264	; 0x4f0
  4f2890:	e2833e4f 	add	r3, r3, #1264	; 0x4f0
  4f2894:	edd25a0c 	flds	s11, [r2, #48]
  4f2898:	ed925a0b 	flds	s10, [r2, #44]
  4f289c:	edd24a0a 	flds	s9, [r2, #40]
  4f28a0:	e283300c 	add	r3, r3, #12	; 0xc
  4f28a4:	e2811008 	add	r1, r1, #8	; 0x8
  4f28a8:	edd36a00 	flds	s13, [r3]
  4f28ac:	ed917a00 	flds	s14, [r1]
  4f28b0:	ee756a26 	fadds	s13, s10, s13
  4f28b4:	ee356a86 	fadds	s12, s11, s12
  4f28b8:	ee347a87 	fadds	s14, s9, s14
  4f28bc:	ee266a27 	fmuls	s12, s12, s15
  4f28c0:	ee277a27 	fmuls	s14, s14, s15
  4f28c4:	ed8d6a3e 	fsts	s12, [sp, #248]
  4f28c8:	ee667aa7 	fmuls	s15, s13, s15
  4f28cc:	ed8d7a3c 	fsts	s14, [sp, #240]
  4f28d0:	edcd7a3d 	fsts	s15, [sp, #244]
  4f28d4:	ebfc07bf 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f28d8:	ed9d7a3d 	flds	s14, [sp, #244]
  4f28dc:	ed5f5a8f 	flds	s11, [pc, #-572]
  4f28e0:	ed5f7a92 	flds	s15, [pc, #-584]
  4f28e4:	ee2a5a27 	fmuls	s10, s20, s15
  4f28e8:	eddd6a3c 	flds	s13, [sp, #240]
  4f28ec:	ed9d6a3e 	flds	s12, [sp, #248]
  4f28f0:	e5d430fc 	ldrb	r3, [r4, #252]
  4f28f4:	e2133001 	ands	r3, r3, #1	; 0x1
  4f28f8:	ee677a25 	fmuls	s15, s14, s11
  4f28fc:	ee467aa5 	fmacs	s15, s13, s11
  4f2900:	ee457a06 	fmacs	s15, s10, s12
  4f2904:	ee266a27 	fmuls	s12, s12, s15
  4f2908:	ee666aa7 	fmuls	s13, s13, s15
  4f290c:	ed8d6a3e 	fsts	s12, [sp, #248]
  4f2910:	ee677a27 	fmuls	s15, s14, s15
  4f2914:	edcd6a3c 	fsts	s13, [sp, #240]
  4f2918:	edcd7a3d 	fsts	s15, [sp, #244]
  4f291c:	1a000002 	bne	4f292c <_ZN4Moto12UpdatePhysicEf+0x8a4>
  4f2920:	e5942518 	ldr	r2, [r4, #1304]
  4f2924:	e3120020 	tst	r2, #32	; 0x20
  4f2928:	0a0003cd 	beq	4f3864 <_ZN4Moto12UpdatePhysicEf+0x17dc>
  4f292c:	e3530000 	cmp	r3, #0	; 0x0
  4f2930:	0a000049 	beq	4f2a5c <_ZN4Moto12UpdatePhysicEf+0x9d4>
  4f2934:	e594c2dc 	ldr	ip, [r4, #732]
  4f2938:	e35c0000 	cmp	ip, #0	; 0x0
  4f293c:	d3a00000 	movle	r0, #0	; 0x0
  4f2940:	da00000e 	ble	4f2980 <_ZN4Moto12UpdatePhysicEf+0x8f8>
  4f2944:	e3a02000 	mov	r2, #0	; 0x0
  4f2948:	e59432e0 	ldr	r3, [r4, #736]
  4f294c:	e1a00002 	mov	r0, r2
  4f2950:	e5d31034 	ldrb	r1, [r3, #52]
  4f2954:	e3510000 	cmp	r1, #0	; 0x0
  4f2958:	1a000003 	bne	4f296c <_ZN4Moto12UpdatePhysicEf+0x8e4>
  4f295c:	edd37a09 	flds	s15, [r3, #36]
  4f2960:	eef57ac0 	fcmpezs	s15
  4f2964:	eef1fa10 	fmstat
  4f2968:	5a000000 	bpl	4f2970 <_ZN4Moto12UpdatePhysicEf+0x8e8>
  4f296c:	e2800001 	add	r0, r0, #1	; 0x1
  4f2970:	e2822001 	add	r2, r2, #1	; 0x1
  4f2974:	e2833050 	add	r3, r3, #80	; 0x50
  4f2978:	e152000c 	cmp	r2, ip
  4f297c:	1afffff3 	bne	4f2950 <_ZN4Moto12UpdatePhysicEf+0x8c8>
  4f2980:	ee070a90 	fmsr	s15, r0
  4f2984:	eeb87ae7 	fsitos	s14, s15
  4f2988:	eef57a00 	fconsts	s15, #80
  4f298c:	ee677a27 	fmuls	s15, s14, s15
  4f2990:	eeb77a00 	fconsts	s14, #112
  4f2994:	ee686aa7 	fmuls	s13, s17, s15
  4f2998:	eeff7a08 	fconsts	s15, #248
  4f299c:	eef05a47 	fcpys	s11, s14
  4f29a0:	ee465aa7 	fmacs	s11, s13, s15
  4f29a4:	eef45ac7 	fcmpes	s11, s14
  4f29a8:	eef07a65 	fcpys	s15, s11
  4f29ac:	eef1fa10 	fmstat
  4f29b0:	5ef07a47 	fcpyspl	s15, s14
  4f29b4:	5ef09a67 	fcpyspl	s19, s15
  4f29b8:	4a000284 	bmi	4f33d0 <_ZN4Moto12UpdatePhysicEf+0x1348>
  4f29bc:	e5945184 	ldr	r5, [r4, #388]
  4f29c0:	edd56a16 	flds	s13, [r5, #88]
  4f29c4:	ed957a15 	flds	s14, [r5, #84]
  4f29c8:	e5953000 	ldr	r3, [r5]
  4f29cc:	e3530000 	cmp	r3, #0	; 0x0
  4f29d0:	0d956a17 	fldseq	s12, [r5, #92]
  4f29d4:	0a000019 	beq	4f2a40 <_ZN4Moto12UpdatePhysicEf+0x9b8>
  4f29d8:	ee269aa7 	fmuls	s18, s13, s15
  4f29dc:	ee278a27 	fmuls	s16, s14, s15
  4f29e0:	ee697a09 	fmuls	s15, s18, s18
  4f29e4:	ee487a08 	fmacs	s15, s16, s16
  4f29e8:	eef57ac0 	fcmpezs	s15
  4f29ec:	eef1fa10 	fmstat
  4f29f0:	ca000478 	bgt	4f3bd8 <_ZN4Moto12UpdatePhysicEf+0x1b50>
  4f29f4:	ed858a15 	fsts	s16, [r5, #84]
  4f29f8:	ed859a16 	fsts	s18, [r5, #88]
  4f29fc:	e5945184 	ldr	r5, [r4, #388]
  4f2a00:	ed956a17 	flds	s12, [r5, #92]
  4f2a04:	e5953000 	ldr	r3, [r5]
  4f2a08:	e3530000 	cmp	r3, #0	; 0x0
  4f2a0c:	0dd56a16 	fldseq	s13, [r5, #88]
  4f2a10:	0d957a15 	fldseq	s14, [r5, #84]
  4f2a14:	0a000009 	beq	4f2a40 <_ZN4Moto12UpdatePhysicEf+0x9b8>
  4f2a18:	ee298a86 	fmuls	s16, s19, s12
  4f2a1c:	ee687a08 	fmuls	s15, s16, s16
  4f2a20:	eef57ac0 	fcmpezs	s15
  4f2a24:	eef1fa10 	fmstat
  4f2a28:	ca000467 	bgt	4f3bcc <_ZN4Moto12UpdatePhysicEf+0x1b44>
  4f2a2c:	ed858a17 	fsts	s16, [r5, #92]
  4f2a30:	e5945184 	ldr	r5, [r4, #388]
  4f2a34:	ed956a17 	flds	s12, [r5, #92]
  4f2a38:	ed957a15 	flds	s14, [r5, #84]
  4f2a3c:	edd56a16 	flds	s13, [r5, #88]
  4f2a40:	ee667aa6 	fmuls	s15, s13, s13
  4f2a44:	ee477a07 	fmacs	s15, s14, s14
  4f2a48:	ed1f7aeb 	flds	s14, [pc, #-940]
  4f2a4c:	ee777a86 	fadds	s15, s15, s12
  4f2a50:	eef47ac7 	fcmpes	s15, s14
  4f2a54:	eef1fa10 	fmstat
  4f2a58:	4a00037a 	bmi	4f3848 <_ZN4Moto12UpdatePhysicEf+0x17c0>
  4f2a5c:	e3a07000 	mov	r7, #0	; 0x0
  4f2a60:	ed5f9af0 	flds	s19, [pc, #-960]
  4f2a64:	e59422dc 	ldr	r2, [r4, #732]
  4f2a68:	e3a06f9a 	mov	r6, #616	; 0x268
  4f2a6c:	eeb0aa69 	fcpys	s20, s19
  4f2a70:	e1a05007 	mov	r5, r7
  4f2a74:	e1a08007 	mov	r8, r7
  4f2a78:	ed1f9af5 	flds	s18, [pc, #-980]
  4f2a7c:	ed5faaf5 	flds	s21, [pc, #-980]
  4f2a80:	ea000001 	b	4f2a8c <_ZN4Moto12UpdatePhysicEf+0xa04>
  4f2a84:	e2866f9a 	add	r6, r6, #616	; 0x268
  4f2a88:	e2877050 	add	r7, r7, #80	; 0x50
  4f2a8c:	e1550002 	cmp	r5, r2
  4f2a90:	aa000012 	bge	4f2ae0 <_ZN4Moto12UpdatePhysicEf+0xa58>
  4f2a94:	e594302c 	ldr	r3, [r4, #44]
  4f2a98:	e2855001 	add	r5, r5, #1	; 0x1
  4f2a9c:	e5930094 	ldr	r0, [r3, #148]
  4f2aa0:	e0800006 	add	r0, r0, r6
  4f2aa4:	ed908a0c 	flds	s16, [r0, #48]
  4f2aa8:	eeb48ac9 	fcmpes	s16, s18
  4f2aac:	eef1fa10 	fmstat
  4f2ab0:	5afffff3 	bpl	4f2a84 <_ZN4Moto12UpdatePhysicEf+0x9fc>
  4f2ab4:	e59432e0 	ldr	r3, [r4, #736]
  4f2ab8:	e0833007 	add	r3, r3, r7
  4f2abc:	e5d33034 	ldrb	r3, [r3, #52]
  4f2ac0:	e3530000 	cmp	r3, #0	; 0x0
  4f2ac4:	0affffee 	beq	4f2a84 <_ZN4Moto12UpdatePhysicEf+0x9fc>
  4f2ac8:	e3a01007 	mov	r1, #7	; 0x7
  4f2acc:	ebfb7471 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4f2ad0:	e2501000 	subs	r1, r0, #0	; 0x0
  4f2ad4:	0a000201 	beq	4f32e0 <_ZN4Moto12UpdatePhysicEf+0x1258>
  4f2ad8:	e59422dc 	ldr	r2, [r4, #732]
  4f2adc:	eaffffe8 	b	4f2a84 <_ZN4Moto12UpdatePhysicEf+0x9fc>
  4f2ae0:	e3580000 	cmp	r8, #0	; 0x0
  4f2ae4:	0a000014 	beq	4f2b3c <_ZN4Moto12UpdatePhysicEf+0xab4>
  4f2ae8:	e5945184 	ldr	r5, [r4, #388]
  4f2aec:	edd56a16 	flds	s13, [r5, #88]
  4f2af0:	ed957a15 	flds	s14, [r5, #84]
  4f2af4:	e5953000 	ldr	r3, [r5]
  4f2af8:	e3530000 	cmp	r3, #0	; 0x0
  4f2afc:	0a00000e 	beq	4f2b3c <_ZN4Moto12UpdatePhysicEf+0xab4>
  4f2b00:	ee068a10 	fmsr	s12, r8
  4f2b04:	eef87ac6 	fsitos	s15, s12
  4f2b08:	eeb76a00 	fconsts	s12, #112
  4f2b0c:	eec67a27 	fdivs	s15, s12, s15
  4f2b10:	ee476a8a 	fmacs	s13, s15, s20
  4f2b14:	ee077aa9 	fmacs	s14, s15, s19
  4f2b18:	ee667aa6 	fmuls	s15, s13, s13
  4f2b1c:	ee477a07 	fmacs	s15, s14, s14
  4f2b20:	eef57ac0 	fcmpezs	s15
  4f2b24:	eeb0aa66 	fcpys	s20, s13
  4f2b28:	eef1fa10 	fmstat
  4f2b2c:	eef09a47 	fcpys	s19, s14
  4f2b30:	ca000422 	bgt	4f3bc0 <_ZN4Moto12UpdatePhysicEf+0x1b38>
  4f2b34:	edc59a15 	fsts	s19, [r5, #84]
  4f2b38:	ed85aa16 	fsts	s20, [r5, #88]
  4f2b3c:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4f2b40:	e1a01004 	mov	r1, r4
  4f2b44:	e5943000 	ldr	r3, [r4]
  4f2b48:	e1a0e00f 	mov	lr, pc
  4f2b4c:	e593f06c 	ldr	pc, [r3, #108]
  4f2b50:	ed9d8a2a 	flds	s16, [sp, #168]
  4f2b54:	eeb08ac8 	fabss	s16, s16
  4f2b58:	eddf7a31 	flds	s15, [pc, #196]
  4f2b5c:	e5943000 	ldr	r3, [r4]
  4f2b60:	e28d009c 	add	r0, sp, #156	; 0x9c
  4f2b64:	e1a01004 	mov	r1, r4
  4f2b68:	ee388a67 	fsubs	s16, s16, s15
  4f2b6c:	e1a0e00f 	mov	lr, pc
  4f2b70:	e593f06c 	ldr	pc, [r3, #108]
  4f2b74:	ed9d9a28 	flds	s18, [sp, #160]
  4f2b78:	eeb58ac0 	fcmpezs	s16
  4f2b7c:	eef1fa10 	fmstat
  4f2b80:	ca00028b 	bgt	4f35b4 <_ZN4Moto12UpdatePhysicEf+0x152c>
  4f2b84:	eeb08ac9 	fabss	s16, s18
  4f2b88:	eddf7a25 	flds	s15, [pc, #148]
  4f2b8c:	ee388a67 	fsubs	s16, s16, s15
  4f2b90:	eeb58ac0 	fcmpezs	s16
  4f2b94:	eef1fa10 	fmstat
  4f2b98:	ca0002c3 	bgt	4f36ac <_ZN4Moto12UpdatePhysicEf+0x1624>
  4f2b9c:	e5d430fc 	ldrb	r3, [r4, #252]
  4f2ba0:	e3130001 	tst	r3, #1	; 0x1
  4f2ba4:	1a00007a 	bne	4f2d94 <_ZN4Moto12UpdatePhysicEf+0xd0c>
  4f2ba8:	e59427d0 	ldr	r2, [r4, #2000]
  4f2bac:	e3520000 	cmp	r2, #0	; 0x0
  4f2bb0:	da00023f 	ble	4f34b4 <_ZN4Moto12UpdatePhysicEf+0x142c>
  4f2bb4:	e59437dc 	ldr	r3, [r4, #2012]
  4f2bb8:	e5933000 	ldr	r3, [r3]
  4f2bbc:	e3530000 	cmp	r3, #0	; 0x0
  4f2bc0:	02843e51 	addeq	r3, r4, #1296	; 0x510
  4f2bc4:	0d939a00 	fldseq	s18, [r3]
  4f2bc8:	0a00023b 	beq	4f34bc <_ZN4Moto12UpdatePhysicEf+0x1434>
  4f2bcc:	edd47acd 	flds	s15, [r4, #820]
  4f2bd0:	eef57ac0 	fcmpezs	s15
  4f2bd4:	eef1fa10 	fmstat
  4f2bd8:	da000235 	ble	4f34b4 <_ZN4Moto12UpdatePhysicEf+0x142c>
  4f2bdc:	eeb77a00 	fconsts	s14, #112
  4f2be0:	ed946ad2 	flds	s12, [r4, #840]
  4f2be4:	e2843e51 	add	r3, r4, #1296	; 0x510
  4f2be8:	edd36a00 	flds	s13, [r3]
  4f2bec:	ee366a07 	fadds	s12, s12, s14
  4f2bf0:	ee767a67 	fsubs	s15, s12, s15
  4f2bf4:	eef47ac7 	fcmpes	s15, s14
  4f2bf8:	eef1fa10 	fmstat
  4f2bfc:	cef07a47 	fcpysgt	s15, s14
  4f2c00:	ca000003 	bgt	4f2c14 <_ZN4Moto12UpdatePhysicEf+0xb8c>
  4f2c04:	eef57a40 	fcmpzs	s15
  4f2c08:	ed9f7a0b 	flds	s14, [pc, #44]
  4f2c0c:	eef1fa10 	fmstat
  4f2c10:	4ef07a47 	fcpysmi	s15, s14
  4f2c14:	ee269aa7 	fmuls	s18, s13, s15
  4f2c18:	ee191a10 	fmrs	r1, s18
  4f2c1c:	e5841510 	str	r1, [r4, #1296]
  4f2c20:	ea000225 	b	4f34bc <_ZN4Moto12UpdatePhysicEf+0x1434>
  4f2c24:	47b79800 	.word	0x47b79800
  4f2c28:	000029cc 	.word	0x000029cc
  4f2c2c:	000037c4 	.word	0x000037c4
  4f2c30:	000010b0 	.word	0x000010b0
  4f2c34:	00003748 	.word	0x00003748
  4f2c38:	bc8efa35 	.word	0xbc8efa35
  4f2c3c:	00000000 	.word	0x00000000
  4f2c40:	c4f52a8f 	.word	0xc4f52a8f
  4f2c44:	42c80000 	.word	0x42c80000
  4f2c48:	447a0000 	.word	0x447a0000
  4f2c4c:	411ccccd 	.word	0x411ccccd
  4f2c50:	e59437d0 	ldr	r3, [r4, #2000]
  4f2c54:	e3530000 	cmp	r3, #0	; 0x0
  4f2c58:	c59427dc 	ldrgt	r2, [r4, #2012]
  4f2c5c:	c5920000 	ldrgt	r0, [r2]
  4f2c60:	e59026d0 	ldr	r2, [r0, #1744]
  4f2c64:	e3520002 	cmp	r2, #2	; 0x2
  4f2c68:	1a000225 	bne	4f3504 <_ZN4Moto12UpdatePhysicEf+0x147c>
  4f2c6c:	e3530000 	cmp	r3, #0	; 0x0
  4f2c70:	da00048f 	ble	4f3eb4 <_ZN4Moto12UpdatePhysicEf+0x1e2c>
  4f2c74:	e59437dc 	ldr	r3, [r4, #2012]
  4f2c78:	e5935000 	ldr	r5, [r3]
  4f2c7c:	e3550000 	cmp	r5, #0	; 0x0
  4f2c80:	0a00048b 	beq	4f3eb4 <_ZN4Moto12UpdatePhysicEf+0x1e2c>
  4f2c84:	e5943000 	ldr	r3, [r4]
  4f2c88:	e1a01004 	mov	r1, r4
  4f2c8c:	e28d0054 	add	r0, sp, #84	; 0x54
  4f2c90:	e28d6048 	add	r6, sp, #72	; 0x48
  4f2c94:	e1a0e00f 	mov	lr, pc
  4f2c98:	e593f06c 	ldr	pc, [r3, #108]
  4f2c9c:	e2851e85 	add	r1, r5, #2128	; 0x850
  4f2ca0:	e281100c 	add	r1, r1, #12	; 0xc
  4f2ca4:	eddd6a15 	flds	s13, [sp, #84]
  4f2ca8:	ed917a00 	flds	s14, [r1]
  4f2cac:	e2855e86 	add	r5, r5, #2144	; 0x860
  4f2cb0:	ed8d7a18 	fsts	s14, [sp, #96]
  4f2cb4:	ee377a66 	fsubs	s14, s14, s13
  4f2cb8:	edd57a00 	flds	s15, [r5]
  4f2cbc:	eddd6a16 	flds	s13, [sp, #88]
  4f2cc0:	e28d0060 	add	r0, sp, #96	; 0x60
  4f2cc4:	ed1f9a24 	flds	s18, [pc, #-144]
  4f2cc8:	ed8d9a1a 	fsts	s18, [sp, #104]
  4f2ccc:	ee777ae6 	fsubs	s15, s15, s13
  4f2cd0:	ed8d7a18 	fsts	s14, [sp, #96]
  4f2cd4:	edcd7a19 	fsts	s15, [sp, #100]
  4f2cd8:	ebfc06be 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f2cdc:	e1a00006 	mov	r0, r6
  4f2ce0:	e1a01004 	mov	r1, r4
  4f2ce4:	e5943000 	ldr	r3, [r4]
  4f2ce8:	e1a0e00f 	mov	lr, pc
  4f2cec:	e593f078 	ldr	pc, [r3, #120]
  4f2cf0:	e1a00006 	mov	r0, r6
  4f2cf4:	ed8d9a14 	fsts	s18, [sp, #80]
  4f2cf8:	ebfc06b6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f2cfc:	eddd6a13 	flds	s13, [sp, #76]
  4f2d00:	eddd7a19 	flds	s15, [sp, #100]
  4f2d04:	ee667aa7 	fmuls	s15, s13, s15
  4f2d08:	ed9d6a12 	flds	s12, [sp, #72]
  4f2d0c:	eddd6a18 	flds	s13, [sp, #96]
  4f2d10:	ee467a26 	fmacs	s15, s12, s13
  4f2d14:	eddd6a1a 	flds	s13, [sp, #104]
  4f2d18:	ed9d6a14 	flds	s12, [sp, #80]
  4f2d1c:	ee467a26 	fmacs	s15, s12, s13
  4f2d20:	eeb77a00 	fconsts	s14, #112
  4f2d24:	eef47ac7 	fcmpes	s15, s14
  4f2d28:	eef1fa10 	fmstat
  4f2d2c:	cef07a47 	fcpysgt	s15, s14
  4f2d30:	ca000003 	bgt	4f2d44 <_ZN4Moto12UpdatePhysicEf+0xcbc>
  4f2d34:	eebf7a00 	fconsts	s14, #240
  4f2d38:	eef47a47 	fcmps	s15, s14
  4f2d3c:	eef1fa10 	fmstat
  4f2d40:	4ef07a47 	fcpysmi	s15, s14
  4f2d44:	eeb76ae7 	fcvtds	d6, s15
  4f2d48:	ec510b16 	vmov	r0, r1, d6
  4f2d4c:	ebf9f880 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4f2d50:	ec410b16 	vmov	d6, r0, r1
  4f2d54:	eef77bc6 	fcvtsd	s15, d6
  4f2d58:	eeb48ae7 	fcmpes	s16, s15
  4f2d5c:	eef1fa10 	fmstat
  4f2d60:	4a000004 	bmi	4f2d78 <_ZN4Moto12UpdatePhysicEf+0xcf0>
  4f2d64:	ed1f7a4d 	flds	s14, [pc, #-308]
  4f2d68:	ee2b8a07 	fmuls	s16, s22, s14
  4f2d6c:	eef47ac8 	fcmpes	s15, s16
  4f2d70:	eef1fa10 	fmstat
  4f2d74:	5eb08a67 	fcpyspl	s16, s15
  4f2d78:	eeff7a00 	fconsts	s15, #240
  4f2d7c:	e5d4350c 	ldrb	r3, [r4, #1292]
  4f2d80:	e3530000 	cmp	r3, #0	; 0x0
  4f2d84:	eeb77a00 	fconsts	s14, #112
  4f2d88:	1ef07a47 	fcpysne	s15, s14
  4f2d8c:	ee677ac8 	fnmuls	s15, s15, s16
  4f2d90:	edc47a66 	fsts	s15, [r4, #408]
  4f2d94:	e28d503c 	add	r5, sp, #60	; 0x3c
  4f2d98:	e1a01004 	mov	r1, r4
  4f2d9c:	e1a00005 	mov	r0, r5
  4f2da0:	e5943000 	ldr	r3, [r4]
  4f2da4:	e594602c 	ldr	r6, [r4, #44]
  4f2da8:	e1a0e00f 	mov	lr, pc
  4f2dac:	e593f06c 	ldr	pc, [r3, #108]
  4f2db0:	e5943000 	ldr	r3, [r4]
  4f2db4:	e1a00004 	mov	r0, r4
  4f2db8:	e1a0e00f 	mov	lr, pc
  4f2dbc:	e593f0bc 	ldr	pc, [r3, #188]
  4f2dc0:	e1a01005 	mov	r1, r5
  4f2dc4:	ed1f9a64 	flds	s18, [pc, #-400]
  4f2dc8:	edd07a02 	flds	s15, [r0, #8]
  4f2dcc:	e1a03000 	mov	r3, r0
  4f2dd0:	ed937a05 	flds	s14, [r3, #20]
  4f2dd4:	ee777a67 	fsubs	s15, s14, s15
  4f2dd8:	e3a03000 	mov	r3, #0	; 0x0
  4f2ddc:	e1a00006 	mov	r0, r6
  4f2de0:	ed8d9a00 	fsts	s18, [sp]
  4f2de4:	ee172a90 	fmrs	r2, s15
  4f2de8:	ebfb908c 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4f2dec:	e59432e0 	ldr	r3, [r4, #736]
  4f2df0:	e28d1f45 	add	r1, sp, #276	; 0x114
  4f2df4:	e28d2030 	add	r2, sp, #48	; 0x30
  4f2df8:	e283c050 	add	ip, r3, #80	; 0x50
  4f2dfc:	e584019c 	str	r0, [r4, #412]
  4f2e00:	edd36a03 	flds	s13, [r3, #12]
  4f2e04:	ed937a04 	flds	s14, [r3, #16]
  4f2e08:	eddc7a04 	flds	s15, [ip, #16]
  4f2e0c:	ee377a67 	fsubs	s14, s14, s15
  4f2e10:	eddc7a03 	flds	s15, [ip, #12]
  4f2e14:	e1a00004 	mov	r0, r4
  4f2e18:	ee767ae7 	fsubs	s15, s13, s15
  4f2e1c:	ed8d7a46 	fsts	s14, [sp, #280]
  4f2e20:	edcd7a45 	fsts	s15, [sp, #276]
  4f2e24:	edd36a03 	flds	s13, [r3, #12]
  4f2e28:	edcd6a0c 	fsts	s13, [sp, #48]
  4f2e2c:	ed937a04 	flds	s14, [r3, #16]
  4f2e30:	ed8d7a0d 	fsts	s14, [sp, #52]
  4f2e34:	edd37a05 	flds	s15, [r3, #20]
  4f2e38:	edcd7a0e 	fsts	s15, [sp, #56]
  4f2e3c:	ed9c6a03 	flds	s12, [ip, #12]
  4f2e40:	ee766ac6 	fsubs	s13, s13, s12
  4f2e44:	edcd6a0c 	fsts	s13, [sp, #48]
  4f2e48:	eddc6a04 	flds	s13, [ip, #16]
  4f2e4c:	ee377a66 	fsubs	s14, s14, s13
  4f2e50:	ed8d7a0d 	fsts	s14, [sp, #52]
  4f2e54:	ed9c7a05 	flds	s14, [ip, #20]
  4f2e58:	ee777ac7 	fsubs	s15, s15, s14
  4f2e5c:	edcd7a0e 	fsts	s15, [sp, #56]
  4f2e60:	eb04b91f 	bl	6212e4 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE>
  4f2e64:	e59432dc 	ldr	r3, [r4, #732]
  4f2e68:	e3530000 	cmp	r3, #0	; 0x0
  4f2e6c:	da000091 	ble	4f30b8 <_ZN4Moto12UpdatePhysicEf+0x1030>
  4f2e70:	eef06a49 	fcpys	s13, s18
  4f2e74:	ed5f9a8f 	flds	s19, [pc, #-572]
  4f2e78:	e3a08000 	mov	r8, #0	; 0x0
  4f2e7c:	e51f125c 	ldr	r1, [pc, #-604]	; 4f2c28 <_ZN4Moto12UpdatePhysicEf+0xba0>
  4f2e80:	e51f225c 	ldr	r2, [pc, #-604]	; 4f2c2c <_ZN4Moto12UpdatePhysicEf+0xba4>
  4f2e84:	e3a07f9a 	mov	r7, #616	; 0x268
  4f2e88:	e51f9260 	ldr	r9, [pc, #-608]	; 4f2c30 <_ZN4Moto12UpdatePhysicEf+0xba8>
  4f2e8c:	e1a06008 	mov	r6, r8
  4f2e90:	ee486aa9 	fmacs	s13, s17, s19
  4f2e94:	e58d100c 	str	r1, [sp, #12]
  4f2e98:	e58d2010 	str	r2, [sp, #16]
  4f2e9c:	ed1fca98 	flds	s24, [pc, #-608]
  4f2ea0:	ed1faa98 	flds	s20, [pc, #-608]
  4f2ea4:	ed5faa98 	flds	s21, [pc, #-608]
  4f2ea8:	eeb7ba00 	fconsts	s22, #112
  4f2eac:	eef09a66 	fcpys	s19, s13
  4f2eb0:	e59452e0 	ldr	r5, [r4, #736]
  4f2eb4:	e3560001 	cmp	r6, #1	; 0x1
  4f2eb8:	e1a00004 	mov	r0, r4
  4f2ebc:	e2866001 	add	r6, r6, #1	; 0x1
  4f2ec0:	e0855008 	add	r5, r5, r8
  4f2ec4:	edd57a0c 	flds	s15, [r5, #48]
  4f2ec8:	ee797aa7 	fadds	s15, s19, s15
  4f2ecc:	e285100c 	add	r1, r5, #12	; 0xc
  4f2ed0:	edc57a0c 	fsts	s15, [r5, #48]
  4f2ed4:	ed947acc 	flds	s14, [r4, #816]
  4f2ed8:	0e686a87 	fmulseq	s13, s17, s14
  4f2edc:	0d947ad3 	fldseq	s14, [r4, #844]
  4f2ee0:	1e487a87 	fmacsne	s15, s17, s14
  4f2ee4:	0e467ac7 	fnmacseq	s15, s13, s14
  4f2ee8:	edc57a0c 	fsts	s15, [r5, #48]
  4f2eec:	e594b02c 	ldr	fp, [r4, #44]
  4f2ef0:	e5943000 	ldr	r3, [r4]
  4f2ef4:	e58d1008 	str	r1, [sp, #8]
  4f2ef8:	e1a0e00f 	mov	lr, pc
  4f2efc:	e593f0bc 	ldr	pc, [r3, #188]
  4f2f00:	e59d1008 	ldr	r1, [sp, #8]
  4f2f04:	edd07a02 	flds	s15, [r0, #8]
  4f2f08:	e1a03000 	mov	r3, r0
  4f2f0c:	ed937a05 	flds	s14, [r3, #20]
  4f2f10:	ee777a67 	fsubs	s15, s14, s15
  4f2f14:	e1a0000b 	mov	r0, fp
  4f2f18:	e1a03006 	mov	r3, r6
  4f2f1c:	ed8d9a00 	fsts	s18, [sp]
  4f2f20:	ee172a90 	fmrs	r2, s15
  4f2f24:	ebfb903d 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4f2f28:	edd56a05 	flds	s13, [r5, #20]
  4f2f2c:	ee070a90 	fmsr	s15, r0
  4f2f30:	ee777ae6 	fsubs	s15, s15, s13
  4f2f34:	e5850024 	str	r0, [r5, #36]
  4f2f38:	e1a00004 	mov	r0, r4
  4f2f3c:	e594302c 	ldr	r3, [r4, #44]
  4f2f40:	e5933094 	ldr	r3, [r3, #148]
  4f2f44:	e0833007 	add	r3, r3, r7
  4f2f48:	ed937a0c 	flds	s14, [r3, #48]
  4f2f4c:	ee278a87 	fmuls	s16, s15, s14
  4f2f50:	ed858a0a 	fsts	s16, [r5, #40]
  4f2f54:	ebfff9ec 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f2f58:	e1a0b000 	mov	fp, r0
  4f2f5c:	e1a00004 	mov	r0, r4
  4f2f60:	ebfff9dd 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f2f64:	ee070a90 	fmsr	s15, r0
  4f2f68:	eeb48ae7 	fcmpes	s16, s15
  4f2f6c:	eef1fa10 	fmstat
  4f2f70:	ca000004 	bgt	4f2f88 <_ZN4Moto12UpdatePhysicEf+0xf00>
  4f2f74:	ee05ba90 	fmsr	s11, fp
  4f2f78:	eef17a65 	fnegs	s15, s11
  4f2f7c:	eeb48ae7 	fcmpes	s16, s15
  4f2f80:	eef1fa10 	fmstat
  4f2f84:	5ef07a48 	fcpyspl	s15, s16
  4f2f88:	ed958a05 	flds	s16, [r5, #20]
  4f2f8c:	ed957a0c 	flds	s14, [r5, #48]
  4f2f90:	ee088a87 	fmacs	s16, s17, s14
  4f2f94:	e5d53034 	ldrb	r3, [r5, #52]
  4f2f98:	edc57a0a 	fsts	s15, [r5, #40]
  4f2f9c:	e3530000 	cmp	r3, #0	; 0x0
  4f2fa0:	ed858a05 	fsts	s16, [r5, #20]
  4f2fa4:	0a000002 	beq	4f2fb4 <_ZN4Moto12UpdatePhysicEf+0xf2c>
  4f2fa8:	eeb57ac0 	fcmpezs	s14
  4f2fac:	eef1fa10 	fmstat
  4f2fb0:	4a0000b4 	bmi	4f3288 <_ZN4Moto12UpdatePhysicEf+0x1200>
  4f2fb4:	e5d43368 	ldrb	r3, [r4, #872]
  4f2fb8:	e3530000 	cmp	r3, #0	; 0x0
  4f2fbc:	0a000082 	beq	4f31cc <_ZN4Moto12UpdatePhysicEf+0x1144>
  4f2fc0:	e5d53048 	ldrb	r3, [r5, #72]
  4f2fc4:	e3530000 	cmp	r3, #0	; 0x0
  4f2fc8:	1d957a13 	fldsne	s14, [r5, #76]
  4f2fcc:	0a00007e 	beq	4f31cc <_ZN4Moto12UpdatePhysicEf+0x1144>
  4f2fd0:	edd57a09 	flds	s15, [r5, #36]
  4f2fd4:	ee776a8b 	fadds	s13, s15, s22
  4f2fd8:	ee766a87 	fadds	s13, s13, s14
  4f2fdc:	eeb48ae6 	fcmpes	s16, s13
  4f2fe0:	eef1fa10 	fmstat
  4f2fe4:	8a00007f 	bhi	4f31e8 <_ZN4Moto12UpdatePhysicEf+0x1160>
  4f2fe8:	ee777a27 	fadds	s15, s14, s15
  4f2fec:	e3a01001 	mov	r1, #1	; 0x1
  4f2ff0:	e5c51034 	strb	r1, [r5, #52]
  4f2ff4:	edc57a05 	fsts	s15, [r5, #20]
  4f2ff8:	e79a3009 	ldr	r3, [sl, r9]
  4f2ffc:	e5d33000 	ldrb	r3, [r3]
  4f3000:	e3530000 	cmp	r3, #0	; 0x0
  4f3004:	0a000098 	beq	4f326c <_ZN4Moto12UpdatePhysicEf+0x11e4>
  4f3008:	e59d100c 	ldr	r1, [sp, #12]
  4f300c:	e59d2010 	ldr	r2, [sp, #16]
  4f3010:	e79a3001 	ldr	r3, [sl, r1]
  4f3014:	edd37a00 	flds	s15, [r3]
  4f3018:	ee677a8a 	fmuls	s15, s15, s20
  4f301c:	e79a3002 	ldr	r3, [sl, r2]
  4f3020:	edd35a00 	flds	s11, [r3]
  4f3024:	ed958a0f 	flds	s16, [r5, #60]
  4f3028:	ee275ac8 	fnmuls	s10, s15, s16
  4f302c:	edd57a0e 	flds	s15, [r5, #56]
  4f3030:	ed957a10 	flds	s14, [r5, #64]
  4f3034:	ed956a0a 	flds	s12, [r5, #40]
  4f3038:	edd56a0b 	flds	s13, [r5, #44]
  4f303c:	e1a00004 	mov	r0, r4
  4f3040:	eec57a27 	fdivs	s15, s10, s15
  4f3044:	ee457ac7 	fnmacs	s15, s11, s14
  4f3048:	ee777aea 	fsubs	s15, s15, s21
  4f304c:	ee087aa7 	fmacs	s14, s17, s15
  4f3050:	ee088a87 	fmacs	s16, s17, s14
  4f3054:	ed857a10 	fsts	s14, [r5, #64]
  4f3058:	ee767a66 	fsubs	s15, s12, s13
  4f305c:	ee388a67 	fsubs	s16, s16, s15
  4f3060:	ed858a0f 	fsts	s16, [r5, #60]
  4f3064:	ebfff9a8 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f3068:	e1a0b000 	mov	fp, r0
  4f306c:	e1a00004 	mov	r0, r4
  4f3070:	ebfff999 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f3074:	ee070a90 	fmsr	s15, r0
  4f3078:	eeb48ae7 	fcmpes	s16, s15
  4f307c:	eef1fa10 	fmstat
  4f3080:	ca000004 	bgt	4f3098 <_ZN4Moto12UpdatePhysicEf+0x1010>
  4f3084:	ee05ba90 	fmsr	s11, fp
  4f3088:	eef17a65 	fnegs	s15, s11
  4f308c:	eeb48ae7 	fcmpes	s16, s15
  4f3090:	eef1fa10 	fmstat
  4f3094:	5ef07a48 	fcpyspl	s15, s16
  4f3098:	edc57a0f 	fsts	s15, [r5, #60]
  4f309c:	edd57a0a 	flds	s15, [r5, #40]
  4f30a0:	edc57a0b 	fsts	s15, [r5, #44]
  4f30a4:	e59432dc 	ldr	r3, [r4, #732]
  4f30a8:	e2888050 	add	r8, r8, #80	; 0x50
  4f30ac:	e2877f9a 	add	r7, r7, #616	; 0x268
  4f30b0:	e1530006 	cmp	r3, r6
  4f30b4:	caffff7d 	bgt	4f2eb0 <_ZN4Moto12UpdatePhysicEf+0xe28>
  4f30b8:	e1a00004 	mov	r0, r4
  4f30bc:	eb04d82b 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4f30c0:	e3500000 	cmp	r0, #0	; 0x0
  4f30c4:	13a03001 	movne	r3, #1	; 0x1
  4f30c8:	15c435c9 	strbne	r3, [r4, #1481]
  4f30cc:	1a000002 	bne	4f30dc <_ZN4Moto12UpdatePhysicEf+0x1054>
  4f30d0:	e5d435c9 	ldrb	r3, [r4, #1481]
  4f30d4:	e3530000 	cmp	r3, #0	; 0x0
  4f30d8:	1a0000e3 	bne	4f346c <_ZN4Moto12UpdatePhysicEf+0x13e4>
  4f30dc:	ee181a90 	fmrs	r1, s17
  4f30e0:	e1a00004 	mov	r0, r4
  4f30e4:	eb04a517 	bl	61c548 <_ZN7Vehicle12HandleLightsEf>
  4f30e8:	e1a00004 	mov	r0, r4
  4f30ec:	eb04ec75 	bl	62e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>
  4f30f0:	e3500000 	cmp	r0, #0	; 0x0
  4f30f4:	1a00000e 	bne	4f3134 <_ZN4Moto12UpdatePhysicEf+0x10ac>
  4f30f8:	e59412dc 	ldr	r1, [r4, #732]
  4f30fc:	e3510000 	cmp	r1, #0	; 0x0
  4f3100:	da00000b 	ble	4f3134 <_ZN4Moto12UpdatePhysicEf+0x10ac>
  4f3104:	e3a0c001 	mov	ip, #1	; 0x1
  4f3108:	e1a03000 	mov	r3, r0
  4f310c:	e59422e0 	ldr	r2, [r4, #736]
  4f3110:	e2833001 	add	r3, r3, #1	; 0x1
  4f3114:	e0822000 	add	r2, r2, r0
  4f3118:	e2800050 	add	r0, r0, #80	; 0x50
  4f311c:	e5922044 	ldr	r2, [r2, #68]
  4f3120:	e3520000 	cmp	r2, #0	; 0x0
  4f3124:	15c2c044 	strbne	ip, [r2, #68]
  4f3128:	159412dc 	ldrne	r1, [r4, #732]
  4f312c:	e1530001 	cmp	r3, r1
  4f3130:	bafffff5 	blt	4f310c <_ZN4Moto12UpdatePhysicEf+0x1084>
  4f3134:	e59437d0 	ldr	r3, [r4, #2000]
  4f3138:	e3530000 	cmp	r3, #0	; 0x0
  4f313c:	da000006 	ble	4f315c <_ZN4Moto12UpdatePhysicEf+0x10d4>
  4f3140:	e51f5514 	ldr	r5, [pc, #-1300]	; 4f2c34 <_ZN4Moto12UpdatePhysicEf+0xbac>
  4f3144:	e59437dc 	ldr	r3, [r4, #2012]
  4f3148:	e79a2005 	ldr	r2, [sl, r5]
  4f314c:	e5933000 	ldr	r3, [r3]
  4f3150:	e5929000 	ldr	r9, [r2]
  4f3154:	e1530009 	cmp	r3, r9
  4f3158:	0a0001ed 	beq	4f3914 <_ZN4Moto12UpdatePhysicEf+0x188c>
  4f315c:	e2841e52 	add	r1, r4, #1312	; 0x520
  4f3160:	e2811004 	add	r1, r1, #4	; 0x4
  4f3164:	edd17a00 	flds	s15, [r1]
  4f3168:	eef57a40 	fcmpzs	s15
  4f316c:	eef1fa10 	fmstat
  4f3170:	1a00000a 	bne	4f31a0 <_ZN4Moto12UpdatePhysicEf+0x1118>
  4f3174:	e2842e52 	add	r2, r4, #1312	; 0x520
  4f3178:	e282200c 	add	r2, r2, #12	; 0xc
  4f317c:	edd27a00 	flds	s15, [r2]
  4f3180:	eef57a40 	fcmpzs	s15
  4f3184:	eef1fa10 	fmstat
  4f3188:	1a000004 	bne	4f31a0 <_ZN4Moto12UpdatePhysicEf+0x1118>
  4f318c:	e2843e51 	add	r3, r4, #1296	; 0x510
  4f3190:	edd37a00 	flds	s15, [r3]
  4f3194:	eef57a40 	fcmpzs	s15
  4f3198:	eef1fa10 	fmstat
  4f319c:	0a00019d 	beq	4f3818 <_ZN4Moto12UpdatePhysicEf+0x1790>
  4f31a0:	e59d1014 	ldr	r1, [sp, #20]
  4f31a4:	e3a02000 	mov	r2, #0	; 0x0
  4f31a8:	e5c42544 	strb	r2, [r4, #1348]
  4f31ac:	e59d228c 	ldr	r2, [sp, #652]
  4f31b0:	e79a3001 	ldr	r3, [sl, r1]
  4f31b4:	e5933000 	ldr	r3, [r3]
  4f31b8:	e1520003 	cmp	r2, r3
  4f31bc:	1a00048f 	bne	4f4400 <_ZN4Moto12UpdatePhysicEf+0x2378>
  4f31c0:	e28ddfa5 	add	sp, sp, #660	; 0x294
  4f31c4:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4f31c8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4f31cc:	edd57a09 	flds	s15, [r5, #36]
  4f31d0:	ee776a8b 	fadds	s13, s15, s22
  4f31d4:	ed9f7aed 	flds	s14, [pc, #948]
  4f31d8:	ee766a87 	fadds	s13, s13, s14
  4f31dc:	eeb48ae6 	fcmpes	s16, s13
  4f31e0:	eef1fa10 	fmstat
  4f31e4:	9affff7f 	bls	4f2fe8 <_ZN4Moto12UpdatePhysicEf+0xf60>
  4f31e8:	e5943000 	ldr	r3, [r4]
  4f31ec:	e1a00004 	mov	r0, r4
  4f31f0:	e1a0e00f 	mov	lr, pc
  4f31f4:	e593f0bc 	ldr	pc, [r3, #188]
  4f31f8:	e594302c 	ldr	r3, [r4, #44]
  4f31fc:	e5933094 	ldr	r3, [r3, #148]
  4f3200:	e0833007 	add	r3, r3, r7
  4f3204:	edd3ba95 	flds	s23, [r3, #596]
  4f3208:	edd07a02 	flds	s15, [r0, #8]
  4f320c:	ed907a05 	flds	s14, [r0, #20]
  4f3210:	ee777a67 	fsubs	s15, s14, s15
  4f3214:	ee388a27 	fadds	s16, s16, s15
  4f3218:	eeb48aeb 	fcmpes	s16, s23
  4f321c:	eef1fa10 	fmstat
  4f3220:	d3a03000 	movle	r3, #0	; 0x0
  4f3224:	d5c53034 	strble	r3, [r5, #52]
  4f3228:	daffff72 	ble	4f2ff8 <_ZN4Moto12UpdatePhysicEf+0xf70>
  4f322c:	e5943000 	ldr	r3, [r4]
  4f3230:	e1a00004 	mov	r0, r4
  4f3234:	e1a0e00f 	mov	lr, pc
  4f3238:	e593f0bc 	ldr	pc, [r3, #188]
  4f323c:	e79a3009 	ldr	r3, [sl, r9]
  4f3240:	e3a02000 	mov	r2, #0	; 0x0
  4f3244:	edd07a02 	flds	s15, [r0, #8]
  4f3248:	ed907a05 	flds	s14, [r0, #20]
  4f324c:	ee777a67 	fsubs	s15, s14, s15
  4f3250:	ed859a0c 	fsts	s18, [r5, #48]
  4f3254:	e5c52034 	strb	r2, [r5, #52]
  4f3258:	ee7bbae7 	fsubs	s23, s23, s15
  4f325c:	edc5ba05 	fsts	s23, [r5, #20]
  4f3260:	e5d33000 	ldrb	r3, [r3]
  4f3264:	e3530000 	cmp	r3, #0	; 0x0
  4f3268:	1affff66 	bne	4f3008 <_ZN4Moto12UpdatePhysicEf+0xf80>
  4f326c:	e2841e47 	add	r1, r4, #1136	; 0x470
  4f3270:	e2843e47 	add	r3, r4, #1136	; 0x470
  4f3274:	e2811004 	add	r1, r1, #4	; 0x4
  4f3278:	edd37a00 	flds	s15, [r3]
  4f327c:	edd15a00 	flds	s11, [r1]
  4f3280:	ee677a8a 	fmuls	s15, s15, s20
  4f3284:	eaffff66 	b	4f3024 <_ZN4Moto12UpdatePhysicEf+0xf9c>
  4f3288:	e594302c 	ldr	r3, [r4, #44]
  4f328c:	edd47a52 	flds	s15, [r4, #328]
  4f3290:	ed946a51 	flds	s12, [r4, #324]
  4f3294:	ed947a53 	flds	s14, [r4, #332]
  4f3298:	e5933094 	ldr	r3, [r3, #148]
  4f329c:	e0833007 	add	r3, r3, r7
  4f32a0:	edd36a0b 	flds	s13, [r3, #44]
  4f32a4:	ee667ae7 	fnmuls	s15, s13, s15
  4f32a8:	edd35a0a 	flds	s11, [r3, #40]
  4f32ac:	edd36a0c 	flds	s13, [r3, #48]
  4f32b0:	ee457ac6 	fnmacs	s15, s11, s12
  4f32b4:	ee467ac7 	fnmacs	s15, s13, s14
  4f32b8:	ee677a8c 	fmuls	s15, s15, s24
  4f32bc:	edc57a0c 	fsts	s15, [r5, #48]
  4f32c0:	eaffff3b 	b	4f2fb4 <_ZN4Moto12UpdatePhysicEf+0xf2c>
  4f32c4:	e59f32d8 	ldr	r3, [pc, #728]	; 4f35a4 <_ZN4Moto12UpdatePhysicEf+0x151c>
  4f32c8:	e79a3003 	ldr	r3, [sl, r3]
  4f32cc:	ed93aa00 	flds	s20, [r3]
  4f32d0:	e59f32d0 	ldr	r3, [pc, #720]	; 4f35a8 <_ZN4Moto12UpdatePhysicEf+0x1520>
  4f32d4:	e79a3003 	ldr	r3, [sl, r3]
  4f32d8:	ed93ba00 	flds	s22, [r3]
  4f32dc:	eafffb8a 	b	4f210c <_ZN4Moto12UpdatePhysicEf+0x84>
  4f32e0:	e594302c 	ldr	r3, [r4, #44]
  4f32e4:	e5930094 	ldr	r0, [r3, #148]
  4f32e8:	e0800006 	add	r0, r0, r6
  4f32ec:	ebfb7269 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4f32f0:	e3500000 	cmp	r0, #0	; 0x0
  4f32f4:	1afffdf7 	bne	4f2ad8 <_ZN4Moto12UpdatePhysicEf+0xa50>
  4f32f8:	ee398a48 	fsubs	s16, s18, s16
  4f32fc:	e594302c 	ldr	r3, [r4, #44]
  4f3300:	e59422dc 	ldr	r2, [r4, #732]
  4f3304:	e2888001 	add	r8, r8, #1	; 0x1
  4f3308:	e5933094 	ldr	r3, [r3, #148]
  4f330c:	e0833006 	add	r3, r3, r6
  4f3310:	edd36a0b 	flds	s13, [r3, #44]
  4f3314:	ed937a0a 	flds	s14, [r3, #40]
  4f3318:	eec87a2a 	fdivs	s15, s16, s21
  4f331c:	ee07aaa6 	fmacs	s20, s15, s13
  4f3320:	ee479a87 	fmacs	s19, s15, s14
  4f3324:	eafffdd6 	b	4f2a84 <_ZN4Moto12UpdatePhysicEf+0x9fc>
  4f3328:	eddd5a60 	flds	s11, [sp, #384]
  4f332c:	ed9d5a5e 	flds	s10, [sp, #376]
  4f3330:	ee297aa5 	fmuls	s14, s19, s11
  4f3334:	ed9d6a5f 	flds	s12, [sp, #380]
  4f3338:	eddd6a5d 	flds	s13, [sp, #372]
  4f333c:	eddf4a94 	flds	s9, [pc, #592]
  4f3340:	ed944abc 	flds	s8, [r4, #752]
  4f3344:	e59427d0 	ldr	r2, [r4, #2000]
  4f3348:	ee687a05 	fmuls	s15, s16, s10
  4f334c:	ee067a2a 	fmacs	s14, s12, s21
  4f3350:	ee467a89 	fmacs	s15, s13, s18
  4f3354:	ee674a24 	fmuls	s9, s14, s9
  4f3358:	ed9f7a8e 	flds	s14, [pc, #568]
  4f335c:	ee677a87 	fmuls	s15, s15, s14
  4f3360:	eeb87a44 	fuitos	s14, s8
  4f3364:	ee677a87 	fmuls	s15, s15, s14
  4f3368:	ee247a87 	fmuls	s14, s9, s14
  4f336c:	eafffc29 	b	4f2418 <_ZN4Moto12UpdatePhysicEf+0x390>
  4f3370:	e5943518 	ldr	r3, [r4, #1304]
  4f3374:	e3130002 	tst	r3, #2	; 0x2
  4f3378:	0a000008 	beq	4f33a0 <_ZN4Moto12UpdatePhysicEf+0x1318>
  4f337c:	eef57a00 	fconsts	s15, #80
  4f3380:	e2843e51 	add	r3, r4, #1296	; 0x510
  4f3384:	ed937a00 	flds	s14, [r3]
  4f3388:	eeb47ae7 	fcmpes	s14, s15
  4f338c:	eef1fa10 	fmstat
  4f3390:	cef67a00 	fconstsgt	s15, #96
  4f3394:	ce171a90 	fmrsgt	r1, s15
  4f3398:	c584183c 	strgt	r1, [r4, #2108]
  4f339c:	cafffb52 	bgt	4f20ec <_ZN4Moto12UpdatePhysicEf+0x64>
  4f33a0:	e2842e83 	add	r2, r4, #2096	; 0x830
  4f33a4:	e282200c 	add	r2, r2, #12	; 0xc
  4f33a8:	edd27a00 	flds	s15, [r2]
  4f33ac:	ee777ae8 	fsubs	s15, s15, s17
  4f33b0:	eef57ac0 	fcmpezs	s15
  4f33b4:	ee173a90 	fmrs	r3, s15
  4f33b8:	e584383c 	str	r3, [r4, #2108]
  4f33bc:	eef1fa10 	fmstat
  4f33c0:	4ddf7a72 	fldsmi	s15, [pc, #456]
  4f33c4:	4e171a90 	fmrsmi	r1, s15
  4f33c8:	4584183c 	strmi	r1, [r4, #2108]
  4f33cc:	eafffb46 	b	4f20ec <_ZN4Moto12UpdatePhysicEf+0x64>
  4f33d0:	e5945184 	ldr	r5, [r4, #388]
  4f33d4:	eef57ac0 	fcmpezs	s15
  4f33d8:	edd56a16 	flds	s13, [r5, #88]
  4f33dc:	ed957a15 	flds	s14, [r5, #84]
  4f33e0:	e5953000 	ldr	r3, [r5]
  4f33e4:	eef1fa10 	fmstat
  4f33e8:	4ddf7a68 	fldsmi	s15, [pc, #416]
  4f33ec:	e3530000 	cmp	r3, #0	; 0x0
  4f33f0:	eef09a67 	fcpys	s19, s15
  4f33f4:	0d956a17 	fldseq	s12, [r5, #92]
  4f33f8:	1afffd76 	bne	4f29d8 <_ZN4Moto12UpdatePhysicEf+0x950>
  4f33fc:	eafffd8f 	b	4f2a40 <_ZN4Moto12UpdatePhysicEf+0x9b8>
  4f3400:	e59422e0 	ldr	r2, [r4, #736]
  4f3404:	ed9f7a64 	flds	s14, [pc, #400]
  4f3408:	e5943184 	ldr	r3, [r4, #388]
  4f340c:	ed936a11 	flds	s12, [r3, #68]
  4f3410:	e2822050 	add	r2, r2, #80	; 0x50
  4f3414:	edd27a03 	flds	s15, [r2, #12]
  4f3418:	eec75a87 	fdivs	s11, s15, s14
  4f341c:	ed925a04 	flds	s10, [r2, #16]
  4f3420:	edd37a17 	flds	s15, [r3, #92]
  4f3424:	edd39a16 	flds	s19, [r3, #88]
  4f3428:	edd36a12 	flds	s13, [r3, #72]
  4f342c:	ed939a15 	flds	s18, [r3, #84]
  4f3430:	ee857a07 	fdivs	s14, s10, s14
  4f3434:	ee356ac6 	fsubs	s12, s11, s12
  4f3438:	ee479a86 	fmacs	s19, s15, s12
  4f343c:	ee377a66 	fsubs	s14, s14, s13
  4f3440:	ee079ac7 	fnmacs	s18, s15, s14
  4f3444:	ee297aa9 	fmuls	s14, s19, s19
  4f3448:	ee097a09 	fmacs	s14, s18, s18
  4f344c:	eeb17ac7 	fsqrts	s14, s14
  4f3450:	eeb57a40 	fcmpzs	s14
  4f3454:	eef1fa10 	fmstat
  4f3458:	1dd47ac5 	fldsne	s15, [r4, #788]
  4f345c:	1ec77a87 	fdivsne	s15, s15, s14
  4f3460:	1e699aa7 	fmulsne	s19, s19, s15
  4f3464:	1e299a27 	fmulsne	s18, s18, s15
  4f3468:	eafffcfc 	b	4f2860 <_ZN4Moto12UpdatePhysicEf+0x7d8>
  4f346c:	e59437d0 	ldr	r3, [r4, #2000]
  4f3470:	e5c405c9 	strb	r0, [r4, #1481]
  4f3474:	e3530000 	cmp	r3, #0	; 0x0
  4f3478:	daffff17 	ble	4f30dc <_ZN4Moto12UpdatePhysicEf+0x1054>
  4f347c:	e59f3128 	ldr	r3, [pc, #296]	; 4f35ac <_ZN4Moto12UpdatePhysicEf+0x1524>
  4f3480:	e59427dc 	ldr	r2, [r4, #2012]
  4f3484:	e79a3003 	ldr	r3, [sl, r3]
  4f3488:	e5920000 	ldr	r0, [r2]
  4f348c:	e5933000 	ldr	r3, [r3]
  4f3490:	e1500003 	cmp	r0, r3
  4f3494:	1affff10 	bne	4f30dc <_ZN4Moto12UpdatePhysicEf+0x1054>
  4f3498:	e59f3110 	ldr	r3, [pc, #272]	; 4f35b0 <_ZN4Moto12UpdatePhysicEf+0x1528>
  4f349c:	e79a3003 	ldr	r3, [sl, r3]
  4f34a0:	e5d33000 	ldrb	r3, [r3]
  4f34a4:	e3530000 	cmp	r3, #0	; 0x0
  4f34a8:	1affff0b 	bne	4f30dc <_ZN4Moto12UpdatePhysicEf+0x1054>
  4f34ac:	ebff093a 	bl	4b599c <_ZN6Player12jumpFinishedEv>
  4f34b0:	eaffff09 	b	4f30dc <_ZN4Moto12UpdatePhysicEf+0x1054>
  4f34b4:	e2841e51 	add	r1, r4, #1296	; 0x510
  4f34b8:	ed919a00 	flds	s18, [r1]
  4f34bc:	eeff7a00 	fconsts	s15, #240
  4f34c0:	e5d4350c 	ldrb	r3, [r4, #1292]
  4f34c4:	ee191a10 	fmrs	r1, s18
  4f34c8:	e5841820 	str	r1, [r4, #2080]
  4f34cc:	e3530000 	cmp	r3, #0	; 0x0
  4f34d0:	eef79a00 	fconsts	s19, #112
  4f34d4:	0ef09a67 	fcpyseq	s19, s15
  4f34d8:	e3520000 	cmp	r2, #0	; 0x0
  4f34dc:	eddf7a2f 	flds	s15, [pc, #188]
  4f34e0:	ee2b8a27 	fmuls	s16, s22, s15
  4f34e4:	da000272 	ble	4f3eb4 <_ZN4Moto12UpdatePhysicEf+0x1e2c>
  4f34e8:	e59437dc 	ldr	r3, [r4, #2012]
  4f34ec:	e5930000 	ldr	r0, [r3]
  4f34f0:	e3500000 	cmp	r0, #0	; 0x0
  4f34f4:	0a00026e 	beq	4f3eb4 <_ZN4Moto12UpdatePhysicEf+0x1e2c>
  4f34f8:	eb01de01 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f34fc:	e3500000 	cmp	r0, #0	; 0x0
  4f3500:	0afffdd2 	beq	4f2c50 <_ZN4Moto12UpdatePhysicEf+0xbc8>
  4f3504:	e2842e51 	add	r2, r4, #1296	; 0x510
  4f3508:	edd27a00 	flds	s15, [r2]
  4f350c:	eef57a40 	fcmpzs	s15
  4f3510:	eef1fa10 	fmstat
  4f3514:	0a0000e7 	beq	4f38b8 <_ZN4Moto12UpdatePhysicEf+0x1830>
  4f3518:	eef75a00 	fconsts	s11, #112
  4f351c:	eef47a65 	fcmps	s15, s11
  4f3520:	eef1fa10 	fmstat
  4f3524:	1a000265 	bne	4f3ec0 <_ZN4Moto12UpdatePhysicEf+0x1e38>
  4f3528:	ed947a26 	flds	s14, [r4, #152]
  4f352c:	edd47a3d 	flds	s15, [r4, #244]
  4f3530:	ee876a27 	fdivs	s12, s14, s15
  4f3534:	e2841e49 	add	r1, r4, #1168	; 0x490
  4f3538:	e2811004 	add	r1, r1, #4	; 0x4
  4f353c:	edd16a00 	flds	s13, [r1]
  4f3540:	e2842e49 	add	r2, r4, #1168	; 0x490
  4f3544:	ee153a90 	fmrs	r3, s11
  4f3548:	e2822008 	add	r2, r2, #8	; 0x8
  4f354c:	ed927a00 	flds	s14, [r2]
  4f3550:	e5843820 	str	r3, [r4, #2080]
  4f3554:	eef77a00 	fconsts	s15, #112
  4f3558:	ee467a66 	fnmacs	s15, s12, s13
  4f355c:	ee686a09 	fmuls	s13, s16, s18
  4f3560:	ee277a87 	fmuls	s14, s15, s14
  4f3564:	ee667aa9 	fmuls	s15, s13, s19
  4f3568:	ee677a67 	fnmuls	s15, s14, s15
  4f356c:	edc47a66 	fsts	s15, [r4, #408]
  4f3570:	eafffe07 	b	4f2d94 <_ZN4Moto12UpdatePhysicEf+0xd0c>
  4f3574:	eddf7a05 	flds	s15, [pc, #20]
  4f3578:	ee171a90 	fmrs	r1, s15
  4f357c:	e5841514 	str	r1, [r4, #1300]
  4f3580:	e5841524 	str	r1, [r4, #1316]
  4f3584:	e5841510 	str	r1, [r4, #1296]
  4f3588:	e584152c 	str	r1, [r4, #1324]
  4f358c:	eafffb41 	b	4f2298 <_ZN4Moto12UpdatePhysicEf+0x210>
  4f3590:	00000000 	.word	0x00000000
  4f3594:	bdcccccd 	.word	0xbdcccccd
  4f3598:	be19999a 	.word	0xbe19999a
  4f359c:	42c80000 	.word	0x42c80000
  4f35a0:	3c8efa35 	.word	0x3c8efa35
  4f35a4:	0000410c 	.word	0x0000410c
  4f35a8:	00002f14 	.word	0x00002f14
  4f35ac:	00003748 	.word	0x00003748
  4f35b0:	00001740 	.word	0x00001740
  4f35b4:	e5943000 	ldr	r3, [r4]
  4f35b8:	e28d0090 	add	r0, sp, #144	; 0x90
  4f35bc:	e1a01004 	mov	r1, r4
  4f35c0:	e1a0e00f 	mov	lr, pc
  4f35c4:	e593f06c 	ldr	pc, [r3, #108]
  4f35c8:	ed9d6a24 	flds	s12, [sp, #144]
  4f35cc:	eeb06ac6 	fabss	s12, s12
  4f35d0:	ed9f7be8 	vldr	d7, [pc, #928]	; 4f3978 <_ZN4Moto12UpdatePhysicEf+0x18f0>
  4f35d4:	eeb76ac6 	fcvtds	d6, s12
  4f35d8:	ee367b47 	fsubd	d7, d6, d7
  4f35dc:	eeb57bc0 	fcmpezd	d7
  4f35e0:	eef1fa10 	fmstat
  4f35e4:	5afffd66 	bpl	4f2b84 <_ZN4Moto12UpdatePhysicEf+0xafc>
  4f35e8:	e1a01004 	mov	r1, r4
  4f35ec:	e28d0084 	add	r0, sp, #132	; 0x84
  4f35f0:	e5943000 	ldr	r3, [r4]
  4f35f4:	e1a0e00f 	mov	lr, pc
  4f35f8:	e593f06c 	ldr	pc, [r3, #108]
  4f35fc:	eddd7a22 	flds	s15, [sp, #136]
  4f3600:	eef17a67 	fnegs	s15, s15
  4f3604:	ed9d7a23 	flds	s14, [sp, #140]
  4f3608:	e28d0060 	add	r0, sp, #96	; 0x60
  4f360c:	eeb17a47 	fnegs	s14, s14
  4f3610:	edcd7a19 	fsts	s15, [sp, #100]
  4f3614:	eddd7a21 	flds	s15, [sp, #132]
  4f3618:	eef17a67 	fnegs	s15, s15
  4f361c:	ed8d7a1a 	fsts	s14, [sp, #104]
  4f3620:	edcd7a18 	fsts	s15, [sp, #96]
  4f3624:	ebfc046b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f3628:	eddd6a18 	flds	s13, [sp, #96]
  4f362c:	ed9d6a19 	flds	s12, [sp, #100]
  4f3630:	ee685a26 	fmuls	s11, s16, s13
  4f3634:	eddf7ad1 	flds	s15, [pc, #836]
  4f3638:	e5940184 	ldr	r0, [r4, #388]
  4f363c:	ed907a16 	flds	s14, [r0, #88]
  4f3640:	edd06a15 	flds	s13, [r0, #84]
  4f3644:	e28d1f49 	add	r1, sp, #292	; 0x124
  4f3648:	ee286a06 	fmuls	s12, s16, s12
  4f364c:	ee866a27 	fdivs	s12, s12, s15
  4f3650:	eec57aa7 	fdivs	s15, s11, s15
  4f3654:	ee367a07 	fadds	s14, s12, s14
  4f3658:	ee777aa6 	fadds	s15, s15, s13
  4f365c:	ed8d7a4a 	fsts	s14, [sp, #296]
  4f3660:	edcd7a49 	fsts	s15, [sp, #292]
  4f3664:	ebfcae44 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4f3668:	eafffd4b 	b	4f2b9c <_ZN4Moto12UpdatePhysicEf+0xb14>
  4f366c:	eddf7ac4 	flds	s15, [pc, #784]
  4f3670:	ee697aa7 	fmuls	s15, s19, s15
  4f3674:	eeb45ae7 	fcmpes	s10, s15
  4f3678:	eef1fa10 	fmstat
  4f367c:	ca000084 	bgt	4f3894 <_ZN4Moto12UpdatePhysicEf+0x180c>
  4f3680:	eddf7ac0 	flds	s15, [pc, #768]
  4f3684:	ee6a7aa7 	fmuls	s15, s21, s15
  4f3688:	eeb45ae7 	fcmpes	s10, s15
  4f368c:	eef1fa10 	fmstat
  4f3690:	dafffbd9 	ble	4f25fc <_ZN4Moto12UpdatePhysicEf+0x574>
  4f3694:	e5943518 	ldr	r3, [r4, #1304]
  4f3698:	e3130002 	tst	r3, #2	; 0x2
  4f369c:	0afffbd6 	beq	4f25fc <_ZN4Moto12UpdatePhysicEf+0x574>
  4f36a0:	eef77a00 	fconsts	s15, #112
  4f36a4:	edc47a40 	fsts	s15, [r4, #256]
  4f36a8:	eafffbd3 	b	4f25fc <_ZN4Moto12UpdatePhysicEf+0x574>
  4f36ac:	e5943000 	ldr	r3, [r4]
  4f36b0:	e28d0078 	add	r0, sp, #120	; 0x78
  4f36b4:	e1a01004 	mov	r1, r4
  4f36b8:	e1a0e00f 	mov	lr, pc
  4f36bc:	e593f06c 	ldr	pc, [r3, #108]
  4f36c0:	ed9d6a1f 	flds	s12, [sp, #124]
  4f36c4:	eeb06ac6 	fabss	s12, s12
  4f36c8:	ed9f7baa 	vldr	d7, [pc, #680]	; 4f3978 <_ZN4Moto12UpdatePhysicEf+0x18f0>
  4f36cc:	eeb76ac6 	fcvtds	d6, s12
  4f36d0:	ee367b47 	fsubd	d7, d6, d7
  4f36d4:	eeb57bc0 	fcmpezd	d7
  4f36d8:	eef1fa10 	fmstat
  4f36dc:	5afffd2e 	bpl	4f2b9c <_ZN4Moto12UpdatePhysicEf+0xb14>
  4f36e0:	e1a01004 	mov	r1, r4
  4f36e4:	e28d006c 	add	r0, sp, #108	; 0x6c
  4f36e8:	e5943000 	ldr	r3, [r4]
  4f36ec:	e1a0e00f 	mov	lr, pc
  4f36f0:	e593f06c 	ldr	pc, [r3, #108]
  4f36f4:	eddd7a1c 	flds	s15, [sp, #112]
  4f36f8:	eef17a67 	fnegs	s15, s15
  4f36fc:	ed9d7a1d 	flds	s14, [sp, #116]
  4f3700:	e28d0060 	add	r0, sp, #96	; 0x60
  4f3704:	eeb17a47 	fnegs	s14, s14
  4f3708:	edcd7a19 	fsts	s15, [sp, #100]
  4f370c:	eddd7a1b 	flds	s15, [sp, #108]
  4f3710:	eef17a67 	fnegs	s15, s15
  4f3714:	ed8d7a1a 	fsts	s14, [sp, #104]
  4f3718:	edcd7a18 	fsts	s15, [sp, #96]
  4f371c:	ebfc042d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f3720:	eddd6a18 	flds	s13, [sp, #96]
  4f3724:	ed9d6a19 	flds	s12, [sp, #100]
  4f3728:	ee685a26 	fmuls	s11, s16, s13
  4f372c:	eddf7a93 	flds	s15, [pc, #588]
  4f3730:	e5940184 	ldr	r0, [r4, #388]
  4f3734:	ed907a16 	flds	s14, [r0, #88]
  4f3738:	edd06a15 	flds	s13, [r0, #84]
  4f373c:	e28d1f47 	add	r1, sp, #284	; 0x11c
  4f3740:	ee286a06 	fmuls	s12, s16, s12
  4f3744:	ee866a27 	fdivs	s12, s12, s15
  4f3748:	eec57aa7 	fdivs	s15, s11, s15
  4f374c:	ee367a07 	fadds	s14, s12, s14
  4f3750:	ee777aa6 	fadds	s15, s15, s13
  4f3754:	ed8d7a48 	fsts	s14, [sp, #288]
  4f3758:	edcd7a47 	fsts	s15, [sp, #284]
  4f375c:	ebfcae06 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4f3760:	eafffd0d 	b	4f2b9c <_ZN4Moto12UpdatePhysicEf+0xb14>
  4f3764:	e5d32034 	ldrb	r2, [r3, #52]
  4f3768:	e3520000 	cmp	r2, #0	; 0x0
  4f376c:	0afffc17 	beq	4f27d0 <_ZN4Moto12UpdatePhysicEf+0x748>
  4f3770:	edd47a40 	flds	s15, [r4, #256]
  4f3774:	eef57a40 	fcmpzs	s15
  4f3778:	eef1fa10 	fmstat
  4f377c:	0a00004f 	beq	4f38c0 <_ZN4Moto12UpdatePhysicEf+0x1838>
  4f3780:	eeb59a40 	fcmpzs	s18
  4f3784:	eef1fa10 	fmstat
  4f3788:	1a00004c 	bne	4f38c0 <_ZN4Moto12UpdatePhysicEf+0x1838>
  4f378c:	e5933004 	ldr	r3, [r3, #4]
  4f3790:	e3a01001 	mov	r1, #1	; 0x1
  4f3794:	e1a00003 	mov	r0, r3
  4f3798:	e5933000 	ldr	r3, [r3]
  4f379c:	e1a0e00f 	mov	lr, pc
  4f37a0:	e593f054 	ldr	pc, [r3, #84]
  4f37a4:	edd67a05 	flds	s15, [r6, #20]
  4f37a8:	ed967a04 	flds	s14, [r6, #16]
  4f37ac:	ee377a27 	fadds	s14, s14, s15
  4f37b0:	e1a00006 	mov	r0, r6
  4f37b4:	e5963000 	ldr	r3, [r6]
  4f37b8:	eef67a00 	fconsts	s15, #96
  4f37bc:	ee675a27 	fmuls	s11, s14, s15
  4f37c0:	ee151a90 	fmrs	r1, s11
  4f37c4:	e1a0e00f 	mov	lr, pc
  4f37c8:	e593f010 	ldr	pc, [r3, #16]
  4f37cc:	e5963000 	ldr	r3, [r6]
  4f37d0:	e1a00006 	mov	r0, r6
  4f37d4:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f37d8:	e1a0e00f 	mov	lr, pc
  4f37dc:	e593f04c 	ldr	pc, [r3, #76]
  4f37e0:	e59432e0 	ldr	r3, [r4, #736]
  4f37e4:	e3a02001 	mov	r2, #1	; 0x1
  4f37e8:	e5c32058 	strb	r2, [r3, #88]
  4f37ec:	eafffc10 	b	4f2834 <_ZN4Moto12UpdatePhysicEf+0x7ac>
  4f37f0:	e5d43350 	ldrb	r3, [r4, #848]
  4f37f4:	e3530000 	cmp	r3, #0	; 0x0
  4f37f8:	1afffbf8 	bne	4f27e0 <_ZN4Moto12UpdatePhysicEf+0x758>
  4f37fc:	e5943518 	ldr	r3, [r4, #1304]
  4f3800:	e3130002 	tst	r3, #2	; 0x2
  4f3804:	0afffbfd 	beq	4f2800 <_ZN4Moto12UpdatePhysicEf+0x778>
  4f3808:	e59432c4 	ldr	r3, [r4, #708]
  4f380c:	e3530001 	cmp	r3, #1	; 0x1
  4f3810:	1afffbfa 	bne	4f2800 <_ZN4Moto12UpdatePhysicEf+0x778>
  4f3814:	eafffbf1 	b	4f27e0 <_ZN4Moto12UpdatePhysicEf+0x758>
  4f3818:	e5945184 	ldr	r5, [r4, #388]
  4f381c:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  4f3820:	e1a00004 	mov	r0, r4
  4f3824:	e3a02000 	mov	r2, #0	; 0x0
  4f3828:	e3433e4c 	movt	r3, #15948	; 0x3e4c
  4f382c:	e595105c 	ldr	r1, [r5, #92]
  4f3830:	edcd8a00 	fsts	s17, [sp]
  4f3834:	eb04dbed 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4f3838:	e1a01000 	mov	r1, r0
  4f383c:	e1a00005 	mov	r0, r5
  4f3840:	ebfebfaf 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4f3844:	eafffe55 	b	4f31a0 <_ZN4Moto12UpdatePhysicEf+0x1118>
  4f3848:	e5943000 	ldr	r3, [r4]
  4f384c:	e1a00004 	mov	r0, r4
  4f3850:	e1a0e00f 	mov	lr, pc
  4f3854:	e593f0c4 	ldr	pc, [r3, #196]
  4f3858:	e3a03000 	mov	r3, #0	; 0x0
  4f385c:	e5c430fc 	strb	r3, [r4, #252]
  4f3860:	eafffc7d 	b	4f2a5c <_ZN4Moto12UpdatePhysicEf+0x9d4>
  4f3864:	e1a00004 	mov	r0, r4
  4f3868:	eb04d667 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4f386c:	e3500000 	cmp	r0, #0	; 0x0
  4f3870:	1a000115 	bne	4f3ccc <_ZN4Moto12UpdatePhysicEf+0x1c44>
  4f3874:	e5d430fc 	ldrb	r3, [r4, #252]
  4f3878:	e2033001 	and	r3, r3, #1	; 0x1
  4f387c:	eafffc2a 	b	4f292c <_ZN4Moto12UpdatePhysicEf+0x8a4>
  4f3880:	eef67a00 	fconsts	s15, #96
  4f3884:	e59f3104 	ldr	r3, [pc, #260]	; 4f3990 <_ZN4Moto12UpdatePhysicEf+0x1908>
  4f3888:	e08f3003 	add	r3, pc, r3
  4f388c:	edc37a00 	fsts	s15, [r3]
  4f3890:	eafffb8c 	b	4f26c8 <_ZN4Moto12UpdatePhysicEf+0x640>
  4f3894:	e5943518 	ldr	r3, [r4, #1304]
  4f3898:	e3130002 	tst	r3, #2	; 0x2
  4f389c:	0ef67a00 	fconstseq	s15, #96
  4f38a0:	1affff7e 	bne	4f36a0 <_ZN4Moto12UpdatePhysicEf+0x1618>
  4f38a4:	edc47a40 	fsts	s15, [r4, #256]
  4f38a8:	eafffb53 	b	4f25fc <_ZN4Moto12UpdatePhysicEf+0x574>
  4f38ac:	eddf7a36 	flds	s15, [pc, #216]
  4f38b0:	edc47a40 	fsts	s15, [r4, #256]
  4f38b4:	eafffb50 	b	4f25fc <_ZN4Moto12UpdatePhysicEf+0x574>
  4f38b8:	eddf5a33 	flds	s11, [pc, #204]
  4f38bc:	eaffff19 	b	4f3528 <_ZN4Moto12UpdatePhysicEf+0x14a0>
  4f38c0:	e5d42350 	ldrb	r2, [r4, #848]
  4f38c4:	e3520000 	cmp	r2, #0	; 0x0
  4f38c8:	1affffaf 	bne	4f378c <_ZN4Moto12UpdatePhysicEf+0x1704>
  4f38cc:	e5942518 	ldr	r2, [r4, #1304]
  4f38d0:	e3120002 	tst	r2, #2	; 0x2
  4f38d4:	1a000228 	bne	4f417c <_ZN4Moto12UpdatePhysicEf+0x20f4>
  4f38d8:	edd46a26 	flds	s13, [r4, #152]
  4f38dc:	ed947ac7 	flds	s14, [r4, #796]
  4f38e0:	eef46ac7 	fcmpes	s13, s14
  4f38e4:	eef1fa10 	fmstat
  4f38e8:	bafffbb9 	blt	4f27d4 <_ZN4Moto12UpdatePhysicEf+0x74c>
  4f38ec:	eaffffa6 	b	4f378c <_ZN4Moto12UpdatePhysicEf+0x1704>
  4f38f0:	e1a00004 	mov	r0, r4
  4f38f4:	eb04c2cf 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  4f38f8:	e3500003 	cmp	r0, #3	; 0x3
  4f38fc:	0afffada 	beq	4f246c <_ZN4Moto12UpdatePhysicEf+0x3e4>
  4f3900:	e59f308c 	ldr	r3, [pc, #140]	; 4f3994 <_ZN4Moto12UpdatePhysicEf+0x190c>
  4f3904:	eef07a48 	fcpys	s15, s16
  4f3908:	e08f3003 	add	r3, pc, r3
  4f390c:	ed838a00 	fsts	s16, [r3]
  4f3910:	eafffad8 	b	4f2478 <_ZN4Moto12UpdatePhysicEf+0x3f0>
  4f3914:	e59432e0 	ldr	r3, [r4, #736]
  4f3918:	e5d32084 	ldrb	r2, [r3, #132]
  4f391c:	e3520000 	cmp	r2, #0	; 0x0
  4f3920:	1a000027 	bne	4f39c4 <_ZN4Moto12UpdatePhysicEf+0x193c>
  4f3924:	e5d32034 	ldrb	r2, [r3, #52]
  4f3928:	e3520000 	cmp	r2, #0	; 0x0
  4f392c:	0afffe0a 	beq	4f315c <_ZN4Moto12UpdatePhysicEf+0x10d4>
  4f3930:	eef27a04 	fconsts	s15, #36
  4f3934:	ed947acf 	flds	s14, [r4, #828]
  4f3938:	eeb47ae7 	fcmpes	s14, s15
  4f393c:	eef1fa10 	fmstat
  4f3940:	ca000073 	bgt	4f3b14 <_ZN4Moto12UpdatePhysicEf+0x1a8c>
  4f3944:	eddf7a10 	flds	s15, [pc, #64]
  4f3948:	edc47acf 	fsts	s15, [r4, #828]
  4f394c:	e5d32084 	ldrb	r2, [r3, #132]
  4f3950:	e3520000 	cmp	r2, #0	; 0x0
  4f3954:	0a00002b 	beq	4f3a08 <_ZN4Moto12UpdatePhysicEf+0x1980>
  4f3958:	eef27a04 	fconsts	s15, #36
  4f395c:	ed947ad0 	flds	s14, [r4, #832]
  4f3960:	eeb47ae7 	fcmpes	s14, s15
  4f3964:	eef1fa10 	fmstat
  4f3968:	ca00003c 	bgt	4f3a60 <_ZN4Moto12UpdatePhysicEf+0x19d8>
  4f396c:	eddf7a06 	flds	s15, [pc, #24]
  4f3970:	edc47ad0 	fsts	s15, [r4, #832]
  4f3974:	eafffdf8 	b	4f315c <_ZN4Moto12UpdatePhysicEf+0x10d4>
  4f3978:	00000000 	.word	0x00000000
  4f397c:	40f7ed00 	.word	0x40f7ed00
  4f3980:	447a0000 	.word	0x447a0000
  4f3984:	469c4000 	.word	0x469c4000
  4f3988:	459c4000 	.word	0x459c4000
  4f398c:	00000000 	.word	0x00000000
  4f3990:	00b3ac78 	.word	0x00b3ac78
  4f3994:	00b3abf4 	.word	0x00b3abf4
  4f3998:	000047e0 	.word	0x000047e0
  4f399c:	00001670 	.word	0x00001670
  4f39a0:	00836108 	.word	0x00836108
  4f39a4:	00850ff0 	.word	0x00850ff0
  4f39a8:	0083613c 	.word	0x0083613c
  4f39ac:	008360e0 	.word	0x008360e0
  4f39b0:	00850fc8 	.word	0x00850fc8
  4f39b4:	00836114 	.word	0x00836114
  4f39b8:	42c80000 	.word	0x42c80000
  4f39bc:	c2b40000 	.word	0xc2b40000
  4f39c0:	42b40000 	.word	0x42b40000
  4f39c4:	e5d32034 	ldrb	r2, [r3, #52]
  4f39c8:	e3520000 	cmp	r2, #0	; 0x0
  4f39cc:	1affffd7 	bne	4f3930 <_ZN4Moto12UpdatePhysicEf+0x18a8>
  4f39d0:	e28d0024 	add	r0, sp, #36	; 0x24
  4f39d4:	ed948acf 	flds	s16, [r4, #828]
  4f39d8:	edd47a51 	flds	s15, [r4, #324]
  4f39dc:	edcd7a09 	fsts	s15, [sp, #36]
  4f39e0:	edd47a52 	flds	s15, [r4, #328]
  4f39e4:	edcd7a0a 	fsts	s15, [sp, #40]
  4f39e8:	edd47a53 	flds	s15, [r4, #332]
  4f39ec:	edcd7a0b 	fsts	s15, [sp, #44]
  4f39f0:	ebfc0bfb 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4f39f4:	e59432e0 	ldr	r3, [r4, #736]
  4f39f8:	ee060a10 	fmsr	s12, r0
  4f39fc:	ee068a28 	fmacs	s16, s12, s17
  4f3a00:	ed848acf 	fsts	s16, [r4, #828]
  4f3a04:	eaffffd0 	b	4f394c <_ZN4Moto12UpdatePhysicEf+0x18c4>
  4f3a08:	e5d33034 	ldrb	r3, [r3, #52]
  4f3a0c:	e3530000 	cmp	r3, #0	; 0x0
  4f3a10:	0afffdd1 	beq	4f315c <_ZN4Moto12UpdatePhysicEf+0x10d4>
  4f3a14:	e28d0018 	add	r0, sp, #24	; 0x18
  4f3a18:	ed948ad0 	flds	s16, [r4, #832]
  4f3a1c:	edd47a51 	flds	s15, [r4, #324]
  4f3a20:	edcd7a06 	fsts	s15, [sp, #24]
  4f3a24:	edd47a52 	flds	s15, [r4, #328]
  4f3a28:	edcd7a07 	fsts	s15, [sp, #28]
  4f3a2c:	edd47a53 	flds	s15, [r4, #332]
  4f3a30:	edcd7a08 	fsts	s15, [sp, #32]
  4f3a34:	ebfc0bea 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4f3a38:	ee050a90 	fmsr	s11, r0
  4f3a3c:	ee058aa8 	fmacs	s16, s11, s17
  4f3a40:	ed848ad0 	fsts	s16, [r4, #832]
  4f3a44:	eafffdc4 	b	4f315c <_ZN4Moto12UpdatePhysicEf+0x10d4>
  4f3a48:	ed947a26 	flds	s14, [r4, #152]
  4f3a4c:	edd47ac7 	flds	s15, [r4, #796]
  4f3a50:	eeb47ae7 	fcmpes	s14, s15
  4f3a54:	eef1fa10 	fmstat
  4f3a58:	5afffb4a 	bpl	4f2788 <_ZN4Moto12UpdatePhysicEf+0x700>
  4f3a5c:	eafffb3b 	b	4f2750 <_ZN4Moto12UpdatePhysicEf+0x6c8>
  4f3a60:	eebd7ac7 	ftosizs	s14, s14
  4f3a64:	e79a3005 	ldr	r3, [sl, r5]
  4f3a68:	e28d5f63 	add	r5, sp, #396	; 0x18c
  4f3a6c:	e5938000 	ldr	r8, [r3]
  4f3a70:	e1a00008 	mov	r0, r8
  4f3a74:	ee177a10 	fmrs	r7, s14
  4f3a78:	e0873087 	add	r3, r7, r7, lsl #1
  4f3a7c:	e1a03083 	lsl	r3, r3, #1
  4f3a80:	ee073a10 	fmsr	s14, r3
  4f3a84:	eeb87ac7 	fsitos	s14, s14
  4f3a88:	eec77a27 	fdivs	s15, s14, s15
  4f3a8c:	eefd7ae7 	ftosizs	s15, s15
  4f3a90:	ee176a90 	fmrs	r6, s15
  4f3a94:	ebff0f0c 	bl	4b76cc <_ZN6Player13getReputationEv>
  4f3a98:	e0801006 	add	r1, r0, r6
  4f3a9c:	e1a00008 	mov	r0, r8
  4f3aa0:	ebff0f0e 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4f3aa4:	e51f2114 	ldr	r2, [pc, #-276]	; 4f3998 <_ZN4Moto12UpdatePhysicEf+0x1910>
  4f3aa8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4f3aac:	e303121a 	movw	r1, #12826	; 0x321a
  4f3ab0:	e3403001 	movt	r3, #1	; 0x1
  4f3ab4:	e79a2002 	ldr	r2, [sl, r2]
  4f3ab8:	e5922000 	ldr	r2, [r2]
  4f3abc:	e7920003 	ldr	r0, [r2, r3]
  4f3ac0:	eb00c2a0 	bl	524548 <_ZNK13StringManager9getStringEi>
  4f3ac4:	e1a03006 	mov	r3, r6
  4f3ac8:	e1a02007 	mov	r2, r7
  4f3acc:	e1a01000 	mov	r1, r0
  4f3ad0:	e1a00005 	mov	r0, r5
  4f3ad4:	ebf9f5cc 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4f3ad8:	ebfa73cb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f3adc:	e5903004 	ldr	r3, [r0, #4]
  4f3ae0:	e3530000 	cmp	r3, #0	; 0x0
  4f3ae4:	0a000003 	beq	4f3af8 <_ZN4Moto12UpdatePhysicEf+0x1a70>
  4f3ae8:	ebfa73c7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f3aec:	e1a01005 	mov	r1, r5
  4f3af0:	e5900004 	ldr	r0, [r0, #4]
  4f3af4:	eb0326f3 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  4f3af8:	edd47ad0 	flds	s15, [r4, #832]
  4f3afc:	eefd7ae7 	ftosizs	s15, s15
  4f3b00:	e51f316c 	ldr	r3, [pc, #-364]	; 4f399c <_ZN4Moto12UpdatePhysicEf+0x1914>
  4f3b04:	e79a0003 	ldr	r0, [sl, r3]
  4f3b08:	ee171a90 	fmrs	r1, s15
  4f3b0c:	ebfdac1b 	bl	45eb80 <_ZN18AchievementManager13recordStoppieEi>
  4f3b10:	eaffff95 	b	4f396c <_ZN4Moto12UpdatePhysicEf+0x18e4>
  4f3b14:	eebd7ac7 	ftosizs	s14, s14
  4f3b18:	e1a00009 	mov	r0, r9
  4f3b1c:	e28d6f63 	add	r6, sp, #396	; 0x18c
  4f3b20:	ee178a10 	fmrs	r8, s14
  4f3b24:	e0881088 	add	r1, r8, r8, lsl #1
  4f3b28:	ee071a10 	fmsr	s14, r1
  4f3b2c:	eeb87ac7 	fsitos	s14, s14
  4f3b30:	eec77a27 	fdivs	s15, s14, s15
  4f3b34:	eefd7ae7 	ftosizs	s15, s15
  4f3b38:	ee177a90 	fmrs	r7, s15
  4f3b3c:	ebff0ee2 	bl	4b76cc <_ZN6Player13getReputationEv>
  4f3b40:	e0801007 	add	r1, r0, r7
  4f3b44:	e1a00009 	mov	r0, r9
  4f3b48:	ebff0ee4 	bl	4b76e0 <_ZN6Player13setReputationEi>
  4f3b4c:	e51f21bc 	ldr	r2, [pc, #-444]	; 4f3998 <_ZN4Moto12UpdatePhysicEf+0x1910>
  4f3b50:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4f3b54:	e3031219 	movw	r1, #12825	; 0x3219
  4f3b58:	e3403001 	movt	r3, #1	; 0x1
  4f3b5c:	e79a2002 	ldr	r2, [sl, r2]
  4f3b60:	e5922000 	ldr	r2, [r2]
  4f3b64:	e7920003 	ldr	r0, [r2, r3]
  4f3b68:	eb00c276 	bl	524548 <_ZNK13StringManager9getStringEi>
  4f3b6c:	e1a03007 	mov	r3, r7
  4f3b70:	e1a02008 	mov	r2, r8
  4f3b74:	e1a01000 	mov	r1, r0
  4f3b78:	e1a00006 	mov	r0, r6
  4f3b7c:	ebf9f5a2 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4f3b80:	ebfa73a1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f3b84:	e5903004 	ldr	r3, [r0, #4]
  4f3b88:	e3530000 	cmp	r3, #0	; 0x0
  4f3b8c:	0a000003 	beq	4f3ba0 <_ZN4Moto12UpdatePhysicEf+0x1b18>
  4f3b90:	ebfa739d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f3b94:	e1a01006 	mov	r1, r6
  4f3b98:	e5900004 	ldr	r0, [r0, #4]
  4f3b9c:	eb0326c9 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  4f3ba0:	edd47acf 	flds	s15, [r4, #828]
  4f3ba4:	eefd7ae7 	ftosizs	s15, s15
  4f3ba8:	e51f3214 	ldr	r3, [pc, #-532]	; 4f399c <_ZN4Moto12UpdatePhysicEf+0x1914>
  4f3bac:	e79a0003 	ldr	r0, [sl, r3]
  4f3bb0:	ee171a90 	fmrs	r1, s15
  4f3bb4:	ebfdabee 	bl	45eb74 <_ZN18AchievementManager13recordWheelieEi>
  4f3bb8:	e59432e0 	ldr	r3, [r4, #736]
  4f3bbc:	eaffff60 	b	4f3944 <_ZN4Moto12UpdatePhysicEf+0x18bc>
  4f3bc0:	e1a00005 	mov	r0, r5
  4f3bc4:	eb00a49f 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4f3bc8:	eafffbd9 	b	4f2b34 <_ZN4Moto12UpdatePhysicEf+0xaac>
  4f3bcc:	e1a00005 	mov	r0, r5
  4f3bd0:	eb00a49c 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4f3bd4:	eafffb94 	b	4f2a2c <_ZN4Moto12UpdatePhysicEf+0x9a4>
  4f3bd8:	e1a00005 	mov	r0, r5
  4f3bdc:	eb00a499 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4f3be0:	eafffb83 	b	4f29f4 <_ZN4Moto12UpdatePhysicEf+0x96c>
  4f3be4:	ed947a26 	flds	s14, [r4, #152]
  4f3be8:	edd47ac7 	flds	s15, [r4, #796]
  4f3bec:	eeb47ae7 	fcmpes	s14, s15
  4f3bf0:	eef1fa10 	fmstat
  4f3bf4:	bafffacb 	blt	4f2728 <_ZN4Moto12UpdatePhysicEf+0x6a0>
  4f3bf8:	edd47a40 	flds	s15, [r4, #256]
  4f3bfc:	eef57a40 	fcmpzs	s15
  4f3c00:	eef1fa10 	fmstat
  4f3c04:	0a000155 	beq	4f4160 <_ZN4Moto12UpdatePhysicEf+0x20d8>
  4f3c08:	eeb59a40 	fcmpzs	s18
  4f3c0c:	eef1fa10 	fmstat
  4f3c10:	1a000152 	bne	4f4160 <_ZN4Moto12UpdatePhysicEf+0x20d8>
  4f3c14:	e5933004 	ldr	r3, [r3, #4]
  4f3c18:	e3a01001 	mov	r1, #1	; 0x1
  4f3c1c:	e1a00003 	mov	r0, r3
  4f3c20:	e5933000 	ldr	r3, [r3]
  4f3c24:	e1a0e00f 	mov	lr, pc
  4f3c28:	e593f054 	ldr	pc, [r3, #84]
  4f3c2c:	edd67a05 	flds	s15, [r6, #20]
  4f3c30:	ed967a04 	flds	s14, [r6, #16]
  4f3c34:	ee377a27 	fadds	s14, s14, s15
  4f3c38:	e1a00006 	mov	r0, r6
  4f3c3c:	e5963000 	ldr	r3, [r6]
  4f3c40:	eef67a00 	fconsts	s15, #96
  4f3c44:	ee676a27 	fmuls	s13, s14, s15
  4f3c48:	ee161a90 	fmrs	r1, s13
  4f3c4c:	e1a0e00f 	mov	lr, pc
  4f3c50:	e593f010 	ldr	pc, [r3, #16]
  4f3c54:	e5963000 	ldr	r3, [r6]
  4f3c58:	e1a00006 	mov	r0, r6
  4f3c5c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f3c60:	e1a0e00f 	mov	lr, pc
  4f3c64:	e593f04c 	ldr	pc, [r3, #76]
  4f3c68:	e59432e0 	ldr	r3, [r4, #736]
  4f3c6c:	e3a02001 	mov	r2, #1	; 0x1
  4f3c70:	e5c32008 	strb	r2, [r3, #8]
  4f3c74:	e59432e0 	ldr	r3, [r4, #736]
  4f3c78:	eafffac2 	b	4f2788 <_ZN4Moto12UpdatePhysicEf+0x700>
  4f3c7c:	e51f02e4 	ldr	r0, [pc, #-740]	; 4f39a0 <_ZN4Moto12UpdatePhysicEf+0x1918>
  4f3c80:	e3a010a6 	mov	r1, #166	; 0xa6
  4f3c84:	e51f22e8 	ldr	r2, [pc, #-744]	; 4f39a4 <_ZN4Moto12UpdatePhysicEf+0x191c>
  4f3c88:	e51f32e8 	ldr	r3, [pc, #-744]	; 4f39a8 <_ZN4Moto12UpdatePhysicEf+0x1920>
  4f3c8c:	e08f0000 	add	r0, pc, r0
  4f3c90:	e08f2002 	add	r2, pc, r2
  4f3c94:	e08f3003 	add	r3, pc, r3
  4f3c98:	ebf9f5b8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f3c9c:	e5963008 	ldr	r3, [r6, #8]
  4f3ca0:	eafffa8f 	b	4f26e4 <_ZN4Moto12UpdatePhysicEf+0x65c>
  4f3ca4:	e51f0300 	ldr	r0, [pc, #-768]	; 4f39ac <_ZN4Moto12UpdatePhysicEf+0x1924>
  4f3ca8:	e3a010a6 	mov	r1, #166	; 0xa6
  4f3cac:	e51f2304 	ldr	r2, [pc, #-772]	; 4f39b0 <_ZN4Moto12UpdatePhysicEf+0x1928>
  4f3cb0:	e51f3304 	ldr	r3, [pc, #-772]	; 4f39b4 <_ZN4Moto12UpdatePhysicEf+0x192c>
  4f3cb4:	e08f0000 	add	r0, pc, r0
  4f3cb8:	e08f2002 	add	r2, pc, r2
  4f3cbc:	e08f3003 	add	r3, pc, r3
  4f3cc0:	ebf9f5ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f3cc4:	e5963008 	ldr	r3, [r6, #8]
  4f3cc8:	eafffab4 	b	4f27a0 <_ZN4Moto12UpdatePhysicEf+0x718>
  4f3ccc:	e5943000 	ldr	r3, [r4]
  4f3cd0:	e28d00e4 	add	r0, sp, #228	; 0xe4
  4f3cd4:	e1a01004 	mov	r1, r4
  4f3cd8:	e59475dc 	ldr	r7, [r4, #1500]
  4f3cdc:	e59465d8 	ldr	r6, [r4, #1496]
  4f3ce0:	e1a0e00f 	mov	lr, pc
  4f3ce4:	e593f078 	ldr	pc, [r3, #120]
  4f3ce8:	ed947a52 	flds	s14, [r4, #328]
  4f3cec:	eddd7a3a 	flds	s15, [sp, #232]
  4f3cf0:	ee677a27 	fmuls	s15, s14, s15
  4f3cf4:	ed946a51 	flds	s12, [r4, #324]
  4f3cf8:	ed9d7a39 	flds	s14, [sp, #228]
  4f3cfc:	edd46a53 	flds	s13, [r4, #332]
  4f3d00:	ee467a07 	fmacs	s15, s12, s14
  4f3d04:	ed9d7a3b 	flds	s14, [sp, #236]
  4f3d08:	ee467a87 	fmacs	s15, s13, s14
  4f3d0c:	eef57ac0 	fcmpezs	s15
  4f3d10:	eef1fa10 	fmstat
  4f3d14:	5a000072 	bpl	4f3ee4 <_ZN4Moto12UpdatePhysicEf+0x1e5c>
  4f3d18:	e5d43834 	ldrb	r3, [r4, #2100]
  4f3d1c:	e3530000 	cmp	r3, #0	; 0x0
  4f3d20:	1a00006f 	bne	4f3ee4 <_ZN4Moto12UpdatePhysicEf+0x1e5c>
  4f3d24:	e5942838 	ldr	r2, [r4, #2104]
  4f3d28:	ee0a2a10 	fmsr	s20, r2
  4f3d2c:	eeb8aa4a 	fuitos	s20, s20
  4f3d30:	e59432e0 	ldr	r3, [r4, #736]
  4f3d34:	ed5f7ae1 	flds	s15, [pc, #-900]
  4f3d38:	e594202c 	ldr	r2, [r4, #44]
  4f3d3c:	e2831050 	add	r1, r3, #80	; 0x50
  4f3d40:	ed917a03 	flds	s14, [r1, #12]
  4f3d44:	eec76a27 	fdivs	s13, s14, s15
  4f3d48:	ed917a04 	flds	s14, [r1, #16]
  4f3d4c:	e3a01006 	mov	r1, #6	; 0x6
  4f3d50:	ee877a27 	fdivs	s14, s14, s15
  4f3d54:	edcd6a59 	fsts	s13, [sp, #356]
  4f3d58:	ed8d7a5a 	fsts	s14, [sp, #360]
  4f3d5c:	ed937a03 	flds	s14, [r3, #12]
  4f3d60:	edd36a04 	flds	s13, [r3, #16]
  4f3d64:	ee877a27 	fdivs	s14, s14, s15
  4f3d68:	e3a03000 	mov	r3, #0	; 0x0
  4f3d6c:	e5c434f4 	strb	r3, [r4, #1268]
  4f3d70:	eec67aa7 	fdivs	s15, s13, s15
  4f3d74:	ed8d7a12 	fsts	s14, [sp, #72]
  4f3d78:	edcd7a13 	fsts	s15, [sp, #76]
  4f3d7c:	e5920094 	ldr	r0, [r2, #148]
  4f3d80:	ebfb6fc4 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4f3d84:	e3500000 	cmp	r0, #0	; 0x0
  4f3d88:	1a000142 	bne	4f4298 <_ZN4Moto12UpdatePhysicEf+0x2210>
  4f3d8c:	e5d43350 	ldrb	r3, [r4, #848]
  4f3d90:	e3530000 	cmp	r3, #0	; 0x0
  4f3d94:	0a0000ac 	beq	4f404c <_ZN4Moto12UpdatePhysicEf+0x1fc4>
  4f3d98:	e5d4350c 	ldrb	r3, [r4, #1292]
  4f3d9c:	ed1f6afa 	flds	s12, [pc, #-1000]
  4f3da0:	ed5f6afa 	flds	s13, [pc, #-1000]
  4f3da4:	e2841e51 	add	r1, r4, #1296	; 0x510
  4f3da8:	e3530000 	cmp	r3, #0	; 0x0
  4f3dac:	ed917a00 	flds	s14, [r1]
  4f3db0:	e5943184 	ldr	r3, [r4, #388]
  4f3db4:	edd37a07 	flds	s15, [r3, #28]
  4f3db8:	1ef06a46 	fcpysne	s13, s12
  4f3dbc:	ed936a08 	flds	s12, [r3, #32]
  4f3dc0:	ed8d6a19 	fsts	s12, [sp, #100]
  4f3dc4:	e28d3f57 	add	r3, sp, #348	; 0x15c
  4f3dc8:	e28d0060 	add	r0, sp, #96	; 0x60
  4f3dcc:	e58d3000 	str	r3, [sp]
  4f3dd0:	edcd7a18 	fsts	s15, [sp, #96]
  4f3dd4:	eddf7aef 	flds	s15, [pc, #956]
  4f3dd8:	ee267a87 	fmuls	s14, s13, s14
  4f3ddc:	edcd7a58 	fsts	s15, [sp, #352]
  4f3de0:	edcd7a57 	fsts	s15, [sp, #348]
  4f3de4:	eeb76ac7 	fcvtds	d6, s14
  4f3de8:	ec532b16 	vmov	r2, r3, d6
  4f3dec:	eb0082f3 	bl	5149c0 <_ZN6glitch4core8vector2dIfE8rotateByEdRKS2_>
  4f3df0:	e5d4354e 	ldrb	r3, [r4, #1358]
  4f3df4:	ed9d9a18 	flds	s18, [sp, #96]
  4f3df8:	ed9d8a19 	flds	s16, [sp, #100]
  4f3dfc:	e3530000 	cmp	r3, #0	; 0x0
  4f3e00:	0a00014b 	beq	4f4334 <_ZN4Moto12UpdatePhysicEf+0x22ac>
  4f3e04:	eef67a00 	fconsts	s15, #96
  4f3e08:	ed947a26 	flds	s14, [r4, #152]
  4f3e0c:	eeb47ae7 	fcmpes	s14, s15
  4f3e10:	eef1fa10 	fmstat
  4f3e14:	da000146 	ble	4f4334 <_ZN4Moto12UpdatePhysicEf+0x22ac>
  4f3e18:	e59432e0 	ldr	r3, [r4, #736]
  4f3e1c:	eddf7ade 	flds	s15, [pc, #888]
  4f3e20:	e5941184 	ldr	r1, [r4, #388]
  4f3e24:	e28d0f5b 	add	r0, sp, #364	; 0x16c
  4f3e28:	e2833050 	add	r3, r3, #80	; 0x50
  4f3e2c:	edd36a04 	flds	s13, [r3, #16]
  4f3e30:	ed937a03 	flds	s14, [r3, #12]
  4f3e34:	ee877a27 	fdivs	s14, s14, s15
  4f3e38:	e28d2f55 	add	r2, sp, #340	; 0x154
  4f3e3c:	eec67aa7 	fdivs	s15, s13, s15
  4f3e40:	ed8d7a55 	fsts	s14, [sp, #340]
  4f3e44:	edcd7a56 	fsts	s15, [sp, #344]
  4f3e48:	ebfebe3d 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4f3e4c:	ed9d7a5c 	flds	s14, [sp, #368]
  4f3e50:	ee676a07 	fmuls	s13, s14, s14
  4f3e54:	eddd7a5b 	flds	s15, [sp, #364]
  4f3e58:	ee476aa7 	fmacs	s13, s15, s15
  4f3e5c:	eef16ae6 	fsqrts	s13, s13
  4f3e60:	eef56a40 	fcmpzs	s13
  4f3e64:	eef1fa10 	fmstat
  4f3e68:	1d9f6acc 	fldsne	s12, [pc, #816]
  4f3e6c:	1ec66a26 	fdivsne	s13, s12, s13
  4f3e70:	1e277a26 	fmulsne	s14, s14, s13
  4f3e74:	1e677aa6 	fmulsne	s15, s15, s13
  4f3e78:	eddf6ac9 	flds	s13, [pc, #804]
  4f3e7c:	ee686aa6 	fmuls	s13, s17, s13
  4f3e80:	e5940184 	ldr	r0, [r4, #388]
  4f3e84:	e28d1f53 	add	r1, sp, #332	; 0x14c
  4f3e88:	e28d2f59 	add	r2, sp, #356	; 0x164
  4f3e8c:	ee597a26 	fmscs	s15, s18, s13
  4f3e90:	ee187a26 	fmscs	s14, s16, s13
  4f3e94:	edcd7a53 	fsts	s15, [sp, #332]
  4f3e98:	ed8d7a54 	fsts	s14, [sp, #336]
  4f3e9c:	ebfebe36 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4f3ea0:	eef77a00 	fconsts	s15, #112
  4f3ea4:	e5d430fc 	ldrb	r3, [r4, #252]
  4f3ea8:	e2033001 	and	r3, r3, #1	; 0x1
  4f3eac:	edc47a40 	fsts	s15, [r4, #256]
  4f3eb0:	eafffa9d 	b	4f292c <_ZN4Moto12UpdatePhysicEf+0x8a4>
  4f3eb4:	eddf7abb 	flds	s15, [pc, #748]
  4f3eb8:	edc47a66 	fsts	s15, [r4, #408]
  4f3ebc:	eafffbb4 	b	4f2d94 <_ZN4Moto12UpdatePhysicEf+0xd0c>
  4f3ec0:	eeb76ae7 	fcvtds	d6, s15
  4f3ec4:	e30e3377 	movw	r3, #58231	; 0xe377
  4f3ec8:	e3a0220a 	mov	r2, #-1610612736	; 0xa0000000
  4f3ecc:	e3433ff9 	movt	r3, #16377	; 0x3ff9
  4f3ed0:	ec510b16 	vmov	r0, r1, d6
  4f3ed4:	ebf9f481 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  4f3ed8:	ec410b17 	vmov	d7, r0, r1
  4f3edc:	eef75bc7 	fcvtsd	s11, d7
  4f3ee0:	eafffd90 	b	4f3528 <_ZN4Moto12UpdatePhysicEf+0x14a0>
  4f3ee4:	ee057a90 	fmsr	s11, r7
  4f3ee8:	ee066a10 	fmsr	s12, r6
  4f3eec:	eeb87ae5 	fsitos	s14, s11
  4f3ef0:	eef87ac6 	fsitos	s15, s12
  4f3ef4:	eec77a27 	fdivs	s15, s14, s15
  4f3ef8:	ed9f7aab 	flds	s14, [pc, #684]
  4f3efc:	eef47ac7 	fcmpes	s15, s14
  4f3f00:	eef1fa10 	fmstat
  4f3f04:	cd94aa3d 	fldsgt	s20, [r4, #244]
  4f3f08:	ca000006 	bgt	4f3f28 <_ZN4Moto12UpdatePhysicEf+0x1ea0>
  4f3f0c:	ed9f7aa7 	flds	s14, [pc, #668]
  4f3f10:	eef47ac7 	fcmpes	s15, s14
  4f3f14:	eef1fa10 	fmstat
  4f3f18:	4dd47a3d 	fldsmi	s15, [r4, #244]
  4f3f1c:	5d947a3d 	fldspl	s14, [r4, #244]
  4f3f20:	ee27aa87 	fmuls	s20, s15, s14
  4f3f24:	ee3aaa0a 	fadds	s20, s20, s20
  4f3f28:	e5943518 	ldr	r3, [r4, #1304]
  4f3f2c:	e3130201 	tst	r3, #268435456	; 0x10000000
  4f3f30:	0affff7e 	beq	4f3d30 <_ZN4Moto12UpdatePhysicEf+0x1ca8>
  4f3f34:	e59f3280 	ldr	r3, [pc, #640]	; 4f41bc <_ZN4Moto12UpdatePhysicEf+0x2134>
  4f3f38:	e79a6003 	ldr	r6, [sl, r3]
  4f3f3c:	e5963000 	ldr	r3, [r6]
  4f3f40:	e1a00003 	mov	r0, r3
  4f3f44:	e5933000 	ldr	r3, [r3]
  4f3f48:	e1a0e00f 	mov	lr, pc
  4f3f4c:	e593f140 	ldr	pc, [r3, #320]
  4f3f50:	e3500000 	cmp	r0, #0	; 0x0
  4f3f54:	0affff75 	beq	4f3d30 <_ZN4Moto12UpdatePhysicEf+0x1ca8>
  4f3f58:	eeb77b00 	fconstd	d7, #112
  4f3f5c:	e2843e51 	add	r3, r4, #1296	; 0x510
  4f3f60:	ed935a00 	flds	s10, [r3]
  4f3f64:	ed9f6b89 	vldr	d6, [pc, #548]	; 4f4190 <_ZN4Moto12UpdatePhysicEf+0x2108>
  4f3f68:	e5963000 	ldr	r3, [r6]
  4f3f6c:	e28d70d8 	add	r7, sp, #216	; 0xd8
  4f3f70:	e28d60cc 	add	r6, sp, #204	; 0xcc
  4f3f74:	e1a00003 	mov	r0, r3
  4f3f78:	e5933000 	ldr	r3, [r3]
  4f3f7c:	eeb75ac5 	fcvtds	d5, s10
  4f3f80:	ee057b06 	fmacd	d7, d5, d6
  4f3f84:	eeb76aca 	fcvtds	d6, s20
  4f3f88:	ee26cb07 	fmuld	d12, d6, d7
  4f3f8c:	e1a0e00f 	mov	lr, pc
  4f3f90:	e593f140 	ldr	pc, [r3, #320]
  4f3f94:	eeb7cbcc 	fcvtsd	s24, d12
  4f3f98:	e1a03000 	mov	r3, r0
  4f3f9c:	e1a00007 	mov	r0, r7
  4f3fa0:	e1a01003 	mov	r1, r3
  4f3fa4:	e5933000 	ldr	r3, [r3]
  4f3fa8:	e1a0e00f 	mov	lr, pc
  4f3fac:	e593f06c 	ldr	pc, [r3, #108]
  4f3fb0:	e5943000 	ldr	r3, [r4]
  4f3fb4:	e1a00006 	mov	r0, r6
  4f3fb8:	e1a01004 	mov	r1, r4
  4f3fbc:	e1a0e00f 	mov	lr, pc
  4f3fc0:	e593f06c 	ldr	pc, [r3, #108]
  4f3fc4:	e1a01007 	mov	r1, r7
  4f3fc8:	e1a02006 	mov	r2, r6
  4f3fcc:	e28d0060 	add	r0, sp, #96	; 0x60
  4f3fd0:	ebfc0226 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4f3fd4:	e5943000 	ldr	r3, [r4]
  4f3fd8:	e28d00c0 	add	r0, sp, #192	; 0xc0
  4f3fdc:	e1a01004 	mov	r1, r4
  4f3fe0:	e1a0e00f 	mov	lr, pc
  4f3fe4:	e593f078 	ldr	pc, [r3, #120]
  4f3fe8:	eddd6a31 	flds	s13, [sp, #196]
  4f3fec:	eddd7a19 	flds	s15, [sp, #100]
  4f3ff0:	ee667aa7 	fmuls	s15, s13, s15
  4f3ff4:	ed9d6a30 	flds	s12, [sp, #192]
  4f3ff8:	eddd6a18 	flds	s13, [sp, #96]
  4f3ffc:	ee467a26 	fmacs	s15, s12, s13
  4f4000:	eddd6a1a 	flds	s13, [sp, #104]
  4f4004:	ed9d6a32 	flds	s12, [sp, #200]
  4f4008:	ee467a26 	fmacs	s15, s12, s13
  4f400c:	eddf6a68 	flds	s13, [pc, #416]
  4f4010:	eec77aa6 	fdivs	s15, s15, s13
  4f4014:	eeb77a00 	fconsts	s14, #112
  4f4018:	eef47ac7 	fcmpes	s15, s14
  4f401c:	eef1fa10 	fmstat
  4f4020:	cef07a47 	fcpysgt	s15, s14
  4f4024:	ca000003 	bgt	4f4038 <_ZN4Moto12UpdatePhysicEf+0x1fb0>
  4f4028:	eebf7a00 	fconsts	s14, #240
  4f402c:	eef47a47 	fcmps	s15, s14
  4f4030:	eef1fa10 	fmstat
  4f4034:	4ef07a47 	fcpysmi	s15, s14
  4f4038:	ee2caa27 	fmuls	s20, s24, s15
  4f403c:	eddf7a5d 	flds	s15, [pc, #372]
  4f4040:	ee0aca27 	fmacs	s24, s20, s15
  4f4044:	eeb0aa4c 	fcpys	s20, s24
  4f4048:	eaffff38 	b	4f3d30 <_ZN4Moto12UpdatePhysicEf+0x1ca8>
  4f404c:	ee388a08 	fadds	s16, s16, s16
  4f4050:	e594302c 	ldr	r3, [r4, #44]
  4f4054:	e3530000 	cmp	r3, #0	; 0x0
  4f4058:	ee2acac8 	fnmuls	s24, s21, s16
  4f405c:	ee6bbac8 	fnmuls	s23, s23, s16
  4f4060:	0a000058 	beq	4f41c8 <_ZN4Moto12UpdatePhysicEf+0x2140>
  4f4064:	e5d3202c 	ldrb	r2, [r3, #44]
  4f4068:	e3520000 	cmp	r2, #0	; 0x0
  4f406c:	1a000055 	bne	4f41c8 <_ZN4Moto12UpdatePhysicEf+0x2140>
  4f4070:	e59437d0 	ldr	r3, [r4, #2000]
  4f4074:	e3530000 	cmp	r3, #0	; 0x0
  4f4078:	da00000c 	ble	4f40b0 <_ZN4Moto12UpdatePhysicEf+0x2028>
  4f407c:	e59437dc 	ldr	r3, [r4, #2012]
  4f4080:	e5930000 	ldr	r0, [r3]
  4f4084:	e3500000 	cmp	r0, #0	; 0x0
  4f4088:	0a000008 	beq	4f40b0 <_ZN4Moto12UpdatePhysicEf+0x2028>
  4f408c:	e5903698 	ldr	r3, [r0, #1688]
  4f4090:	e3530000 	cmp	r3, #0	; 0x0
  4f4094:	0a000005 	beq	4f40b0 <_ZN4Moto12UpdatePhysicEf+0x2028>
  4f4098:	e59411b8 	ldr	r1, [r4, #440]
  4f409c:	eb027cb6 	bl	59337c <_ZN9Character13updateCatchUpEf>
  4f40a0:	ee070a90 	fmsr	s15, r0
  4f40a4:	eef57ac0 	fcmpezs	s15
  4f40a8:	eef1fa10 	fmstat
  4f40ac:	aa0000ce 	bge	4f43ec <_ZN4Moto12UpdatePhysicEf+0x2364>
  4f40b0:	e5943184 	ldr	r3, [r4, #388]
  4f40b4:	edd37a16 	flds	s15, [r3, #88]
  4f40b8:	ee67aaa7 	fmuls	s21, s15, s15
  4f40bc:	e1a00004 	mov	r0, r4
  4f40c0:	edd37a15 	flds	s15, [r3, #84]
  4f40c4:	ee47aaa7 	fmacs	s21, s15, s15
  4f40c8:	eb04e45a 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4f40cc:	ee080a10 	fmsr	s16, r0
  4f40d0:	e1a00004 	mov	r0, r4
  4f40d4:	eb04e457 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4f40d8:	ee060a90 	fmsr	s13, r0
  4f40dc:	ee687a26 	fmuls	s15, s16, s13
  4f40e0:	eef47aea 	fcmpes	s15, s21
  4f40e4:	eef1fa10 	fmstat
  4f40e8:	4a0000b3 	bmi	4f43bc <_ZN4Moto12UpdatePhysicEf+0x2334>
  4f40ec:	eef47a6a 	fcmps	s15, s21
  4f40f0:	eef1fa10 	fmstat
  4f40f4:	028d6f59 	addeq	r6, sp, #356	; 0x164
  4f40f8:	0a00000d 	beq	4f4134 <_ZN4Moto12UpdatePhysicEf+0x20ac>
  4f40fc:	edd47a26 	flds	s15, [r4, #152]
  4f4100:	eef47aca 	fcmpes	s15, s20
  4f4104:	e28d6f59 	add	r6, sp, #356	; 0x164
  4f4108:	e5940184 	ldr	r0, [r4, #388]
  4f410c:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  4f4110:	e1a02006 	mov	r2, r6
  4f4114:	eef1fa10 	fmstat
  4f4118:	5ddfba1e 	fldspl	s23, [pc, #120]
  4f411c:	5eb0ca6b 	fcpyspl	s24, s23
  4f4120:	ee3b9ac9 	fsubs	s18, s23, s18
  4f4124:	ee7c9a69 	fsubs	s19, s24, s19
  4f4128:	ed8d9a4f 	fsts	s18, [sp, #316]
  4f412c:	edcd9a50 	fsts	s19, [sp, #320]
  4f4130:	ebfebd91 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4f4134:	e1a01005 	mov	r1, r5
  4f4138:	e1a02006 	mov	r2, r6
  4f413c:	e5940184 	ldr	r0, [r4, #388]
  4f4140:	ebfebdb4 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4f4144:	e5940184 	ldr	r0, [r4, #388]
  4f4148:	e28d1f5f 	add	r1, sp, #380	; 0x17c
  4f414c:	e28d2048 	add	r2, sp, #72	; 0x48
  4f4150:	ebfebdb0 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4f4154:	e5d430fc 	ldrb	r3, [r4, #252]
  4f4158:	e2033001 	and	r3, r3, #1	; 0x1
  4f415c:	eafff9f2 	b	4f292c <_ZN4Moto12UpdatePhysicEf+0x8a4>
  4f4160:	e5942518 	ldr	r2, [r4, #1304]
  4f4164:	e3120002 	tst	r2, #2	; 0x2
  4f4168:	0afff96f 	beq	4f272c <_ZN4Moto12UpdatePhysicEf+0x6a4>
  4f416c:	e59422c4 	ldr	r2, [r4, #708]
  4f4170:	e3520001 	cmp	r2, #1	; 0x1
  4f4174:	1afff96c 	bne	4f272c <_ZN4Moto12UpdatePhysicEf+0x6a4>
  4f4178:	eafffea5 	b	4f3c14 <_ZN4Moto12UpdatePhysicEf+0x1b8c>
  4f417c:	e59422c4 	ldr	r2, [r4, #708]
  4f4180:	e3520001 	cmp	r2, #1	; 0x1
  4f4184:	1afffdd3 	bne	4f38d8 <_ZN4Moto12UpdatePhysicEf+0x1850>
  4f4188:	eafffd7f 	b	4f378c <_ZN4Moto12UpdatePhysicEf+0x1704>
  4f418c:	e320f000 	nop	{0}
  4f4190:	66666666 	.word	0x66666666
  4f4194:	bfe66666 	.word	0xbfe66666
  4f4198:	00000000 	.word	0x00000000
  4f419c:	42c80000 	.word	0x42c80000
  4f41a0:	447a0000 	.word	0x447a0000
  4f41a4:	459c4000 	.word	0x459c4000
  4f41a8:	80000000 	.word	0x80000000
  4f41ac:	3e99999a 	.word	0x3e99999a
  4f41b0:	3e19999a 	.word	0x3e19999a
  4f41b4:	458ca000 	.word	0x458ca000
  4f41b8:	3f2b851f 	.word	0x3f2b851f
  4f41bc:	00003748 	.word	0x00003748
  4f41c0:	c3160000 	.word	0xc3160000
  4f41c4:	00000000 	.word	0x00000000
  4f41c8:	e5932094 	ldr	r2, [r3, #148]
  4f41cc:	edd27a96 	flds	s15, [r2, #600]
  4f41d0:	edcd7a18 	fsts	s15, [sp, #96]
  4f41d4:	edd27a97 	flds	s15, [r2, #604]
  4f41d8:	edcd7a19 	fsts	s15, [sp, #100]
  4f41dc:	edd27a98 	flds	s15, [r2, #608]
  4f41e0:	eeb17a67 	fnegs	s14, s15
  4f41e4:	edcd7a1a 	fsts	s15, [sp, #104]
  4f41e8:	e5933094 	ldr	r3, [r3, #148]
  4f41ec:	edd37a0c 	flds	s15, [r3, #48]
  4f41f0:	eeb47ae7 	fcmpes	s14, s15
  4f41f4:	eef1fa10 	fmstat
  4f41f8:	da000005 	ble	4f4214 <_ZN4Moto12UpdatePhysicEf+0x218c>
  4f41fc:	edd37a0a 	flds	s15, [r3, #40]
  4f4200:	edcd7a18 	fsts	s15, [sp, #96]
  4f4204:	edd37a0b 	flds	s15, [r3, #44]
  4f4208:	edcd7a19 	fsts	s15, [sp, #100]
  4f420c:	edd37a0c 	flds	s15, [r3, #48]
  4f4210:	edcd7a1a 	fsts	s15, [sp, #104]
  4f4214:	e28d0060 	add	r0, sp, #96	; 0x60
  4f4218:	e5943184 	ldr	r3, [r4, #388]
  4f421c:	ed1f8a18 	flds	s16, [pc, #-96]
  4f4220:	ed939a16 	flds	s18, [r3, #88]
  4f4224:	edd39a15 	flds	s19, [r3, #84]
  4f4228:	ed8d8a1a 	fsts	s16, [sp, #104]
  4f422c:	ebfc0169 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f4230:	ed9d6a19 	flds	s12, [sp, #100]
  4f4234:	ee6c7a06 	fmuls	s15, s24, s12
  4f4238:	eddd6a18 	flds	s13, [sp, #96]
  4f423c:	ed9d7a1a 	flds	s14, [sp, #104]
  4f4240:	ee4b7aa6 	fmacs	s15, s23, s13
  4f4244:	ee277a08 	fmuls	s14, s14, s16
  4f4248:	ee777a87 	fadds	s15, s15, s14
  4f424c:	eef47ac8 	fcmpes	s15, s16
  4f4250:	eef1fa10 	fmstat
  4f4254:	4a000039 	bmi	4f4340 <_ZN4Moto12UpdatePhysicEf+0x22b8>
  4f4258:	ee667a09 	fmuls	s15, s12, s18
  4f425c:	ee467aa9 	fmacs	s15, s13, s19
  4f4260:	ee777a27 	fadds	s15, s14, s15
  4f4264:	eef47ac8 	fcmpes	s15, s16
  4f4268:	eef1fa10 	fmstat
  4f426c:	4a000033 	bmi	4f4340 <_ZN4Moto12UpdatePhysicEf+0x22b8>
  4f4270:	e5940184 	ldr	r0, [r4, #388]
  4f4274:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  4f4278:	e28d2f59 	add	r2, sp, #356	; 0x164
  4f427c:	edcdba4b 	fsts	s23, [sp, #300]
  4f4280:	ed8dca4c 	fsts	s24, [sp, #304]
  4f4284:	ebfebd3c 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4f4288:	e594302c 	ldr	r3, [r4, #44]
  4f428c:	e3a02000 	mov	r2, #0	; 0x0
  4f4290:	e5c3202c 	strb	r2, [r3, #44]
  4f4294:	eafffd76 	b	4f3874 <_ZN4Moto12UpdatePhysicEf+0x17ec>
  4f4298:	e5943000 	ldr	r3, [r4]
  4f429c:	e28d00b4 	add	r0, sp, #180	; 0xb4
  4f42a0:	e1a01004 	mov	r1, r4
  4f42a4:	e1a0e00f 	mov	lr, pc
  4f42a8:	e593f06c 	ldr	pc, [r3, #108]
  4f42ac:	eddd7a2f 	flds	s15, [sp, #188]
  4f42b0:	eef57ac0 	fcmpezs	s15
  4f42b4:	eef1fa10 	fmstat
  4f42b8:	5afffeb3 	bpl	4f3d8c <_ZN4Moto12UpdatePhysicEf+0x1d04>
  4f42bc:	ed1f7a41 	flds	s14, [pc, #-260]
  4f42c0:	eef47ac7 	fcmpes	s15, s14
  4f42c4:	e28d0f5b 	add	r0, sp, #364	; 0x16c
  4f42c8:	e5941184 	ldr	r1, [r4, #388]
  4f42cc:	e28d2f59 	add	r2, sp, #356	; 0x164
  4f42d0:	eef1fa10 	fmstat
  4f42d4:	43a03001 	movmi	r3, #1	; 0x1
  4f42d8:	45c434f4 	strbmi	r3, [r4, #1268]
  4f42dc:	5e87ca87 	fdivspl	s24, s15, s14
  4f42e0:	4eb7ca00 	fconstsmi	s24, #112
  4f42e4:	ebfebd16 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4f42e8:	eddd9a5c 	flds	s19, [sp, #368]
  4f42ec:	ed9d9a5b 	flds	s18, [sp, #364]
  4f42f0:	ee697aa9 	fmuls	s15, s19, s19
  4f42f4:	ee497a09 	fmacs	s15, s18, s18
  4f42f8:	eef17ae7 	fsqrts	s15, s15
  4f42fc:	eef57ac0 	fcmpezs	s15
  4f4300:	eef1fa10 	fmstat
  4f4304:	da000006 	ble	4f4324 <_ZN4Moto12UpdatePhysicEf+0x229c>
  4f4308:	ed947ac5 	flds	s14, [r4, #788]
  4f430c:	ee6c6a07 	fmuls	s13, s24, s14
  4f4310:	eeb17a04 	fconsts	s14, #20
  4f4314:	ee267a87 	fmuls	s14, s13, s14
  4f4318:	eec77a27 	fdivs	s15, s14, s15
  4f431c:	ee699aa7 	fmuls	s19, s19, s15
  4f4320:	ee299a27 	fmuls	s18, s18, s15
  4f4324:	eef77a00 	fconsts	s15, #112
  4f4328:	ee37cacc 	fsubs	s24, s15, s24
  4f432c:	ee2aaa0c 	fmuls	s20, s20, s24
  4f4330:	eafffe95 	b	4f3d8c <_ZN4Moto12UpdatePhysicEf+0x1d04>
  4f4334:	ed5f7a5e 	flds	s15, [pc, #-376]
  4f4338:	eeb07a67 	fcpys	s14, s15
  4f433c:	eafffecd 	b	4f3e78 <_ZN4Moto12UpdatePhysicEf+0x1df0>
  4f4340:	e5940184 	ldr	r0, [r4, #388]
  4f4344:	e3a05000 	mov	r5, #0	; 0x0
  4f4348:	e28d1f4d 	add	r1, sp, #308	; 0x134
  4f434c:	e58d5134 	str	r5, [sp, #308]
  4f4350:	e58d5138 	str	r5, [sp, #312]
  4f4354:	ebfcab08 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4f4358:	e5940184 	ldr	r0, [r4, #388]
  4f435c:	e1a01005 	mov	r1, r5
  4f4360:	ebfebce7 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4f4364:	e59432dc 	ldr	r3, [r4, #732]
  4f4368:	e3530000 	cmp	r3, #0	; 0x0
  4f436c:	da00000a 	ble	4f439c <_ZN4Moto12UpdatePhysicEf+0x2314>
  4f4370:	e3a03000 	mov	r3, #0	; 0x0
  4f4374:	ee075a90 	fmsr	s15, r5
  4f4378:	e1a02003 	mov	r2, r3
  4f437c:	e59412e0 	ldr	r1, [r4, #736]
  4f4380:	e2822001 	add	r2, r2, #1	; 0x1
  4f4384:	e0811003 	add	r1, r1, r3
  4f4388:	edc17a0c 	fsts	s15, [r1, #48]
  4f438c:	e59412dc 	ldr	r1, [r4, #732]
  4f4390:	e2833050 	add	r3, r3, #80	; 0x50
  4f4394:	e1510002 	cmp	r1, r2
  4f4398:	cafffff7 	bgt	4f437c <_ZN4Moto12UpdatePhysicEf+0x22f4>
  4f439c:	ed5f7a78 	flds	s15, [pc, #-480]
  4f43a0:	edc47a50 	fsts	s15, [r4, #320]
  4f43a4:	edc47a51 	fsts	s15, [r4, #324]
  4f43a8:	edc47a52 	fsts	s15, [r4, #328]
  4f43ac:	edc47a53 	fsts	s15, [r4, #332]
  4f43b0:	edc47a4e 	fsts	s15, [r4, #312]
  4f43b4:	edc47a4f 	fsts	s15, [r4, #316]
  4f43b8:	eaffffb2 	b	4f4288 <_ZN4Moto12UpdatePhysicEf+0x2200>
  4f43bc:	eec77aaa 	fdivs	s15, s15, s21
  4f43c0:	e5940184 	ldr	r0, [r4, #388]
  4f43c4:	edd06a16 	flds	s13, [r0, #88]
  4f43c8:	ed907a15 	flds	s14, [r0, #84]
  4f43cc:	e28d1f51 	add	r1, sp, #324	; 0x144
  4f43d0:	e28d6f59 	add	r6, sp, #356	; 0x164
  4f43d4:	ee277a87 	fmuls	s14, s15, s14
  4f43d8:	ee677aa6 	fmuls	s15, s15, s13
  4f43dc:	ed8d7a51 	fsts	s14, [sp, #324]
  4f43e0:	edcd7a52 	fsts	s15, [sp, #328]
  4f43e4:	ebfcaae4 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4f43e8:	eaffff51 	b	4f4134 <_ZN4Moto12UpdatePhysicEf+0x20ac>
  4f43ec:	e1a01000 	mov	r1, r0
  4f43f0:	e3a02001 	mov	r2, #1	; 0x1
  4f43f4:	e1a00004 	mov	r0, r4
  4f43f8:	eb04e387 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  4f43fc:	eaffff2b 	b	4f40b0 <_ZN4Moto12UpdatePhysicEf+0x2028>
  4f4400:	ebf9f189 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
