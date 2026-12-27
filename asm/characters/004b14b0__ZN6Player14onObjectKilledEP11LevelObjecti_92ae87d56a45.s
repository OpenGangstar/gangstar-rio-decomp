/* _ZN6Player14onObjectKilledEP11LevelObjecti
 * Player::onObjectKilled(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5739
 * Address: 0x004b14b0  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5739
 * Status: analysis listing
 */

004b14b0 <_ZN6Player14onObjectKilledEP11LevelObjecti>:
  4b14b0:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  4b14b4:	e59f51b0 	ldr	r5, [pc, #432]	; 4b166c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1bc>
  4b14b8:	e59f31b0 	ldr	r3, [pc, #432]	; 4b1670 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1c0>
  4b14bc:	e1a06000 	mov	r6, r0
  4b14c0:	e08f5005 	add	r5, pc, r5
  4b14c4:	e1a04001 	mov	r4, r1
  4b14c8:	e1a08002 	mov	r8, r2
  4b14cc:	e7957003 	ldr	r7, [r5, r3]
  4b14d0:	e597a000 	ldr	sl, [r7]
  4b14d4:	e35a0000 	cmp	sl, #0	; 0x0
  4b14d8:	0a000051 	beq	4b1624 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x174>
  4b14dc:	e1a0000a 	mov	r0, sl
  4b14e0:	e1a01004 	mov	r1, r4
  4b14e4:	ebfe81bc 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b14e8:	e3500000 	cmp	r0, #0	; 0x0
  4b14ec:	0a00000a 	beq	4b151c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x6c>
  4b14f0:	e594104c 	ldr	r1, [r4, #76]
  4b14f4:	e3a0a002 	mov	sl, #2	; 0x2
  4b14f8:	e3a0b000 	mov	fp, #0	; 0x0
  4b14fc:	e1c121d8 	ldrd	r2, [r1, #24]
  4b1500:	e002200a 	and	r2, r2, sl
  4b1504:	e003300b 	and	r3, r3, fp
  4b1508:	e1920003 	orrs	r0, r2, r3
  4b150c:	1a000008 	bne	4b1534 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x84>
  4b1510:	e5d13020 	ldrb	r3, [r1, #32]
  4b1514:	e3530000 	cmp	r3, #0	; 0x0
  4b1518:	1a000017 	bne	4b157c <_ZN6Player14onObjectKilledEP11LevelObjecti+0xcc>
  4b151c:	e1a00006 	mov	r0, r6
  4b1520:	eb001869 	bl	4b76cc <_ZN6Player13getReputationEv>
  4b1524:	e0801008 	add	r1, r0, r8
  4b1528:	e1a00006 	mov	r0, r6
  4b152c:	e8bd4df0 	pop	{r4, r5, r6, r7, r8, sl, fp, lr}
  4b1530:	ea00186a 	b	4b76e0 <_ZN6Player13setReputationEi>
  4b1534:	e59f3138 	ldr	r3, [pc, #312]	; 4b1674 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1c4>
  4b1538:	e5942050 	ldr	r2, [r4, #80]
  4b153c:	e7953003 	ldr	r3, [r5, r3]
  4b1540:	e1a01302 	lsl	r1, r2, #6
  4b1544:	e5933010 	ldr	r3, [r3, #16]
  4b1548:	e0412182 	sub	r2, r1, r2, lsl #3
  4b154c:	e0833002 	add	r3, r3, r2
  4b1550:	e5932028 	ldr	r2, [r3, #40]
  4b1554:	e5933024 	ldr	r3, [r3, #36]
  4b1558:	e1530002 	cmp	r3, r2
  4b155c:	0a00003a 	beq	4b164c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x19c>
  4b1560:	e5933000 	ldr	r3, [r3]
  4b1564:	e3530000 	cmp	r3, #0	; 0x0
  4b1568:	ba000037 	blt	4b164c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x19c>
  4b156c:	ebfb7e7c 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1570:	e3a0100c 	mov	r1, #12	; 0xc
  4b1574:	ebfe807d 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1578:	eaffffe7 	b	4b151c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x6c>
  4b157c:	e59f30f0 	ldr	r3, [pc, #240]	; 4b1674 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1c4>
  4b1580:	e5942050 	ldr	r2, [r4, #80]
  4b1584:	e7953003 	ldr	r3, [r5, r3]
  4b1588:	e1a01302 	lsl	r1, r2, #6
  4b158c:	e5933010 	ldr	r3, [r3, #16]
  4b1590:	e0412182 	sub	r2, r1, r2, lsl #3
  4b1594:	e0833002 	add	r3, r3, r2
  4b1598:	e5932028 	ldr	r2, [r3, #40]
  4b159c:	e5933024 	ldr	r3, [r3, #36]
  4b15a0:	e1530002 	cmp	r3, r2
  4b15a4:	0a00002c 	beq	4b165c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1ac>
  4b15a8:	e5933000 	ldr	r3, [r3]
  4b15ac:	e3530000 	cmp	r3, #0	; 0x0
  4b15b0:	ba000029 	blt	4b165c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1ac>
  4b15b4:	ebfb7e6a 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b15b8:	e3a01003 	mov	r1, #3	; 0x3
  4b15bc:	ebfe806b 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b15c0:	e59437d0 	ldr	r3, [r4, #2000]
  4b15c4:	e3530000 	cmp	r3, #0	; 0x0
  4b15c8:	daffffd3 	ble	4b151c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x6c>
  4b15cc:	e3a05000 	mov	r5, #0	; 0x0
  4b15d0:	e1a01005 	mov	r1, r5
  4b15d4:	e1a00004 	mov	r0, r4
  4b15d8:	eb05ba02 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b15dc:	e1a01005 	mov	r1, r5
  4b15e0:	e3500000 	cmp	r0, #0	; 0x0
  4b15e4:	e1a00004 	mov	r0, r4
  4b15e8:	0a000008 	beq	4b1610 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x160>
  4b15ec:	eb05b9fd 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b15f0:	e1a01005 	mov	r1, r5
  4b15f4:	e1a07000 	mov	r7, r0
  4b15f8:	e1a00004 	mov	r0, r4
  4b15fc:	eb05b9f9 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b1600:	e1a01007 	mov	r1, r7
  4b1604:	e5902678 	ldr	r2, [r0, #1656]
  4b1608:	e1a00006 	mov	r0, r6
  4b160c:	ebffffa7 	bl	4b14b0 <_ZN6Player14onObjectKilledEP11LevelObjecti>
  4b1610:	e59437d0 	ldr	r3, [r4, #2000]
  4b1614:	e2855001 	add	r5, r5, #1	; 0x1
  4b1618:	e1550003 	cmp	r5, r3
  4b161c:	baffffeb 	blt	4b15d0 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x120>
  4b1620:	eaffffbd 	b	4b151c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x6c>
  4b1624:	e59f104c 	ldr	r1, [pc, #76]	; 4b1678 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x1c8>
  4b1628:	e3a02085 	mov	r2, #133	; 0x85
  4b162c:	e3a03001 	mov	r3, #1	; 0x1
  4b1630:	e3a00080 	mov	r0, #128	; 0x80
  4b1634:	e08f1001 	add	r1, pc, r1
  4b1638:	ebfb6b1b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b163c:	e1a0a000 	mov	sl, r0
  4b1640:	ebfe7e12 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b1644:	e587a000 	str	sl, [r7]
  4b1648:	eaffffa3 	b	4b14dc <_ZN6Player14onObjectKilledEP11LevelObjecti+0x2c>
  4b164c:	ebfb7e44 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1650:	e3a0100b 	mov	r1, #11	; 0xb
  4b1654:	ebfe8045 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1658:	eaffffaf 	b	4b151c <_ZN6Player14onObjectKilledEP11LevelObjecti+0x6c>
  4b165c:	ebfb7e40 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1660:	e3a01002 	mov	r1, #2	; 0x2
  4b1664:	ebfe8041 	bl	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1668:	eaffffd4 	b	4b15c0 <_ZN6Player14onObjectKilledEP11LevelObjecti+0x110>
  4b166c:	009d3fe4 	.word	0x009d3fe4
  4b1670:	00002c54 	.word	0x00002c54
  4b1674:	00003600 	.word	0x00003600
  4b1678:	00878930 	.word	0x00878930
