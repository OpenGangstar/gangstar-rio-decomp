/* _ZN11LevelObject10NewAndLoadER10DataStreamb
 * LevelObject::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25957
 * Address: 0x003ca504  Size: 0x2ac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 25957
 * Status: analysis listing
 */

003ca504 <_ZN11LevelObject10NewAndLoadER10DataStreamb>:
  3ca504:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ca508:	e59f6298 	ldr	r6, [pc, #664]	; 3ca7a8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x2a4>
  3ca50c:	e59f8298 	ldr	r8, [pc, #664]	; 3ca7ac <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x2a8>
  3ca510:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3ca514:	e08f6006 	add	r6, pc, r6
  3ca518:	e1a04000 	mov	r4, r0
  3ca51c:	e3a07000 	mov	r7, #0	; 0x0
  3ca520:	e1a0a001 	mov	sl, r1
  3ca524:	e7963008 	ldr	r3, [r6, r8]
  3ca528:	e28d5068 	add	r5, sp, #104	; 0x68
  3ca52c:	e58d7010 	str	r7, [sp, #16]
  3ca530:	e283300c 	add	r3, r3, #12	; 0xc
  3ca534:	e58d7014 	str	r7, [sp, #20]
  3ca538:	e58d3038 	str	r3, [sp, #56]
  3ca53c:	e58d3008 	str	r3, [sp, #8]
  3ca540:	e58d302c 	str	r3, [sp, #44]
  3ca544:	e58d3034 	str	r3, [sp, #52]
  3ca548:	e58d7018 	str	r7, [sp, #24]
  3ca54c:	eb05aba5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca550:	e5250064 	str	r0, [r5, #-100]!
  3ca554:	e1a00004 	mov	r0, r4
  3ca558:	e2851004 	add	r1, r5, #4	; 0x4
  3ca55c:	eb05ac3c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ca560:	e1a00004 	mov	r0, r4
  3ca564:	eb05ab9f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca568:	e58d000c 	str	r0, [sp, #12]
  3ca56c:	e1a00004 	mov	r0, r4
  3ca570:	eb05ab9c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca574:	e1a01000 	mov	r1, r0
  3ca578:	e285000c 	add	r0, r5, #12	; 0xc
  3ca57c:	eb013e1a 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3ca580:	e59db010 	ldr	fp, [sp, #16]
  3ca584:	e59d3014 	ldr	r3, [sp, #20]
  3ca588:	e06b3003 	rsb	r3, fp, r3
  3ca58c:	e1b03123 	lsrs	r3, r3, #2
  3ca590:	0a00000a 	beq	3ca5c0 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0xbc>
  3ca594:	e1a09007 	mov	r9, r7
  3ca598:	e1a00004 	mov	r0, r4
  3ca59c:	e2899001 	add	r9, r9, #1	; 0x1
  3ca5a0:	eb05ab90 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca5a4:	e78b0107 	str	r0, [fp, r7, lsl #2]
  3ca5a8:	e1a07009 	mov	r7, r9
  3ca5ac:	e59db010 	ldr	fp, [sp, #16]
  3ca5b0:	e59d3014 	ldr	r3, [sp, #20]
  3ca5b4:	e06b3003 	rsb	r3, fp, r3
  3ca5b8:	e1590143 	cmp	r9, r3, asr #2
  3ca5bc:	3afffff5 	bcc	3ca598 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x94>
  3ca5c0:	e1a00004 	mov	r0, r4
  3ca5c4:	eb05ab87 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca5c8:	e58d001c 	str	r0, [sp, #28]
  3ca5cc:	e1a00004 	mov	r0, r4
  3ca5d0:	eb05ab84 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca5d4:	e58d0020 	str	r0, [sp, #32]
  3ca5d8:	e1a00004 	mov	r0, r4
  3ca5dc:	eb05ab81 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca5e0:	e58d0024 	str	r0, [sp, #36]
  3ca5e4:	e1a00004 	mov	r0, r4
  3ca5e8:	eb05ab59 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3ca5ec:	e2851028 	add	r1, r5, #40	; 0x28
  3ca5f0:	e5cd0028 	strb	r0, [sp, #40]
  3ca5f4:	e1a00004 	mov	r0, r4
  3ca5f8:	eb05ac15 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ca5fc:	e1a00004 	mov	r0, r4
  3ca600:	eb05ab78 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca604:	e2851030 	add	r1, r5, #48	; 0x30
  3ca608:	e58d0030 	str	r0, [sp, #48]
  3ca60c:	e1a00004 	mov	r0, r4
  3ca610:	eb05ac0f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ca614:	e2851034 	add	r1, r5, #52	; 0x34
  3ca618:	e1a00004 	mov	r0, r4
  3ca61c:	eb05ac0c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ca620:	e1a00004 	mov	r0, r4
  3ca624:	eb05ab6f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca628:	e58d003c 	str	r0, [sp, #60]
  3ca62c:	e1a00004 	mov	r0, r4
  3ca630:	eb05ab6c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca634:	e58d0040 	str	r0, [sp, #64]
  3ca638:	e1a00004 	mov	r0, r4
  3ca63c:	eb05ab69 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca640:	e58d0044 	str	r0, [sp, #68]
  3ca644:	e1a00004 	mov	r0, r4
  3ca648:	eb05ab66 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca64c:	e58d0048 	str	r0, [sp, #72]
  3ca650:	e1a00004 	mov	r0, r4
  3ca654:	eb05ab63 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca658:	e58d004c 	str	r0, [sp, #76]
  3ca65c:	e1a00004 	mov	r0, r4
  3ca660:	eb05ab60 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca664:	e58d0050 	str	r0, [sp, #80]
  3ca668:	e1a00004 	mov	r0, r4
  3ca66c:	eb05ab5d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca670:	e58d0054 	str	r0, [sp, #84]
  3ca674:	e1a00004 	mov	r0, r4
  3ca678:	eb05ab5a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca67c:	e58d0058 	str	r0, [sp, #88]
  3ca680:	e1a00004 	mov	r0, r4
  3ca684:	eb05ab57 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca688:	e58d005c 	str	r0, [sp, #92]
  3ca68c:	e1a00004 	mov	r0, r4
  3ca690:	eb05ab54 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca694:	e58d0060 	str	r0, [sp, #96]
  3ca698:	e1a00004 	mov	r0, r4
  3ca69c:	eb05ab51 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3ca6a0:	e1a0100a 	mov	r1, sl
  3ca6a4:	e58d0064 	str	r0, [sp, #100]
  3ca6a8:	e1a00005 	mov	r0, r5
  3ca6ac:	eb00003f 	bl	3ca7b0 <_ZN11LevelObject10NewAndLoadERKN7Structs15GameObjectBasicEb>
  3ca6b0:	e59d5038 	ldr	r5, [sp, #56]
  3ca6b4:	e7964008 	ldr	r4, [r6, r8]
  3ca6b8:	e245500c 	sub	r5, r5, #12	; 0xc
  3ca6bc:	e1550004 	cmp	r5, r4
  3ca6c0:	e1a07000 	mov	r7, r0
  3ca6c4:	1a000013 	bne	3ca718 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x214>
  3ca6c8:	e59d5034 	ldr	r5, [sp, #52]
  3ca6cc:	e245500c 	sub	r5, r5, #12	; 0xc
  3ca6d0:	e1540005 	cmp	r4, r5
  3ca6d4:	1a00002a 	bne	3ca784 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x280>
  3ca6d8:	e59d502c 	ldr	r5, [sp, #44]
  3ca6dc:	e245500c 	sub	r5, r5, #12	; 0xc
  3ca6e0:	e1540005 	cmp	r4, r5
  3ca6e4:	1a00001d 	bne	3ca760 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x25c>
  3ca6e8:	e59d0010 	ldr	r0, [sp, #16]
  3ca6ec:	e3500000 	cmp	r0, #0	; 0x0
  3ca6f0:	0a000001 	beq	3ca6fc <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1f8>
  3ca6f4:	e3a01000 	mov	r1, #0	; 0x0
  3ca6f8:	ebff0720 	bl	38c380 <_Z10CustomFreePvi>
  3ca6fc:	e59d5008 	ldr	r5, [sp, #8]
  3ca700:	e245500c 	sub	r5, r5, #12	; 0xc
  3ca704:	e1540005 	cmp	r4, r5
  3ca708:	1a00000b 	bne	3ca73c <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x238>
  3ca70c:	e1a00007 	mov	r0, r7
  3ca710:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3ca714:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ca718:	e2850008 	add	r0, r5, #8	; 0x8
  3ca71c:	e3e01000 	mvn	r1, #0	; 0x0
  3ca720:	eb22e5ee 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ca724:	e3500000 	cmp	r0, #0	; 0x0
  3ca728:	caffffe6 	bgt	3ca6c8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1c4>
  3ca72c:	e1a00005 	mov	r0, r5
  3ca730:	e3a01000 	mov	r1, #0	; 0x0
  3ca734:	ebff0711 	bl	38c380 <_Z10CustomFreePvi>
  3ca738:	eaffffe2 	b	3ca6c8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1c4>
  3ca73c:	e2850008 	add	r0, r5, #8	; 0x8
  3ca740:	e3e01000 	mvn	r1, #0	; 0x0
  3ca744:	eb22e5e5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ca748:	e3500000 	cmp	r0, #0	; 0x0
  3ca74c:	caffffee 	bgt	3ca70c <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x208>
  3ca750:	e1a00005 	mov	r0, r5
  3ca754:	e3a01000 	mov	r1, #0	; 0x0
  3ca758:	ebff0708 	bl	38c380 <_Z10CustomFreePvi>
  3ca75c:	eaffffea 	b	3ca70c <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x208>
  3ca760:	e2850008 	add	r0, r5, #8	; 0x8
  3ca764:	e3e01000 	mvn	r1, #0	; 0x0
  3ca768:	eb22e5dc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ca76c:	e3500000 	cmp	r0, #0	; 0x0
  3ca770:	caffffdc 	bgt	3ca6e8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1e4>
  3ca774:	e1a00005 	mov	r0, r5
  3ca778:	e3a01000 	mov	r1, #0	; 0x0
  3ca77c:	ebff06ff 	bl	38c380 <_Z10CustomFreePvi>
  3ca780:	eaffffd8 	b	3ca6e8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1e4>
  3ca784:	e2850008 	add	r0, r5, #8	; 0x8
  3ca788:	e3e01000 	mvn	r1, #0	; 0x0
  3ca78c:	eb22e5d3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ca790:	e3500000 	cmp	r0, #0	; 0x0
  3ca794:	caffffcf 	bgt	3ca6d8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1d4>
  3ca798:	e1a00005 	mov	r0, r5
  3ca79c:	e3a01000 	mov	r1, #0	; 0x0
  3ca7a0:	ebff06f6 	bl	38c380 <_Z10CustomFreePvi>
  3ca7a4:	eaffffcb 	b	3ca6d8 <_ZN11LevelObject10NewAndLoadER10DataStreamb+0x1d4>
  3ca7a8:	00abaf90 	.word	0x00abaf90
  3ca7ac:	000041b8 	.word	0x000041b8
