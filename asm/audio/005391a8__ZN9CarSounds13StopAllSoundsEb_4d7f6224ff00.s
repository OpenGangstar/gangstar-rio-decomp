/* _ZN9CarSounds13StopAllSoundsEb
 * CarSounds::StopAllSounds(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1981
 * Address: 0x005391a8  Size: 0x5ec
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1981
 * Status: analysis listing
 */

005391a8 <_ZN9CarSounds13StopAllSoundsEb>:
  5391a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5391ac:	e5d03008 	ldrb	r3, [r0, #8]
  5391b0:	e59f65d4 	ldr	r6, [pc, #1492]	; 53978c <_ZN9CarSounds13StopAllSoundsEb+0x5e4>
  5391b4:	e24ddf53 	sub	sp, sp, #332	; 0x14c
  5391b8:	e3530000 	cmp	r3, #0	; 0x0
  5391bc:	e1a04000 	mov	r4, r0
  5391c0:	e08f6006 	add	r6, pc, r6
  5391c4:	e1a0b001 	mov	fp, r1
  5391c8:	1a000001 	bne	5391d4 <_ZN9CarSounds13StopAllSoundsEb+0x2c>
  5391cc:	e28ddf53 	add	sp, sp, #332	; 0x14c
  5391d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5391d4:	eb0f5d3f 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5391d8:	e59430a4 	ldr	r3, [r4, #164]
  5391dc:	e3530000 	cmp	r3, #0	; 0x0
  5391e0:	e1a05000 	mov	r5, r0
  5391e4:	da00001c 	ble	53925c <_ZN9CarSounds13StopAllSoundsEb+0xb4>
  5391e8:	e35b0000 	cmp	fp, #0	; 0x0
  5391ec:	1a0000a5 	bne	539488 <_ZN9CarSounds13StopAllSoundsEb+0x2e0>
  5391f0:	e1a0700b 	mov	r7, fp
  5391f4:	ea000007 	b	539218 <_ZN9CarSounds13StopAllSoundsEb+0x70>
  5391f8:	e1a01008 	mov	r1, r8
  5391fc:	e1a00005 	mov	r0, r5
  539200:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539204:	e2877001 	add	r7, r7, #1	; 0x1
  539208:	eb0f6007 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  53920c:	e59430a4 	ldr	r3, [r4, #164]
  539210:	e1570003 	cmp	r7, r3
  539214:	aa000010 	bge	53925c <_ZN9CarSounds13StopAllSoundsEb+0xb4>
  539218:	e0878107 	add	r8, r7, r7, lsl #2
  53921c:	e1a00005 	mov	r0, r5
  539220:	e0848188 	add	r8, r4, r8, lsl #3
  539224:	e2888f8e 	add	r8, r8, #568	; 0x238
  539228:	e1a01008 	mov	r1, r8
  53922c:	eb0f6069 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539230:	e3500000 	cmp	r0, #0	; 0x0
  539234:	1affffef 	bne	5391f8 <_ZN9CarSounds13StopAllSoundsEb+0x50>
  539238:	e1a01008 	mov	r1, r8
  53923c:	e1a00005 	mov	r0, r5
  539240:	eb0f6074 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539244:	e3500002 	cmp	r0, #2	; 0x2
  539248:	0affffea 	beq	5391f8 <_ZN9CarSounds13StopAllSoundsEb+0x50>
  53924c:	e59430a4 	ldr	r3, [r4, #164]
  539250:	e2877001 	add	r7, r7, #1	; 0x1
  539254:	e1570003 	cmp	r7, r3
  539258:	baffffee 	blt	539218 <_ZN9CarSounds13StopAllSoundsEb+0x70>
  53925c:	e59433e4 	ldr	r3, [r4, #996]
  539260:	e3530000 	cmp	r3, #0	; 0x0
  539264:	da00001e 	ble	5392e4 <_ZN9CarSounds13StopAllSoundsEb+0x13c>
  539268:	e35b0000 	cmp	fp, #0	; 0x0
  53926c:	1a0000b4 	bne	539544 <_ZN9CarSounds13StopAllSoundsEb+0x39c>
  539270:	e1a0600b 	mov	r6, fp
  539274:	ea000007 	b	539298 <_ZN9CarSounds13StopAllSoundsEb+0xf0>
  539278:	e1a01007 	mov	r1, r7
  53927c:	e1a00005 	mov	r0, r5
  539280:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539284:	e2866001 	add	r6, r6, #1	; 0x1
  539288:	eb0f5fe7 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  53928c:	e59433e4 	ldr	r3, [r4, #996]
  539290:	e1560003 	cmp	r6, r3
  539294:	aa000012 	bge	5392e4 <_ZN9CarSounds13StopAllSoundsEb+0x13c>
  539298:	e0867106 	add	r7, r6, r6, lsl #2
  53929c:	e1a00005 	mov	r0, r5
  5392a0:	e1a07187 	lsl	r7, r7, #3
  5392a4:	e2877e57 	add	r7, r7, #1392	; 0x570
  5392a8:	e2877008 	add	r7, r7, #8	; 0x8
  5392ac:	e0847007 	add	r7, r4, r7
  5392b0:	e1a01007 	mov	r1, r7
  5392b4:	eb0f6047 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  5392b8:	e3500000 	cmp	r0, #0	; 0x0
  5392bc:	1affffed 	bne	539278 <_ZN9CarSounds13StopAllSoundsEb+0xd0>
  5392c0:	e1a01007 	mov	r1, r7
  5392c4:	e1a00005 	mov	r0, r5
  5392c8:	eb0f6052 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  5392cc:	e3500002 	cmp	r0, #2	; 0x2
  5392d0:	0affffe8 	beq	539278 <_ZN9CarSounds13StopAllSoundsEb+0xd0>
  5392d4:	e59433e4 	ldr	r3, [r4, #996]
  5392d8:	e2866001 	add	r6, r6, #1	; 0x1
  5392dc:	e1560003 	cmp	r6, r3
  5392e0:	baffffec 	blt	539298 <_ZN9CarSounds13StopAllSoundsEb+0xf0>
  5392e4:	e5d43794 	ldrb	r3, [r4, #1940]
  5392e8:	e3530000 	cmp	r3, #0	; 0x0
  5392ec:	1a000036 	bne	5393cc <_ZN9CarSounds13StopAllSoundsEb+0x224>
  5392f0:	e5d43724 	ldrb	r3, [r4, #1828]
  5392f4:	e3530000 	cmp	r3, #0	; 0x0
  5392f8:	1a00004d 	bne	539434 <_ZN9CarSounds13StopAllSoundsEb+0x28c>
  5392fc:	e5d437f0 	ldrb	r3, [r4, #2032]
  539300:	e3530000 	cmp	r3, #0	; 0x0
  539304:	0a000002 	beq	539314 <_ZN9CarSounds13StopAllSoundsEb+0x16c>
  539308:	e5943848 	ldr	r3, [r4, #2120]
  53930c:	e3530001 	cmp	r3, #1	; 0x1
  539310:	0a0000c4 	beq	539628 <_ZN9CarSounds13StopAllSoundsEb+0x480>
  539314:	e5d43850 	ldrb	r3, [r4, #2128]
  539318:	e3530000 	cmp	r3, #0	; 0x0
  53931c:	0affffaa 	beq	5391cc <_ZN9CarSounds13StopAllSoundsEb+0x24>
  539320:	e2846d22 	add	r6, r4, #2176	; 0x880
  539324:	e1a00005 	mov	r0, r5
  539328:	e2866008 	add	r6, r6, #8	; 0x8
  53932c:	e1a01006 	mov	r1, r6
  539330:	eb0f6028 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539334:	e3500000 	cmp	r0, #0	; 0x0
  539338:	0a0000ef 	beq	5396fc <_ZN9CarSounds13StopAllSoundsEb+0x554>
  53933c:	e1a00005 	mov	r0, r5
  539340:	e1a01006 	mov	r1, r6
  539344:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539348:	eb0f5fb7 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  53934c:	e35b0000 	cmp	fp, #0	; 0x0
  539350:	1a0000e0 	bne	5396d8 <_ZN9CarSounds13StopAllSoundsEb+0x530>
  539354:	e5d438c4 	ldrb	r3, [r4, #2244]
  539358:	e3530000 	cmp	r3, #0	; 0x0
  53935c:	1a0000c8 	bne	539684 <_ZN9CarSounds13StopAllSoundsEb+0x4dc>
  539360:	e5943924 	ldr	r3, [r4, #2340]
  539364:	e3530000 	cmp	r3, #0	; 0x0
  539368:	daffff97 	ble	5391cc <_ZN9CarSounds13StopAllSoundsEb+0x24>
  53936c:	e59439c8 	ldr	r3, [r4, #2504]
  539370:	e3530000 	cmp	r3, #0	; 0x0
  539374:	baffff94 	blt	5391cc <_ZN9CarSounds13StopAllSoundsEb+0x24>
  539378:	e2846e9a 	add	r6, r4, #2464	; 0x9a0
  53937c:	e1a00005 	mov	r0, r5
  539380:	e1a01006 	mov	r1, r6
  539384:	eb0f6013 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539388:	e3500000 	cmp	r0, #0	; 0x0
  53938c:	0a0000e6 	beq	53972c <_ZN9CarSounds13StopAllSoundsEb+0x584>
  539390:	e1a00005 	mov	r0, r5
  539394:	e1a01006 	mov	r1, r6
  539398:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  53939c:	eb0f5fa2 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  5393a0:	e28d5008 	add	r5, sp, #8	; 0x8
  5393a4:	e1a00005 	mov	r0, r5
  5393a8:	ebff9b98 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5393ac:	e1a01005 	mov	r1, r5
  5393b0:	e1a00006 	mov	r0, r6
  5393b4:	eb0f7d72 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5393b8:	e1a00005 	mov	r0, r5
  5393bc:	eb0f7d0d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5393c0:	e3e03000 	mvn	r3, #0	; 0x0
  5393c4:	e58439c8 	str	r3, [r4, #2504]
  5393c8:	eaffff7f 	b	5391cc <_ZN9CarSounds13StopAllSoundsEb+0x24>
  5393cc:	e59437e8 	ldr	r3, [r4, #2024]
  5393d0:	e3530001 	cmp	r3, #1	; 0x1
  5393d4:	1affffc5 	bne	5392f0 <_ZN9CarSounds13StopAllSoundsEb+0x148>
  5393d8:	e2846d1f 	add	r6, r4, #1984	; 0x7c0
  5393dc:	e1a00005 	mov	r0, r5
  5393e0:	e1a01006 	mov	r1, r6
  5393e4:	eb0f5ffb 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  5393e8:	e3500000 	cmp	r0, #0	; 0x0
  5393ec:	0a0000e0 	beq	539774 <_ZN9CarSounds13StopAllSoundsEb+0x5cc>
  5393f0:	e1a00005 	mov	r0, r5
  5393f4:	e1a01006 	mov	r1, r6
  5393f8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5393fc:	eb0f5f8a 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539400:	e35b0000 	cmp	fp, #0	; 0x0
  539404:	0affffb9 	beq	5392f0 <_ZN9CarSounds13StopAllSoundsEb+0x148>
  539408:	e28d70d0 	add	r7, sp, #208	; 0xd0
  53940c:	e1a00007 	mov	r0, r7
  539410:	ebff9b7e 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  539414:	e1a01007 	mov	r1, r7
  539418:	e1a00006 	mov	r0, r6
  53941c:	eb0f7d58 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539420:	e1a00007 	mov	r0, r7
  539424:	eb0f7cf3 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539428:	e3a03000 	mov	r3, #0	; 0x0
  53942c:	e58437e8 	str	r3, [r4, #2024]
  539430:	eaffffae 	b	5392f0 <_ZN9CarSounds13StopAllSoundsEb+0x148>
  539434:	e2846e75 	add	r6, r4, #1872	; 0x750
  539438:	e1a00005 	mov	r0, r5
  53943c:	e1a01006 	mov	r1, r6
  539440:	eb0f5fe4 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539444:	e3500000 	cmp	r0, #0	; 0x0
  539448:	0a0000b1 	beq	539714 <_ZN9CarSounds13StopAllSoundsEb+0x56c>
  53944c:	e1a00005 	mov	r0, r5
  539450:	e1a01006 	mov	r1, r6
  539454:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539458:	eb0f5f73 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  53945c:	e35b0000 	cmp	fp, #0	; 0x0
  539460:	0affffa5 	beq	5392fc <_ZN9CarSounds13StopAllSoundsEb+0x154>
  539464:	e28d70a8 	add	r7, sp, #168	; 0xa8
  539468:	e1a00007 	mov	r0, r7
  53946c:	ebff9b67 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  539470:	e1a00006 	mov	r0, r6
  539474:	e1a01007 	mov	r1, r7
  539478:	eb0f7d41 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53947c:	e1a00007 	mov	r0, r7
  539480:	eb0f7cdc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539484:	eaffff9c 	b	5392fc <_ZN9CarSounds13StopAllSoundsEb+0x154>
  539488:	e59f3300 	ldr	r3, [pc, #768]	; 539790 <_ZN9CarSounds13StopAllSoundsEb+0x5e8>
  53948c:	e3a07000 	mov	r7, #0	; 0x0
  539490:	e58db004 	str	fp, [sp, #4]
  539494:	e28d9e12 	add	r9, sp, #288	; 0x120
  539498:	e1a08007 	mov	r8, r7
  53949c:	e1a0a006 	mov	sl, r6
  5394a0:	e1a0b003 	mov	fp, r3
  5394a4:	ea000017 	b	539508 <_ZN9CarSounds13StopAllSoundsEb+0x360>
  5394a8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5394ac:	e1a00005 	mov	r0, r5
  5394b0:	e1a01006 	mov	r1, r6
  5394b4:	eb0f5f5c 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  5394b8:	e79ae00b 	ldr	lr, [sl, fp]
  5394bc:	e28dce13 	add	ip, sp, #304	; 0x130
  5394c0:	e1a01009 	mov	r1, r9
  5394c4:	e1a00006 	mov	r0, r6
  5394c8:	e3e02000 	mvn	r2, #0	; 0x0
  5394cc:	e3e03000 	mvn	r3, #0	; 0x0
  5394d0:	e58d8130 	str	r8, [sp, #304]
  5394d4:	e14c20f8 	strd	r2, [ip, #-8]
  5394d8:	e28e3008 	add	r3, lr, #8	; 0x8
  5394dc:	e58d8134 	str	r8, [sp, #308]
  5394e0:	e58d3120 	str	r3, [sp, #288]
  5394e4:	e58d8138 	str	r8, [sp, #312]
  5394e8:	e58d813c 	str	r8, [sp, #316]
  5394ec:	e58d8140 	str	r8, [sp, #320]
  5394f0:	eb0f7d23 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5394f4:	e1a00009 	mov	r0, r9
  5394f8:	eb0f7cbe 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5394fc:	e59430a4 	ldr	r3, [r4, #164]
  539500:	e1530007 	cmp	r3, r7
  539504:	da00003f 	ble	539608 <_ZN9CarSounds13StopAllSoundsEb+0x460>
  539508:	e0876107 	add	r6, r7, r7, lsl #2
  53950c:	e1a00005 	mov	r0, r5
  539510:	e2877001 	add	r7, r7, #1	; 0x1
  539514:	e0846186 	add	r6, r4, r6, lsl #3
  539518:	e2866f8e 	add	r6, r6, #568	; 0x238
  53951c:	e1a01006 	mov	r1, r6
  539520:	eb0f5fac 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539524:	e3500000 	cmp	r0, #0	; 0x0
  539528:	1affffde 	bne	5394a8 <_ZN9CarSounds13StopAllSoundsEb+0x300>
  53952c:	e1a01006 	mov	r1, r6
  539530:	e1a00005 	mov	r0, r5
  539534:	eb0f5fb7 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539538:	e3500002 	cmp	r0, #2	; 0x2
  53953c:	1affffdd 	bne	5394b8 <_ZN9CarSounds13StopAllSoundsEb+0x310>
  539540:	eaffffd8 	b	5394a8 <_ZN9CarSounds13StopAllSoundsEb+0x300>
  539544:	e59f3244 	ldr	r3, [pc, #580]	; 539790 <_ZN9CarSounds13StopAllSoundsEb+0x5e8>
  539548:	e3a07000 	mov	r7, #0	; 0x0
  53954c:	e58db004 	str	fp, [sp, #4]
  539550:	e28d90f8 	add	r9, sp, #248	; 0xf8
  539554:	e1a08007 	mov	r8, r7
  539558:	e1a0a006 	mov	sl, r6
  53955c:	e1a0b003 	mov	fp, r3
  539560:	ea000017 	b	5395c4 <_ZN9CarSounds13StopAllSoundsEb+0x41c>
  539564:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  539568:	e1a00005 	mov	r0, r5
  53956c:	e1a01006 	mov	r1, r6
  539570:	eb0f5f2d 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539574:	e79ae00b 	ldr	lr, [sl, fp]
  539578:	e28dcc01 	add	ip, sp, #256	; 0x100
  53957c:	e1a01009 	mov	r1, r9
  539580:	e1a00006 	mov	r0, r6
  539584:	e3e02000 	mvn	r2, #0	; 0x0
  539588:	e3e03000 	mvn	r3, #0	; 0x0
  53958c:	e58d8108 	str	r8, [sp, #264]
  539590:	e1cc20f0 	strd	r2, [ip]
  539594:	e28e3008 	add	r3, lr, #8	; 0x8
  539598:	e58d810c 	str	r8, [sp, #268]
  53959c:	e58d30f8 	str	r3, [sp, #248]
  5395a0:	e58d8110 	str	r8, [sp, #272]
  5395a4:	e58d8114 	str	r8, [sp, #276]
  5395a8:	e58d8118 	str	r8, [sp, #280]
  5395ac:	eb0f7cf4 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5395b0:	e1a00009 	mov	r0, r9
  5395b4:	eb0f7c8f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5395b8:	e59433e4 	ldr	r3, [r4, #996]
  5395bc:	e1530007 	cmp	r3, r7
  5395c0:	da000013 	ble	539614 <_ZN9CarSounds13StopAllSoundsEb+0x46c>
  5395c4:	e0876107 	add	r6, r7, r7, lsl #2
  5395c8:	e1a00005 	mov	r0, r5
  5395cc:	e2877001 	add	r7, r7, #1	; 0x1
  5395d0:	e1a06186 	lsl	r6, r6, #3
  5395d4:	e2866e57 	add	r6, r6, #1392	; 0x570
  5395d8:	e2866008 	add	r6, r6, #8	; 0x8
  5395dc:	e0846006 	add	r6, r4, r6
  5395e0:	e1a01006 	mov	r1, r6
  5395e4:	eb0f5f7b 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  5395e8:	e3500000 	cmp	r0, #0	; 0x0
  5395ec:	1affffdc 	bne	539564 <_ZN9CarSounds13StopAllSoundsEb+0x3bc>
  5395f0:	e1a01006 	mov	r1, r6
  5395f4:	e1a00005 	mov	r0, r5
  5395f8:	eb0f5f86 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  5395fc:	e3500002 	cmp	r0, #2	; 0x2
  539600:	1affffdb 	bne	539574 <_ZN9CarSounds13StopAllSoundsEb+0x3cc>
  539604:	eaffffd6 	b	539564 <_ZN9CarSounds13StopAllSoundsEb+0x3bc>
  539608:	e59db004 	ldr	fp, [sp, #4]
  53960c:	e1a0600a 	mov	r6, sl
  539610:	eaffff11 	b	53925c <_ZN9CarSounds13StopAllSoundsEb+0xb4>
  539614:	e5d43794 	ldrb	r3, [r4, #1940]
  539618:	e59db004 	ldr	fp, [sp, #4]
  53961c:	e3530000 	cmp	r3, #0	; 0x0
  539620:	0affff32 	beq	5392f0 <_ZN9CarSounds13StopAllSoundsEb+0x148>
  539624:	eaffff68 	b	5393cc <_ZN9CarSounds13StopAllSoundsEb+0x224>
  539628:	e2846e82 	add	r6, r4, #2080	; 0x820
  53962c:	e1a00005 	mov	r0, r5
  539630:	e1a01006 	mov	r1, r6
  539634:	eb0f5f67 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539638:	e3500000 	cmp	r0, #0	; 0x0
  53963c:	0a000046 	beq	53975c <_ZN9CarSounds13StopAllSoundsEb+0x5b4>
  539640:	e1a00005 	mov	r0, r5
  539644:	e1a01006 	mov	r1, r6
  539648:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  53964c:	eb0f5ef6 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  539650:	e35b0000 	cmp	fp, #0	; 0x0
  539654:	0affff2e 	beq	539314 <_ZN9CarSounds13StopAllSoundsEb+0x16c>
  539658:	e28d7080 	add	r7, sp, #128	; 0x80
  53965c:	e1a00007 	mov	r0, r7
  539660:	ebff9aea 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  539664:	e1a01007 	mov	r1, r7
  539668:	e1a00006 	mov	r0, r6
  53966c:	eb0f7cc4 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539670:	e1a00007 	mov	r0, r7
  539674:	eb0f7c5f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539678:	e3a03000 	mov	r3, #0	; 0x0
  53967c:	e5843848 	str	r3, [r4, #2120]
  539680:	eaffff23 	b	539314 <_ZN9CarSounds13StopAllSoundsEb+0x16c>
  539684:	e2846e8f 	add	r6, r4, #2288	; 0x8f0
  539688:	e1a00005 	mov	r0, r5
  53968c:	e1a01006 	mov	r1, r6
  539690:	eb0f5f50 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  539694:	e3500000 	cmp	r0, #0	; 0x0
  539698:	0a000029 	beq	539744 <_ZN9CarSounds13StopAllSoundsEb+0x59c>
  53969c:	e1a00005 	mov	r0, r5
  5396a0:	e1a01006 	mov	r1, r6
  5396a4:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  5396a8:	eb0f5edf 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  5396ac:	e35b0000 	cmp	fp, #0	; 0x0
  5396b0:	0affff2a 	beq	539360 <_ZN9CarSounds13StopAllSoundsEb+0x1b8>
  5396b4:	e28d7030 	add	r7, sp, #48	; 0x30
  5396b8:	e1a00007 	mov	r0, r7
  5396bc:	ebff9ad3 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5396c0:	e1a00006 	mov	r0, r6
  5396c4:	e1a01007 	mov	r1, r7
  5396c8:	eb0f7cad 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5396cc:	e1a00007 	mov	r0, r7
  5396d0:	eb0f7c48 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5396d4:	eaffff21 	b	539360 <_ZN9CarSounds13StopAllSoundsEb+0x1b8>
  5396d8:	e28d7058 	add	r7, sp, #88	; 0x58
  5396dc:	e1a00007 	mov	r0, r7
  5396e0:	ebff9aca 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5396e4:	e1a00006 	mov	r0, r6
  5396e8:	e1a01007 	mov	r1, r7
  5396ec:	eb0f7ca4 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5396f0:	e1a00007 	mov	r0, r7
  5396f4:	eb0f7c3f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5396f8:	eaffff15 	b	539354 <_ZN9CarSounds13StopAllSoundsEb+0x1ac>
  5396fc:	e1a00005 	mov	r0, r5
  539700:	e1a01006 	mov	r1, r6
  539704:	eb0f5f43 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539708:	e3500002 	cmp	r0, #2	; 0x2
  53970c:	1affff0e 	bne	53934c <_ZN9CarSounds13StopAllSoundsEb+0x1a4>
  539710:	eaffff09 	b	53933c <_ZN9CarSounds13StopAllSoundsEb+0x194>
  539714:	e1a00005 	mov	r0, r5
  539718:	e1a01006 	mov	r1, r6
  53971c:	eb0f5f3d 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539720:	e3500002 	cmp	r0, #2	; 0x2
  539724:	1affff4c 	bne	53945c <_ZN9CarSounds13StopAllSoundsEb+0x2b4>
  539728:	eaffff47 	b	53944c <_ZN9CarSounds13StopAllSoundsEb+0x2a4>
  53972c:	e1a00005 	mov	r0, r5
  539730:	e1a01006 	mov	r1, r6
  539734:	eb0f5f37 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539738:	e3500002 	cmp	r0, #2	; 0x2
  53973c:	1affff17 	bne	5393a0 <_ZN9CarSounds13StopAllSoundsEb+0x1f8>
  539740:	eaffff12 	b	539390 <_ZN9CarSounds13StopAllSoundsEb+0x1e8>
  539744:	e1a00005 	mov	r0, r5
  539748:	e1a01006 	mov	r1, r6
  53974c:	eb0f5f31 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539750:	e3500002 	cmp	r0, #2	; 0x2
  539754:	1affffd4 	bne	5396ac <_ZN9CarSounds13StopAllSoundsEb+0x504>
  539758:	eaffffcf 	b	53969c <_ZN9CarSounds13StopAllSoundsEb+0x4f4>
  53975c:	e1a00005 	mov	r0, r5
  539760:	e1a01006 	mov	r1, r6
  539764:	eb0f5f2b 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539768:	e3500002 	cmp	r0, #2	; 0x2
  53976c:	1affffb7 	bne	539650 <_ZN9CarSounds13StopAllSoundsEb+0x4a8>
  539770:	eaffffb2 	b	539640 <_ZN9CarSounds13StopAllSoundsEb+0x498>
  539774:	e1a00005 	mov	r0, r5
  539778:	e1a01006 	mov	r1, r6
  53977c:	eb0f5f25 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  539780:	e3500002 	cmp	r0, #2	; 0x2
  539784:	1affff1d 	bne	539400 <_ZN9CarSounds13StopAllSoundsEb+0x258>
  539788:	eaffff18 	b	5393f0 <_ZN9CarSounds13StopAllSoundsEb+0x248>
  53978c:	0094c2e4 	.word	0x0094c2e4
  539790:	00002e28 	.word	0x00002e28
