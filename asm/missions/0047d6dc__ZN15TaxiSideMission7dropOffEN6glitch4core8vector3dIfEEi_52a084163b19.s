/* _ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi
 * TaxiSideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32654
 * Address: 0x0047d6dc  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32654
 * Status: analysis listing
 */

0047d6dc <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  47d6dc:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  47d6e0:	e5905020 	ldr	r5, [r0, #32]
  47d6e4:	e24dd014 	sub	sp, sp, #20	; 0x14
  47d6e8:	e1a04000 	mov	r4, r0
  47d6ec:	e3550001 	cmp	r5, #1	; 0x1
  47d6f0:	e1a03001 	mov	r3, r1
  47d6f4:	0a00002e 	beq	47d7b4 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xd8>
  47d6f8:	e3550002 	cmp	r5, #2	; 0x2
  47d6fc:	0a000011 	beq	47d748 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x6c>
  47d700:	e3550000 	cmp	r5, #0	; 0x0
  47d704:	1a00000c 	bne	47d73c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x60>
  47d708:	e5901028 	ldr	r1, [r0, #40]
  47d70c:	e3510000 	cmp	r1, #0	; 0x0
  47d710:	0a000009 	beq	47d73c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x60>
  47d714:	e28d0004 	add	r0, sp, #4	; 0x4
  47d718:	edd37a02 	flds	s15, [r3, #8]
  47d71c:	edcd7a03 	fsts	s15, [sp, #12]
  47d720:	edd37a00 	flds	s15, [r3]
  47d724:	edcd7a01 	fsts	s15, [sp, #4]
  47d728:	edd37a01 	flds	s15, [r3, #4]
  47d72c:	edcd7a02 	fsts	s15, [sp, #8]
  47d730:	ebfff9d9 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47d734:	e3500000 	cmp	r0, #0	; 0x0
  47d738:	1a00002c 	bne	47d7f0 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x114>
  47d73c:	e3a00000 	mov	r0, #0	; 0x0
  47d740:	e28dd014 	add	sp, sp, #20	; 0x14
  47d744:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  47d748:	e5903018 	ldr	r3, [r0, #24]
  47d74c:	e30028b8 	movw	r2, #2232	; 0x8b8
  47d750:	e3a06c01 	mov	r6, #256	; 0x100
  47d754:	e3a07000 	mov	r7, #0	; 0x0
  47d758:	e18380d2 	ldrd	r8, [r3, r2]
  47d75c:	e0080006 	and	r0, r8, r6
  47d760:	e0091007 	and	r1, r9, r7
  47d764:	e3500c01 	cmp	r0, #256	; 0x100
  47d768:	0a00002e 	beq	47d828 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x14c>
  47d76c:	e1a00003 	mov	r0, r3
  47d770:	e3a01078 	mov	r1, #120	; 0x78
  47d774:	e3a02000 	mov	r2, #0	; 0x0
  47d778:	e5933000 	ldr	r3, [r3]
  47d77c:	e1a0e00f 	mov	lr, pc
  47d780:	e593f028 	ldr	pc, [r3, #40]
  47d784:	e59f30b4 	ldr	r3, [pc, #180]	; 47d840 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x164>
  47d788:	e79f3003 	ldr	r3, [pc, r3]
  47d78c:	e5933000 	ldr	r3, [r3]
  47d790:	e1a00003 	mov	r0, r3
  47d794:	e5933000 	ldr	r3, [r3]
  47d798:	e1a0e00f 	mov	lr, pc
  47d79c:	e593f140 	ldr	pc, [r3, #320]
  47d7a0:	eb06aade 	bl	628320 <_ZN7Vehicle8mobilizeEv>
  47d7a4:	e3a03000 	mov	r3, #0	; 0x0
  47d7a8:	e3a00001 	mov	r0, #1	; 0x1
  47d7ac:	e5843020 	str	r3, [r4, #32]
  47d7b0:	eaffffe2 	b	47d740 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x64>
  47d7b4:	e5903018 	ldr	r3, [r0, #24]
  47d7b8:	e3a02000 	mov	r2, #0	; 0x0
  47d7bc:	e1a01005 	mov	r1, r5
  47d7c0:	e1a00003 	mov	r0, r3
  47d7c4:	e5933000 	ldr	r3, [r3]
  47d7c8:	e1a0e00f 	mov	lr, pc
  47d7cc:	e593f1e8 	ldr	pc, [r3, #488]
  47d7d0:	e5943018 	ldr	r3, [r4, #24]
  47d7d4:	e3a00000 	mov	r0, #0	; 0x0
  47d7d8:	e5932008 	ldr	r2, [r3, #8]
  47d7dc:	e3822080 	orr	r2, r2, #128	; 0x80
  47d7e0:	e5832008 	str	r2, [r3, #8]
  47d7e4:	e3a03002 	mov	r3, #2	; 0x2
  47d7e8:	e5843020 	str	r3, [r4, #32]
  47d7ec:	eaffffd3 	b	47d740 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x64>
  47d7f0:	e59f304c 	ldr	r3, [pc, #76]	; 47d844 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x168>
  47d7f4:	e79f3003 	ldr	r3, [pc, r3]
  47d7f8:	e5933000 	ldr	r3, [r3]
  47d7fc:	e1a00003 	mov	r0, r3
  47d800:	e5933000 	ldr	r3, [r3]
  47d804:	e1a0e00f 	mov	lr, pc
  47d808:	e593f140 	ldr	pc, [r3, #320]
  47d80c:	eb06aad5 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  47d810:	e2840028 	add	r0, r4, #40	; 0x28
  47d814:	ebfff7bf 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47d818:	e3a03001 	mov	r3, #1	; 0x1
  47d81c:	e1a00005 	mov	r0, r5
  47d820:	e5843020 	str	r3, [r4, #32]
  47d824:	eaffffc5 	b	47d740 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x64>
  47d828:	e3510000 	cmp	r1, #0	; 0x0
  47d82c:	1affffce 	bne	47d76c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x90>
  47d830:	e5932708 	ldr	r2, [r3, #1800]
  47d834:	e3520000 	cmp	r2, #0	; 0x0
  47d838:	caffffbf 	bgt	47d73c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x60>
  47d83c:	eaffffca 	b	47d76c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x90>
  47d840:	00a0b464 	.word	0x00a0b464
  47d844:	00a0b3f8 	.word	0x00a0b3f8
