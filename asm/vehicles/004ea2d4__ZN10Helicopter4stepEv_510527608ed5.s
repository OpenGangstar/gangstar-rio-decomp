/* _ZN10Helicopter4stepEv
 * Helicopter::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28624
 * Address: 0x004ea2d4  Size: 0x348
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 28624
 * Status: analysis listing
 */

004ea2d4 <_ZN10Helicopter4stepEv>:
  4ea2d4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4ea2d8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4ea2dc:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  4ea2e0:	e1a04000 	mov	r4, r0
  4ea2e4:	ebfb87c2 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4ea2e8:	e3500000 	cmp	r0, #0	; 0x0
  4ea2ec:	0a0000ba 	beq	4ea5dc <_ZN10Helicopter4stepEv+0x308>
  4ea2f0:	e5942518 	ldr	r2, [r4, #1304]
  4ea2f4:	edd47a51 	flds	s15, [r4, #324]
  4ea2f8:	e5943184 	ldr	r3, [r4, #388]
  4ea2fc:	edc47a4e 	fsts	s15, [r4, #312]
  4ea300:	e3c2200f 	bic	r2, r2, #15	; 0xf
  4ea304:	edd47a52 	flds	s15, [r4, #328]
  4ea308:	e5842518 	str	r2, [r4, #1304]
  4ea30c:	edc47a4f 	fsts	s15, [r4, #316]
  4ea310:	edd47a53 	flds	s15, [r4, #332]
  4ea314:	edc47a50 	fsts	s15, [r4, #320]
  4ea318:	eddf7abc 	flds	s15, [pc, #752]
  4ea31c:	edd36a15 	flds	s13, [r3, #84]
  4ea320:	ed937a16 	flds	s14, [r3, #88]
  4ea324:	edc46a51 	fsts	s13, [r4, #324]
  4ea328:	ed847a52 	fsts	s14, [r4, #328]
  4ea32c:	ed937a14 	flds	s14, [r3, #80]
  4ea330:	ee677a27 	fmuls	s15, s14, s15
  4ea334:	ed9f7ab6 	flds	s14, [pc, #728]
  4ea338:	e1a00004 	mov	r0, r4
  4ea33c:	ee676a87 	fmuls	s13, s15, s14
  4ea340:	edc47ab4 	fsts	s15, [r4, #720]
  4ea344:	ee161a90 	fmrs	r1, s13
  4ea348:	eb04e7dc 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4ea34c:	e59422e0 	ldr	r2, [r4, #736]
  4ea350:	e28d007c 	add	r0, sp, #124	; 0x7c
  4ea354:	e2823050 	add	r3, r2, #80	; 0x50
  4ea358:	e28210f0 	add	r1, r2, #240	; 0xf0
  4ea35c:	edd36a03 	flds	s13, [r3, #12]
  4ea360:	edcd6a1f 	fsts	s13, [sp, #124]
  4ea364:	ed937a04 	flds	s14, [r3, #16]
  4ea368:	ed8d7a20 	fsts	s14, [sp, #128]
  4ea36c:	edd37a05 	flds	s15, [r3, #20]
  4ea370:	edcd7a21 	fsts	s15, [sp, #132]
  4ea374:	ed916a03 	flds	s12, [r1, #12]
  4ea378:	ee766ac6 	fsubs	s13, s13, s12
  4ea37c:	edcd6a1f 	fsts	s13, [sp, #124]
  4ea380:	edd16a04 	flds	s13, [r1, #16]
  4ea384:	ee377a66 	fsubs	s14, s14, s13
  4ea388:	ed8d7a20 	fsts	s14, [sp, #128]
  4ea38c:	ed917a05 	flds	s14, [r1, #20]
  4ea390:	ee777ac7 	fsubs	s15, s15, s14
  4ea394:	edcd7a21 	fsts	s15, [sp, #132]
  4ea398:	edd36a03 	flds	s13, [r3, #12]
  4ea39c:	edcd6a1c 	fsts	s13, [sp, #112]
  4ea3a0:	ed937a04 	flds	s14, [r3, #16]
  4ea3a4:	ed8d7a1d 	fsts	s14, [sp, #116]
  4ea3a8:	edd37a05 	flds	s15, [r3, #20]
  4ea3ac:	edcd7a1e 	fsts	s15, [sp, #120]
  4ea3b0:	ed926a03 	flds	s12, [r2, #12]
  4ea3b4:	ee766ac6 	fsubs	s13, s13, s12
  4ea3b8:	edcd6a1c 	fsts	s13, [sp, #112]
  4ea3bc:	edd26a04 	flds	s13, [r2, #16]
  4ea3c0:	ee377a66 	fsubs	s14, s14, s13
  4ea3c4:	ed8d7a1d 	fsts	s14, [sp, #116]
  4ea3c8:	ed927a05 	flds	s14, [r2, #20]
  4ea3cc:	ee777ac7 	fsubs	s15, s15, s14
  4ea3d0:	edcd7a1e 	fsts	s15, [sp, #120]
  4ea3d4:	ebfc28ff 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ea3d8:	e28d0070 	add	r0, sp, #112	; 0x70
  4ea3dc:	ebfc28fd 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ea3e0:	ed9d6a21 	flds	s12, [sp, #132]
  4ea3e4:	eddd5a1d 	flds	s11, [sp, #116]
  4ea3e8:	eddd4a1e 	flds	s9, [sp, #120]
  4ea3ec:	eddd3a20 	flds	s7, [sp, #128]
  4ea3f0:	ed9d5a1f 	flds	s10, [sp, #124]
  4ea3f4:	ed9d4a1c 	flds	s8, [sp, #112]
  4ea3f8:	ee647aa3 	fmuls	s15, s9, s7
  4ea3fc:	e28d0064 	add	r0, sp, #100	; 0x64
  4ea400:	ee267a04 	fmuls	s14, s12, s8
  4ea404:	ee656a85 	fmuls	s13, s11, s10
  4ea408:	ee557a86 	fmscs	s15, s11, s12
  4ea40c:	ee536a84 	fmscs	s13, s7, s8
  4ea410:	edcd7a19 	fsts	s15, [sp, #100]
  4ea414:	ee147a85 	fmscs	s14, s9, s10
  4ea418:	edcd6a1b 	fsts	s13, [sp, #108]
  4ea41c:	ed8d7a1a 	fsts	s14, [sp, #104]
  4ea420:	ebfc28ec 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ea424:	e28d0058 	add	r0, sp, #88	; 0x58
  4ea428:	e1a01004 	mov	r1, r4
  4ea42c:	e5943000 	ldr	r3, [r4]
  4ea430:	e1a0e00f 	mov	lr, pc
  4ea434:	e593f06c 	ldr	pc, [r3, #108]
  4ea438:	ed947a67 	flds	s14, [r4, #412]
  4ea43c:	e59430e0 	ldr	r3, [r4, #224]
  4ea440:	eddd7a16 	flds	s15, [sp, #88]
  4ea444:	edcd7a13 	fsts	s15, [sp, #76]
  4ea448:	eddd7a17 	flds	s15, [sp, #92]
  4ea44c:	edcd7a14 	fsts	s15, [sp, #80]
  4ea450:	eef07a08 	fconsts	s15, #8
  4ea454:	e1a00003 	mov	r0, r3
  4ea458:	e28d104c 	add	r1, sp, #76	; 0x4c
  4ea45c:	ee777a27 	fadds	s15, s14, s15
  4ea460:	edcd7a15 	fsts	s15, [sp, #84]
  4ea464:	e5933000 	ldr	r3, [r3]
  4ea468:	e1a0e00f 	mov	lr, pc
  4ea46c:	e593f0a8 	ldr	pc, [r3, #168]
  4ea470:	e594302c 	ldr	r3, [r4, #44]
  4ea474:	eddf7a67 	flds	s15, [pc, #412]
  4ea478:	e5932094 	ldr	r2, [r3, #148]
  4ea47c:	ed927a0b 	flds	s14, [r2, #44]
  4ea480:	ee277a27 	fmuls	s14, s14, s15
  4ea484:	edd26a0a 	flds	s13, [r2, #40]
  4ea488:	ed926a0c 	flds	s12, [r2, #48]
  4ea48c:	edcd7a09 	fsts	s15, [sp, #36]
  4ea490:	edcd7a0a 	fsts	s15, [sp, #40]
  4ea494:	edcd7a0b 	fsts	s15, [sp, #44]
  4ea498:	edcd7a05 	fsts	s15, [sp, #20]
  4ea49c:	edcd7a06 	fsts	s15, [sp, #24]
  4ea4a0:	edcd7a07 	fsts	s15, [sp, #28]
  4ea4a4:	ee067aa7 	fmacs	s14, s13, s15
  4ea4a8:	eeff6a00 	fconsts	s13, #240
  4ea4ac:	ee366a07 	fadds	s12, s12, s14
  4ea4b0:	eeb77a00 	fconsts	s14, #112
  4ea4b4:	eeb46ae6 	fcmpes	s12, s13
  4ea4b8:	ed8d7a0c 	fsts	s14, [sp, #48]
  4ea4bc:	ed8d7a08 	fsts	s14, [sp, #32]
  4ea4c0:	eef1fa10 	fmstat
  4ea4c4:	9a000047 	bls	4ea5e8 <_ZN10Helicopter4stepEv+0x314>
  4ea4c8:	edcd7a0e 	fsts	s15, [sp, #56]
  4ea4cc:	ed8d7a0f 	fsts	s14, [sp, #60]
  4ea4d0:	edcd7a0d 	fsts	s15, [sp, #52]
  4ea4d4:	e5932094 	ldr	r2, [r3, #148]
  4ea4d8:	e28d7014 	add	r7, sp, #20	; 0x14
  4ea4dc:	e28d1034 	add	r1, sp, #52	; 0x34
  4ea4e0:	e1a00007 	mov	r0, r7
  4ea4e4:	e2822028 	add	r2, r2, #40	; 0x28
  4ea4e8:	ebfa7b97 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4ea4ec:	ed947ab4 	flds	s14, [r4, #720]
  4ea4f0:	eddf7a47 	flds	s15, [pc, #284]
  4ea4f4:	ee277a27 	fmuls	s14, s14, s15
  4ea4f8:	ed9f9a46 	flds	s18, [pc, #280]
  4ea4fc:	e28d5004 	add	r5, sp, #4	; 0x4
  4ea500:	eef67a00 	fconsts	s15, #96
  4ea504:	ee278a27 	fmuls	s16, s14, s15
  4ea508:	ee180a10 	fmrs	r0, s16
  4ea50c:	ebfa1b4d 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4ea510:	ee080a90 	fmsr	s17, r0
  4ea514:	ee180a10 	fmrs	r0, s16
  4ea518:	ebfa1a5d 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4ea51c:	ee288a89 	fmuls	s16, s17, s18
  4ea520:	e59460e0 	ldr	r6, [r4, #224]
  4ea524:	edcd8a0b 	fsts	s17, [sp, #44]
  4ea528:	e1a01007 	mov	r1, r7
  4ea52c:	e28d2024 	add	r2, sp, #36	; 0x24
  4ea530:	ed8d8a0a 	fsts	s16, [sp, #40]
  4ea534:	ed8d8a09 	fsts	s16, [sp, #36]
  4ea538:	e58d0030 	str	r0, [sp, #48]
  4ea53c:	e1a00005 	mov	r0, r5
  4ea540:	e5963000 	ldr	r3, [r6]
  4ea544:	e59370a0 	ldr	r7, [r3, #160]
  4ea548:	ebfee2f1 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4ea54c:	e1a00006 	mov	r0, r6
  4ea550:	e1a01005 	mov	r1, r5
  4ea554:	e12fff37 	blx	r7
  4ea558:	e59432dc 	ldr	r3, [r4, #732]
  4ea55c:	e3530000 	cmp	r3, #0	; 0x0
  4ea560:	da000009 	ble	4ea58c <_ZN10Helicopter4stepEv+0x2b8>
  4ea564:	e3a03000 	mov	r3, #0	; 0x0
  4ea568:	e1a02003 	mov	r2, r3
  4ea56c:	e59412e0 	ldr	r1, [r4, #736]
  4ea570:	e2822001 	add	r2, r2, #1	; 0x1
  4ea574:	e0811003 	add	r1, r1, r3
  4ea578:	ed819a09 	fsts	s18, [r1, #36]
  4ea57c:	e59412dc 	ldr	r1, [r4, #732]
  4ea580:	e2833050 	add	r3, r3, #80	; 0x50
  4ea584:	e1510002 	cmp	r1, r2
  4ea588:	cafffff7 	bgt	4ea56c <_ZN10Helicopter4stepEv+0x298>
  4ea58c:	e5943024 	ldr	r3, [r4, #36]
  4ea590:	e3530000 	cmp	r3, #0	; 0x0
  4ea594:	0a000009 	beq	4ea5c0 <_ZN10Helicopter4stepEv+0x2ec>
  4ea598:	e594209c 	ldr	r2, [r4, #156]
  4ea59c:	e3520000 	cmp	r2, #0	; 0x0
  4ea5a0:	0a000006 	beq	4ea5c0 <_ZN10Helicopter4stepEv+0x2ec>
  4ea5a4:	e1a00003 	mov	r0, r3
  4ea5a8:	e5933000 	ldr	r3, [r3]
  4ea5ac:	e1a0e00f 	mov	lr, pc
  4ea5b0:	e593f050 	ldr	pc, [r3, #80]
  4ea5b4:	e1a01000 	mov	r1, r0
  4ea5b8:	e28400a0 	add	r0, r4, #160	; 0xa0
  4ea5bc:	ebfbe6f3 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4ea5c0:	eddf7a14 	flds	s15, [pc, #80]
  4ea5c4:	ee173a90 	fmrs	r3, s15
  4ea5c8:	e584352c 	str	r3, [r4, #1324]
  4ea5cc:	e5843510 	str	r3, [r4, #1296]
  4ea5d0:	e584382c 	str	r3, [r4, #2092]
  4ea5d4:	e5843830 	str	r3, [r4, #2096]
  4ea5d8:	e5843524 	str	r3, [r4, #1316]
  4ea5dc:	e28dd08c 	add	sp, sp, #140	; 0x8c
  4ea5e0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4ea5e4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4ea5e8:	e28d7014 	add	r7, sp, #20	; 0x14
  4ea5ec:	e3001fdb 	movw	r1, #4059	; 0xfdb
  4ea5f0:	e34c1049 	movt	r1, #49225	; 0xc049
  4ea5f4:	e1a00007 	mov	r0, r7
  4ea5f8:	e28d2040 	add	r2, sp, #64	; 0x40
  4ea5fc:	edcd7a11 	fsts	s15, [sp, #68]
  4ea600:	ed8d7a12 	fsts	s14, [sp, #72]
  4ea604:	edcd7a10 	fsts	s15, [sp, #64]
  4ea608:	ebfee399 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4ea60c:	eaffffb6 	b	4ea4ec <_ZN10Helicopter4stepEv+0x218>
  4ea610:	42652ee0 	.word	0x42652ee0
  4ea614:	3c8efa35 	.word	0x3c8efa35
  4ea618:	00000000 	.word	0x00000000
