/* _ZN8Airplane10stepPhysicEv
 * Airplane::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34478
 * Address: 0x004d31b0  Size: 0xc98
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 34478
 * Status: analysis listing
 */

004d31b0 <_ZN8Airplane10stepPhysicEv>:
  4d31b0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4d31b4:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4d31b8:	e5903024 	ldr	r3, [r0, #36]
  4d31bc:	e59f53fc 	ldr	r5, [pc, #1020]	; 4d35c0 <_ZN8Airplane10stepPhysicEv+0x410>
  4d31c0:	e24dde12 	sub	sp, sp, #288	; 0x120
  4d31c4:	e3530000 	cmp	r3, #0	; 0x0
  4d31c8:	e1a04000 	mov	r4, r0
  4d31cc:	e08f5005 	add	r5, pc, r5
  4d31d0:	0a0002e1 	beq	4d3d5c <_ZN8Airplane10stepPhysicEv+0xbac>
  4d31d4:	e1a00003 	mov	r0, r3
  4d31d8:	e5933000 	ldr	r3, [r3]
  4d31dc:	e1a0e00f 	mov	lr, pc
  4d31e0:	e593f050 	ldr	pc, [r3, #80]
  4d31e4:	ed946a5f 	flds	s12, [r4, #380]
  4d31e8:	edd46a5e 	flds	s13, [r4, #376]
  4d31ec:	ed947a60 	flds	s14, [r4, #384]
  4d31f0:	e59432e0 	ldr	r3, [r4, #736]
  4d31f4:	eddf5af8 	flds	s11, [pc, #992]
  4d31f8:	e59422dc 	ldr	r2, [r4, #732]
  4d31fc:	e5941184 	ldr	r1, [r4, #388]
  4d3200:	e3520000 	cmp	r2, #0	; 0x0
  4d3204:	d3a08000 	movle	r8, #0	; 0x0
  4d3208:	edd07a04 	flds	s15, [r0, #16]
  4d320c:	ee667a27 	fmuls	s15, s12, s15
  4d3210:	edd04a00 	flds	s9, [r0]
  4d3214:	ed905a08 	flds	s10, [r0, #32]
  4d3218:	ee467aa4 	fmacs	s15, s13, s9
  4d321c:	ee477a05 	fmacs	s15, s14, s10
  4d3220:	edc47a45 	fsts	s15, [r4, #276]
  4d3224:	edd07a05 	flds	s15, [r0, #20]
  4d3228:	ee667a27 	fmuls	s15, s12, s15
  4d322c:	edd04a01 	flds	s9, [r0, #4]
  4d3230:	ed905a09 	flds	s10, [r0, #36]
  4d3234:	ee467aa4 	fmacs	s15, s13, s9
  4d3238:	ee477a05 	fmacs	s15, s14, s10
  4d323c:	edc47a46 	fsts	s15, [r4, #280]
  4d3240:	edd07a06 	flds	s15, [r0, #24]
  4d3244:	ee667a27 	fmuls	s15, s12, s15
  4d3248:	ed905a02 	flds	s10, [r0, #8]
  4d324c:	ed906a0a 	flds	s12, [r0, #40]
  4d3250:	ee467a85 	fmacs	s15, s13, s10
  4d3254:	ee477a06 	fmacs	s15, s14, s12
  4d3258:	edc47a47 	fsts	s15, [r4, #284]
  4d325c:	ed937a19 	flds	s14, [r3, #100]
  4d3260:	ed935a05 	flds	s10, [r3, #20]
  4d3264:	ee355a07 	fadds	s10, s10, s14
  4d3268:	edd34a2d 	flds	s9, [r3, #180]
  4d326c:	edd36a41 	flds	s13, [r3, #260]
  4d3270:	ed916a03 	flds	s12, [r1, #12]
  4d3274:	ed917a04 	flds	s14, [r1, #16]
  4d3278:	ee355a24 	fadds	s10, s10, s9
  4d327c:	ee042a90 	fmsr	s9, r2
  4d3280:	ee355a26 	fadds	s10, s10, s13
  4d3284:	eef86ae4 	fsitos	s13, s9
  4d3288:	eec56a26 	fdivs	s13, s10, s13
  4d328c:	ee266a25 	fmuls	s12, s12, s11
  4d3290:	ee277a25 	fmuls	s14, s14, s11
  4d3294:	ed8d6a45 	fsts	s12, [sp, #276]
  4d3298:	ee767ae7 	fsubs	s15, s13, s15
  4d329c:	ed8d7a46 	fsts	s14, [sp, #280]
  4d32a0:	edcd7a47 	fsts	s15, [sp, #284]
  4d32a4:	da000018 	ble	4d330c <_ZN8Airplane10stepPhysicEv+0x15c>
  4d32a8:	e3a06000 	mov	r6, #0	; 0x0
  4d32ac:	e28daf42 	add	sl, sp, #264	; 0x108
  4d32b0:	e1a07006 	mov	r7, r6
  4d32b4:	e1a08006 	mov	r8, r6
  4d32b8:	ea000000 	b	4d32c0 <_ZN8Airplane10stepPhysicEv+0x110>
  4d32bc:	e59432e0 	ldr	r3, [r4, #736]
  4d32c0:	e594002c 	ldr	r0, [r4, #44]
  4d32c4:	e1a0100a 	mov	r1, sl
  4d32c8:	e0833006 	add	r3, r3, r6
  4d32cc:	edd37a03 	flds	s15, [r3, #12]
  4d32d0:	edcd7a42 	fsts	s15, [sp, #264]
  4d32d4:	edd37a04 	flds	s15, [r3, #16]
  4d32d8:	edcd7a43 	fsts	s15, [sp, #268]
  4d32dc:	ed938a05 	flds	s16, [r3, #20]
  4d32e0:	ed8d8a44 	fsts	s16, [sp, #272]
  4d32e4:	ebfc107a 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4d32e8:	e59432dc 	ldr	r3, [r4, #732]
  4d32ec:	e2877001 	add	r7, r7, #1	; 0x1
  4d32f0:	e2866050 	add	r6, r6, #80	; 0x50
  4d32f4:	ee060a10 	fmsr	s12, r0
  4d32f8:	eeb46a48 	fcmps	s12, s16
  4d32fc:	eef1fa10 	fmstat
  4d3300:	a3a08001 	movge	r8, #1	; 0x1
  4d3304:	e1530007 	cmp	r3, r7
  4d3308:	caffffeb 	bgt	4d32bc <_ZN8Airplane10stepPhysicEv+0x10c>
  4d330c:	edd47a52 	flds	s15, [r4, #328]
  4d3310:	ee677aa7 	fmuls	s15, s15, s15
  4d3314:	edd46a51 	flds	s13, [r4, #324]
  4d3318:	ed947a53 	flds	s14, [r4, #332]
  4d331c:	e2842e82 	add	r2, r4, #2080	; 0x820
  4d3320:	e282200c 	add	r2, r2, #12	; 0xc
  4d3324:	ed926a00 	flds	s12, [r2]
  4d3328:	ee467aa6 	fmacs	s15, s13, s13
  4d332c:	ee477a07 	fmacs	s15, s14, s14
  4d3330:	eef17ae7 	fsqrts	s15, s15
  4d3334:	ee878a86 	fdivs	s16, s15, s12
  4d3338:	eef77a00 	fconsts	s15, #112
  4d333c:	eeb48ae7 	fcmpes	s16, s15
  4d3340:	eef1fa10 	fmstat
  4d3344:	ceb08a67 	fcpysgt	s16, s15
  4d3348:	ca000003 	bgt	4d335c <_ZN8Airplane10stepPhysicEv+0x1ac>
  4d334c:	eeb58a40 	fcmpzs	s16
  4d3350:	eddf7aa4 	flds	s15, [pc, #656]
  4d3354:	eef1fa10 	fmstat
  4d3358:	4eb08a67 	fcpysmi	s16, s15
  4d335c:	e1a00004 	mov	r0, r4
  4d3360:	eb055782 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4d3364:	e3500000 	cmp	r0, #0	; 0x0
  4d3368:	0a0000a0 	beq	4d35f0 <_ZN8Airplane10stepPhysicEv+0x440>
  4d336c:	e3580000 	cmp	r8, #0	; 0x0
  4d3370:	1a00009e 	bne	4d35f0 <_ZN8Airplane10stepPhysicEv+0x440>
  4d3374:	e59412dc 	ldr	r1, [r4, #732]
  4d3378:	e2842e83 	add	r2, r4, #2096	; 0x830
  4d337c:	e2843e83 	add	r3, r4, #2096	; 0x830
  4d3380:	edd44ab5 	flds	s9, [r4, #724]
  4d3384:	e3510000 	cmp	r1, #0	; 0x0
  4d3388:	edd37a00 	flds	s15, [r3]
  4d338c:	e2822004 	add	r2, r2, #4	; 0x4
  4d3390:	e5943184 	ldr	r3, [r4, #388]
  4d3394:	eef06a64 	fcpys	s13, s9
  4d3398:	ed934a15 	flds	s8, [r3, #84]
  4d339c:	ed929a00 	flds	s18, [r2]
  4d33a0:	ed936a16 	flds	s12, [r3, #88]
  4d33a4:	ee28aa27 	fmuls	s20, s16, s15
  4d33a8:	da000289 	ble	4d3dd4 <_ZN8Airplane10stepPhysicEv+0xc24>
  4d33ac:	e59422e0 	ldr	r2, [r4, #736]
  4d33b0:	e3a03000 	mov	r3, #0	; 0x0
  4d33b4:	eddf7a8b 	flds	s15, [pc, #556]
  4d33b8:	e2833001 	add	r3, r3, #1	; 0x1
  4d33bc:	ed927a0c 	flds	s14, [r2, #48]
  4d33c0:	e1530001 	cmp	r3, r1
  4d33c4:	ee777a87 	fadds	s15, s15, s14
  4d33c8:	e2822050 	add	r2, r2, #80	; 0x50
  4d33cc:	1afffff9 	bne	4d33b8 <_ZN8Airplane10stepPhysicEv+0x208>
  4d33d0:	e2842e81 	add	r2, r4, #2064	; 0x810
  4d33d4:	ee071a10 	fmsr	s14, r1
  4d33d8:	e282200c 	add	r2, r2, #12	; 0xc
  4d33dc:	eef85ac7 	fsitos	s11, s14
  4d33e0:	ed927a00 	flds	s14, [r2]
  4d33e4:	e59f21d8 	ldr	r2, [pc, #472]	; 4d35c4 <_ZN8Airplane10stepPhysicEv+0x414>
  4d33e8:	e5d43960 	ldrb	r3, [r4, #2400]
  4d33ec:	ed8d6a43 	fsts	s12, [sp, #268]
  4d33f0:	ed9f6a7d 	flds	s12, [pc, #500]
  4d33f4:	eddf9a7b 	flds	s19, [pc, #492]
  4d33f8:	e7952002 	ldr	r2, [r5, r2]
  4d33fc:	ed925a00 	flds	s10, [r2]
  4d3400:	e3530000 	cmp	r3, #0	; 0x0
  4d3404:	ed8d4a42 	fsts	s8, [sp, #264]
  4d3408:	edcd9a44 	fsts	s19, [sp, #272]
  4d340c:	ee256a06 	fmuls	s12, s10, s12
  4d3410:	eec78aa5 	fdivs	s17, s15, s11
  4d3414:	ee268a07 	fmuls	s16, s12, s14
  4d3418:	0a0001d8 	beq	4d3b80 <_ZN8Airplane10stepPhysicEv+0x9d0>
  4d341c:	ee796a24 	fadds	s13, s18, s9
  4d3420:	e59f31a0 	ldr	r3, [pc, #416]	; 4d35c8 <_ZN8Airplane10stepPhysicEv+0x418>
  4d3424:	e7953003 	ldr	r3, [r5, r3]
  4d3428:	edd35a00 	flds	s11, [r3]
  4d342c:	ee797a09 	fadds	s15, s18, s18
  4d3430:	ee866aa7 	fdivs	s12, s13, s15
  4d3434:	eddf6a5f 	flds	s13, [pc, #380]
  4d3438:	eef77a00 	fconsts	s15, #112
  4d343c:	eeb46ae7 	fcmpes	s12, s15
  4d3440:	ee656aa6 	fmuls	s13, s11, s13
  4d3444:	eef1fa10 	fmstat
  4d3448:	ca000003 	bgt	4d345c <_ZN8Airplane10stepPhysicEv+0x2ac>
  4d344c:	ee777ae6 	fsubs	s15, s15, s13
  4d3450:	eeb46ae7 	fcmpes	s12, s15
  4d3454:	eef1fa10 	fmstat
  4d3458:	5ef07a46 	fcpyspl	s15, s12
  4d345c:	ee766aa7 	fadds	s13, s13, s15
  4d3460:	ee464a88 	fmacs	s9, s13, s16
  4d3464:	eef06a64 	fcpys	s13, s9
  4d3468:	eef46ac9 	fcmpes	s13, s18
  4d346c:	eef1fa10 	fmstat
  4d3470:	cef06a49 	fcpysgt	s13, s18
  4d3474:	ca000003 	bgt	4d3488 <_ZN8Airplane10stepPhysicEv+0x2d8>
  4d3478:	eeb19a49 	fnegs	s18, s18
  4d347c:	eeb49a66 	fcmps	s18, s13
  4d3480:	eef1fa10 	fmstat
  4d3484:	cef06a49 	fcpysgt	s13, s18
  4d3488:	eeb78a00 	fconsts	s16, #112
  4d348c:	ee161a90 	fmrs	r1, s13
  4d3490:	e2842e51 	add	r2, r4, #1296	; 0x510
  4d3494:	ed926a00 	flds	s12, [r2]
  4d3498:	edc46ab5 	fsts	s13, [r4, #724]
  4d349c:	e5d4350c 	ldrb	r3, [r4, #1292]
  4d34a0:	edd47ab6 	flds	s15, [r4, #728]
  4d34a4:	e28d6074 	add	r6, sp, #116	; 0x74
  4d34a8:	e3530000 	cmp	r3, #0	; 0x0
  4d34ac:	eddf8a4d 	flds	s17, [pc, #308]
  4d34b0:	e1a00006 	mov	r0, r6
  4d34b4:	ee183a90 	fmrs	r3, s17
  4d34b8:	ed9f9a4b 	flds	s18, [pc, #300]
  4d34bc:	eeff6a00 	fconsts	s13, #240
  4d34c0:	0ef06a48 	fcpyseq	s13, s16
  4d34c4:	ee666a86 	fmuls	s13, s13, s12
  4d34c8:	eef04a67 	fcpys	s9, s15
  4d34cc:	ee564a8a 	fmscs	s9, s13, s20
  4d34d0:	ee477a24 	fmacs	s15, s14, s9
  4d34d4:	ee172a90 	fmrs	r2, s15
  4d34d8:	edc47ab6 	fsts	s15, [r4, #728]
  4d34dc:	eeb0aa64 	fcpys	s20, s9
  4d34e0:	ebff3dfa 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4d34e4:	ed8d8a1c 	fsts	s16, [sp, #112]
  4d34e8:	edcd8a19 	fsts	s17, [sp, #100]
  4d34ec:	edcd8a1a 	fsts	s17, [sp, #104]
  4d34f0:	edcd8a1b 	fsts	s17, [sp, #108]
  4d34f4:	eddf7a30 	flds	s15, [pc, #192]
  4d34f8:	e5943184 	ldr	r3, [r4, #388]
  4d34fc:	ed937a14 	flds	s14, [r3, #80]
  4d3500:	ee677a27 	fmuls	s15, s14, s15
  4d3504:	e1a00004 	mov	r0, r4
  4d3508:	ee276a89 	fmuls	s12, s15, s18
  4d350c:	edc47ab4 	fsts	s15, [r4, #720]
  4d3510:	ee161a10 	fmrs	r1, s12
  4d3514:	eb054369 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4d3518:	edd47ab4 	flds	s15, [r4, #720]
  4d351c:	ee277a89 	fmuls	s14, s15, s18
  4d3520:	eef67a00 	fconsts	s15, #96
  4d3524:	ee278a27 	fmuls	s16, s14, s15
  4d3528:	ee180a10 	fmrs	r0, s16
  4d352c:	ebfa7745 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d3530:	ee090a10 	fmsr	s18, r0
  4d3534:	ee180a10 	fmrs	r0, s16
  4d3538:	ebfa7655 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d353c:	ee298a28 	fmuls	s16, s18, s17
  4d3540:	e5947024 	ldr	r7, [r4, #36]
  4d3544:	ed8d9a1b 	fsts	s18, [sp, #108]
  4d3548:	e3570000 	cmp	r7, #0	; 0x0
  4d354c:	ed8d8a1a 	fsts	s16, [sp, #104]
  4d3550:	ed8d8a19 	fsts	s16, [sp, #100]
  4d3554:	e58d0070 	str	r0, [sp, #112]
  4d3558:	0a000209 	beq	4d3d84 <_ZN8Airplane10stepPhysicEv+0xbd4>
  4d355c:	e5973000 	ldr	r3, [r7]
  4d3560:	e28d8054 	add	r8, sp, #84	; 0x54
  4d3564:	e1a02006 	mov	r2, r6
  4d3568:	e1a00008 	mov	r0, r8
  4d356c:	e28d1064 	add	r1, sp, #100	; 0x64
  4d3570:	e59360a0 	ldr	r6, [r3, #160]
  4d3574:	ebff3ee6 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d3578:	e1a00007 	mov	r0, r7
  4d357c:	e1a01008 	mov	r1, r8
  4d3580:	e12fff36 	blx	r6
  4d3584:	e5943024 	ldr	r3, [r4, #36]
  4d3588:	e3530000 	cmp	r3, #0	; 0x0
  4d358c:	1a000134 	bne	4d3a64 <_ZN8Airplane10stepPhysicEv+0x8b4>
  4d3590:	e59f0034 	ldr	r0, [pc, #52]	; 4d35cc <_ZN8Airplane10stepPhysicEv+0x41c>
  4d3594:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3598:	e59f2030 	ldr	r2, [pc, #48]	; 4d35d0 <_ZN8Airplane10stepPhysicEv+0x420>
  4d359c:	e59f3030 	ldr	r3, [pc, #48]	; 4d35d4 <_ZN8Airplane10stepPhysicEv+0x424>
  4d35a0:	e08f0000 	add	r0, pc, r0
  4d35a4:	e08f2002 	add	r2, pc, r2
  4d35a8:	e08f3003 	add	r3, pc, r3
  4d35ac:	ebfa7773 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d35b0:	e5943024 	ldr	r3, [r4, #36]
  4d35b4:	ea00012a 	b	4d3a64 <_ZN8Airplane10stepPhysicEv+0x8b4>
  4d35b8:	3c23d70a 	.word	0x3c23d70a
  4d35bc:	42652ee0 	.word	0x42652ee0
  4d35c0:	009b22d8 	.word	0x009b22d8
  4d35c4:	00004270 	.word	0x00004270
  4d35c8:	00000b5c 	.word	0x00000b5c
  4d35cc:	008567f4 	.word	0x008567f4
  4d35d0:	008714dc 	.word	0x008714dc
  4d35d4:	00856828 	.word	0x00856828
  4d35d8:	00003748 	.word	0x00003748
  4d35dc:	42c80000 	.word	0x42c80000
  4d35e0:	3f733333 	.word	0x3f733333
  4d35e4:	447a0000 	.word	0x447a0000
  4d35e8:	00000000 	.word	0x00000000
  4d35ec:	3c8efa35 	.word	0x3c8efa35
  4d35f0:	edd47a25 	flds	s15, [r4, #148]
  4d35f4:	eef57ac0 	fcmpezs	s15
  4d35f8:	eef1fa10 	fmstat
  4d35fc:	5a000003 	bpl	4d3610 <_ZN8Airplane10stepPhysicEv+0x460>
  4d3600:	eef77a00 	fconsts	s15, #112
  4d3604:	eeb48a67 	fcmps	s16, s15
  4d3608:	eef1fa10 	fmstat
  4d360c:	0affff58 	beq	4d3374 <_ZN8Airplane10stepPhysicEv+0x1c4>
  4d3610:	e59462e0 	ldr	r6, [r4, #736]
  4d3614:	edd66a03 	flds	s13, [r6, #12]
  4d3618:	ed967a04 	flds	s14, [r6, #16]
  4d361c:	edd67a05 	flds	s15, [r6, #20]
  4d3620:	e286a050 	add	sl, r6, #80	; 0x50
  4d3624:	edda5a04 	flds	s11, [sl, #16]
  4d3628:	ed9a6a03 	flds	s12, [sl, #12]
  4d362c:	ee357a87 	fadds	s14, s11, s14
  4d3630:	e3a01101 	mov	r1, #1073741824	; 0x40000000
  4d3634:	e28d00fc 	add	r0, sp, #252	; 0xfc
  4d3638:	e28670a0 	add	r7, r6, #160	; 0xa0
  4d363c:	e28680f0 	add	r8, r6, #240	; 0xf0
  4d3640:	e28d90cc 	add	r9, sp, #204	; 0xcc
  4d3644:	ee366a26 	fadds	s12, s12, s13
  4d3648:	edda6a05 	flds	s13, [sl, #20]
  4d364c:	ed8d7a40 	fsts	s14, [sp, #256]
  4d3650:	ee767aa7 	fadds	s15, s13, s15
  4d3654:	ed8d6a3f 	fsts	s12, [sp, #252]
  4d3658:	edcd7a41 	fsts	s15, [sp, #260]
  4d365c:	eb0105a7 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4d3660:	edd86a03 	flds	s13, [r8, #12]
  4d3664:	edd85a05 	flds	s11, [r8, #20]
  4d3668:	edd77a04 	flds	s15, [r7, #16]
  4d366c:	ed986a04 	flds	s12, [r8, #16]
  4d3670:	ed977a05 	flds	s14, [r7, #20]
  4d3674:	ee366a27 	fadds	s12, s12, s15
  4d3678:	edd77a03 	flds	s15, [r7, #12]
  4d367c:	e3a01101 	mov	r1, #1073741824	; 0x40000000
  4d3680:	e28d00f0 	add	r0, sp, #240	; 0xf0
  4d3684:	ee357a87 	fadds	s14, s11, s14
  4d3688:	ed8d6a3d 	fsts	s12, [sp, #244]
  4d368c:	ee767aa7 	fadds	s15, s13, s15
  4d3690:	ed8d7a3e 	fsts	s14, [sp, #248]
  4d3694:	edcd7a3c 	fsts	s15, [sp, #240]
  4d3698:	eb010598 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4d369c:	ed9d7a3f 	flds	s14, [sp, #252]
  4d36a0:	eddd7a3c 	flds	s15, [sp, #240]
  4d36a4:	ee777a67 	fsubs	s15, s14, s15
  4d36a8:	eddd6a40 	flds	s13, [sp, #256]
  4d36ac:	ed9d7a3d 	flds	s14, [sp, #244]
  4d36b0:	e3a01101 	mov	r1, #1073741824	; 0x40000000
  4d36b4:	e28d00d8 	add	r0, sp, #216	; 0xd8
  4d36b8:	edcd7a42 	fsts	s15, [sp, #264]
  4d36bc:	ee367ac7 	fsubs	s14, s13, s14
  4d36c0:	eddd7a3e 	flds	s15, [sp, #248]
  4d36c4:	eddd6a41 	flds	s13, [sp, #260]
  4d36c8:	ee767ae7 	fsubs	s15, s13, s15
  4d36cc:	ed8d7a43 	fsts	s14, [sp, #268]
  4d36d0:	edcd7a44 	fsts	s15, [sp, #272]
  4d36d4:	edda6a05 	flds	s13, [sl, #20]
  4d36d8:	edd87a03 	flds	s15, [r8, #12]
  4d36dc:	edda5a04 	flds	s11, [sl, #16]
  4d36e0:	ed9a6a03 	flds	s12, [sl, #12]
  4d36e4:	ed987a04 	flds	s14, [r8, #16]
  4d36e8:	ee366a27 	fadds	s12, s12, s15
  4d36ec:	edd87a05 	flds	s15, [r8, #20]
  4d36f0:	ee357a87 	fadds	s14, s11, s14
  4d36f4:	ed8d6a36 	fsts	s12, [sp, #216]
  4d36f8:	ee767aa7 	fadds	s15, s13, s15
  4d36fc:	ed8d7a37 	fsts	s14, [sp, #220]
  4d3700:	edcd7a38 	fsts	s15, [sp, #224]
  4d3704:	eb01057d 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4d3708:	ed964a03 	flds	s8, [r6, #12]
  4d370c:	edd64a05 	flds	s9, [r6, #20]
  4d3710:	edd77a05 	flds	s15, [r7, #20]
  4d3714:	edd65a04 	flds	s11, [r6, #16]
  4d3718:	edd76a04 	flds	s13, [r7, #16]
  4d371c:	ee744aa7 	fadds	s9, s9, s15
  4d3720:	ed975a03 	flds	s10, [r7, #12]
  4d3724:	ed9d7a36 	flds	s14, [sp, #216]
  4d3728:	eddd7a37 	flds	s15, [sp, #220]
  4d372c:	ed9d6a38 	flds	s12, [sp, #224]
  4d3730:	e28d0f42 	add	r0, sp, #264	; 0x108
  4d3734:	ee345a05 	fadds	s10, s8, s10
  4d3738:	ee755aa6 	fadds	s11, s11, s13
  4d373c:	eef66a00 	fconsts	s13, #96
  4d3740:	ee046ae6 	fnmacs	s12, s9, s13
  4d3744:	ee057a66 	fnmacs	s14, s10, s13
  4d3748:	ed8d6a3b 	fsts	s12, [sp, #236]
  4d374c:	ee457ae6 	fnmacs	s15, s11, s13
  4d3750:	ed8d7a39 	fsts	s14, [sp, #228]
  4d3754:	edcd7a3a 	fsts	s15, [sp, #232]
  4d3758:	ebfc841e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d375c:	e28d00e4 	add	r0, sp, #228	; 0xe4
  4d3760:	ebfc841c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d3764:	eddd5a3a 	flds	s11, [sp, #232]
  4d3768:	ed9d6a44 	flds	s12, [sp, #272]
  4d376c:	eddd4a3b 	flds	s9, [sp, #236]
  4d3770:	eddd3a43 	flds	s7, [sp, #268]
  4d3774:	ed9d5a42 	flds	s10, [sp, #264]
  4d3778:	ed9d4a39 	flds	s8, [sp, #228]
  4d377c:	ee647aa3 	fmuls	s15, s9, s7
  4d3780:	e1a00009 	mov	r0, r9
  4d3784:	ee656a85 	fmuls	s13, s11, s10
  4d3788:	ee267a04 	fmuls	s14, s12, s8
  4d378c:	ee557a86 	fmscs	s15, s11, s12
  4d3790:	ee147a85 	fmscs	s14, s9, s10
  4d3794:	edcd7a33 	fsts	s15, [sp, #204]
  4d3798:	ee536a84 	fmscs	s13, s7, s8
  4d379c:	ed8d7a34 	fsts	s14, [sp, #208]
  4d37a0:	edcd6a35 	fsts	s13, [sp, #212]
  4d37a4:	ebfc840b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d37a8:	e28d00c0 	add	r0, sp, #192	; 0xc0
  4d37ac:	e1a01004 	mov	r1, r4
  4d37b0:	e5943000 	ldr	r3, [r4]
  4d37b4:	e5946184 	ldr	r6, [r4, #388]
  4d37b8:	e1a0e00f 	mov	lr, pc
  4d37bc:	e593f06c 	ldr	pc, [r3, #108]
  4d37c0:	ed5f7a7b 	flds	s15, [pc, #-492]
  4d37c4:	ed9d7a32 	flds	s14, [sp, #200]
  4d37c8:	eec74a27 	fdivs	s9, s14, s15
  4d37cc:	e1a02009 	mov	r2, r9
  4d37d0:	e1a00006 	mov	r0, r6
  4d37d4:	ee141a90 	fmrs	r1, s9
  4d37d8:	eb1259c2 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4d37dc:	ed9d7a44 	flds	s14, [sp, #272]
  4d37e0:	eebd7ac7 	ftosizs	s14, s14
  4d37e4:	ed5f7a83 	flds	s15, [pc, #-524]
  4d37e8:	ee172a10 	fmrs	r2, s14
  4d37ec:	e3520000 	cmp	r2, #0	; 0x0
  4d37f0:	b2622000 	rsblt	r2, r2, #0	; 0x0
  4d37f4:	ee072a10 	fmsr	s14, r2
  4d37f8:	eeb87ac7 	fsitos	s14, s14
  4d37fc:	eeb47ae7 	fcmpes	s14, s15
  4d3800:	eef1fa10 	fmstat
  4d3804:	da00000b 	ble	4d3838 <_ZN8Airplane10stepPhysicEv+0x688>
  4d3808:	e59422e0 	ldr	r2, [r4, #736]
  4d380c:	e3a03000 	mov	r3, #0	; 0x0
  4d3810:	ed5f7a8d 	flds	s15, [pc, #-564]
  4d3814:	e5c23034 	strb	r3, [r2, #52]
  4d3818:	e59422e0 	ldr	r2, [r4, #736]
  4d381c:	e5c23084 	strb	r3, [r2, #132]
  4d3820:	e59422e0 	ldr	r2, [r4, #736]
  4d3824:	e5c230d4 	strb	r3, [r2, #212]
  4d3828:	e59422e0 	ldr	r2, [r4, #736]
  4d382c:	e5c23124 	strb	r3, [r2, #292]
  4d3830:	ee172a90 	fmrs	r2, s15
  4d3834:	e58426d4 	str	r2, [r4, #1748]
  4d3838:	e28d0064 	add	r0, sp, #100	; 0x64
  4d383c:	ed5f7a97 	flds	s15, [pc, #-604]
  4d3840:	ed9d7a42 	flds	s14, [sp, #264]
  4d3844:	edcd7a1f 	fsts	s15, [sp, #124]
  4d3848:	edcd7a1b 	fsts	s15, [sp, #108]
  4d384c:	ed8d7a19 	fsts	s14, [sp, #100]
  4d3850:	ed9d7a43 	flds	s14, [sp, #268]
  4d3854:	ed8d7a1a 	fsts	s14, [sp, #104]
  4d3858:	ed9d7a39 	flds	s14, [sp, #228]
  4d385c:	ed8d7a1d 	fsts	s14, [sp, #116]
  4d3860:	ed9d7a3a 	flds	s14, [sp, #232]
  4d3864:	ed8d7a1e 	fsts	s14, [sp, #120]
  4d3868:	ebfc83da 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d386c:	e28d0074 	add	r0, sp, #116	; 0x74
  4d3870:	ebfc83d8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d3874:	eddd6a1a 	flds	s13, [sp, #104]
  4d3878:	eddd7a43 	flds	s15, [sp, #268]
  4d387c:	ee667aa7 	fmuls	s15, s13, s15
  4d3880:	ed9d6a19 	flds	s12, [sp, #100]
  4d3884:	eddd6a42 	flds	s13, [sp, #264]
  4d3888:	ee467a26 	fmacs	s15, s12, s13
  4d388c:	eddd6a44 	flds	s13, [sp, #272]
  4d3890:	ed9d6a1b 	flds	s12, [sp, #108]
  4d3894:	ee467a26 	fmacs	s15, s12, s13
  4d3898:	eeb77a00 	fconsts	s14, #112
  4d389c:	eef47ac7 	fcmpes	s15, s14
  4d38a0:	eef1fa10 	fmstat
  4d38a4:	cef07a47 	fcpysgt	s15, s14
  4d38a8:	ca000003 	bgt	4d38bc <_ZN8Airplane10stepPhysicEv+0x70c>
  4d38ac:	eebf7a00 	fconsts	s14, #240
  4d38b0:	eef47a47 	fcmps	s15, s14
  4d38b4:	eef1fa10 	fmstat
  4d38b8:	4ef07a47 	fcpysmi	s15, s14
  4d38bc:	ee170a90 	fmrs	r0, s15
  4d38c0:	ebfa7483 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4d38c4:	eddd5a1e 	flds	s11, [sp, #120]
  4d38c8:	eddd7a3a 	flds	s15, [sp, #232]
  4d38cc:	ee657aa7 	fmuls	s15, s11, s15
  4d38d0:	ed9d5a1d 	flds	s10, [sp, #116]
  4d38d4:	eddd5a39 	flds	s11, [sp, #228]
  4d38d8:	ed9d6a1f 	flds	s12, [sp, #124]
  4d38dc:	eddd6a3b 	flds	s13, [sp, #236]
  4d38e0:	ee457a25 	fmacs	s15, s10, s11
  4d38e4:	e58402d4 	str	r0, [r4, #724]
  4d38e8:	ee467a26 	fmacs	s15, s12, s13
  4d38ec:	eeb77a00 	fconsts	s14, #112
  4d38f0:	eef47ac7 	fcmpes	s15, s14
  4d38f4:	eef1fa10 	fmstat
  4d38f8:	cef07a47 	fcpysgt	s15, s14
  4d38fc:	da00009a 	ble	4d3b6c <_ZN8Airplane10stepPhysicEv+0x9bc>
  4d3900:	ee170a90 	fmrs	r0, s15
  4d3904:	eef78a00 	fconsts	s17, #112
  4d3908:	ebfa7471 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4d390c:	eddd7a43 	flds	s15, [sp, #268]
  4d3910:	ed1f7acc 	flds	s14, [pc, #-816]
  4d3914:	eddd6a42 	flds	s13, [sp, #264]
  4d3918:	e28d7044 	add	r7, sp, #68	; 0x44
  4d391c:	e28d20b4 	add	r2, sp, #180	; 0xb4
  4d3920:	e28d6034 	add	r6, sp, #52	; 0x34
  4d3924:	ed1f8ad1 	flds	s16, [pc, #-836]
  4d3928:	e28d9024 	add	r9, sp, #36	; 0x24
  4d392c:	ee677a87 	fmuls	s15, s15, s14
  4d3930:	ee467a87 	fmacs	s15, s13, s14
  4d3934:	e58402d8 	str	r0, [r4, #728]
  4d3938:	ed9d7a44 	flds	s14, [sp, #272]
  4d393c:	ee777a87 	fadds	s15, s15, s14
  4d3940:	ed1f7ad8 	flds	s14, [pc, #-864]
  4d3944:	eef57ac0 	fcmpezs	s15
  4d3948:	eef1fa10 	fmstat
  4d394c:	cdd47ab5 	fldsgt	s15, [r4, #724]
  4d3950:	cef17a67 	fnegsgt	s15, s15
  4d3954:	cdc47ab5 	fstsgt	s15, [r4, #724]
  4d3958:	eddd7a3a 	flds	s15, [sp, #232]
  4d395c:	ee677a87 	fmuls	s15, s15, s14
  4d3960:	eddd6a39 	flds	s13, [sp, #228]
  4d3964:	ee467a87 	fmacs	s15, s13, s14
  4d3968:	ed9d7a3b 	flds	s14, [sp, #236]
  4d396c:	ee777a87 	fadds	s15, s15, s14
  4d3970:	ed947ab4 	flds	s14, [r4, #720]
  4d3974:	eef57ac0 	fcmpezs	s15
  4d3978:	eef1fa10 	fmstat
  4d397c:	4e040a90 	fmsrmi	s9, r0
  4d3980:	4ef17a64 	fnegsmi	s15, s9
  4d3984:	e1a00007 	mov	r0, r7
  4d3988:	4dc47ab6 	fstsmi	s15, [r4, #728]
  4d398c:	ed5f7aea 	flds	s15, [pc, #-936]
  4d3990:	ee276a27 	fmuls	s12, s14, s15
  4d3994:	ed8d8a11 	fsts	s16, [sp, #68]
  4d3998:	ed8d8a12 	fsts	s16, [sp, #72]
  4d399c:	ed8d8a13 	fsts	s16, [sp, #76]
  4d39a0:	ed8d8a0d 	fsts	s16, [sp, #52]
  4d39a4:	ed8d8a0e 	fsts	s16, [sp, #56]
  4d39a8:	ed8d8a0f 	fsts	s16, [sp, #60]
  4d39ac:	edcd8a14 	fsts	s17, [sp, #80]
  4d39b0:	edcd8a10 	fsts	s17, [sp, #64]
  4d39b4:	ed8d8a09 	fsts	s16, [sp, #36]
  4d39b8:	ed8d8a0a 	fsts	s16, [sp, #40]
  4d39bc:	ed8d8a0b 	fsts	s16, [sp, #44]
  4d39c0:	edcd8a0c 	fsts	s17, [sp, #48]
  4d39c4:	ed8d8a2d 	fsts	s16, [sp, #180]
  4d39c8:	ed8d8a2e 	fsts	s16, [sp, #184]
  4d39cc:	edcd8a2f 	fsts	s17, [sp, #188]
  4d39d0:	ee161a10 	fmrs	r1, s12
  4d39d4:	ebff3ea6 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4d39d8:	e59412d4 	ldr	r1, [r4, #724]
  4d39dc:	e28d20a8 	add	r2, sp, #168	; 0xa8
  4d39e0:	e1a00006 	mov	r0, r6
  4d39e4:	edcd8a2a 	fsts	s17, [sp, #168]
  4d39e8:	ed8d8a2b 	fsts	s16, [sp, #172]
  4d39ec:	ed8d8a2c 	fsts	s16, [sp, #176]
  4d39f0:	ebff3e9f 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4d39f4:	e59412d8 	ldr	r1, [r4, #728]
  4d39f8:	e1a00009 	mov	r0, r9
  4d39fc:	e28d209c 	add	r2, sp, #156	; 0x9c
  4d3a00:	edcd8a28 	fsts	s17, [sp, #160]
  4d3a04:	ed8d8a29 	fsts	s16, [sp, #164]
  4d3a08:	ed8d8a27 	fsts	s16, [sp, #156]
  4d3a0c:	ebff3e98 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4d3a10:	e5948024 	ldr	r8, [r4, #36]
  4d3a14:	e3580000 	cmp	r8, #0	; 0x0
  4d3a18:	0a0000e3 	beq	4d3dac <_ZN8Airplane10stepPhysicEv+0xbfc>
  4d3a1c:	e5983000 	ldr	r3, [r8]
  4d3a20:	e28da014 	add	sl, sp, #20	; 0x14
  4d3a24:	e1a01007 	mov	r1, r7
  4d3a28:	e1a02006 	mov	r2, r6
  4d3a2c:	e1a0000a 	mov	r0, sl
  4d3a30:	e28d6004 	add	r6, sp, #4	; 0x4
  4d3a34:	e59370a0 	ldr	r7, [r3, #160]
  4d3a38:	ebff3db5 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d3a3c:	e1a0100a 	mov	r1, sl
  4d3a40:	e1a02009 	mov	r2, r9
  4d3a44:	e1a00006 	mov	r0, r6
  4d3a48:	ebff3db1 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d3a4c:	e1a00008 	mov	r0, r8
  4d3a50:	e1a01006 	mov	r1, r6
  4d3a54:	e12fff37 	blx	r7
  4d3a58:	e5943024 	ldr	r3, [r4, #36]
  4d3a5c:	e3530000 	cmp	r3, #0	; 0x0
  4d3a60:	0afffeca 	beq	4d3590 <_ZN8Airplane10stepPhysicEv+0x3e0>
  4d3a64:	e1a00003 	mov	r0, r3
  4d3a68:	e5933000 	ldr	r3, [r3]
  4d3a6c:	e1a0e00f 	mov	lr, pc
  4d3a70:	e593f0a4 	ldr	pc, [r3, #164]
  4d3a74:	e5943024 	ldr	r3, [r4, #36]
  4d3a78:	e3530000 	cmp	r3, #0	; 0x0
  4d3a7c:	edd07a00 	flds	s15, [r0]
  4d3a80:	ee172a90 	fmrs	r2, s15
  4d3a84:	e58425bc 	str	r2, [r4, #1468]
  4d3a88:	edd07a01 	flds	s15, [r0, #4]
  4d3a8c:	ee172a90 	fmrs	r2, s15
  4d3a90:	e58425c0 	str	r2, [r4, #1472]
  4d3a94:	edd07a02 	flds	s15, [r0, #8]
  4d3a98:	ee172a90 	fmrs	r2, s15
  4d3a9c:	e58425c4 	str	r2, [r4, #1476]
  4d3aa0:	0a0000a3 	beq	4d3d34 <_ZN8Airplane10stepPhysicEv+0xb84>
  4d3aa4:	e1a00003 	mov	r0, r3
  4d3aa8:	e28d1f45 	add	r1, sp, #276	; 0x114
  4d3aac:	e5933000 	ldr	r3, [r3]
  4d3ab0:	e1a0e00f 	mov	lr, pc
  4d3ab4:	e593f0a8 	ldr	pc, [r3, #168]
  4d3ab8:	e5940024 	ldr	r0, [r4, #36]
  4d3abc:	e3500000 	cmp	r0, #0	; 0x0
  4d3ac0:	0a000091 	beq	4d3d0c <_ZN8Airplane10stepPhysicEv+0xb5c>
  4d3ac4:	e3a01000 	mov	r1, #0	; 0x0
  4d3ac8:	eb07148c 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4d3acc:	e59437d0 	ldr	r3, [r4, #2000]
  4d3ad0:	e3530000 	cmp	r3, #0	; 0x0
  4d3ad4:	da000006 	ble	4d3af4 <_ZN8Airplane10stepPhysicEv+0x944>
  4d3ad8:	e51f3508 	ldr	r3, [pc, #-1288]	; 4d35d8 <_ZN8Airplane10stepPhysicEv+0x428>
  4d3adc:	e59427dc 	ldr	r2, [r4, #2012]
  4d3ae0:	e7953003 	ldr	r3, [r5, r3]
  4d3ae4:	e5920000 	ldr	r0, [r2]
  4d3ae8:	e5933000 	ldr	r3, [r3]
  4d3aec:	e1500003 	cmp	r0, r3
  4d3af0:	0a000065 	beq	4d3c8c <_ZN8Airplane10stepPhysicEv+0xadc>
  4d3af4:	e5943000 	ldr	r3, [r4]
  4d3af8:	e28d0090 	add	r0, sp, #144	; 0x90
  4d3afc:	e1a01004 	mov	r1, r4
  4d3b00:	e5945184 	ldr	r5, [r4, #388]
  4d3b04:	e1a0e00f 	mov	lr, pc
  4d3b08:	e593f06c 	ldr	pc, [r3, #108]
  4d3b0c:	e5943024 	ldr	r3, [r4, #36]
  4d3b10:	eddf7ab4 	flds	s15, [pc, #720]
  4d3b14:	ed9d7a26 	flds	s14, [sp, #152]
  4d3b18:	e3530000 	cmp	r3, #0	; 0x0
  4d3b1c:	ee878a27 	fdivs	s16, s14, s15
  4d3b20:	0a00006f 	beq	4d3ce4 <_ZN8Airplane10stepPhysicEv+0xb34>
  4d3b24:	e1a00003 	mov	r0, r3
  4d3b28:	e5933000 	ldr	r3, [r3]
  4d3b2c:	e1a0e00f 	mov	lr, pc
  4d3b30:	e593f050 	ldr	pc, [r3, #80]
  4d3b34:	ee181a10 	fmrs	r1, s16
  4d3b38:	e28d2084 	add	r2, sp, #132	; 0x84
  4d3b3c:	e1a03000 	mov	r3, r0
  4d3b40:	e1a00005 	mov	r0, r5
  4d3b44:	edd36a08 	flds	s13, [r3, #32]
  4d3b48:	ed937a09 	flds	s14, [r3, #36]
  4d3b4c:	edd37a0a 	flds	s15, [r3, #40]
  4d3b50:	edcd6a21 	fsts	s13, [sp, #132]
  4d3b54:	ed8d7a22 	fsts	s14, [sp, #136]
  4d3b58:	edcd7a23 	fsts	s15, [sp, #140]
  4d3b5c:	eb1258e1 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4d3b60:	e28dde12 	add	sp, sp, #288	; 0x120
  4d3b64:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4d3b68:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4d3b6c:	eebf7a00 	fconsts	s14, #240
  4d3b70:	eef47a47 	fcmps	s15, s14
  4d3b74:	eef1fa10 	fmstat
  4d3b78:	4ef07a47 	fcpysmi	s15, s14
  4d3b7c:	eaffff5f 	b	4d3900 <_ZN8Airplane10stepPhysicEv+0x750>
  4d3b80:	edd47a25 	flds	s15, [r4, #148]
  4d3b84:	eef57a40 	fcmpzs	s15
  4d3b88:	eef1fa10 	fmstat
  4d3b8c:	0afffe35 	beq	4d3468 <_ZN8Airplane10stepPhysicEv+0x2b8>
  4d3b90:	e28d0f42 	add	r0, sp, #264	; 0x108
  4d3b94:	ebfc8b92 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4d3b98:	ed947a3d 	flds	s14, [r4, #244]
  4d3b9c:	eef77a00 	fconsts	s15, #112
  4d3ba0:	ee040a90 	fmsr	s9, r0
  4d3ba4:	ee846a87 	fdivs	s12, s9, s14
  4d3ba8:	eeb46ae7 	fcmpes	s12, s15
  4d3bac:	eef1fa10 	fmstat
  4d3bb0:	ceb06a67 	fcpysgt	s12, s15
  4d3bb4:	ca000002 	bgt	4d3bc4 <_ZN8Airplane10stepPhysicEv+0xa14>
  4d3bb8:	eeb56a40 	fcmpzs	s12
  4d3bbc:	eef1fa10 	fmstat
  4d3bc0:	4eb06a69 	fcpysmi	s12, s19
  4d3bc4:	eeb05ae8 	fabss	s10, s17
  4d3bc8:	ed9f7b84 	vldr	d7, [pc, #528]	; 4d3de0 <_ZN8Airplane10stepPhysicEv+0xc30>
  4d3bcc:	eeb75ac5 	fcvtds	d5, s10
  4d3bd0:	ee855b07 	fdivd	d5, d5, d7
  4d3bd4:	eeb07b08 	fconstd	d7, #8
  4d3bd8:	ee255b07 	fmuld	d5, d5, d7
  4d3bdc:	eeb77a00 	fconsts	s14, #112
  4d3be0:	eef77bc5 	fcvtsd	s15, d5
  4d3be4:	eef47ac7 	fcmpes	s15, s14
  4d3be8:	eef1fa10 	fmstat
  4d3bec:	cef07a47 	fcpysgt	s15, s14
  4d3bf0:	ca000003 	bgt	4d3c04 <_ZN8Airplane10stepPhysicEv+0xa54>
  4d3bf4:	eef57a40 	fcmpzs	s15
  4d3bf8:	ed9f7a7b 	flds	s14, [pc, #492]
  4d3bfc:	eef1fa10 	fmstat
  4d3c00:	4ef07a47 	fcpysmi	s15, s14
  4d3c04:	eeff4a00 	fconsts	s9, #240
  4d3c08:	ed945a25 	flds	s10, [r4, #148]
  4d3c0c:	e59f31e0 	ldr	r3, [pc, #480]	; 4d3df4 <_ZN8Airplane10stepPhysicEv+0xc44>
  4d3c10:	eddf5a76 	flds	s11, [pc, #472]
  4d3c14:	edd46ab5 	flds	s13, [r4, #724]
  4d3c18:	e2842e81 	add	r2, r4, #2064	; 0x810
  4d3c1c:	e282200c 	add	r2, r2, #12	; 0xc
  4d3c20:	ed927a00 	flds	s14, [r2]
  4d3c24:	e7953003 	ldr	r3, [r5, r3]
  4d3c28:	ed933a00 	flds	s6, [r3]
  4d3c2c:	e59f31c4 	ldr	r3, [pc, #452]	; 4d3df8 <_ZN8Airplane10stepPhysicEv+0xc48>
  4d3c30:	e7953003 	ldr	r3, [r5, r3]
  4d3c34:	edd33a00 	flds	s7, [r3]
  4d3c38:	e59f31bc 	ldr	r3, [pc, #444]	; 4d3dfc <_ZN8Airplane10stepPhysicEv+0xc4c>
  4d3c3c:	eef72a00 	fconsts	s5, #112
  4d3c40:	e7953003 	ldr	r3, [r5, r3]
  4d3c44:	ed934a00 	flds	s8, [r3]
  4d3c48:	eeb55ac0 	fcmpezs	s10
  4d3c4c:	eef1fa10 	fmstat
  4d3c50:	def02a64 	fcpysle	s5, s9
  4d3c54:	eef04ac5 	fabss	s9, s10
  4d3c58:	ee624aa4 	fmuls	s9, s5, s9
  4d3c5c:	ee285a05 	fmuls	s10, s16, s10
  4d3c60:	ee246a86 	fmuls	s12, s9, s12
  4d3c64:	ee255a03 	fmuls	s10, s10, s6
  4d3c68:	ee266a08 	fmuls	s12, s12, s16
  4d3c6c:	ee456a25 	fmacs	s13, s10, s11
  4d3c70:	ee647aa7 	fmuls	s15, s9, s15
  4d3c74:	ee266a23 	fmuls	s12, s12, s7
  4d3c78:	ee677a88 	fmuls	s15, s15, s16
  4d3c7c:	ee466a25 	fmacs	s13, s12, s11
  4d3c80:	ee677a84 	fmuls	s15, s15, s8
  4d3c84:	ee476ae5 	fnmacs	s13, s15, s11
  4d3c88:	eafffdf6 	b	4d3468 <_ZN8Airplane10stepPhysicEv+0x2b8>
  4d3c8c:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4d3c90:	ed9d7a46 	flds	s14, [sp, #280]
  4d3c94:	edd37a00 	flds	s15, [r3]
  4d3c98:	ee777a67 	fsubs	s15, s14, s15
  4d3c9c:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  4d3ca0:	ed9d6a45 	flds	s12, [sp, #276]
  4d3ca4:	e283300c 	add	r3, r3, #12	; 0xc
  4d3ca8:	edd36a00 	flds	s13, [r3]
  4d3cac:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4d3cb0:	e3a02002 	mov	r2, #2	; 0x2
  4d3cb4:	e2833004 	add	r3, r3, #4	; 0x4
  4d3cb8:	ed937a00 	flds	s14, [r3]
  4d3cbc:	ee677aa7 	fmuls	s15, s15, s15
  4d3cc0:	ee766a66 	fsubs	s13, s12, s13
  4d3cc4:	ee467aa6 	fmacs	s15, s13, s13
  4d3cc8:	eddd6a47 	flds	s13, [sp, #284]
  4d3ccc:	ee367ac7 	fsubs	s14, s13, s14
  4d3cd0:	ee477a07 	fmacs	s15, s14, s14
  4d3cd4:	eef17ae7 	fsqrts	s15, s15
  4d3cd8:	ee171a90 	fmrs	r1, s15
  4d3cdc:	ebff8611 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4d3ce0:	eaffff83 	b	4d3af4 <_ZN8Airplane10stepPhysicEv+0x944>
  4d3ce4:	e59f0114 	ldr	r0, [pc, #276]	; 4d3e00 <_ZN8Airplane10stepPhysicEv+0xc50>
  4d3ce8:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3cec:	e59f2110 	ldr	r2, [pc, #272]	; 4d3e04 <_ZN8Airplane10stepPhysicEv+0xc54>
  4d3cf0:	e59f3110 	ldr	r3, [pc, #272]	; 4d3e08 <_ZN8Airplane10stepPhysicEv+0xc58>
  4d3cf4:	e08f0000 	add	r0, pc, r0
  4d3cf8:	e08f2002 	add	r2, pc, r2
  4d3cfc:	e08f3003 	add	r3, pc, r3
  4d3d00:	ebfa759e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3d04:	e5943024 	ldr	r3, [r4, #36]
  4d3d08:	eaffff85 	b	4d3b24 <_ZN8Airplane10stepPhysicEv+0x974>
  4d3d0c:	e59f00f8 	ldr	r0, [pc, #248]	; 4d3e0c <_ZN8Airplane10stepPhysicEv+0xc5c>
  4d3d10:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3d14:	e59f20f4 	ldr	r2, [pc, #244]	; 4d3e10 <_ZN8Airplane10stepPhysicEv+0xc60>
  4d3d18:	e59f30f4 	ldr	r3, [pc, #244]	; 4d3e14 <_ZN8Airplane10stepPhysicEv+0xc64>
  4d3d1c:	e08f0000 	add	r0, pc, r0
  4d3d20:	e08f2002 	add	r2, pc, r2
  4d3d24:	e08f3003 	add	r3, pc, r3
  4d3d28:	ebfa7594 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3d2c:	e5940024 	ldr	r0, [r4, #36]
  4d3d30:	eaffff63 	b	4d3ac4 <_ZN8Airplane10stepPhysicEv+0x914>
  4d3d34:	e59f00dc 	ldr	r0, [pc, #220]	; 4d3e18 <_ZN8Airplane10stepPhysicEv+0xc68>
  4d3d38:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3d3c:	e59f20d8 	ldr	r2, [pc, #216]	; 4d3e1c <_ZN8Airplane10stepPhysicEv+0xc6c>
  4d3d40:	e59f30d8 	ldr	r3, [pc, #216]	; 4d3e20 <_ZN8Airplane10stepPhysicEv+0xc70>
  4d3d44:	e08f0000 	add	r0, pc, r0
  4d3d48:	e08f2002 	add	r2, pc, r2
  4d3d4c:	e08f3003 	add	r3, pc, r3
  4d3d50:	ebfa758a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3d54:	e5943024 	ldr	r3, [r4, #36]
  4d3d58:	eaffff51 	b	4d3aa4 <_ZN8Airplane10stepPhysicEv+0x8f4>
  4d3d5c:	e59f00c0 	ldr	r0, [pc, #192]	; 4d3e24 <_ZN8Airplane10stepPhysicEv+0xc74>
  4d3d60:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3d64:	e59f20bc 	ldr	r2, [pc, #188]	; 4d3e28 <_ZN8Airplane10stepPhysicEv+0xc78>
  4d3d68:	e59f30bc 	ldr	r3, [pc, #188]	; 4d3e2c <_ZN8Airplane10stepPhysicEv+0xc7c>
  4d3d6c:	e08f0000 	add	r0, pc, r0
  4d3d70:	e08f2002 	add	r2, pc, r2
  4d3d74:	e08f3003 	add	r3, pc, r3
  4d3d78:	ebfa7580 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3d7c:	e5943024 	ldr	r3, [r4, #36]
  4d3d80:	eafffd13 	b	4d31d4 <_ZN8Airplane10stepPhysicEv+0x24>
  4d3d84:	e59f00a4 	ldr	r0, [pc, #164]	; 4d3e30 <_ZN8Airplane10stepPhysicEv+0xc80>
  4d3d88:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3d8c:	e59f20a0 	ldr	r2, [pc, #160]	; 4d3e34 <_ZN8Airplane10stepPhysicEv+0xc84>
  4d3d90:	e59f30a0 	ldr	r3, [pc, #160]	; 4d3e38 <_ZN8Airplane10stepPhysicEv+0xc88>
  4d3d94:	e08f0000 	add	r0, pc, r0
  4d3d98:	e08f2002 	add	r2, pc, r2
  4d3d9c:	e08f3003 	add	r3, pc, r3
  4d3da0:	ebfa7576 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3da4:	e5947024 	ldr	r7, [r4, #36]
  4d3da8:	eafffdeb 	b	4d355c <_ZN8Airplane10stepPhysicEv+0x3ac>
  4d3dac:	e59f0088 	ldr	r0, [pc, #136]	; 4d3e3c <_ZN8Airplane10stepPhysicEv+0xc8c>
  4d3db0:	e3a010a6 	mov	r1, #166	; 0xa6
  4d3db4:	e59f2084 	ldr	r2, [pc, #132]	; 4d3e40 <_ZN8Airplane10stepPhysicEv+0xc90>
  4d3db8:	e59f3084 	ldr	r3, [pc, #132]	; 4d3e44 <_ZN8Airplane10stepPhysicEv+0xc94>
  4d3dbc:	e08f0000 	add	r0, pc, r0
  4d3dc0:	e08f2002 	add	r2, pc, r2
  4d3dc4:	e08f3003 	add	r3, pc, r3
  4d3dc8:	ebfa756c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d3dcc:	e5948024 	ldr	r8, [r4, #36]
  4d3dd0:	eaffff11 	b	4d3a1c <_ZN8Airplane10stepPhysicEv+0x86c>
  4d3dd4:	eddf7a04 	flds	s15, [pc, #16]
  4d3dd8:	eafffd7c 	b	4d33d0 <_ZN8Airplane10stepPhysicEv+0x220>
  4d3ddc:	e320f000 	nop	{0}
  4d3de0:	40000000 	.word	0x40000000
  4d3de4:	40239d01 	.word	0x40239d01
  4d3de8:	42c80000 	.word	0x42c80000
  4d3dec:	00000000 	.word	0x00000000
  4d3df0:	3c23d70a 	.word	0x3c23d70a
  4d3df4:	00004534 	.word	0x00004534
  4d3df8:	00004798 	.word	0x00004798
  4d3dfc:	000027ac 	.word	0x000027ac
  4d3e00:	008560a0 	.word	0x008560a0
  4d3e04:	00870d88 	.word	0x00870d88
  4d3e08:	008560d4 	.word	0x008560d4
  4d3e0c:	00856078 	.word	0x00856078
  4d3e10:	00870d60 	.word	0x00870d60
  4d3e14:	008560ac 	.word	0x008560ac
  4d3e18:	00856050 	.word	0x00856050
  4d3e1c:	00870d38 	.word	0x00870d38
  4d3e20:	00856084 	.word	0x00856084
  4d3e24:	00856028 	.word	0x00856028
  4d3e28:	00870d10 	.word	0x00870d10
  4d3e2c:	0085605c 	.word	0x0085605c
  4d3e30:	00856000 	.word	0x00856000
  4d3e34:	00870ce8 	.word	0x00870ce8
  4d3e38:	00856034 	.word	0x00856034
  4d3e3c:	00855fd8 	.word	0x00855fd8
  4d3e40:	00870cc0 	.word	0x00870cc0
  4d3e44:	0085600c 	.word	0x0085600c
