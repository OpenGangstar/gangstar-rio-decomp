/* _ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf
 * Vehicle::getCollisionRect(glitch::core::vector3d<float>*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7633
 * Address: 0x006271f0  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7633
 * Status: analysis listing
 */

006271f0 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>:
  6271f0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6271f4:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  6271f8:	e24dd018 	sub	sp, sp, #24	; 0x18
  6271fc:	ee082a10 	fmsr	s16, r2
  627200:	e1a04001 	mov	r4, r1
  627204:	e1a08000 	mov	r8, r0
  627208:	ebf693f9 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  62720c:	e3500000 	cmp	r0, #0	; 0x0
  627210:	0a000096 	beq	627470 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x280>
  627214:	e5980184 	ldr	r0, [r8, #388]
  627218:	e5903078 	ldr	r3, [r0, #120]
  62721c:	e3530000 	cmp	r3, #0	; 0x0
  627220:	0a00003c 	beq	627318 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x128>
  627224:	eddf7a94 	flds	s15, [pc, #592]
  627228:	ea000002 	b	627238 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x48>
  62722c:	e593301c 	ldr	r3, [r3, #28]
  627230:	e3530000 	cmp	r3, #0	; 0x0
  627234:	0a000037 	beq	627318 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x128>
  627238:	e5932024 	ldr	r2, [r3, #36]
  62723c:	e5921004 	ldr	r1, [r2, #4]
  627240:	e3510001 	cmp	r1, #1	; 0x1
  627244:	1afffff8 	bne	62722c <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x3c>
  627248:	e5d3103a 	ldrb	r1, [r3, #58]
  62724c:	e3510000 	cmp	r1, #0	; 0x0
  627250:	1afffff5 	bne	62722c <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x3c>
  627254:	ed906a03 	flds	s12, [r0, #12]
  627258:	eeb03a46 	fcpys	s6, s12
  62725c:	edd05a05 	flds	s11, [r0, #20]
  627260:	edd23a0b 	flds	s7, [r2, #44]
  627264:	ed905a04 	flds	s10, [r0, #16]
  627268:	edd04a06 	flds	s9, [r0, #24]
  62726c:	edd29a05 	flds	s19, [r2, #20]
  627270:	ed922a07 	flds	s4, [r2, #28]
  627274:	ee053aa3 	fmacs	s6, s11, s7
  627278:	ed929a09 	flds	s18, [r2, #36]
  62727c:	edd06a08 	flds	s13, [r0, #32]
  627280:	ed907a07 	flds	s14, [r0, #28]
  627284:	edd28a0c 	flds	s17, [r2, #48]
  627288:	ed920a06 	flds	s0, [r2, #24]
  62728c:	edd20a08 	flds	s1, [r2, #32]
  627290:	ed921a0a 	flds	s2, [r2, #40]
  627294:	e593301c 	ldr	r3, [r3, #28]
  627298:	e3530000 	cmp	r3, #0	; 0x0
  62729c:	eeb04a45 	fcpys	s8, s10
  6272a0:	eef02a45 	fcpys	s5, s10
  6272a4:	ee044aa3 	fmacs	s8, s9, s7
  6272a8:	eef03a43 	fcpys	s7, s6
  6272ac:	eeb03a45 	fcpys	s6, s10
  6272b0:	ee442a82 	fmacs	s5, s9, s4
  6272b4:	ee043a89 	fmacs	s6, s9, s18
  6272b8:	ee095aa4 	fmacs	s10, s19, s9
  6272bc:	eef04a46 	fcpys	s9, s12
  6272c0:	eef01a46 	fcpys	s3, s12
  6272c4:	ee454a82 	fmacs	s9, s11, s4
  6272c8:	ee451aa9 	fmacs	s3, s11, s19
  6272cc:	ee056a89 	fmacs	s12, s11, s18
  6272d0:	eeb02a64 	fcpys	s4, s9
  6272d4:	ee064aa8 	fmacs	s8, s13, s17
  6272d8:	ee473a28 	fmacs	s7, s14, s17
  6272dc:	ee471a00 	fmacs	s3, s14, s0
  6272e0:	ee462aa0 	fmacs	s5, s13, s1
  6272e4:	ee063a81 	fmacs	s6, s13, s2
  6272e8:	ee005a26 	fmacs	s10, s0, s13
  6272ec:	ee072a20 	fmacs	s4, s14, s1
  6272f0:	ee076a01 	fmacs	s12, s14, s2
  6272f4:	ee618aa7 	fmuls	s17, s3, s15
  6272f8:	ee259a27 	fmuls	s18, s10, s15
  6272fc:	ee629a27 	fmuls	s19, s4, s15
  627300:	ee22aaa7 	fmuls	s20, s5, s15
  627304:	ee66aa27 	fmuls	s21, s12, s15
  627308:	ee23ba27 	fmuls	s22, s6, s15
  62730c:	ee63baa7 	fmuls	s23, s7, s15
  627310:	ee24ca27 	fmuls	s24, s8, s15
  627314:	1affffc7 	bne	627238 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x48>
  627318:	edc48a00 	fsts	s17, [r4]
  62731c:	ed849a01 	fsts	s18, [r4, #4]
  627320:	edc49a03 	fsts	s19, [r4, #12]
  627324:	eddf7a55 	flds	s15, [pc, #340]
  627328:	e284700c 	add	r7, r4, #12	; 0xc
  62732c:	edc47a02 	fsts	s15, [r4, #8]
  627330:	e2846018 	add	r6, r4, #24	; 0x18
  627334:	edc77a02 	fsts	s15, [r7, #8]
  627338:	ed87aa01 	fsts	s20, [r7, #4]
  62733c:	e2845024 	add	r5, r4, #36	; 0x24
  627340:	edc4aa06 	fsts	s21, [r4, #24]
  627344:	e28d000c 	add	r0, sp, #12	; 0xc
  627348:	edc67a02 	fsts	s15, [r6, #8]
  62734c:	ed86ba01 	fsts	s22, [r6, #4]
  627350:	e1a01008 	mov	r1, r8
  627354:	edc4ba09 	fsts	s23, [r4, #36]
  627358:	edc57a02 	fsts	s15, [r5, #8]
  62735c:	ed85ca01 	fsts	s24, [r5, #4]
  627360:	ebf6992f 	bl	3cd824 <_ZNK11LevelObject8GetRightEv>
  627364:	e1a01008 	mov	r1, r8
  627368:	e1a0000d 	mov	r0, sp
  62736c:	ebf6994e 	bl	3cd8ac <_ZNK11LevelObject8GetFrontEv>
  627370:	ed9d7a00 	flds	s14, [sp]
  627374:	ed9d6a02 	flds	s12, [sp, #8]
  627378:	ee686a07 	fmuls	s13, s16, s14
  62737c:	ed9d7a01 	flds	s14, [sp, #4]
  627380:	ed944a01 	flds	s8, [r4, #4]
  627384:	edd44a02 	flds	s9, [r4, #8]
  627388:	ed943a00 	flds	s6, [r4]
  62738c:	edd43a03 	flds	s7, [r4, #12]
  627390:	ee287a07 	fmuls	s14, s16, s14
  627394:	ee286a06 	fmuls	s12, s16, s12
  627398:	eef07a08 	fconsts	s15, #8
  62739c:	ee265aa7 	fmuls	s10, s13, s15
  6273a0:	ee675a27 	fmuls	s11, s14, s15
  6273a4:	ed9d7a03 	flds	s14, [sp, #12]
  6273a8:	ee266a27 	fmuls	s12, s12, s15
  6273ac:	eddd7a05 	flds	s15, [sp, #20]
  6273b0:	ee686a07 	fmuls	s13, s16, s14
  6273b4:	ed9d7a04 	flds	s14, [sp, #16]
  6273b8:	ee687a27 	fmuls	s15, s16, s15
  6273bc:	ee287a07 	fmuls	s14, s16, s14
  6273c0:	ee354a84 	fadds	s8, s11, s8
  6273c4:	ee764a24 	fadds	s9, s12, s9
  6273c8:	ee353a03 	fadds	s6, s10, s6
  6273cc:	ee344a07 	fadds	s8, s8, s14
  6273d0:	ee744aa7 	fadds	s9, s9, s15
  6273d4:	ed844a01 	fsts	s8, [r4, #4]
  6273d8:	ee333a26 	fadds	s6, s6, s13
  6273dc:	edc44a02 	fsts	s9, [r4, #8]
  6273e0:	ed843a00 	fsts	s6, [r4]
  6273e4:	ee753a23 	fadds	s7, s10, s7
  6273e8:	ed974a01 	flds	s8, [r7, #4]
  6273ec:	edd74a02 	flds	s9, [r7, #8]
  6273f0:	ee354a84 	fadds	s8, s11, s8
  6273f4:	ee764a24 	fadds	s9, s12, s9
  6273f8:	ee733ae6 	fsubs	s7, s7, s13
  6273fc:	ee344a47 	fsubs	s8, s8, s14
  627400:	edc43a03 	fsts	s7, [r4, #12]
  627404:	ee744ae7 	fsubs	s9, s9, s15
  627408:	ed874a01 	fsts	s8, [r7, #4]
  62740c:	edc74a02 	fsts	s9, [r7, #8]
  627410:	edd43a06 	flds	s7, [r4, #24]
  627414:	ed964a01 	flds	s8, [r6, #4]
  627418:	edd64a02 	flds	s9, [r6, #8]
  62741c:	ee733ac5 	fsubs	s7, s7, s10
  627420:	ee344a65 	fsubs	s8, s8, s11
  627424:	ee744ac6 	fsubs	s9, s9, s12
  627428:	ee344a47 	fsubs	s8, s8, s14
  62742c:	ee744ae7 	fsubs	s9, s9, s15
  627430:	ee733ae6 	fsubs	s7, s7, s13
  627434:	edc43a06 	fsts	s7, [r4, #24]
  627438:	ed864a01 	fsts	s8, [r6, #4]
  62743c:	edc64a02 	fsts	s9, [r6, #8]
  627440:	edd44a09 	flds	s9, [r4, #36]
  627444:	ed954a01 	flds	s8, [r5, #4]
  627448:	ee345ac5 	fsubs	s10, s9, s10
  62744c:	edd54a02 	flds	s9, [r5, #8]
  627450:	ee745a65 	fsubs	s11, s8, s11
  627454:	ee346ac6 	fsubs	s12, s9, s12
  627458:	ee756a26 	fadds	s13, s10, s13
  62745c:	ee357a87 	fadds	s14, s11, s14
  627460:	edc46a09 	fsts	s13, [r4, #36]
  627464:	ee767a27 	fadds	s15, s12, s15
  627468:	ed857a01 	fsts	s14, [r5, #4]
  62746c:	edc57a02 	fsts	s15, [r5, #8]
  627470:	e28dd018 	add	sp, sp, #24	; 0x18
  627474:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  627478:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62747c:	42c80000 	.word	0x42c80000
  627480:	00000000 	.word	0x00000000
