/* _ZN6Player23addCurrentDriftDistanceEf
 * Player::addCurrentDriftDistance(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25603
 * Address: 0x004b565c  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25603
 * Status: analysis listing
 */

004b565c <_ZN6Player23addCurrentDriftDistanceEf>:
  4b565c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b5660:	ee071a10 	fmsr	s14, r1
  4b5664:	e5903c5c 	ldr	r3, [r0, #3164]
  4b5668:	ee073a90 	fmsr	s15, r3
  4b566c:	eef87ae7 	fsitos	s15, s15
  4b5670:	e59f40e8 	ldr	r4, [pc, #232]	; 4b5760 <_ZN6Player23addCurrentDriftDistanceEf+0x104>
  4b5674:	e59f50e8 	ldr	r5, [pc, #232]	; 4b5764 <_ZN6Player23addCurrentDriftDistanceEf+0x108>
  4b5678:	e24ddf42 	sub	sp, sp, #264	; 0x108
  4b567c:	e08f4004 	add	r4, pc, r4
  4b5680:	e7943005 	ldr	r3, [r4, r5]
  4b5684:	ee777a87 	fadds	s15, s15, s14
  4b5688:	e5933000 	ldr	r3, [r3]
  4b568c:	e58d3104 	str	r3, [sp, #260]
  4b5690:	eefd7ae7 	ftosizs	s15, s15
  4b5694:	ee173a90 	fmrs	r3, s15
  4b5698:	e3530efa 	cmp	r3, #4000	; 0xfa0
  4b569c:	e5803c5c 	str	r3, [r0, #3164]
  4b56a0:	da000026 	ble	4b5740 <_ZN6Player23addCurrentDriftDistanceEf+0xe4>
  4b56a4:	e308251f 	movw	r2, #34079	; 0x851f
  4b56a8:	e1a0efc3 	asr	lr, r3, #31
  4b56ac:	e34521eb 	movt	r2, #20971	; 0x51eb
  4b56b0:	e3070ae8 	movw	r0, #31464	; 0x7ae8
  4b56b4:	e3400001 	movt	r0, #1	; 0x1
  4b56b8:	e3031218 	movw	r1, #12824	; 0x3218
  4b56bc:	e0c8c392 	smull	ip, r8, r2, r3
  4b56c0:	e28d7004 	add	r7, sp, #4	; 0x4
  4b56c4:	e59f309c 	ldr	r3, [pc, #156]	; 4b5768 <_ZN6Player23addCurrentDriftDistanceEf+0x10c>
  4b56c8:	e7943003 	ldr	r3, [r4, r3]
  4b56cc:	e06e82c8 	rsb	r8, lr, r8, asr #5
  4b56d0:	e593c000 	ldr	ip, [r3]
  4b56d4:	e1a03208 	lsl	r3, r8, #4
  4b56d8:	e79c0000 	ldr	r0, [ip, r0]
  4b56dc:	e0c6c392 	smull	ip, r6, r2, r3
  4b56e0:	e1a03fc3 	asr	r3, r3, #31
  4b56e4:	e06362c6 	rsb	r6, r3, r6, asr #5
  4b56e8:	eb01bb96 	bl	524548 <_ZNK13StringManager9getStringEi>
  4b56ec:	e3560064 	cmp	r6, #100	; 0x64
  4b56f0:	a3a06064 	movge	r6, #100	; 0x64
  4b56f4:	e1a02008 	mov	r2, r8
  4b56f8:	e1a03006 	mov	r3, r6
  4b56fc:	e1a01000 	mov	r1, r0
  4b5700:	e1a00007 	mov	r0, r7
  4b5704:	ebfaeec0 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4b5708:	e59f305c 	ldr	r3, [pc, #92]	; 4b576c <_ZN6Player23addCurrentDriftDistanceEf+0x110>
  4b570c:	e08f3003 	add	r3, pc, r3
  4b5710:	e5932000 	ldr	r2, [r3]
  4b5714:	e5836000 	str	r6, [r3]
  4b5718:	e1560002 	cmp	r6, r2
  4b571c:	0a000007 	beq	4b5740 <_ZN6Player23addCurrentDriftDistanceEf+0xe4>
  4b5720:	ebfb6cb9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5724:	e5903004 	ldr	r3, [r0, #4]
  4b5728:	e3530000 	cmp	r3, #0	; 0x0
  4b572c:	0a000003 	beq	4b5740 <_ZN6Player23addCurrentDriftDistanceEf+0xe4>
  4b5730:	ebfb6cb5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b5734:	e1a01007 	mov	r1, r7
  4b5738:	e5900004 	ldr	r0, [r0, #4]
  4b573c:	eb04203b 	bl	5bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>
  4b5740:	e7943005 	ldr	r3, [r4, r5]
  4b5744:	e59d2104 	ldr	r2, [sp, #260]
  4b5748:	e5933000 	ldr	r3, [r3]
  4b574c:	e1520003 	cmp	r2, r3
  4b5750:	1a000001 	bne	4b575c <_ZN6Player23addCurrentDriftDistanceEf+0x100>
  4b5754:	e28ddf42 	add	sp, sp, #264	; 0x108
  4b5758:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b575c:	ebfaecb2 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4b5760:	009cfe28 	.word	0x009cfe28
  4b5764:	00004038 	.word	0x00004038
  4b5768:	000047e0 	.word	0x000047e0
  4b576c:	00b78e18 	.word	0x00b78e18
