/* _ZN3Car12playDriveSfxEj
 * Car::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32345
 * Address: 0x004e42b0  Size: 0x4f8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 32345
 * Status: analysis listing
 */

004e42b0 <_ZN3Car12playDriveSfxEj>:
  4e42b0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4e42b4:	e5903518 	ldr	r3, [r0, #1304]
  4e42b8:	e24ddf4d 	sub	sp, sp, #308	; 0x134
  4e42bc:	e1a04000 	mov	r4, r0
  4e42c0:	e3130010 	tst	r3, #16	; 0x10
  4e42c4:	e1a06001 	mov	r6, r1
  4e42c8:	1a000001 	bne	4e42d4 <_ZN3Car12playDriveSfxEj+0x24>
  4e42cc:	e28ddf4d 	add	sp, sp, #308	; 0x134
  4e42d0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4e42d4:	eb04ee45 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  4e42d8:	e3500000 	cmp	r0, #0	; 0x0
  4e42dc:	0afffffa 	beq	4e42cc <_ZN3Car12playDriveSfxEj+0x1c>
  4e42e0:	edd47a40 	flds	s15, [r4, #256]
  4e42e4:	eef57ac0 	fcmpezs	s15
  4e42e8:	eef1fa10 	fmstat
  4e42ec:	ca00009e 	bgt	4e456c <_ZN3Car12playDriveSfxEj+0x2bc>
  4e42f0:	e3a07000 	mov	r7, #0	; 0x0
  4e42f4:	e2845b01 	add	r5, r4, #1024	; 0x400
  4e42f8:	ebfab28c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e42fc:	e2855008 	add	r5, r5, #8	; 0x8
  4e4300:	e1a01005 	mov	r1, r5
  4e4304:	eb017835 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e4308:	e3500000 	cmp	r0, #0	; 0x0
  4e430c:	0a00008f 	beq	4e4550 <_ZN3Car12playDriveSfxEj+0x2a0>
  4e4310:	e3a00001 	mov	r0, #1	; 0x1
  4e4314:	e3570000 	cmp	r7, #0	; 0x0
  4e4318:	1a0000be 	bne	4e4618 <_ZN3Car12playDriveSfxEj+0x368>
  4e431c:	e3500000 	cmp	r0, #0	; 0x0
  4e4320:	1a0000c1 	bne	4e462c <_ZN3Car12playDriveSfxEj+0x37c>
  4e4324:	e5943518 	ldr	r3, [r4, #1304]
  4e4328:	e3130002 	tst	r3, #2	; 0x2
  4e432c:	0a0000b7 	beq	4e4610 <_ZN3Car12playDriveSfxEj+0x360>
  4e4330:	e59432e0 	ldr	r3, [r4, #736]
  4e4334:	e5d320d4 	ldrb	r2, [r3, #212]
  4e4338:	e3520000 	cmp	r2, #0	; 0x0
  4e433c:	1a000002 	bne	4e434c <_ZN3Car12playDriveSfxEj+0x9c>
  4e4340:	e5d33124 	ldrb	r3, [r3, #292]
  4e4344:	e3530000 	cmp	r3, #0	; 0x0
  4e4348:	0a0000b0 	beq	4e4610 <_ZN3Car12playDriveSfxEj+0x360>
  4e434c:	e59472c4 	ldr	r7, [r4, #708]
  4e4350:	e3570001 	cmp	r7, #1	; 0x1
  4e4354:	13a07000 	movne	r7, #0	; 0x0
  4e4358:	03a07001 	moveq	r7, #1	; 0x1
  4e435c:	e2845e43 	add	r5, r4, #1072	; 0x430
  4e4360:	ebfab272 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4364:	e1a01005 	mov	r1, r5
  4e4368:	eb01781c 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e436c:	e3500000 	cmp	r0, #0	; 0x0
  4e4370:	0a00006f 	beq	4e4534 <_ZN3Car12playDriveSfxEj+0x284>
  4e4374:	e3a00001 	mov	r0, #1	; 0x1
  4e4378:	e3570000 	cmp	r7, #0	; 0x0
  4e437c:	0a000084 	beq	4e4594 <_ZN3Car12playDriveSfxEj+0x2e4>
  4e4380:	e3500000 	cmp	r0, #0	; 0x0
  4e4384:	058407e4 	streq	r0, [r4, #2020]
  4e4388:	1a00008c 	bne	4e45c0 <_ZN3Car12playDriveSfxEj+0x310>
  4e438c:	e5943050 	ldr	r3, [r4, #80]
  4e4390:	e3530024 	cmp	r3, #36	; 0x24
  4e4394:	0a0000f2 	beq	4e4764 <_ZN3Car12playDriveSfxEj+0x4b4>
  4e4398:	ebfab264 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e439c:	e59f23ec 	ldr	r2, [pc, #1004]	; 4e4790 <_ZN3Car12playDriveSfxEj+0x4e0>
  4e43a0:	e28d7088 	add	r7, sp, #136	; 0x88
  4e43a4:	e3a03001 	mov	r3, #1	; 0x1
  4e43a8:	e08f2002 	add	r2, pc, r2
  4e43ac:	e1a01000 	mov	r1, r0
  4e43b0:	e1a00007 	mov	r0, r7
  4e43b4:	eddf7af4 	flds	s15, [pc, #976]
  4e43b8:	edcd7a00 	fsts	s15, [sp]
  4e43bc:	eb00e37b 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4e43c0:	e1a00005 	mov	r0, r5
  4e43c4:	e1a01007 	mov	r1, r7
  4e43c8:	eb10d16d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4e43cc:	e1a00007 	mov	r0, r7
  4e43d0:	eb10d108 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e43d4:	e1a00004 	mov	r0, r4
  4e43d8:	eb051364 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4e43dc:	e3500000 	cmp	r0, #0	; 0x0
  4e43e0:	0a000067 	beq	4e4584 <_ZN3Car12playDriveSfxEj+0x2d4>
  4e43e4:	e5d43544 	ldrb	r3, [r4, #1348]
  4e43e8:	e3530000 	cmp	r3, #0	; 0x0
  4e43ec:	03a03001 	moveq	r3, #1	; 0x1
  4e43f0:	05c43104 	strbeq	r3, [r4, #260]
  4e43f4:	1a000062 	bne	4e4584 <_ZN3Car12playDriveSfxEj+0x2d4>
  4e43f8:	e1a00004 	mov	r0, r4
  4e43fc:	eb051382 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4e4400:	e3500000 	cmp	r0, #0	; 0x0
  4e4404:	0a000017 	beq	4e4468 <_ZN3Car12playDriveSfxEj+0x1b8>
  4e4408:	e3a07000 	mov	r7, #0	; 0x0
  4e440c:	e5c47104 	strb	r7, [r4, #260]
  4e4410:	ebfab246 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4414:	e28d8f49 	add	r8, sp, #292	; 0x124
  4e4418:	e1a01004 	mov	r1, r4
  4e441c:	e5943000 	ldr	r3, [r4]
  4e4420:	e28d5060 	add	r5, sp, #96	; 0x60
  4e4424:	e1a0a000 	mov	sl, r0
  4e4428:	e1a00008 	mov	r0, r8
  4e442c:	e1a0e00f 	mov	lr, pc
  4e4430:	e593f06c 	ldr	pc, [r3, #108]
  4e4434:	e59f2358 	ldr	r2, [pc, #856]	; 4e4794 <_ZN3Car12playDriveSfxEj+0x4e4>
  4e4438:	e1a00005 	mov	r0, r5
  4e443c:	e1a0100a 	mov	r1, sl
  4e4440:	e08f2002 	add	r2, pc, r2
  4e4444:	e1a03008 	mov	r3, r8
  4e4448:	e3a0c001 	mov	ip, #1	; 0x1
  4e444c:	eddf7ace 	flds	s15, [pc, #824]
  4e4450:	e58d7000 	str	r7, [sp]
  4e4454:	edcd7a02 	fsts	s15, [sp, #8]
  4e4458:	e58dc004 	str	ip, [sp, #4]
  4e445c:	eb00e381 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4e4460:	e1a00005 	mov	r0, r5
  4e4464:	eb10d0e3 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e4468:	e3560001 	cmp	r6, #1	; 0x1
  4e446c:	9a000002 	bls	4e447c <_ZN3Car12playDriveSfxEj+0x1cc>
  4e4470:	e1a01006 	mov	r1, r6
  4e4474:	e1a00004 	mov	r0, r4
  4e4478:	eb04ef92 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4e447c:	ebfab22b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4480:	e5943050 	ldr	r3, [r4, #80]
  4e4484:	e30021eb 	movw	r2, #491	; 0x1eb
  4e4488:	e1530002 	cmp	r3, r2
  4e448c:	e1a06000 	mov	r6, r0
  4e4490:	0a00006f 	beq	4e4654 <_ZN3Car12playDriveSfxEj+0x3a4>
  4e4494:	e3530f7b 	cmp	r3, #492	; 0x1ec
  4e4498:	0a00006d 	beq	4e4654 <_ZN3Car12playDriveSfxEj+0x3a4>
  4e449c:	e2845d19 	add	r5, r4, #1600	; 0x640
  4e44a0:	e1a00006 	mov	r0, r6
  4e44a4:	e2855008 	add	r5, r5, #8	; 0x8
  4e44a8:	e1a01005 	mov	r1, r5
  4e44ac:	eb0177cb 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e44b0:	e3500000 	cmp	r0, #0	; 0x0
  4e44b4:	1a000089 	bne	4e46e0 <_ZN3Car12playDriveSfxEj+0x430>
  4e44b8:	e5943050 	ldr	r3, [r4, #80]
  4e44bc:	e3530024 	cmp	r3, #36	; 0x24
  4e44c0:	1affff81 	bne	4e42cc <_ZN3Car12playDriveSfxEj+0x1c>
  4e44c4:	e5d4354d 	ldrb	r3, [r4, #1357]
  4e44c8:	e3530000 	cmp	r3, #0	; 0x0
  4e44cc:	0affff7e 	beq	4e42cc <_ZN3Car12playDriveSfxEj+0x1c>
  4e44d0:	ebfab216 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e44d4:	e28d5c01 	add	r5, sp, #256	; 0x100
  4e44d8:	e1a01004 	mov	r1, r4
  4e44dc:	e5943000 	ldr	r3, [r4]
  4e44e0:	e28d6010 	add	r6, sp, #16	; 0x10
  4e44e4:	e1a07000 	mov	r7, r0
  4e44e8:	e1a00005 	mov	r0, r5
  4e44ec:	e1a0e00f 	mov	lr, pc
  4e44f0:	e593f06c 	ldr	pc, [r3, #108]
  4e44f4:	e59f229c 	ldr	r2, [pc, #668]	; 4e4798 <_ZN3Car12playDriveSfxEj+0x4e8>
  4e44f8:	e1a03005 	mov	r3, r5
  4e44fc:	e1a01007 	mov	r1, r7
  4e4500:	e08f2002 	add	r2, pc, r2
  4e4504:	e1a00006 	mov	r0, r6
  4e4508:	e3a0c001 	mov	ip, #1	; 0x1
  4e450c:	eddf7a9e 	flds	s15, [pc, #632]
  4e4510:	e3a05000 	mov	r5, #0	; 0x0
  4e4514:	e58dc004 	str	ip, [sp, #4]
  4e4518:	edcd7a02 	fsts	s15, [sp, #8]
  4e451c:	e58d5000 	str	r5, [sp]
  4e4520:	eb00e350 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4e4524:	e1a00006 	mov	r0, r6
  4e4528:	eb10d0b2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e452c:	e5c4554d 	strb	r5, [r4, #1357]
  4e4530:	eaffff65 	b	4e42cc <_ZN3Car12playDriveSfxEj+0x1c>
  4e4534:	ebfab1fd 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4538:	e1a01005 	mov	r1, r5
  4e453c:	eb017cf4 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4e4540:	e3500000 	cmp	r0, #0	; 0x0
  4e4544:	05c405d1 	strbeq	r0, [r4, #1489]
  4e4548:	0affff8a 	beq	4e4378 <_ZN3Car12playDriveSfxEj+0xc8>
  4e454c:	eaffff88 	b	4e4374 <_ZN3Car12playDriveSfxEj+0xc4>
  4e4550:	ebfab1f6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4554:	e1a01005 	mov	r1, r5
  4e4558:	eb017ced 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4e455c:	e3500000 	cmp	r0, #0	; 0x0
  4e4560:	05c405d0 	strbeq	r0, [r4, #1488]
  4e4564:	0affff6a 	beq	4e4314 <_ZN3Car12playDriveSfxEj+0x64>
  4e4568:	eaffff68 	b	4e4310 <_ZN3Car12playDriveSfxEj+0x60>
  4e456c:	e1a00004 	mov	r0, r4
  4e4570:	eb051311 	bl	6291bc <_ZNK7Vehicle20isCompletelyGroundedEv>
  4e4574:	e3500000 	cmp	r0, #0	; 0x0
  4e4578:	13a07001 	movne	r7, #1	; 0x1
  4e457c:	1affff5c 	bne	4e42f4 <_ZN3Car12playDriveSfxEj+0x44>
  4e4580:	eaffff5a 	b	4e42f0 <_ZN3Car12playDriveSfxEj+0x40>
  4e4584:	e5d43104 	ldrb	r3, [r4, #260]
  4e4588:	e3530000 	cmp	r3, #0	; 0x0
  4e458c:	0affffb5 	beq	4e4468 <_ZN3Car12playDriveSfxEj+0x1b8>
  4e4590:	eaffff98 	b	4e43f8 <_ZN3Car12playDriveSfxEj+0x148>
  4e4594:	e3500000 	cmp	r0, #0	; 0x0
  4e4598:	1a000008 	bne	4e45c0 <_ZN3Car12playDriveSfxEj+0x310>
  4e459c:	e2843e52 	add	r3, r4, #1312	; 0x520
  4e45a0:	e2833004 	add	r3, r3, #4	; 0x4
  4e45a4:	edd37a00 	flds	s15, [r3]
  4e45a8:	eef57ac0 	fcmpezs	s15
  4e45ac:	eef1fa10 	fmstat
  4e45b0:	da000002 	ble	4e45c0 <_ZN3Car12playDriveSfxEj+0x310>
  4e45b4:	e59432c4 	ldr	r3, [r4, #708]
  4e45b8:	e3530003 	cmp	r3, #3	; 0x3
  4e45bc:	0a00006f 	beq	4e4780 <_ZN3Car12playDriveSfxEj+0x4d0>
  4e45c0:	e59437e4 	ldr	r3, [r4, #2020]
  4e45c4:	e3530000 	cmp	r3, #0	; 0x0
  4e45c8:	1a00004f 	bne	4e470c <_ZN3Car12playDriveSfxEj+0x45c>
  4e45cc:	e3570000 	cmp	r7, #0	; 0x0
  4e45d0:	0a000002 	beq	4e45e0 <_ZN3Car12playDriveSfxEj+0x330>
  4e45d4:	e5d43104 	ldrb	r3, [r4, #260]
  4e45d8:	e3530000 	cmp	r3, #0	; 0x0
  4e45dc:	0affff7c 	beq	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e45e0:	e3500000 	cmp	r0, #0	; 0x0
  4e45e4:	0affff7a 	beq	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e45e8:	e5d435d1 	ldrb	r3, [r4, #1489]
  4e45ec:	e3530000 	cmp	r3, #0	; 0x0
  4e45f0:	1affff77 	bne	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e45f4:	e3a03001 	mov	r3, #1	; 0x1
  4e45f8:	e5c435d1 	strb	r3, [r4, #1489]
  4e45fc:	ebfab1cb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4600:	e1a01005 	mov	r1, r5
  4e4604:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4e4608:	eb0173ad 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e460c:	eaffff70 	b	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e4610:	e3a07000 	mov	r7, #0	; 0x0
  4e4614:	eaffff50 	b	4e435c <_ZN3Car12playDriveSfxEj+0xac>
  4e4618:	e3500000 	cmp	r0, #0	; 0x0
  4e461c:	0a000040 	beq	4e4724 <_ZN3Car12playDriveSfxEj+0x474>
  4e4620:	e5d43104 	ldrb	r3, [r4, #260]
  4e4624:	e3530000 	cmp	r3, #0	; 0x0
  4e4628:	0affff3d 	beq	4e4324 <_ZN3Car12playDriveSfxEj+0x74>
  4e462c:	e5d435d0 	ldrb	r3, [r4, #1488]
  4e4630:	e3530000 	cmp	r3, #0	; 0x0
  4e4634:	1affff3a 	bne	4e4324 <_ZN3Car12playDriveSfxEj+0x74>
  4e4638:	e3a03001 	mov	r3, #1	; 0x1
  4e463c:	e5c435d0 	strb	r3, [r4, #1488]
  4e4640:	ebfab1ba 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4644:	e1a01005 	mov	r1, r5
  4e4648:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  4e464c:	eb01739c 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4e4650:	eaffff33 	b	4e4324 <_ZN3Car12playDriveSfxEj+0x74>
  4e4654:	e5d4354c 	ldrb	r3, [r4, #1356]
  4e4658:	e3530000 	cmp	r3, #0	; 0x0
  4e465c:	0affff8e 	beq	4e449c <_ZN3Car12playDriveSfxEj+0x1ec>
  4e4660:	e28d8f46 	add	r8, sp, #280	; 0x118
  4e4664:	e1a01004 	mov	r1, r4
  4e4668:	e1a00008 	mov	r0, r8
  4e466c:	e5943000 	ldr	r3, [r4]
  4e4670:	e1a0e00f 	mov	lr, pc
  4e4674:	e593f06c 	ldr	pc, [r3, #108]
  4e4678:	e59f211c 	ldr	r2, [pc, #284]	; 4e479c <_ZN3Car12playDriveSfxEj+0x4ec>
  4e467c:	e28d7038 	add	r7, sp, #56	; 0x38
  4e4680:	e2845d19 	add	r5, r4, #1600	; 0x640
  4e4684:	e1a03008 	mov	r3, r8
  4e4688:	e08f2002 	add	r2, pc, r2
  4e468c:	e2855008 	add	r5, r5, #8	; 0x8
  4e4690:	e1a00007 	mov	r0, r7
  4e4694:	e1a01006 	mov	r1, r6
  4e4698:	e3a0c001 	mov	ip, #1	; 0x1
  4e469c:	eddf7a3a 	flds	s15, [pc, #232]
  4e46a0:	e58dc004 	str	ip, [sp, #4]
  4e46a4:	edcd7a02 	fsts	s15, [sp, #8]
  4e46a8:	e3a08000 	mov	r8, #0	; 0x0
  4e46ac:	e58d8000 	str	r8, [sp]
  4e46b0:	eb00e2ec 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4e46b4:	e1a01007 	mov	r1, r7
  4e46b8:	e1a00005 	mov	r0, r5
  4e46bc:	eb10d0b0 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4e46c0:	e1a00007 	mov	r0, r7
  4e46c4:	eb10d04b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e46c8:	e5c4854c 	strb	r8, [r4, #1356]
  4e46cc:	e1a00006 	mov	r0, r6
  4e46d0:	e1a01005 	mov	r1, r5
  4e46d4:	eb017741 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4e46d8:	e3500000 	cmp	r0, #0	; 0x0
  4e46dc:	0affff75 	beq	4e44b8 <_ZN3Car12playDriveSfxEj+0x208>
  4e46e0:	e28d7f43 	add	r7, sp, #268	; 0x10c
  4e46e4:	e1a01004 	mov	r1, r4
  4e46e8:	e1a00007 	mov	r0, r7
  4e46ec:	e5943000 	ldr	r3, [r4]
  4e46f0:	e1a0e00f 	mov	lr, pc
  4e46f4:	e593f06c 	ldr	pc, [r3, #108]
  4e46f8:	e1a00006 	mov	r0, r6
  4e46fc:	e1a01005 	mov	r1, r5
  4e4700:	e1a02007 	mov	r2, r7
  4e4704:	eb01783d 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4e4708:	eaffff6a 	b	4e44b8 <_ZN3Car12playDriveSfxEj+0x208>
  4e470c:	e3530001 	cmp	r3, #1	; 0x1
  4e4710:	1affff2f 	bne	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e4714:	e59432c4 	ldr	r3, [r4, #708]
  4e4718:	e3530003 	cmp	r3, #3	; 0x3
  4e471c:	1affffaf 	bne	4e45e0 <_ZN3Car12playDriveSfxEj+0x330>
  4e4720:	eaffff2b 	b	4e43d4 <_ZN3Car12playDriveSfxEj+0x124>
  4e4724:	ebfab181 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4728:	e59f2070 	ldr	r2, [pc, #112]	; 4e47a0 <_ZN3Car12playDriveSfxEj+0x4f0>
  4e472c:	e28d70d8 	add	r7, sp, #216	; 0xd8
  4e4730:	e3a03001 	mov	r3, #1	; 0x1
  4e4734:	e08f2002 	add	r2, pc, r2
  4e4738:	eddf7a13 	flds	s15, [pc, #76]
  4e473c:	edcd7a00 	fsts	s15, [sp]
  4e4740:	e1a01000 	mov	r1, r0
  4e4744:	e1a00007 	mov	r0, r7
  4e4748:	eb00e298 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4e474c:	e1a00005 	mov	r0, r5
  4e4750:	e1a01007 	mov	r1, r7
  4e4754:	eb10d08a 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4e4758:	e1a00007 	mov	r0, r7
  4e475c:	eb10d025 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4e4760:	eafffeef 	b	4e4324 <_ZN3Car12playDriveSfxEj+0x74>
  4e4764:	ebfab171 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4e4768:	e59f2034 	ldr	r2, [pc, #52]	; 4e47a4 <_ZN3Car12playDriveSfxEj+0x4f4>
  4e476c:	e28d70b0 	add	r7, sp, #176	; 0xb0
  4e4770:	e3a03001 	mov	r3, #1	; 0x1
  4e4774:	e08f2002 	add	r2, pc, r2
  4e4778:	e1a01000 	mov	r1, r0
  4e477c:	eaffff0b 	b	4e43b0 <_ZN3Car12playDriveSfxEj+0x100>
  4e4780:	e3a03001 	mov	r3, #1	; 0x1
  4e4784:	e58437e4 	str	r3, [r4, #2020]
  4e4788:	eafffeff 	b	4e438c <_ZN3Car12playDriveSfxEj+0xdc>
  4e478c:	00000000 	.word	0x00000000
  4e4790:	0085f520 	.word	0x0085f520
  4e4794:	0085f494 	.word	0x0085f494
  4e4798:	0085f3fc 	.word	0x0085f3fc
  4e479c:	0085f264 	.word	0x0085f264
  4e47a0:	0085f17c 	.word	0x0085f17c
  4e47a4:	0085f148 	.word	0x0085f148
