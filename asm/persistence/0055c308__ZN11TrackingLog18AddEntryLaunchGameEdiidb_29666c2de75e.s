/* _ZN11TrackingLog18AddEntryLaunchGameEdiidb
 * TrackingLog::AddEntryLaunchGame(double, int, int, double, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26190
 * Address: 0x0055c308  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 26190
 * Status: analysis listing
 */

0055c308 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb>:
  55c308:	ec432b17 	vmov	d7, r2, r3
  55c30c:	eeb57b40 	fcmpzd	d7
  55c310:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c314:	e59f3124 	ldr	r3, [pc, #292]	; 55c440 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x138>
  55c318:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c31c:	e1a06000 	mov	r6, r0
  55c320:	e08f3003 	add	r3, pc, r3
  55c324:	eef1fa10 	fmstat
  55c328:	e5dd2060 	ldrb	r2, [sp, #96]
  55c32c:	1a00001d 	bne	55c3a8 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0xa0>
  55c330:	e3520000 	cmp	r2, #0	; 0x0
  55c334:	e306c3bd 	movw	ip, #25533	; 0x63bd
  55c338:	e306e3bc 	movw	lr, #25532	; 0x63bc
  55c33c:	01a0200c 	moveq	r2, ip
  55c340:	11a0200e 	movne	r2, lr
  55c344:	e58d2014 	str	r2, [sp, #20]
  55c348:	e59f20f4 	ldr	r2, [pc, #244]	; 55c444 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x13c>
  55c34c:	e28d1004 	add	r1, sp, #4	; 0x4
  55c350:	e3e04000 	mvn	r4, #0	; 0x0
  55c354:	e3a07000 	mov	r7, #0	; 0x0
  55c358:	e58d4018 	str	r4, [sp, #24]
  55c35c:	e7935002 	ldr	r5, [r3, r2]
  55c360:	e30531e1 	movw	r3, #20961	; 0x51e1
  55c364:	e58d401c 	str	r4, [sp, #28]
  55c368:	e58d3004 	str	r3, [sp, #4]
  55c36c:	e285300c 	add	r3, r5, #12	; 0xc
  55c370:	e58d700c 	str	r7, [sp, #12]
  55c374:	e58d3034 	str	r3, [sp, #52]
  55c378:	e305318c 	movw	r3, #20876	; 0x518c
  55c37c:	e58d4020 	str	r4, [sp, #32]
  55c380:	e58d3010 	str	r3, [sp, #16]
  55c384:	e58d4024 	str	r4, [sp, #36]
  55c388:	e58d4028 	str	r4, [sp, #40]
  55c38c:	ebffff4f 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c390:	e59d6034 	ldr	r6, [sp, #52]
  55c394:	e246600c 	sub	r6, r6, #12	; 0xc
  55c398:	e1560005 	cmp	r6, r5
  55c39c:	1a00001e 	bne	55c41c <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x114>
  55c3a0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c3a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c3a8:	e59f5094 	ldr	r5, [pc, #148]	; 55c444 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x13c>
  55c3ac:	ec510b17 	vmov	r0, r1, d7
  55c3b0:	e3e04000 	mvn	r4, #0	; 0x0
  55c3b4:	e3a07000 	mov	r7, #0	; 0x0
  55c3b8:	e58d4010 	str	r4, [sp, #16]
  55c3bc:	e7935005 	ldr	r5, [r3, r5]
  55c3c0:	e30233d3 	movw	r3, #9171	; 0x23d3
  55c3c4:	e58d4014 	str	r4, [sp, #20]
  55c3c8:	e58d3004 	str	r3, [sp, #4]
  55c3cc:	e285300c 	add	r3, r5, #12	; 0xc
  55c3d0:	e58d700c 	str	r7, [sp, #12]
  55c3d4:	e58d3034 	str	r3, [sp, #52]
  55c3d8:	e58d4018 	str	r4, [sp, #24]
  55c3dc:	e58d401c 	str	r4, [sp, #28]
  55c3e0:	e58d4020 	str	r4, [sp, #32]
  55c3e4:	e58d4024 	str	r4, [sp, #36]
  55c3e8:	e58d4028 	str	r4, [sp, #40]
  55c3ec:	ebfffe2b 	bl	55bca0 <_Z5mstosd>
  55c3f0:	e59d3050 	ldr	r3, [sp, #80]
  55c3f4:	e58d3014 	str	r3, [sp, #20]
  55c3f8:	e59d3054 	ldr	r3, [sp, #84]
  55c3fc:	e58d3018 	str	r3, [sp, #24]
  55c400:	e58d0010 	str	r0, [sp, #16]
  55c404:	e1cd05d8 	ldrd	r0, [sp, #88]
  55c408:	ebfffe00 	bl	55bc10 <_Z5mstomd>
  55c40c:	e28d1004 	add	r1, sp, #4	; 0x4
  55c410:	e58d001c 	str	r0, [sp, #28]
  55c414:	e1a00006 	mov	r0, r6
  55c418:	eaffffdb 	b	55c38c <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x84>
  55c41c:	e1a01004 	mov	r1, r4
  55c420:	e2860008 	add	r0, r6, #8	; 0x8
  55c424:	eb1c9ead 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c428:	e1500007 	cmp	r0, r7
  55c42c:	caffffdb 	bgt	55c3a0 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x98>
  55c430:	e1a00006 	mov	r0, r6
  55c434:	e1a01007 	mov	r1, r7
  55c438:	ebf8bfd0 	bl	38c380 <_Z10CustomFreePvi>
  55c43c:	eaffffd7 	b	55c3a0 <_ZN11TrackingLog18AddEntryLaunchGameEdiidb+0x98>
  55c440:	00929184 	.word	0x00929184
  55c444:	000041b8 	.word	0x000041b8
