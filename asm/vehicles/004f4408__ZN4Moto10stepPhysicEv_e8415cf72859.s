/* _ZN4Moto10stepPhysicEv
 * Moto::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1651
 * Address: 0x004f4408  Size: 0xaf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 1651
 * Status: analysis listing
 */

004f4408 <_ZN4Moto10stepPhysicEv>:
  4f4408:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4f440c:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  4f4410:	e5903024 	ldr	r3, [r0, #36]
  4f4414:	e59f542c 	ldr	r5, [pc, #1068]	; 4f4848 <_ZN4Moto10stepPhysicEv+0x440>
  4f4418:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4f441c:	e3530000 	cmp	r3, #0	; 0x0
  4f4420:	e1a04000 	mov	r4, r0
  4f4424:	e08f5005 	add	r5, pc, r5
  4f4428:	0a000274 	beq	4f4e00 <_ZN4Moto10stepPhysicEv+0x9f8>
  4f442c:	e1a00003 	mov	r0, r3
  4f4430:	e5933000 	ldr	r3, [r3]
  4f4434:	e1a0e00f 	mov	lr, pc
  4f4438:	e593f050 	ldr	pc, [r3, #80]
  4f443c:	ed946a5f 	flds	s12, [r4, #380]
  4f4440:	edd46a5e 	flds	s13, [r4, #376]
  4f4444:	ed947a60 	flds	s14, [r4, #384]
  4f4448:	e59432e0 	ldr	r3, [r4, #736]
  4f444c:	ed944ab7 	flds	s8, [r4, #732]
  4f4450:	e5941184 	ldr	r1, [r4, #388]
  4f4454:	ed9f5af5 	flds	s10, [pc, #980]
  4f4458:	e2832050 	add	r2, r3, #80	; 0x50
  4f445c:	ed9f9af4 	flds	s18, [pc, #976]
  4f4460:	eddf5afb 	flds	s11, [pc, #1004]
  4f4464:	edd07a04 	flds	s15, [r0, #16]
  4f4468:	ee667a27 	fmuls	s15, s12, s15
  4f446c:	edd03a00 	flds	s7, [r0]
  4f4470:	edd04a08 	flds	s9, [r0, #32]
  4f4474:	ee467aa3 	fmacs	s15, s13, s7
  4f4478:	ee477a24 	fmacs	s15, s14, s9
  4f447c:	edc47a45 	fsts	s15, [r4, #276]
  4f4480:	edd07a05 	flds	s15, [r0, #20]
  4f4484:	ee667a27 	fmuls	s15, s12, s15
  4f4488:	edd03a01 	flds	s7, [r0, #4]
  4f448c:	edd04a09 	flds	s9, [r0, #36]
  4f4490:	ee467aa3 	fmacs	s15, s13, s7
  4f4494:	ee477a24 	fmacs	s15, s14, s9
  4f4498:	edc47a46 	fsts	s15, [r4, #280]
  4f449c:	edd07a06 	flds	s15, [r0, #24]
  4f44a0:	ee667a27 	fmuls	s15, s12, s15
  4f44a4:	edd04a02 	flds	s9, [r0, #8]
  4f44a8:	ed906a0a 	flds	s12, [r0, #40]
  4f44ac:	ee467aa4 	fmacs	s15, s13, s9
  4f44b0:	ee477a06 	fmacs	s15, s14, s12
  4f44b4:	edc47a47 	fsts	s15, [r4, #284]
  4f44b8:	ed937a19 	flds	s14, [r3, #100]
  4f44bc:	edd34a05 	flds	s9, [r3, #20]
  4f44c0:	ee744a87 	fadds	s9, s9, s14
  4f44c4:	ed916a03 	flds	s12, [r1, #12]
  4f44c8:	ed917a04 	flds	s14, [r1, #16]
  4f44cc:	eef86ac4 	fsitos	s13, s8
  4f44d0:	eec46aa6 	fdivs	s13, s9, s13
  4f44d4:	ee277a05 	fmuls	s14, s14, s10
  4f44d8:	ee266a05 	fmuls	s12, s12, s10
  4f44dc:	ed8d7a1c 	fsts	s14, [sp, #112]
  4f44e0:	ee767ae7 	fsubs	s15, s13, s15
  4f44e4:	ed8d6a1b 	fsts	s12, [sp, #108]
  4f44e8:	edcd7a1d 	fsts	s15, [sp, #116]
  4f44ec:	edd27a03 	flds	s15, [r2, #12]
  4f44f0:	ed927a04 	flds	s14, [r2, #16]
  4f44f4:	ed938a03 	flds	s16, [r3, #12]
  4f44f8:	edd38a04 	flds	s17, [r3, #16]
  4f44fc:	ee388a67 	fsubs	s16, s16, s15
  4f4500:	ed93da05 	flds	s26, [r3, #20]
  4f4504:	edd27a05 	flds	s15, [r2, #20]
  4f4508:	ee788ac7 	fsubs	s17, s17, s14
  4f450c:	ee3dda67 	fsubs	s26, s26, s15
  4f4510:	ee28aa08 	fmuls	s20, s16, s16
  4f4514:	ee68aaa8 	fmuls	s21, s17, s17
  4f4518:	ee6dca0d 	fmuls	s25, s26, s26
  4f451c:	eef09a48 	fcpys	s19, s16
  4f4520:	eeb07a68 	fcpys	s14, s17
  4f4524:	ee7a7a2a 	fadds	s15, s20, s21
  4f4528:	ee589a89 	fmscs	s19, s17, s18
  4f452c:	ee087a09 	fmacs	s14, s16, s18
  4f4530:	ee777aac 	fadds	s15, s15, s25
  4f4534:	eef47a65 	fcmps	s15, s11
  4f4538:	ee799aa5 	fadds	s19, s19, s11
  4f453c:	eef1fa10 	fmstat
  4f4540:	ee379a25 	fadds	s18, s14, s11
  4f4544:	0eb0ca4d 	fcpyseq	s24, s26
  4f4548:	1a000190 	bne	4f4b90 <_ZN4Moto10stepPhysicEv+0x788>
  4f454c:	ee29ba09 	fmuls	s22, s18, s18
  4f4550:	ee69baa9 	fmuls	s23, s19, s19
  4f4554:	ee7b7a2b 	fadds	s15, s22, s23
  4f4558:	ee7ccaa7 	fadds	s25, s25, s15
  4f455c:	eef5ca40 	fcmpzs	s25
  4f4560:	eef1fa10 	fmstat
  4f4564:	1a00019b 	bne	4f4bd8 <_ZN4Moto10stepPhysicEv+0x7d0>
  4f4568:	ee697a0c 	fmuls	s15, s18, s24
  4f456c:	ee6d6a28 	fmuls	s13, s26, s17
  4f4570:	ee5d7a08 	fmscs	s15, s26, s16
  4f4574:	ee596a8c 	fmscs	s13, s19, s24
  4f4578:	ee677aa7 	fmuls	s15, s15, s15
  4f457c:	ee297a88 	fmuls	s14, s19, s16
  4f4580:	ee467aa6 	fmacs	s15, s13, s13
  4f4584:	ee197a28 	fmscs	s14, s18, s17
  4f4588:	ee477a07 	fmacs	s15, s14, s14
  4f458c:	eef57a40 	fcmpzs	s15
  4f4590:	eef1fa10 	fmstat
  4f4594:	1a0001b1 	bne	4f4c60 <_ZN4Moto10stepPhysicEv+0x858>
  4f4598:	eebd7acc 	ftosizs	s14, s24
  4f459c:	eddf7aa5 	flds	s15, [pc, #660]
  4f45a0:	ee171a10 	fmrs	r1, s14
  4f45a4:	e3510000 	cmp	r1, #0	; 0x0
  4f45a8:	b2611000 	rsblt	r1, r1, #0	; 0x0
  4f45ac:	ee071a10 	fmsr	s14, r1
  4f45b0:	eeb87ac7 	fsitos	s14, s14
  4f45b4:	eeb47ae7 	fcmpes	s14, s15
  4f45b8:	eef1fa10 	fmstat
  4f45bc:	da000007 	ble	4f45e0 <_ZN4Moto10stepPhysicEv+0x1d8>
  4f45c0:	e59422e0 	ldr	r2, [r4, #736]
  4f45c4:	e3a03000 	mov	r3, #0	; 0x0
  4f45c8:	eddf7a9b 	flds	s15, [pc, #620]
  4f45cc:	e5c23034 	strb	r3, [r2, #52]
  4f45d0:	e59422e0 	ldr	r2, [r4, #736]
  4f45d4:	e5c23084 	strb	r3, [r2, #132]
  4f45d8:	ee173a90 	fmrs	r3, s15
  4f45dc:	e58436d4 	str	r3, [r4, #1748]
  4f45e0:	ee3aaa2a 	fadds	s20, s20, s21
  4f45e4:	eddfca9a 	flds	s25, [pc, #616]
  4f45e8:	ee3aaa2c 	fadds	s20, s20, s25
  4f45ec:	eeb4aa6c 	fcmps	s20, s25
  4f45f0:	eef1fa10 	fmstat
  4f45f4:	0ef0aa48 	fcpyseq	s21, s16
  4f45f8:	0eb0aa68 	fcpyseq	s20, s17
  4f45fc:	1a00018c 	bne	4f4c34 <_ZN4Moto10stepPhysicEv+0x82c>
  4f4600:	ee3bba2b 	fadds	s22, s22, s23
  4f4604:	eddfba92 	flds	s23, [pc, #584]
  4f4608:	ee3bba2b 	fadds	s22, s22, s23
  4f460c:	eeb4ba6b 	fcmps	s22, s23
  4f4610:	eef1fa10 	fmstat
  4f4614:	0eb0ba49 	fcpyseq	s22, s18
  4f4618:	1a00017a 	bne	4f4c08 <_ZN4Moto10stepPhysicEv+0x800>
  4f461c:	ee6a7a28 	fmuls	s15, s20, s17
  4f4620:	ee4a7a88 	fmacs	s15, s21, s16
  4f4624:	ee4c7a8c 	fmacs	s15, s25, s24
  4f4628:	eeb77a00 	fconsts	s14, #112
  4f462c:	eef47ac7 	fcmpes	s15, s14
  4f4630:	eef1fa10 	fmstat
  4f4634:	da0000c6 	ble	4f4954 <_ZN4Moto10stepPhysicEv+0x54c>
  4f4638:	ed9f9a85 	flds	s18, [pc, #532]
  4f463c:	ed946a52 	flds	s12, [r4, #328]
  4f4640:	ee667a06 	fmuls	s15, s12, s12
  4f4644:	edd46a51 	flds	s13, [r4, #324]
  4f4648:	ed947a53 	flds	s14, [r4, #332]
  4f464c:	ee467aa6 	fmacs	s15, s13, s13
  4f4650:	ee477a07 	fmacs	s15, s14, s14
  4f4654:	eef57a40 	fcmpzs	s15
  4f4658:	eef1fa10 	fmstat
  4f465c:	0a000007 	beq	4f4680 <_ZN4Moto10stepPhysicEv+0x278>
  4f4660:	e2841e55 	add	r1, r4, #1360	; 0x550
  4f4664:	edd15a00 	flds	s11, [r1]
  4f4668:	eef55ac0 	fcmpezs	s11
  4f466c:	eef1fa10 	fmstat
  4f4670:	5a0000bd 	bpl	4f496c <_ZN4Moto10stepPhysicEv+0x564>
  4f4674:	e5d43834 	ldrb	r3, [r4, #2100]
  4f4678:	e3530000 	cmp	r3, #0	; 0x0
  4f467c:	1a0000ba 	bne	4f496c <_ZN4Moto10stepPhysicEv+0x564>
  4f4680:	eddf9a73 	flds	s19, [pc, #460]
  4f4684:	edc49ab6 	fsts	s19, [r4, #728]
  4f4688:	e59432c4 	ldr	r3, [r4, #708]
  4f468c:	e3530000 	cmp	r3, #0	; 0x0
  4f4690:	0a000019 	beq	4f46fc <_ZN4Moto10stepPhysicEv+0x2f4>
  4f4694:	e59427d0 	ldr	r2, [r4, #2000]
  4f4698:	e3520000 	cmp	r2, #0	; 0x0
  4f469c:	da000016 	ble	4f46fc <_ZN4Moto10stepPhysicEv+0x2f4>
  4f46a0:	e59427dc 	ldr	r2, [r4, #2012]
  4f46a4:	e5920000 	ldr	r0, [r2]
  4f46a8:	e3500000 	cmp	r0, #0	; 0x0
  4f46ac:	0a000012 	beq	4f46fc <_ZN4Moto10stepPhysicEv+0x2f4>
  4f46b0:	e5d42350 	ldrb	r2, [r4, #848]
  4f46b4:	e3520000 	cmp	r2, #0	; 0x0
  4f46b8:	1a00000f 	bne	4f46fc <_ZN4Moto10stepPhysicEv+0x2f4>
  4f46bc:	e3530003 	cmp	r3, #3	; 0x3
  4f46c0:	0a00000d 	beq	4f46fc <_ZN4Moto10stepPhysicEv+0x2f4>
  4f46c4:	eef97a00 	fconsts	s15, #144
  4f46c8:	ee697aa7 	fmuls	s15, s19, s15
  4f46cc:	eeb77a00 	fconsts	s14, #112
  4f46d0:	eef47ac7 	fcmpes	s15, s14
  4f46d4:	eef1fa10 	fmstat
  4f46d8:	cef07a47 	fcpysgt	s15, s14
  4f46dc:	ca000003 	bgt	4f46f0 <_ZN4Moto10stepPhysicEv+0x2e8>
  4f46e0:	eebf7a00 	fconsts	s14, #240
  4f46e4:	eef47a47 	fcmps	s15, s14
  4f46e8:	eef1fa10 	fmstat
  4f46ec:	4ef07a47 	fcpysmi	s15, s14
  4f46f0:	ee171a90 	fmrs	r1, s15
  4f46f4:	e59026ac 	ldr	r2, [r0, #1708]
  4f46f8:	eb020f22 	bl	578388 <_ZN9Character4leanEff>
  4f46fc:	ed9f7a54 	flds	s14, [pc, #336]
  4f4700:	ee687a87 	fmuls	s15, s17, s14
  4f4704:	e5943184 	ldr	r3, [r4, #388]
  4f4708:	e1a00004 	mov	r0, r4
  4f470c:	ed9faa50 	flds	s20, [pc, #320]
  4f4710:	ee487a07 	fmacs	s15, s16, s14
  4f4714:	ed9f8a49 	flds	s16, [pc, #292]
  4f4718:	ee37ca8c 	fadds	s24, s15, s24
  4f471c:	eddf7a48 	flds	s15, [pc, #288]
  4f4720:	eeb4cac7 	fcmpes	s24, s14
  4f4724:	ed937a14 	flds	s14, [r3, #80]
  4f4728:	ee677a27 	fmuls	s15, s14, s15
  4f472c:	eef1fa10 	fmstat
  4f4730:	ee277a88 	fmuls	s14, s15, s16
  4f4734:	edc47ab4 	fsts	s15, [r4, #720]
  4f4738:	ee171a10 	fmrs	r1, s14
  4f473c:	ceb19a49 	fnegsgt	s18, s18
  4f4740:	eb04bede 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4f4744:	edd47ab4 	flds	s15, [r4, #720]
  4f4748:	ee677a88 	fmuls	s15, s15, s16
  4f474c:	eef69a00 	fconsts	s19, #96
  4f4750:	ee678aa9 	fmuls	s17, s15, s19
  4f4754:	ee180a90 	fmrs	r0, s17
  4f4758:	ee299a29 	fmuls	s18, s18, s19
  4f475c:	ebf9f2b9 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f4760:	ee080a10 	fmsr	s16, r0
  4f4764:	ee180a90 	fmrs	r0, s17
  4f4768:	ebf9f1c9 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f476c:	ee687a0a 	fmuls	s15, s16, s20
  4f4770:	ed8d8a13 	fsts	s16, [sp, #76]
  4f4774:	edcd7a12 	fsts	s15, [sp, #72]
  4f4778:	edcd7a11 	fsts	s15, [sp, #68]
  4f477c:	e58d0050 	str	r0, [sp, #80]
  4f4780:	ee190a10 	fmrs	r0, s18
  4f4784:	ebf9f2af 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f4788:	ee080a90 	fmsr	s17, r0
  4f478c:	ee190a10 	fmrs	r0, s18
  4f4790:	ebf9f1bf 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f4794:	ee288a8a 	fmuls	s16, s17, s20
  4f4798:	edd47ab6 	flds	s15, [r4, #728]
  4f479c:	edcd8a0d 	fsts	s17, [sp, #52]
  4f47a0:	ee678aa9 	fmuls	s17, s15, s19
  4f47a4:	ed8d8a0f 	fsts	s16, [sp, #60]
  4f47a8:	ed8d8a0e 	fsts	s16, [sp, #56]
  4f47ac:	e58d0040 	str	r0, [sp, #64]
  4f47b0:	ee180a90 	fmrs	r0, s17
  4f47b4:	ebf9f2a3 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f47b8:	ee090a10 	fmsr	s18, r0
  4f47bc:	ee180a90 	fmrs	r0, s17
  4f47c0:	ebf9f1b3 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f47c4:	ee298a0a 	fmuls	s16, s18, s20
  4f47c8:	e5946024 	ldr	r6, [r4, #36]
  4f47cc:	ed8d9a0a 	fsts	s18, [sp, #40]
  4f47d0:	e3560000 	cmp	r6, #0	; 0x0
  4f47d4:	ed8d8a0b 	fsts	s16, [sp, #44]
  4f47d8:	ed8d8a09 	fsts	s16, [sp, #36]
  4f47dc:	e58d0030 	str	r0, [sp, #48]
  4f47e0:	0a00019a 	beq	4f4e50 <_ZN4Moto10stepPhysicEv+0xa48>
  4f47e4:	e5963000 	ldr	r3, [r6]
  4f47e8:	e28d8014 	add	r8, sp, #20	; 0x14
  4f47ec:	e1a00008 	mov	r0, r8
  4f47f0:	e28d1044 	add	r1, sp, #68	; 0x44
  4f47f4:	e28d2034 	add	r2, sp, #52	; 0x34
  4f47f8:	e28d7004 	add	r7, sp, #4	; 0x4
  4f47fc:	e593a0a0 	ldr	sl, [r3, #160]
  4f4800:	ebfeba43 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4f4804:	e1a01008 	mov	r1, r8
  4f4808:	e28d2024 	add	r2, sp, #36	; 0x24
  4f480c:	e1a00007 	mov	r0, r7
  4f4810:	ebfeba3f 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4f4814:	e1a00006 	mov	r0, r6
  4f4818:	e1a01007 	mov	r1, r7
  4f481c:	e12fff3a 	blx	sl
  4f4820:	e5943024 	ldr	r3, [r4, #36]
  4f4824:	e3530000 	cmp	r3, #0	; 0x0
  4f4828:	0a000192 	beq	4f4e78 <_ZN4Moto10stepPhysicEv+0xa70>
  4f482c:	ea00000c 	b	4f4864 <_ZN4Moto10stepPhysicEv+0x45c>
  4f4830:	42c80000 	.word	0x42c80000
  4f4834:	248d3132 	.word	0x248d3132
  4f4838:	3f733333 	.word	0x3f733333
  4f483c:	447a0000 	.word	0x447a0000
  4f4840:	3c8efa35 	.word	0x3c8efa35
  4f4844:	42652ee0 	.word	0x42652ee0
  4f4848:	00991080 	.word	0x00991080
  4f484c:	00003748 	.word	0x00003748
  4f4850:	42c80000 	.word	0x42c80000
  4f4854:	00000000 	.word	0x00000000
  4f4858:	3c23d70a 	.word	0x3c23d70a
  4f485c:	3f860a92 	.word	0x3f860a92
  4f4860:	00000000 	.word	0x00000000
  4f4864:	e28d606c 	add	r6, sp, #108	; 0x6c
  4f4868:	e1a00003 	mov	r0, r3
  4f486c:	e1a01006 	mov	r1, r6
  4f4870:	e5933000 	ldr	r3, [r3]
  4f4874:	e1a0e00f 	mov	lr, pc
  4f4878:	e593f0a8 	ldr	pc, [r3, #168]
  4f487c:	e5940024 	ldr	r0, [r4, #36]
  4f4880:	e3500000 	cmp	r0, #0	; 0x0
  4f4884:	0a000153 	beq	4f4dd8 <_ZN4Moto10stepPhysicEv+0x9d0>
  4f4888:	e3a01000 	mov	r1, #0	; 0x0
  4f488c:	eb06911b 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4f4890:	e59437d0 	ldr	r3, [r4, #2000]
  4f4894:	e3530000 	cmp	r3, #0	; 0x0
  4f4898:	da000006 	ble	4f48b8 <_ZN4Moto10stepPhysicEv+0x4b0>
  4f489c:	e51f8058 	ldr	r8, [pc, #-88]	; 4f484c <_ZN4Moto10stepPhysicEv+0x444>
  4f48a0:	e59437dc 	ldr	r3, [r4, #2012]
  4f48a4:	e7957008 	ldr	r7, [r5, r8]
  4f48a8:	e5930000 	ldr	r0, [r3]
  4f48ac:	e5973000 	ldr	r3, [r7]
  4f48b0:	e1500003 	cmp	r0, r3
  4f48b4:	0a00011a 	beq	4f4d24 <_ZN4Moto10stepPhysicEv+0x91c>
  4f48b8:	ed9d7a1c 	flds	s14, [sp, #112]
  4f48bc:	eddd7a1d 	flds	s15, [sp, #116]
  4f48c0:	eddd6a1b 	flds	s13, [sp, #108]
  4f48c4:	e28d0060 	add	r0, sp, #96	; 0x60
  4f48c8:	ee163a90 	fmrs	r3, s13
  4f48cc:	e1a01004 	mov	r1, r4
  4f48d0:	e58435bc 	str	r3, [r4, #1468]
  4f48d4:	ee173a10 	fmrs	r3, s14
  4f48d8:	e58435c0 	str	r3, [r4, #1472]
  4f48dc:	ee173a90 	fmrs	r3, s15
  4f48e0:	e58435c4 	str	r3, [r4, #1476]
  4f48e4:	e5943000 	ldr	r3, [r4]
  4f48e8:	e5945184 	ldr	r5, [r4, #388]
  4f48ec:	e1a0e00f 	mov	lr, pc
  4f48f0:	e593f06c 	ldr	pc, [r3, #108]
  4f48f4:	e5943024 	ldr	r3, [r4, #36]
  4f48f8:	ed5f7a2c 	flds	s15, [pc, #-176]
  4f48fc:	ed9d7a1a 	flds	s14, [sp, #104]
  4f4900:	ee878a27 	fdivs	s16, s14, s15
  4f4904:	e3530000 	cmp	r3, #0	; 0x0
  4f4908:	0a000146 	beq	4f4e28 <_ZN4Moto10stepPhysicEv+0xa20>
  4f490c:	e1a00003 	mov	r0, r3
  4f4910:	e5933000 	ldr	r3, [r3]
  4f4914:	e1a0e00f 	mov	lr, pc
  4f4918:	e593f050 	ldr	pc, [r3, #80]
  4f491c:	ee181a10 	fmrs	r1, s16
  4f4920:	e28d2054 	add	r2, sp, #84	; 0x54
  4f4924:	e1a03000 	mov	r3, r0
  4f4928:	e1a00005 	mov	r0, r5
  4f492c:	edd36a08 	flds	s13, [r3, #32]
  4f4930:	ed937a09 	flds	s14, [r3, #36]
  4f4934:	edd37a0a 	flds	s15, [r3, #40]
  4f4938:	edcd6a15 	fsts	s13, [sp, #84]
  4f493c:	ed8d7a16 	fsts	s14, [sp, #88]
  4f4940:	edcd7a17 	fsts	s15, [sp, #92]
  4f4944:	eb11d567 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f4948:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4f494c:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  4f4950:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4f4954:	eebf7a00 	fconsts	s14, #240
  4f4958:	eef47ac7 	fcmpes	s15, s14
  4f495c:	eef1fa10 	fmstat
  4f4960:	5a00007e 	bpl	4f4b60 <_ZN4Moto10stepPhysicEv+0x758>
  4f4964:	ed1f9a44 	flds	s18, [pc, #-272]
  4f4968:	eaffff33 	b	4f463c <_ZN4Moto10stepPhysicEv+0x234>
  4f496c:	e5d43350 	ldrb	r3, [r4, #848]
  4f4970:	e3530000 	cmp	r3, #0	; 0x0
  4f4974:	1affff41 	bne	4f4680 <_ZN4Moto10stepPhysicEv+0x278>
  4f4978:	edd45a3d 	flds	s11, [r4, #244]
  4f497c:	ed945a26 	flds	s10, [r4, #152]
  4f4980:	eec5aa25 	fdivs	s21, s10, s11
  4f4984:	eef75a00 	fconsts	s11, #112
  4f4988:	eef4aae5 	fcmpes	s21, s11
  4f498c:	eef1fa10 	fmstat
  4f4990:	ca000003 	bgt	4f49a4 <_ZN4Moto10stepPhysicEv+0x59c>
  4f4994:	eef5aac0 	fcmpezs	s21
  4f4998:	ed5f5a53 	flds	s11, [pc, #-332]
  4f499c:	eef1fa10 	fmstat
  4f49a0:	5ef05a6a 	fcpyspl	s11, s21
  4f49a4:	ee669a29 	fmuls	s19, s12, s19
  4f49a8:	e59437d0 	ldr	r3, [r4, #2000]
  4f49ac:	ee469a8b 	fmacs	s19, s13, s22
  4f49b0:	eeb76a00 	fconsts	s12, #112
  4f49b4:	ee479a2b 	fmacs	s19, s14, s23
  4f49b8:	eef56a00 	fconsts	s13, #80
  4f49bc:	ee366a65 	fsubs	s12, s12, s11
  4f49c0:	ee26aa26 	fmuls	s20, s12, s13
  4f49c4:	ed5f6a5d 	flds	s13, [pc, #-372]
  4f49c8:	eef47ae6 	fcmpes	s15, s13
  4f49cc:	eef1fa10 	fmstat
  4f49d0:	ce297aa9 	fmulsgt	s14, s19, s19
  4f49d4:	dd1fba5f 	fldsle	s22, [pc, #-380]
  4f49d8:	eef66a08 	fconsts	s13, #104
  4f49dc:	ce87ba27 	fdivsgt	s22, s14, s15
  4f49e0:	e3530000 	cmp	r3, #0	; 0x0
  4f49e4:	ee05aaa6 	fmacs	s20, s11, s13
  4f49e8:	da000007 	ble	4f4a0c <_ZN4Moto10stepPhysicEv+0x604>
  4f49ec:	e59427dc 	ldr	r2, [r4, #2012]
  4f49f0:	e5920000 	ldr	r0, [r2]
  4f49f4:	e3500000 	cmp	r0, #0	; 0x0
  4f49f8:	0a000003 	beq	4f4a0c <_ZN4Moto10stepPhysicEv+0x604>
  4f49fc:	eb01d8c0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f4a00:	e59437d0 	ldr	r3, [r4, #2000]
  4f4a04:	e3500000 	cmp	r0, #0	; 0x0
  4f4a08:	1ef7aa00 	fconstsne	s21, #112
  4f4a0c:	eef77a00 	fconsts	s15, #112
  4f4a10:	e5d4250c 	ldrb	r2, [r4, #1292]
  4f4a14:	e2841e82 	add	r1, r4, #2080	; 0x820
  4f4a18:	ed916a00 	flds	s12, [r1]
  4f4a1c:	eebf7a00 	fconsts	s14, #240
  4f4a20:	eef59ac0 	fcmpezs	s19
  4f4a24:	ee775acb 	fsubs	s11, s15, s22
  4f4a28:	eef1fa10 	fmstat
  4f4a2c:	bef06a47 	fcpyslt	s13, s14
  4f4a30:	aef06a67 	fcpysge	s13, s15
  4f4a34:	e3520000 	cmp	r2, #0	; 0x0
  4f4a38:	1ef07a47 	fcpysne	s15, s14
  4f4a3c:	ee677aa5 	fmuls	s15, s15, s11
  4f4a40:	ee777aa7 	fadds	s15, s15, s15
  4f4a44:	ee677a86 	fmuls	s15, s15, s12
  4f4a48:	ee677aaa 	fmuls	s15, s15, s21
  4f4a4c:	eeb77a04 	fconsts	s14, #116
  4f4a50:	ee266a8b 	fmuls	s12, s13, s22
  4f4a54:	eef76a08 	fconsts	s13, #120
  4f4a58:	eef47ac7 	fcmpes	s15, s14
  4f4a5c:	ee66aa26 	fmuls	s21, s12, s13
  4f4a60:	eef1fa10 	fmstat
  4f4a64:	cef07a47 	fcpysgt	s15, s14
  4f4a68:	ca000003 	bgt	4f4a7c <_ZN4Moto10stepPhysicEv+0x674>
  4f4a6c:	eebf7a04 	fconsts	s14, #244
  4f4a70:	eef47a47 	fcmps	s15, s14
  4f4a74:	eef1fa10 	fmstat
  4f4a78:	4ef07a47 	fcpysmi	s15, s14
  4f4a7c:	ee7aaaa7 	fadds	s21, s21, s15
  4f4a80:	e3530000 	cmp	r3, #0	; 0x0
  4f4a84:	edd49ab6 	flds	s19, [r4, #728]
  4f4a88:	ee3abae9 	fsubs	s22, s21, s19
  4f4a8c:	da000014 	ble	4f4ae4 <_ZN4Moto10stepPhysicEv+0x6dc>
  4f4a90:	e59437dc 	ldr	r3, [r4, #2012]
  4f4a94:	e5930000 	ldr	r0, [r3]
  4f4a98:	e3500000 	cmp	r0, #0	; 0x0
  4f4a9c:	0a000010 	beq	4f4ae4 <_ZN4Moto10stepPhysicEv+0x6dc>
  4f4aa0:	eb01d897 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f4aa4:	e3500000 	cmp	r0, #0	; 0x0
  4f4aa8:	0a0000fc 	beq	4f4ea0 <_ZN4Moto10stepPhysicEv+0xa98>
  4f4aac:	eefd9ae9 	ftosizs	s19, s19
  4f4ab0:	eefdaaea 	ftosizs	s21, s21
  4f4ab4:	ee192a90 	fmrs	r2, s19
  4f4ab8:	e3520000 	cmp	r2, #0	; 0x0
  4f4abc:	b2622000 	rsblt	r2, r2, #0	; 0x0
  4f4ac0:	ee1a3a90 	fmrs	r3, s21
  4f4ac4:	e3530000 	cmp	r3, #0	; 0x0
  4f4ac8:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4f4acc:	e0633002 	rsb	r3, r3, r2
  4f4ad0:	e3530000 	cmp	r3, #0	; 0x0
  4f4ad4:	da0000f1 	ble	4f4ea0 <_ZN4Moto10stepPhysicEv+0xa98>
  4f4ad8:	eef57a00 	fconsts	s15, #80
  4f4adc:	edd49ab6 	flds	s19, [r4, #728]
  4f4ae0:	ee2aaa27 	fmuls	s20, s20, s15
  4f4ae4:	ee8b7a0a 	fdivs	s14, s22, s20
  4f4ae8:	e2843e81 	add	r3, r4, #2064	; 0x810
  4f4aec:	e283300c 	add	r3, r3, #12	; 0xc
  4f4af0:	edd37a00 	flds	s15, [r3]
  4f4af4:	ee479a27 	fmacs	s19, s14, s15
  4f4af8:	eef77a00 	fconsts	s15, #112
  4f4afc:	eef49ae7 	fcmpes	s19, s15
  4f4b00:	eef1fa10 	fmstat
  4f4b04:	cef09a67 	fcpysgt	s19, s15
  4f4b08:	ca000003 	bgt	4f4b1c <_ZN4Moto10stepPhysicEv+0x714>
  4f4b0c:	eeff7a00 	fconsts	s15, #240
  4f4b10:	eef49a67 	fcmps	s19, s15
  4f4b14:	eef1fa10 	fmstat
  4f4b18:	4ef09a67 	fcpysmi	s19, s15
  4f4b1c:	eef27a04 	fconsts	s15, #36
  4f4b20:	ed947a26 	flds	s14, [r4, #152]
  4f4b24:	edc49ab6 	fsts	s19, [r4, #728]
  4f4b28:	eeb47ae7 	fcmpes	s14, s15
  4f4b2c:	eef1fa10 	fmstat
  4f4b30:	5afffed4 	bpl	4f4688 <_ZN4Moto10stepPhysicEv+0x280>
  4f4b34:	ee876a27 	fdivs	s12, s14, s15
  4f4b38:	eeb76ac6 	fcvtds	d6, s12
  4f4b3c:	eeb17bc6 	fsqrtd	d7, d6
  4f4b40:	eeb47b47 	fcmpd	d7, d7
  4f4b44:	eef1fa10 	fmstat
  4f4b48:	1a0000d6 	bne	4f4ea8 <_ZN4Moto10stepPhysicEv+0xaa0>
  4f4b4c:	eeb77bc7 	fcvtsd	s14, d7
  4f4b50:	edd47ab6 	flds	s15, [r4, #728]
  4f4b54:	ee679a27 	fmuls	s19, s14, s15
  4f4b58:	edc49ab6 	fsts	s19, [r4, #728]
  4f4b5c:	eafffec9 	b	4f4688 <_ZN4Moto10stepPhysicEv+0x280>
  4f4b60:	ee170a90 	fmrs	r0, s15
  4f4b64:	ebf9efda 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4f4b68:	ed5f7ac5 	flds	s15, [pc, #-788]
  4f4b6c:	ee090a10 	fmsr	s18, r0
  4f4b70:	eeb49ae7 	fcmpes	s18, s15
  4f4b74:	eef1fa10 	fmstat
  4f4b78:	caffff79 	bgt	4f4964 <_ZN4Moto10stepPhysicEv+0x55c>
  4f4b7c:	eeb59a40 	fcmpzs	s18
  4f4b80:	ed5f7aca 	flds	s15, [pc, #-808]
  4f4b84:	eef1fa10 	fmstat
  4f4b88:	4eb09a67 	fcpysmi	s18, s15
  4f4b8c:	eafffeaa 	b	4f463c <_ZN4Moto10stepPhysicEv+0x234>
  4f4b90:	eeb17ae7 	fsqrts	s14, s15
  4f4b94:	eeb47a47 	fcmps	s14, s14
  4f4b98:	eef1fa10 	fmstat
  4f4b9c:	1a000055 	bne	4f4cf8 <_ZN4Moto10stepPhysicEv+0x8f0>
  4f4ba0:	eef77a00 	fconsts	s15, #112
  4f4ba4:	eec77a87 	fdivs	s15, s15, s14
  4f4ba8:	ee288a27 	fmuls	s16, s16, s15
  4f4bac:	ee688aa7 	fmuls	s17, s17, s15
  4f4bb0:	ee2dca27 	fmuls	s24, s26, s15
  4f4bb4:	ee28aa08 	fmuls	s20, s16, s16
  4f4bb8:	ee68aaa8 	fmuls	s21, s17, s17
  4f4bbc:	ee29ba09 	fmuls	s22, s18, s18
  4f4bc0:	ee69baa9 	fmuls	s23, s19, s19
  4f4bc4:	ee7b7a2b 	fadds	s15, s22, s23
  4f4bc8:	ee7ccaa7 	fadds	s25, s25, s15
  4f4bcc:	eef5ca40 	fcmpzs	s25
  4f4bd0:	eef1fa10 	fmstat
  4f4bd4:	0afffe63 	beq	4f4568 <_ZN4Moto10stepPhysicEv+0x160>
  4f4bd8:	eef17aec 	fsqrts	s15, s25
  4f4bdc:	eef47a67 	fcmps	s15, s15
  4f4be0:	eef1fa10 	fmstat
  4f4be4:	1a000024 	bne	4f4c7c <_ZN4Moto10stepPhysicEv+0x874>
  4f4be8:	eeb77a00 	fconsts	s14, #112
  4f4bec:	eec77a27 	fdivs	s15, s14, s15
  4f4bf0:	ee299a27 	fmuls	s18, s18, s15
  4f4bf4:	ee699aa7 	fmuls	s19, s19, s15
  4f4bf8:	ee2dda27 	fmuls	s26, s26, s15
  4f4bfc:	ee29ba09 	fmuls	s22, s18, s18
  4f4c00:	ee69baa9 	fmuls	s23, s19, s19
  4f4c04:	eafffe57 	b	4f4568 <_ZN4Moto10stepPhysicEv+0x160>
  4f4c08:	eef17acb 	fsqrts	s15, s22
  4f4c0c:	eef47a67 	fcmps	s15, s15
  4f4c10:	eef1fa10 	fmstat
  4f4c14:	1a00002d 	bne	4f4cd0 <_ZN4Moto10stepPhysicEv+0x8c8>
  4f4c18:	eeb77a00 	fconsts	s14, #112
  4f4c1c:	eec77a27 	fdivs	s15, s14, s15
  4f4c20:	ed1f7af2 	flds	s14, [pc, #-968]
  4f4c24:	ee27ba89 	fmuls	s22, s15, s18
  4f4c28:	ee67ba87 	fmuls	s23, s15, s14
  4f4c2c:	ee679aa9 	fmuls	s19, s15, s19
  4f4c30:	eafffe79 	b	4f461c <_ZN4Moto10stepPhysicEv+0x214>
  4f4c34:	eef17aca 	fsqrts	s15, s20
  4f4c38:	eef47a67 	fcmps	s15, s15
  4f4c3c:	eef1fa10 	fmstat
  4f4c40:	1a000018 	bne	4f4ca8 <_ZN4Moto10stepPhysicEv+0x8a0>
  4f4c44:	eeb77a00 	fconsts	s14, #112
  4f4c48:	eec77a27 	fdivs	s15, s14, s15
  4f4c4c:	ed9f7a99 	flds	s14, [pc, #612]
  4f4c50:	ee67aa88 	fmuls	s21, s15, s16
  4f4c54:	ee67ca87 	fmuls	s25, s15, s14
  4f4c58:	ee27aaa8 	fmuls	s20, s15, s17
  4f4c5c:	eafffe67 	b	4f4600 <_ZN4Moto10stepPhysicEv+0x1f8>
  4f4c60:	eeb17ae7 	fsqrts	s14, s15
  4f4c64:	eeb47a47 	fcmps	s14, s14
  4f4c68:	eef1fa10 	fmstat
  4f4c6c:	0afffe49 	beq	4f4598 <_ZN4Moto10stepPhysicEv+0x190>
  4f4c70:	ee170a90 	fmrs	r0, s15
  4f4c74:	ebf9eeeb 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f4c78:	eafffe46 	b	4f4598 <_ZN4Moto10stepPhysicEv+0x190>
  4f4c7c:	ee1c0a90 	fmrs	r0, s25
  4f4c80:	ebf9eee8 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f4c84:	eeb77a00 	fconsts	s14, #112
  4f4c88:	ee070a90 	fmsr	s15, r0
  4f4c8c:	eec77a27 	fdivs	s15, s14, s15
  4f4c90:	ee299a27 	fmuls	s18, s18, s15
  4f4c94:	ee699aa7 	fmuls	s19, s19, s15
  4f4c98:	ee2dda27 	fmuls	s26, s26, s15
  4f4c9c:	ee29ba09 	fmuls	s22, s18, s18
  4f4ca0:	ee69baa9 	fmuls	s23, s19, s19
  4f4ca4:	eafffe2f 	b	4f4568 <_ZN4Moto10stepPhysicEv+0x160>
  4f4ca8:	ee1a0a10 	fmrs	r0, s20
  4f4cac:	ebf9eedd 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f4cb0:	eeb77a00 	fconsts	s14, #112
  4f4cb4:	ee070a90 	fmsr	s15, r0
  4f4cb8:	eec77a27 	fdivs	s15, s14, s15
  4f4cbc:	ed9f7a7d 	flds	s14, [pc, #500]
  4f4cc0:	ee67aa88 	fmuls	s21, s15, s16
  4f4cc4:	ee67ca87 	fmuls	s25, s15, s14
  4f4cc8:	ee27aaa8 	fmuls	s20, s15, s17
  4f4ccc:	eafffe4b 	b	4f4600 <_ZN4Moto10stepPhysicEv+0x1f8>
  4f4cd0:	ee1b0a10 	fmrs	r0, s22
  4f4cd4:	ebf9eed3 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f4cd8:	eeb77a00 	fconsts	s14, #112
  4f4cdc:	ee070a90 	fmsr	s15, r0
  4f4ce0:	eec77a27 	fdivs	s15, s14, s15
  4f4ce4:	ed9f7a73 	flds	s14, [pc, #460]
  4f4ce8:	ee27ba89 	fmuls	s22, s15, s18
  4f4cec:	ee67ba87 	fmuls	s23, s15, s14
  4f4cf0:	ee679aa9 	fmuls	s19, s15, s19
  4f4cf4:	eafffe48 	b	4f461c <_ZN4Moto10stepPhysicEv+0x214>
  4f4cf8:	ee170a90 	fmrs	r0, s15
  4f4cfc:	ebf9eec9 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f4d00:	eef77a00 	fconsts	s15, #112
  4f4d04:	ee070a10 	fmsr	s14, r0
  4f4d08:	eec77a87 	fdivs	s15, s15, s14
  4f4d0c:	ee288a27 	fmuls	s16, s16, s15
  4f4d10:	ee688aa7 	fmuls	s17, s17, s15
  4f4d14:	ee2dca27 	fmuls	s24, s26, s15
  4f4d18:	ee28aa08 	fmuls	s20, s16, s16
  4f4d1c:	ee68aaa8 	fmuls	s21, s17, s17
  4f4d20:	eaffffa5 	b	4f4bbc <_ZN4Moto10stepPhysicEv+0x7b4>
  4f4d24:	e2841d17 	add	r1, r4, #1472	; 0x5c0
  4f4d28:	eddd6a1c 	flds	s13, [sp, #112]
  4f4d2c:	edd17a00 	flds	s15, [r1]
  4f4d30:	ee766ae7 	fsubs	s13, s13, s15
  4f4d34:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  4f4d38:	e2841d17 	add	r1, r4, #1472	; 0x5c0
  4f4d3c:	e283300c 	add	r3, r3, #12	; 0xc
  4f4d40:	ed937a00 	flds	s14, [r3]
  4f4d44:	e2811004 	add	r1, r1, #4	; 0x4
  4f4d48:	edd17a00 	flds	s15, [r1]
  4f4d4c:	e3a02001 	mov	r2, #1	; 0x1
  4f4d50:	ee668aa6 	fmuls	s17, s13, s13
  4f4d54:	eddd6a1b 	flds	s13, [sp, #108]
  4f4d58:	ee367ac7 	fsubs	s14, s13, s14
  4f4d5c:	ee478a07 	fmacs	s17, s14, s14
  4f4d60:	ed9d7a1d 	flds	s14, [sp, #116]
  4f4d64:	ee777a67 	fsubs	s15, s14, s15
  4f4d68:	ee478aa7 	fmacs	s17, s15, s15
  4f4d6c:	eef18ae8 	fsqrts	s17, s17
  4f4d70:	ee181a90 	fmrs	r1, s17
  4f4d74:	ebff01eb 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4f4d78:	ed947a40 	flds	s14, [r4, #256]
  4f4d7c:	eddf7a4e 	flds	s15, [pc, #312]
  4f4d80:	eeb47ae7 	fcmpes	s14, s15
  4f4d84:	eef1fa10 	fmstat
  4f4d88:	da000002 	ble	4f4d98 <_ZN4Moto10stepPhysicEv+0x990>
  4f4d8c:	e5970000 	ldr	r0, [r7]
  4f4d90:	ee181a90 	fmrs	r1, s17
  4f4d94:	ebff0230 	bl	4b565c <_ZN6Player23addCurrentDriftDistanceEf>
  4f4d98:	e5d435c9 	ldrb	r3, [r4, #1481]
  4f4d9c:	e3530000 	cmp	r3, #0	; 0x0
  4f4da0:	0afffec4 	beq	4f48b8 <_ZN4Moto10stepPhysicEv+0x4b0>
  4f4da4:	e1a01006 	mov	r1, r6
  4f4da8:	e594002c 	ldr	r0, [r4, #44]
  4f4dac:	ed9d8a1d 	flds	s16, [sp, #116]
  4f4db0:	ebfb89c7 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4f4db4:	ee070a10 	fmsr	s14, r0
  4f4db8:	eeb48a47 	fcmps	s16, s14
  4f4dbc:	eef1fa10 	fmstat
  4f4dc0:	dafffebc 	ble	4f48b8 <_ZN4Moto10stepPhysicEv+0x4b0>
  4f4dc4:	e7953008 	ldr	r3, [r5, r8]
  4f4dc8:	ee181a90 	fmrs	r1, s17
  4f4dcc:	e5930000 	ldr	r0, [r3]
  4f4dd0:	ebff02ab 	bl	4b5884 <_ZN6Player22addCurrentJumpDistanceEf>
  4f4dd4:	eafffeb7 	b	4f48b8 <_ZN4Moto10stepPhysicEv+0x4b0>
  4f4dd8:	e59f00e0 	ldr	r0, [pc, #224]	; 4f4ec0 <_ZN4Moto10stepPhysicEv+0xab8>
  4f4ddc:	e3a010a6 	mov	r1, #166	; 0xa6
  4f4de0:	e59f20dc 	ldr	r2, [pc, #220]	; 4f4ec4 <_ZN4Moto10stepPhysicEv+0xabc>
  4f4de4:	e59f30dc 	ldr	r3, [pc, #220]	; 4f4ec8 <_ZN4Moto10stepPhysicEv+0xac0>
  4f4de8:	e08f0000 	add	r0, pc, r0
  4f4dec:	e08f2002 	add	r2, pc, r2
  4f4df0:	e08f3003 	add	r3, pc, r3
  4f4df4:	ebf9f161 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f4df8:	e5940024 	ldr	r0, [r4, #36]
  4f4dfc:	eafffea1 	b	4f4888 <_ZN4Moto10stepPhysicEv+0x480>
  4f4e00:	e59f00c4 	ldr	r0, [pc, #196]	; 4f4ecc <_ZN4Moto10stepPhysicEv+0xac4>
  4f4e04:	e3a010a6 	mov	r1, #166	; 0xa6
  4f4e08:	e59f20c0 	ldr	r2, [pc, #192]	; 4f4ed0 <_ZN4Moto10stepPhysicEv+0xac8>
  4f4e0c:	e59f30c0 	ldr	r3, [pc, #192]	; 4f4ed4 <_ZN4Moto10stepPhysicEv+0xacc>
  4f4e10:	e08f0000 	add	r0, pc, r0
  4f4e14:	e08f2002 	add	r2, pc, r2
  4f4e18:	e08f3003 	add	r3, pc, r3
  4f4e1c:	ebf9f157 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f4e20:	e5943024 	ldr	r3, [r4, #36]
  4f4e24:	eafffd80 	b	4f442c <_ZN4Moto10stepPhysicEv+0x24>
  4f4e28:	e59f00a8 	ldr	r0, [pc, #168]	; 4f4ed8 <_ZN4Moto10stepPhysicEv+0xad0>
  4f4e2c:	e3a010a6 	mov	r1, #166	; 0xa6
  4f4e30:	e59f20a4 	ldr	r2, [pc, #164]	; 4f4edc <_ZN4Moto10stepPhysicEv+0xad4>
  4f4e34:	e59f30a4 	ldr	r3, [pc, #164]	; 4f4ee0 <_ZN4Moto10stepPhysicEv+0xad8>
  4f4e38:	e08f0000 	add	r0, pc, r0
  4f4e3c:	e08f2002 	add	r2, pc, r2
  4f4e40:	e08f3003 	add	r3, pc, r3
  4f4e44:	ebf9f14d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f4e48:	e5943024 	ldr	r3, [r4, #36]
  4f4e4c:	eafffeae 	b	4f490c <_ZN4Moto10stepPhysicEv+0x504>
  4f4e50:	e59f008c 	ldr	r0, [pc, #140]	; 4f4ee4 <_ZN4Moto10stepPhysicEv+0xadc>
  4f4e54:	e3a010a6 	mov	r1, #166	; 0xa6
  4f4e58:	e59f2088 	ldr	r2, [pc, #136]	; 4f4ee8 <_ZN4Moto10stepPhysicEv+0xae0>
  4f4e5c:	e59f3088 	ldr	r3, [pc, #136]	; 4f4eec <_ZN4Moto10stepPhysicEv+0xae4>
  4f4e60:	e08f0000 	add	r0, pc, r0
  4f4e64:	e08f2002 	add	r2, pc, r2
  4f4e68:	e08f3003 	add	r3, pc, r3
  4f4e6c:	ebf9f143 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f4e70:	e5946024 	ldr	r6, [r4, #36]
  4f4e74:	eafffe5a 	b	4f47e4 <_ZN4Moto10stepPhysicEv+0x3dc>
  4f4e78:	e59f0070 	ldr	r0, [pc, #112]	; 4f4ef0 <_ZN4Moto10stepPhysicEv+0xae8>
  4f4e7c:	e3a010a6 	mov	r1, #166	; 0xa6
  4f4e80:	e59f206c 	ldr	r2, [pc, #108]	; 4f4ef4 <_ZN4Moto10stepPhysicEv+0xaec>
  4f4e84:	e59f306c 	ldr	r3, [pc, #108]	; 4f4ef8 <_ZN4Moto10stepPhysicEv+0xaf0>
  4f4e88:	e08f0000 	add	r0, pc, r0
  4f4e8c:	e08f2002 	add	r2, pc, r2
  4f4e90:	e08f3003 	add	r3, pc, r3
  4f4e94:	ebf9f139 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f4e98:	e5943024 	ldr	r3, [r4, #36]
  4f4e9c:	eafffe70 	b	4f4864 <_ZN4Moto10stepPhysicEv+0x45c>
  4f4ea0:	edd49ab6 	flds	s19, [r4, #728]
  4f4ea4:	eaffff0e 	b	4f4ae4 <_ZN4Moto10stepPhysicEv+0x6dc>
  4f4ea8:	ec510b16 	vmov	r0, r1, d6
  4f4eac:	ebf9ee8d 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4f4eb0:	ec410b17 	vmov	d7, r0, r1
  4f4eb4:	eaffff24 	b	4f4b4c <_ZN4Moto10stepPhysicEv+0x744>
  4f4eb8:	00000000 	.word	0x00000000
  4f4ebc:	3f19999a 	.word	0x3f19999a
  4f4ec0:	00834fac 	.word	0x00834fac
  4f4ec4:	0084fc94 	.word	0x0084fc94
  4f4ec8:	00834fe0 	.word	0x00834fe0
  4f4ecc:	00834f84 	.word	0x00834f84
  4f4ed0:	0084fc6c 	.word	0x0084fc6c
  4f4ed4:	00834fb8 	.word	0x00834fb8
  4f4ed8:	00834f5c 	.word	0x00834f5c
  4f4edc:	0084fc44 	.word	0x0084fc44
  4f4ee0:	00834f90 	.word	0x00834f90
  4f4ee4:	00834f34 	.word	0x00834f34
  4f4ee8:	0084fc1c 	.word	0x0084fc1c
  4f4eec:	00834f68 	.word	0x00834f68
  4f4ef0:	00834f0c 	.word	0x00834f0c
  4f4ef4:	0084fbf4 	.word	0x0084fbf4
  4f4ef8:	00834f40 	.word	0x00834f40
