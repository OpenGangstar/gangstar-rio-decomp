/* _ZN10CFlyingHud4showEv
 * CFlyingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2854
 * Address: 0x003f309c  Size: 0x850
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2854
 * Status: analysis listing
 */

003f309c <_ZN10CFlyingHud4showEv>:
  3f309c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3f30a0:	e1c020d8 	ldrd	r2, [r0, #8]
  3f30a4:	e3a06001 	mov	r6, #1	; 0x1
  3f30a8:	e3a07000 	mov	r7, #0	; 0x0
  3f30ac:	e3a01001 	mov	r1, #1	; 0x1
  3f30b0:	e1a04000 	mov	r4, r0
  3f30b4:	e5c01004 	strb	r1, [r0, #4]
  3f30b8:	e0020006 	and	r0, r2, r6
  3f30bc:	e0031007 	and	r1, r3, r7
  3f30c0:	e59f5818 	ldr	r5, [pc, #2072]	; 3f38e0 <_ZN10CFlyingHud4showEv+0x844>
  3f30c4:	e190c001 	orrs	ip, r0, r1
  3f30c8:	e08f5005 	add	r5, pc, r5
  3f30cc:	1a0001ec 	bne	3f3884 <_ZN10CFlyingHud4showEv+0x7e8>
  3f30d0:	e3a06002 	mov	r6, #2	; 0x2
  3f30d4:	e3a07000 	mov	r7, #0	; 0x0
  3f30d8:	e0020006 	and	r0, r2, r6
  3f30dc:	e0031007 	and	r1, r3, r7
  3f30e0:	e190c001 	orrs	ip, r0, r1
  3f30e4:	1a0001de 	bne	3f3864 <_ZN10CFlyingHud4showEv+0x7c8>
  3f30e8:	e3a06004 	mov	r6, #4	; 0x4
  3f30ec:	e3a07000 	mov	r7, #0	; 0x0
  3f30f0:	e0020006 	and	r0, r2, r6
  3f30f4:	e0031007 	and	r1, r3, r7
  3f30f8:	e190c001 	orrs	ip, r0, r1
  3f30fc:	1a0001ca 	bne	3f382c <_ZN10CFlyingHud4showEv+0x790>
  3f3100:	e3a06008 	mov	r6, #8	; 0x8
  3f3104:	e3a07000 	mov	r7, #0	; 0x0
  3f3108:	e0020006 	and	r0, r2, r6
  3f310c:	e0031007 	and	r1, r3, r7
  3f3110:	e190c001 	orrs	ip, r0, r1
  3f3114:	1a0001b6 	bne	3f37f4 <_ZN10CFlyingHud4showEv+0x758>
  3f3118:	e3a06901 	mov	r6, #16384	; 0x4000
  3f311c:	e3a07000 	mov	r7, #0	; 0x0
  3f3120:	e0020006 	and	r0, r2, r6
  3f3124:	e0031007 	and	r1, r3, r7
  3f3128:	e190c001 	orrs	ip, r0, r1
  3f312c:	1a0001a8 	bne	3f37d4 <_ZN10CFlyingHud4showEv+0x738>
  3f3130:	e3a06902 	mov	r6, #32768	; 0x8000
  3f3134:	e3a07000 	mov	r7, #0	; 0x0
  3f3138:	e0020006 	and	r0, r2, r6
  3f313c:	e0031007 	and	r1, r3, r7
  3f3140:	e1903001 	orrs	r3, r0, r1
  3f3144:	1a00019b 	bne	3f37b8 <_ZN10CFlyingHud4showEv+0x71c>
  3f3148:	e59f6794 	ldr	r6, [pc, #1940]	; 3f38e4 <_ZN10CFlyingHud4showEv+0x848>
  3f314c:	e7957006 	ldr	r7, [r5, r6]
  3f3150:	e5973000 	ldr	r3, [r7]
  3f3154:	e1a00003 	mov	r0, r3
  3f3158:	e5933000 	ldr	r3, [r3]
  3f315c:	e1a0e00f 	mov	lr, pc
  3f3160:	e593f140 	ldr	pc, [r3, #320]
  3f3164:	e3500000 	cmp	r0, #0	; 0x0
  3f3168:	0a000092 	beq	3f33b8 <_ZN10CFlyingHud4showEv+0x31c>
  3f316c:	e5973000 	ldr	r3, [r7]
  3f3170:	e1a00003 	mov	r0, r3
  3f3174:	e5933000 	ldr	r3, [r3]
  3f3178:	e1a0e00f 	mov	lr, pc
  3f317c:	e593f140 	ldr	pc, [r3, #320]
  3f3180:	e5900050 	ldr	r0, [r0, #80]
  3f3184:	eb079e12 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3f3188:	e3500000 	cmp	r0, #0	; 0x0
  3f318c:	0a000089 	beq	3f33b8 <_ZN10CFlyingHud4showEv+0x31c>
  3f3190:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3194:	e3a08701 	mov	r8, #262144	; 0x40000
  3f3198:	e3a09000 	mov	r9, #0	; 0x0
  3f319c:	e0020008 	and	r0, r2, r8
  3f31a0:	e0031009 	and	r1, r3, r9
  3f31a4:	e190c001 	orrs	ip, r0, r1
  3f31a8:	1a0001bd 	bne	3f38a4 <_ZN10CFlyingHud4showEv+0x808>
  3f31ac:	e3a08702 	mov	r8, #524288	; 0x80000
  3f31b0:	e3a09000 	mov	r9, #0	; 0x0
  3f31b4:	e0020008 	and	r0, r2, r8
  3f31b8:	e0031009 	and	r1, r3, r9
  3f31bc:	e190c001 	orrs	ip, r0, r1
  3f31c0:	1a000090 	bne	3f3408 <_ZN10CFlyingHud4showEv+0x36c>
  3f31c4:	e3a08801 	mov	r8, #65536	; 0x10000
  3f31c8:	e3a09000 	mov	r9, #0	; 0x0
  3f31cc:	e0020008 	and	r0, r2, r8
  3f31d0:	e0031009 	and	r1, r3, r9
  3f31d4:	e190c001 	orrs	ip, r0, r1
  3f31d8:	1a000097 	bne	3f343c <_ZN10CFlyingHud4showEv+0x3a0>
  3f31dc:	e3a08802 	mov	r8, #131072	; 0x20000
  3f31e0:	e3a09000 	mov	r9, #0	; 0x0
  3f31e4:	e0020008 	and	r0, r2, r8
  3f31e8:	e0031009 	and	r1, r3, r9
  3f31ec:	e190c001 	orrs	ip, r0, r1
  3f31f0:	1a00009e 	bne	3f3470 <_ZN10CFlyingHud4showEv+0x3d4>
  3f31f4:	e3a08601 	mov	r8, #1048576	; 0x100000
  3f31f8:	e3a09000 	mov	r9, #0	; 0x0
  3f31fc:	e0020008 	and	r0, r2, r8
  3f3200:	e0031009 	and	r1, r3, r9
  3f3204:	e190c001 	orrs	ip, r0, r1
  3f3208:	1a0000a5 	bne	3f34a4 <_ZN10CFlyingHud4showEv+0x408>
  3f320c:	e3a08602 	mov	r8, #2097152	; 0x200000
  3f3210:	e3a09000 	mov	r9, #0	; 0x0
  3f3214:	e0020008 	and	r0, r2, r8
  3f3218:	e0031009 	and	r1, r3, r9
  3f321c:	e190c001 	orrs	ip, r0, r1
  3f3220:	1a0000ac 	bne	3f34d8 <_ZN10CFlyingHud4showEv+0x43c>
  3f3224:	e3a08080 	mov	r8, #128	; 0x80
  3f3228:	e3a09000 	mov	r9, #0	; 0x0
  3f322c:	e0020008 	and	r0, r2, r8
  3f3230:	e0031009 	and	r1, r3, r9
  3f3234:	e190c001 	orrs	ip, r0, r1
  3f3238:	1a0000b3 	bne	3f350c <_ZN10CFlyingHud4showEv+0x470>
  3f323c:	e3a08c01 	mov	r8, #256	; 0x100
  3f3240:	e3a09000 	mov	r9, #0	; 0x0
  3f3244:	e0020008 	and	r0, r2, r8
  3f3248:	e0031009 	and	r1, r3, r9
  3f324c:	e190c001 	orrs	ip, r0, r1
  3f3250:	1a0000ba 	bne	3f3540 <_ZN10CFlyingHud4showEv+0x4a4>
  3f3254:	e3a08a01 	mov	r8, #4096	; 0x1000
  3f3258:	e3a09000 	mov	r9, #0	; 0x0
  3f325c:	e0020008 	and	r0, r2, r8
  3f3260:	e0031009 	and	r1, r3, r9
  3f3264:	e190c001 	orrs	ip, r0, r1
  3f3268:	1a0000c1 	bne	3f3574 <_ZN10CFlyingHud4showEv+0x4d8>
  3f326c:	e3a08b01 	mov	r8, #1024	; 0x400
  3f3270:	e3a09000 	mov	r9, #0	; 0x0
  3f3274:	e0020008 	and	r0, r2, r8
  3f3278:	e0031009 	and	r1, r3, r9
  3f327c:	e190c001 	orrs	ip, r0, r1
  3f3280:	1a0000c8 	bne	3f35a8 <_ZN10CFlyingHud4showEv+0x50c>
  3f3284:	e3a08202 	mov	r8, #536870912	; 0x20000000
  3f3288:	e3a09000 	mov	r9, #0	; 0x0
  3f328c:	e0020008 	and	r0, r2, r8
  3f3290:	e0031009 	and	r1, r3, r9
  3f3294:	e190c001 	orrs	ip, r0, r1
  3f3298:	1a0000cf 	bne	3f35dc <_ZN10CFlyingHud4showEv+0x540>
  3f329c:	e3a08302 	mov	r8, #134217728	; 0x8000000
  3f32a0:	e3a09000 	mov	r9, #0	; 0x0
  3f32a4:	e0020008 	and	r0, r2, r8
  3f32a8:	e0031009 	and	r1, r3, r9
  3f32ac:	e190c001 	orrs	ip, r0, r1
  3f32b0:	1a0000d6 	bne	3f3610 <_ZN10CFlyingHud4showEv+0x574>
  3f32b4:	e3a08a02 	mov	r8, #8192	; 0x2000
  3f32b8:	e3a09000 	mov	r9, #0	; 0x0
  3f32bc:	e0020008 	and	r0, r2, r8
  3f32c0:	e0031009 	and	r1, r3, r9
  3f32c4:	e190c001 	orrs	ip, r0, r1
  3f32c8:	1a0000dd 	bne	3f3644 <_ZN10CFlyingHud4showEv+0x5a8>
  3f32cc:	e3a08401 	mov	r8, #16777216	; 0x1000000
  3f32d0:	e3a09000 	mov	r9, #0	; 0x0
  3f32d4:	e0020008 	and	r0, r2, r8
  3f32d8:	e0031009 	and	r1, r3, r9
  3f32dc:	e190c001 	orrs	ip, r0, r1
  3f32e0:	1a0000e4 	bne	3f3678 <_ZN10CFlyingHud4showEv+0x5dc>
  3f32e4:	e3a08402 	mov	r8, #33554432	; 0x2000000
  3f32e8:	e3a09000 	mov	r9, #0	; 0x0
  3f32ec:	e0020008 	and	r0, r2, r8
  3f32f0:	e0031009 	and	r1, r3, r9
  3f32f4:	e190c001 	orrs	ip, r0, r1
  3f32f8:	1a0000eb 	bne	3f36ac <_ZN10CFlyingHud4showEv+0x610>
  3f32fc:	e3a08201 	mov	r8, #268435456	; 0x10000000
  3f3300:	e3a09000 	mov	r9, #0	; 0x0
  3f3304:	e0020008 	and	r0, r2, r8
  3f3308:	e0031009 	and	r1, r3, r9
  3f330c:	e1903001 	orrs	r3, r0, r1
  3f3310:	1a0000f2 	bne	3f36e0 <_ZN10CFlyingHud4showEv+0x644>
  3f3314:	e7957006 	ldr	r7, [r5, r6]
  3f3318:	e5973000 	ldr	r3, [r7]
  3f331c:	e1a00003 	mov	r0, r3
  3f3320:	e5933000 	ldr	r3, [r3]
  3f3324:	e1a0e00f 	mov	lr, pc
  3f3328:	e593f140 	ldr	pc, [r3, #320]
  3f332c:	e3500000 	cmp	r0, #0	; 0x0
  3f3330:	0a000008 	beq	3f3358 <_ZN10CFlyingHud4showEv+0x2bc>
  3f3334:	e5973000 	ldr	r3, [r7]
  3f3338:	e1a00003 	mov	r0, r3
  3f333c:	e5933000 	ldr	r3, [r3]
  3f3340:	e1a0e00f 	mov	lr, pc
  3f3344:	e593f140 	ldr	pc, [r3, #320]
  3f3348:	e5900050 	ldr	r0, [r0, #80]
  3f334c:	eb079da0 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3f3350:	e3500000 	cmp	r0, #0	; 0x0
  3f3354:	1a0000e8 	bne	3f36fc <_ZN10CFlyingHud4showEv+0x660>
  3f3358:	e1c420d8 	ldrd	r2, [r4, #8]
  3f335c:	e3a08010 	mov	r8, #16	; 0x10
  3f3360:	e3a09000 	mov	r9, #0	; 0x0
  3f3364:	e0020008 	and	r0, r2, r8
  3f3368:	e0031009 	and	r1, r3, r9
  3f336c:	e190c001 	orrs	ip, r0, r1
  3f3370:	1a0000f4 	bne	3f3748 <_ZN10CFlyingHud4showEv+0x6ac>
  3f3374:	e3a06502 	mov	r6, #8388608	; 0x800000
  3f3378:	e3a07000 	mov	r7, #0	; 0x0
  3f337c:	e0020006 	and	r0, r2, r6
  3f3380:	e0031007 	and	r1, r3, r7
  3f3384:	e1903001 	orrs	r3, r0, r1
  3f3388:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f338c:	e3a00001 	mov	r0, #1	; 0x1
  3f3390:	ebfffa66 	bl	3f1d30 <_Z21activateAccelerometerb>
  3f3394:	e59f254c 	ldr	r2, [pc, #1356]	; 3f38e8 <_ZN10CFlyingHud4showEv+0x84c>
  3f3398:	e3073af4 	movw	r3, #31476	; 0x7af4
  3f339c:	e3403001 	movt	r3, #1	; 0x1
  3f33a0:	e7952002 	ldr	r2, [r5, r2]
  3f33a4:	e5922000 	ldr	r2, [r2]
  3f33a8:	e7923003 	ldr	r3, [r2, r3]
  3f33ac:	e5930008 	ldr	r0, [r3, #8]
  3f33b0:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  3f33b4:	ea012e62 	b	43ed44 <_ZN21DrivingControlHandler19enableAccelerometerEv>
  3f33b8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f33bc:	e3a08701 	mov	r8, #262144	; 0x40000
  3f33c0:	e3a09000 	mov	r9, #0	; 0x0
  3f33c4:	e0020008 	and	r0, r2, r8
  3f33c8:	e0031009 	and	r1, r3, r9
  3f33cc:	e190c001 	orrs	ip, r0, r1
  3f33d0:	0affff75 	beq	3f31ac <_ZN10CFlyingHud4showEv+0x110>
  3f33d4:	e5943010 	ldr	r3, [r4, #16]
  3f33d8:	e3a08702 	mov	r8, #524288	; 0x80000
  3f33dc:	e3a09000 	mov	r9, #0	; 0x0
  3f33e0:	e5933068 	ldr	r3, [r3, #104]
  3f33e4:	e1a00003 	mov	r0, r3
  3f33e8:	e5933000 	ldr	r3, [r3]
  3f33ec:	e1a0e00f 	mov	lr, pc
  3f33f0:	e593f014 	ldr	pc, [r3, #20]
  3f33f4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f33f8:	e0020008 	and	r0, r2, r8
  3f33fc:	e0031009 	and	r1, r3, r9
  3f3400:	e190c001 	orrs	ip, r0, r1
  3f3404:	0affff6e 	beq	3f31c4 <_ZN10CFlyingHud4showEv+0x128>
  3f3408:	e5943010 	ldr	r3, [r4, #16]
  3f340c:	e3a08801 	mov	r8, #65536	; 0x10000
  3f3410:	e3a09000 	mov	r9, #0	; 0x0
  3f3414:	e5933070 	ldr	r3, [r3, #112]
  3f3418:	e1a00003 	mov	r0, r3
  3f341c:	e5933000 	ldr	r3, [r3]
  3f3420:	e1a0e00f 	mov	lr, pc
  3f3424:	e593f014 	ldr	pc, [r3, #20]
  3f3428:	e1c420d8 	ldrd	r2, [r4, #8]
  3f342c:	e0020008 	and	r0, r2, r8
  3f3430:	e0031009 	and	r1, r3, r9
  3f3434:	e190c001 	orrs	ip, r0, r1
  3f3438:	0affff67 	beq	3f31dc <_ZN10CFlyingHud4showEv+0x140>
  3f343c:	e5943010 	ldr	r3, [r4, #16]
  3f3440:	e3a08802 	mov	r8, #131072	; 0x20000
  3f3444:	e3a09000 	mov	r9, #0	; 0x0
  3f3448:	e5933078 	ldr	r3, [r3, #120]
  3f344c:	e1a00003 	mov	r0, r3
  3f3450:	e5933000 	ldr	r3, [r3]
  3f3454:	e1a0e00f 	mov	lr, pc
  3f3458:	e593f014 	ldr	pc, [r3, #20]
  3f345c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3460:	e0020008 	and	r0, r2, r8
  3f3464:	e0031009 	and	r1, r3, r9
  3f3468:	e190c001 	orrs	ip, r0, r1
  3f346c:	0affff60 	beq	3f31f4 <_ZN10CFlyingHud4showEv+0x158>
  3f3470:	e5943010 	ldr	r3, [r4, #16]
  3f3474:	e3a08601 	mov	r8, #1048576	; 0x100000
  3f3478:	e3a09000 	mov	r9, #0	; 0x0
  3f347c:	e5933074 	ldr	r3, [r3, #116]
  3f3480:	e1a00003 	mov	r0, r3
  3f3484:	e5933000 	ldr	r3, [r3]
  3f3488:	e1a0e00f 	mov	lr, pc
  3f348c:	e593f014 	ldr	pc, [r3, #20]
  3f3490:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3494:	e0020008 	and	r0, r2, r8
  3f3498:	e0031009 	and	r1, r3, r9
  3f349c:	e190c001 	orrs	ip, r0, r1
  3f34a0:	0affff59 	beq	3f320c <_ZN10CFlyingHud4showEv+0x170>
  3f34a4:	e5943010 	ldr	r3, [r4, #16]
  3f34a8:	e3a08602 	mov	r8, #2097152	; 0x200000
  3f34ac:	e3a09000 	mov	r9, #0	; 0x0
  3f34b0:	e5933080 	ldr	r3, [r3, #128]
  3f34b4:	e1a00003 	mov	r0, r3
  3f34b8:	e5933000 	ldr	r3, [r3]
  3f34bc:	e1a0e00f 	mov	lr, pc
  3f34c0:	e593f014 	ldr	pc, [r3, #20]
  3f34c4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f34c8:	e0020008 	and	r0, r2, r8
  3f34cc:	e0031009 	and	r1, r3, r9
  3f34d0:	e190c001 	orrs	ip, r0, r1
  3f34d4:	0affff52 	beq	3f3224 <_ZN10CFlyingHud4showEv+0x188>
  3f34d8:	e5943010 	ldr	r3, [r4, #16]
  3f34dc:	e3a08080 	mov	r8, #128	; 0x80
  3f34e0:	e3a09000 	mov	r9, #0	; 0x0
  3f34e4:	e593307c 	ldr	r3, [r3, #124]
  3f34e8:	e1a00003 	mov	r0, r3
  3f34ec:	e5933000 	ldr	r3, [r3]
  3f34f0:	e1a0e00f 	mov	lr, pc
  3f34f4:	e593f014 	ldr	pc, [r3, #20]
  3f34f8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f34fc:	e0020008 	and	r0, r2, r8
  3f3500:	e0031009 	and	r1, r3, r9
  3f3504:	e190c001 	orrs	ip, r0, r1
  3f3508:	0affff4b 	beq	3f323c <_ZN10CFlyingHud4showEv+0x1a0>
  3f350c:	e5943010 	ldr	r3, [r4, #16]
  3f3510:	e3a08c01 	mov	r8, #256	; 0x100
  3f3514:	e3a09000 	mov	r9, #0	; 0x0
  3f3518:	e59330c8 	ldr	r3, [r3, #200]
  3f351c:	e1a00003 	mov	r0, r3
  3f3520:	e5933000 	ldr	r3, [r3]
  3f3524:	e1a0e00f 	mov	lr, pc
  3f3528:	e593f014 	ldr	pc, [r3, #20]
  3f352c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3530:	e0020008 	and	r0, r2, r8
  3f3534:	e0031009 	and	r1, r3, r9
  3f3538:	e190c001 	orrs	ip, r0, r1
  3f353c:	0affff44 	beq	3f3254 <_ZN10CFlyingHud4showEv+0x1b8>
  3f3540:	e5943010 	ldr	r3, [r4, #16]
  3f3544:	e3a08a01 	mov	r8, #4096	; 0x1000
  3f3548:	e3a09000 	mov	r9, #0	; 0x0
  3f354c:	e59330f8 	ldr	r3, [r3, #248]
  3f3550:	e1a00003 	mov	r0, r3
  3f3554:	e5933000 	ldr	r3, [r3]
  3f3558:	e1a0e00f 	mov	lr, pc
  3f355c:	e593f014 	ldr	pc, [r3, #20]
  3f3560:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3564:	e0020008 	and	r0, r2, r8
  3f3568:	e0031009 	and	r1, r3, r9
  3f356c:	e190c001 	orrs	ip, r0, r1
  3f3570:	0affff3d 	beq	3f326c <_ZN10CFlyingHud4showEv+0x1d0>
  3f3574:	e5943010 	ldr	r3, [r4, #16]
  3f3578:	e3a08b01 	mov	r8, #1024	; 0x400
  3f357c:	e3a09000 	mov	r9, #0	; 0x0
  3f3580:	e59330f0 	ldr	r3, [r3, #240]
  3f3584:	e1a00003 	mov	r0, r3
  3f3588:	e5933000 	ldr	r3, [r3]
  3f358c:	e1a0e00f 	mov	lr, pc
  3f3590:	e593f014 	ldr	pc, [r3, #20]
  3f3594:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3598:	e0020008 	and	r0, r2, r8
  3f359c:	e0031009 	and	r1, r3, r9
  3f35a0:	e190c001 	orrs	ip, r0, r1
  3f35a4:	0affff36 	beq	3f3284 <_ZN10CFlyingHud4showEv+0x1e8>
  3f35a8:	e5943010 	ldr	r3, [r4, #16]
  3f35ac:	e3a08202 	mov	r8, #536870912	; 0x20000000
  3f35b0:	e3a09000 	mov	r9, #0	; 0x0
  3f35b4:	e59330cc 	ldr	r3, [r3, #204]
  3f35b8:	e1a00003 	mov	r0, r3
  3f35bc:	e5933000 	ldr	r3, [r3]
  3f35c0:	e1a0e00f 	mov	lr, pc
  3f35c4:	e593f014 	ldr	pc, [r3, #20]
  3f35c8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f35cc:	e0020008 	and	r0, r2, r8
  3f35d0:	e0031009 	and	r1, r3, r9
  3f35d4:	e190c001 	orrs	ip, r0, r1
  3f35d8:	0affff2f 	beq	3f329c <_ZN10CFlyingHud4showEv+0x200>
  3f35dc:	e5943010 	ldr	r3, [r4, #16]
  3f35e0:	e3a08302 	mov	r8, #134217728	; 0x8000000
  3f35e4:	e3a09000 	mov	r9, #0	; 0x0
  3f35e8:	e59330d4 	ldr	r3, [r3, #212]
  3f35ec:	e1a00003 	mov	r0, r3
  3f35f0:	e5933000 	ldr	r3, [r3]
  3f35f4:	e1a0e00f 	mov	lr, pc
  3f35f8:	e593f014 	ldr	pc, [r3, #20]
  3f35fc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3600:	e0020008 	and	r0, r2, r8
  3f3604:	e0031009 	and	r1, r3, r9
  3f3608:	e190c001 	orrs	ip, r0, r1
  3f360c:	0affff28 	beq	3f32b4 <_ZN10CFlyingHud4showEv+0x218>
  3f3610:	e5943010 	ldr	r3, [r4, #16]
  3f3614:	e3a08a02 	mov	r8, #8192	; 0x2000
  3f3618:	e3a09000 	mov	r9, #0	; 0x0
  3f361c:	e59330d8 	ldr	r3, [r3, #216]
  3f3620:	e1a00003 	mov	r0, r3
  3f3624:	e5933000 	ldr	r3, [r3]
  3f3628:	e1a0e00f 	mov	lr, pc
  3f362c:	e593f014 	ldr	pc, [r3, #20]
  3f3630:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3634:	e0020008 	and	r0, r2, r8
  3f3638:	e0031009 	and	r1, r3, r9
  3f363c:	e190c001 	orrs	ip, r0, r1
  3f3640:	0affff21 	beq	3f32cc <_ZN10CFlyingHud4showEv+0x230>
  3f3644:	e5943010 	ldr	r3, [r4, #16]
  3f3648:	e3a08401 	mov	r8, #16777216	; 0x1000000
  3f364c:	e3a09000 	mov	r9, #0	; 0x0
  3f3650:	e59330e4 	ldr	r3, [r3, #228]
  3f3654:	e1a00003 	mov	r0, r3
  3f3658:	e5933000 	ldr	r3, [r3]
  3f365c:	e1a0e00f 	mov	lr, pc
  3f3660:	e593f014 	ldr	pc, [r3, #20]
  3f3664:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3668:	e0020008 	and	r0, r2, r8
  3f366c:	e0031009 	and	r1, r3, r9
  3f3670:	e190c001 	orrs	ip, r0, r1
  3f3674:	0affff1a 	beq	3f32e4 <_ZN10CFlyingHud4showEv+0x248>
  3f3678:	e5943010 	ldr	r3, [r4, #16]
  3f367c:	e3a08402 	mov	r8, #33554432	; 0x2000000
  3f3680:	e3a09000 	mov	r9, #0	; 0x0
  3f3684:	e59330a4 	ldr	r3, [r3, #164]
  3f3688:	e1a00003 	mov	r0, r3
  3f368c:	e5933000 	ldr	r3, [r3]
  3f3690:	e1a0e00f 	mov	lr, pc
  3f3694:	e593f014 	ldr	pc, [r3, #20]
  3f3698:	e1c420d8 	ldrd	r2, [r4, #8]
  3f369c:	e0020008 	and	r0, r2, r8
  3f36a0:	e0031009 	and	r1, r3, r9
  3f36a4:	e190c001 	orrs	ip, r0, r1
  3f36a8:	0affff13 	beq	3f32fc <_ZN10CFlyingHud4showEv+0x260>
  3f36ac:	e5943010 	ldr	r3, [r4, #16]
  3f36b0:	e3a08201 	mov	r8, #268435456	; 0x10000000
  3f36b4:	e3a09000 	mov	r9, #0	; 0x0
  3f36b8:	e59330e0 	ldr	r3, [r3, #224]
  3f36bc:	e1a00003 	mov	r0, r3
  3f36c0:	e5933000 	ldr	r3, [r3]
  3f36c4:	e1a0e00f 	mov	lr, pc
  3f36c8:	e593f014 	ldr	pc, [r3, #20]
  3f36cc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f36d0:	e0020008 	and	r0, r2, r8
  3f36d4:	e0031009 	and	r1, r3, r9
  3f36d8:	e1903001 	orrs	r3, r0, r1
  3f36dc:	0affff0c 	beq	3f3314 <_ZN10CFlyingHud4showEv+0x278>
  3f36e0:	e5943010 	ldr	r3, [r4, #16]
  3f36e4:	e59330f4 	ldr	r3, [r3, #244]
  3f36e8:	e1a00003 	mov	r0, r3
  3f36ec:	e5933000 	ldr	r3, [r3]
  3f36f0:	e1a0e00f 	mov	lr, pc
  3f36f4:	e593f014 	ldr	pc, [r3, #20]
  3f36f8:	eaffff05 	b	3f3314 <_ZN10CFlyingHud4showEv+0x278>
  3f36fc:	e5943010 	ldr	r3, [r4, #16]
  3f3700:	e3a08010 	mov	r8, #16	; 0x10
  3f3704:	e3a09000 	mov	r9, #0	; 0x0
  3f3708:	e593303c 	ldr	r3, [r3, #60]
  3f370c:	e1a00003 	mov	r0, r3
  3f3710:	e5933000 	ldr	r3, [r3]
  3f3714:	e1a0e00f 	mov	lr, pc
  3f3718:	e593f010 	ldr	pc, [r3, #16]
  3f371c:	e5943010 	ldr	r3, [r4, #16]
  3f3720:	e5933070 	ldr	r3, [r3, #112]
  3f3724:	e1a00003 	mov	r0, r3
  3f3728:	e5933000 	ldr	r3, [r3]
  3f372c:	e1a0e00f 	mov	lr, pc
  3f3730:	e593f010 	ldr	pc, [r3, #16]
  3f3734:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3738:	e0020008 	and	r0, r2, r8
  3f373c:	e0031009 	and	r1, r3, r9
  3f3740:	e190c001 	orrs	ip, r0, r1
  3f3744:	0affff0a 	beq	3f3374 <_ZN10CFlyingHud4showEv+0x2d8>
  3f3748:	e7956006 	ldr	r6, [r5, r6]
  3f374c:	e5963000 	ldr	r3, [r6]
  3f3750:	e1a00003 	mov	r0, r3
  3f3754:	e5933000 	ldr	r3, [r3]
  3f3758:	e1a0e00f 	mov	lr, pc
  3f375c:	e593f140 	ldr	pc, [r3, #320]
  3f3760:	e3500000 	cmp	r0, #0	; 0x0
  3f3764:	0a00000b 	beq	3f3798 <_ZN10CFlyingHud4showEv+0x6fc>
  3f3768:	e5963000 	ldr	r3, [r6]
  3f376c:	e1a00003 	mov	r0, r3
  3f3770:	e5933000 	ldr	r3, [r3]
  3f3774:	e1a0e00f 	mov	lr, pc
  3f3778:	e593f140 	ldr	pc, [r3, #320]
  3f377c:	e5903050 	ldr	r3, [r0, #80]
  3f3780:	e3530f65 	cmp	r3, #404	; 0x194
  3f3784:	0a00004e 	beq	3f38c4 <_ZN10CFlyingHud4showEv+0x828>
  3f3788:	e3530e1f 	cmp	r3, #496	; 0x1f0
  3f378c:	0a00004c 	beq	3f38c4 <_ZN10CFlyingHud4showEv+0x828>
  3f3790:	e353000b 	cmp	r3, #11	; 0xb
  3f3794:	0a00004a 	beq	3f38c4 <_ZN10CFlyingHud4showEv+0x828>
  3f3798:	e1c420d8 	ldrd	r2, [r4, #8]
  3f379c:	e3a06502 	mov	r6, #8388608	; 0x800000
  3f37a0:	e3a07000 	mov	r7, #0	; 0x0
  3f37a4:	e0020006 	and	r0, r2, r6
  3f37a8:	e0031007 	and	r1, r3, r7
  3f37ac:	e1903001 	orrs	r3, r0, r1
  3f37b0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f37b4:	eafffef4 	b	3f338c <_ZN10CFlyingHud4showEv+0x2f0>
  3f37b8:	e5943010 	ldr	r3, [r4, #16]
  3f37bc:	e5933040 	ldr	r3, [r3, #64]
  3f37c0:	e1a00003 	mov	r0, r3
  3f37c4:	e5933000 	ldr	r3, [r3]
  3f37c8:	e1a0e00f 	mov	lr, pc
  3f37cc:	e593f014 	ldr	pc, [r3, #20]
  3f37d0:	eafffe5c 	b	3f3148 <_ZN10CFlyingHud4showEv+0xac>
  3f37d4:	e5943010 	ldr	r3, [r4, #16]
  3f37d8:	e5933044 	ldr	r3, [r3, #68]
  3f37dc:	e1a00003 	mov	r0, r3
  3f37e0:	e5933000 	ldr	r3, [r3]
  3f37e4:	e1a0e00f 	mov	lr, pc
  3f37e8:	e593f014 	ldr	pc, [r3, #20]
  3f37ec:	e1c420d8 	ldrd	r2, [r4, #8]
  3f37f0:	eafffe4e 	b	3f3130 <_ZN10CFlyingHud4showEv+0x94>
  3f37f4:	e5943010 	ldr	r3, [r4, #16]
  3f37f8:	e5933050 	ldr	r3, [r3, #80]
  3f37fc:	e1a00003 	mov	r0, r3
  3f3800:	e5933000 	ldr	r3, [r3]
  3f3804:	e1a0e00f 	mov	lr, pc
  3f3808:	e593f014 	ldr	pc, [r3, #20]
  3f380c:	e5943010 	ldr	r3, [r4, #16]
  3f3810:	e5933054 	ldr	r3, [r3, #84]
  3f3814:	e1a00003 	mov	r0, r3
  3f3818:	e5933000 	ldr	r3, [r3]
  3f381c:	e1a0e00f 	mov	lr, pc
  3f3820:	e593f014 	ldr	pc, [r3, #20]
  3f3824:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3828:	eafffe3a 	b	3f3118 <_ZN10CFlyingHud4showEv+0x7c>
  3f382c:	e5943010 	ldr	r3, [r4, #16]
  3f3830:	e5933048 	ldr	r3, [r3, #72]
  3f3834:	e1a00003 	mov	r0, r3
  3f3838:	e5933000 	ldr	r3, [r3]
  3f383c:	e1a0e00f 	mov	lr, pc
  3f3840:	e593f014 	ldr	pc, [r3, #20]
  3f3844:	e5943010 	ldr	r3, [r4, #16]
  3f3848:	e593304c 	ldr	r3, [r3, #76]
  3f384c:	e1a00003 	mov	r0, r3
  3f3850:	e5933000 	ldr	r3, [r3]
  3f3854:	e1a0e00f 	mov	lr, pc
  3f3858:	e593f014 	ldr	pc, [r3, #20]
  3f385c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3860:	eafffe26 	b	3f3100 <_ZN10CFlyingHud4showEv+0x64>
  3f3864:	e5943010 	ldr	r3, [r4, #16]
  3f3868:	e593303c 	ldr	r3, [r3, #60]
  3f386c:	e1a00003 	mov	r0, r3
  3f3870:	e5933000 	ldr	r3, [r3]
  3f3874:	e1a0e00f 	mov	lr, pc
  3f3878:	e593f014 	ldr	pc, [r3, #20]
  3f387c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3880:	eafffe18 	b	3f30e8 <_ZN10CFlyingHud4showEv+0x4c>
  3f3884:	e5943010 	ldr	r3, [r4, #16]
  3f3888:	e5933038 	ldr	r3, [r3, #56]
  3f388c:	e1a00003 	mov	r0, r3
  3f3890:	e5933000 	ldr	r3, [r3]
  3f3894:	e1a0e00f 	mov	lr, pc
  3f3898:	e593f014 	ldr	pc, [r3, #20]
  3f389c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f38a0:	eafffe0a 	b	3f30d0 <_ZN10CFlyingHud4showEv+0x34>
  3f38a4:	e5943010 	ldr	r3, [r4, #16]
  3f38a8:	e593306c 	ldr	r3, [r3, #108]
  3f38ac:	e1a00003 	mov	r0, r3
  3f38b0:	e5933000 	ldr	r3, [r3]
  3f38b4:	e1a0e00f 	mov	lr, pc
  3f38b8:	e593f014 	ldr	pc, [r3, #20]
  3f38bc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f38c0:	eafffe39 	b	3f31ac <_ZN10CFlyingHud4showEv+0x110>
  3f38c4:	e5943010 	ldr	r3, [r4, #16]
  3f38c8:	e59330c4 	ldr	r3, [r3, #196]
  3f38cc:	e1a00003 	mov	r0, r3
  3f38d0:	e5933000 	ldr	r3, [r3]
  3f38d4:	e1a0e00f 	mov	lr, pc
  3f38d8:	e593f014 	ldr	pc, [r3, #20]
  3f38dc:	eaffffad 	b	3f3798 <_ZN10CFlyingHud4showEv+0x6fc>
  3f38e0:	00a923dc 	.word	0x00a923dc
  3f38e4:	00003748 	.word	0x00003748
  3f38e8:	000047e0 	.word	0x000047e0
