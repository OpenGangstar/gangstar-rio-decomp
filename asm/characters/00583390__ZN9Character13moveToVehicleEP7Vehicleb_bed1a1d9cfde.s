/* _ZN9Character13moveToVehicleEP7Vehicleb
 * Character::moveToVehicle(Vehicle*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20379
 * Address: 0x00583390  Size: 0x424
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20379
 * Status: analysis listing
 */

00583390 <_ZN9Character13moveToVehicleEP7Vehicleb>:
  583390:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  583394:	e1a05001 	mov	r5, r1
  583398:	e1a06002 	mov	r6, r2
  58339c:	e1a04000 	mov	r4, r0
  5833a0:	ebff9e57 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5833a4:	e3500000 	cmp	r0, #0	; 0x0
  5833a8:	0a000064 	beq	583540 <_ZN9Character13moveToVehicleEP7Vehicleb+0x1b0>
  5833ac:	e5943000 	ldr	r3, [r4]
  5833b0:	e1a00004 	mov	r0, r4
  5833b4:	e3a01001 	mov	r1, #1	; 0x1
  5833b8:	e1a0e00f 	mov	lr, pc
  5833bc:	e593f1ec 	ldr	pc, [r3, #492]
  5833c0:	e5943884 	ldr	r3, [r4, #2180]
  5833c4:	e3530000 	cmp	r3, #0	; 0x0
  5833c8:	0a000007 	beq	5833ec <_ZN9Character13moveToVehicleEP7Vehicleb+0x5c>
  5833cc:	e30028b8 	movw	r2, #2232	; 0x8b8
  5833d0:	e3a08c01 	mov	r8, #256	; 0x100
  5833d4:	e3a09000 	mov	r9, #0	; 0x0
  5833d8:	e184a0d2 	ldrd	sl, [r4, r2]
  5833dc:	e00a0008 	and	r0, sl, r8
  5833e0:	e00b1009 	and	r1, fp, r9
  5833e4:	e3500c01 	cmp	r0, #256	; 0x100
  5833e8:	0a0000b2 	beq	5836b8 <_ZN9Character13moveToVehicleEP7Vehicleb+0x328>
  5833ec:	e5943000 	ldr	r3, [r4]
  5833f0:	e1a00004 	mov	r0, r4
  5833f4:	e1a0e00f 	mov	lr, pc
  5833f8:	e593f0c4 	ldr	pc, [r3, #196]
  5833fc:	e1a00004 	mov	r0, r4
  583400:	e3a01000 	mov	r1, #0	; 0x0
  583404:	ebffb1a2 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  583408:	e59f339c 	ldr	r3, [pc, #924]	; 5837ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x41c>
  58340c:	e79f7003 	ldr	r7, [pc, r3]
  583410:	e5970000 	ldr	r0, [r7]
  583414:	e3500000 	cmp	r0, #0	; 0x0
  583418:	0a0000cd 	beq	583754 <_ZN9Character13moveToVehicleEP7Vehicleb+0x3c4>
  58341c:	e1a01004 	mov	r1, r4
  583420:	e1a02005 	mov	r2, r5
  583424:	eb018982 	bl	5e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  583428:	e3560000 	cmp	r6, #0	; 0x0
  58342c:	1a000095 	bne	583688 <_ZN9Character13moveToVehicleEP7Vehicleb+0x2f8>
  583430:	e30038b8 	movw	r3, #2232	; 0x8b8
  583434:	e3a02301 	mov	r2, #67108864	; 0x4000000
  583438:	e18400d3 	ldrd	r0, [r4, r3]
  58343c:	e3a03000 	mov	r3, #0	; 0x0
  583440:	e0008002 	and	r8, r0, r2
  583444:	e0019003 	and	r9, r1, r3
  583448:	e3580301 	cmp	r8, #67108864	; 0x4000000
  58344c:	0a000073 	beq	583620 <_ZN9Character13moveToVehicleEP7Vehicleb+0x290>
  583450:	e3560000 	cmp	r6, #0	; 0x0
  583454:	13a03000 	movne	r3, #0	; 0x0
  583458:	15843708 	strne	r3, [r4, #1800]
  58345c:	0a000030 	beq	583524 <_ZN9Character13moveToVehicleEP7Vehicleb+0x194>
  583460:	e3a03001 	mov	r3, #1	; 0x1
  583464:	e1a00004 	mov	r0, r4
  583468:	e5c4361f 	strb	r3, [r4, #1567]
  58346c:	e1a01005 	mov	r1, r5
  583470:	e5943000 	ldr	r3, [r4]
  583474:	e1a0e00f 	mov	lr, pc
  583478:	e593f13c 	ldr	pc, [r3, #316]
  58347c:	e1a00004 	mov	r0, r4
  583480:	e1a01005 	mov	r1, r5
  583484:	ebffeb3a 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  583488:	e1a00004 	mov	r0, r4
  58348c:	ebfff9cd 	bl	581bc8 <_ZN9Character9setInSeatEv>
  583490:	e5943028 	ldr	r3, [r4, #40]
  583494:	e3530000 	cmp	r3, #0	; 0x0
  583498:	0a000003 	beq	5834ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x11c>
  58349c:	e59330f8 	ldr	r3, [r3, #248]
  5834a0:	e2033018 	and	r3, r3, #24	; 0x18
  5834a4:	e3530018 	cmp	r3, #24	; 0x18
  5834a8:	0a00008d 	beq	5836e4 <_ZN9Character13moveToVehicleEP7Vehicleb+0x354>
  5834ac:	e5943708 	ldr	r3, [r4, #1800]
  5834b0:	e5941884 	ldr	r1, [r4, #2180]
  5834b4:	e3530000 	cmp	r3, #0	; 0x0
  5834b8:	ba000005 	blt	5834d4 <_ZN9Character13moveToVehicleEP7Vehicleb+0x144>
  5834bc:	e59127d0 	ldr	r2, [r1, #2000]
  5834c0:	e1530002 	cmp	r3, r2
  5834c4:	b0833103 	addlt	r3, r3, r3, lsl #2
  5834c8:	b59127dc 	ldrlt	r2, [r1, #2012]
  5834cc:	b7824103 	strlt	r4, [r2, r3, lsl #2]
  5834d0:	b5941884 	ldrlt	r1, [r4, #2180]
  5834d4:	e300c8b8 	movw	ip, #2232	; 0x8b8
  5834d8:	e3a02000 	mov	r2, #0	; 0x0
  5834dc:	e3a08c01 	mov	r8, #256	; 0x100
  5834e0:	e3a09000 	mov	r9, #0	; 0x0
  5834e4:	e184a0dc 	ldrd	sl, [r4, ip]
  5834e8:	e1a03002 	mov	r3, r2
  5834ec:	e594002c 	ldr	r0, [r4, #44]
  5834f0:	e18a6008 	orr	r6, sl, r8
  5834f4:	e18b7009 	orr	r7, fp, r9
  5834f8:	e18460fc 	strd	r6, [r4, ip]
  5834fc:	e591102c 	ldr	r1, [r1, #44]
  583500:	ebf976a7 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  583504:	e1a00005 	mov	r0, r5
  583508:	eb029384 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  58350c:	e1a00004 	mov	r0, r4
  583510:	e5943000 	ldr	r3, [r4]
  583514:	e3a01001 	mov	r1, #1	; 0x1
  583518:	e1a0e00f 	mov	lr, pc
  58351c:	e593f1f0 	ldr	pc, [r3, #496]
  583520:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  583524:	e5941708 	ldr	r1, [r4, #1800]
  583528:	e3710001 	cmn	r1, #1	; 0x1
  58352c:	1affffcb 	bne	583460 <_ZN9Character13moveToVehicleEP7Vehicleb+0xd0>
  583530:	e1a00005 	mov	r0, r5
  583534:	eb0271f1 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  583538:	e5840708 	str	r0, [r4, #1800]
  58353c:	eaffffc7 	b	583460 <_ZN9Character13moveToVehicleEP7Vehicleb+0xd0>
  583540:	e1a00004 	mov	r0, r4
  583544:	ebf92134 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  583548:	e3500000 	cmp	r0, #0	; 0x0
  58354c:	0affff96 	beq	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  583550:	e3550000 	cmp	r5, #0	; 0x0
  583554:	0affff94 	beq	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  583558:	e5941708 	ldr	r1, [r4, #1800]
  58355c:	e3710001 	cmn	r1, #1	; 0x1
  583560:	0a000009 	beq	58358c <_ZN9Character13moveToVehicleEP7Vehicleb+0x1fc>
  583564:	e1a00005 	mov	r0, r5
  583568:	eb02721e 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  58356c:	e3500000 	cmp	r0, #0	; 0x0
  583570:	0a000005 	beq	58358c <_ZN9Character13moveToVehicleEP7Vehicleb+0x1fc>
  583574:	e5941708 	ldr	r1, [r4, #1800]
  583578:	e1a00005 	mov	r0, r5
  58357c:	eb027219 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  583580:	ebff9ddf 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  583584:	e3500000 	cmp	r0, #0	; 0x0
  583588:	0a000059 	beq	5836f4 <_ZN9Character13moveToVehicleEP7Vehicleb+0x364>
  58358c:	e59537d0 	ldr	r3, [r5, #2000]
  583590:	e3530000 	cmp	r3, #0	; 0x0
  583594:	c3a08000 	movgt	r8, #0	; 0x0
  583598:	ca000004 	bgt	5835b0 <_ZN9Character13moveToVehicleEP7Vehicleb+0x220>
  58359c:	eaffff82 	b	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  5835a0:	e59537d0 	ldr	r3, [r5, #2000]
  5835a4:	e2888001 	add	r8, r8, #1	; 0x1
  5835a8:	e1580003 	cmp	r8, r3
  5835ac:	aaffff7e 	bge	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  5835b0:	e1a01008 	mov	r1, r8
  5835b4:	e1a00005 	mov	r0, r5
  5835b8:	eb02720a 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  5835bc:	e1a01008 	mov	r1, r8
  5835c0:	e3500000 	cmp	r0, #0	; 0x0
  5835c4:	e1a00005 	mov	r0, r5
  5835c8:	0affff77 	beq	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  5835cc:	eb027205 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  5835d0:	ebff9dcb 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5835d4:	e3500000 	cmp	r0, #0	; 0x0
  5835d8:	1afffff0 	bne	5835a0 <_ZN9Character13moveToVehicleEP7Vehicleb+0x210>
  5835dc:	e1a01008 	mov	r1, r8
  5835e0:	e1a00005 	mov	r0, r5
  5835e4:	eb0271ff 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  5835e8:	ebf9210b 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  5835ec:	e2507000 	subs	r7, r0, #0	; 0x0
  5835f0:	1affffea 	bne	5835a0 <_ZN9Character13moveToVehicleEP7Vehicleb+0x210>
  5835f4:	e1a00005 	mov	r0, r5
  5835f8:	e1a01008 	mov	r1, r8
  5835fc:	eb0271bf 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  583600:	e3700001 	cmn	r0, #1	; 0x1
  583604:	0a00005f 	beq	583788 <_ZN9Character13moveToVehicleEP7Vehicleb+0x3f8>
  583608:	e1a02000 	mov	r2, r0
  58360c:	e1a01008 	mov	r1, r8
  583610:	e1a03007 	mov	r3, r7
  583614:	e1a00005 	mov	r0, r5
  583618:	eb02846a 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  58361c:	eaffff62 	b	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  583620:	e3590000 	cmp	r9, #0	; 0x0
  583624:	1affff89 	bne	583450 <_ZN9Character13moveToVehicleEP7Vehicleb+0xc0>
  583628:	e595c7d0 	ldr	ip, [r5, #2000]
  58362c:	e35c0000 	cmp	ip, #0	; 0x0
  583630:	da00005b 	ble	5837a4 <_ZN9Character13moveToVehicleEP7Vehicleb+0x414>
  583634:	e59507dc 	ldr	r0, [r5, #2012]
  583638:	e1a02009 	mov	r2, r9
  58363c:	e1a03009 	mov	r3, r9
  583640:	ea000002 	b	583650 <_ZN9Character13moveToVehicleEP7Vehicleb+0x2c0>
  583644:	e2822001 	add	r2, r2, #1	; 0x1
  583648:	e152000c 	cmp	r2, ip
  58364c:	0a000054 	beq	5837a4 <_ZN9Character13moveToVehicleEP7Vehicleb+0x414>
  583650:	e0801003 	add	r1, r0, r3
  583654:	e2833014 	add	r3, r3, #20	; 0x14
  583658:	e5d11010 	ldrb	r1, [r1, #16]
  58365c:	e3510000 	cmp	r1, #0	; 0x0
  583660:	0afffff7 	beq	583644 <_ZN9Character13moveToVehicleEP7Vehicleb+0x2b4>
  583664:	e30038b8 	movw	r3, #2232	; 0x8b8
  583668:	e5842708 	str	r2, [r4, #1800]
  58366c:	e3e06301 	mvn	r6, #67108864	; 0x4000000
  583670:	e3e07000 	mvn	r7, #0	; 0x0
  583674:	e18480d3 	ldrd	r8, [r4, r3]
  583678:	e0080006 	and	r0, r8, r6
  58367c:	e0091007 	and	r1, r9, r7
  583680:	e18400f3 	strd	r0, [r4, r3]
  583684:	eaffff75 	b	583460 <_ZN9Character13moveToVehicleEP7Vehicleb+0xd0>
  583688:	e1a00004 	mov	r0, r4
  58368c:	ebff9d9c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  583690:	e3500000 	cmp	r0, #0	; 0x0
  583694:	1affff65 	bne	583430 <_ZN9Character13moveToVehicleEP7Vehicleb+0xa0>
  583698:	e59537d0 	ldr	r3, [r5, #2000]
  58369c:	e3530000 	cmp	r3, #0	; 0x0
  5836a0:	daffff62 	ble	583430 <_ZN9Character13moveToVehicleEP7Vehicleb+0xa0>
  5836a4:	e59507dc 	ldr	r0, [r5, #2012]
  5836a8:	e5903000 	ldr	r3, [r0]
  5836ac:	e3530000 	cmp	r3, #0	; 0x0
  5836b0:	13a06000 	movne	r6, #0	; 0x0
  5836b4:	eaffff5d 	b	583430 <_ZN9Character13moveToVehicleEP7Vehicleb+0xa0>
  5836b8:	e3510000 	cmp	r1, #0	; 0x0
  5836bc:	1affff4a 	bne	5833ec <_ZN9Character13moveToVehicleEP7Vehicleb+0x5c>
  5836c0:	e5942708 	ldr	r2, [r4, #1800]
  5836c4:	e3520000 	cmp	r2, #0	; 0x0
  5836c8:	baffff56 	blt	583428 <_ZN9Character13moveToVehicleEP7Vehicleb+0x98>
  5836cc:	e593c7d0 	ldr	ip, [r3, #2000]
  5836d0:	e152000c 	cmp	r2, ip
  5836d4:	b0822102 	addlt	r2, r2, r2, lsl #2
  5836d8:	b59337dc 	ldrlt	r3, [r3, #2012]
  5836dc:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  5836e0:	eaffff50 	b	583428 <_ZN9Character13moveToVehicleEP7Vehicleb+0x98>
  5836e4:	e5940884 	ldr	r0, [r4, #2180]
  5836e8:	e1d413db 	ldrsb	r1, [r4, #59]
  5836ec:	ebf91fc3 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  5836f0:	eaffff6d 	b	5834ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x11c>
  5836f4:	e5941708 	ldr	r1, [r4, #1800]
  5836f8:	e1a00005 	mov	r0, r5
  5836fc:	eb0271b9 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  583700:	ebf920c5 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  583704:	e2507000 	subs	r7, r0, #0	; 0x0
  583708:	1affff9f 	bne	58358c <_ZN9Character13moveToVehicleEP7Vehicleb+0x1fc>
  58370c:	e1a00005 	mov	r0, r5
  583710:	e5941708 	ldr	r1, [r4, #1800]
  583714:	eb027179 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  583718:	e3700001 	cmn	r0, #1	; 0x1
  58371c:	e1a02000 	mov	r2, r0
  583720:	0a000004 	beq	583738 <_ZN9Character13moveToVehicleEP7Vehicleb+0x3a8>
  583724:	e1a03007 	mov	r3, r7
  583728:	e1a00005 	mov	r0, r5
  58372c:	e5941708 	ldr	r1, [r4, #1800]
  583730:	eb028424 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  583734:	eaffff1c 	b	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  583738:	e1a00005 	mov	r0, r5
  58373c:	e5941708 	ldr	r1, [r4, #1800]
  583740:	eb0271a8 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  583744:	e5903000 	ldr	r3, [r0]
  583748:	e1a0e00f 	mov	lr, pc
  58374c:	e593f1e0 	ldr	pc, [r3, #480]
  583750:	eaffff15 	b	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  583754:	e59f1054 	ldr	r1, [pc, #84]	; 5837b0 <_ZN9Character13moveToVehicleEP7Vehicleb+0x420>
  583758:	e3a020c0 	mov	r2, #192	; 0xc0
  58375c:	e3a03001 	mov	r3, #1	; 0x1
  583760:	e3a0004c 	mov	r0, #76	; 0x4c
  583764:	e08f1001 	add	r1, pc, r1
  583768:	ebf822cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  58376c:	e1a08000 	mov	r8, r0
  583770:	eb018850 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  583774:	e1a00008 	mov	r0, r8
  583778:	e5878000 	str	r8, [r7]
  58377c:	eb01889e 	bl	5e59fc <_ZN16AnimationManager4initEv>
  583780:	e5970000 	ldr	r0, [r7]
  583784:	eaffff24 	b	58341c <_ZN9Character13moveToVehicleEP7Vehicleb+0x8c>
  583788:	e1a01008 	mov	r1, r8
  58378c:	e1a00005 	mov	r0, r5
  583790:	eb027194 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  583794:	e5903000 	ldr	r3, [r0]
  583798:	e1a0e00f 	mov	lr, pc
  58379c:	e593f1e0 	ldr	pc, [r3, #480]
  5837a0:	eaffff01 	b	5833ac <_ZN9Character13moveToVehicleEP7Vehicleb+0x1c>
  5837a4:	e3e02000 	mvn	r2, #0	; 0x0
  5837a8:	eaffffad 	b	583664 <_ZN9Character13moveToVehicleEP7Vehicleb+0x2d4>
  5837ac:	009066d0 	.word	0x009066d0
  5837b0:	007b3294 	.word	0x007b3294
