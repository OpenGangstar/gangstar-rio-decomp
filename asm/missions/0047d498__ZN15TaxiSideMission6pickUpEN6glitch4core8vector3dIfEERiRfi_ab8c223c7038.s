/* _ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * TaxiSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14223
 * Address: 0x0047d498  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14223
 * Status: analysis listing
 */

0047d498 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  47d498:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47d49c:	e5905020 	ldr	r5, [r0, #32]
  47d4a0:	e24dd074 	sub	sp, sp, #116	; 0x74
  47d4a4:	e1a04000 	mov	r4, r0
  47d4a8:	e3550000 	cmp	r5, #0	; 0x0
  47d4ac:	e1a06001 	mov	r6, r1
  47d4b0:	e1a08002 	mov	r8, r2
  47d4b4:	e1a07003 	mov	r7, r3
  47d4b8:	1a000017 	bne	47d51c <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x84>
  47d4bc:	e59fc210 	ldr	ip, [pc, #528]	; 47d6d4 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x23c>
  47d4c0:	e3a010dd 	mov	r1, #221	; 0xdd
  47d4c4:	e5900018 	ldr	r0, [r0, #24]
  47d4c8:	e3a0307d 	mov	r3, #125	; 0x7d
  47d4cc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  47d4d0:	e79fc00c 	ldr	ip, [pc, ip]
  47d4d4:	e58d5004 	str	r5, [sp, #4]
  47d4d8:	e58dc000 	str	ip, [sp]
  47d4dc:	eb03e767 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  47d4e0:	e5941028 	ldr	r1, [r4, #40]
  47d4e4:	e28d0058 	add	r0, sp, #88	; 0x58
  47d4e8:	edd67a00 	flds	s15, [r6]
  47d4ec:	edcd7a16 	fsts	s15, [sp, #88]
  47d4f0:	edd67a01 	flds	s15, [r6, #4]
  47d4f4:	edcd7a17 	fsts	s15, [sp, #92]
  47d4f8:	edd67a02 	flds	s15, [r6, #8]
  47d4fc:	edcd7a18 	fsts	s15, [sp, #96]
  47d500:	ebfffa65 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47d504:	e3500000 	cmp	r0, #0	; 0x0
  47d508:	1a00000c 	bne	47d540 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0xa8>
  47d50c:	e3a05000 	mov	r5, #0	; 0x0
  47d510:	e1a00005 	mov	r0, r5
  47d514:	e28dd074 	add	sp, sp, #116	; 0x74
  47d518:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47d51c:	e3550001 	cmp	r5, #1	; 0x1
  47d520:	1afffff9 	bne	47d50c <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x74>
  47d524:	e3a01f4b 	mov	r1, #300	; 0x12c
  47d528:	ebfffd14 	bl	47c980 <_ZN11SideMission6fadeInEi>
  47d52c:	e3500000 	cmp	r0, #0	; 0x0
  47d530:	13a03000 	movne	r3, #0	; 0x0
  47d534:	15843020 	strne	r3, [r4, #32]
  47d538:	1afffff4 	bne	47d510 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x78>
  47d53c:	eafffff2 	b	47d50c <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x74>
  47d540:	e5c4501c 	strb	r5, [r4, #28]
  47d544:	e1a00004 	mov	r0, r4
  47d548:	e3a01f4b 	mov	r1, #300	; 0x12c
  47d54c:	ebfffccd 	bl	47c888 <_ZN11SideMission7fadeOutEi>
  47d550:	e3500000 	cmp	r0, #0	; 0x0
  47d554:	0affffec 	beq	47d50c <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x74>
  47d558:	e5943018 	ldr	r3, [r4, #24]
  47d55c:	e3a02003 	mov	r2, #3	; 0x3
  47d560:	e28d9040 	add	r9, sp, #64	; 0x40
  47d564:	e28db028 	add	fp, sp, #40	; 0x28
  47d568:	e5832708 	str	r2, [r3, #1800]
  47d56c:	e59f2164 	ldr	r2, [pc, #356]	; 47d6d8 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x240>
  47d570:	e5943018 	ldr	r3, [r4, #24]
  47d574:	e79f2002 	ldr	r2, [pc, r2]
  47d578:	e5931000 	ldr	r1, [r3]
  47d57c:	e5922000 	ldr	r2, [r2]
  47d580:	e591a1dc 	ldr	sl, [r1, #476]
  47d584:	e1a00002 	mov	r0, r2
  47d588:	e5922000 	ldr	r2, [r2]
  47d58c:	e58d3014 	str	r3, [sp, #20]
  47d590:	e1a0e00f 	mov	lr, pc
  47d594:	e592f140 	ldr	pc, [r2, #320]
  47d598:	e59d3014 	ldr	r3, [sp, #20]
  47d59c:	e1a02005 	mov	r2, r5
  47d5a0:	e1a01000 	mov	r1, r0
  47d5a4:	e1a00003 	mov	r0, r3
  47d5a8:	e12fff3a 	blx	sl
  47d5ac:	e2840028 	add	r0, r4, #40	; 0x28
  47d5b0:	ebfff858 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47d5b4:	e5942008 	ldr	r2, [r4, #8]
  47d5b8:	e28d006c 	add	r0, sp, #108	; 0x6c
  47d5bc:	e28d1068 	add	r1, sp, #104	; 0x68
  47d5c0:	e3a03f4b 	mov	r3, #300	; 0x12c
  47d5c4:	e3a0ce19 	mov	ip, #400	; 0x190
  47d5c8:	e58dc000 	str	ip, [sp]
  47d5cc:	e3a0cf96 	mov	ip, #600	; 0x258
  47d5d0:	e58dc004 	str	ip, [sp, #4]
  47d5d4:	e3a0cfaf 	mov	ip, #700	; 0x2bc
  47d5d8:	e58dc008 	str	ip, [sp, #8]
  47d5dc:	ebfffa6e 	bl	47bf9c <_ZN11SideMission8getRangeERfS0_iiiii>
  47d5e0:	e59d206c 	ldr	r2, [sp, #108]
  47d5e4:	e28d104c 	add	r1, sp, #76	; 0x4c
  47d5e8:	e59d3068 	ldr	r3, [sp, #104]
  47d5ec:	e3a00064 	mov	r0, #100	; 0x64
  47d5f0:	e3a0c001 	mov	ip, #1	; 0x1
  47d5f4:	e58dc000 	str	ip, [sp]
  47d5f8:	e3e0c000 	mvn	ip, #0	; 0x0
  47d5fc:	edd67a00 	flds	s15, [r6]
  47d600:	edcd7a13 	fsts	s15, [sp, #76]
  47d604:	edd67a01 	flds	s15, [r6, #4]
  47d608:	edcd7a14 	fsts	s15, [sp, #80]
  47d60c:	edd67a02 	flds	s15, [r6, #8]
  47d610:	e58dc064 	str	ip, [sp, #100]
  47d614:	edcd7a15 	fsts	s15, [sp, #84]
  47d618:	e08dc000 	add	ip, sp, r0
  47d61c:	e58dc004 	str	ip, [sp, #4]
  47d620:	ebfff813 	bl	47b674 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID>
  47d624:	e1a03000 	mov	r3, r0
  47d628:	e5840028 	str	r0, [r4, #40]
  47d62c:	e1a01000 	mov	r1, r0
  47d630:	edd67a00 	flds	s15, [r6]
  47d634:	e1a00009 	mov	r0, r9
  47d638:	edcd7a0d 	fsts	s15, [sp, #52]
  47d63c:	edd67a01 	flds	s15, [r6, #4]
  47d640:	edcd7a0e 	fsts	s15, [sp, #56]
  47d644:	edd67a02 	flds	s15, [r6, #8]
  47d648:	edcd7a0f 	fsts	s15, [sp, #60]
  47d64c:	e5933000 	ldr	r3, [r3]
  47d650:	e1a0e00f 	mov	lr, pc
  47d654:	e593f06c 	ldr	pc, [r3, #108]
  47d658:	e3a02078 	mov	r2, #120	; 0x78
  47d65c:	e1a01009 	mov	r1, r9
  47d660:	e5943008 	ldr	r3, [r4, #8]
  47d664:	e28d0034 	add	r0, sp, #52	; 0x34
  47d668:	ebfffa66 	bl	47c008 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  47d66c:	e5943028 	ldr	r3, [r4, #40]
  47d670:	edd67a02 	flds	s15, [r6, #8]
  47d674:	edcd7a09 	fsts	s15, [sp, #36]
  47d678:	e1a01003 	mov	r1, r3
  47d67c:	edd67a00 	flds	s15, [r6]
  47d680:	edcd7a07 	fsts	s15, [sp, #28]
  47d684:	edd67a01 	flds	s15, [r6, #4]
  47d688:	edcd7a08 	fsts	s15, [sp, #32]
  47d68c:	e5933000 	ldr	r3, [r3]
  47d690:	e1a0a000 	mov	sl, r0
  47d694:	e1a0000b 	mov	r0, fp
  47d698:	e1a0e00f 	mov	lr, pc
  47d69c:	e593f06c 	ldr	pc, [r3, #108]
  47d6a0:	e5943008 	ldr	r3, [r4, #8]
  47d6a4:	e1a0100b 	mov	r1, fp
  47d6a8:	e28d001c 	add	r0, sp, #28	; 0x1c
  47d6ac:	e3a02064 	mov	r2, #100	; 0x64
  47d6b0:	ebfffa85 	bl	47c0cc <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  47d6b4:	e588a000 	str	sl, [r8]
  47d6b8:	edd77a00 	flds	s15, [r7]
  47d6bc:	e3a03001 	mov	r3, #1	; 0x1
  47d6c0:	ee070a10 	fmsr	s14, r0
  47d6c4:	ee777a87 	fadds	s15, s15, s14
  47d6c8:	edc77a00 	fsts	s15, [r7]
  47d6cc:	e5843020 	str	r3, [r4, #32]
  47d6d0:	eaffff8e 	b	47d510 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x78>
  47d6d4:	00a0a314 	.word	0x00a0a314
  47d6d8:	00a0b678 	.word	0x00a0b678
