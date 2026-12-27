/* _ZN16WeaponShopLayoutC2Ev
 * WeaponShopLayout::WeaponShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 150
 * Address: 0x005c3170  Size: 0x59c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 150
 * Status: analysis listing
 */

005c3170 <_ZN16WeaponShopLayoutC2Ev>:
  5c3170:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c3174:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5c3178:	e59f43a8 	ldr	r4, [pc, #936]	; 5c3528 <_ZN16WeaponShopLayoutC2Ev+0x3b8>
  5c317c:	ed9f9ae3 	flds	s18, [pc, #908]
  5c3180:	e59f63a4 	ldr	r6, [pc, #932]	; 5c352c <_ZN16WeaponShopLayoutC2Ev+0x3bc>
  5c3184:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  5c3188:	e08f4004 	add	r4, pc, r4
  5c318c:	e1a05000 	mov	r5, r0
  5c3190:	e3a08000 	mov	r8, #0	; 0x0
  5c3194:	e59fa394 	ldr	sl, [pc, #916]	; 5c3530 <_ZN16WeaponShopLayoutC2Ev+0x3c0>
  5c3198:	e7943006 	ldr	r3, [r4, r6]
  5c319c:	eeb78a08 	fconsts	s16, #120
  5c31a0:	e59f738c 	ldr	r7, [pc, #908]	; 5c3534 <_ZN16WeaponShopLayoutC2Ev+0x3c4>
  5c31a4:	ed9faad9 	flds	s20, [pc, #868]
  5c31a8:	e5933000 	ldr	r3, [r3]
  5c31ac:	e58d3094 	str	r3, [sp, #148]
  5c31b0:	ebf73615 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c31b4:	eb0009f5 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c31b8:	e59f3378 	ldr	r3, [pc, #888]	; 5c3538 <_ZN16WeaponShopLayoutC2Ev+0x3c8>
  5c31bc:	e59f1378 	ldr	r1, [pc, #888]	; 5c353c <_ZN16WeaponShopLayoutC2Ev+0x3cc>
  5c31c0:	e1a02008 	mov	r2, r8
  5c31c4:	e5c58008 	strb	r8, [r5, #8]
  5c31c8:	e7943003 	ldr	r3, [r4, r3]
  5c31cc:	e08f1001 	add	r1, pc, r1
  5c31d0:	eef18a04 	fconsts	s17, #20
  5c31d4:	e2833008 	add	r3, r3, #8	; 0x8
  5c31d8:	e5853000 	str	r3, [r5]
  5c31dc:	e59f335c 	ldr	r3, [pc, #860]	; 5c3540 <_ZN16WeaponShopLayoutC2Ev+0x3d0>
  5c31e0:	eef29a04 	fconsts	s19, #36
  5c31e4:	e5850004 	str	r0, [r5, #4]
  5c31e8:	e7940003 	ldr	r0, [r4, r3]
  5c31ec:	eb00694c 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c31f0:	e585000c 	str	r0, [r5, #12]
  5c31f4:	ebf73689 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c31f8:	e59f1344 	ldr	r1, [pc, #836]	; 5c3544 <_ZN16WeaponShopLayoutC2Ev+0x3d4>
  5c31fc:	e1a02008 	mov	r2, r8
  5c3200:	e08f1001 	add	r1, pc, r1
  5c3204:	ebfe4d4a 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c3208:	e1a09000 	mov	r9, r0
  5c320c:	ebfb011e 	bl	48368c <_ZN6Script3runEv>
  5c3210:	e1a01008 	mov	r1, r8
  5c3214:	e1a00009 	mov	r0, r9
  5c3218:	ebfb0005 	bl	483234 <_ZN6Script6updateEi>
  5c321c:	ebfcf8e0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c3220:	ebfd0364 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c3224:	e794900a 	ldr	r9, [r4, sl]
  5c3228:	e5993000 	ldr	r3, [r9]
  5c322c:	e5931000 	ldr	r1, [r3]
  5c3230:	e591b154 	ldr	fp, [r1, #340]
  5c3234:	e5902000 	ldr	r2, [r0]
  5c3238:	e1a08000 	mov	r8, r0
  5c323c:	e58d3004 	str	r3, [sp, #4]
  5c3240:	e1a0e00f 	mov	lr, pc
  5c3244:	e592f150 	ldr	pc, [r2, #336]
  5c3248:	e59d3004 	ldr	r3, [sp, #4]
  5c324c:	e1a01000 	mov	r1, r0
  5c3250:	e1a00003 	mov	r0, r3
  5c3254:	e12fff3b 	blx	fp
  5c3258:	e5993000 	ldr	r3, [r9]
  5c325c:	e5982000 	ldr	r2, [r8]
  5c3260:	e1a00008 	mov	r0, r8
  5c3264:	e5931000 	ldr	r1, [r3]
  5c3268:	e591b134 	ldr	fp, [r1, #308]
  5c326c:	e58d3004 	str	r3, [sp, #4]
  5c3270:	e1a0e00f 	mov	lr, pc
  5c3274:	e592f120 	ldr	pc, [r2, #288]
  5c3278:	e59d3004 	ldr	r3, [sp, #4]
  5c327c:	e1a01000 	mov	r1, r0
  5c3280:	e1a00003 	mov	r0, r3
  5c3284:	e12fff3b 	blx	fp
  5c3288:	e5993000 	ldr	r3, [r9]
  5c328c:	e5982000 	ldr	r2, [r8]
  5c3290:	e1a00008 	mov	r0, r8
  5c3294:	e5931000 	ldr	r1, [r3]
  5c3298:	e591b12c 	ldr	fp, [r1, #300]
  5c329c:	e58d3004 	str	r3, [sp, #4]
  5c32a0:	e1a0e00f 	mov	lr, pc
  5c32a4:	e592f118 	ldr	pc, [r2, #280]
  5c32a8:	e59d3004 	ldr	r3, [sp, #4]
  5c32ac:	e1a01000 	mov	r1, r0
  5c32b0:	e1a00003 	mov	r0, r3
  5c32b4:	e12fff3b 	blx	fp
  5c32b8:	e5993000 	ldr	r3, [r9]
  5c32bc:	e5982000 	ldr	r2, [r8]
  5c32c0:	e1a00008 	mov	r0, r8
  5c32c4:	e5931000 	ldr	r1, [r3]
  5c32c8:	e591b128 	ldr	fp, [r1, #296]
  5c32cc:	e58d3004 	str	r3, [sp, #4]
  5c32d0:	e1a0e00f 	mov	lr, pc
  5c32d4:	e592f114 	ldr	pc, [r2, #276]
  5c32d8:	e59d3004 	ldr	r3, [sp, #4]
  5c32dc:	e1a01000 	mov	r1, r0
  5c32e0:	e1a00003 	mov	r0, r3
  5c32e4:	e12fff3b 	blx	fp
  5c32e8:	e5993000 	ldr	r3, [r9]
  5c32ec:	e5982000 	ldr	r2, [r8]
  5c32f0:	e1a00008 	mov	r0, r8
  5c32f4:	e5931000 	ldr	r1, [r3]
  5c32f8:	e591b130 	ldr	fp, [r1, #304]
  5c32fc:	e58d3004 	str	r3, [sp, #4]
  5c3300:	e1a0e00f 	mov	lr, pc
  5c3304:	e592f11c 	ldr	pc, [r2, #284]
  5c3308:	e59d3004 	ldr	r3, [sp, #4]
  5c330c:	e1a01000 	mov	r1, r0
  5c3310:	e1a00003 	mov	r0, r3
  5c3314:	e12fff3b 	blx	fp
  5c3318:	eef77a00 	fconsts	s15, #112
  5c331c:	e5993000 	ldr	r3, [r9]
  5c3320:	e28d103c 	add	r1, sp, #60	; 0x3c
  5c3324:	e1a00003 	mov	r0, r3
  5c3328:	e5933000 	ldr	r3, [r3]
  5c332c:	e593310c 	ldr	r3, [r3, #268]
  5c3330:	ed8d9a0f 	fsts	s18, [sp, #60]
  5c3334:	ed8d9a10 	fsts	s18, [sp, #64]
  5c3338:	edcd7a11 	fsts	s15, [sp, #68]
  5c333c:	e12fff33 	blx	r3
  5c3340:	e5983000 	ldr	r3, [r8]
  5c3344:	e1a00008 	mov	r0, r8
  5c3348:	e5999000 	ldr	r9, [r9]
  5c334c:	e1a0e00f 	mov	lr, pc
  5c3350:	e593f050 	ldr	pc, [r3, #80]
  5c3354:	e1a01000 	mov	r1, r0
  5c3358:	e1a00009 	mov	r0, r9
  5c335c:	eb0351c8 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c3360:	e5983000 	ldr	r3, [r8]
  5c3364:	e1a00008 	mov	r0, r8
  5c3368:	e1a0e00f 	mov	lr, pc
  5c336c:	e593f11c 	ldr	pc, [r3, #284]
  5c3370:	e794800a 	ldr	r8, [r4, sl]
  5c3374:	e7943007 	ldr	r3, [r4, r7]
  5c3378:	e5989000 	ldr	r9, [r8]
  5c337c:	e5d33000 	ldrb	r3, [r3]
  5c3380:	ee070a90 	fmsr	s15, r0
  5c3384:	ee378ac8 	fsubs	s16, s15, s16
  5c3388:	eddf7a61 	flds	s15, [pc, #388]
  5c338c:	eeb48a49 	fcmps	s16, s18
  5c3390:	eef1fa10 	fmstat
  5c3394:	4eb08a49 	fcpysmi	s16, s18
  5c3398:	e3530000 	cmp	r3, #0	; 0x0
  5c339c:	e5993000 	ldr	r3, [r9]
  5c33a0:	ee488a27 	fmacs	s17, s16, s15
  5c33a4:	e593a0a8 	ldr	sl, [r3, #168]
  5c33a8:	eddf7a5a 	flds	s15, [pc, #360]
  5c33ac:	ee289a27 	fmuls	s18, s16, s15
  5c33b0:	0ddf7a59 	fldseq	s15, [pc, #356]
  5c33b4:	0e488a27 	fmacseq	s17, s16, s15
  5c33b8:	ebfcf879 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c33bc:	e28d1030 	add	r1, sp, #48	; 0x30
  5c33c0:	edd06a14 	flds	s13, [r0, #80]
  5c33c4:	edd07a15 	flds	s15, [r0, #84]
  5c33c8:	ed907a16 	flds	s14, [r0, #88]
  5c33cc:	ee768aa8 	fadds	s17, s13, s17
  5c33d0:	e1a00009 	mov	r0, r9
  5c33d4:	ee377a0a 	fadds	s14, s14, s20
  5c33d8:	edcd8a0c 	fsts	s17, [sp, #48]
  5c33dc:	ee399a27 	fadds	s18, s18, s15
  5c33e0:	ed8d7a0e 	fsts	s14, [sp, #56]
  5c33e4:	ed8d9a0d 	fsts	s18, [sp, #52]
  5c33e8:	e12fff3a 	blx	sl
  5c33ec:	e5989000 	ldr	r9, [r8]
  5c33f0:	eddf7a4a 	flds	s15, [pc, #296]
  5c33f4:	ee489a27 	fmacs	s19, s16, s15
  5c33f8:	eddf7a49 	flds	s15, [pc, #292]
  5c33fc:	e5993000 	ldr	r3, [r9]
  5c3400:	e593a100 	ldr	sl, [r3, #256]
  5c3404:	ee688a27 	fmuls	s17, s16, s15
  5c3408:	ebfcf865 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c340c:	e28d1024 	add	r1, sp, #36	; 0x24
  5c3410:	edd07a23 	flds	s15, [r0, #140]
  5c3414:	edd06a21 	flds	s13, [r0, #132]
  5c3418:	ed907a22 	flds	s14, [r0, #136]
  5c341c:	ee788aa6 	fadds	s17, s17, s13
  5c3420:	e1a00009 	mov	r0, r9
  5c3424:	ee799a87 	fadds	s19, s19, s14
  5c3428:	edcd8a09 	fsts	s17, [sp, #36]
  5c342c:	ee37aa8a 	fadds	s20, s15, s20
  5c3430:	edcd9a0a 	fsts	s19, [sp, #40]
  5c3434:	ed8daa0b 	fsts	s20, [sp, #44]
  5c3438:	e12fff3a 	blx	sl
  5c343c:	e5980000 	ldr	r0, [r8]
  5c3440:	eb02f842 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c3444:	e59f30fc 	ldr	r3, [pc, #252]	; 5c3548 <_ZN16WeaponShopLayoutC2Ev+0x3d8>
  5c3448:	e7943003 	ldr	r3, [r4, r3]
  5c344c:	e5938000 	ldr	r8, [r3]
  5c3450:	e598a004 	ldr	sl, [r8, #4]
  5c3454:	e35a0000 	cmp	sl, #0	; 0x0
  5c3458:	0a0000a0 	beq	5c36e0 <_ZN16WeaponShopLayoutC2Ev+0x570>
  5c345c:	e595300c 	ldr	r3, [r5, #12]
  5c3460:	e59a2000 	ldr	r2, [sl]
  5c3464:	e5933024 	ldr	r3, [r3, #36]
  5c3468:	e5928070 	ldr	r8, [r2, #112]
  5c346c:	e3530000 	cmp	r3, #0	; 0x0
  5c3470:	e58d3048 	str	r3, [sp, #72]
  5c3474:	0a000005 	beq	5c3490 <_ZN16WeaponShopLayoutC2Ev+0x320>
  5c3478:	e5932000 	ldr	r2, [r3]
  5c347c:	e3a01001 	mov	r1, #1	; 0x1
  5c3480:	e512000c 	ldr	r0, [r2, #-12]
  5c3484:	e2800004 	add	r0, r0, #4	; 0x4
  5c3488:	e0830000 	add	r0, r3, r0
  5c348c:	ebf70deb 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c3490:	e1a0000a 	mov	r0, sl
  5c3494:	e28d1048 	add	r1, sp, #72	; 0x48
  5c3498:	e12fff38 	blx	r8
  5c349c:	e59d3048 	ldr	r3, [sp, #72]
  5c34a0:	e3530000 	cmp	r3, #0	; 0x0
  5c34a4:	0a000003 	beq	5c34b8 <_ZN16WeaponShopLayoutC2Ev+0x348>
  5c34a8:	e5932000 	ldr	r2, [r3]
  5c34ac:	e512000c 	ldr	r0, [r2, #-12]
  5c34b0:	e0830000 	add	r0, r3, r0
  5c34b4:	ebf71848 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c34b8:	e7943007 	ldr	r3, [r4, r7]
  5c34bc:	e5d37000 	ldrb	r7, [r3]
  5c34c0:	e3570000 	cmp	r7, #0	; 0x0
  5c34c4:	0a00002b 	beq	5c3578 <_ZN16WeaponShopLayoutC2Ev+0x408>
  5c34c8:	e59f307c 	ldr	r3, [pc, #124]	; 5c354c <_ZN16WeaponShopLayoutC2Ev+0x3dc>
  5c34cc:	e08f3003 	add	r3, pc, r3
  5c34d0:	e5d33000 	ldrb	r3, [r3]
  5c34d4:	e3530000 	cmp	r3, #0	; 0x0
  5c34d8:	0a000078 	beq	5c36c0 <_ZN16WeaponShopLayoutC2Ev+0x550>
  5c34dc:	e7942006 	ldr	r2, [r4, r6]
  5c34e0:	e1a00005 	mov	r0, r5
  5c34e4:	e59d1094 	ldr	r1, [sp, #148]
  5c34e8:	e59f3060 	ldr	r3, [pc, #96]	; 5c3550 <_ZN16WeaponShopLayoutC2Ev+0x3e0>
  5c34ec:	e5922000 	ldr	r2, [r2]
  5c34f0:	e08f3003 	add	r3, pc, r3
  5c34f4:	e1510002 	cmp	r1, r2
  5c34f8:	e3a02001 	mov	r2, #1	; 0x1
  5c34fc:	e5c32000 	strb	r2, [r3]
  5c3500:	1a000080 	bne	5c3708 <_ZN16WeaponShopLayoutC2Ev+0x598>
  5c3504:	e28dd09c 	add	sp, sp, #156	; 0x9c
  5c3508:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5c350c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c3510:	00000000 	.word	0x00000000
  5c3514:	42f00000 	.word	0x42f00000
  5c3518:	43c80000 	.word	0x43c80000
  5c351c:	42200000 	.word	0x42200000
  5c3520:	43af0000 	.word	0x43af0000
  5c3524:	c2700000 	.word	0xc2700000
  5c3528:	008c231c 	.word	0x008c231c
  5c352c:	00004038 	.word	0x00004038
  5c3530:	00001f5c 	.word	0x00001f5c
  5c3534:	00003d30 	.word	0x00003d30
  5c3538:	00000fe0 	.word	0x00000fe0
  5c353c:	00777f58 	.word	0x00777f58
  5c3540:	00003600 	.word	0x00003600
  5c3544:	0078cea0 	.word	0x0078cea0
  5c3548:	00000618 	.word	0x00000618
  5c354c:	00a6d270 	.word	0x00a6d270
  5c3550:	00a6d24c 	.word	0x00a6d24c
  5c3554:	0078e714 	.word	0x0078e714
  5c3558:	00004528 	.word	0x00004528
  5c355c:	00003748 	.word	0x00003748
  5c3560:	000047e0 	.word	0x000047e0
  5c3564:	007666a4 	.word	0x007666a4
  5c3568:	0078e8a4 	.word	0x0078e8a4
  5c356c:	007666d8 	.word	0x007666d8
  5c3570:	c2200000 	.word	0xc2200000
  5c3574:	00000000 	.word	0x00000000
  5c3578:	e28da070 	add	sl, sp, #112	; 0x70
  5c357c:	e1a01007 	mov	r1, r7
  5c3580:	e1a0000a 	mov	r0, sl
  5c3584:	e5959004 	ldr	r9, [r5, #4]
  5c3588:	eb0f58ee 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c358c:	e51f2040 	ldr	r2, [pc, #-64]	; 5c3554 <_ZN16WeaponShopLayoutC2Ev+0x3e4>
  5c3590:	e28d804c 	add	r8, sp, #76	; 0x4c
  5c3594:	e1a01009 	mov	r1, r9
  5c3598:	e1a0300a 	mov	r3, sl
  5c359c:	e1a00008 	mov	r0, r8
  5c35a0:	e08f2002 	add	r2, pc, r2
  5c35a4:	eb116d39 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c35a8:	e51f3058 	ldr	r3, [pc, #-88]	; 5c3558 <_ZN16WeaponShopLayoutC2Ev+0x3e8>
  5c35ac:	e1a02005 	mov	r2, r5
  5c35b0:	e1a00008 	mov	r0, r8
  5c35b4:	e7941003 	ldr	r1, [r4, r3]
  5c35b8:	eb0f5d67 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c35bc:	e1a00008 	mov	r0, r8
  5c35c0:	eb0f5908 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c35c4:	e1a0000a 	mov	r0, sl
  5c35c8:	eb0f5906 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c35cc:	ed5f7a19 	flds	s15, [pc, #-100]
  5c35d0:	ee688a27 	fmuls	s17, s16, s15
  5c35d4:	e595800c 	ldr	r8, [r5, #12]
  5c35d8:	e28d0018 	add	r0, sp, #24	; 0x18
  5c35dc:	e1a01008 	mov	r1, r8
  5c35e0:	e5983000 	ldr	r3, [r8]
  5c35e4:	e593a07c 	ldr	sl, [r3, #124]
  5c35e8:	eefb7a0e 	fconsts	s15, #190
  5c35ec:	ee288a27 	fmuls	s16, s16, s15
  5c35f0:	e1a0e00f 	mov	lr, pc
  5c35f4:	e593f06c 	ldr	pc, [r3, #108]
  5c35f8:	ed9d7a08 	flds	s14, [sp, #32]
  5c35fc:	eddd7a06 	flds	s15, [sp, #24]
  5c3600:	e28d100c 	add	r1, sp, #12	; 0xc
  5c3604:	e1a00008 	mov	r0, r8
  5c3608:	ee388a27 	fadds	s16, s16, s15
  5c360c:	eddd7a07 	flds	s15, [sp, #28]
  5c3610:	ee788aa7 	fadds	s17, s17, s15
  5c3614:	ed5f7a2a 	flds	s15, [pc, #-168]
  5c3618:	ed8d8a03 	fsts	s16, [sp, #12]
  5c361c:	ee777a27 	fadds	s15, s14, s15
  5c3620:	edcd8a04 	fsts	s17, [sp, #16]
  5c3624:	edcd7a05 	fsts	s15, [sp, #20]
  5c3628:	e12fff3a 	blx	sl
  5c362c:	e595800c 	ldr	r8, [r5, #12]
  5c3630:	ebf735fb 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3634:	ebfa2579 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  5c3638:	e5880700 	str	r0, [r8, #1792]
  5c363c:	ebf735f8 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3640:	e595100c 	ldr	r1, [r5, #12]
  5c3644:	e3a02001 	mov	r2, #1	; 0x1
  5c3648:	e1a03007 	mov	r3, r7
  5c364c:	e5911700 	ldr	r1, [r1, #1792]
  5c3650:	ebfa28cf 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  5c3654:	e595000c 	ldr	r0, [r5, #12]
  5c3658:	ebfbcef7 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c365c:	e51f3108 	ldr	r3, [pc, #-264]	; 5c355c <_ZN16WeaponShopLayoutC2Ev+0x3ec>
  5c3660:	e7947003 	ldr	r7, [r4, r3]
  5c3664:	e1a08000 	mov	r8, r0
  5c3668:	e5970000 	ldr	r0, [r7]
  5c366c:	ebfbcef2 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3670:	e5901010 	ldr	r1, [r0, #16]
  5c3674:	e1a00008 	mov	r0, r8
  5c3678:	ebfb10bb 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c367c:	e595000c 	ldr	r0, [r5, #12]
  5c3680:	ebfbceed 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3684:	e1a08000 	mov	r8, r0
  5c3688:	e5970000 	ldr	r0, [r7]
  5c368c:	ebfbceea 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3690:	e5901014 	ldr	r1, [r0, #20]
  5c3694:	e1a00008 	mov	r0, r8
  5c3698:	ebfb10b3 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c369c:	e595000c 	ldr	r0, [r5, #12]
  5c36a0:	ebfbcee5 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c36a4:	e1a08000 	mov	r8, r0
  5c36a8:	e5970000 	ldr	r0, [r7]
  5c36ac:	ebfbcee2 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c36b0:	e5901018 	ldr	r1, [r0, #24]
  5c36b4:	e1a00008 	mov	r0, r8
  5c36b8:	ebfb10ab 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c36bc:	eaffff81 	b	5c34c8 <_ZN16WeaponShopLayoutC2Ev+0x358>
  5c36c0:	e51f2168 	ldr	r2, [pc, #-360]	; 5c3560 <_ZN16WeaponShopLayoutC2Ev+0x3f0>
  5c36c4:	e3073aec 	movw	r3, #31468	; 0x7aec
  5c36c8:	e3403001 	movt	r3, #1	; 0x1
  5c36cc:	e7942002 	ldr	r2, [r4, r2]
  5c36d0:	e5922000 	ldr	r2, [r2]
  5c36d4:	e7920003 	ldr	r0, [r2, r3]
  5c36d8:	ebf89aed 	bl	3ea294 <_ZN15ShopItemManager19MarkNewItemsUpdate3Ev>
  5c36dc:	eaffff7e 	b	5c34dc <_ZN16WeaponShopLayoutC2Ev+0x36c>
  5c36e0:	e51f0184 	ldr	r0, [pc, #-388]	; 5c3564 <_ZN16WeaponShopLayoutC2Ev+0x3f4>
  5c36e4:	e3a010a6 	mov	r1, #166	; 0xa6
  5c36e8:	e51f2188 	ldr	r2, [pc, #-392]	; 5c3568 <_ZN16WeaponShopLayoutC2Ev+0x3f8>
  5c36ec:	e51f3188 	ldr	r3, [pc, #-392]	; 5c356c <_ZN16WeaponShopLayoutC2Ev+0x3fc>
  5c36f0:	e08f0000 	add	r0, pc, r0
  5c36f4:	e08f2002 	add	r2, pc, r2
  5c36f8:	e08f3003 	add	r3, pc, r3
  5c36fc:	ebf6b71f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c3700:	e598a004 	ldr	sl, [r8, #4]
  5c3704:	eaffff54 	b	5c345c <_ZN16WeaponShopLayoutC2Ev+0x2ec>
  5c3708:	ebf6b4c7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
