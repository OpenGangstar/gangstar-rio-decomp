/* _ZN4Data12AnimationSet4readEP11IStreamBase
 * Data::AnimationSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14835
 * Address: 0x005e3214  Size: 0x2660
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: record read by the animation manager:Data::AnimationSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14835
 * Status: analysis listing
 */

005e3214 <_ZN4Data12AnimationSet4readEP11IStreamBase>:
  5e3214:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e3218:	e1a04001 	mov	r4, r1
  5e321c:	e2807004 	add	r7, r0, #4	; 0x4
  5e3220:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  5e3224:	e1a05000 	mov	r5, r0
  5e3228:	e594c000 	ldr	ip, [r4]
  5e322c:	e3a02004 	mov	r2, #4	; 0x4
  5e3230:	e3a03000 	mov	r3, #0	; 0x0
  5e3234:	e1a00001 	mov	r0, r1
  5e3238:	e1a01007 	mov	r1, r7
  5e323c:	e1a0e00f 	mov	lr, pc
  5e3240:	e59cf014 	ldr	pc, [ip, #20]
  5e3244:	e2856008 	add	r6, r5, #8	; 0x8
  5e3248:	e1a00007 	mov	r0, r7
  5e324c:	e285700c 	add	r7, r5, #12	; 0xc
  5e3250:	ebfd935c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3254:	e594c000 	ldr	ip, [r4]
  5e3258:	e3a02004 	mov	r2, #4	; 0x4
  5e325c:	e3a03000 	mov	r3, #0	; 0x0
  5e3260:	e1a00004 	mov	r0, r4
  5e3264:	e1a01006 	mov	r1, r6
  5e3268:	e1a0e00f 	mov	lr, pc
  5e326c:	e59cf014 	ldr	pc, [ip, #20]
  5e3270:	e1a00006 	mov	r0, r6
  5e3274:	ebfd9353 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3278:	e594c000 	ldr	ip, [r4]
  5e327c:	e3a02004 	mov	r2, #4	; 0x4
  5e3280:	e3a03000 	mov	r3, #0	; 0x0
  5e3284:	e1a00004 	mov	r0, r4
  5e3288:	e1a01007 	mov	r1, r7
  5e328c:	e1a0e00f 	mov	lr, pc
  5e3290:	e59cf014 	ldr	pc, [ip, #20]
  5e3294:	e2856010 	add	r6, r5, #16	; 0x10
  5e3298:	e1a00007 	mov	r0, r7
  5e329c:	e2857014 	add	r7, r5, #20	; 0x14
  5e32a0:	ebfd9348 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e32a4:	e594c000 	ldr	ip, [r4]
  5e32a8:	e3a02004 	mov	r2, #4	; 0x4
  5e32ac:	e3a03000 	mov	r3, #0	; 0x0
  5e32b0:	e1a00004 	mov	r0, r4
  5e32b4:	e1a01006 	mov	r1, r6
  5e32b8:	e1a0e00f 	mov	lr, pc
  5e32bc:	e59cf014 	ldr	pc, [ip, #20]
  5e32c0:	e1a00006 	mov	r0, r6
  5e32c4:	ebfd933f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e32c8:	e594c000 	ldr	ip, [r4]
  5e32cc:	e3a02004 	mov	r2, #4	; 0x4
  5e32d0:	e3a03000 	mov	r3, #0	; 0x0
  5e32d4:	e1a00004 	mov	r0, r4
  5e32d8:	e1a01007 	mov	r1, r7
  5e32dc:	e1a0e00f 	mov	lr, pc
  5e32e0:	e59cf014 	ldr	pc, [ip, #20]
  5e32e4:	e2856018 	add	r6, r5, #24	; 0x18
  5e32e8:	e1a00007 	mov	r0, r7
  5e32ec:	e285701c 	add	r7, r5, #28	; 0x1c
  5e32f0:	ebfd9334 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e32f4:	e594c000 	ldr	ip, [r4]
  5e32f8:	e3a02004 	mov	r2, #4	; 0x4
  5e32fc:	e3a03000 	mov	r3, #0	; 0x0
  5e3300:	e1a00004 	mov	r0, r4
  5e3304:	e1a01006 	mov	r1, r6
  5e3308:	e1a0e00f 	mov	lr, pc
  5e330c:	e59cf014 	ldr	pc, [ip, #20]
  5e3310:	e1a00006 	mov	r0, r6
  5e3314:	ebfd932b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3318:	e594c000 	ldr	ip, [r4]
  5e331c:	e3a02004 	mov	r2, #4	; 0x4
  5e3320:	e3a03000 	mov	r3, #0	; 0x0
  5e3324:	e1a00004 	mov	r0, r4
  5e3328:	e1a01007 	mov	r1, r7
  5e332c:	e1a0e00f 	mov	lr, pc
  5e3330:	e59cf014 	ldr	pc, [ip, #20]
  5e3334:	e2856020 	add	r6, r5, #32	; 0x20
  5e3338:	e1a00007 	mov	r0, r7
  5e333c:	e2857024 	add	r7, r5, #36	; 0x24
  5e3340:	ebfd9320 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3344:	e594c000 	ldr	ip, [r4]
  5e3348:	e3a02004 	mov	r2, #4	; 0x4
  5e334c:	e3a03000 	mov	r3, #0	; 0x0
  5e3350:	e1a00004 	mov	r0, r4
  5e3354:	e1a01006 	mov	r1, r6
  5e3358:	e1a0e00f 	mov	lr, pc
  5e335c:	e59cf014 	ldr	pc, [ip, #20]
  5e3360:	e1a00006 	mov	r0, r6
  5e3364:	ebfd9317 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3368:	e594c000 	ldr	ip, [r4]
  5e336c:	e3a02004 	mov	r2, #4	; 0x4
  5e3370:	e3a03000 	mov	r3, #0	; 0x0
  5e3374:	e1a00004 	mov	r0, r4
  5e3378:	e1a01007 	mov	r1, r7
  5e337c:	e1a0e00f 	mov	lr, pc
  5e3380:	e59cf014 	ldr	pc, [ip, #20]
  5e3384:	e2856028 	add	r6, r5, #40	; 0x28
  5e3388:	e1a00007 	mov	r0, r7
  5e338c:	e285702c 	add	r7, r5, #44	; 0x2c
  5e3390:	ebfd930c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3394:	e594c000 	ldr	ip, [r4]
  5e3398:	e3a02004 	mov	r2, #4	; 0x4
  5e339c:	e3a03000 	mov	r3, #0	; 0x0
  5e33a0:	e1a00004 	mov	r0, r4
  5e33a4:	e1a01006 	mov	r1, r6
  5e33a8:	e1a0e00f 	mov	lr, pc
  5e33ac:	e59cf014 	ldr	pc, [ip, #20]
  5e33b0:	e1a00006 	mov	r0, r6
  5e33b4:	ebfd9303 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e33b8:	e594c000 	ldr	ip, [r4]
  5e33bc:	e3a02004 	mov	r2, #4	; 0x4
  5e33c0:	e3a03000 	mov	r3, #0	; 0x0
  5e33c4:	e1a00004 	mov	r0, r4
  5e33c8:	e1a01007 	mov	r1, r7
  5e33cc:	e1a0e00f 	mov	lr, pc
  5e33d0:	e59cf014 	ldr	pc, [ip, #20]
  5e33d4:	e2856030 	add	r6, r5, #48	; 0x30
  5e33d8:	e1a00007 	mov	r0, r7
  5e33dc:	e2857034 	add	r7, r5, #52	; 0x34
  5e33e0:	ebfd92f8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e33e4:	e594c000 	ldr	ip, [r4]
  5e33e8:	e3a02004 	mov	r2, #4	; 0x4
  5e33ec:	e3a03000 	mov	r3, #0	; 0x0
  5e33f0:	e1a00004 	mov	r0, r4
  5e33f4:	e1a01006 	mov	r1, r6
  5e33f8:	e1a0e00f 	mov	lr, pc
  5e33fc:	e59cf014 	ldr	pc, [ip, #20]
  5e3400:	e1a00006 	mov	r0, r6
  5e3404:	ebfd92ef 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3408:	e594c000 	ldr	ip, [r4]
  5e340c:	e3a02004 	mov	r2, #4	; 0x4
  5e3410:	e3a03000 	mov	r3, #0	; 0x0
  5e3414:	e1a00004 	mov	r0, r4
  5e3418:	e1a01007 	mov	r1, r7
  5e341c:	e1a0e00f 	mov	lr, pc
  5e3420:	e59cf014 	ldr	pc, [ip, #20]
  5e3424:	e2856038 	add	r6, r5, #56	; 0x38
  5e3428:	e1a00007 	mov	r0, r7
  5e342c:	e285703c 	add	r7, r5, #60	; 0x3c
  5e3430:	ebfd92e4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3434:	e594c000 	ldr	ip, [r4]
  5e3438:	e3a02004 	mov	r2, #4	; 0x4
  5e343c:	e3a03000 	mov	r3, #0	; 0x0
  5e3440:	e1a00004 	mov	r0, r4
  5e3444:	e1a01006 	mov	r1, r6
  5e3448:	e1a0e00f 	mov	lr, pc
  5e344c:	e59cf014 	ldr	pc, [ip, #20]
  5e3450:	e1a00006 	mov	r0, r6
  5e3454:	ebfd92db 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3458:	e594c000 	ldr	ip, [r4]
  5e345c:	e3a02004 	mov	r2, #4	; 0x4
  5e3460:	e3a03000 	mov	r3, #0	; 0x0
  5e3464:	e1a00004 	mov	r0, r4
  5e3468:	e1a01007 	mov	r1, r7
  5e346c:	e1a0e00f 	mov	lr, pc
  5e3470:	e59cf014 	ldr	pc, [ip, #20]
  5e3474:	e2856040 	add	r6, r5, #64	; 0x40
  5e3478:	e1a00007 	mov	r0, r7
  5e347c:	e2857044 	add	r7, r5, #68	; 0x44
  5e3480:	ebfd92d0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3484:	e594c000 	ldr	ip, [r4]
  5e3488:	e3a02004 	mov	r2, #4	; 0x4
  5e348c:	e3a03000 	mov	r3, #0	; 0x0
  5e3490:	e1a00004 	mov	r0, r4
  5e3494:	e1a01006 	mov	r1, r6
  5e3498:	e1a0e00f 	mov	lr, pc
  5e349c:	e59cf014 	ldr	pc, [ip, #20]
  5e34a0:	e1a00006 	mov	r0, r6
  5e34a4:	ebfd92c7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e34a8:	e594c000 	ldr	ip, [r4]
  5e34ac:	e3a02004 	mov	r2, #4	; 0x4
  5e34b0:	e3a03000 	mov	r3, #0	; 0x0
  5e34b4:	e1a00004 	mov	r0, r4
  5e34b8:	e1a01007 	mov	r1, r7
  5e34bc:	e1a0e00f 	mov	lr, pc
  5e34c0:	e59cf014 	ldr	pc, [ip, #20]
  5e34c4:	e2856048 	add	r6, r5, #72	; 0x48
  5e34c8:	e1a00007 	mov	r0, r7
  5e34cc:	e285704c 	add	r7, r5, #76	; 0x4c
  5e34d0:	ebfd92bc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e34d4:	e594c000 	ldr	ip, [r4]
  5e34d8:	e3a02004 	mov	r2, #4	; 0x4
  5e34dc:	e3a03000 	mov	r3, #0	; 0x0
  5e34e0:	e1a00004 	mov	r0, r4
  5e34e4:	e1a01006 	mov	r1, r6
  5e34e8:	e1a0e00f 	mov	lr, pc
  5e34ec:	e59cf014 	ldr	pc, [ip, #20]
  5e34f0:	e1a00006 	mov	r0, r6
  5e34f4:	ebfd92b3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e34f8:	e594c000 	ldr	ip, [r4]
  5e34fc:	e3a02004 	mov	r2, #4	; 0x4
  5e3500:	e3a03000 	mov	r3, #0	; 0x0
  5e3504:	e1a00004 	mov	r0, r4
  5e3508:	e1a01007 	mov	r1, r7
  5e350c:	e1a0e00f 	mov	lr, pc
  5e3510:	e59cf014 	ldr	pc, [ip, #20]
  5e3514:	e2856050 	add	r6, r5, #80	; 0x50
  5e3518:	e1a00007 	mov	r0, r7
  5e351c:	e2857054 	add	r7, r5, #84	; 0x54
  5e3520:	ebfd92a8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3524:	e594c000 	ldr	ip, [r4]
  5e3528:	e3a02004 	mov	r2, #4	; 0x4
  5e352c:	e3a03000 	mov	r3, #0	; 0x0
  5e3530:	e1a00004 	mov	r0, r4
  5e3534:	e1a01006 	mov	r1, r6
  5e3538:	e1a0e00f 	mov	lr, pc
  5e353c:	e59cf014 	ldr	pc, [ip, #20]
  5e3540:	e1a00006 	mov	r0, r6
  5e3544:	ebfd929f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3548:	e594c000 	ldr	ip, [r4]
  5e354c:	e3a02004 	mov	r2, #4	; 0x4
  5e3550:	e3a03000 	mov	r3, #0	; 0x0
  5e3554:	e1a00004 	mov	r0, r4
  5e3558:	e1a01007 	mov	r1, r7
  5e355c:	e1a0e00f 	mov	lr, pc
  5e3560:	e59cf014 	ldr	pc, [ip, #20]
  5e3564:	e2856058 	add	r6, r5, #88	; 0x58
  5e3568:	e1a00007 	mov	r0, r7
  5e356c:	e285705c 	add	r7, r5, #92	; 0x5c
  5e3570:	ebfd9294 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3574:	e594c000 	ldr	ip, [r4]
  5e3578:	e3a02004 	mov	r2, #4	; 0x4
  5e357c:	e3a03000 	mov	r3, #0	; 0x0
  5e3580:	e1a00004 	mov	r0, r4
  5e3584:	e1a01006 	mov	r1, r6
  5e3588:	e1a0e00f 	mov	lr, pc
  5e358c:	e59cf014 	ldr	pc, [ip, #20]
  5e3590:	e1a00006 	mov	r0, r6
  5e3594:	ebfd928b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3598:	e594c000 	ldr	ip, [r4]
  5e359c:	e3a02004 	mov	r2, #4	; 0x4
  5e35a0:	e3a03000 	mov	r3, #0	; 0x0
  5e35a4:	e1a00004 	mov	r0, r4
  5e35a8:	e1a01007 	mov	r1, r7
  5e35ac:	e1a0e00f 	mov	lr, pc
  5e35b0:	e59cf014 	ldr	pc, [ip, #20]
  5e35b4:	e2856060 	add	r6, r5, #96	; 0x60
  5e35b8:	e1a00007 	mov	r0, r7
  5e35bc:	e2857064 	add	r7, r5, #100	; 0x64
  5e35c0:	ebfd9280 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e35c4:	e594c000 	ldr	ip, [r4]
  5e35c8:	e3a02004 	mov	r2, #4	; 0x4
  5e35cc:	e3a03000 	mov	r3, #0	; 0x0
  5e35d0:	e1a00004 	mov	r0, r4
  5e35d4:	e1a01006 	mov	r1, r6
  5e35d8:	e1a0e00f 	mov	lr, pc
  5e35dc:	e59cf014 	ldr	pc, [ip, #20]
  5e35e0:	e1a00006 	mov	r0, r6
  5e35e4:	ebfd9277 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e35e8:	e594c000 	ldr	ip, [r4]
  5e35ec:	e3a02004 	mov	r2, #4	; 0x4
  5e35f0:	e3a03000 	mov	r3, #0	; 0x0
  5e35f4:	e1a00004 	mov	r0, r4
  5e35f8:	e1a01007 	mov	r1, r7
  5e35fc:	e1a0e00f 	mov	lr, pc
  5e3600:	e59cf014 	ldr	pc, [ip, #20]
  5e3604:	e2856068 	add	r6, r5, #104	; 0x68
  5e3608:	e1a00007 	mov	r0, r7
  5e360c:	e285706c 	add	r7, r5, #108	; 0x6c
  5e3610:	ebfd926c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3614:	e594c000 	ldr	ip, [r4]
  5e3618:	e3a02004 	mov	r2, #4	; 0x4
  5e361c:	e3a03000 	mov	r3, #0	; 0x0
  5e3620:	e1a00004 	mov	r0, r4
  5e3624:	e1a01006 	mov	r1, r6
  5e3628:	e1a0e00f 	mov	lr, pc
  5e362c:	e59cf014 	ldr	pc, [ip, #20]
  5e3630:	e1a00006 	mov	r0, r6
  5e3634:	ebfd9263 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3638:	e594c000 	ldr	ip, [r4]
  5e363c:	e3a02004 	mov	r2, #4	; 0x4
  5e3640:	e3a03000 	mov	r3, #0	; 0x0
  5e3644:	e1a00004 	mov	r0, r4
  5e3648:	e1a01007 	mov	r1, r7
  5e364c:	e1a0e00f 	mov	lr, pc
  5e3650:	e59cf014 	ldr	pc, [ip, #20]
  5e3654:	e2856070 	add	r6, r5, #112	; 0x70
  5e3658:	e1a00007 	mov	r0, r7
  5e365c:	e2857074 	add	r7, r5, #116	; 0x74
  5e3660:	ebfd9258 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3664:	e594c000 	ldr	ip, [r4]
  5e3668:	e3a02004 	mov	r2, #4	; 0x4
  5e366c:	e3a03000 	mov	r3, #0	; 0x0
  5e3670:	e1a00004 	mov	r0, r4
  5e3674:	e1a01006 	mov	r1, r6
  5e3678:	e1a0e00f 	mov	lr, pc
  5e367c:	e59cf014 	ldr	pc, [ip, #20]
  5e3680:	e1a00006 	mov	r0, r6
  5e3684:	ebfd924f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3688:	e594c000 	ldr	ip, [r4]
  5e368c:	e3a02004 	mov	r2, #4	; 0x4
  5e3690:	e3a03000 	mov	r3, #0	; 0x0
  5e3694:	e1a00004 	mov	r0, r4
  5e3698:	e1a01007 	mov	r1, r7
  5e369c:	e1a0e00f 	mov	lr, pc
  5e36a0:	e59cf014 	ldr	pc, [ip, #20]
  5e36a4:	e2856078 	add	r6, r5, #120	; 0x78
  5e36a8:	e1a00007 	mov	r0, r7
  5e36ac:	e285707c 	add	r7, r5, #124	; 0x7c
  5e36b0:	ebfd9244 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e36b4:	e594c000 	ldr	ip, [r4]
  5e36b8:	e3a02004 	mov	r2, #4	; 0x4
  5e36bc:	e3a03000 	mov	r3, #0	; 0x0
  5e36c0:	e1a00004 	mov	r0, r4
  5e36c4:	e1a01006 	mov	r1, r6
  5e36c8:	e1a0e00f 	mov	lr, pc
  5e36cc:	e59cf014 	ldr	pc, [ip, #20]
  5e36d0:	e1a00006 	mov	r0, r6
  5e36d4:	ebfd923b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e36d8:	e594c000 	ldr	ip, [r4]
  5e36dc:	e3a02004 	mov	r2, #4	; 0x4
  5e36e0:	e3a03000 	mov	r3, #0	; 0x0
  5e36e4:	e1a00004 	mov	r0, r4
  5e36e8:	e1a01007 	mov	r1, r7
  5e36ec:	e1a0e00f 	mov	lr, pc
  5e36f0:	e59cf014 	ldr	pc, [ip, #20]
  5e36f4:	e2856080 	add	r6, r5, #128	; 0x80
  5e36f8:	e1a00007 	mov	r0, r7
  5e36fc:	e2857084 	add	r7, r5, #132	; 0x84
  5e3700:	ebfd9230 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3704:	e594c000 	ldr	ip, [r4]
  5e3708:	e3a02004 	mov	r2, #4	; 0x4
  5e370c:	e3a03000 	mov	r3, #0	; 0x0
  5e3710:	e1a00004 	mov	r0, r4
  5e3714:	e1a01006 	mov	r1, r6
  5e3718:	e1a0e00f 	mov	lr, pc
  5e371c:	e59cf014 	ldr	pc, [ip, #20]
  5e3720:	e1a00006 	mov	r0, r6
  5e3724:	ebfd9227 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3728:	e594c000 	ldr	ip, [r4]
  5e372c:	e3a02004 	mov	r2, #4	; 0x4
  5e3730:	e3a03000 	mov	r3, #0	; 0x0
  5e3734:	e1a00004 	mov	r0, r4
  5e3738:	e1a01007 	mov	r1, r7
  5e373c:	e1a0e00f 	mov	lr, pc
  5e3740:	e59cf014 	ldr	pc, [ip, #20]
  5e3744:	e2856088 	add	r6, r5, #136	; 0x88
  5e3748:	e1a00007 	mov	r0, r7
  5e374c:	e285708c 	add	r7, r5, #140	; 0x8c
  5e3750:	ebfd921c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3754:	e594c000 	ldr	ip, [r4]
  5e3758:	e3a02004 	mov	r2, #4	; 0x4
  5e375c:	e3a03000 	mov	r3, #0	; 0x0
  5e3760:	e1a00004 	mov	r0, r4
  5e3764:	e1a01006 	mov	r1, r6
  5e3768:	e1a0e00f 	mov	lr, pc
  5e376c:	e59cf014 	ldr	pc, [ip, #20]
  5e3770:	e1a00006 	mov	r0, r6
  5e3774:	ebfd9213 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3778:	e594c000 	ldr	ip, [r4]
  5e377c:	e3a02004 	mov	r2, #4	; 0x4
  5e3780:	e3a03000 	mov	r3, #0	; 0x0
  5e3784:	e1a00004 	mov	r0, r4
  5e3788:	e1a01007 	mov	r1, r7
  5e378c:	e1a0e00f 	mov	lr, pc
  5e3790:	e59cf014 	ldr	pc, [ip, #20]
  5e3794:	e2856090 	add	r6, r5, #144	; 0x90
  5e3798:	e1a00007 	mov	r0, r7
  5e379c:	e2857094 	add	r7, r5, #148	; 0x94
  5e37a0:	ebfd9208 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e37a4:	e594c000 	ldr	ip, [r4]
  5e37a8:	e3a02004 	mov	r2, #4	; 0x4
  5e37ac:	e3a03000 	mov	r3, #0	; 0x0
  5e37b0:	e1a00004 	mov	r0, r4
  5e37b4:	e1a01006 	mov	r1, r6
  5e37b8:	e1a0e00f 	mov	lr, pc
  5e37bc:	e59cf014 	ldr	pc, [ip, #20]
  5e37c0:	e1a00006 	mov	r0, r6
  5e37c4:	ebfd91ff 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e37c8:	e594c000 	ldr	ip, [r4]
  5e37cc:	e3a02004 	mov	r2, #4	; 0x4
  5e37d0:	e3a03000 	mov	r3, #0	; 0x0
  5e37d4:	e1a00004 	mov	r0, r4
  5e37d8:	e1a01007 	mov	r1, r7
  5e37dc:	e1a0e00f 	mov	lr, pc
  5e37e0:	e59cf014 	ldr	pc, [ip, #20]
  5e37e4:	e2856098 	add	r6, r5, #152	; 0x98
  5e37e8:	e1a00007 	mov	r0, r7
  5e37ec:	e285709c 	add	r7, r5, #156	; 0x9c
  5e37f0:	ebfd91f4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e37f4:	e594c000 	ldr	ip, [r4]
  5e37f8:	e3a02004 	mov	r2, #4	; 0x4
  5e37fc:	e3a03000 	mov	r3, #0	; 0x0
  5e3800:	e1a00004 	mov	r0, r4
  5e3804:	e1a01006 	mov	r1, r6
  5e3808:	e1a0e00f 	mov	lr, pc
  5e380c:	e59cf014 	ldr	pc, [ip, #20]
  5e3810:	e1a00006 	mov	r0, r6
  5e3814:	ebfd91eb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3818:	e594c000 	ldr	ip, [r4]
  5e381c:	e3a02004 	mov	r2, #4	; 0x4
  5e3820:	e3a03000 	mov	r3, #0	; 0x0
  5e3824:	e1a00004 	mov	r0, r4
  5e3828:	e1a01007 	mov	r1, r7
  5e382c:	e1a0e00f 	mov	lr, pc
  5e3830:	e59cf014 	ldr	pc, [ip, #20]
  5e3834:	e28560a0 	add	r6, r5, #160	; 0xa0
  5e3838:	e1a00007 	mov	r0, r7
  5e383c:	e28570a4 	add	r7, r5, #164	; 0xa4
  5e3840:	ebfd91e0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3844:	e594c000 	ldr	ip, [r4]
  5e3848:	e3a02004 	mov	r2, #4	; 0x4
  5e384c:	e3a03000 	mov	r3, #0	; 0x0
  5e3850:	e1a00004 	mov	r0, r4
  5e3854:	e1a01006 	mov	r1, r6
  5e3858:	e1a0e00f 	mov	lr, pc
  5e385c:	e59cf014 	ldr	pc, [ip, #20]
  5e3860:	e1a00006 	mov	r0, r6
  5e3864:	ebfd91d7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3868:	e594c000 	ldr	ip, [r4]
  5e386c:	e3a02004 	mov	r2, #4	; 0x4
  5e3870:	e3a03000 	mov	r3, #0	; 0x0
  5e3874:	e1a00004 	mov	r0, r4
  5e3878:	e1a01007 	mov	r1, r7
  5e387c:	e1a0e00f 	mov	lr, pc
  5e3880:	e59cf014 	ldr	pc, [ip, #20]
  5e3884:	e28560a8 	add	r6, r5, #168	; 0xa8
  5e3888:	e1a00007 	mov	r0, r7
  5e388c:	e28570ac 	add	r7, r5, #172	; 0xac
  5e3890:	ebfd91cc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3894:	e594c000 	ldr	ip, [r4]
  5e3898:	e3a02004 	mov	r2, #4	; 0x4
  5e389c:	e3a03000 	mov	r3, #0	; 0x0
  5e38a0:	e1a00004 	mov	r0, r4
  5e38a4:	e1a01006 	mov	r1, r6
  5e38a8:	e1a0e00f 	mov	lr, pc
  5e38ac:	e59cf014 	ldr	pc, [ip, #20]
  5e38b0:	e1a00006 	mov	r0, r6
  5e38b4:	ebfd91c3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e38b8:	e594c000 	ldr	ip, [r4]
  5e38bc:	e3a02004 	mov	r2, #4	; 0x4
  5e38c0:	e3a03000 	mov	r3, #0	; 0x0
  5e38c4:	e1a00004 	mov	r0, r4
  5e38c8:	e1a01007 	mov	r1, r7
  5e38cc:	e1a0e00f 	mov	lr, pc
  5e38d0:	e59cf014 	ldr	pc, [ip, #20]
  5e38d4:	e28560b0 	add	r6, r5, #176	; 0xb0
  5e38d8:	e1a00007 	mov	r0, r7
  5e38dc:	e28570b4 	add	r7, r5, #180	; 0xb4
  5e38e0:	ebfd91b8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e38e4:	e594c000 	ldr	ip, [r4]
  5e38e8:	e3a02004 	mov	r2, #4	; 0x4
  5e38ec:	e3a03000 	mov	r3, #0	; 0x0
  5e38f0:	e1a00004 	mov	r0, r4
  5e38f4:	e1a01006 	mov	r1, r6
  5e38f8:	e1a0e00f 	mov	lr, pc
  5e38fc:	e59cf014 	ldr	pc, [ip, #20]
  5e3900:	e1a00006 	mov	r0, r6
  5e3904:	ebfd91af 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3908:	e594c000 	ldr	ip, [r4]
  5e390c:	e3a02004 	mov	r2, #4	; 0x4
  5e3910:	e3a03000 	mov	r3, #0	; 0x0
  5e3914:	e1a00004 	mov	r0, r4
  5e3918:	e1a01007 	mov	r1, r7
  5e391c:	e1a0e00f 	mov	lr, pc
  5e3920:	e59cf014 	ldr	pc, [ip, #20]
  5e3924:	e28560b8 	add	r6, r5, #184	; 0xb8
  5e3928:	e1a00007 	mov	r0, r7
  5e392c:	e28570bc 	add	r7, r5, #188	; 0xbc
  5e3930:	ebfd91a4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3934:	e594c000 	ldr	ip, [r4]
  5e3938:	e3a02004 	mov	r2, #4	; 0x4
  5e393c:	e3a03000 	mov	r3, #0	; 0x0
  5e3940:	e1a00004 	mov	r0, r4
  5e3944:	e1a01006 	mov	r1, r6
  5e3948:	e1a0e00f 	mov	lr, pc
  5e394c:	e59cf014 	ldr	pc, [ip, #20]
  5e3950:	e1a00006 	mov	r0, r6
  5e3954:	ebfd919b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3958:	e594c000 	ldr	ip, [r4]
  5e395c:	e3a02004 	mov	r2, #4	; 0x4
  5e3960:	e3a03000 	mov	r3, #0	; 0x0
  5e3964:	e1a00004 	mov	r0, r4
  5e3968:	e1a01007 	mov	r1, r7
  5e396c:	e1a0e00f 	mov	lr, pc
  5e3970:	e59cf014 	ldr	pc, [ip, #20]
  5e3974:	e28560c0 	add	r6, r5, #192	; 0xc0
  5e3978:	e1a00007 	mov	r0, r7
  5e397c:	e28570c4 	add	r7, r5, #196	; 0xc4
  5e3980:	ebfd9190 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3984:	e594c000 	ldr	ip, [r4]
  5e3988:	e3a02004 	mov	r2, #4	; 0x4
  5e398c:	e3a03000 	mov	r3, #0	; 0x0
  5e3990:	e1a00004 	mov	r0, r4
  5e3994:	e1a01006 	mov	r1, r6
  5e3998:	e1a0e00f 	mov	lr, pc
  5e399c:	e59cf014 	ldr	pc, [ip, #20]
  5e39a0:	e1a00006 	mov	r0, r6
  5e39a4:	ebfd9187 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e39a8:	e594c000 	ldr	ip, [r4]
  5e39ac:	e3a02004 	mov	r2, #4	; 0x4
  5e39b0:	e3a03000 	mov	r3, #0	; 0x0
  5e39b4:	e1a00004 	mov	r0, r4
  5e39b8:	e1a01007 	mov	r1, r7
  5e39bc:	e1a0e00f 	mov	lr, pc
  5e39c0:	e59cf014 	ldr	pc, [ip, #20]
  5e39c4:	e28560c8 	add	r6, r5, #200	; 0xc8
  5e39c8:	e1a00007 	mov	r0, r7
  5e39cc:	e28570cc 	add	r7, r5, #204	; 0xcc
  5e39d0:	ebfd917c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e39d4:	e594c000 	ldr	ip, [r4]
  5e39d8:	e3a02004 	mov	r2, #4	; 0x4
  5e39dc:	e3a03000 	mov	r3, #0	; 0x0
  5e39e0:	e1a00004 	mov	r0, r4
  5e39e4:	e1a01006 	mov	r1, r6
  5e39e8:	e1a0e00f 	mov	lr, pc
  5e39ec:	e59cf014 	ldr	pc, [ip, #20]
  5e39f0:	e1a00006 	mov	r0, r6
  5e39f4:	ebfd9173 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e39f8:	e594c000 	ldr	ip, [r4]
  5e39fc:	e3a02004 	mov	r2, #4	; 0x4
  5e3a00:	e3a03000 	mov	r3, #0	; 0x0
  5e3a04:	e1a00004 	mov	r0, r4
  5e3a08:	e1a01007 	mov	r1, r7
  5e3a0c:	e1a0e00f 	mov	lr, pc
  5e3a10:	e59cf014 	ldr	pc, [ip, #20]
  5e3a14:	e28560d0 	add	r6, r5, #208	; 0xd0
  5e3a18:	e1a00007 	mov	r0, r7
  5e3a1c:	e28570d4 	add	r7, r5, #212	; 0xd4
  5e3a20:	ebfd9168 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3a24:	e594c000 	ldr	ip, [r4]
  5e3a28:	e3a02004 	mov	r2, #4	; 0x4
  5e3a2c:	e3a03000 	mov	r3, #0	; 0x0
  5e3a30:	e1a00004 	mov	r0, r4
  5e3a34:	e1a01006 	mov	r1, r6
  5e3a38:	e1a0e00f 	mov	lr, pc
  5e3a3c:	e59cf014 	ldr	pc, [ip, #20]
  5e3a40:	e1a00006 	mov	r0, r6
  5e3a44:	ebfd915f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3a48:	e594c000 	ldr	ip, [r4]
  5e3a4c:	e3a02004 	mov	r2, #4	; 0x4
  5e3a50:	e3a03000 	mov	r3, #0	; 0x0
  5e3a54:	e1a00004 	mov	r0, r4
  5e3a58:	e1a01007 	mov	r1, r7
  5e3a5c:	e1a0e00f 	mov	lr, pc
  5e3a60:	e59cf014 	ldr	pc, [ip, #20]
  5e3a64:	e28560d8 	add	r6, r5, #216	; 0xd8
  5e3a68:	e1a00007 	mov	r0, r7
  5e3a6c:	e28570dc 	add	r7, r5, #220	; 0xdc
  5e3a70:	ebfd9154 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3a74:	e594c000 	ldr	ip, [r4]
  5e3a78:	e3a02004 	mov	r2, #4	; 0x4
  5e3a7c:	e3a03000 	mov	r3, #0	; 0x0
  5e3a80:	e1a00004 	mov	r0, r4
  5e3a84:	e1a01006 	mov	r1, r6
  5e3a88:	e1a0e00f 	mov	lr, pc
  5e3a8c:	e59cf014 	ldr	pc, [ip, #20]
  5e3a90:	e1a00006 	mov	r0, r6
  5e3a94:	ebfd914b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3a98:	e594c000 	ldr	ip, [r4]
  5e3a9c:	e3a02004 	mov	r2, #4	; 0x4
  5e3aa0:	e3a03000 	mov	r3, #0	; 0x0
  5e3aa4:	e1a00004 	mov	r0, r4
  5e3aa8:	e1a01007 	mov	r1, r7
  5e3aac:	e1a0e00f 	mov	lr, pc
  5e3ab0:	e59cf014 	ldr	pc, [ip, #20]
  5e3ab4:	e28560e0 	add	r6, r5, #224	; 0xe0
  5e3ab8:	e1a00007 	mov	r0, r7
  5e3abc:	e28570e4 	add	r7, r5, #228	; 0xe4
  5e3ac0:	ebfd9140 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ac4:	e594c000 	ldr	ip, [r4]
  5e3ac8:	e3a02004 	mov	r2, #4	; 0x4
  5e3acc:	e3a03000 	mov	r3, #0	; 0x0
  5e3ad0:	e1a00004 	mov	r0, r4
  5e3ad4:	e1a01006 	mov	r1, r6
  5e3ad8:	e1a0e00f 	mov	lr, pc
  5e3adc:	e59cf014 	ldr	pc, [ip, #20]
  5e3ae0:	e1a00006 	mov	r0, r6
  5e3ae4:	ebfd9137 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ae8:	e594c000 	ldr	ip, [r4]
  5e3aec:	e3a02004 	mov	r2, #4	; 0x4
  5e3af0:	e3a03000 	mov	r3, #0	; 0x0
  5e3af4:	e1a00004 	mov	r0, r4
  5e3af8:	e1a01007 	mov	r1, r7
  5e3afc:	e1a0e00f 	mov	lr, pc
  5e3b00:	e59cf014 	ldr	pc, [ip, #20]
  5e3b04:	e28560e8 	add	r6, r5, #232	; 0xe8
  5e3b08:	e1a00007 	mov	r0, r7
  5e3b0c:	e28570ec 	add	r7, r5, #236	; 0xec
  5e3b10:	ebfd912c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3b14:	e594c000 	ldr	ip, [r4]
  5e3b18:	e3a02004 	mov	r2, #4	; 0x4
  5e3b1c:	e3a03000 	mov	r3, #0	; 0x0
  5e3b20:	e1a00004 	mov	r0, r4
  5e3b24:	e1a01006 	mov	r1, r6
  5e3b28:	e1a0e00f 	mov	lr, pc
  5e3b2c:	e59cf014 	ldr	pc, [ip, #20]
  5e3b30:	e1a00006 	mov	r0, r6
  5e3b34:	ebfd9123 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3b38:	e594c000 	ldr	ip, [r4]
  5e3b3c:	e3a02004 	mov	r2, #4	; 0x4
  5e3b40:	e3a03000 	mov	r3, #0	; 0x0
  5e3b44:	e1a00004 	mov	r0, r4
  5e3b48:	e1a01007 	mov	r1, r7
  5e3b4c:	e1a0e00f 	mov	lr, pc
  5e3b50:	e59cf014 	ldr	pc, [ip, #20]
  5e3b54:	e28560f0 	add	r6, r5, #240	; 0xf0
  5e3b58:	e1a00007 	mov	r0, r7
  5e3b5c:	e28570f4 	add	r7, r5, #244	; 0xf4
  5e3b60:	ebfd9118 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3b64:	e594c000 	ldr	ip, [r4]
  5e3b68:	e3a02004 	mov	r2, #4	; 0x4
  5e3b6c:	e3a03000 	mov	r3, #0	; 0x0
  5e3b70:	e1a00004 	mov	r0, r4
  5e3b74:	e1a01006 	mov	r1, r6
  5e3b78:	e1a0e00f 	mov	lr, pc
  5e3b7c:	e59cf014 	ldr	pc, [ip, #20]
  5e3b80:	e1a00006 	mov	r0, r6
  5e3b84:	ebfd910f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3b88:	e594c000 	ldr	ip, [r4]
  5e3b8c:	e3a02004 	mov	r2, #4	; 0x4
  5e3b90:	e3a03000 	mov	r3, #0	; 0x0
  5e3b94:	e1a00004 	mov	r0, r4
  5e3b98:	e1a01007 	mov	r1, r7
  5e3b9c:	e1a0e00f 	mov	lr, pc
  5e3ba0:	e59cf014 	ldr	pc, [ip, #20]
  5e3ba4:	e28560f8 	add	r6, r5, #248	; 0xf8
  5e3ba8:	e1a00007 	mov	r0, r7
  5e3bac:	e28570fc 	add	r7, r5, #252	; 0xfc
  5e3bb0:	ebfd9104 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3bb4:	e594c000 	ldr	ip, [r4]
  5e3bb8:	e3a02004 	mov	r2, #4	; 0x4
  5e3bbc:	e3a03000 	mov	r3, #0	; 0x0
  5e3bc0:	e1a00004 	mov	r0, r4
  5e3bc4:	e1a01006 	mov	r1, r6
  5e3bc8:	e1a0e00f 	mov	lr, pc
  5e3bcc:	e59cf014 	ldr	pc, [ip, #20]
  5e3bd0:	e1a00006 	mov	r0, r6
  5e3bd4:	ebfd90fb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3bd8:	e594c000 	ldr	ip, [r4]
  5e3bdc:	e3a02004 	mov	r2, #4	; 0x4
  5e3be0:	e3a03000 	mov	r3, #0	; 0x0
  5e3be4:	e1a00004 	mov	r0, r4
  5e3be8:	e1a01007 	mov	r1, r7
  5e3bec:	e1a0e00f 	mov	lr, pc
  5e3bf0:	e59cf014 	ldr	pc, [ip, #20]
  5e3bf4:	e2856c01 	add	r6, r5, #256	; 0x100
  5e3bf8:	e1a00007 	mov	r0, r7
  5e3bfc:	e2857f41 	add	r7, r5, #260	; 0x104
  5e3c00:	ebfd90f0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3c04:	e594c000 	ldr	ip, [r4]
  5e3c08:	e3a02004 	mov	r2, #4	; 0x4
  5e3c0c:	e3a03000 	mov	r3, #0	; 0x0
  5e3c10:	e1a00004 	mov	r0, r4
  5e3c14:	e1a01006 	mov	r1, r6
  5e3c18:	e1a0e00f 	mov	lr, pc
  5e3c1c:	e59cf014 	ldr	pc, [ip, #20]
  5e3c20:	e1a00006 	mov	r0, r6
  5e3c24:	ebfd90e7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3c28:	e594c000 	ldr	ip, [r4]
  5e3c2c:	e3a02004 	mov	r2, #4	; 0x4
  5e3c30:	e3a03000 	mov	r3, #0	; 0x0
  5e3c34:	e1a00004 	mov	r0, r4
  5e3c38:	e1a01007 	mov	r1, r7
  5e3c3c:	e1a0e00f 	mov	lr, pc
  5e3c40:	e59cf014 	ldr	pc, [ip, #20]
  5e3c44:	e2856f42 	add	r6, r5, #264	; 0x108
  5e3c48:	e1a00007 	mov	r0, r7
  5e3c4c:	e2857f43 	add	r7, r5, #268	; 0x10c
  5e3c50:	ebfd90dc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3c54:	e594c000 	ldr	ip, [r4]
  5e3c58:	e3a02004 	mov	r2, #4	; 0x4
  5e3c5c:	e3a03000 	mov	r3, #0	; 0x0
  5e3c60:	e1a00004 	mov	r0, r4
  5e3c64:	e1a01006 	mov	r1, r6
  5e3c68:	e1a0e00f 	mov	lr, pc
  5e3c6c:	e59cf014 	ldr	pc, [ip, #20]
  5e3c70:	e1a00006 	mov	r0, r6
  5e3c74:	ebfd90d3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3c78:	e594c000 	ldr	ip, [r4]
  5e3c7c:	e3a02004 	mov	r2, #4	; 0x4
  5e3c80:	e3a03000 	mov	r3, #0	; 0x0
  5e3c84:	e1a00004 	mov	r0, r4
  5e3c88:	e1a01007 	mov	r1, r7
  5e3c8c:	e1a0e00f 	mov	lr, pc
  5e3c90:	e59cf014 	ldr	pc, [ip, #20]
  5e3c94:	e2856e11 	add	r6, r5, #272	; 0x110
  5e3c98:	e1a00007 	mov	r0, r7
  5e3c9c:	e2857f45 	add	r7, r5, #276	; 0x114
  5e3ca0:	ebfd90c8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ca4:	e594c000 	ldr	ip, [r4]
  5e3ca8:	e3a02004 	mov	r2, #4	; 0x4
  5e3cac:	e3a03000 	mov	r3, #0	; 0x0
  5e3cb0:	e1a00004 	mov	r0, r4
  5e3cb4:	e1a01006 	mov	r1, r6
  5e3cb8:	e1a0e00f 	mov	lr, pc
  5e3cbc:	e59cf014 	ldr	pc, [ip, #20]
  5e3cc0:	e1a00006 	mov	r0, r6
  5e3cc4:	ebfd90bf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3cc8:	e594c000 	ldr	ip, [r4]
  5e3ccc:	e3a02004 	mov	r2, #4	; 0x4
  5e3cd0:	e3a03000 	mov	r3, #0	; 0x0
  5e3cd4:	e1a00004 	mov	r0, r4
  5e3cd8:	e1a01007 	mov	r1, r7
  5e3cdc:	e1a0e00f 	mov	lr, pc
  5e3ce0:	e59cf014 	ldr	pc, [ip, #20]
  5e3ce4:	e2856f46 	add	r6, r5, #280	; 0x118
  5e3ce8:	e1a00007 	mov	r0, r7
  5e3cec:	e2857f47 	add	r7, r5, #284	; 0x11c
  5e3cf0:	ebfd90b4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3cf4:	e594c000 	ldr	ip, [r4]
  5e3cf8:	e3a02004 	mov	r2, #4	; 0x4
  5e3cfc:	e3a03000 	mov	r3, #0	; 0x0
  5e3d00:	e1a00004 	mov	r0, r4
  5e3d04:	e1a01006 	mov	r1, r6
  5e3d08:	e1a0e00f 	mov	lr, pc
  5e3d0c:	e59cf014 	ldr	pc, [ip, #20]
  5e3d10:	e1a00006 	mov	r0, r6
  5e3d14:	ebfd90ab 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3d18:	e594c000 	ldr	ip, [r4]
  5e3d1c:	e3a02004 	mov	r2, #4	; 0x4
  5e3d20:	e3a03000 	mov	r3, #0	; 0x0
  5e3d24:	e1a00004 	mov	r0, r4
  5e3d28:	e1a01007 	mov	r1, r7
  5e3d2c:	e1a0e00f 	mov	lr, pc
  5e3d30:	e59cf014 	ldr	pc, [ip, #20]
  5e3d34:	e2856e12 	add	r6, r5, #288	; 0x120
  5e3d38:	e1a00007 	mov	r0, r7
  5e3d3c:	e2857f49 	add	r7, r5, #292	; 0x124
  5e3d40:	ebfd90a0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3d44:	e594c000 	ldr	ip, [r4]
  5e3d48:	e3a02004 	mov	r2, #4	; 0x4
  5e3d4c:	e3a03000 	mov	r3, #0	; 0x0
  5e3d50:	e1a00004 	mov	r0, r4
  5e3d54:	e1a01006 	mov	r1, r6
  5e3d58:	e1a0e00f 	mov	lr, pc
  5e3d5c:	e59cf014 	ldr	pc, [ip, #20]
  5e3d60:	e1a00006 	mov	r0, r6
  5e3d64:	ebfd9097 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3d68:	e594c000 	ldr	ip, [r4]
  5e3d6c:	e3a02004 	mov	r2, #4	; 0x4
  5e3d70:	e3a03000 	mov	r3, #0	; 0x0
  5e3d74:	e1a00004 	mov	r0, r4
  5e3d78:	e1a01007 	mov	r1, r7
  5e3d7c:	e1a0e00f 	mov	lr, pc
  5e3d80:	e59cf014 	ldr	pc, [ip, #20]
  5e3d84:	e2856f4a 	add	r6, r5, #296	; 0x128
  5e3d88:	e1a00007 	mov	r0, r7
  5e3d8c:	e2857f4b 	add	r7, r5, #300	; 0x12c
  5e3d90:	ebfd908c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3d94:	e594c000 	ldr	ip, [r4]
  5e3d98:	e3a02004 	mov	r2, #4	; 0x4
  5e3d9c:	e3a03000 	mov	r3, #0	; 0x0
  5e3da0:	e1a00004 	mov	r0, r4
  5e3da4:	e1a01006 	mov	r1, r6
  5e3da8:	e1a0e00f 	mov	lr, pc
  5e3dac:	e59cf014 	ldr	pc, [ip, #20]
  5e3db0:	e1a00006 	mov	r0, r6
  5e3db4:	ebfd9083 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3db8:	e594c000 	ldr	ip, [r4]
  5e3dbc:	e3a02004 	mov	r2, #4	; 0x4
  5e3dc0:	e3a03000 	mov	r3, #0	; 0x0
  5e3dc4:	e1a00004 	mov	r0, r4
  5e3dc8:	e1a01007 	mov	r1, r7
  5e3dcc:	e1a0e00f 	mov	lr, pc
  5e3dd0:	e59cf014 	ldr	pc, [ip, #20]
  5e3dd4:	e2856e13 	add	r6, r5, #304	; 0x130
  5e3dd8:	e1a00007 	mov	r0, r7
  5e3ddc:	e2857f4d 	add	r7, r5, #308	; 0x134
  5e3de0:	ebfd9078 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3de4:	e594c000 	ldr	ip, [r4]
  5e3de8:	e3a02004 	mov	r2, #4	; 0x4
  5e3dec:	e3a03000 	mov	r3, #0	; 0x0
  5e3df0:	e1a00004 	mov	r0, r4
  5e3df4:	e1a01006 	mov	r1, r6
  5e3df8:	e1a0e00f 	mov	lr, pc
  5e3dfc:	e59cf014 	ldr	pc, [ip, #20]
  5e3e00:	e1a00006 	mov	r0, r6
  5e3e04:	ebfd906f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3e08:	e594c000 	ldr	ip, [r4]
  5e3e0c:	e3a02004 	mov	r2, #4	; 0x4
  5e3e10:	e3a03000 	mov	r3, #0	; 0x0
  5e3e14:	e1a00004 	mov	r0, r4
  5e3e18:	e1a01007 	mov	r1, r7
  5e3e1c:	e1a0e00f 	mov	lr, pc
  5e3e20:	e59cf014 	ldr	pc, [ip, #20]
  5e3e24:	e2856f4e 	add	r6, r5, #312	; 0x138
  5e3e28:	e1a00007 	mov	r0, r7
  5e3e2c:	e2857f4f 	add	r7, r5, #316	; 0x13c
  5e3e30:	ebfd9064 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3e34:	e594c000 	ldr	ip, [r4]
  5e3e38:	e3a02004 	mov	r2, #4	; 0x4
  5e3e3c:	e3a03000 	mov	r3, #0	; 0x0
  5e3e40:	e1a00004 	mov	r0, r4
  5e3e44:	e1a01006 	mov	r1, r6
  5e3e48:	e1a0e00f 	mov	lr, pc
  5e3e4c:	e59cf014 	ldr	pc, [ip, #20]
  5e3e50:	e1a00006 	mov	r0, r6
  5e3e54:	ebfd905b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3e58:	e594c000 	ldr	ip, [r4]
  5e3e5c:	e3a02004 	mov	r2, #4	; 0x4
  5e3e60:	e3a03000 	mov	r3, #0	; 0x0
  5e3e64:	e1a00004 	mov	r0, r4
  5e3e68:	e1a01007 	mov	r1, r7
  5e3e6c:	e1a0e00f 	mov	lr, pc
  5e3e70:	e59cf014 	ldr	pc, [ip, #20]
  5e3e74:	e2856d05 	add	r6, r5, #320	; 0x140
  5e3e78:	e1a00007 	mov	r0, r7
  5e3e7c:	e2857f51 	add	r7, r5, #324	; 0x144
  5e3e80:	ebfd9050 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3e84:	e594c000 	ldr	ip, [r4]
  5e3e88:	e3a02004 	mov	r2, #4	; 0x4
  5e3e8c:	e3a03000 	mov	r3, #0	; 0x0
  5e3e90:	e1a00004 	mov	r0, r4
  5e3e94:	e1a01006 	mov	r1, r6
  5e3e98:	e1a0e00f 	mov	lr, pc
  5e3e9c:	e59cf014 	ldr	pc, [ip, #20]
  5e3ea0:	e1a00006 	mov	r0, r6
  5e3ea4:	ebfd9047 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ea8:	e594c000 	ldr	ip, [r4]
  5e3eac:	e3a02004 	mov	r2, #4	; 0x4
  5e3eb0:	e3a03000 	mov	r3, #0	; 0x0
  5e3eb4:	e1a00004 	mov	r0, r4
  5e3eb8:	e1a01007 	mov	r1, r7
  5e3ebc:	e1a0e00f 	mov	lr, pc
  5e3ec0:	e59cf014 	ldr	pc, [ip, #20]
  5e3ec4:	e2856f52 	add	r6, r5, #328	; 0x148
  5e3ec8:	e1a00007 	mov	r0, r7
  5e3ecc:	e2857f53 	add	r7, r5, #332	; 0x14c
  5e3ed0:	ebfd903c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ed4:	e594c000 	ldr	ip, [r4]
  5e3ed8:	e3a02004 	mov	r2, #4	; 0x4
  5e3edc:	e3a03000 	mov	r3, #0	; 0x0
  5e3ee0:	e1a00004 	mov	r0, r4
  5e3ee4:	e1a01006 	mov	r1, r6
  5e3ee8:	e1a0e00f 	mov	lr, pc
  5e3eec:	e59cf014 	ldr	pc, [ip, #20]
  5e3ef0:	e1a00006 	mov	r0, r6
  5e3ef4:	ebfd9033 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3ef8:	e594c000 	ldr	ip, [r4]
  5e3efc:	e3a02004 	mov	r2, #4	; 0x4
  5e3f00:	e3a03000 	mov	r3, #0	; 0x0
  5e3f04:	e1a00004 	mov	r0, r4
  5e3f08:	e1a01007 	mov	r1, r7
  5e3f0c:	e1a0e00f 	mov	lr, pc
  5e3f10:	e59cf014 	ldr	pc, [ip, #20]
  5e3f14:	e2856e15 	add	r6, r5, #336	; 0x150
  5e3f18:	e1a00007 	mov	r0, r7
  5e3f1c:	e2857f55 	add	r7, r5, #340	; 0x154
  5e3f20:	ebfd9028 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3f24:	e594c000 	ldr	ip, [r4]
  5e3f28:	e3a02004 	mov	r2, #4	; 0x4
  5e3f2c:	e3a03000 	mov	r3, #0	; 0x0
  5e3f30:	e1a00004 	mov	r0, r4
  5e3f34:	e1a01006 	mov	r1, r6
  5e3f38:	e1a0e00f 	mov	lr, pc
  5e3f3c:	e59cf014 	ldr	pc, [ip, #20]
  5e3f40:	e1a00006 	mov	r0, r6
  5e3f44:	ebfd901f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3f48:	e594c000 	ldr	ip, [r4]
  5e3f4c:	e3a02004 	mov	r2, #4	; 0x4
  5e3f50:	e3a03000 	mov	r3, #0	; 0x0
  5e3f54:	e1a00004 	mov	r0, r4
  5e3f58:	e1a01007 	mov	r1, r7
  5e3f5c:	e1a0e00f 	mov	lr, pc
  5e3f60:	e59cf014 	ldr	pc, [ip, #20]
  5e3f64:	e2856f56 	add	r6, r5, #344	; 0x158
  5e3f68:	e1a00007 	mov	r0, r7
  5e3f6c:	e2857f57 	add	r7, r5, #348	; 0x15c
  5e3f70:	ebfd9014 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3f74:	e594c000 	ldr	ip, [r4]
  5e3f78:	e3a02004 	mov	r2, #4	; 0x4
  5e3f7c:	e3a03000 	mov	r3, #0	; 0x0
  5e3f80:	e1a00004 	mov	r0, r4
  5e3f84:	e1a01006 	mov	r1, r6
  5e3f88:	e1a0e00f 	mov	lr, pc
  5e3f8c:	e59cf014 	ldr	pc, [ip, #20]
  5e3f90:	e1a00006 	mov	r0, r6
  5e3f94:	ebfd900b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3f98:	e594c000 	ldr	ip, [r4]
  5e3f9c:	e3a02004 	mov	r2, #4	; 0x4
  5e3fa0:	e3a03000 	mov	r3, #0	; 0x0
  5e3fa4:	e1a00004 	mov	r0, r4
  5e3fa8:	e1a01007 	mov	r1, r7
  5e3fac:	e1a0e00f 	mov	lr, pc
  5e3fb0:	e59cf014 	ldr	pc, [ip, #20]
  5e3fb4:	e2856e16 	add	r6, r5, #352	; 0x160
  5e3fb8:	e1a00007 	mov	r0, r7
  5e3fbc:	e2857f59 	add	r7, r5, #356	; 0x164
  5e3fc0:	ebfd9000 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3fc4:	e594c000 	ldr	ip, [r4]
  5e3fc8:	e3a02004 	mov	r2, #4	; 0x4
  5e3fcc:	e3a03000 	mov	r3, #0	; 0x0
  5e3fd0:	e1a00004 	mov	r0, r4
  5e3fd4:	e1a01006 	mov	r1, r6
  5e3fd8:	e1a0e00f 	mov	lr, pc
  5e3fdc:	e59cf014 	ldr	pc, [ip, #20]
  5e3fe0:	e1a00006 	mov	r0, r6
  5e3fe4:	ebfd8ff7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e3fe8:	e594c000 	ldr	ip, [r4]
  5e3fec:	e3a02004 	mov	r2, #4	; 0x4
  5e3ff0:	e3a03000 	mov	r3, #0	; 0x0
  5e3ff4:	e1a00004 	mov	r0, r4
  5e3ff8:	e1a01007 	mov	r1, r7
  5e3ffc:	e1a0e00f 	mov	lr, pc
  5e4000:	e59cf014 	ldr	pc, [ip, #20]
  5e4004:	e2856f5a 	add	r6, r5, #360	; 0x168
  5e4008:	e1a00007 	mov	r0, r7
  5e400c:	e2857f5b 	add	r7, r5, #364	; 0x16c
  5e4010:	ebfd8fec 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4014:	e594c000 	ldr	ip, [r4]
  5e4018:	e3a02004 	mov	r2, #4	; 0x4
  5e401c:	e3a03000 	mov	r3, #0	; 0x0
  5e4020:	e1a00004 	mov	r0, r4
  5e4024:	e1a01006 	mov	r1, r6
  5e4028:	e1a0e00f 	mov	lr, pc
  5e402c:	e59cf014 	ldr	pc, [ip, #20]
  5e4030:	e1a00006 	mov	r0, r6
  5e4034:	ebfd8fe3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4038:	e594c000 	ldr	ip, [r4]
  5e403c:	e3a02004 	mov	r2, #4	; 0x4
  5e4040:	e3a03000 	mov	r3, #0	; 0x0
  5e4044:	e1a00004 	mov	r0, r4
  5e4048:	e1a01007 	mov	r1, r7
  5e404c:	e1a0e00f 	mov	lr, pc
  5e4050:	e59cf014 	ldr	pc, [ip, #20]
  5e4054:	e2856e17 	add	r6, r5, #368	; 0x170
  5e4058:	e1a00007 	mov	r0, r7
  5e405c:	e2857f5d 	add	r7, r5, #372	; 0x174
  5e4060:	ebfd8fd8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4064:	e594c000 	ldr	ip, [r4]
  5e4068:	e3a02004 	mov	r2, #4	; 0x4
  5e406c:	e3a03000 	mov	r3, #0	; 0x0
  5e4070:	e1a00004 	mov	r0, r4
  5e4074:	e1a01006 	mov	r1, r6
  5e4078:	e1a0e00f 	mov	lr, pc
  5e407c:	e59cf014 	ldr	pc, [ip, #20]
  5e4080:	e1a00006 	mov	r0, r6
  5e4084:	ebfd8fcf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4088:	e594c000 	ldr	ip, [r4]
  5e408c:	e3a02004 	mov	r2, #4	; 0x4
  5e4090:	e3a03000 	mov	r3, #0	; 0x0
  5e4094:	e1a00004 	mov	r0, r4
  5e4098:	e1a01007 	mov	r1, r7
  5e409c:	e1a0e00f 	mov	lr, pc
  5e40a0:	e59cf014 	ldr	pc, [ip, #20]
  5e40a4:	e2856f5e 	add	r6, r5, #376	; 0x178
  5e40a8:	e1a00007 	mov	r0, r7
  5e40ac:	e2857f5f 	add	r7, r5, #380	; 0x17c
  5e40b0:	ebfd8fc4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e40b4:	e594c000 	ldr	ip, [r4]
  5e40b8:	e3a02004 	mov	r2, #4	; 0x4
  5e40bc:	e3a03000 	mov	r3, #0	; 0x0
  5e40c0:	e1a00004 	mov	r0, r4
  5e40c4:	e1a01006 	mov	r1, r6
  5e40c8:	e1a0e00f 	mov	lr, pc
  5e40cc:	e59cf014 	ldr	pc, [ip, #20]
  5e40d0:	e1a00006 	mov	r0, r6
  5e40d4:	ebfd8fbb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e40d8:	e594c000 	ldr	ip, [r4]
  5e40dc:	e3a02004 	mov	r2, #4	; 0x4
  5e40e0:	e3a03000 	mov	r3, #0	; 0x0
  5e40e4:	e1a00004 	mov	r0, r4
  5e40e8:	e1a01007 	mov	r1, r7
  5e40ec:	e1a0e00f 	mov	lr, pc
  5e40f0:	e59cf014 	ldr	pc, [ip, #20]
  5e40f4:	e2856d06 	add	r6, r5, #384	; 0x180
  5e40f8:	e1a00007 	mov	r0, r7
  5e40fc:	e2857f61 	add	r7, r5, #388	; 0x184
  5e4100:	ebfd8fb0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4104:	e594c000 	ldr	ip, [r4]
  5e4108:	e3a02004 	mov	r2, #4	; 0x4
  5e410c:	e3a03000 	mov	r3, #0	; 0x0
  5e4110:	e1a00004 	mov	r0, r4
  5e4114:	e1a01006 	mov	r1, r6
  5e4118:	e1a0e00f 	mov	lr, pc
  5e411c:	e59cf014 	ldr	pc, [ip, #20]
  5e4120:	e1a00006 	mov	r0, r6
  5e4124:	ebfd8fa7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4128:	e594c000 	ldr	ip, [r4]
  5e412c:	e3a02004 	mov	r2, #4	; 0x4
  5e4130:	e3a03000 	mov	r3, #0	; 0x0
  5e4134:	e1a00004 	mov	r0, r4
  5e4138:	e1a01007 	mov	r1, r7
  5e413c:	e1a0e00f 	mov	lr, pc
  5e4140:	e59cf014 	ldr	pc, [ip, #20]
  5e4144:	e2856f62 	add	r6, r5, #392	; 0x188
  5e4148:	e1a00007 	mov	r0, r7
  5e414c:	e2857f63 	add	r7, r5, #396	; 0x18c
  5e4150:	ebfd8f9c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4154:	e594c000 	ldr	ip, [r4]
  5e4158:	e3a02004 	mov	r2, #4	; 0x4
  5e415c:	e3a03000 	mov	r3, #0	; 0x0
  5e4160:	e1a00004 	mov	r0, r4
  5e4164:	e1a01006 	mov	r1, r6
  5e4168:	e1a0e00f 	mov	lr, pc
  5e416c:	e59cf014 	ldr	pc, [ip, #20]
  5e4170:	e1a00006 	mov	r0, r6
  5e4174:	ebfd8f93 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4178:	e594c000 	ldr	ip, [r4]
  5e417c:	e3a02004 	mov	r2, #4	; 0x4
  5e4180:	e3a03000 	mov	r3, #0	; 0x0
  5e4184:	e1a00004 	mov	r0, r4
  5e4188:	e1a01007 	mov	r1, r7
  5e418c:	e1a0e00f 	mov	lr, pc
  5e4190:	e59cf014 	ldr	pc, [ip, #20]
  5e4194:	e2856e19 	add	r6, r5, #400	; 0x190
  5e4198:	e1a00007 	mov	r0, r7
  5e419c:	e2857f66 	add	r7, r5, #408	; 0x198
  5e41a0:	ebfd8f88 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e41a4:	e594c000 	ldr	ip, [r4]
  5e41a8:	e285ef89 	add	lr, r5, #548	; 0x224
  5e41ac:	e3a02004 	mov	r2, #4	; 0x4
  5e41b0:	e58de010 	str	lr, [sp, #16]
  5e41b4:	e3a03000 	mov	r3, #0	; 0x0
  5e41b8:	e1a00004 	mov	r0, r4
  5e41bc:	e1a01006 	mov	r1, r6
  5e41c0:	e1a0e00f 	mov	lr, pc
  5e41c4:	e59cf014 	ldr	pc, [ip, #20]
  5e41c8:	e1a00006 	mov	r0, r6
  5e41cc:	e2856f65 	add	r6, r5, #404	; 0x194
  5e41d0:	ebfd8f7c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e41d4:	e285ef87 	add	lr, r5, #540	; 0x21c
  5e41d8:	e594c000 	ldr	ip, [r4]
  5e41dc:	e3a02004 	mov	r2, #4	; 0x4
  5e41e0:	e58de018 	str	lr, [sp, #24]
  5e41e4:	e3a03000 	mov	r3, #0	; 0x0
  5e41e8:	e2851e22 	add	r1, r5, #544	; 0x220
  5e41ec:	e1a00004 	mov	r0, r4
  5e41f0:	e58d1014 	str	r1, [sp, #20]
  5e41f4:	e1a01006 	mov	r1, r6
  5e41f8:	e2858f76 	add	r8, r5, #472	; 0x1d8
  5e41fc:	e1a0e00f 	mov	lr, pc
  5e4200:	e59cf014 	ldr	pc, [ip, #20]
  5e4204:	e1a00006 	mov	r0, r6
  5e4208:	ebfd8f6e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e420c:	e594c000 	ldr	ip, [r4]
  5e4210:	e3a02004 	mov	r2, #4	; 0x4
  5e4214:	e3a03000 	mov	r3, #0	; 0x0
  5e4218:	e2851f86 	add	r1, r5, #536	; 0x218
  5e421c:	e1a00004 	mov	r0, r4
  5e4220:	e58d101c 	str	r1, [sp, #28]
  5e4224:	e1a01007 	mov	r1, r7
  5e4228:	e1a0e00f 	mov	lr, pc
  5e422c:	e59cf014 	ldr	pc, [ip, #20]
  5e4230:	e2856f67 	add	r6, r5, #412	; 0x19c
  5e4234:	e1a00007 	mov	r0, r7
  5e4238:	e2857f69 	add	r7, r5, #420	; 0x1a4
  5e423c:	ebfd8f61 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4240:	e594c000 	ldr	ip, [r4]
  5e4244:	e285ef85 	add	lr, r5, #532	; 0x214
  5e4248:	e3a02004 	mov	r2, #4	; 0x4
  5e424c:	e58de020 	str	lr, [sp, #32]
  5e4250:	e3a03000 	mov	r3, #0	; 0x0
  5e4254:	e1a00004 	mov	r0, r4
  5e4258:	e1a01006 	mov	r1, r6
  5e425c:	e1a0e00f 	mov	lr, pc
  5e4260:	e59cf014 	ldr	pc, [ip, #20]
  5e4264:	e1a00006 	mov	r0, r6
  5e4268:	e2856e1a 	add	r6, r5, #416	; 0x1a0
  5e426c:	ebfd8f55 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4270:	e285ef83 	add	lr, r5, #524	; 0x20c
  5e4274:	e594c000 	ldr	ip, [r4]
  5e4278:	e3a02004 	mov	r2, #4	; 0x4
  5e427c:	e58de028 	str	lr, [sp, #40]
  5e4280:	e3a03000 	mov	r3, #0	; 0x0
  5e4284:	e2851e21 	add	r1, r5, #528	; 0x210
  5e4288:	e1a00004 	mov	r0, r4
  5e428c:	e58d1024 	str	r1, [sp, #36]
  5e4290:	e1a01006 	mov	r1, r6
  5e4294:	e285af77 	add	sl, r5, #476	; 0x1dc
  5e4298:	e1a0e00f 	mov	lr, pc
  5e429c:	e59cf014 	ldr	pc, [ip, #20]
  5e42a0:	e1a00006 	mov	r0, r6
  5e42a4:	ebfd8f47 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e42a8:	e594c000 	ldr	ip, [r4]
  5e42ac:	e3a02004 	mov	r2, #4	; 0x4
  5e42b0:	e3a03000 	mov	r3, #0	; 0x0
  5e42b4:	e2851f82 	add	r1, r5, #520	; 0x208
  5e42b8:	e1a00004 	mov	r0, r4
  5e42bc:	e58d102c 	str	r1, [sp, #44]
  5e42c0:	e1a01007 	mov	r1, r7
  5e42c4:	e1a0e00f 	mov	lr, pc
  5e42c8:	e59cf014 	ldr	pc, [ip, #20]
  5e42cc:	e2856f6a 	add	r6, r5, #424	; 0x1a8
  5e42d0:	e1a00007 	mov	r0, r7
  5e42d4:	e2857e1b 	add	r7, r5, #432	; 0x1b0
  5e42d8:	ebfd8f3a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e42dc:	e594c000 	ldr	ip, [r4]
  5e42e0:	e285ef81 	add	lr, r5, #516	; 0x204
  5e42e4:	e3a02004 	mov	r2, #4	; 0x4
  5e42e8:	e58de030 	str	lr, [sp, #48]
  5e42ec:	e3a03000 	mov	r3, #0	; 0x0
  5e42f0:	e1a00004 	mov	r0, r4
  5e42f4:	e1a01006 	mov	r1, r6
  5e42f8:	e1a0e00f 	mov	lr, pc
  5e42fc:	e59cf014 	ldr	pc, [ip, #20]
  5e4300:	e1a00006 	mov	r0, r6
  5e4304:	e2856f6b 	add	r6, r5, #428	; 0x1ac
  5e4308:	ebfd8f2e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e430c:	e285ef7f 	add	lr, r5, #508	; 0x1fc
  5e4310:	e594c000 	ldr	ip, [r4]
  5e4314:	e3a02004 	mov	r2, #4	; 0x4
  5e4318:	e58de038 	str	lr, [sp, #56]
  5e431c:	e3a03000 	mov	r3, #0	; 0x0
  5e4320:	e2851c02 	add	r1, r5, #512	; 0x200
  5e4324:	e1a00004 	mov	r0, r4
  5e4328:	e58d1034 	str	r1, [sp, #52]
  5e432c:	e1a01006 	mov	r1, r6
  5e4330:	e2859e1e 	add	r9, r5, #480	; 0x1e0
  5e4334:	e1a0e00f 	mov	lr, pc
  5e4338:	e59cf014 	ldr	pc, [ip, #20]
  5e433c:	e1a00006 	mov	r0, r6
  5e4340:	ebfd8f20 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4344:	e594c000 	ldr	ip, [r4]
  5e4348:	e3a02004 	mov	r2, #4	; 0x4
  5e434c:	e3a03000 	mov	r3, #0	; 0x0
  5e4350:	e2851f7e 	add	r1, r5, #504	; 0x1f8
  5e4354:	e1a00004 	mov	r0, r4
  5e4358:	e58d103c 	str	r1, [sp, #60]
  5e435c:	e1a01007 	mov	r1, r7
  5e4360:	e1a0e00f 	mov	lr, pc
  5e4364:	e59cf014 	ldr	pc, [ip, #20]
  5e4368:	e2856f6d 	add	r6, r5, #436	; 0x1b4
  5e436c:	e1a00007 	mov	r0, r7
  5e4370:	e2857f6f 	add	r7, r5, #444	; 0x1bc
  5e4374:	ebfd8f13 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4378:	e594c000 	ldr	ip, [r4]
  5e437c:	e285ef7d 	add	lr, r5, #500	; 0x1f4
  5e4380:	e3a02004 	mov	r2, #4	; 0x4
  5e4384:	e58de040 	str	lr, [sp, #64]
  5e4388:	e3a03000 	mov	r3, #0	; 0x0
  5e438c:	e1a00004 	mov	r0, r4
  5e4390:	e1a01006 	mov	r1, r6
  5e4394:	e1a0e00f 	mov	lr, pc
  5e4398:	e59cf014 	ldr	pc, [ip, #20]
  5e439c:	e1a00006 	mov	r0, r6
  5e43a0:	e2856f6e 	add	r6, r5, #440	; 0x1b8
  5e43a4:	ebfd8f07 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e43a8:	e285ef7b 	add	lr, r5, #492	; 0x1ec
  5e43ac:	e594c000 	ldr	ip, [r4]
  5e43b0:	e3a02004 	mov	r2, #4	; 0x4
  5e43b4:	e58de048 	str	lr, [sp, #72]
  5e43b8:	e3a03000 	mov	r3, #0	; 0x0
  5e43bc:	e2851e1f 	add	r1, r5, #496	; 0x1f0
  5e43c0:	e1a00004 	mov	r0, r4
  5e43c4:	e58d1044 	str	r1, [sp, #68]
  5e43c8:	e1a01006 	mov	r1, r6
  5e43cc:	e285bf79 	add	fp, r5, #484	; 0x1e4
  5e43d0:	e1a0e00f 	mov	lr, pc
  5e43d4:	e59cf014 	ldr	pc, [ip, #20]
  5e43d8:	e1a00006 	mov	r0, r6
  5e43dc:	ebfd8ef9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e43e0:	e594c000 	ldr	ip, [r4]
  5e43e4:	e3a02004 	mov	r2, #4	; 0x4
  5e43e8:	e3a03000 	mov	r3, #0	; 0x0
  5e43ec:	e2851f7a 	add	r1, r5, #488	; 0x1e8
  5e43f0:	e1a00004 	mov	r0, r4
  5e43f4:	e58d104c 	str	r1, [sp, #76]
  5e43f8:	e1a01007 	mov	r1, r7
  5e43fc:	e1a0e00f 	mov	lr, pc
  5e4400:	e59cf014 	ldr	pc, [ip, #20]
  5e4404:	e2856d07 	add	r6, r5, #448	; 0x1c0
  5e4408:	e1a00007 	mov	r0, r7
  5e440c:	e2857f72 	add	r7, r5, #456	; 0x1c8
  5e4410:	ebfd8eec 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4414:	e594c000 	ldr	ip, [r4]
  5e4418:	e3a02004 	mov	r2, #4	; 0x4
  5e441c:	e3a03000 	mov	r3, #0	; 0x0
  5e4420:	e1a00004 	mov	r0, r4
  5e4424:	e1a01006 	mov	r1, r6
  5e4428:	e1a0e00f 	mov	lr, pc
  5e442c:	e59cf014 	ldr	pc, [ip, #20]
  5e4430:	e1a00006 	mov	r0, r6
  5e4434:	e2856f71 	add	r6, r5, #452	; 0x1c4
  5e4438:	ebfd8ee2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e443c:	e594c000 	ldr	ip, [r4]
  5e4440:	e3a02004 	mov	r2, #4	; 0x4
  5e4444:	e3a03000 	mov	r3, #0	; 0x0
  5e4448:	e1a00004 	mov	r0, r4
  5e444c:	e1a01006 	mov	r1, r6
  5e4450:	e1a0e00f 	mov	lr, pc
  5e4454:	e59cf014 	ldr	pc, [ip, #20]
  5e4458:	e1a00006 	mov	r0, r6
  5e445c:	ebfd8ed9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4460:	e594c000 	ldr	ip, [r4]
  5e4464:	e3a02004 	mov	r2, #4	; 0x4
  5e4468:	e3a03000 	mov	r3, #0	; 0x0
  5e446c:	e1a00004 	mov	r0, r4
  5e4470:	e1a01007 	mov	r1, r7
  5e4474:	e1a0e00f 	mov	lr, pc
  5e4478:	e59cf014 	ldr	pc, [ip, #20]
  5e447c:	e2856f73 	add	r6, r5, #460	; 0x1cc
  5e4480:	e1a00007 	mov	r0, r7
  5e4484:	e2857f75 	add	r7, r5, #468	; 0x1d4
  5e4488:	ebfd8ece 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e448c:	e594c000 	ldr	ip, [r4]
  5e4490:	e3a02004 	mov	r2, #4	; 0x4
  5e4494:	e3a03000 	mov	r3, #0	; 0x0
  5e4498:	e1a00004 	mov	r0, r4
  5e449c:	e1a01006 	mov	r1, r6
  5e44a0:	e1a0e00f 	mov	lr, pc
  5e44a4:	e59cf014 	ldr	pc, [ip, #20]
  5e44a8:	e1a00006 	mov	r0, r6
  5e44ac:	e2856e1d 	add	r6, r5, #464	; 0x1d0
  5e44b0:	ebfd8ec4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e44b4:	e594c000 	ldr	ip, [r4]
  5e44b8:	e3a02004 	mov	r2, #4	; 0x4
  5e44bc:	e3a03000 	mov	r3, #0	; 0x0
  5e44c0:	e1a00004 	mov	r0, r4
  5e44c4:	e1a01006 	mov	r1, r6
  5e44c8:	e1a0e00f 	mov	lr, pc
  5e44cc:	e59cf014 	ldr	pc, [ip, #20]
  5e44d0:	e1a00006 	mov	r0, r6
  5e44d4:	ebfd8ebb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e44d8:	e594c000 	ldr	ip, [r4]
  5e44dc:	e285ef8a 	add	lr, r5, #552	; 0x228
  5e44e0:	e3a02004 	mov	r2, #4	; 0x4
  5e44e4:	e58de00c 	str	lr, [sp, #12]
  5e44e8:	e3a03000 	mov	r3, #0	; 0x0
  5e44ec:	e1a00004 	mov	r0, r4
  5e44f0:	e1a01007 	mov	r1, r7
  5e44f4:	e1a0e00f 	mov	lr, pc
  5e44f8:	e59cf014 	ldr	pc, [ip, #20]
  5e44fc:	e1a00007 	mov	r0, r7
  5e4500:	ebfd8eb0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4504:	e594c000 	ldr	ip, [r4]
  5e4508:	e285ef8b 	add	lr, r5, #556	; 0x22c
  5e450c:	e3a02004 	mov	r2, #4	; 0x4
  5e4510:	e58de008 	str	lr, [sp, #8]
  5e4514:	e3a03000 	mov	r3, #0	; 0x0
  5e4518:	e1a00004 	mov	r0, r4
  5e451c:	e1a01008 	mov	r1, r8
  5e4520:	e1a0e00f 	mov	lr, pc
  5e4524:	e59cf014 	ldr	pc, [ip, #20]
  5e4528:	e1a00008 	mov	r0, r8
  5e452c:	ebfd8ea5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4530:	e285ee23 	add	lr, r5, #560	; 0x230
  5e4534:	e594c000 	ldr	ip, [r4]
  5e4538:	e3a02004 	mov	r2, #4	; 0x4
  5e453c:	e58de004 	str	lr, [sp, #4]
  5e4540:	e3a03000 	mov	r3, #0	; 0x0
  5e4544:	e1a00004 	mov	r0, r4
  5e4548:	e1a0100a 	mov	r1, sl
  5e454c:	e1a0e00f 	mov	lr, pc
  5e4550:	e59cf014 	ldr	pc, [ip, #20]
  5e4554:	e1a0000a 	mov	r0, sl
  5e4558:	ebfd8e9a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e455c:	e594c000 	ldr	ip, [r4]
  5e4560:	e3a02004 	mov	r2, #4	; 0x4
  5e4564:	e3a03000 	mov	r3, #0	; 0x0
  5e4568:	e1a00004 	mov	r0, r4
  5e456c:	e1a01009 	mov	r1, r9
  5e4570:	e1a0e00f 	mov	lr, pc
  5e4574:	e59cf014 	ldr	pc, [ip, #20]
  5e4578:	e1a00009 	mov	r0, r9
  5e457c:	ebfd8e91 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4580:	e594c000 	ldr	ip, [r4]
  5e4584:	e3a02004 	mov	r2, #4	; 0x4
  5e4588:	e3a03000 	mov	r3, #0	; 0x0
  5e458c:	e1a00004 	mov	r0, r4
  5e4590:	e1a0100b 	mov	r1, fp
  5e4594:	e1a0e00f 	mov	lr, pc
  5e4598:	e59cf014 	ldr	pc, [ip, #20]
  5e459c:	e1a0000b 	mov	r0, fp
  5e45a0:	ebfd8e88 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e45a4:	e594c000 	ldr	ip, [r4]
  5e45a8:	e3a02004 	mov	r2, #4	; 0x4
  5e45ac:	e3a03000 	mov	r3, #0	; 0x0
  5e45b0:	e1a00004 	mov	r0, r4
  5e45b4:	e59d104c 	ldr	r1, [sp, #76]
  5e45b8:	e1a0e00f 	mov	lr, pc
  5e45bc:	e59cf014 	ldr	pc, [ip, #20]
  5e45c0:	e59d004c 	ldr	r0, [sp, #76]
  5e45c4:	ebfd8e7f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e45c8:	e594c000 	ldr	ip, [r4]
  5e45cc:	e3a02004 	mov	r2, #4	; 0x4
  5e45d0:	e3a03000 	mov	r3, #0	; 0x0
  5e45d4:	e1a00004 	mov	r0, r4
  5e45d8:	e59d1048 	ldr	r1, [sp, #72]
  5e45dc:	e1a0e00f 	mov	lr, pc
  5e45e0:	e59cf014 	ldr	pc, [ip, #20]
  5e45e4:	e59d0048 	ldr	r0, [sp, #72]
  5e45e8:	ebfd8e76 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e45ec:	e594c000 	ldr	ip, [r4]
  5e45f0:	e3a02004 	mov	r2, #4	; 0x4
  5e45f4:	e3a03000 	mov	r3, #0	; 0x0
  5e45f8:	e1a00004 	mov	r0, r4
  5e45fc:	e59d1044 	ldr	r1, [sp, #68]
  5e4600:	e1a0e00f 	mov	lr, pc
  5e4604:	e59cf014 	ldr	pc, [ip, #20]
  5e4608:	e59d0044 	ldr	r0, [sp, #68]
  5e460c:	ebfd8e6d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4610:	e594c000 	ldr	ip, [r4]
  5e4614:	e3a02004 	mov	r2, #4	; 0x4
  5e4618:	e3a03000 	mov	r3, #0	; 0x0
  5e461c:	e1a00004 	mov	r0, r4
  5e4620:	e59d1040 	ldr	r1, [sp, #64]
  5e4624:	e1a0e00f 	mov	lr, pc
  5e4628:	e59cf014 	ldr	pc, [ip, #20]
  5e462c:	e59d0040 	ldr	r0, [sp, #64]
  5e4630:	ebfd8e64 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4634:	e594c000 	ldr	ip, [r4]
  5e4638:	e285ef93 	add	lr, r5, #588	; 0x24c
  5e463c:	e3a02004 	mov	r2, #4	; 0x4
  5e4640:	e58de054 	str	lr, [sp, #84]
  5e4644:	e3a03000 	mov	r3, #0	; 0x0
  5e4648:	e1a00004 	mov	r0, r4
  5e464c:	e59d103c 	ldr	r1, [sp, #60]
  5e4650:	e1a0e00f 	mov	lr, pc
  5e4654:	e59cf014 	ldr	pc, [ip, #20]
  5e4658:	e59d003c 	ldr	r0, [sp, #60]
  5e465c:	ebfd8e59 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4660:	e594c000 	ldr	ip, [r4]
  5e4664:	e285ee25 	add	lr, r5, #592	; 0x250
  5e4668:	e3a02004 	mov	r2, #4	; 0x4
  5e466c:	e58de050 	str	lr, [sp, #80]
  5e4670:	e3a03000 	mov	r3, #0	; 0x0
  5e4674:	e1a00004 	mov	r0, r4
  5e4678:	e59d1038 	ldr	r1, [sp, #56]
  5e467c:	e1a0e00f 	mov	lr, pc
  5e4680:	e59cf014 	ldr	pc, [ip, #20]
  5e4684:	e59d0038 	ldr	r0, [sp, #56]
  5e4688:	ebfd8e4e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e468c:	e594c000 	ldr	ip, [r4]
  5e4690:	e285ef95 	add	lr, r5, #596	; 0x254
  5e4694:	e3a02004 	mov	r2, #4	; 0x4
  5e4698:	e58de04c 	str	lr, [sp, #76]
  5e469c:	e3a03000 	mov	r3, #0	; 0x0
  5e46a0:	e1a00004 	mov	r0, r4
  5e46a4:	e59d1034 	ldr	r1, [sp, #52]
  5e46a8:	e1a0e00f 	mov	lr, pc
  5e46ac:	e59cf014 	ldr	pc, [ip, #20]
  5e46b0:	e59d0034 	ldr	r0, [sp, #52]
  5e46b4:	ebfd8e43 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e46b8:	e594c000 	ldr	ip, [r4]
  5e46bc:	e285ef96 	add	lr, r5, #600	; 0x258
  5e46c0:	e3a02004 	mov	r2, #4	; 0x4
  5e46c4:	e58de048 	str	lr, [sp, #72]
  5e46c8:	e3a03000 	mov	r3, #0	; 0x0
  5e46cc:	e1a00004 	mov	r0, r4
  5e46d0:	e59d1030 	ldr	r1, [sp, #48]
  5e46d4:	e1a0e00f 	mov	lr, pc
  5e46d8:	e59cf014 	ldr	pc, [ip, #20]
  5e46dc:	e59d0030 	ldr	r0, [sp, #48]
  5e46e0:	ebfd8e38 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e46e4:	e594c000 	ldr	ip, [r4]
  5e46e8:	e285ef97 	add	lr, r5, #604	; 0x25c
  5e46ec:	e3a02004 	mov	r2, #4	; 0x4
  5e46f0:	e58de044 	str	lr, [sp, #68]
  5e46f4:	e3a03000 	mov	r3, #0	; 0x0
  5e46f8:	e1a00004 	mov	r0, r4
  5e46fc:	e59d102c 	ldr	r1, [sp, #44]
  5e4700:	e1a0e00f 	mov	lr, pc
  5e4704:	e59cf014 	ldr	pc, [ip, #20]
  5e4708:	e59d002c 	ldr	r0, [sp, #44]
  5e470c:	ebfd8e2d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4710:	e594c000 	ldr	ip, [r4]
  5e4714:	e285ee26 	add	lr, r5, #608	; 0x260
  5e4718:	e3a02004 	mov	r2, #4	; 0x4
  5e471c:	e58de040 	str	lr, [sp, #64]
  5e4720:	e3a03000 	mov	r3, #0	; 0x0
  5e4724:	e1a00004 	mov	r0, r4
  5e4728:	e59d1028 	ldr	r1, [sp, #40]
  5e472c:	e1a0e00f 	mov	lr, pc
  5e4730:	e59cf014 	ldr	pc, [ip, #20]
  5e4734:	e59d0028 	ldr	r0, [sp, #40]
  5e4738:	ebfd8e22 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e473c:	e594c000 	ldr	ip, [r4]
  5e4740:	e285ef99 	add	lr, r5, #612	; 0x264
  5e4744:	e3a02004 	mov	r2, #4	; 0x4
  5e4748:	e58de03c 	str	lr, [sp, #60]
  5e474c:	e3a03000 	mov	r3, #0	; 0x0
  5e4750:	e1a00004 	mov	r0, r4
  5e4754:	e59d1024 	ldr	r1, [sp, #36]
  5e4758:	e1a0e00f 	mov	lr, pc
  5e475c:	e59cf014 	ldr	pc, [ip, #20]
  5e4760:	e59d0024 	ldr	r0, [sp, #36]
  5e4764:	ebfd8e17 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4768:	e594c000 	ldr	ip, [r4]
  5e476c:	e285ef9a 	add	lr, r5, #616	; 0x268
  5e4770:	e3a02004 	mov	r2, #4	; 0x4
  5e4774:	e58de038 	str	lr, [sp, #56]
  5e4778:	e3a03000 	mov	r3, #0	; 0x0
  5e477c:	e1a00004 	mov	r0, r4
  5e4780:	e59d1020 	ldr	r1, [sp, #32]
  5e4784:	e1a0e00f 	mov	lr, pc
  5e4788:	e59cf014 	ldr	pc, [ip, #20]
  5e478c:	e59d0020 	ldr	r0, [sp, #32]
  5e4790:	ebfd8e0c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4794:	e594c000 	ldr	ip, [r4]
  5e4798:	e285ef9b 	add	lr, r5, #620	; 0x26c
  5e479c:	e3a02004 	mov	r2, #4	; 0x4
  5e47a0:	e58de034 	str	lr, [sp, #52]
  5e47a4:	e3a03000 	mov	r3, #0	; 0x0
  5e47a8:	e1a00004 	mov	r0, r4
  5e47ac:	e59d101c 	ldr	r1, [sp, #28]
  5e47b0:	e1a0e00f 	mov	lr, pc
  5e47b4:	e59cf014 	ldr	pc, [ip, #20]
  5e47b8:	e59d001c 	ldr	r0, [sp, #28]
  5e47bc:	ebfd8e01 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e47c0:	e594c000 	ldr	ip, [r4]
  5e47c4:	e285ee27 	add	lr, r5, #624	; 0x270
  5e47c8:	e3a02004 	mov	r2, #4	; 0x4
  5e47cc:	e58de030 	str	lr, [sp, #48]
  5e47d0:	e3a03000 	mov	r3, #0	; 0x0
  5e47d4:	e1a00004 	mov	r0, r4
  5e47d8:	e59d1018 	ldr	r1, [sp, #24]
  5e47dc:	e1a0e00f 	mov	lr, pc
  5e47e0:	e59cf014 	ldr	pc, [ip, #20]
  5e47e4:	e59d0018 	ldr	r0, [sp, #24]
  5e47e8:	ebfd8df6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e47ec:	e594c000 	ldr	ip, [r4]
  5e47f0:	e285ef9d 	add	lr, r5, #628	; 0x274
  5e47f4:	e3a02004 	mov	r2, #4	; 0x4
  5e47f8:	e58de02c 	str	lr, [sp, #44]
  5e47fc:	e3a03000 	mov	r3, #0	; 0x0
  5e4800:	e1a00004 	mov	r0, r4
  5e4804:	e59d1014 	ldr	r1, [sp, #20]
  5e4808:	e1a0e00f 	mov	lr, pc
  5e480c:	e59cf014 	ldr	pc, [ip, #20]
  5e4810:	e59d0014 	ldr	r0, [sp, #20]
  5e4814:	ebfd8deb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4818:	e594c000 	ldr	ip, [r4]
  5e481c:	e285ef9e 	add	lr, r5, #632	; 0x278
  5e4820:	e3a02004 	mov	r2, #4	; 0x4
  5e4824:	e58de028 	str	lr, [sp, #40]
  5e4828:	e3a03000 	mov	r3, #0	; 0x0
  5e482c:	e1a00004 	mov	r0, r4
  5e4830:	e59d1010 	ldr	r1, [sp, #16]
  5e4834:	e1a0e00f 	mov	lr, pc
  5e4838:	e59cf014 	ldr	pc, [ip, #20]
  5e483c:	e59d0010 	ldr	r0, [sp, #16]
  5e4840:	ebfd8de0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4844:	e594c000 	ldr	ip, [r4]
  5e4848:	e285ef9f 	add	lr, r5, #636	; 0x27c
  5e484c:	e3a02004 	mov	r2, #4	; 0x4
  5e4850:	e58de024 	str	lr, [sp, #36]
  5e4854:	e3a03000 	mov	r3, #0	; 0x0
  5e4858:	e1a00004 	mov	r0, r4
  5e485c:	e59d100c 	ldr	r1, [sp, #12]
  5e4860:	e1a0e00f 	mov	lr, pc
  5e4864:	e59cf014 	ldr	pc, [ip, #20]
  5e4868:	e59d000c 	ldr	r0, [sp, #12]
  5e486c:	ebfd8dd5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4870:	e594c000 	ldr	ip, [r4]
  5e4874:	e285ed0a 	add	lr, r5, #640	; 0x280
  5e4878:	e3a02004 	mov	r2, #4	; 0x4
  5e487c:	e58de020 	str	lr, [sp, #32]
  5e4880:	e3a03000 	mov	r3, #0	; 0x0
  5e4884:	e1a00004 	mov	r0, r4
  5e4888:	e59d1008 	ldr	r1, [sp, #8]
  5e488c:	e1a0e00f 	mov	lr, pc
  5e4890:	e59cf014 	ldr	pc, [ip, #20]
  5e4894:	e59d0008 	ldr	r0, [sp, #8]
  5e4898:	ebfd8dca 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e489c:	e594c000 	ldr	ip, [r4]
  5e48a0:	e285efa1 	add	lr, r5, #644	; 0x284
  5e48a4:	e3a02004 	mov	r2, #4	; 0x4
  5e48a8:	e58de01c 	str	lr, [sp, #28]
  5e48ac:	e3a03000 	mov	r3, #0	; 0x0
  5e48b0:	e1a00004 	mov	r0, r4
  5e48b4:	e59d1004 	ldr	r1, [sp, #4]
  5e48b8:	e1a0e00f 	mov	lr, pc
  5e48bc:	e59cf014 	ldr	pc, [ip, #20]
  5e48c0:	e2857f8d 	add	r7, r5, #564	; 0x234
  5e48c4:	e59d0004 	ldr	r0, [sp, #4]
  5e48c8:	e2856f8e 	add	r6, r5, #568	; 0x238
  5e48cc:	ebfd8dbd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e48d0:	e594c000 	ldr	ip, [r4]
  5e48d4:	e285efa2 	add	lr, r5, #648	; 0x288
  5e48d8:	e3a02004 	mov	r2, #4	; 0x4
  5e48dc:	e58de018 	str	lr, [sp, #24]
  5e48e0:	e3a03000 	mov	r3, #0	; 0x0
  5e48e4:	e1a00004 	mov	r0, r4
  5e48e8:	e1a01007 	mov	r1, r7
  5e48ec:	e1a0e00f 	mov	lr, pc
  5e48f0:	e59cf014 	ldr	pc, [ip, #20]
  5e48f4:	e1a00007 	mov	r0, r7
  5e48f8:	ebfd8db2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e48fc:	e594c000 	ldr	ip, [r4]
  5e4900:	e285efa3 	add	lr, r5, #652	; 0x28c
  5e4904:	e3a02004 	mov	r2, #4	; 0x4
  5e4908:	e58de014 	str	lr, [sp, #20]
  5e490c:	e3a03000 	mov	r3, #0	; 0x0
  5e4910:	e1a00004 	mov	r0, r4
  5e4914:	e1a01006 	mov	r1, r6
  5e4918:	e1a0e00f 	mov	lr, pc
  5e491c:	e59cf014 	ldr	pc, [ip, #20]
  5e4920:	e2858f8f 	add	r8, r5, #572	; 0x23c
  5e4924:	e1a00006 	mov	r0, r6
  5e4928:	e285ad09 	add	sl, r5, #576	; 0x240
  5e492c:	ebfd8da5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4930:	e594c000 	ldr	ip, [r4]
  5e4934:	e285ee29 	add	lr, r5, #656	; 0x290
  5e4938:	e3a02004 	mov	r2, #4	; 0x4
  5e493c:	e58de010 	str	lr, [sp, #16]
  5e4940:	e3a03000 	mov	r3, #0	; 0x0
  5e4944:	e1a00004 	mov	r0, r4
  5e4948:	e1a01008 	mov	r1, r8
  5e494c:	e1a0e00f 	mov	lr, pc
  5e4950:	e59cf014 	ldr	pc, [ip, #20]
  5e4954:	e1a00008 	mov	r0, r8
  5e4958:	ebfd8d9a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e495c:	e285efa5 	add	lr, r5, #660	; 0x294
  5e4960:	e594c000 	ldr	ip, [r4]
  5e4964:	e3a02004 	mov	r2, #4	; 0x4
  5e4968:	e58de00c 	str	lr, [sp, #12]
  5e496c:	e3a03000 	mov	r3, #0	; 0x0
  5e4970:	e1a00004 	mov	r0, r4
  5e4974:	e1a0100a 	mov	r1, sl
  5e4978:	e1a0e00f 	mov	lr, pc
  5e497c:	e59cf014 	ldr	pc, [ip, #20]
  5e4980:	e2859f91 	add	r9, r5, #580	; 0x244
  5e4984:	e1a0000a 	mov	r0, sl
  5e4988:	e285bf92 	add	fp, r5, #584	; 0x248
  5e498c:	ebfd8d8d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4990:	e594c000 	ldr	ip, [r4]
  5e4994:	e3a02004 	mov	r2, #4	; 0x4
  5e4998:	e3a03000 	mov	r3, #0	; 0x0
  5e499c:	e1a00004 	mov	r0, r4
  5e49a0:	e1a01009 	mov	r1, r9
  5e49a4:	e1a0e00f 	mov	lr, pc
  5e49a8:	e59cf014 	ldr	pc, [ip, #20]
  5e49ac:	e1a00009 	mov	r0, r9
  5e49b0:	ebfd8d84 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e49b4:	e594c000 	ldr	ip, [r4]
  5e49b8:	e285efa7 	add	lr, r5, #668	; 0x29c
  5e49bc:	e3a02004 	mov	r2, #4	; 0x4
  5e49c0:	e58de008 	str	lr, [sp, #8]
  5e49c4:	e3a03000 	mov	r3, #0	; 0x0
  5e49c8:	e1a00004 	mov	r0, r4
  5e49cc:	e1a0100b 	mov	r1, fp
  5e49d0:	e1a0e00f 	mov	lr, pc
  5e49d4:	e59cf014 	ldr	pc, [ip, #20]
  5e49d8:	e1a0000b 	mov	r0, fp
  5e49dc:	ebfd8d79 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e49e0:	e285ee2a 	add	lr, r5, #672	; 0x2a0
  5e49e4:	e594c000 	ldr	ip, [r4]
  5e49e8:	e3a02004 	mov	r2, #4	; 0x4
  5e49ec:	e58de004 	str	lr, [sp, #4]
  5e49f0:	e3a03000 	mov	r3, #0	; 0x0
  5e49f4:	e1a00004 	mov	r0, r4
  5e49f8:	e59d1054 	ldr	r1, [sp, #84]
  5e49fc:	e1a0e00f 	mov	lr, pc
  5e4a00:	e59cf014 	ldr	pc, [ip, #20]
  5e4a04:	e59d0054 	ldr	r0, [sp, #84]
  5e4a08:	ebfd8d6e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4a0c:	e594c000 	ldr	ip, [r4]
  5e4a10:	e3a02004 	mov	r2, #4	; 0x4
  5e4a14:	e3a03000 	mov	r3, #0	; 0x0
  5e4a18:	e1a00004 	mov	r0, r4
  5e4a1c:	e59d1050 	ldr	r1, [sp, #80]
  5e4a20:	e1a0e00f 	mov	lr, pc
  5e4a24:	e59cf014 	ldr	pc, [ip, #20]
  5e4a28:	e59d0050 	ldr	r0, [sp, #80]
  5e4a2c:	ebfd8d65 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4a30:	e594c000 	ldr	ip, [r4]
  5e4a34:	e3a02004 	mov	r2, #4	; 0x4
  5e4a38:	e3a03000 	mov	r3, #0	; 0x0
  5e4a3c:	e1a00004 	mov	r0, r4
  5e4a40:	e59d104c 	ldr	r1, [sp, #76]
  5e4a44:	e1a0e00f 	mov	lr, pc
  5e4a48:	e59cf014 	ldr	pc, [ip, #20]
  5e4a4c:	e59d004c 	ldr	r0, [sp, #76]
  5e4a50:	ebfd8d5c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4a54:	e594c000 	ldr	ip, [r4]
  5e4a58:	e3a02004 	mov	r2, #4	; 0x4
  5e4a5c:	e3a03000 	mov	r3, #0	; 0x0
  5e4a60:	e1a00004 	mov	r0, r4
  5e4a64:	e59d1048 	ldr	r1, [sp, #72]
  5e4a68:	e1a0e00f 	mov	lr, pc
  5e4a6c:	e59cf014 	ldr	pc, [ip, #20]
  5e4a70:	e59d0048 	ldr	r0, [sp, #72]
  5e4a74:	ebfd8d53 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4a78:	e594c000 	ldr	ip, [r4]
  5e4a7c:	e3a02004 	mov	r2, #4	; 0x4
  5e4a80:	e3a03000 	mov	r3, #0	; 0x0
  5e4a84:	e1a00004 	mov	r0, r4
  5e4a88:	e59d1044 	ldr	r1, [sp, #68]
  5e4a8c:	e1a0e00f 	mov	lr, pc
  5e4a90:	e59cf014 	ldr	pc, [ip, #20]
  5e4a94:	e59d0044 	ldr	r0, [sp, #68]
  5e4a98:	ebfd8d4a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4a9c:	e594c000 	ldr	ip, [r4]
  5e4aa0:	e3a02004 	mov	r2, #4	; 0x4
  5e4aa4:	e3a03000 	mov	r3, #0	; 0x0
  5e4aa8:	e1a00004 	mov	r0, r4
  5e4aac:	e59d1040 	ldr	r1, [sp, #64]
  5e4ab0:	e1a0e00f 	mov	lr, pc
  5e4ab4:	e59cf014 	ldr	pc, [ip, #20]
  5e4ab8:	e59d0040 	ldr	r0, [sp, #64]
  5e4abc:	ebfd8d41 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4ac0:	e594c000 	ldr	ip, [r4]
  5e4ac4:	e285efae 	add	lr, r5, #696	; 0x2b8
  5e4ac8:	e3a02004 	mov	r2, #4	; 0x4
  5e4acc:	e58de044 	str	lr, [sp, #68]
  5e4ad0:	e3a03000 	mov	r3, #0	; 0x0
  5e4ad4:	e1a00004 	mov	r0, r4
  5e4ad8:	e59d103c 	ldr	r1, [sp, #60]
  5e4adc:	e1a0e00f 	mov	lr, pc
  5e4ae0:	e59cf014 	ldr	pc, [ip, #20]
  5e4ae4:	e59d003c 	ldr	r0, [sp, #60]
  5e4ae8:	ebfd8d36 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4aec:	e594c000 	ldr	ip, [r4]
  5e4af0:	e285efaf 	add	lr, r5, #700	; 0x2bc
  5e4af4:	e3a02004 	mov	r2, #4	; 0x4
  5e4af8:	e58de040 	str	lr, [sp, #64]
  5e4afc:	e3a03000 	mov	r3, #0	; 0x0
  5e4b00:	e1a00004 	mov	r0, r4
  5e4b04:	e59d1038 	ldr	r1, [sp, #56]
  5e4b08:	e1a0e00f 	mov	lr, pc
  5e4b0c:	e59cf014 	ldr	pc, [ip, #20]
  5e4b10:	e59d0038 	ldr	r0, [sp, #56]
  5e4b14:	ebfd8d2b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4b18:	e594c000 	ldr	ip, [r4]
  5e4b1c:	e285ed0b 	add	lr, r5, #704	; 0x2c0
  5e4b20:	e3a02004 	mov	r2, #4	; 0x4
  5e4b24:	e58de03c 	str	lr, [sp, #60]
  5e4b28:	e3a03000 	mov	r3, #0	; 0x0
  5e4b2c:	e1a00004 	mov	r0, r4
  5e4b30:	e59d1034 	ldr	r1, [sp, #52]
  5e4b34:	e1a0e00f 	mov	lr, pc
  5e4b38:	e59cf014 	ldr	pc, [ip, #20]
  5e4b3c:	e59d0034 	ldr	r0, [sp, #52]
  5e4b40:	ebfd8d20 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4b44:	e594c000 	ldr	ip, [r4]
  5e4b48:	e285efb1 	add	lr, r5, #708	; 0x2c4
  5e4b4c:	e3a02004 	mov	r2, #4	; 0x4
  5e4b50:	e58de038 	str	lr, [sp, #56]
  5e4b54:	e3a03000 	mov	r3, #0	; 0x0
  5e4b58:	e1a00004 	mov	r0, r4
  5e4b5c:	e59d1030 	ldr	r1, [sp, #48]
  5e4b60:	e1a0e00f 	mov	lr, pc
  5e4b64:	e59cf014 	ldr	pc, [ip, #20]
  5e4b68:	e59d0030 	ldr	r0, [sp, #48]
  5e4b6c:	ebfd8d15 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4b70:	e594c000 	ldr	ip, [r4]
  5e4b74:	e285efb2 	add	lr, r5, #712	; 0x2c8
  5e4b78:	e3a02004 	mov	r2, #4	; 0x4
  5e4b7c:	e58de034 	str	lr, [sp, #52]
  5e4b80:	e3a03000 	mov	r3, #0	; 0x0
  5e4b84:	e1a00004 	mov	r0, r4
  5e4b88:	e59d102c 	ldr	r1, [sp, #44]
  5e4b8c:	e1a0e00f 	mov	lr, pc
  5e4b90:	e59cf014 	ldr	pc, [ip, #20]
  5e4b94:	e59d002c 	ldr	r0, [sp, #44]
  5e4b98:	ebfd8d0a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4b9c:	e594c000 	ldr	ip, [r4]
  5e4ba0:	e285efb3 	add	lr, r5, #716	; 0x2cc
  5e4ba4:	e3a02004 	mov	r2, #4	; 0x4
  5e4ba8:	e58de030 	str	lr, [sp, #48]
  5e4bac:	e3a03000 	mov	r3, #0	; 0x0
  5e4bb0:	e1a00004 	mov	r0, r4
  5e4bb4:	e59d1028 	ldr	r1, [sp, #40]
  5e4bb8:	e1a0e00f 	mov	lr, pc
  5e4bbc:	e59cf014 	ldr	pc, [ip, #20]
  5e4bc0:	e59d0028 	ldr	r0, [sp, #40]
  5e4bc4:	ebfd8cff 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4bc8:	e594c000 	ldr	ip, [r4]
  5e4bcc:	e285ee2d 	add	lr, r5, #720	; 0x2d0
  5e4bd0:	e3a02004 	mov	r2, #4	; 0x4
  5e4bd4:	e58de02c 	str	lr, [sp, #44]
  5e4bd8:	e3a03000 	mov	r3, #0	; 0x0
  5e4bdc:	e1a00004 	mov	r0, r4
  5e4be0:	e59d1024 	ldr	r1, [sp, #36]
  5e4be4:	e1a0e00f 	mov	lr, pc
  5e4be8:	e59cf014 	ldr	pc, [ip, #20]
  5e4bec:	e59d0024 	ldr	r0, [sp, #36]
  5e4bf0:	ebfd8cf4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4bf4:	e594c000 	ldr	ip, [r4]
  5e4bf8:	e285efb5 	add	lr, r5, #724	; 0x2d4
  5e4bfc:	e3a02004 	mov	r2, #4	; 0x4
  5e4c00:	e58de028 	str	lr, [sp, #40]
  5e4c04:	e3a03000 	mov	r3, #0	; 0x0
  5e4c08:	e1a00004 	mov	r0, r4
  5e4c0c:	e59d1020 	ldr	r1, [sp, #32]
  5e4c10:	e1a0e00f 	mov	lr, pc
  5e4c14:	e59cf014 	ldr	pc, [ip, #20]
  5e4c18:	e59d0020 	ldr	r0, [sp, #32]
  5e4c1c:	ebfd8ce9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4c20:	e594c000 	ldr	ip, [r4]
  5e4c24:	e285efb6 	add	lr, r5, #728	; 0x2d8
  5e4c28:	e3a02004 	mov	r2, #4	; 0x4
  5e4c2c:	e58de024 	str	lr, [sp, #36]
  5e4c30:	e3a03000 	mov	r3, #0	; 0x0
  5e4c34:	e1a00004 	mov	r0, r4
  5e4c38:	e59d101c 	ldr	r1, [sp, #28]
  5e4c3c:	e1a0e00f 	mov	lr, pc
  5e4c40:	e59cf014 	ldr	pc, [ip, #20]
  5e4c44:	e59d001c 	ldr	r0, [sp, #28]
  5e4c48:	ebfd8cde 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4c4c:	e594c000 	ldr	ip, [r4]
  5e4c50:	e285efb7 	add	lr, r5, #732	; 0x2dc
  5e4c54:	e3a02004 	mov	r2, #4	; 0x4
  5e4c58:	e58de020 	str	lr, [sp, #32]
  5e4c5c:	e3a03000 	mov	r3, #0	; 0x0
  5e4c60:	e1a00004 	mov	r0, r4
  5e4c64:	e59d1018 	ldr	r1, [sp, #24]
  5e4c68:	e1a0e00f 	mov	lr, pc
  5e4c6c:	e59cf014 	ldr	pc, [ip, #20]
  5e4c70:	e59d0018 	ldr	r0, [sp, #24]
  5e4c74:	ebfd8cd3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4c78:	e594c000 	ldr	ip, [r4]
  5e4c7c:	e285ee2e 	add	lr, r5, #736	; 0x2e0
  5e4c80:	e3a02004 	mov	r2, #4	; 0x4
  5e4c84:	e58de01c 	str	lr, [sp, #28]
  5e4c88:	e3a03000 	mov	r3, #0	; 0x0
  5e4c8c:	e1a00004 	mov	r0, r4
  5e4c90:	e59d1014 	ldr	r1, [sp, #20]
  5e4c94:	e1a0e00f 	mov	lr, pc
  5e4c98:	e59cf014 	ldr	pc, [ip, #20]
  5e4c9c:	e59d0014 	ldr	r0, [sp, #20]
  5e4ca0:	ebfd8cc8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4ca4:	e594c000 	ldr	ip, [r4]
  5e4ca8:	e285efb9 	add	lr, r5, #740	; 0x2e4
  5e4cac:	e3a02004 	mov	r2, #4	; 0x4
  5e4cb0:	e58de018 	str	lr, [sp, #24]
  5e4cb4:	e3a03000 	mov	r3, #0	; 0x0
  5e4cb8:	e1a00004 	mov	r0, r4
  5e4cbc:	e59d1010 	ldr	r1, [sp, #16]
  5e4cc0:	e1a0e00f 	mov	lr, pc
  5e4cc4:	e59cf014 	ldr	pc, [ip, #20]
  5e4cc8:	e59d0010 	ldr	r0, [sp, #16]
  5e4ccc:	ebfd8cbd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4cd0:	e594c000 	ldr	ip, [r4]
  5e4cd4:	e285efba 	add	lr, r5, #744	; 0x2e8
  5e4cd8:	e3a02004 	mov	r2, #4	; 0x4
  5e4cdc:	e58de014 	str	lr, [sp, #20]
  5e4ce0:	e3a03000 	mov	r3, #0	; 0x0
  5e4ce4:	e1a00004 	mov	r0, r4
  5e4ce8:	e59d100c 	ldr	r1, [sp, #12]
  5e4cec:	e1a0e00f 	mov	lr, pc
  5e4cf0:	e59cf014 	ldr	pc, [ip, #20]
  5e4cf4:	e285afa6 	add	sl, r5, #664	; 0x298
  5e4cf8:	e59d000c 	ldr	r0, [sp, #12]
  5e4cfc:	e2856fa9 	add	r6, r5, #676	; 0x2a4
  5e4d00:	ebfd8cb0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4d04:	e594c000 	ldr	ip, [r4]
  5e4d08:	e285efbb 	add	lr, r5, #748	; 0x2ec
  5e4d0c:	e3a02004 	mov	r2, #4	; 0x4
  5e4d10:	e58de010 	str	lr, [sp, #16]
  5e4d14:	e3a03000 	mov	r3, #0	; 0x0
  5e4d18:	e1a00004 	mov	r0, r4
  5e4d1c:	e1a0100a 	mov	r1, sl
  5e4d20:	e1a0e00f 	mov	lr, pc
  5e4d24:	e59cf014 	ldr	pc, [ip, #20]
  5e4d28:	e1a0000a 	mov	r0, sl
  5e4d2c:	ebfd8ca5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4d30:	e594c000 	ldr	ip, [r4]
  5e4d34:	e285ee2f 	add	lr, r5, #752	; 0x2f0
  5e4d38:	e3a02004 	mov	r2, #4	; 0x4
  5e4d3c:	e58de00c 	str	lr, [sp, #12]
  5e4d40:	e3a03000 	mov	r3, #0	; 0x0
  5e4d44:	e1a00004 	mov	r0, r4
  5e4d48:	e59d1008 	ldr	r1, [sp, #8]
  5e4d4c:	e1a0e00f 	mov	lr, pc
  5e4d50:	e59cf014 	ldr	pc, [ip, #20]
  5e4d54:	e59d0008 	ldr	r0, [sp, #8]
  5e4d58:	ebfd8c9a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4d5c:	e594c000 	ldr	ip, [r4]
  5e4d60:	e285efbd 	add	lr, r5, #756	; 0x2f4
  5e4d64:	e3a02004 	mov	r2, #4	; 0x4
  5e4d68:	e58de008 	str	lr, [sp, #8]
  5e4d6c:	e3a03000 	mov	r3, #0	; 0x0
  5e4d70:	e1a00004 	mov	r0, r4
  5e4d74:	e59d1004 	ldr	r1, [sp, #4]
  5e4d78:	e1a0e00f 	mov	lr, pc
  5e4d7c:	e59cf014 	ldr	pc, [ip, #20]
  5e4d80:	e59d0004 	ldr	r0, [sp, #4]
  5e4d84:	ebfd8c8f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4d88:	e285efbe 	add	lr, r5, #760	; 0x2f8
  5e4d8c:	e594c000 	ldr	ip, [r4]
  5e4d90:	e3a02004 	mov	r2, #4	; 0x4
  5e4d94:	e58de004 	str	lr, [sp, #4]
  5e4d98:	e3a03000 	mov	r3, #0	; 0x0
  5e4d9c:	e1a00004 	mov	r0, r4
  5e4da0:	e1a01006 	mov	r1, r6
  5e4da4:	e1a0e00f 	mov	lr, pc
  5e4da8:	e59cf014 	ldr	pc, [ip, #20]
  5e4dac:	e2857faa 	add	r7, r5, #680	; 0x2a8
  5e4db0:	e1a00006 	mov	r0, r6
  5e4db4:	e2858fab 	add	r8, r5, #684	; 0x2ac
  5e4db8:	ebfd8c82 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4dbc:	e594c000 	ldr	ip, [r4]
  5e4dc0:	e3a02004 	mov	r2, #4	; 0x4
  5e4dc4:	e3a03000 	mov	r3, #0	; 0x0
  5e4dc8:	e1a00004 	mov	r0, r4
  5e4dcc:	e1a01007 	mov	r1, r7
  5e4dd0:	e1a0e00f 	mov	lr, pc
  5e4dd4:	e59cf014 	ldr	pc, [ip, #20]
  5e4dd8:	e1a00007 	mov	r0, r7
  5e4ddc:	ebfd8c79 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4de0:	e594c000 	ldr	ip, [r4]
  5e4de4:	e3a02004 	mov	r2, #4	; 0x4
  5e4de8:	e3a03000 	mov	r3, #0	; 0x0
  5e4dec:	e1a00004 	mov	r0, r4
  5e4df0:	e1a01008 	mov	r1, r8
  5e4df4:	e1a0e00f 	mov	lr, pc
  5e4df8:	e59cf014 	ldr	pc, [ip, #20]
  5e4dfc:	e2859e2b 	add	r9, r5, #688	; 0x2b0
  5e4e00:	e1a00008 	mov	r0, r8
  5e4e04:	e285bfad 	add	fp, r5, #692	; 0x2b4
  5e4e08:	ebfd8c6e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4e0c:	e594c000 	ldr	ip, [r4]
  5e4e10:	e3a02004 	mov	r2, #4	; 0x4
  5e4e14:	e3a03000 	mov	r3, #0	; 0x0
  5e4e18:	e1a00004 	mov	r0, r4
  5e4e1c:	e1a01009 	mov	r1, r9
  5e4e20:	e1a0e00f 	mov	lr, pc
  5e4e24:	e59cf014 	ldr	pc, [ip, #20]
  5e4e28:	e1a00009 	mov	r0, r9
  5e4e2c:	ebfd8c65 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4e30:	e594c000 	ldr	ip, [r4]
  5e4e34:	e3a02004 	mov	r2, #4	; 0x4
  5e4e38:	e3a03000 	mov	r3, #0	; 0x0
  5e4e3c:	e1a00004 	mov	r0, r4
  5e4e40:	e1a0100b 	mov	r1, fp
  5e4e44:	e1a0e00f 	mov	lr, pc
  5e4e48:	e59cf014 	ldr	pc, [ip, #20]
  5e4e4c:	e1a0000b 	mov	r0, fp
  5e4e50:	ebfd8c5c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4e54:	e594c000 	ldr	ip, [r4]
  5e4e58:	e3a02004 	mov	r2, #4	; 0x4
  5e4e5c:	e3a03000 	mov	r3, #0	; 0x0
  5e4e60:	e1a00004 	mov	r0, r4
  5e4e64:	e59d1044 	ldr	r1, [sp, #68]
  5e4e68:	e1a0e00f 	mov	lr, pc
  5e4e6c:	e59cf014 	ldr	pc, [ip, #20]
  5e4e70:	e59d0044 	ldr	r0, [sp, #68]
  5e4e74:	ebfd8c53 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4e78:	e594c000 	ldr	ip, [r4]
  5e4e7c:	e285ee31 	add	lr, r5, #784	; 0x310
  5e4e80:	e3a02004 	mov	r2, #4	; 0x4
  5e4e84:	e58de044 	str	lr, [sp, #68]
  5e4e88:	e3a03000 	mov	r3, #0	; 0x0
  5e4e8c:	e1a00004 	mov	r0, r4
  5e4e90:	e59d1040 	ldr	r1, [sp, #64]
  5e4e94:	e1a0e00f 	mov	lr, pc
  5e4e98:	e59cf014 	ldr	pc, [ip, #20]
  5e4e9c:	e59d0040 	ldr	r0, [sp, #64]
  5e4ea0:	ebfd8c48 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4ea4:	e594c000 	ldr	ip, [r4]
  5e4ea8:	e285efc5 	add	lr, r5, #788	; 0x314
  5e4eac:	e3a02004 	mov	r2, #4	; 0x4
  5e4eb0:	e58de040 	str	lr, [sp, #64]
  5e4eb4:	e3a03000 	mov	r3, #0	; 0x0
  5e4eb8:	e1a00004 	mov	r0, r4
  5e4ebc:	e59d103c 	ldr	r1, [sp, #60]
  5e4ec0:	e1a0e00f 	mov	lr, pc
  5e4ec4:	e59cf014 	ldr	pc, [ip, #20]
  5e4ec8:	e59d003c 	ldr	r0, [sp, #60]
  5e4ecc:	ebfd8c3d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4ed0:	e594c000 	ldr	ip, [r4]
  5e4ed4:	e285efc6 	add	lr, r5, #792	; 0x318
  5e4ed8:	e3a02004 	mov	r2, #4	; 0x4
  5e4edc:	e58de03c 	str	lr, [sp, #60]
  5e4ee0:	e3a03000 	mov	r3, #0	; 0x0
  5e4ee4:	e1a00004 	mov	r0, r4
  5e4ee8:	e59d1038 	ldr	r1, [sp, #56]
  5e4eec:	e1a0e00f 	mov	lr, pc
  5e4ef0:	e59cf014 	ldr	pc, [ip, #20]
  5e4ef4:	e59d0038 	ldr	r0, [sp, #56]
  5e4ef8:	ebfd8c32 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4efc:	e594c000 	ldr	ip, [r4]
  5e4f00:	e285efc7 	add	lr, r5, #796	; 0x31c
  5e4f04:	e3a02004 	mov	r2, #4	; 0x4
  5e4f08:	e58de038 	str	lr, [sp, #56]
  5e4f0c:	e3a03000 	mov	r3, #0	; 0x0
  5e4f10:	e1a00004 	mov	r0, r4
  5e4f14:	e59d1034 	ldr	r1, [sp, #52]
  5e4f18:	e1a0e00f 	mov	lr, pc
  5e4f1c:	e59cf014 	ldr	pc, [ip, #20]
  5e4f20:	e59d0034 	ldr	r0, [sp, #52]
  5e4f24:	ebfd8c27 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4f28:	e594c000 	ldr	ip, [r4]
  5e4f2c:	e285ee32 	add	lr, r5, #800	; 0x320
  5e4f30:	e3a02004 	mov	r2, #4	; 0x4
  5e4f34:	e58de034 	str	lr, [sp, #52]
  5e4f38:	e3a03000 	mov	r3, #0	; 0x0
  5e4f3c:	e1a00004 	mov	r0, r4
  5e4f40:	e59d1030 	ldr	r1, [sp, #48]
  5e4f44:	e1a0e00f 	mov	lr, pc
  5e4f48:	e59cf014 	ldr	pc, [ip, #20]
  5e4f4c:	e59d0030 	ldr	r0, [sp, #48]
  5e4f50:	ebfd8c1c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4f54:	e594c000 	ldr	ip, [r4]
  5e4f58:	e285efc9 	add	lr, r5, #804	; 0x324
  5e4f5c:	e3a02004 	mov	r2, #4	; 0x4
  5e4f60:	e58de030 	str	lr, [sp, #48]
  5e4f64:	e3a03000 	mov	r3, #0	; 0x0
  5e4f68:	e1a00004 	mov	r0, r4
  5e4f6c:	e59d102c 	ldr	r1, [sp, #44]
  5e4f70:	e1a0e00f 	mov	lr, pc
  5e4f74:	e59cf014 	ldr	pc, [ip, #20]
  5e4f78:	e59d002c 	ldr	r0, [sp, #44]
  5e4f7c:	ebfd8c11 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4f80:	e594c000 	ldr	ip, [r4]
  5e4f84:	e285efca 	add	lr, r5, #808	; 0x328
  5e4f88:	e3a02004 	mov	r2, #4	; 0x4
  5e4f8c:	e58de02c 	str	lr, [sp, #44]
  5e4f90:	e3a03000 	mov	r3, #0	; 0x0
  5e4f94:	e1a00004 	mov	r0, r4
  5e4f98:	e59d1028 	ldr	r1, [sp, #40]
  5e4f9c:	e1a0e00f 	mov	lr, pc
  5e4fa0:	e59cf014 	ldr	pc, [ip, #20]
  5e4fa4:	e59d0028 	ldr	r0, [sp, #40]
  5e4fa8:	ebfd8c06 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4fac:	e594c000 	ldr	ip, [r4]
  5e4fb0:	e285efcb 	add	lr, r5, #812	; 0x32c
  5e4fb4:	e3a02004 	mov	r2, #4	; 0x4
  5e4fb8:	e58de028 	str	lr, [sp, #40]
  5e4fbc:	e3a03000 	mov	r3, #0	; 0x0
  5e4fc0:	e1a00004 	mov	r0, r4
  5e4fc4:	e59d1024 	ldr	r1, [sp, #36]
  5e4fc8:	e1a0e00f 	mov	lr, pc
  5e4fcc:	e59cf014 	ldr	pc, [ip, #20]
  5e4fd0:	e59d0024 	ldr	r0, [sp, #36]
  5e4fd4:	ebfd8bfb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e4fd8:	e594c000 	ldr	ip, [r4]
  5e4fdc:	e285ee33 	add	lr, r5, #816	; 0x330
  5e4fe0:	e3a02004 	mov	r2, #4	; 0x4
  5e4fe4:	e58de024 	str	lr, [sp, #36]
  5e4fe8:	e3a03000 	mov	r3, #0	; 0x0
  5e4fec:	e1a00004 	mov	r0, r4
  5e4ff0:	e59d1020 	ldr	r1, [sp, #32]
  5e4ff4:	e1a0e00f 	mov	lr, pc
  5e4ff8:	e59cf014 	ldr	pc, [ip, #20]
  5e4ffc:	e59d0020 	ldr	r0, [sp, #32]
  5e5000:	ebfd8bf0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5004:	e594c000 	ldr	ip, [r4]
  5e5008:	e285efcd 	add	lr, r5, #820	; 0x334
  5e500c:	e3a02004 	mov	r2, #4	; 0x4
  5e5010:	e58de020 	str	lr, [sp, #32]
  5e5014:	e3a03000 	mov	r3, #0	; 0x0
  5e5018:	e1a00004 	mov	r0, r4
  5e501c:	e59d101c 	ldr	r1, [sp, #28]
  5e5020:	e1a0e00f 	mov	lr, pc
  5e5024:	e59cf014 	ldr	pc, [ip, #20]
  5e5028:	e59d001c 	ldr	r0, [sp, #28]
  5e502c:	ebfd8be5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5030:	e594c000 	ldr	ip, [r4]
  5e5034:	e285efce 	add	lr, r5, #824	; 0x338
  5e5038:	e3a02004 	mov	r2, #4	; 0x4
  5e503c:	e58de01c 	str	lr, [sp, #28]
  5e5040:	e3a03000 	mov	r3, #0	; 0x0
  5e5044:	e1a00004 	mov	r0, r4
  5e5048:	e59d1018 	ldr	r1, [sp, #24]
  5e504c:	e1a0e00f 	mov	lr, pc
  5e5050:	e59cf014 	ldr	pc, [ip, #20]
  5e5054:	e59d0018 	ldr	r0, [sp, #24]
  5e5058:	ebfd8bda 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e505c:	e594c000 	ldr	ip, [r4]
  5e5060:	e285efcf 	add	lr, r5, #828	; 0x33c
  5e5064:	e3a02004 	mov	r2, #4	; 0x4
  5e5068:	e58de018 	str	lr, [sp, #24]
  5e506c:	e3a03000 	mov	r3, #0	; 0x0
  5e5070:	e1a00004 	mov	r0, r4
  5e5074:	e59d1014 	ldr	r1, [sp, #20]
  5e5078:	e1a0e00f 	mov	lr, pc
  5e507c:	e59cf014 	ldr	pc, [ip, #20]
  5e5080:	e59d0014 	ldr	r0, [sp, #20]
  5e5084:	ebfd8bcf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5088:	e594c000 	ldr	ip, [r4]
  5e508c:	e285ed0d 	add	lr, r5, #832	; 0x340
  5e5090:	e3a02004 	mov	r2, #4	; 0x4
  5e5094:	e58de014 	str	lr, [sp, #20]
  5e5098:	e3a03000 	mov	r3, #0	; 0x0
  5e509c:	e1a00004 	mov	r0, r4
  5e50a0:	e59d1010 	ldr	r1, [sp, #16]
  5e50a4:	e1a0e00f 	mov	lr, pc
  5e50a8:	e59cf014 	ldr	pc, [ip, #20]
  5e50ac:	e59d0010 	ldr	r0, [sp, #16]
  5e50b0:	ebfd8bc4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e50b4:	e594c000 	ldr	ip, [r4]
  5e50b8:	e285efd1 	add	lr, r5, #836	; 0x344
  5e50bc:	e3a02004 	mov	r2, #4	; 0x4
  5e50c0:	e58de010 	str	lr, [sp, #16]
  5e50c4:	e3a03000 	mov	r3, #0	; 0x0
  5e50c8:	e1a00004 	mov	r0, r4
  5e50cc:	e59d100c 	ldr	r1, [sp, #12]
  5e50d0:	e1a0e00f 	mov	lr, pc
  5e50d4:	e59cf014 	ldr	pc, [ip, #20]
  5e50d8:	e59d000c 	ldr	r0, [sp, #12]
  5e50dc:	ebfd8bb9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e50e0:	e594c000 	ldr	ip, [r4]
  5e50e4:	e285efd2 	add	lr, r5, #840	; 0x348
  5e50e8:	e3a02004 	mov	r2, #4	; 0x4
  5e50ec:	e58de00c 	str	lr, [sp, #12]
  5e50f0:	e3a03000 	mov	r3, #0	; 0x0
  5e50f4:	e1a00004 	mov	r0, r4
  5e50f8:	e59d1008 	ldr	r1, [sp, #8]
  5e50fc:	e1a0e00f 	mov	lr, pc
  5e5100:	e59cf014 	ldr	pc, [ip, #20]
  5e5104:	e59d0008 	ldr	r0, [sp, #8]
  5e5108:	ebfd8bae 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e510c:	e594c000 	ldr	ip, [r4]
  5e5110:	e285efd3 	add	lr, r5, #844	; 0x34c
  5e5114:	e3a02004 	mov	r2, #4	; 0x4
  5e5118:	e58de008 	str	lr, [sp, #8]
  5e511c:	e3a03000 	mov	r3, #0	; 0x0
  5e5120:	e1a00004 	mov	r0, r4
  5e5124:	e59d1004 	ldr	r1, [sp, #4]
  5e5128:	e1a0e00f 	mov	lr, pc
  5e512c:	e59cf014 	ldr	pc, [ip, #20]
  5e5130:	e2856fbf 	add	r6, r5, #764	; 0x2fc
  5e5134:	e59d0004 	ldr	r0, [sp, #4]
  5e5138:	e285ac03 	add	sl, r5, #768	; 0x300
  5e513c:	ebfd8ba1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5140:	e285ee35 	add	lr, r5, #848	; 0x350
  5e5144:	e594c000 	ldr	ip, [r4]
  5e5148:	e3a02004 	mov	r2, #4	; 0x4
  5e514c:	e58de004 	str	lr, [sp, #4]
  5e5150:	e3a03000 	mov	r3, #0	; 0x0
  5e5154:	e1a00004 	mov	r0, r4
  5e5158:	e1a01006 	mov	r1, r6
  5e515c:	e1a0e00f 	mov	lr, pc
  5e5160:	e59cf014 	ldr	pc, [ip, #20]
  5e5164:	e1a00006 	mov	r0, r6
  5e5168:	ebfd8b96 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e516c:	e594c000 	ldr	ip, [r4]
  5e5170:	e3a02004 	mov	r2, #4	; 0x4
  5e5174:	e3a03000 	mov	r3, #0	; 0x0
  5e5178:	e1a00004 	mov	r0, r4
  5e517c:	e1a0100a 	mov	r1, sl
  5e5180:	e1a0e00f 	mov	lr, pc
  5e5184:	e59cf014 	ldr	pc, [ip, #20]
  5e5188:	e2857fc1 	add	r7, r5, #772	; 0x304
  5e518c:	e1a0000a 	mov	r0, sl
  5e5190:	e2859fc2 	add	r9, r5, #776	; 0x308
  5e5194:	ebfd8b8b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5198:	e594c000 	ldr	ip, [r4]
  5e519c:	e3a02004 	mov	r2, #4	; 0x4
  5e51a0:	e3a03000 	mov	r3, #0	; 0x0
  5e51a4:	e1a00004 	mov	r0, r4
  5e51a8:	e1a01007 	mov	r1, r7
  5e51ac:	e1a0e00f 	mov	lr, pc
  5e51b0:	e59cf014 	ldr	pc, [ip, #20]
  5e51b4:	e1a00007 	mov	r0, r7
  5e51b8:	ebfd8b82 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e51bc:	e594c000 	ldr	ip, [r4]
  5e51c0:	e3a02004 	mov	r2, #4	; 0x4
  5e51c4:	e3a03000 	mov	r3, #0	; 0x0
  5e51c8:	e1a00004 	mov	r0, r4
  5e51cc:	e1a01009 	mov	r1, r9
  5e51d0:	e1a0e00f 	mov	lr, pc
  5e51d4:	e59cf014 	ldr	pc, [ip, #20]
  5e51d8:	e285bfc3 	add	fp, r5, #780	; 0x30c
  5e51dc:	e1a00009 	mov	r0, r9
  5e51e0:	e2856fd5 	add	r6, r5, #852	; 0x354
  5e51e4:	ebfd8b77 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e51e8:	e594c000 	ldr	ip, [r4]
  5e51ec:	e3a02004 	mov	r2, #4	; 0x4
  5e51f0:	e3a03000 	mov	r3, #0	; 0x0
  5e51f4:	e1a00004 	mov	r0, r4
  5e51f8:	e1a0100b 	mov	r1, fp
  5e51fc:	e1a0e00f 	mov	lr, pc
  5e5200:	e59cf014 	ldr	pc, [ip, #20]
  5e5204:	e1a0000b 	mov	r0, fp
  5e5208:	ebfd8b6e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e520c:	e594c000 	ldr	ip, [r4]
  5e5210:	e3a02004 	mov	r2, #4	; 0x4
  5e5214:	e3a03000 	mov	r3, #0	; 0x0
  5e5218:	e1a00004 	mov	r0, r4
  5e521c:	e59d1044 	ldr	r1, [sp, #68]
  5e5220:	e1a0e00f 	mov	lr, pc
  5e5224:	e59cf014 	ldr	pc, [ip, #20]
  5e5228:	e59d0044 	ldr	r0, [sp, #68]
  5e522c:	ebfd8b65 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5230:	e594c000 	ldr	ip, [r4]
  5e5234:	e3a02004 	mov	r2, #4	; 0x4
  5e5238:	e3a03000 	mov	r3, #0	; 0x0
  5e523c:	e1a00004 	mov	r0, r4
  5e5240:	e59d1040 	ldr	r1, [sp, #64]
  5e5244:	e1a0e00f 	mov	lr, pc
  5e5248:	e59cf014 	ldr	pc, [ip, #20]
  5e524c:	e59d0040 	ldr	r0, [sp, #64]
  5e5250:	ebfd8b5c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5254:	e594c000 	ldr	ip, [r4]
  5e5258:	e285efdb 	add	lr, r5, #876	; 0x36c
  5e525c:	e3a02004 	mov	r2, #4	; 0x4
  5e5260:	e58de040 	str	lr, [sp, #64]
  5e5264:	e3a03000 	mov	r3, #0	; 0x0
  5e5268:	e1a00004 	mov	r0, r4
  5e526c:	e59d103c 	ldr	r1, [sp, #60]
  5e5270:	e1a0e00f 	mov	lr, pc
  5e5274:	e59cf014 	ldr	pc, [ip, #20]
  5e5278:	e59d003c 	ldr	r0, [sp, #60]
  5e527c:	ebfd8b51 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5280:	e594c000 	ldr	ip, [r4]
  5e5284:	e285ee37 	add	lr, r5, #880	; 0x370
  5e5288:	e3a02004 	mov	r2, #4	; 0x4
  5e528c:	e58de03c 	str	lr, [sp, #60]
  5e5290:	e3a03000 	mov	r3, #0	; 0x0
  5e5294:	e1a00004 	mov	r0, r4
  5e5298:	e59d1038 	ldr	r1, [sp, #56]
  5e529c:	e1a0e00f 	mov	lr, pc
  5e52a0:	e59cf014 	ldr	pc, [ip, #20]
  5e52a4:	e59d0038 	ldr	r0, [sp, #56]
  5e52a8:	ebfd8b46 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e52ac:	e594c000 	ldr	ip, [r4]
  5e52b0:	e285efdd 	add	lr, r5, #884	; 0x374
  5e52b4:	e3a02004 	mov	r2, #4	; 0x4
  5e52b8:	e58de038 	str	lr, [sp, #56]
  5e52bc:	e3a03000 	mov	r3, #0	; 0x0
  5e52c0:	e1a00004 	mov	r0, r4
  5e52c4:	e59d1034 	ldr	r1, [sp, #52]
  5e52c8:	e1a0e00f 	mov	lr, pc
  5e52cc:	e59cf014 	ldr	pc, [ip, #20]
  5e52d0:	e59d0034 	ldr	r0, [sp, #52]
  5e52d4:	ebfd8b3b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e52d8:	e594c000 	ldr	ip, [r4]
  5e52dc:	e285efde 	add	lr, r5, #888	; 0x378
  5e52e0:	e3a02004 	mov	r2, #4	; 0x4
  5e52e4:	e58de034 	str	lr, [sp, #52]
  5e52e8:	e3a03000 	mov	r3, #0	; 0x0
  5e52ec:	e1a00004 	mov	r0, r4
  5e52f0:	e59d1030 	ldr	r1, [sp, #48]
  5e52f4:	e1a0e00f 	mov	lr, pc
  5e52f8:	e59cf014 	ldr	pc, [ip, #20]
  5e52fc:	e59d0030 	ldr	r0, [sp, #48]
  5e5300:	ebfd8b30 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5304:	e594c000 	ldr	ip, [r4]
  5e5308:	e285efdf 	add	lr, r5, #892	; 0x37c
  5e530c:	e3a02004 	mov	r2, #4	; 0x4
  5e5310:	e58de030 	str	lr, [sp, #48]
  5e5314:	e3a03000 	mov	r3, #0	; 0x0
  5e5318:	e1a00004 	mov	r0, r4
  5e531c:	e59d102c 	ldr	r1, [sp, #44]
  5e5320:	e1a0e00f 	mov	lr, pc
  5e5324:	e59cf014 	ldr	pc, [ip, #20]
  5e5328:	e59d002c 	ldr	r0, [sp, #44]
  5e532c:	ebfd8b25 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5330:	e594c000 	ldr	ip, [r4]
  5e5334:	e285ed0e 	add	lr, r5, #896	; 0x380
  5e5338:	e3a02004 	mov	r2, #4	; 0x4
  5e533c:	e58de02c 	str	lr, [sp, #44]
  5e5340:	e3a03000 	mov	r3, #0	; 0x0
  5e5344:	e1a00004 	mov	r0, r4
  5e5348:	e59d1028 	ldr	r1, [sp, #40]
  5e534c:	e1a0e00f 	mov	lr, pc
  5e5350:	e59cf014 	ldr	pc, [ip, #20]
  5e5354:	e59d0028 	ldr	r0, [sp, #40]
  5e5358:	ebfd8b1a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e535c:	e594c000 	ldr	ip, [r4]
  5e5360:	e285efe1 	add	lr, r5, #900	; 0x384
  5e5364:	e3a02004 	mov	r2, #4	; 0x4
  5e5368:	e58de028 	str	lr, [sp, #40]
  5e536c:	e3a03000 	mov	r3, #0	; 0x0
  5e5370:	e1a00004 	mov	r0, r4
  5e5374:	e59d1024 	ldr	r1, [sp, #36]
  5e5378:	e1a0e00f 	mov	lr, pc
  5e537c:	e59cf014 	ldr	pc, [ip, #20]
  5e5380:	e59d0024 	ldr	r0, [sp, #36]
  5e5384:	ebfd8b0f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5388:	e594c000 	ldr	ip, [r4]
  5e538c:	e285efe2 	add	lr, r5, #904	; 0x388
  5e5390:	e3a02004 	mov	r2, #4	; 0x4
  5e5394:	e58de024 	str	lr, [sp, #36]
  5e5398:	e3a03000 	mov	r3, #0	; 0x0
  5e539c:	e1a00004 	mov	r0, r4
  5e53a0:	e59d1020 	ldr	r1, [sp, #32]
  5e53a4:	e1a0e00f 	mov	lr, pc
  5e53a8:	e59cf014 	ldr	pc, [ip, #20]
  5e53ac:	e59d0020 	ldr	r0, [sp, #32]
  5e53b0:	ebfd8b04 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e53b4:	e594c000 	ldr	ip, [r4]
  5e53b8:	e285efe3 	add	lr, r5, #908	; 0x38c
  5e53bc:	e3a02004 	mov	r2, #4	; 0x4
  5e53c0:	e58de020 	str	lr, [sp, #32]
  5e53c4:	e3a03000 	mov	r3, #0	; 0x0
  5e53c8:	e1a00004 	mov	r0, r4
  5e53cc:	e59d101c 	ldr	r1, [sp, #28]
  5e53d0:	e1a0e00f 	mov	lr, pc
  5e53d4:	e59cf014 	ldr	pc, [ip, #20]
  5e53d8:	e59d001c 	ldr	r0, [sp, #28]
  5e53dc:	ebfd8af9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e53e0:	e594c000 	ldr	ip, [r4]
  5e53e4:	e285ee39 	add	lr, r5, #912	; 0x390
  5e53e8:	e3a02004 	mov	r2, #4	; 0x4
  5e53ec:	e58de01c 	str	lr, [sp, #28]
  5e53f0:	e3a03000 	mov	r3, #0	; 0x0
  5e53f4:	e1a00004 	mov	r0, r4
  5e53f8:	e59d1018 	ldr	r1, [sp, #24]
  5e53fc:	e1a0e00f 	mov	lr, pc
  5e5400:	e59cf014 	ldr	pc, [ip, #20]
  5e5404:	e59d0018 	ldr	r0, [sp, #24]
  5e5408:	ebfd8aee 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e540c:	e594c000 	ldr	ip, [r4]
  5e5410:	e285efe5 	add	lr, r5, #916	; 0x394
  5e5414:	e3a02004 	mov	r2, #4	; 0x4
  5e5418:	e58de018 	str	lr, [sp, #24]
  5e541c:	e3a03000 	mov	r3, #0	; 0x0
  5e5420:	e1a00004 	mov	r0, r4
  5e5424:	e59d1014 	ldr	r1, [sp, #20]
  5e5428:	e1a0e00f 	mov	lr, pc
  5e542c:	e59cf014 	ldr	pc, [ip, #20]
  5e5430:	e59d0014 	ldr	r0, [sp, #20]
  5e5434:	ebfd8ae3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5438:	e594c000 	ldr	ip, [r4]
  5e543c:	e285efe6 	add	lr, r5, #920	; 0x398
  5e5440:	e3a02004 	mov	r2, #4	; 0x4
  5e5444:	e58de014 	str	lr, [sp, #20]
  5e5448:	e3a03000 	mov	r3, #0	; 0x0
  5e544c:	e1a00004 	mov	r0, r4
  5e5450:	e59d1010 	ldr	r1, [sp, #16]
  5e5454:	e1a0e00f 	mov	lr, pc
  5e5458:	e59cf014 	ldr	pc, [ip, #20]
  5e545c:	e59d0010 	ldr	r0, [sp, #16]
  5e5460:	ebfd8ad8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5464:	e594c000 	ldr	ip, [r4]
  5e5468:	e285efe7 	add	lr, r5, #924	; 0x39c
  5e546c:	e3a02004 	mov	r2, #4	; 0x4
  5e5470:	e58de010 	str	lr, [sp, #16]
  5e5474:	e3a03000 	mov	r3, #0	; 0x0
  5e5478:	e1a00004 	mov	r0, r4
  5e547c:	e59d100c 	ldr	r1, [sp, #12]
  5e5480:	e1a0e00f 	mov	lr, pc
  5e5484:	e59cf014 	ldr	pc, [ip, #20]
  5e5488:	e59d000c 	ldr	r0, [sp, #12]
  5e548c:	ebfd8acd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5490:	e594c000 	ldr	ip, [r4]
  5e5494:	e285ee3a 	add	lr, r5, #928	; 0x3a0
  5e5498:	e3a02004 	mov	r2, #4	; 0x4
  5e549c:	e58de00c 	str	lr, [sp, #12]
  5e54a0:	e3a03000 	mov	r3, #0	; 0x0
  5e54a4:	e1a00004 	mov	r0, r4
  5e54a8:	e59d1008 	ldr	r1, [sp, #8]
  5e54ac:	e1a0e00f 	mov	lr, pc
  5e54b0:	e59cf014 	ldr	pc, [ip, #20]
  5e54b4:	e59d0008 	ldr	r0, [sp, #8]
  5e54b8:	ebfd8ac2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e54bc:	e594c000 	ldr	ip, [r4]
  5e54c0:	e285efe9 	add	lr, r5, #932	; 0x3a4
  5e54c4:	e3a02004 	mov	r2, #4	; 0x4
  5e54c8:	e58de008 	str	lr, [sp, #8]
  5e54cc:	e3a03000 	mov	r3, #0	; 0x0
  5e54d0:	e1a00004 	mov	r0, r4
  5e54d4:	e59d1004 	ldr	r1, [sp, #4]
  5e54d8:	e1a0e00f 	mov	lr, pc
  5e54dc:	e59cf014 	ldr	pc, [ip, #20]
  5e54e0:	e59d0004 	ldr	r0, [sp, #4]
  5e54e4:	ebfd8ab7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e54e8:	e285efea 	add	lr, r5, #936	; 0x3a8
  5e54ec:	e594c000 	ldr	ip, [r4]
  5e54f0:	e3a02004 	mov	r2, #4	; 0x4
  5e54f4:	e58de004 	str	lr, [sp, #4]
  5e54f8:	e3a03000 	mov	r3, #0	; 0x0
  5e54fc:	e1a00004 	mov	r0, r4
  5e5500:	e1a01006 	mov	r1, r6
  5e5504:	e1a0e00f 	mov	lr, pc
  5e5508:	e59cf014 	ldr	pc, [ip, #20]
  5e550c:	e2858fd6 	add	r8, r5, #856	; 0x358
  5e5510:	e1a00006 	mov	r0, r6
  5e5514:	e2857fd7 	add	r7, r5, #860	; 0x35c
  5e5518:	ebfd8aaa 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e551c:	e594c000 	ldr	ip, [r4]
  5e5520:	e3a02004 	mov	r2, #4	; 0x4
  5e5524:	e3a03000 	mov	r3, #0	; 0x0
  5e5528:	e1a00004 	mov	r0, r4
  5e552c:	e1a01008 	mov	r1, r8
  5e5530:	e1a0e00f 	mov	lr, pc
  5e5534:	e59cf014 	ldr	pc, [ip, #20]
  5e5538:	e1a00008 	mov	r0, r8
  5e553c:	ebfd8aa1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5540:	e594c000 	ldr	ip, [r4]
  5e5544:	e3a02004 	mov	r2, #4	; 0x4
  5e5548:	e3a03000 	mov	r3, #0	; 0x0
  5e554c:	e1a00004 	mov	r0, r4
  5e5550:	e1a01007 	mov	r1, r7
  5e5554:	e1a0e00f 	mov	lr, pc
  5e5558:	e59cf014 	ldr	pc, [ip, #20]
  5e555c:	e285ae36 	add	sl, r5, #864	; 0x360
  5e5560:	e1a00007 	mov	r0, r7
  5e5564:	e2859fd9 	add	r9, r5, #868	; 0x364
  5e5568:	ebfd8a96 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e556c:	e594c000 	ldr	ip, [r4]
  5e5570:	e3a02004 	mov	r2, #4	; 0x4
  5e5574:	e3a03000 	mov	r3, #0	; 0x0
  5e5578:	e1a00004 	mov	r0, r4
  5e557c:	e1a0100a 	mov	r1, sl
  5e5580:	e1a0e00f 	mov	lr, pc
  5e5584:	e59cf014 	ldr	pc, [ip, #20]
  5e5588:	e1a0000a 	mov	r0, sl
  5e558c:	ebfd8a8d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5590:	e594c000 	ldr	ip, [r4]
  5e5594:	e3a02004 	mov	r2, #4	; 0x4
  5e5598:	e3a03000 	mov	r3, #0	; 0x0
  5e559c:	e1a00004 	mov	r0, r4
  5e55a0:	e1a01009 	mov	r1, r9
  5e55a4:	e1a0e00f 	mov	lr, pc
  5e55a8:	e59cf014 	ldr	pc, [ip, #20]
  5e55ac:	e285bfda 	add	fp, r5, #872	; 0x368
  5e55b0:	e1a00009 	mov	r0, r9
  5e55b4:	e2856feb 	add	r6, r5, #940	; 0x3ac
  5e55b8:	ebfd8a82 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e55bc:	e594c000 	ldr	ip, [r4]
  5e55c0:	e3a02004 	mov	r2, #4	; 0x4
  5e55c4:	e3a03000 	mov	r3, #0	; 0x0
  5e55c8:	e1a00004 	mov	r0, r4
  5e55cc:	e1a0100b 	mov	r1, fp
  5e55d0:	e1a0e00f 	mov	lr, pc
  5e55d4:	e59cf014 	ldr	pc, [ip, #20]
  5e55d8:	e1a0000b 	mov	r0, fp
  5e55dc:	ebfd8a79 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e55e0:	e594c000 	ldr	ip, [r4]
  5e55e4:	e3a02004 	mov	r2, #4	; 0x4
  5e55e8:	e3a03000 	mov	r3, #0	; 0x0
  5e55ec:	e1a00004 	mov	r0, r4
  5e55f0:	e59d1040 	ldr	r1, [sp, #64]
  5e55f4:	e1a0e00f 	mov	lr, pc
  5e55f8:	e59cf014 	ldr	pc, [ip, #20]
  5e55fc:	e59d0040 	ldr	r0, [sp, #64]
  5e5600:	ebfd8a70 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5604:	e594c000 	ldr	ip, [r4]
  5e5608:	e3a02004 	mov	r2, #4	; 0x4
  5e560c:	e3a03000 	mov	r3, #0	; 0x0
  5e5610:	e1a00004 	mov	r0, r4
  5e5614:	e59d103c 	ldr	r1, [sp, #60]
  5e5618:	e1a0e00f 	mov	lr, pc
  5e561c:	e59cf014 	ldr	pc, [ip, #20]
  5e5620:	e59d003c 	ldr	r0, [sp, #60]
  5e5624:	ebfd8a67 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5628:	e594c000 	ldr	ip, [r4]
  5e562c:	e3a02004 	mov	r2, #4	; 0x4
  5e5630:	e3a03000 	mov	r3, #0	; 0x0
  5e5634:	e1a00004 	mov	r0, r4
  5e5638:	e59d1038 	ldr	r1, [sp, #56]
  5e563c:	e1a0e00f 	mov	lr, pc
  5e5640:	e59cf014 	ldr	pc, [ip, #20]
  5e5644:	e59d0038 	ldr	r0, [sp, #56]
  5e5648:	ebfd8a5e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e564c:	e594c000 	ldr	ip, [r4]
  5e5650:	e3a02004 	mov	r2, #4	; 0x4
  5e5654:	e3a03000 	mov	r3, #0	; 0x0
  5e5658:	e1a00004 	mov	r0, r4
  5e565c:	e59d1034 	ldr	r1, [sp, #52]
  5e5660:	e1a0e00f 	mov	lr, pc
  5e5664:	e59cf014 	ldr	pc, [ip, #20]
  5e5668:	e59d0034 	ldr	r0, [sp, #52]
  5e566c:	ebfd8a55 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5670:	e594c000 	ldr	ip, [r4]
  5e5674:	e3a02004 	mov	r2, #4	; 0x4
  5e5678:	e3a03000 	mov	r3, #0	; 0x0
  5e567c:	e1a00004 	mov	r0, r4
  5e5680:	e59d1030 	ldr	r1, [sp, #48]
  5e5684:	e1a0e00f 	mov	lr, pc
  5e5688:	e59cf014 	ldr	pc, [ip, #20]
  5e568c:	e59d0030 	ldr	r0, [sp, #48]
  5e5690:	ebfd8a4c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5694:	e594c000 	ldr	ip, [r4]
  5e5698:	e3a02004 	mov	r2, #4	; 0x4
  5e569c:	e3a03000 	mov	r3, #0	; 0x0
  5e56a0:	e1a00004 	mov	r0, r4
  5e56a4:	e59d102c 	ldr	r1, [sp, #44]
  5e56a8:	e1a0e00f 	mov	lr, pc
  5e56ac:	e59cf014 	ldr	pc, [ip, #20]
  5e56b0:	e59d002c 	ldr	r0, [sp, #44]
  5e56b4:	ebfd8a43 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e56b8:	e594c000 	ldr	ip, [r4]
  5e56bc:	e3a02004 	mov	r2, #4	; 0x4
  5e56c0:	e3a03000 	mov	r3, #0	; 0x0
  5e56c4:	e1a00004 	mov	r0, r4
  5e56c8:	e59d1028 	ldr	r1, [sp, #40]
  5e56cc:	e1a0e00f 	mov	lr, pc
  5e56d0:	e59cf014 	ldr	pc, [ip, #20]
  5e56d4:	e59d0028 	ldr	r0, [sp, #40]
  5e56d8:	ebfd8a3a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e56dc:	e594c000 	ldr	ip, [r4]
  5e56e0:	e3a02004 	mov	r2, #4	; 0x4
  5e56e4:	e3a03000 	mov	r3, #0	; 0x0
  5e56e8:	e1a00004 	mov	r0, r4
  5e56ec:	e59d1024 	ldr	r1, [sp, #36]
  5e56f0:	e1a0e00f 	mov	lr, pc
  5e56f4:	e59cf014 	ldr	pc, [ip, #20]
  5e56f8:	e59d0024 	ldr	r0, [sp, #36]
  5e56fc:	ebfd8a31 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5700:	e594c000 	ldr	ip, [r4]
  5e5704:	e3a02004 	mov	r2, #4	; 0x4
  5e5708:	e3a03000 	mov	r3, #0	; 0x0
  5e570c:	e1a00004 	mov	r0, r4
  5e5710:	e59d1020 	ldr	r1, [sp, #32]
  5e5714:	e1a0e00f 	mov	lr, pc
  5e5718:	e59cf014 	ldr	pc, [ip, #20]
  5e571c:	e59d0020 	ldr	r0, [sp, #32]
  5e5720:	ebfd8a28 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5724:	e594c000 	ldr	ip, [r4]
  5e5728:	e3a02004 	mov	r2, #4	; 0x4
  5e572c:	e3a03000 	mov	r3, #0	; 0x0
  5e5730:	e1a00004 	mov	r0, r4
  5e5734:	e59d101c 	ldr	r1, [sp, #28]
  5e5738:	e1a0e00f 	mov	lr, pc
  5e573c:	e59cf014 	ldr	pc, [ip, #20]
  5e5740:	e59d001c 	ldr	r0, [sp, #28]
  5e5744:	ebfd8a1f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5748:	e594c000 	ldr	ip, [r4]
  5e574c:	e3a02004 	mov	r2, #4	; 0x4
  5e5750:	e3a03000 	mov	r3, #0	; 0x0
  5e5754:	e1a00004 	mov	r0, r4
  5e5758:	e59d1018 	ldr	r1, [sp, #24]
  5e575c:	e1a0e00f 	mov	lr, pc
  5e5760:	e59cf014 	ldr	pc, [ip, #20]
  5e5764:	e59d0018 	ldr	r0, [sp, #24]
  5e5768:	ebfd8a16 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e576c:	e594c000 	ldr	ip, [r4]
  5e5770:	e3a02004 	mov	r2, #4	; 0x4
  5e5774:	e3a03000 	mov	r3, #0	; 0x0
  5e5778:	e1a00004 	mov	r0, r4
  5e577c:	e59d1014 	ldr	r1, [sp, #20]
  5e5780:	e1a0e00f 	mov	lr, pc
  5e5784:	e59cf014 	ldr	pc, [ip, #20]
  5e5788:	e59d0014 	ldr	r0, [sp, #20]
  5e578c:	ebfd8a0d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5790:	e594c000 	ldr	ip, [r4]
  5e5794:	e3a02004 	mov	r2, #4	; 0x4
  5e5798:	e3a03000 	mov	r3, #0	; 0x0
  5e579c:	e1a00004 	mov	r0, r4
  5e57a0:	e59d1010 	ldr	r1, [sp, #16]
  5e57a4:	e1a0e00f 	mov	lr, pc
  5e57a8:	e59cf014 	ldr	pc, [ip, #20]
  5e57ac:	e59d0010 	ldr	r0, [sp, #16]
  5e57b0:	ebfd8a04 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e57b4:	e594c000 	ldr	ip, [r4]
  5e57b8:	e3a02004 	mov	r2, #4	; 0x4
  5e57bc:	e3a03000 	mov	r3, #0	; 0x0
  5e57c0:	e1a00004 	mov	r0, r4
  5e57c4:	e59d100c 	ldr	r1, [sp, #12]
  5e57c8:	e1a0e00f 	mov	lr, pc
  5e57cc:	e59cf014 	ldr	pc, [ip, #20]
  5e57d0:	e59d000c 	ldr	r0, [sp, #12]
  5e57d4:	ebfd89fb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e57d8:	e594c000 	ldr	ip, [r4]
  5e57dc:	e3a02004 	mov	r2, #4	; 0x4
  5e57e0:	e3a03000 	mov	r3, #0	; 0x0
  5e57e4:	e1a00004 	mov	r0, r4
  5e57e8:	e59d1008 	ldr	r1, [sp, #8]
  5e57ec:	e1a0e00f 	mov	lr, pc
  5e57f0:	e59cf014 	ldr	pc, [ip, #20]
  5e57f4:	e59d0008 	ldr	r0, [sp, #8]
  5e57f8:	ebfd89f2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e57fc:	e594c000 	ldr	ip, [r4]
  5e5800:	e3a02004 	mov	r2, #4	; 0x4
  5e5804:	e3a03000 	mov	r3, #0	; 0x0
  5e5808:	e1a00004 	mov	r0, r4
  5e580c:	e59d1004 	ldr	r1, [sp, #4]
  5e5810:	e1a0e00f 	mov	lr, pc
  5e5814:	e59cf014 	ldr	pc, [ip, #20]
  5e5818:	e59d0004 	ldr	r0, [sp, #4]
  5e581c:	ebfd89e9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5820:	e594c000 	ldr	ip, [r4]
  5e5824:	e3a02004 	mov	r2, #4	; 0x4
  5e5828:	e3a03000 	mov	r3, #0	; 0x0
  5e582c:	e1a00004 	mov	r0, r4
  5e5830:	e1a01006 	mov	r1, r6
  5e5834:	e1a0e00f 	mov	lr, pc
  5e5838:	e59cf014 	ldr	pc, [ip, #20]
  5e583c:	e2855e3b 	add	r5, r5, #944	; 0x3b0
  5e5840:	e1a00006 	mov	r0, r6
  5e5844:	ebfd89df 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5e5848:	e1a00004 	mov	r0, r4
  5e584c:	e594c000 	ldr	ip, [r4]
  5e5850:	e1a01005 	mov	r1, r5
  5e5854:	e3a02004 	mov	r2, #4	; 0x4
  5e5858:	e3a03000 	mov	r3, #0	; 0x0
  5e585c:	e1a0e00f 	mov	lr, pc
  5e5860:	e59cf014 	ldr	pc, [ip, #20]
  5e5864:	e1a00005 	mov	r0, r5
  5e5868:	e28dd05c 	add	sp, sp, #92	; 0x5c
  5e586c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e5870:	eafd89d4 	b	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
