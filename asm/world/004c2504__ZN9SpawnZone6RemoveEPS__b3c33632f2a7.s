/* _ZN9SpawnZone6RemoveEPS_
 * SpawnZone::Remove(SpawnZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26792
 * Address: 0x004c2504  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26792
 * Status: analysis listing
 */

004c2504 <_ZN9SpawnZone6RemoveEPS_>:
  4c2504:	e92d4070 	push	{r4, r5, r6, lr}
  4c2508:	e59f4178 	ldr	r4, [pc, #376]	; 4c2688 <_ZN9SpawnZone6RemoveEPS_+0x184>
  4c250c:	e59f5178 	ldr	r5, [pc, #376]	; 4c268c <_ZN9SpawnZone6RemoveEPS_+0x188>
  4c2510:	e30e10a0 	movw	r1, #57504	; 0xe0a0
  4c2514:	e08f4004 	add	r4, pc, r4
  4c2518:	e30e20a4 	movw	r2, #57508	; 0xe0a4
  4c251c:	e7943005 	ldr	r3, [r4, r5]
  4c2520:	e7932002 	ldr	r2, [r3, r2]
  4c2524:	e7933001 	ldr	r3, [r3, r1]
  4c2528:	e063c002 	rsb	ip, r3, r2
  4c252c:	e1a0124c 	asr	r1, ip, #4
  4c2530:	e1a0c14c 	asr	ip, ip, #2
  4c2534:	e3510000 	cmp	r1, #0	; 0x0
  4c2538:	da000021 	ble	4c25c4 <_ZN9SpawnZone6RemoveEPS_+0xc0>
  4c253c:	e593c000 	ldr	ip, [r3]
  4c2540:	e15c0000 	cmp	ip, r0
  4c2544:	0a000045 	beq	4c2660 <_ZN9SpawnZone6RemoveEPS_+0x15c>
  4c2548:	e5936004 	ldr	r6, [r3, #4]
  4c254c:	e283c004 	add	ip, r3, #4	; 0x4
  4c2550:	e1560000 	cmp	r6, r0
  4c2554:	0a000025 	beq	4c25f0 <_ZN9SpawnZone6RemoveEPS_+0xec>
  4c2558:	e59c6004 	ldr	r6, [ip, #4]
  4c255c:	e28cc004 	add	ip, ip, #4	; 0x4
  4c2560:	e1560000 	cmp	r6, r0
  4c2564:	0a000021 	beq	4c25f0 <_ZN9SpawnZone6RemoveEPS_+0xec>
  4c2568:	e59c6004 	ldr	r6, [ip, #4]
  4c256c:	e28cc004 	add	ip, ip, #4	; 0x4
  4c2570:	e1560000 	cmp	r6, r0
  4c2574:	1a00000d 	bne	4c25b0 <_ZN9SpawnZone6RemoveEPS_+0xac>
  4c2578:	ea00001c 	b	4c25f0 <_ZN9SpawnZone6RemoveEPS_+0xec>
  4c257c:	e593c010 	ldr	ip, [r3, #16]
  4c2580:	e15c0000 	cmp	ip, r0
  4c2584:	0a000037 	beq	4c2668 <_ZN9SpawnZone6RemoveEPS_+0x164>
  4c2588:	e593c014 	ldr	ip, [r3, #20]
  4c258c:	e15c0000 	cmp	ip, r0
  4c2590:	0a000038 	beq	4c2678 <_ZN9SpawnZone6RemoveEPS_+0x174>
  4c2594:	e593c018 	ldr	ip, [r3, #24]
  4c2598:	e15c0000 	cmp	ip, r0
  4c259c:	0a000037 	beq	4c2680 <_ZN9SpawnZone6RemoveEPS_+0x17c>
  4c25a0:	e2833010 	add	r3, r3, #16	; 0x10
  4c25a4:	e593c00c 	ldr	ip, [r3, #12]
  4c25a8:	e15c0000 	cmp	ip, r0
  4c25ac:	0a00000e 	beq	4c25ec <_ZN9SpawnZone6RemoveEPS_+0xe8>
  4c25b0:	e2511001 	subs	r1, r1, #1	; 0x1
  4c25b4:	1afffff0 	bne	4c257c <_ZN9SpawnZone6RemoveEPS_+0x78>
  4c25b8:	e2833010 	add	r3, r3, #16	; 0x10
  4c25bc:	e063c002 	rsb	ip, r3, r2
  4c25c0:	e1a0c14c 	asr	ip, ip, #2
  4c25c4:	e35c0002 	cmp	ip, #2	; 0x2
  4c25c8:	0a00001d 	beq	4c2644 <_ZN9SpawnZone6RemoveEPS_+0x140>
  4c25cc:	e35c0003 	cmp	ip, #3	; 0x3
  4c25d0:	0a000017 	beq	4c2634 <_ZN9SpawnZone6RemoveEPS_+0x130>
  4c25d4:	e35c0001 	cmp	ip, #1	; 0x1
  4c25d8:	0a00001d 	beq	4c2654 <_ZN9SpawnZone6RemoveEPS_+0x150>
  4c25dc:	e1a00002 	mov	r0, r2
  4c25e0:	e1520000 	cmp	r2, r0
  4c25e4:	1a000004 	bne	4c25fc <_ZN9SpawnZone6RemoveEPS_+0xf8>
  4c25e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c25ec:	e283c00c 	add	ip, r3, #12	; 0xc
  4c25f0:	e1a0000c 	mov	r0, ip
  4c25f4:	e1520000 	cmp	r2, r0
  4c25f8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4c25fc:	e2801004 	add	r1, r0, #4	; 0x4
  4c2600:	e1520001 	cmp	r2, r1
  4c2604:	0a000005 	beq	4c2620 <_ZN9SpawnZone6RemoveEPS_+0x11c>
  4c2608:	e0612002 	rsb	r2, r1, r2
  4c260c:	e3c22003 	bic	r2, r2, #3	; 0x3
  4c2610:	ebfab806 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4c2614:	e7942005 	ldr	r2, [r4, r5]
  4c2618:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4c261c:	e7921003 	ldr	r1, [r2, r3]
  4c2620:	e7942005 	ldr	r2, [r4, r5]
  4c2624:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4c2628:	e2411004 	sub	r1, r1, #4	; 0x4
  4c262c:	e7821003 	str	r1, [r2, r3]
  4c2630:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c2634:	e5931000 	ldr	r1, [r3]
  4c2638:	e1510000 	cmp	r1, r0
  4c263c:	0a000007 	beq	4c2660 <_ZN9SpawnZone6RemoveEPS_+0x15c>
  4c2640:	e2833004 	add	r3, r3, #4	; 0x4
  4c2644:	e5931000 	ldr	r1, [r3]
  4c2648:	e1510000 	cmp	r1, r0
  4c264c:	0a000003 	beq	4c2660 <_ZN9SpawnZone6RemoveEPS_+0x15c>
  4c2650:	e2833004 	add	r3, r3, #4	; 0x4
  4c2654:	e5931000 	ldr	r1, [r3]
  4c2658:	e1510000 	cmp	r1, r0
  4c265c:	1affffde 	bne	4c25dc <_ZN9SpawnZone6RemoveEPS_+0xd8>
  4c2660:	e1a00003 	mov	r0, r3
  4c2664:	eaffffe2 	b	4c25f4 <_ZN9SpawnZone6RemoveEPS_+0xf0>
  4c2668:	e2830010 	add	r0, r3, #16	; 0x10
  4c266c:	e1520000 	cmp	r2, r0
  4c2670:	1affffe1 	bne	4c25fc <_ZN9SpawnZone6RemoveEPS_+0xf8>
  4c2674:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c2678:	e283c014 	add	ip, r3, #20	; 0x14
  4c267c:	eaffffdb 	b	4c25f0 <_ZN9SpawnZone6RemoveEPS_+0xec>
  4c2680:	e283c018 	add	ip, r3, #24	; 0x18
  4c2684:	eaffffd9 	b	4c25f0 <_ZN9SpawnZone6RemoveEPS_+0xec>
  4c2688:	009c2f90 	.word	0x009c2f90
  4c268c:	000029f4 	.word	0x000029f4
