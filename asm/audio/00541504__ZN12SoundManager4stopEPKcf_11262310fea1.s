/* _ZN12SoundManager4stopEPKcf
 * SoundManager::stop(char const*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27357
 * Address: 0x00541504  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 27357
 * Status: analysis listing
 */

00541504 <_ZN12SoundManager4stopEPKcf>:
  541504:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  541508:	e59030c4 	ldr	r3, [r0, #196]
  54150c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  541510:	e1a05000 	mov	r5, r0
  541514:	e3130002 	tst	r3, #2	; 0x2
  541518:	e1a06002 	mov	r6, r2
  54151c:	e1a04001 	mov	r4, r1
  541520:	1a000001 	bne	54152c <_ZN12SoundManager4stopEPKcf+0x28>
  541524:	e28dd03c 	add	sp, sp, #60	; 0x3c
  541528:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  54152c:	e2807004 	add	r7, r0, #4	; 0x4
  541530:	e28d2034 	add	r2, sp, #52	; 0x34
  541534:	e1a00007 	mov	r0, r7
  541538:	e28d3028 	add	r3, sp, #40	; 0x28
  54153c:	e28dc024 	add	ip, sp, #36	; 0x24
  541540:	e58dc000 	str	ip, [sp]
  541544:	e28dc030 	add	ip, sp, #48	; 0x30
  541548:	e58dc004 	str	ip, [sp, #4]
  54154c:	e28dc02c 	add	ip, sp, #44	; 0x2c
  541550:	e58dc008 	str	ip, [sp, #8]
  541554:	e28dc020 	add	ip, sp, #32	; 0x20
  541558:	e58dc00c 	str	ip, [sp, #12]
  54155c:	eb100916 	bl	9439bc <_ZNK3vox15VoxSoundPackXML17GetDataSourceInfoEPKcRiRS2_RNS_11FormatTypesES3_S3_RNS_21VoxSourceLoadingFlagsE>
  541560:	e3500000 	cmp	r0, #0	; 0x0
  541564:	0a00004e 	beq	5416a4 <_ZN12SoundManager4stopEPKcf+0x1a0>
  541568:	e1a00007 	mov	r0, r7
  54156c:	e28d201c 	add	r2, sp, #28	; 0x1c
  541570:	e28d3018 	add	r3, sp, #24	; 0x18
  541574:	e59d102c 	ldr	r1, [sp, #44]
  541578:	e3a04000 	mov	r4, #0	; 0x0
  54157c:	e28dc014 	add	ip, sp, #20	; 0x14
  541580:	e58d401c 	str	r4, [sp, #28]
  541584:	e58dc000 	str	ip, [sp]
  541588:	e58d4018 	str	r4, [sp, #24]
  54158c:	eb1007af 	bl	943450 <_ZNK3vox15VoxSoundPackXML11GetBankInfoEiRiS1_RNS_20PriorityBankBehaviorE>
  541590:	e59d7018 	ldr	r7, [sp, #24]
  541594:	e1570004 	cmp	r7, r4
  541598:	0affffe1 	beq	541524 <_ZN12SoundManager4stopEPKcf+0x20>
  54159c:	e0870107 	add	r0, r7, r7, lsl #2
  5415a0:	e59f1110 	ldr	r1, [pc, #272]	; 5416b8 <_ZN12SoundManager4stopEPKcf+0x1b4>
  5415a4:	e2800001 	add	r0, r0, #1	; 0x1
  5415a8:	e3002315 	movw	r2, #789	; 0x315
  5415ac:	e08f1001 	add	r1, pc, r1
  5415b0:	e3a03002 	mov	r3, #2	; 0x2
  5415b4:	e1a00180 	lsl	r0, r0, #3
  5415b8:	e3e0a000 	mvn	sl, #0	; 0x0
  5415bc:	ebf92b3a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5415c0:	e59f10f4 	ldr	r1, [pc, #244]	; 5416bc <_ZN12SoundManager4stopEPKcf+0x1b8>
  5415c4:	e1a02004 	mov	r2, r4
  5415c8:	e3e0b000 	mvn	fp, #0	; 0x0
  5415cc:	e79f1001 	ldr	r1, [pc, r1]
  5415d0:	e2811008 	add	r1, r1, #8	; 0x8
  5415d4:	e1a09000 	mov	r9, r0
  5415d8:	e5807004 	str	r7, [r0, #4]
  5415dc:	e2808008 	add	r8, r0, #8	; 0x8
  5415e0:	e1a03000 	mov	r3, r0
  5415e4:	e3a00028 	mov	r0, #40	; 0x28
  5415e8:	e5890000 	str	r0, [r9]
  5415ec:	e2822001 	add	r2, r2, #1	; 0x1
  5415f0:	e1c3a1f0 	strd	sl, [r3, #16]
  5415f4:	e1570002 	cmp	r7, r2
  5415f8:	e5834018 	str	r4, [r3, #24]
  5415fc:	e583401c 	str	r4, [r3, #28]
  541600:	e5834020 	str	r4, [r3, #32]
  541604:	e5834024 	str	r4, [r3, #36]
  541608:	e5834028 	str	r4, [r3, #40]
  54160c:	e5831008 	str	r1, [r3, #8]
  541610:	e2833028 	add	r3, r3, #40	; 0x28
  541614:	1afffff4 	bne	5415ec <_ZN12SoundManager4stopEPKcf+0xe8>
  541618:	e59dc034 	ldr	ip, [sp, #52]
  54161c:	e1a02008 	mov	r2, r8
  541620:	e5951064 	ldr	r1, [r5, #100]
  541624:	e59500cc 	ldr	r0, [r5, #204]
  541628:	e08cc10c 	add	ip, ip, ip, lsl #2
  54162c:	e59d3018 	ldr	r3, [sp, #24]
  541630:	e081118c 	add	r1, r1, ip, lsl #3
  541634:	eb0f3e30 	bl	910efc <_ZN3vox9VoxEngine17GetEmitterHandlesERNS_10DataHandleEPNS_13EmitterHandleEi>
  541638:	e250a000 	subs	sl, r0, #0	; 0x0
  54163c:	da000008 	ble	541664 <_ZN12SoundManager4stopEPKcf+0x160>
  541640:	e1a07008 	mov	r7, r8
  541644:	e1a01007 	mov	r1, r7
  541648:	e2844001 	add	r4, r4, #1	; 0x1
  54164c:	e1a00005 	mov	r0, r5
  541650:	e1a02006 	mov	r2, r6
  541654:	ebffff9a 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  541658:	e154000a 	cmp	r4, sl
  54165c:	e2877028 	add	r7, r7, #40	; 0x28
  541660:	1afffff7 	bne	541644 <_ZN12SoundManager4stopEPKcf+0x140>
  541664:	e3580000 	cmp	r8, #0	; 0x0
  541668:	0affffad 	beq	541524 <_ZN12SoundManager4stopEPKcf+0x20>
  54166c:	e5184004 	ldr	r4, [r8, #-4]
  541670:	e0844104 	add	r4, r4, r4, lsl #2
  541674:	e0884184 	add	r4, r8, r4, lsl #3
  541678:	e1580004 	cmp	r8, r4
  54167c:	0a000005 	beq	541698 <_ZN12SoundManager4stopEPKcf+0x194>
  541680:	e5343028 	ldr	r3, [r4, #-40]!
  541684:	e1a00004 	mov	r0, r4
  541688:	e1a0e00f 	mov	lr, pc
  54168c:	e593f000 	ldr	pc, [r3]
  541690:	e1580004 	cmp	r8, r4
  541694:	1afffff9 	bne	541680 <_ZN12SoundManager4stopEPKcf+0x17c>
  541698:	e1a00009 	mov	r0, r9
  54169c:	ebf92bf2 	bl	38c66c <_ZdaPv>
  5416a0:	eaffff9f 	b	541524 <_ZN12SoundManager4stopEPKcf+0x20>
  5416a4:	e59f0014 	ldr	r0, [pc, #20]	; 5416c0 <_ZN12SoundManager4stopEPKcf+0x1bc>
  5416a8:	e1a01004 	mov	r1, r4
  5416ac:	e08f0000 	add	r0, pc, r0
  5416b0:	ebf8bbb4 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  5416b4:	eaffff9a 	b	541524 <_ZN12SoundManager4stopEPKcf+0x20>
  5416b8:	00805114 	.word	0x00805114
  5416bc:	00946d00 	.word	0x00946d00
  5416c0:	00805164 	.word	0x00805164
