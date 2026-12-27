/* _ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE
 * CCustomCuller::cullStart(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10737
 * Address: 0x0046645c  Size: 0xc1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 10737
 * Status: analysis listing
 */

0046645c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE>:
  46645c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  466460:	e59110d8 	ldr	r1, [r1, #216]
  466464:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  466468:	e1a07000 	mov	r7, r0
  46646c:	e58d102c 	str	r1, [sp, #44]
  466470:	e59d202c 	ldr	r2, [sp, #44]
  466474:	e59f1bac 	ldr	r1, [pc, #2988]	; 467028 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbcc>
  466478:	e3520000 	cmp	r2, #0	; 0x0
  46647c:	e08f1001 	add	r1, pc, r1
  466480:	e58d1040 	str	r1, [sp, #64]
  466484:	0a000151 	beq	4669d0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x574>
  466488:	e5923000 	ldr	r3, [r2]
  46648c:	e3a01001 	mov	r1, #1	; 0x1
  466490:	e513000c 	ldr	r0, [r3, #-12]
  466494:	e2800004 	add	r0, r0, #4	; 0x4
  466498:	e0820000 	add	r0, r2, r0
  46649c:	ebfc81e7 	bl	386c40 <__aeabi_uwrite8+0x610>
  4664a0:	ebfe1ea6 	bl	3edf40 <_Z23getCurrentStreamingAlgov>
  4664a4:	e59dc02c 	ldr	ip, [sp, #44]
  4664a8:	e1a0000c 	mov	r0, ip
  4664ac:	e59c3000 	ldr	r3, [ip]
  4664b0:	e1a0e00f 	mov	lr, pc
  4664b4:	e593f13c 	ldr	pc, [r3, #316]
  4664b8:	e58d004c 	str	r0, [sp, #76]
  4664bc:	ebfe1e9f 	bl	3edf40 <_Z23getCurrentStreamingAlgov>
  4664c0:	e3500000 	cmp	r0, #0	; 0x0
  4664c4:	e5870018 	str	r0, [r7, #24]
  4664c8:	0a0002d0 	beq	467010 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbb4>
  4664cc:	ebfe1ea7 	bl	3edf70 <_Z26getCurrentLodStreamingAlgov>
  4664d0:	e587001c 	str	r0, [r7, #28]
  4664d4:	ebfe1eb3 	bl	3edfa8 <_Z27getCurrentStreamedBatchMeshv>
  4664d8:	e1a03000 	mov	r3, r0
  4664dc:	e2800f83 	add	r0, r0, #524	; 0x20c
  4664e0:	e5873020 	str	r3, [r7, #32]
  4664e4:	eb125356 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4664e8:	e5970020 	ldr	r0, [r7, #32]
  4664ec:	ebfe6bbe 	bl	4013ec <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE12flushSubDataEv>
  4664f0:	e5970018 	ldr	r0, [r7, #24]
  4664f4:	ebfe5146 	bl	3faa14 <_ZN6glitch5scene21CRegularGridStreamingItE4lockEv>
  4664f8:	e5971018 	ldr	r1, [r7, #24]
  4664fc:	e5973058 	ldr	r3, [r7, #88]
  466500:	e5972054 	ldr	r2, [r7, #84]
  466504:	e2818014 	add	r8, r1, #20	; 0x14
  466508:	e591503c 	ldr	r5, [r1, #60]
  46650c:	e0621003 	rsb	r1, r2, r3
  466510:	e215401f 	ands	r4, r5, #31	; 0x1f
  466514:	13a04001 	movne	r4, #1	; 0x1
  466518:	e08442a5 	add	r4, r4, r5, lsr #5
  46651c:	e1540141 	cmp	r4, r1, asr #2
  466520:	0a000009 	beq	46654c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xf0>
  466524:	e2876054 	add	r6, r7, #84	; 0x54
  466528:	e3a03000 	mov	r3, #0	; 0x0
  46652c:	e1a00006 	mov	r0, r6
  466530:	e58d3074 	str	r3, [sp, #116]
  466534:	ebfe9fb2 	bl	40e404 <_ZNKSt6vectorIjSaIjEE4sizeEv>
  466538:	e1500004 	cmp	r0, r4
  46653c:	9a000295 	bls	466f98 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb3c>
  466540:	e5972054 	ldr	r2, [r7, #84]
  466544:	e0823104 	add	r3, r2, r4, lsl #2
  466548:	e5873058 	str	r3, [r7, #88]
  46654c:	e0621003 	rsb	r1, r2, r3
  466550:	e5875060 	str	r5, [r7, #96]
  466554:	e1540141 	cmp	r4, r1, asr #2
  466558:	0a000009 	beq	466584 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x128>
  46655c:	e59f0ac8 	ldr	r0, [pc, #2760]	; 46702c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbd0>
  466560:	e30016ca 	movw	r1, #1738	; 0x6ca
  466564:	e59f2ac4 	ldr	r2, [pc, #2756]	; 467030 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbd4>
  466568:	e59f3ac4 	ldr	r3, [pc, #2756]	; 467034 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbd8>
  46656c:	e08f0000 	add	r0, pc, r0
  466570:	e08f2002 	add	r2, pc, r2
  466574:	e08f3003 	add	r3, pc, r3
  466578:	ebfc2b80 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46657c:	e5973058 	ldr	r3, [r7, #88]
  466580:	e5972054 	ldr	r2, [r7, #84]
  466584:	e5974060 	ldr	r4, [r7, #96]
  466588:	e214401f 	ands	r4, r4, #31	; 0x1f
  46658c:	1a00028c 	bne	466fc4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb68>
  466590:	e3a01000 	mov	r1, #0	; 0x0
  466594:	ea000000 	b	46659c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x140>
  466598:	e4821004 	str	r1, [r2], #4
  46659c:	e1530002 	cmp	r3, r2
  4665a0:	1afffffc 	bne	466598 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x13c>
  4665a4:	e597e03c 	ldr	lr, [r7, #60]
  4665a8:	e1a01008 	mov	r1, r8
  4665ac:	e597c030 	ldr	ip, [r7, #48]
  4665b0:	e2872030 	add	r2, r7, #48	; 0x30
  4665b4:	e59d004c 	ldr	r0, [sp, #76]
  4665b8:	e287303c 	add	r3, r7, #60	; 0x3c
  4665bc:	e587e040 	str	lr, [r7, #64]
  4665c0:	e587c034 	str	ip, [r7, #52]
  4665c4:	ebffbabc 	bl	4550bc <_ZN6glitch5scene15getFrustumBoxesERKNS0_12SViewFrustumERKNS0_5SGridERSt6vectorINS_4core8vector2dIiEESaISA_EERS7_INS0_11SBlockRangeESaISE_EE>
  4665c8:	e59f2a68 	ldr	r2, [pc, #2664]	; 467038 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbdc>
  4665cc:	e3a03000 	mov	r3, #0	; 0x0
  4665d0:	e59f1a64 	ldr	r1, [pc, #2660]	; 46703c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbe0>
  4665d4:	e08f2002 	add	r2, pc, r2
  4665d8:	e58d2044 	str	r2, [sp, #68]
  4665dc:	e59f2a5c 	ldr	r2, [pc, #2652]	; 467040 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbe4>
  4665e0:	e58d3060 	str	r3, [sp, #96]
  4665e4:	e58d306c 	str	r3, [sp, #108]
  4665e8:	e08f2002 	add	r2, pc, r2
  4665ec:	e58d3070 	str	r3, [sp, #112]
  4665f0:	e58d2048 	str	r2, [sp, #72]
  4665f4:	e58d3064 	str	r3, [sp, #100]
  4665f8:	e58d3068 	str	r3, [sp, #104]
  4665fc:	e58d3058 	str	r3, [sp, #88]
  466600:	e58d305c 	str	r3, [sp, #92]
  466604:	e597e03c 	ldr	lr, [r7, #60]
  466608:	e58de024 	str	lr, [sp, #36]
  46660c:	e5973040 	ldr	r3, [r7, #64]
  466610:	e58d1054 	str	r1, [sp, #84]
  466614:	e59d2024 	ldr	r2, [sp, #36]
  466618:	e1530002 	cmp	r3, r2
  46661c:	0a0000ed 	beq	4669d8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x57c>
  466620:	e59d2024 	ldr	r2, [sp, #36]
  466624:	e59dc024 	ldr	ip, [sp, #36]
  466628:	e5922004 	ldr	r2, [r2, #4]
  46662c:	e58d201c 	str	r2, [sp, #28]
  466630:	e59de01c 	ldr	lr, [sp, #28]
  466634:	e59c2008 	ldr	r2, [ip, #8]
  466638:	e15e0002 	cmp	lr, r2
  46663c:	ca0000a4 	bgt	4668d4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x478>
  466640:	e59f39fc 	ldr	r3, [pc, #2556]	; 467044 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbe8>
  466644:	e28d1058 	add	r1, sp, #88	; 0x58
  466648:	e28d206c 	add	r2, sp, #108	; 0x6c
  46664c:	e58d1030 	str	r1, [sp, #48]
  466650:	e08f3003 	add	r3, pc, r3
  466654:	e58d303c 	str	r3, [sp, #60]
  466658:	e28d3064 	add	r3, sp, #100	; 0x64
  46665c:	e58d3034 	str	r3, [sp, #52]
  466660:	e59f39e0 	ldr	r3, [pc, #2528]	; 467048 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbec>
  466664:	e58d2038 	str	r2, [sp, #56]
  466668:	e08f3003 	add	r3, pc, r3
  46666c:	e58d3050 	str	r3, [sp, #80]
  466670:	e59dc01c 	ldr	ip, [sp, #28]
  466674:	e59de024 	ldr	lr, [sp, #36]
  466678:	e59d1030 	ldr	r1, [sp, #48]
  46667c:	e58dc058 	str	ip, [sp, #88]
  466680:	e59ec000 	ldr	ip, [lr]
  466684:	e3a0e000 	mov	lr, #0	; 0x0
  466688:	e5970018 	ldr	r0, [r7, #24]
  46668c:	e59d2038 	ldr	r2, [sp, #56]
  466690:	e59d3034 	ldr	r3, [sp, #52]
  466694:	e58de060 	str	lr, [sp, #96]
  466698:	e58dc05c 	str	ip, [sp, #92]
  46669c:	ebfe50f7 	bl	3faa80 <_ZNK6glitch5scene21CRegularGridStreamingItE23getIteratorsForGridCellERKNS_4core8vector3dIiEERNS_4util10CRLEBitSetIjNS3_10SAllocatorIjLNS_6memory13E_MEMORY_HINTE0EEEE18CRLEBitSetIteratorESG_>
  4666a0:	e59d106c 	ldr	r1, [sp, #108]
  4666a4:	e59d0064 	ldr	r0, [sp, #100]
  4666a8:	e59d2070 	ldr	r2, [sp, #112]
  4666ac:	e1500001 	cmp	r0, r1
  4666b0:	e58d100c 	str	r1, [sp, #12]
  4666b4:	e58d2010 	str	r2, [sp, #16]
  4666b8:	1a000009 	bne	4666e4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x288>
  4666bc:	ea00007c 	b	4668b4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x458>
  4666c0:	e35300ff 	cmp	r3, #255	; 0xff
  4666c4:	0a000072 	beq	466894 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x438>
  4666c8:	e1500006 	cmp	r0, r6
  4666cc:	0a000078 	beq	4668b4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x458>
  4666d0:	e59d2010 	ldr	r2, [sp, #16]
  4666d4:	e2833001 	add	r3, r3, #1	; 0x1
  4666d8:	e58d600c 	str	r6, [sp, #12]
  4666dc:	e0822003 	add	r2, r2, r3
  4666e0:	e58d2010 	str	r2, [sp, #16]
  4666e4:	e59dc00c 	ldr	ip, [sp, #12]
  4666e8:	e5dc3000 	ldrb	r3, [ip]
  4666ec:	e35300ff 	cmp	r3, #255	; 0xff
  4666f0:	11a0e00c 	movne	lr, ip
  4666f4:	11a0b003 	movne	fp, r3
  4666f8:	128e6001 	addne	r6, lr, #1	; 0x1
  4666fc:	0a000078 	beq	4668e4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x488>
  466700:	e59d1010 	ldr	r1, [sp, #16]
  466704:	e5972054 	ldr	r2, [r7, #84]
  466708:	e08bb001 	add	fp, fp, r1
  46670c:	e20b101f 	and	r1, fp, #31	; 0x1f
  466710:	e1a0c2ab 	lsr	ip, fp, #5
  466714:	e58dc014 	str	ip, [sp, #20]
  466718:	e59de014 	ldr	lr, [sp, #20]
  46671c:	e3a0c001 	mov	ip, #1	; 0x1
  466720:	e1a0c11c 	lsl	ip, ip, r1
  466724:	e58dc018 	str	ip, [sp, #24]
  466728:	e792210e 	ldr	r2, [r2, lr, lsl #2]
  46672c:	e11c0002 	tst	ip, r2
  466730:	1affffe2 	bne	4666c0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x264>
  466734:	e5970020 	ldr	r0, [r7, #32]
  466738:	e1a0100b 	mov	r1, fp
  46673c:	ebfe5d49 	bl	3fdc68 <_ZNK6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE10getSegmentEj>
  466740:	e3500000 	cmp	r0, #0	; 0x0
  466744:	0a00004d 	beq	466880 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x424>
  466748:	e5973024 	ldr	r3, [r7, #36]
  46674c:	e1a0100b 	mov	r1, fp
  466750:	e1a00003 	mov	r0, r3
  466754:	e5933000 	ldr	r3, [r3]
  466758:	e1a0e00f 	mov	lr, pc
  46675c:	e593f010 	ldr	pc, [r3, #16]
  466760:	e597501c 	ldr	r5, [r7, #28]
  466764:	e597302c 	ldr	r3, [r7, #44]
  466768:	e3550000 	cmp	r5, #0	; 0x0
  46676c:	e2833001 	add	r3, r3, #1	; 0x1
  466770:	e587302c 	str	r3, [r7, #44]
  466774:	0a000038 	beq	46685c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x400>
  466778:	e5974024 	ldr	r4, [r7, #36]
  46677c:	e3540000 	cmp	r4, #0	; 0x0
  466780:	0a000035 	beq	46685c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x400>
  466784:	e5953014 	ldr	r3, [r5, #20]
  466788:	e28520b0 	add	r2, r5, #176	; 0xb0
  46678c:	e3e01000 	mvn	r1, #0	; 0x0
  466790:	e58d2020 	str	r2, [sp, #32]
  466794:	e1a00002 	mov	r0, r2
  466798:	e793810b 	ldr	r8, [r3, fp, lsl #2]
  46679c:	eb127789 	bl	9045c8 <_ZN3glf17ReadWriteSpinLock12readLockImplEj>
  4667a0:	e5959044 	ldr	r9, [r5, #68]
  4667a4:	e1a00008 	mov	r0, r8
  4667a8:	e595a040 	ldr	sl, [r5, #64]
  4667ac:	e1a01009 	mov	r1, r9
  4667b0:	ebfc6b58 	bl	381518 <__aeabi_uidivmod>
  4667b4:	e79a5101 	ldr	r5, [sl, r1, lsl #2]
  4667b8:	e3550000 	cmp	r5, #0	; 0x0
  4667bc:	1a000003 	bne	4667d0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x374>
  4667c0:	ea00005a 	b	466930 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x4d4>
  4667c4:	e5955000 	ldr	r5, [r5]
  4667c8:	e3550000 	cmp	r5, #0	; 0x0
  4667cc:	0a000057 	beq	466930 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x4d4>
  4667d0:	e5153008 	ldr	r3, [r5, #-8]
  4667d4:	e1580003 	cmp	r8, r3
  4667d8:	1afffff9 	bne	4667c4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x368>
  4667dc:	e79a3109 	ldr	r3, [sl, r9, lsl #2]
  4667e0:	e1550003 	cmp	r5, r3
  4667e4:	0a00001a 	beq	466854 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x3f8>
  4667e8:	e3550000 	cmp	r5, #0	; 0x0
  4667ec:	12455008 	subne	r5, r5, #8	; 0x8
  4667f0:	0a000064 	beq	466988 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x52c>
  4667f4:	e5958004 	ldr	r8, [r5, #4]
  4667f8:	e598302c 	ldr	r3, [r8, #44]
  4667fc:	e3530000 	cmp	r3, #0	; 0x0
  466800:	0a000013 	beq	466854 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x3f8>
  466804:	e1a0a008 	mov	sl, r8
  466808:	e3a09000 	mov	r9, #0	; 0x0
  46680c:	e58d6028 	str	r6, [sp, #40]
  466810:	e59a5034 	ldr	r5, [sl, #52]
  466814:	e59a6038 	ldr	r6, [sl, #56]
  466818:	e1550006 	cmp	r5, r6
  46681c:	0a000007 	beq	466840 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x3e4>
  466820:	e4951034 	ldr	r1, [r5], #52
  466824:	e1a00004 	mov	r0, r4
  466828:	e5943000 	ldr	r3, [r4]
  46682c:	e1a0e00f 	mov	lr, pc
  466830:	e593f010 	ldr	pc, [r3, #16]
  466834:	e1560005 	cmp	r6, r5
  466838:	1afffff8 	bne	466820 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x3c4>
  46683c:	e598302c 	ldr	r3, [r8, #44]
  466840:	e2899001 	add	r9, r9, #1	; 0x1
  466844:	e28aa010 	add	sl, sl, #16	; 0x10
  466848:	e1590003 	cmp	r9, r3
  46684c:	3affffef 	bcc	466810 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x3b4>
  466850:	e59d6028 	ldr	r6, [sp, #40]
  466854:	e59d0020 	ldr	r0, [sp, #32]
  466858:	eb127790 	bl	9046a0 <_ZN3glf17ReadWriteSpinLock10readUnlockEv>
  46685c:	e5973060 	ldr	r3, [r7, #96]
  466860:	e15b0003 	cmp	fp, r3
  466864:	2a000041 	bcs	466970 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x514>
  466868:	e5973054 	ldr	r3, [r7, #84]
  46686c:	e59dc014 	ldr	ip, [sp, #20]
  466870:	e59de018 	ldr	lr, [sp, #24]
  466874:	e793210c 	ldr	r2, [r3, ip, lsl #2]
  466878:	e182200e 	orr	r2, r2, lr
  46687c:	e783210c 	str	r2, [r3, ip, lsl #2]
  466880:	e59d100c 	ldr	r1, [sp, #12]
  466884:	e59d0064 	ldr	r0, [sp, #100]
  466888:	e5d13000 	ldrb	r3, [r1]
  46688c:	e35300ff 	cmp	r3, #255	; 0xff
  466890:	1affff8c 	bne	4666c8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x26c>
  466894:	e5d63000 	ldrb	r3, [r6]
  466898:	e35300ff 	cmp	r3, #255	; 0xff
  46689c:	15d62001 	ldrbne	r2, [r6, #1]
  4668a0:	0a000025 	beq	46693c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x4e0>
  4668a4:	e2866002 	add	r6, r6, #2	; 0x2
  4668a8:	e1823403 	orr	r3, r2, r3, lsl #8
  4668ac:	e1500006 	cmp	r0, r6
  4668b0:	1affff86 	bne	4666d0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x274>
  4668b4:	e59dc024 	ldr	ip, [sp, #36]
  4668b8:	e59de01c 	ldr	lr, [sp, #28]
  4668bc:	e59c3008 	ldr	r3, [ip, #8]
  4668c0:	e28ee001 	add	lr, lr, #1	; 0x1
  4668c4:	e58de01c 	str	lr, [sp, #28]
  4668c8:	e153000e 	cmp	r3, lr
  4668cc:	aaffff67 	bge	466670 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x214>
  4668d0:	e5973040 	ldr	r3, [r7, #64]
  4668d4:	e59d1024 	ldr	r1, [sp, #36]
  4668d8:	e281100c 	add	r1, r1, #12	; 0xc
  4668dc:	e58d1024 	str	r1, [sp, #36]
  4668e0:	eaffff4b 	b	466614 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x1b8>
  4668e4:	e5dcb001 	ldrb	fp, [ip, #1]
  4668e8:	e28c6001 	add	r6, ip, #1	; 0x1
  4668ec:	e35b00ff 	cmp	fp, #255	; 0xff
  4668f0:	15d62001 	ldrbne	r2, [r6, #1]
  4668f4:	0a000001 	beq	466900 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x4a4>
  4668f8:	e182b40b 	orr	fp, r2, fp, lsl #8
  4668fc:	eaffff7f 	b	466700 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x2a4>
  466900:	e5d62001 	ldrb	r2, [r6, #1]
  466904:	e35200ff 	cmp	r2, #255	; 0xff
  466908:	1afffffa 	bne	4668f8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x49c>
  46690c:	e28c2003 	add	r2, ip, #3	; 0x3
  466910:	e5dce003 	ldrb	lr, [ip, #3]
  466914:	e5d21001 	ldrb	r1, [r2, #1]
  466918:	e5d2c003 	ldrb	ip, [r2, #3]
  46691c:	e5d22002 	ldrb	r2, [r2, #2]
  466920:	e18ccc0e 	orr	ip, ip, lr, lsl #24
  466924:	e18c1801 	orr	r1, ip, r1, lsl #16
  466928:	e181b402 	orr	fp, r1, r2, lsl #8
  46692c:	eaffff73 	b	466700 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x2a4>
  466930:	e79a5109 	ldr	r5, [sl, r9, lsl #2]
  466934:	e1a03005 	mov	r3, r5
  466938:	eaffffa8 	b	4667e0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x384>
  46693c:	e5d62001 	ldrb	r2, [r6, #1]
  466940:	e35200ff 	cmp	r2, #255	; 0xff
  466944:	1affffd6 	bne	4668a4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x448>
  466948:	e2863002 	add	r3, r6, #2	; 0x2
  46694c:	e5d6c002 	ldrb	ip, [r6, #2]
  466950:	e2866006 	add	r6, r6, #6	; 0x6
  466954:	e5d31003 	ldrb	r1, [r3, #3]
  466958:	e5d32001 	ldrb	r2, [r3, #1]
  46695c:	e5d33002 	ldrb	r3, [r3, #2]
  466960:	e1811c0c 	orr	r1, r1, ip, lsl #24
  466964:	e1812802 	orr	r2, r1, r2, lsl #16
  466968:	e1823403 	orr	r3, r2, r3, lsl #8
  46696c:	eaffff55 	b	4666c8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x26c>
  466970:	e59d0044 	ldr	r0, [sp, #68]
  466974:	e300137f 	movw	r1, #895	; 0x37f
  466978:	e59d203c 	ldr	r2, [sp, #60]
  46697c:	e59d3048 	ldr	r3, [sp, #72]
  466980:	ebfc2a7e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466984:	eaffffb7 	b	466868 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x40c>
  466988:	e59d3054 	ldr	r3, [sp, #84]
  46698c:	e3001141 	movw	r1, #321	; 0x141
  466990:	e59d2050 	ldr	r2, [sp, #80]
  466994:	e08f0003 	add	r0, pc, r3
  466998:	e59f36ac 	ldr	r3, [pc, #1708]	; 46704c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbf0>
  46699c:	e08f3003 	add	r3, pc, r3
  4669a0:	ebfc2a76 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4669a4:	eaffff92 	b	4667f4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x398>
  4669a8:	e5970018 	ldr	r0, [r7, #24]
  4669ac:	ebfe501a 	bl	3faa1c <_ZN6glitch5scene21CRegularGridStreamingItE6unlockEv>
  4669b0:	e5970020 	ldr	r0, [r7, #32]
  4669b4:	e2800f83 	add	r0, r0, #524	; 0x20c
  4669b8:	eb125229 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  4669bc:	e59de02c 	ldr	lr, [sp, #44]
  4669c0:	e59e3000 	ldr	r3, [lr]
  4669c4:	e513000c 	ldr	r0, [r3, #-12]
  4669c8:	e08e0000 	add	r0, lr, r0
  4669cc:	ebfc8b02 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4669d0:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4669d4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4669d8:	e59f3670 	ldr	r3, [pc, #1648]	; 467050 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbf4>
  4669dc:	e59db04c 	ldr	fp, [sp, #76]
  4669e0:	e08f3003 	add	r3, pc, r3
  4669e4:	e58d3028 	str	r3, [sp, #40]
  4669e8:	e59f3664 	ldr	r3, [pc, #1636]	; 467054 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbf8>
  4669ec:	e08f3003 	add	r3, pc, r3
  4669f0:	e58d3030 	str	r3, [sp, #48]
  4669f4:	e5973030 	ldr	r3, [r7, #48]
  4669f8:	e58d3018 	str	r3, [sp, #24]
  4669fc:	e59f3654 	ldr	r3, [pc, #1620]	; 467058 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xbfc>
  466a00:	e08f3003 	add	r3, pc, r3
  466a04:	e58d3034 	str	r3, [sp, #52]
  466a08:	e5973034 	ldr	r3, [r7, #52]
  466a0c:	e59dc018 	ldr	ip, [sp, #24]
  466a10:	e153000c 	cmp	r3, ip
  466a14:	0affffe3 	beq	4669a8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x54c>
  466a18:	e59de018 	ldr	lr, [sp, #24]
  466a1c:	e28d1058 	add	r1, sp, #88	; 0x58
  466a20:	e5970018 	ldr	r0, [r7, #24]
  466a24:	e28d206c 	add	r2, sp, #108	; 0x6c
  466a28:	e28d3064 	add	r3, sp, #100	; 0x64
  466a2c:	e59ec000 	ldr	ip, [lr]
  466a30:	e58dc058 	str	ip, [sp, #88]
  466a34:	e59ec004 	ldr	ip, [lr, #4]
  466a38:	e3a0e000 	mov	lr, #0	; 0x0
  466a3c:	e58de060 	str	lr, [sp, #96]
  466a40:	e58dc05c 	str	ip, [sp, #92]
  466a44:	ebfe500d 	bl	3faa80 <_ZNK6glitch5scene21CRegularGridStreamingItE23getIteratorsForGridCellERKNS_4core8vector3dIiEERNS_4util10CRLEBitSetIjNS3_10SAllocatorIjLNS_6memory13E_MEMORY_HINTE0EEEE18CRLEBitSetIteratorESG_>
  466a48:	e59d606c 	ldr	r6, [sp, #108]
  466a4c:	e59d0064 	ldr	r0, [sp, #100]
  466a50:	e59d1070 	ldr	r1, [sp, #112]
  466a54:	e1500006 	cmp	r0, r6
  466a58:	e58d100c 	str	r1, [sp, #12]
  466a5c:	0a0000f6 	beq	466e3c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9e0>
  466a60:	e59f35f4 	ldr	r3, [pc, #1524]	; 46705c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc00>
  466a64:	e08f3003 	add	r3, pc, r3
  466a68:	e58d3024 	str	r3, [sp, #36]
  466a6c:	ea000008 	b	466a94 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x638>
  466a70:	e35300ff 	cmp	r3, #255	; 0xff
  466a74:	0a0000e8 	beq	466e1c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9c0>
  466a78:	e1500005 	cmp	r0, r5
  466a7c:	0a0000ee 	beq	466e3c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9e0>
  466a80:	e59d200c 	ldr	r2, [sp, #12]
  466a84:	e1a06005 	mov	r6, r5
  466a88:	e2833001 	add	r3, r3, #1	; 0x1
  466a8c:	e0822003 	add	r2, r2, r3
  466a90:	e58d200c 	str	r2, [sp, #12]
  466a94:	e5d63000 	ldrb	r3, [r6]
  466a98:	e35300ff 	cmp	r3, #255	; 0xff
  466a9c:	11a02003 	movne	r2, r3
  466aa0:	12865001 	addne	r5, r6, #1	; 0x1
  466aa4:	0a0000e8 	beq	466e4c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9f0>
  466aa8:	e59dc00c 	ldr	ip, [sp, #12]
  466aac:	e082900c 	add	r9, r2, ip
  466ab0:	e5972054 	ldr	r2, [r7, #84]
  466ab4:	e3a0c001 	mov	ip, #1	; 0x1
  466ab8:	e209101f 	and	r1, r9, #31	; 0x1f
  466abc:	e1a0e2a9 	lsr	lr, r9, #5
  466ac0:	e58de010 	str	lr, [sp, #16]
  466ac4:	e1a0c11c 	lsl	ip, ip, r1
  466ac8:	e58dc014 	str	ip, [sp, #20]
  466acc:	e792210e 	ldr	r2, [r2, lr, lsl #2]
  466ad0:	e11c0002 	tst	ip, r2
  466ad4:	1affffe5 	bne	466a70 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x614>
  466ad8:	e5970020 	ldr	r0, [r7, #32]
  466adc:	e1a01009 	mov	r1, r9
  466ae0:	ebfe5c60 	bl	3fdc68 <_ZNK6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE10getSegmentEj>
  466ae4:	e3500000 	cmp	r0, #0	; 0x0
  466ae8:	0a0000c7 	beq	466e0c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9b0>
  466aec:	e5903008 	ldr	r3, [r0, #8]
  466af0:	ed9b4a1b 	flds	s8, [fp, #108]
  466af4:	edd34a00 	flds	s9, [r3]
  466af8:	eef44ac4 	fcmpes	s9, s8
  466afc:	eef1fa10 	fmstat
  466b00:	ba0000e4 	blt	466e98 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa3c>
  466b04:	edd35a01 	flds	s11, [r3, #4]
  466b08:	eddb7a1c 	flds	s15, [fp, #112]
  466b0c:	eef45ae7 	fcmpes	s11, s15
  466b10:	eef1fa10 	fmstat
  466b14:	ba0000df 	blt	466e98 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa3c>
  466b18:	edd36a02 	flds	s13, [r3, #8]
  466b1c:	eddb7a1d 	flds	s15, [fp, #116]
  466b20:	eef46ae7 	fcmpes	s13, s15
  466b24:	eef1fa10 	fmstat
  466b28:	ba0000da 	blt	466e98 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa3c>
  466b2c:	edd37a03 	flds	s15, [r3, #12]
  466b30:	ed9b5a1e 	flds	s10, [fp, #120]
  466b34:	eef47ac5 	fcmpes	s15, s10
  466b38:	eef1fa10 	fmstat
  466b3c:	8a0000d6 	bhi	466e9c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa40>
  466b40:	ed936a04 	flds	s12, [r3, #16]
  466b44:	ed9b7a1f 	flds	s14, [fp, #124]
  466b48:	eeb46ac7 	fcmpes	s12, s14
  466b4c:	eef1fa10 	fmstat
  466b50:	8a0000d1 	bhi	466e9c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa40>
  466b54:	ed937a05 	flds	s14, [r3, #20]
  466b58:	eddb3a20 	flds	s7, [fp, #128]
  466b5c:	eeb47ae3 	fcmpes	s14, s7
  466b60:	eef1fa10 	fmstat
  466b64:	8a0000cc 	bhi	466e9c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa40>
  466b68:	e59d1040 	ldr	r1, [sp, #64]
  466b6c:	e59f34ec 	ldr	r3, [pc, #1260]	; 467060 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc04>
  466b70:	e7913003 	ldr	r3, [r1, r3]
  466b74:	e5932000 	ldr	r2, [r3]
  466b78:	e2821001 	add	r1, r2, #1	; 0x1
  466b7c:	e08b0202 	add	r0, fp, r2, lsl #4
  466b80:	edd03a03 	flds	s7, [r0, #12]
  466b84:	eef53ac0 	fcmpezs	s7
  466b88:	ed905a04 	flds	s10, [r0, #16]
  466b8c:	e08b1201 	add	r1, fp, r1, lsl #4
  466b90:	ed914a01 	flds	s8, [r1, #4]
  466b94:	ed913a02 	flds	s6, [r1, #8]
  466b98:	eef1fa10 	fmstat
  466b9c:	eeb55ac0 	fcmpezs	s10
  466ba0:	bef02a67 	fcpyslt	s5, s15
  466ba4:	aef02a64 	fcpysge	s5, s9
  466ba8:	eef1fa10 	fmstat
  466bac:	beb02a46 	fcpyslt	s4, s12
  466bb0:	aeb02a65 	fcpysge	s4, s11
  466bb4:	ee255a02 	fmuls	s10, s10, s4
  466bb8:	ee035aa2 	fmacs	s10, s7, s5
  466bbc:	eeb54ac0 	fcmpezs	s8
  466bc0:	eef1fa10 	fmstat
  466bc4:	bef03a47 	fcpyslt	s7, s14
  466bc8:	aef03a66 	fcpysge	s7, s13
  466bcc:	ee045a23 	fmacs	s10, s8, s7
  466bd0:	ee355a03 	fadds	s10, s10, s6
  466bd4:	eeb55ac0 	fcmpezs	s10
  466bd8:	eef1fa10 	fmstat
  466bdc:	ca0000c9 	bgt	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466be0:	e5932004 	ldr	r2, [r3, #4]
  466be4:	e2821001 	add	r1, r2, #1	; 0x1
  466be8:	e08b0202 	add	r0, fp, r2, lsl #4
  466bec:	edd03a03 	flds	s7, [r0, #12]
  466bf0:	eef53ac0 	fcmpezs	s7
  466bf4:	ed905a04 	flds	s10, [r0, #16]
  466bf8:	e08b1201 	add	r1, fp, r1, lsl #4
  466bfc:	ed914a01 	flds	s8, [r1, #4]
  466c00:	ed913a02 	flds	s6, [r1, #8]
  466c04:	eef1fa10 	fmstat
  466c08:	eeb55ac0 	fcmpezs	s10
  466c0c:	bef02a67 	fcpyslt	s5, s15
  466c10:	aef02a64 	fcpysge	s5, s9
  466c14:	eef1fa10 	fmstat
  466c18:	beb02a46 	fcpyslt	s4, s12
  466c1c:	aeb02a65 	fcpysge	s4, s11
  466c20:	ee255a02 	fmuls	s10, s10, s4
  466c24:	ee035aa2 	fmacs	s10, s7, s5
  466c28:	eeb54ac0 	fcmpezs	s8
  466c2c:	eef1fa10 	fmstat
  466c30:	bef03a47 	fcpyslt	s7, s14
  466c34:	aef03a66 	fcpysge	s7, s13
  466c38:	ee045a23 	fmacs	s10, s8, s7
  466c3c:	ee355a03 	fadds	s10, s10, s6
  466c40:	eeb55ac0 	fcmpezs	s10
  466c44:	eef1fa10 	fmstat
  466c48:	ca0000ae 	bgt	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466c4c:	e5933008 	ldr	r3, [r3, #8]
  466c50:	e2832001 	add	r2, r3, #1	; 0x1
  466c54:	e08b1203 	add	r1, fp, r3, lsl #4
  466c58:	ed914a03 	flds	s8, [r1, #12]
  466c5c:	eeb54a40 	fcmpzs	s8
  466c60:	edd13a04 	flds	s7, [r1, #16]
  466c64:	e08b2202 	add	r2, fp, r2, lsl #4
  466c68:	ed925a01 	flds	s10, [r2, #4]
  466c6c:	ed923a02 	flds	s6, [r2, #8]
  466c70:	eef1fa10 	fmstat
  466c74:	eef53ac0 	fcmpezs	s7
  466c78:	aef07a64 	fcpysge	s15, s9
  466c7c:	eef1fa10 	fmstat
  466c80:	aeb06a65 	fcpysge	s12, s11
  466c84:	ee236a86 	fmuls	s12, s7, s12
  466c88:	ee046a27 	fmacs	s12, s8, s15
  466c8c:	eeb55ac0 	fcmpezs	s10
  466c90:	eef1fa10 	fmstat
  466c94:	aeb07a66 	fcpysge	s14, s13
  466c98:	ee056a07 	fmacs	s12, s10, s14
  466c9c:	ee366a03 	fadds	s12, s12, s6
  466ca0:	eeb56ac0 	fcmpezs	s12
  466ca4:	eef1fa10 	fmstat
  466ca8:	ca000096 	bgt	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466cac:	e5973024 	ldr	r3, [r7, #36]
  466cb0:	e1a01009 	mov	r1, r9
  466cb4:	e597200c 	ldr	r2, [r7, #12]
  466cb8:	e597c02c 	ldr	ip, [r7, #44]
  466cbc:	e1a00003 	mov	r0, r3
  466cc0:	e2822001 	add	r2, r2, #1	; 0x1
  466cc4:	e587200c 	str	r2, [r7, #12]
  466cc8:	e28cc001 	add	ip, ip, #1	; 0x1
  466ccc:	e587c02c 	str	ip, [r7, #44]
  466cd0:	e5933000 	ldr	r3, [r3]
  466cd4:	e1a0e00f 	mov	lr, pc
  466cd8:	e593f010 	ldr	pc, [r3, #16]
  466cdc:	e597801c 	ldr	r8, [r7, #28]
  466ce0:	e3580000 	cmp	r8, #0	; 0x0
  466ce4:	0a00003f 	beq	466de8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x98c>
  466ce8:	e5974024 	ldr	r4, [r7, #36]
  466cec:	e3540000 	cmp	r4, #0	; 0x0
  466cf0:	0a00003c 	beq	466de8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x98c>
  466cf4:	e5983014 	ldr	r3, [r8, #20]
  466cf8:	e28820b0 	add	r2, r8, #176	; 0xb0
  466cfc:	e3e01000 	mvn	r1, #0	; 0x0
  466d00:	e1a00002 	mov	r0, r2
  466d04:	e58d2020 	str	r2, [sp, #32]
  466d08:	e793a109 	ldr	sl, [r3, r9, lsl #2]
  466d0c:	eb12762d 	bl	9045c8 <_ZN3glf17ReadWriteSpinLock12readLockImplEj>
  466d10:	e5982044 	ldr	r2, [r8, #68]
  466d14:	e5983040 	ldr	r3, [r8, #64]
  466d18:	e1a0000a 	mov	r0, sl
  466d1c:	e1a01002 	mov	r1, r2
  466d20:	e58d2008 	str	r2, [sp, #8]
  466d24:	e58d3004 	str	r3, [sp, #4]
  466d28:	ebfc69fa 	bl	381518 <__aeabi_uidivmod>
  466d2c:	e59d3004 	ldr	r3, [sp, #4]
  466d30:	e59d2008 	ldr	r2, [sp, #8]
  466d34:	e7938101 	ldr	r8, [r3, r1, lsl #2]
  466d38:	e3580000 	cmp	r8, #0	; 0x0
  466d3c:	1a000003 	bne	466d50 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x8f4>
  466d40:	ea00008a 	b	466f70 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb14>
  466d44:	e5988000 	ldr	r8, [r8]
  466d48:	e3580000 	cmp	r8, #0	; 0x0
  466d4c:	0a000087 	beq	466f70 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb14>
  466d50:	e5181008 	ldr	r1, [r8, #-8]
  466d54:	e15a0001 	cmp	sl, r1
  466d58:	1afffff9 	bne	466d44 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x8e8>
  466d5c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  466d60:	e1530008 	cmp	r3, r8
  466d64:	0a00001d 	beq	466de0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x984>
  466d68:	e3580000 	cmp	r8, #0	; 0x0
  466d6c:	12488008 	subne	r8, r8, #8	; 0x8
  466d70:	0a000081 	beq	466f7c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb20>
  466d74:	e5988004 	ldr	r8, [r8, #4]
  466d78:	e58d801c 	str	r8, [sp, #28]
  466d7c:	e598302c 	ldr	r3, [r8, #44]
  466d80:	e3530000 	cmp	r3, #0	; 0x0
  466d84:	0a000015 	beq	466de0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x984>
  466d88:	e3a0a000 	mov	sl, #0	; 0x0
  466d8c:	e58d5038 	str	r5, [sp, #56]
  466d90:	e58d603c 	str	r6, [sp, #60]
  466d94:	e5985034 	ldr	r5, [r8, #52]
  466d98:	e5986038 	ldr	r6, [r8, #56]
  466d9c:	e1550006 	cmp	r5, r6
  466da0:	0a000008 	beq	466dc8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x96c>
  466da4:	e4951034 	ldr	r1, [r5], #52
  466da8:	e1a00004 	mov	r0, r4
  466dac:	e5943000 	ldr	r3, [r4]
  466db0:	e1a0e00f 	mov	lr, pc
  466db4:	e593f010 	ldr	pc, [r3, #16]
  466db8:	e1560005 	cmp	r6, r5
  466dbc:	1afffff8 	bne	466da4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x948>
  466dc0:	e59dc01c 	ldr	ip, [sp, #28]
  466dc4:	e59c302c 	ldr	r3, [ip, #44]
  466dc8:	e28aa001 	add	sl, sl, #1	; 0x1
  466dcc:	e2888010 	add	r8, r8, #16	; 0x10
  466dd0:	e15a0003 	cmp	sl, r3
  466dd4:	3affffee 	bcc	466d94 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x938>
  466dd8:	e59d5038 	ldr	r5, [sp, #56]
  466ddc:	e59d603c 	ldr	r6, [sp, #60]
  466de0:	e59d0020 	ldr	r0, [sp, #32]
  466de4:	eb12762d 	bl	9046a0 <_ZN3glf17ReadWriteSpinLock10readUnlockEv>
  466de8:	e5973060 	ldr	r3, [r7, #96]
  466dec:	e1590003 	cmp	r9, r3
  466df0:	2a00004a 	bcs	466f20 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xac4>
  466df4:	e5973054 	ldr	r3, [r7, #84]
  466df8:	e59de010 	ldr	lr, [sp, #16]
  466dfc:	e59d1014 	ldr	r1, [sp, #20]
  466e00:	e793210e 	ldr	r2, [r3, lr, lsl #2]
  466e04:	e1822001 	orr	r2, r2, r1
  466e08:	e783210e 	str	r2, [r3, lr, lsl #2]
  466e0c:	e5d63000 	ldrb	r3, [r6]
  466e10:	e59d0064 	ldr	r0, [sp, #100]
  466e14:	e35300ff 	cmp	r3, #255	; 0xff
  466e18:	1affff16 	bne	466a78 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x61c>
  466e1c:	e5d53000 	ldrb	r3, [r5]
  466e20:	e35300ff 	cmp	r3, #255	; 0xff
  466e24:	15d52001 	ldrbne	r2, [r5, #1]
  466e28:	0a000043 	beq	466f3c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xae0>
  466e2c:	e2855002 	add	r5, r5, #2	; 0x2
  466e30:	e1823403 	orr	r3, r2, r3, lsl #8
  466e34:	e1500005 	cmp	r0, r5
  466e38:	1affff10 	bne	466a80 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x624>
  466e3c:	e59d3018 	ldr	r3, [sp, #24]
  466e40:	e2833008 	add	r3, r3, #8	; 0x8
  466e44:	e58d3018 	str	r3, [sp, #24]
  466e48:	eafffeee 	b	466a08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x5ac>
  466e4c:	e5d61001 	ldrb	r1, [r6, #1]
  466e50:	e2865001 	add	r5, r6, #1	; 0x1
  466e54:	e35100ff 	cmp	r1, #255	; 0xff
  466e58:	15d52001 	ldrbne	r2, [r5, #1]
  466e5c:	0a000001 	beq	466e68 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa0c>
  466e60:	e1822401 	orr	r2, r2, r1, lsl #8
  466e64:	eaffff0f 	b	466aa8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x64c>
  466e68:	e5d52001 	ldrb	r2, [r5, #1]
  466e6c:	e35200ff 	cmp	r2, #255	; 0xff
  466e70:	1afffffa 	bne	466e60 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xa04>
  466e74:	e2862003 	add	r2, r6, #3	; 0x3
  466e78:	e5d6e003 	ldrb	lr, [r6, #3]
  466e7c:	e5d2c003 	ldrb	ip, [r2, #3]
  466e80:	e5d21001 	ldrb	r1, [r2, #1]
  466e84:	e5d22002 	ldrb	r2, [r2, #2]
  466e88:	e18ccc0e 	orr	ip, ip, lr, lsl #24
  466e8c:	e18c1801 	orr	r1, ip, r1, lsl #16
  466e90:	e1812402 	orr	r2, r1, r2, lsl #8
  466e94:	eaffff03 	b	466aa8 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x64c>
  466e98:	ed9b5a1e 	flds	s10, [fp, #120]
  466e9c:	eef44ac5 	fcmpes	s9, s10
  466ea0:	eef1fa10 	fmstat
  466ea4:	8a000017 	bhi	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466ea8:	edd35a01 	flds	s11, [r3, #4]
  466eac:	eddb7a1f 	flds	s15, [fp, #124]
  466eb0:	eef45ae7 	fcmpes	s11, s15
  466eb4:	eef1fa10 	fmstat
  466eb8:	8a000012 	bhi	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466ebc:	edd36a02 	flds	s13, [r3, #8]
  466ec0:	eddb7a20 	flds	s15, [fp, #128]
  466ec4:	eef46ae7 	fcmpes	s13, s15
  466ec8:	eef1fa10 	fmstat
  466ecc:	8a00000d 	bhi	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466ed0:	edd37a03 	flds	s15, [r3, #12]
  466ed4:	eeb44ae7 	fcmpes	s8, s15
  466ed8:	eef1fa10 	fmstat
  466edc:	8a000009 	bhi	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466ee0:	ed936a04 	flds	s12, [r3, #16]
  466ee4:	ed9b7a1c 	flds	s14, [fp, #112]
  466ee8:	eeb46ac7 	fcmpes	s12, s14
  466eec:	eef1fa10 	fmstat
  466ef0:	ba000004 	blt	466f08 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xaac>
  466ef4:	ed937a05 	flds	s14, [r3, #20]
  466ef8:	ed9b5a1d 	flds	s10, [fp, #116]
  466efc:	eeb47ac5 	fcmpes	s14, s10
  466f00:	eef1fa10 	fmstat
  466f04:	aaffff17 	bge	466b68 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x70c>
  466f08:	e597300c 	ldr	r3, [r7, #12]
  466f0c:	e2833001 	add	r3, r3, #1	; 0x1
  466f10:	e587300c 	str	r3, [r7, #12]
  466f14:	e5973060 	ldr	r3, [r7, #96]
  466f18:	e1590003 	cmp	r9, r3
  466f1c:	3affffb4 	bcc	466df4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x998>
  466f20:	e59f313c 	ldr	r3, [pc, #316]	; 467064 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc08>
  466f24:	e300137f 	movw	r1, #895	; 0x37f
  466f28:	e59d0028 	ldr	r0, [sp, #40]
  466f2c:	e59d2030 	ldr	r2, [sp, #48]
  466f30:	e08f3003 	add	r3, pc, r3
  466f34:	ebfc2911 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466f38:	eaffffad 	b	466df4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x998>
  466f3c:	e5d52001 	ldrb	r2, [r5, #1]
  466f40:	e35200ff 	cmp	r2, #255	; 0xff
  466f44:	1affffb8 	bne	466e2c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x9d0>
  466f48:	e2853002 	add	r3, r5, #2	; 0x2
  466f4c:	e5d5c002 	ldrb	ip, [r5, #2]
  466f50:	e2855006 	add	r5, r5, #6	; 0x6
  466f54:	e5d31003 	ldrb	r1, [r3, #3]
  466f58:	e5d32001 	ldrb	r2, [r3, #1]
  466f5c:	e5d33002 	ldrb	r3, [r3, #2]
  466f60:	e1811c0c 	orr	r1, r1, ip, lsl #24
  466f64:	e1812802 	orr	r2, r1, r2, lsl #16
  466f68:	e1823403 	orr	r3, r2, r3, lsl #8
  466f6c:	eafffec1 	b	466a78 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x61c>
  466f70:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  466f74:	e1a08003 	mov	r8, r3
  466f78:	eaffff78 	b	466d60 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x904>
  466f7c:	e59f20e4 	ldr	r2, [pc, #228]	; 467068 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc0c>
  466f80:	e3001141 	movw	r1, #321	; 0x141
  466f84:	e59d0034 	ldr	r0, [sp, #52]
  466f88:	e59d3024 	ldr	r3, [sp, #36]
  466f8c:	e08f2002 	add	r2, pc, r2
  466f90:	ebfc28fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466f94:	eaffff76 	b	466d74 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x918>
  466f98:	e1a00006 	mov	r0, r6
  466f9c:	e597a058 	ldr	sl, [r7, #88]
  466fa0:	ebfe9d17 	bl	40e404 <_ZNKSt6vectorIjSaIjEE4sizeEv>
  466fa4:	e28d3074 	add	r3, sp, #116	; 0x74
  466fa8:	e1a0100a 	mov	r1, sl
  466fac:	e0602004 	rsb	r2, r0, r4
  466fb0:	e1a00006 	mov	r0, r6
  466fb4:	ebfead6e 	bl	412574 <_ZNSt6vectorIjSaIjEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPjS1_EEjRKj>
  466fb8:	e5973058 	ldr	r3, [r7, #88]
  466fbc:	e5972054 	ldr	r2, [r7, #84]
  466fc0:	eafffd61 	b	46654c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xf0>
  466fc4:	e0622003 	rsb	r2, r2, r3
  466fc8:	e1b02122 	lsrs	r2, r2, #2
  466fcc:	1a000008 	bne	466ff4 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xb98>
  466fd0:	e59f0094 	ldr	r0, [pc, #148]	; 46706c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc10>
  466fd4:	e30016bd 	movw	r1, #1725	; 0x6bd
  466fd8:	e59f2090 	ldr	r2, [pc, #144]	; 467070 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc14>
  466fdc:	e59f3090 	ldr	r3, [pc, #144]	; 467074 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0xc18>
  466fe0:	e08f0000 	add	r0, pc, r0
  466fe4:	e08f2002 	add	r2, pc, r2
  466fe8:	e08f3003 	add	r3, pc, r3
  466fec:	ebfc28e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466ff0:	e5973058 	ldr	r3, [r7, #88]
  466ff4:	e5132004 	ldr	r2, [r3, #-4]
  466ff8:	e3e01000 	mvn	r1, #0	; 0x0
  466ffc:	e1c24411 	bic	r4, r2, r1, lsl r4
  467000:	e5034004 	str	r4, [r3, #-4]
  467004:	e5973058 	ldr	r3, [r7, #88]
  467008:	e5972054 	ldr	r2, [r7, #84]
  46700c:	eafffd5f 	b	466590 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x134>
  467010:	e59d102c 	ldr	r1, [sp, #44]
  467014:	e5913000 	ldr	r3, [r1]
  467018:	e513000c 	ldr	r0, [r3, #-12]
  46701c:	e0810000 	add	r0, r1, r0
  467020:	ebfc896d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  467024:	eafffe69 	b	4669d0 <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE+0x574>
  467028:	00a1f028 	.word	0x00a1f028
  46702c:	008c8004 	.word	0x008c8004
  467030:	008d3cb4 	.word	0x008d3cb4
  467034:	008c81ec 	.word	0x008c81ec
  467038:	008c7f9c 	.word	0x008c7f9c
  46703c:	008c7148 	.word	0x008c7148
  467040:	008c7fcc 	.word	0x008c7fcc
  467044:	008d42d0 	.word	0x008d42d0
  467048:	008d4008 	.word	0x008d4008
  46704c:	00929e08 	.word	0x00929e08
  467050:	008c7b90 	.word	0x008c7b90
  467054:	008d3f34 	.word	0x008d3f34
  467058:	008c70dc 	.word	0x008c70dc
  46705c:	00929d40 	.word	0x00929d40
  467060:	00003e38 	.word	0x00003e38
  467064:	008c7684 	.word	0x008c7684
  467068:	008d36e4 	.word	0x008d36e4
  46706c:	008c7590 	.word	0x008c7590
  467070:	008d2488 	.word	0x008d2488
  467074:	008c75e0 	.word	0x008c75e0
