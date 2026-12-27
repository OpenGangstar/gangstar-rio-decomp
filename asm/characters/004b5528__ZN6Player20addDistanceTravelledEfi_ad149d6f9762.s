/* _ZN6Player20addDistanceTravelledEfi
 * Player::addDistanceTravelled(float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18363
 * Address: 0x004b5528  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18363
 * Status: analysis listing
 */

004b5528 <_ZN6Player20addDistanceTravelledEfi>:
  4b5528:	e59f3124 	ldr	r3, [pc, #292]	; 4b5654 <_ZN6Player20addDistanceTravelledEfi+0x12c>
  4b552c:	ee071a90 	fmsr	s15, r1
  4b5530:	e08f3003 	add	r3, pc, r3
  4b5534:	e3520003 	cmp	r2, #3	; 0x3
  4b5538:	908ff102 	addls	pc, pc, r2, lsl #2
  4b553c:	ea000003 	b	4b5550 <_ZN6Player20addDistanceTravelledEfi+0x28>
  4b5540:	ea000033 	b	4b5614 <_ZN6Player20addDistanceTravelledEfi+0xec>
  4b5544:	ea000022 	b	4b55d4 <_ZN6Player20addDistanceTravelledEfi+0xac>
  4b5548:	ea000011 	b	4b5594 <_ZN6Player20addDistanceTravelledEfi+0x6c>
  4b554c:	ea000000 	b	4b5554 <_ZN6Player20addDistanceTravelledEfi+0x2c>
  4b5550:	e12fff1e 	bx	lr
  4b5554:	e5902c58 	ldr	r2, [r0, #3160]
  4b5558:	ee072a10 	fmsr	s14, r2
  4b555c:	eeb87ac7 	fsitos	s14, s14
  4b5560:	e308269f 	movw	r2, #34463	; 0x869f
  4b5564:	e3402001 	movt	r2, #1	; 0x1
  4b5568:	ee777a27 	fadds	s15, s14, s15
  4b556c:	eefd7ae7 	ftosizs	s15, s15
  4b5570:	ee171a90 	fmrs	r1, s15
  4b5574:	e1510002 	cmp	r1, r2
  4b5578:	e5801c58 	str	r1, [r0, #3160]
  4b557c:	d12fff1e 	bxle	lr
  4b5580:	e3a02000 	mov	r2, #0	; 0x0
  4b5584:	e5802c58 	str	r2, [r0, #3160]
  4b5588:	e59f20c8 	ldr	r2, [pc, #200]	; 4b5658 <_ZN6Player20addDistanceTravelledEfi+0x130>
  4b558c:	e7930002 	ldr	r0, [r3, r2]
  4b5590:	eafea56b 	b	45eb44 <_ZN18AchievementManager20recordDistanceByBoatEv>
  4b5594:	e5902c54 	ldr	r2, [r0, #3156]
  4b5598:	ee072a10 	fmsr	s14, r2
  4b559c:	eeb87ac7 	fsitos	s14, s14
  4b55a0:	e308269f 	movw	r2, #34463	; 0x869f
  4b55a4:	e3402001 	movt	r2, #1	; 0x1
  4b55a8:	ee777a27 	fadds	s15, s14, s15
  4b55ac:	eefd7ae7 	ftosizs	s15, s15
  4b55b0:	ee171a90 	fmrs	r1, s15
  4b55b4:	e1510002 	cmp	r1, r2
  4b55b8:	e5801c54 	str	r1, [r0, #3156]
  4b55bc:	d12fff1e 	bxle	lr
  4b55c0:	e3a02000 	mov	r2, #0	; 0x0
  4b55c4:	e5802c54 	str	r2, [r0, #3156]
  4b55c8:	e59f2088 	ldr	r2, [pc, #136]	; 4b5658 <_ZN6Player20addDistanceTravelledEfi+0x130>
  4b55cc:	e7930002 	ldr	r0, [r3, r2]
  4b55d0:	eafea558 	b	45eb38 <_ZN18AchievementManager23recordDistanceByChopperEv>
  4b55d4:	e5902c50 	ldr	r2, [r0, #3152]
  4b55d8:	ee072a10 	fmsr	s14, r2
  4b55dc:	eeb87ac7 	fsitos	s14, s14
  4b55e0:	e308269f 	movw	r2, #34463	; 0x869f
  4b55e4:	e3402001 	movt	r2, #1	; 0x1
  4b55e8:	ee777a27 	fadds	s15, s14, s15
  4b55ec:	eefd7ae7 	ftosizs	s15, s15
  4b55f0:	ee171a90 	fmrs	r1, s15
  4b55f4:	e1510002 	cmp	r1, r2
  4b55f8:	e5801c50 	str	r1, [r0, #3152]
  4b55fc:	d12fff1e 	bxle	lr
  4b5600:	e3a02000 	mov	r2, #0	; 0x0
  4b5604:	e5802c50 	str	r2, [r0, #3152]
  4b5608:	e59f2048 	ldr	r2, [pc, #72]	; 4b5658 <_ZN6Player20addDistanceTravelledEfi+0x130>
  4b560c:	e7930002 	ldr	r0, [r3, r2]
  4b5610:	eafea545 	b	45eb2c <_ZN18AchievementManager23recordDistanceByCarBikeEv>
  4b5614:	e5902c4c 	ldr	r2, [r0, #3148]
  4b5618:	ee072a10 	fmsr	s14, r2
  4b561c:	eeb87ac7 	fsitos	s14, s14
  4b5620:	e308269f 	movw	r2, #34463	; 0x869f
  4b5624:	e3402001 	movt	r2, #1	; 0x1
  4b5628:	ee777a27 	fadds	s15, s14, s15
  4b562c:	eefd7ae7 	ftosizs	s15, s15
  4b5630:	ee171a90 	fmrs	r1, s15
  4b5634:	e1510002 	cmp	r1, r2
  4b5638:	e5801c4c 	str	r1, [r0, #3148]
  4b563c:	d12fff1e 	bxle	lr
  4b5640:	e3a02000 	mov	r2, #0	; 0x0
  4b5644:	e5802c4c 	str	r2, [r0, #3148]
  4b5648:	e59f2008 	ldr	r2, [pc, #8]	; 4b5658 <_ZN6Player20addDistanceTravelledEfi+0x130>
  4b564c:	e7930002 	ldr	r0, [r3, r2]
  4b5650:	eafea532 	b	45eb20 <_ZN18AchievementManager20recordDistanceOnFootEv>
  4b5654:	009cff74 	.word	0x009cff74
  4b5658:	00001670 	.word	0x00001670
