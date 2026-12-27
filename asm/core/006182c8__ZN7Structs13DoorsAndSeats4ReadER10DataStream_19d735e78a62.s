/* _ZN7Structs13DoorsAndSeats4ReadER10DataStream
 * Structs::DoorsAndSeats::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17401
 * Address: 0x006182c8  Size: 0x67c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17401
 * Status: analysis listing
 */

006182c8 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream>:
  6182c8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6182cc:	e1a04000 	mov	r4, r0
  6182d0:	e24dd034 	sub	sp, sp, #52	; 0x34
  6182d4:	e1a00001 	mov	r0, r1
  6182d8:	e1a05001 	mov	r5, r1
  6182dc:	ebfc7441 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6182e0:	e5948004 	ldr	r8, [r4, #4]
  6182e4:	e5949000 	ldr	r9, [r4]
  6182e8:	e59f764c 	ldr	r7, [pc, #1612]	; 61893c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x674>
  6182ec:	e59f664c 	ldr	r6, [pc, #1612]	; 618940 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x678>
  6182f0:	e0692008 	rsb	r2, r9, r8
  6182f4:	e08f7007 	add	r7, pc, r7
  6182f8:	e1a02142 	asr	r2, r2, #2
  6182fc:	e7976006 	ldr	r6, [r7, r6]
  618300:	e286700c 	add	r7, r6, #12	; 0xc
  618304:	e58d702c 	str	r7, [sp, #44]
  618308:	e1500002 	cmp	r0, r2
  61830c:	2a00014e 	bcs	61884c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x584>
  618310:	e0899100 	add	r9, r9, r0, lsl #2
  618314:	e1590008 	cmp	r9, r8
  618318:	0a000006 	beq	618338 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x70>
  61831c:	e1a0a009 	mov	sl, r9
  618320:	e49ab004 	ldr	fp, [sl], #4
  618324:	e24bb00c 	sub	fp, fp, #12	; 0xc
  618328:	e15b0006 	cmp	fp, r6
  61832c:	1a00015e 	bne	6188ac <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x5e4>
  618330:	e158000a 	cmp	r8, sl
  618334:	1afffff9 	bne	618320 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x58>
  618338:	e5849004 	str	r9, [r4, #4]
  61833c:	e59d802c 	ldr	r8, [sp, #44]
  618340:	e248800c 	sub	r8, r8, #12	; 0xc
  618344:	e1580006 	cmp	r8, r6
  618348:	1a000172 	bne	618918 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x650>
  61834c:	e5943000 	ldr	r3, [r4]
  618350:	e5942004 	ldr	r2, [r4, #4]
  618354:	e0632002 	rsb	r2, r3, r2
  618358:	e1b02122 	lsrs	r2, r2, #2
  61835c:	0a00000b 	beq	618390 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0xc8>
  618360:	e3a01000 	mov	r1, #0	; 0x0
  618364:	e1a08001 	mov	r8, r1
  618368:	e0831101 	add	r1, r3, r1, lsl #2
  61836c:	e1a00005 	mov	r0, r5
  618370:	ebfc74b7 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  618374:	e5943000 	ldr	r3, [r4]
  618378:	e5942004 	ldr	r2, [r4, #4]
  61837c:	e2888001 	add	r8, r8, #1	; 0x1
  618380:	e1a01008 	mov	r1, r8
  618384:	e0632002 	rsb	r2, r3, r2
  618388:	e1580142 	cmp	r8, r2, asr #2
  61838c:	3afffff5 	bcc	618368 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0xa0>
  618390:	e284100c 	add	r1, r4, #12	; 0xc
  618394:	e1a00005 	mov	r0, r5
  618398:	ebfc74ad 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  61839c:	e1a00005 	mov	r0, r5
  6183a0:	ebfc7410 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6183a4:	e5948014 	ldr	r8, [r4, #20]
  6183a8:	e594b010 	ldr	fp, [r4, #16]
  6183ac:	e58d7028 	str	r7, [sp, #40]
  6183b0:	e06b2008 	rsb	r2, fp, r8
  6183b4:	e1a02142 	asr	r2, r2, #2
  6183b8:	e1500002 	cmp	r0, r2
  6183bc:	2a00011c 	bcs	618834 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x56c>
  6183c0:	e08bb100 	add	fp, fp, r0, lsl #2
  6183c4:	e15b0008 	cmp	fp, r8
  6183c8:	0a000006 	beq	6183e8 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x120>
  6183cc:	e1a0a00b 	mov	sl, fp
  6183d0:	e49a9004 	ldr	r9, [sl], #4
  6183d4:	e249900c 	sub	r9, r9, #12	; 0xc
  6183d8:	e1590006 	cmp	r9, r6
  6183dc:	1a000129 	bne	618888 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x5c0>
  6183e0:	e158000a 	cmp	r8, sl
  6183e4:	1afffff9 	bne	6183d0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x108>
  6183e8:	e584b014 	str	fp, [r4, #20]
  6183ec:	e59d8028 	ldr	r8, [sp, #40]
  6183f0:	e248800c 	sub	r8, r8, #12	; 0xc
  6183f4:	e1580006 	cmp	r8, r6
  6183f8:	1a00013d 	bne	6188f4 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x62c>
  6183fc:	e5943010 	ldr	r3, [r4, #16]
  618400:	e5942014 	ldr	r2, [r4, #20]
  618404:	e0632002 	rsb	r2, r3, r2
  618408:	e1b02122 	lsrs	r2, r2, #2
  61840c:	0a00000b 	beq	618440 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x178>
  618410:	e3a01000 	mov	r1, #0	; 0x0
  618414:	e1a08001 	mov	r8, r1
  618418:	e0831101 	add	r1, r3, r1, lsl #2
  61841c:	e1a00005 	mov	r0, r5
  618420:	ebfc748b 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  618424:	e5943010 	ldr	r3, [r4, #16]
  618428:	e5942014 	ldr	r2, [r4, #20]
  61842c:	e2888001 	add	r8, r8, #1	; 0x1
  618430:	e1a01008 	mov	r1, r8
  618434:	e0632002 	rsb	r2, r3, r2
  618438:	e1580142 	cmp	r8, r2, asr #2
  61843c:	3afffff5 	bcc	618418 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x150>
  618440:	e284101c 	add	r1, r4, #28	; 0x1c
  618444:	e1a00005 	mov	r0, r5
  618448:	ebfc7481 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  61844c:	e1a00005 	mov	r0, r5
  618450:	ebfc73e4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618454:	e5948024 	ldr	r8, [r4, #36]
  618458:	e594c020 	ldr	ip, [r4, #32]
  61845c:	e3a01000 	mov	r1, #0	; 0x0
  618460:	e58d1020 	str	r1, [sp, #32]
  618464:	e06c3008 	rsb	r3, ip, r8
  618468:	e58d1018 	str	r1, [sp, #24]
  61846c:	e58d101c 	str	r1, [sp, #28]
  618470:	e1a03143 	asr	r3, r3, #2
  618474:	e0832103 	add	r2, r3, r3, lsl #2
  618478:	e0822202 	add	r2, r2, r2, lsl #4
  61847c:	e0822402 	add	r2, r2, r2, lsl #8
  618480:	e0822802 	add	r2, r2, r2, lsl #16
  618484:	e0833082 	add	r3, r3, r2, lsl #1
  618488:	e1500003 	cmp	r0, r3
  61848c:	2a0000e2 	bcs	61881c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x554>
  618490:	e0800080 	add	r0, r0, r0, lsl #1
  618494:	e08c9100 	add	r9, ip, r0, lsl #2
  618498:	e1590008 	cmp	r9, r8
  61849c:	0a000009 	beq	6184c8 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x200>
  6184a0:	e1a0a009 	mov	sl, r9
  6184a4:	e59a3000 	ldr	r3, [sl]
  6184a8:	e3a01000 	mov	r1, #0	; 0x0
  6184ac:	e28aa00c 	add	sl, sl, #12	; 0xc
  6184b0:	e1530001 	cmp	r3, r1
  6184b4:	e1a00003 	mov	r0, r3
  6184b8:	0a000000 	beq	6184c0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x1f8>
  6184bc:	ebf5cfaf 	bl	38c380 <_Z10CustomFreePvi>
  6184c0:	e15a0008 	cmp	sl, r8
  6184c4:	1afffff6 	bne	6184a4 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x1dc>
  6184c8:	e5849024 	str	r9, [r4, #36]
  6184cc:	e59d0018 	ldr	r0, [sp, #24]
  6184d0:	e3500000 	cmp	r0, #0	; 0x0
  6184d4:	0a000001 	beq	6184e0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x218>
  6184d8:	e3a01000 	mov	r1, #0	; 0x0
  6184dc:	ebf5cfa7 	bl	38c380 <_Z10CustomFreePvi>
  6184e0:	e5948020 	ldr	r8, [r4, #32]
  6184e4:	e5943024 	ldr	r3, [r4, #36]
  6184e8:	e0683003 	rsb	r3, r8, r3
  6184ec:	e1a03143 	asr	r3, r3, #2
  6184f0:	e0832103 	add	r2, r3, r3, lsl #2
  6184f4:	e0822202 	add	r2, r2, r2, lsl #4
  6184f8:	e0822402 	add	r2, r2, r2, lsl #8
  6184fc:	e0822802 	add	r2, r2, r2, lsl #16
  618500:	e0833082 	add	r3, r3, r2, lsl #1
  618504:	e3530000 	cmp	r3, #0	; 0x0
  618508:	0a00002c 	beq	6185c0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x2f8>
  61850c:	e3a0b000 	mov	fp, #0	; 0x0
  618510:	e1a0900b 	mov	r9, fp
  618514:	e1a00005 	mov	r0, r5
  618518:	e08bb08b 	add	fp, fp, fp, lsl #1
  61851c:	ebfc73b1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618520:	e1a0a10b 	lsl	sl, fp, #2
  618524:	e1a01000 	mov	r1, r0
  618528:	e088000a 	add	r0, r8, sl
  61852c:	eb005b9c 	bl	62f3a4 <_ZN10VehicleTabD0Ev+0xfd4>
  618530:	e5948020 	ldr	r8, [r4, #32]
  618534:	e088200a 	add	r2, r8, sl
  618538:	e798310b 	ldr	r3, [r8, fp, lsl #2]
  61853c:	e5922004 	ldr	r2, [r2, #4]
  618540:	e0632002 	rsb	r2, r3, r2
  618544:	e1b02122 	lsrs	r2, r2, #2
  618548:	0a000010 	beq	618590 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x2c8>
  61854c:	e3a02000 	mov	r2, #0	; 0x0
  618550:	e1a0b002 	mov	fp, r2
  618554:	e1a00005 	mov	r0, r5
  618558:	e88d000c 	stm	sp, {r2, r3}
  61855c:	ebfc73a1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618560:	e59d2000 	ldr	r2, [sp]
  618564:	e28bb001 	add	fp, fp, #1	; 0x1
  618568:	e59d3004 	ldr	r3, [sp, #4]
  61856c:	e7830102 	str	r0, [r3, r2, lsl #2]
  618570:	e1a0200b 	mov	r2, fp
  618574:	e5948020 	ldr	r8, [r4, #32]
  618578:	e088100a 	add	r1, r8, sl
  61857c:	e798300a 	ldr	r3, [r8, sl]
  618580:	e5911004 	ldr	r1, [r1, #4]
  618584:	e0631001 	rsb	r1, r3, r1
  618588:	e15b0141 	cmp	fp, r1, asr #2
  61858c:	3afffff0 	bcc	618554 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x28c>
  618590:	e5943024 	ldr	r3, [r4, #36]
  618594:	e2899001 	add	r9, r9, #1	; 0x1
  618598:	e1a0b009 	mov	fp, r9
  61859c:	e0683003 	rsb	r3, r8, r3
  6185a0:	e1a03143 	asr	r3, r3, #2
  6185a4:	e0832103 	add	r2, r3, r3, lsl #2
  6185a8:	e0822202 	add	r2, r2, r2, lsl #4
  6185ac:	e0822402 	add	r2, r2, r2, lsl #8
  6185b0:	e0822802 	add	r2, r2, r2, lsl #16
  6185b4:	e0833082 	add	r3, r3, r2, lsl #1
  6185b8:	e1530009 	cmp	r3, r9
  6185bc:	8affffd4 	bhi	618514 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x24c>
  6185c0:	e284102c 	add	r1, r4, #44	; 0x2c
  6185c4:	e1a00005 	mov	r0, r5
  6185c8:	ebfc7421 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6185cc:	e1a00005 	mov	r0, r5
  6185d0:	ebfc7384 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6185d4:	e5948034 	ldr	r8, [r4, #52]
  6185d8:	e594c030 	ldr	ip, [r4, #48]
  6185dc:	e3a01000 	mov	r1, #0	; 0x0
  6185e0:	e58d1014 	str	r1, [sp, #20]
  6185e4:	e06c3008 	rsb	r3, ip, r8
  6185e8:	e58d100c 	str	r1, [sp, #12]
  6185ec:	e58d1010 	str	r1, [sp, #16]
  6185f0:	e1a03143 	asr	r3, r3, #2
  6185f4:	e0832103 	add	r2, r3, r3, lsl #2
  6185f8:	e0822202 	add	r2, r2, r2, lsl #4
  6185fc:	e0822402 	add	r2, r2, r2, lsl #8
  618600:	e0822802 	add	r2, r2, r2, lsl #16
  618604:	e0833082 	add	r3, r3, r2, lsl #1
  618608:	e1500003 	cmp	r0, r3
  61860c:	2a00007c 	bcs	618804 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x53c>
  618610:	e0800080 	add	r0, r0, r0, lsl #1
  618614:	e08c9100 	add	r9, ip, r0, lsl #2
  618618:	e1590008 	cmp	r9, r8
  61861c:	0a000009 	beq	618648 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x380>
  618620:	e1a0a009 	mov	sl, r9
  618624:	e59a3000 	ldr	r3, [sl]
  618628:	e3a01000 	mov	r1, #0	; 0x0
  61862c:	e28aa00c 	add	sl, sl, #12	; 0xc
  618630:	e1530001 	cmp	r3, r1
  618634:	e1a00003 	mov	r0, r3
  618638:	0a000000 	beq	618640 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x378>
  61863c:	ebf5cf4f 	bl	38c380 <_Z10CustomFreePvi>
  618640:	e15a0008 	cmp	sl, r8
  618644:	1afffff6 	bne	618624 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x35c>
  618648:	e5849034 	str	r9, [r4, #52]
  61864c:	e59d000c 	ldr	r0, [sp, #12]
  618650:	e3500000 	cmp	r0, #0	; 0x0
  618654:	0a000001 	beq	618660 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x398>
  618658:	e3a01000 	mov	r1, #0	; 0x0
  61865c:	ebf5cf47 	bl	38c380 <_Z10CustomFreePvi>
  618660:	e5948030 	ldr	r8, [r4, #48]
  618664:	e5943034 	ldr	r3, [r4, #52]
  618668:	e0683003 	rsb	r3, r8, r3
  61866c:	e1a03143 	asr	r3, r3, #2
  618670:	e0832103 	add	r2, r3, r3, lsl #2
  618674:	e0822202 	add	r2, r2, r2, lsl #4
  618678:	e0822402 	add	r2, r2, r2, lsl #8
  61867c:	e0822802 	add	r2, r2, r2, lsl #16
  618680:	e0833082 	add	r3, r3, r2, lsl #1
  618684:	e3530000 	cmp	r3, #0	; 0x0
  618688:	0a00002c 	beq	618740 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x478>
  61868c:	e3a0b000 	mov	fp, #0	; 0x0
  618690:	e1a0900b 	mov	r9, fp
  618694:	e1a00005 	mov	r0, r5
  618698:	e08bb08b 	add	fp, fp, fp, lsl #1
  61869c:	ebfc7351 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6186a0:	e1a0a10b 	lsl	sl, fp, #2
  6186a4:	e1a01000 	mov	r1, r0
  6186a8:	e088000a 	add	r0, r8, sl
  6186ac:	eb005b3c 	bl	62f3a4 <_ZN10VehicleTabD0Ev+0xfd4>
  6186b0:	e5948030 	ldr	r8, [r4, #48]
  6186b4:	e088200a 	add	r2, r8, sl
  6186b8:	e798310b 	ldr	r3, [r8, fp, lsl #2]
  6186bc:	e5922004 	ldr	r2, [r2, #4]
  6186c0:	e0632002 	rsb	r2, r3, r2
  6186c4:	e1b02122 	lsrs	r2, r2, #2
  6186c8:	0a000010 	beq	618710 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x448>
  6186cc:	e3a02000 	mov	r2, #0	; 0x0
  6186d0:	e1a0b002 	mov	fp, r2
  6186d4:	e1a00005 	mov	r0, r5
  6186d8:	e88d000c 	stm	sp, {r2, r3}
  6186dc:	ebfc7341 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6186e0:	e59d2000 	ldr	r2, [sp]
  6186e4:	e28bb001 	add	fp, fp, #1	; 0x1
  6186e8:	e59d3004 	ldr	r3, [sp, #4]
  6186ec:	e7830102 	str	r0, [r3, r2, lsl #2]
  6186f0:	e1a0200b 	mov	r2, fp
  6186f4:	e5948030 	ldr	r8, [r4, #48]
  6186f8:	e088100a 	add	r1, r8, sl
  6186fc:	e798300a 	ldr	r3, [r8, sl]
  618700:	e5911004 	ldr	r1, [r1, #4]
  618704:	e0631001 	rsb	r1, r3, r1
  618708:	e15b0141 	cmp	fp, r1, asr #2
  61870c:	3afffff0 	bcc	6186d4 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x40c>
  618710:	e5943034 	ldr	r3, [r4, #52]
  618714:	e2899001 	add	r9, r9, #1	; 0x1
  618718:	e1a0b009 	mov	fp, r9
  61871c:	e0683003 	rsb	r3, r8, r3
  618720:	e1a03143 	asr	r3, r3, #2
  618724:	e0832103 	add	r2, r3, r3, lsl #2
  618728:	e0822202 	add	r2, r2, r2, lsl #4
  61872c:	e0822402 	add	r2, r2, r2, lsl #8
  618730:	e0822802 	add	r2, r2, r2, lsl #16
  618734:	e0833082 	add	r3, r3, r2, lsl #1
  618738:	e1590003 	cmp	r9, r3
  61873c:	3affffd4 	bcc	618694 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x3cc>
  618740:	e1a00005 	mov	r0, r5
  618744:	ebfc7327 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618748:	e5948040 	ldr	r8, [r4, #64]
  61874c:	e594903c 	ldr	r9, [r4, #60]
  618750:	e58d7024 	str	r7, [sp, #36]
  618754:	e0692008 	rsb	r2, r9, r8
  618758:	e1a02142 	asr	r2, r2, #2
  61875c:	e1500002 	cmp	r0, r2
  618760:	2a000021 	bcs	6187ec <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x524>
  618764:	e0899100 	add	r9, r9, r0, lsl #2
  618768:	e1590008 	cmp	r9, r8
  61876c:	0a000006 	beq	61878c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4c4>
  618770:	e1a07009 	mov	r7, r9
  618774:	e497a004 	ldr	sl, [r7], #4
  618778:	e24aa00c 	sub	sl, sl, #12	; 0xc
  61877c:	e15a0006 	cmp	sl, r6
  618780:	1a000037 	bne	618864 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x59c>
  618784:	e1580007 	cmp	r8, r7
  618788:	1afffff9 	bne	618774 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4ac>
  61878c:	e5849040 	str	r9, [r4, #64]
  618790:	e59d7024 	ldr	r7, [sp, #36]
  618794:	e247700c 	sub	r7, r7, #12	; 0xc
  618798:	e1570006 	cmp	r7, r6
  61879c:	1a00004b 	bne	6188d0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x608>
  6187a0:	e594303c 	ldr	r3, [r4, #60]
  6187a4:	e5942040 	ldr	r2, [r4, #64]
  6187a8:	e0632002 	rsb	r2, r3, r2
  6187ac:	e1b02122 	lsrs	r2, r2, #2
  6187b0:	0a00000b 	beq	6187e4 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x51c>
  6187b4:	e3a01000 	mov	r1, #0	; 0x0
  6187b8:	e1a06001 	mov	r6, r1
  6187bc:	e0831101 	add	r1, r3, r1, lsl #2
  6187c0:	e1a00005 	mov	r0, r5
  6187c4:	ebfc73a2 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6187c8:	e594303c 	ldr	r3, [r4, #60]
  6187cc:	e5942040 	ldr	r2, [r4, #64]
  6187d0:	e2866001 	add	r6, r6, #1	; 0x1
  6187d4:	e1a01006 	mov	r1, r6
  6187d8:	e0632002 	rsb	r2, r3, r2
  6187dc:	e1560142 	cmp	r6, r2, asr #2
  6187e0:	3afffff5 	bcc	6187bc <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4f4>
  6187e4:	e28dd034 	add	sp, sp, #52	; 0x34
  6187e8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6187ec:	e0622000 	rsb	r2, r2, r0
  6187f0:	e1a01008 	mov	r1, r8
  6187f4:	e284003c 	add	r0, r4, #60	; 0x3c
  6187f8:	e28d3024 	add	r3, sp, #36	; 0x24
  6187fc:	ebf9e759 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  618800:	eaffffe2 	b	618790 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4c8>
  618804:	e0632000 	rsb	r2, r3, r0
  618808:	e1a01008 	mov	r1, r8
  61880c:	e2840030 	add	r0, r4, #48	; 0x30
  618810:	e28d300c 	add	r3, sp, #12	; 0xc
  618814:	ebf9e966 	bl	492db4 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS2_S4_EEjRKS2_>
  618818:	eaffff8b 	b	61864c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x384>
  61881c:	e0632000 	rsb	r2, r3, r0
  618820:	e1a01008 	mov	r1, r8
  618824:	e2840020 	add	r0, r4, #32	; 0x20
  618828:	e28d3018 	add	r3, sp, #24	; 0x18
  61882c:	ebf9e960 	bl	492db4 <_ZNSt6vectorIS_Ii13GameAllocatorIiEES0_IS2_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS2_S4_EEjRKS2_>
  618830:	eaffff25 	b	6184cc <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x204>
  618834:	e0622000 	rsb	r2, r2, r0
  618838:	e1a01008 	mov	r1, r8
  61883c:	e2840010 	add	r0, r4, #16	; 0x10
  618840:	e28d3028 	add	r3, sp, #40	; 0x28
  618844:	ebf9e747 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  618848:	eafffee7 	b	6183ec <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x124>
  61884c:	e0622000 	rsb	r2, r2, r0
  618850:	e1a01008 	mov	r1, r8
  618854:	e1a00004 	mov	r0, r4
  618858:	e28d302c 	add	r3, sp, #44	; 0x2c
  61885c:	ebf9e741 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  618860:	eafffeb5 	b	61833c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x74>
  618864:	e3e01000 	mvn	r1, #0	; 0x0
  618868:	e28a0008 	add	r0, sl, #8	; 0x8
  61886c:	eb19ad9b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618870:	e3500000 	cmp	r0, #0	; 0x0
  618874:	caffffc2 	bgt	618784 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4bc>
  618878:	e1a0000a 	mov	r0, sl
  61887c:	e3a01000 	mov	r1, #0	; 0x0
  618880:	ebf5cebe 	bl	38c380 <_Z10CustomFreePvi>
  618884:	eaffffbe 	b	618784 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4bc>
  618888:	e3e01000 	mvn	r1, #0	; 0x0
  61888c:	e2890008 	add	r0, r9, #8	; 0x8
  618890:	eb19ad92 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618894:	e3500000 	cmp	r0, #0	; 0x0
  618898:	cafffed0 	bgt	6183e0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x118>
  61889c:	e1a00009 	mov	r0, r9
  6188a0:	e3a01000 	mov	r1, #0	; 0x0
  6188a4:	ebf5ceb5 	bl	38c380 <_Z10CustomFreePvi>
  6188a8:	eafffecc 	b	6183e0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x118>
  6188ac:	e3e01000 	mvn	r1, #0	; 0x0
  6188b0:	e28b0008 	add	r0, fp, #8	; 0x8
  6188b4:	eb19ad89 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6188b8:	e3500000 	cmp	r0, #0	; 0x0
  6188bc:	cafffe9b 	bgt	618330 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x68>
  6188c0:	e1a0000b 	mov	r0, fp
  6188c4:	e3a01000 	mov	r1, #0	; 0x0
  6188c8:	ebf5ceac 	bl	38c380 <_Z10CustomFreePvi>
  6188cc:	eafffe97 	b	618330 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x68>
  6188d0:	e2870008 	add	r0, r7, #8	; 0x8
  6188d4:	e3e01000 	mvn	r1, #0	; 0x0
  6188d8:	eb19ad80 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6188dc:	e3500000 	cmp	r0, #0	; 0x0
  6188e0:	caffffae 	bgt	6187a0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4d8>
  6188e4:	e1a00007 	mov	r0, r7
  6188e8:	e3a01000 	mov	r1, #0	; 0x0
  6188ec:	ebf5cea3 	bl	38c380 <_Z10CustomFreePvi>
  6188f0:	eaffffaa 	b	6187a0 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x4d8>
  6188f4:	e2880008 	add	r0, r8, #8	; 0x8
  6188f8:	e3e01000 	mvn	r1, #0	; 0x0
  6188fc:	eb19ad77 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618900:	e3500000 	cmp	r0, #0	; 0x0
  618904:	cafffebc 	bgt	6183fc <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x134>
  618908:	e1a00008 	mov	r0, r8
  61890c:	e3a01000 	mov	r1, #0	; 0x0
  618910:	ebf5ce9a 	bl	38c380 <_Z10CustomFreePvi>
  618914:	eafffeb8 	b	6183fc <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x134>
  618918:	e2880008 	add	r0, r8, #8	; 0x8
  61891c:	e3e01000 	mvn	r1, #0	; 0x0
  618920:	eb19ad6e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618924:	e3500000 	cmp	r0, #0	; 0x0
  618928:	cafffe87 	bgt	61834c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x84>
  61892c:	e1a00008 	mov	r0, r8
  618930:	e3a01000 	mov	r1, #0	; 0x0
  618934:	ebf5ce91 	bl	38c380 <_Z10CustomFreePvi>
  618938:	eafffe83 	b	61834c <_ZN7Structs13DoorsAndSeats4ReadER10DataStream+0x84>
  61893c:	0086d1b0 	.word	0x0086d1b0
  618940:	000041b8 	.word	0x000041b8
