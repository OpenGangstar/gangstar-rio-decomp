/* _ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CarRentalShop::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5876
 * Address: 0x006304b4  Size: 0x4b4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5876
 * Status: analysis listing
 */

006304b4 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  6304b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6304b8:	e59f5484 	ldr	r5, [pc, #1156]	; 630944 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x490>
  6304bc:	e59f3484 	ldr	r3, [pc, #1156]	; 630948 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x494>
  6304c0:	e24ddd13 	sub	sp, sp, #1216	; 0x4c0
  6304c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  6304c8:	e08f5005 	add	r5, pc, r5
  6304cc:	e28d20a8 	add	r2, sp, #168	; 0xa8
  6304d0:	e1a04000 	mov	r4, r0
  6304d4:	e58d3044 	str	r3, [sp, #68]
  6304d8:	e2422004 	sub	r2, r2, #4	; 0x4
  6304dc:	e7953003 	ldr	r3, [r5, r3]
  6304e0:	e28de098 	add	lr, sp, #152	; 0x98
  6304e4:	e58d1030 	str	r1, [sp, #48]
  6304e8:	e24ee004 	sub	lr, lr, #4	; 0x4
  6304ec:	e59f1458 	ldr	r1, [pc, #1112]	; 63094c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x498>
  6304f0:	e5933000 	ldr	r3, [r3]
  6304f4:	e58d2028 	str	r2, [sp, #40]
  6304f8:	e08f1001 	add	r1, pc, r1
  6304fc:	e3a02001 	mov	r2, #1	; 0x1
  630500:	e59d0028 	ldr	r0, [sp, #40]
  630504:	e58de01c 	str	lr, [sp, #28]
  630508:	e58d34c4 	str	r3, [sp, #1220]
  63050c:	ebfc1749 	bl	536238 <_ZN9ResStreamC1EPKci>
  630510:	e59d1028 	ldr	r1, [sp, #40]
  630514:	e3a02000 	mov	r2, #0	; 0x0
  630518:	e59d001c 	ldr	r0, [sp, #28]
  63051c:	ebfc1352 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  630520:	e59d001c 	ldr	r0, [sp, #28]
  630524:	ebfc13af 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  630528:	e59f7420 	ldr	r7, [pc, #1056]	; 630950 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x49c>
  63052c:	e3073aec 	movw	r3, #31468	; 0x7aec
  630530:	e3403001 	movt	r3, #1	; 0x1
  630534:	e7952007 	ldr	r2, [r5, r7]
  630538:	e58d0020 	str	r0, [sp, #32]
  63053c:	e594000c 	ldr	r0, [r4, #12]
  630540:	e59d1020 	ldr	r1, [sp, #32]
  630544:	e5840010 	str	r0, [r4, #16]
  630548:	e592c000 	ldr	ip, [r2]
  63054c:	e59de030 	ldr	lr, [sp, #48]
  630550:	e59f03fc 	ldr	r0, [pc, #1020]	; 630954 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4a0>
  630554:	e79c3003 	ldr	r3, [ip, r3]
  630558:	e08f0000 	add	r0, pc, r0
  63055c:	e59e2000 	ldr	r2, [lr]
  630560:	e58d3010 	str	r3, [sp, #16]
  630564:	eb0b5267 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  630568:	e59d0020 	ldr	r0, [sp, #32]
  63056c:	e3500000 	cmp	r0, #0	; 0x0
  630570:	da00008a 	ble	6307a0 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ec>
  630574:	e59f13dc 	ldr	r1, [pc, #988]	; 630958 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4a4>
  630578:	e28d3058 	add	r3, sp, #88	; 0x58
  63057c:	e59f83d8 	ldr	r8, [pc, #984]	; 63095c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4a8>
  630580:	e3076ae8 	movw	r6, #31464	; 0x7ae8
  630584:	e58d3024 	str	r3, [sp, #36]
  630588:	e3a02000 	mov	r2, #0	; 0x0
  63058c:	e59de024 	ldr	lr, [sp, #36]
  630590:	e3406001 	movt	r6, #1	; 0x1
  630594:	e58d2018 	str	r2, [sp, #24]
  630598:	e08f8008 	add	r8, pc, r8
  63059c:	e7953001 	ldr	r3, [r5, r1]
  6305a0:	e24ee00c 	sub	lr, lr, #12	; 0xc
  6305a4:	e59f23b4 	ldr	r2, [pc, #948]	; 630960 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4ac>
  6305a8:	e283300c 	add	r3, r3, #12	; 0xc
  6305ac:	e58d1034 	str	r1, [sp, #52]
  6305b0:	e08f2002 	add	r2, pc, r2
  6305b4:	e58de024 	str	lr, [sp, #36]
  6305b8:	e58d2040 	str	r2, [sp, #64]
  6305bc:	e58d3038 	str	r3, [sp, #56]
  6305c0:	e59d001c 	ldr	r0, [sp, #28]
  6305c4:	e3a01004 	mov	r1, #4	; 0x4
  6305c8:	ebfc135b 	bl	53533c <_ZN10DataStream4SkipEi>
  6305cc:	e59d3038 	ldr	r3, [sp, #56]
  6305d0:	e59d101c 	ldr	r1, [sp, #28]
  6305d4:	e3a02000 	mov	r2, #0	; 0x0
  6305d8:	e59d0024 	ldr	r0, [sp, #36]
  6305dc:	e58d2050 	str	r2, [sp, #80]
  6305e0:	e58d2054 	str	r2, [sp, #84]
  6305e4:	e58d2058 	str	r2, [sp, #88]
  6305e8:	e58d205c 	str	r2, [sp, #92]
  6305ec:	e58d2060 	str	r2, [sp, #96]
  6305f0:	e58d2064 	str	r2, [sp, #100]
  6305f4:	e58d2068 	str	r2, [sp, #104]
  6305f8:	e58d206c 	str	r2, [sp, #108]
  6305fc:	e58d2070 	str	r2, [sp, #112]
  630600:	e58d3074 	str	r3, [sp, #116]
  630604:	e58d207c 	str	r2, [sp, #124]
  630608:	e58d2080 	str	r2, [sp, #128]
  63060c:	e58d2084 	str	r2, [sp, #132]
  630610:	e58d2088 	str	r2, [sp, #136]
  630614:	e58d208c 	str	r2, [sp, #140]
  630618:	e58d2090 	str	r2, [sp, #144]
  63061c:	ebfffbd3 	bl	62f570 <_ZN7Structs9ShopStock4ReadER10DataStream>
  630620:	e59d0040 	ldr	r0, [sp, #64]
  630624:	e59d1074 	ldr	r1, [sp, #116]
  630628:	eb0b5236 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  63062c:	e59de030 	ldr	lr, [sp, #48]
  630630:	e59d2074 	ldr	r2, [sp, #116]
  630634:	e59e3000 	ldr	r3, [lr]
  630638:	e1a00002 	mov	r0, r2
  63063c:	e512900c 	ldr	r9, [r2, #-12]
  630640:	e1a01003 	mov	r1, r3
  630644:	e513a00c 	ldr	sl, [r3, #-12]
  630648:	e15a0009 	cmp	sl, r9
  63064c:	31a0200a 	movcc	r2, sl
  630650:	21a02009 	movcs	r2, r9
  630654:	ebf501ae 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  630658:	e3500000 	cmp	r0, #0	; 0x0
  63065c:	1a00002a 	bne	63070c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  630660:	e159000a 	cmp	r9, sl
  630664:	1a000028 	bne	63070c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  630668:	e59d0054 	ldr	r0, [sp, #84]
  63066c:	e59d9050 	ldr	r9, [sp, #80]
  630670:	e1590000 	cmp	r9, r0
  630674:	e58d0014 	str	r0, [sp, #20]
  630678:	0a000023 	beq	63070c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  63067c:	e59d1010 	ldr	r1, [sp, #16]
  630680:	e591a03c 	ldr	sl, [r1, #60]
  630684:	e591b040 	ldr	fp, [r1, #64]
  630688:	e15a000b 	cmp	sl, fp
  63068c:	1a000003 	bne	6306a0 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ec>
  630690:	ea000019 	b	6306fc <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x248>
  630694:	e28aa03c 	add	sl, sl, #60	; 0x3c
  630698:	e15b000a 	cmp	fp, sl
  63069c:	0a000016 	beq	6306fc <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x248>
  6306a0:	e5991000 	ldr	r1, [r9]
  6306a4:	e59a3004 	ldr	r3, [sl, #4]
  6306a8:	e1510003 	cmp	r1, r3
  6306ac:	1afffff8 	bne	630694 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e0>
  6306b0:	e7953007 	ldr	r3, [r5, r7]
  6306b4:	e5933000 	ldr	r3, [r3]
  6306b8:	e7930006 	ldr	r0, [r3, r6]
  6306bc:	ebfbcfa1 	bl	524548 <_ZNK13StringManager9getStringEi>
  6306c0:	e1a01000 	mov	r1, r0
  6306c4:	e1a00008 	mov	r0, r8
  6306c8:	eb0b520e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6306cc:	e5943010 	ldr	r3, [r4, #16]
  6306d0:	e5942014 	ldr	r2, [r4, #20]
  6306d4:	e1530002 	cmp	r3, r2
  6306d8:	0a00003f 	beq	6307dc <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x328>
  6306dc:	e3530000 	cmp	r3, #0	; 0x0
  6306e0:	1583a000 	strne	sl, [r3]
  6306e4:	e28aa03c 	add	sl, sl, #60	; 0x3c
  6306e8:	15943010 	ldrne	r3, [r4, #16]
  6306ec:	e15b000a 	cmp	fp, sl
  6306f0:	e2833004 	add	r3, r3, #4	; 0x4
  6306f4:	e5843010 	str	r3, [r4, #16]
  6306f8:	1affffe8 	bne	6306a0 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ec>
  6306fc:	e59d3014 	ldr	r3, [sp, #20]
  630700:	e2899004 	add	r9, r9, #4	; 0x4
  630704:	e1530009 	cmp	r3, r9
  630708:	1affffdb 	bne	63067c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c8>
  63070c:	e59d0088 	ldr	r0, [sp, #136]
  630710:	e3500000 	cmp	r0, #0	; 0x0
  630714:	0a000001 	beq	630720 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x26c>
  630718:	e3a01000 	mov	r1, #0	; 0x0
  63071c:	ebf56f17 	bl	38c380 <_Z10CustomFreePvi>
  630720:	e59d007c 	ldr	r0, [sp, #124]
  630724:	e3500000 	cmp	r0, #0	; 0x0
  630728:	0a000001 	beq	630734 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x280>
  63072c:	e3a01000 	mov	r1, #0	; 0x0
  630730:	ebf56f12 	bl	38c380 <_Z10CustomFreePvi>
  630734:	e59de034 	ldr	lr, [sp, #52]
  630738:	e59da074 	ldr	sl, [sp, #116]
  63073c:	e795300e 	ldr	r3, [r5, lr]
  630740:	e24aa00c 	sub	sl, sl, #12	; 0xc
  630744:	e15a0003 	cmp	sl, r3
  630748:	1a000073 	bne	63091c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x468>
  63074c:	e59d0068 	ldr	r0, [sp, #104]
  630750:	e3500000 	cmp	r0, #0	; 0x0
  630754:	0a000001 	beq	630760 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ac>
  630758:	e3a01000 	mov	r1, #0	; 0x0
  63075c:	ebf56f07 	bl	38c380 <_Z10CustomFreePvi>
  630760:	e59d005c 	ldr	r0, [sp, #92]
  630764:	e3500000 	cmp	r0, #0	; 0x0
  630768:	0a000001 	beq	630774 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2c0>
  63076c:	e3a01000 	mov	r1, #0	; 0x0
  630770:	ebf56f02 	bl	38c380 <_Z10CustomFreePvi>
  630774:	e59d0050 	ldr	r0, [sp, #80]
  630778:	e3500000 	cmp	r0, #0	; 0x0
  63077c:	0a000001 	beq	630788 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2d4>
  630780:	e3a01000 	mov	r1, #0	; 0x0
  630784:	ebf56efd 	bl	38c380 <_Z10CustomFreePvi>
  630788:	e59d0018 	ldr	r0, [sp, #24]
  63078c:	e59d1020 	ldr	r1, [sp, #32]
  630790:	e2800001 	add	r0, r0, #1	; 0x1
  630794:	e58d0018 	str	r0, [sp, #24]
  630798:	e1500001 	cmp	r0, r1
  63079c:	1affff87 	bne	6305c0 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  6307a0:	e59f31bc 	ldr	r3, [pc, #444]	; 630964 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4b0>
  6307a4:	e59d0028 	ldr	r0, [sp, #40]
  6307a8:	e7953003 	ldr	r3, [r5, r3]
  6307ac:	e2833008 	add	r3, r3, #8	; 0x8
  6307b0:	e58d3094 	str	r3, [sp, #148]
  6307b4:	ebfc16d2 	bl	536304 <_ZN9ResStreamD1Ev>
  6307b8:	e59d2044 	ldr	r2, [sp, #68]
  6307bc:	e7953002 	ldr	r3, [r5, r2]
  6307c0:	e59d24c4 	ldr	r2, [sp, #1220]
  6307c4:	e5933000 	ldr	r3, [r3]
  6307c8:	e1520003 	cmp	r2, r3
  6307cc:	1a00005b 	bne	630940 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x48c>
  6307d0:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  6307d4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  6307d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6307dc:	e594100c 	ldr	r1, [r4, #12]
  6307e0:	e0611003 	rsb	r1, r1, r3
  6307e4:	e1b01141 	asrs	r1, r1, #2
  6307e8:	03a0c001 	moveq	ip, #1	; 0x1
  6307ec:	0a000043 	beq	630900 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  6307f0:	e1a0c081 	lsl	ip, r1, #1
  6307f4:	e15c0001 	cmp	ip, r1
  6307f8:	33e0c103 	mvncc	ip, #-1073741824	; 0xc0000000
  6307fc:	2a00003f 	bcs	630900 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  630800:	e1a0c10c 	lsl	ip, ip, #2
  630804:	e58d1004 	str	r1, [sp, #4]
  630808:	e1a0000c 	mov	r0, ip
  63080c:	e58dc03c 	str	ip, [sp, #60]
  630810:	e58d2008 	str	r2, [sp, #8]
  630814:	e58d300c 	str	r3, [sp, #12]
  630818:	ebf56ed2 	bl	38c368 <_Z11CustomAllocj>
  63081c:	e99d000e 	ldmib	sp, {r1, r2, r3}
  630820:	e1a0c000 	mov	ip, r0
  630824:	e08c0101 	add	r0, ip, r1, lsl #2
  630828:	e3500000 	cmp	r0, #0	; 0x0
  63082c:	178ca101 	strne	sl, [ip, r1, lsl #2]
  630830:	e594100c 	ldr	r1, [r4, #12]
  630834:	e1530001 	cmp	r3, r1
  630838:	01a0300c 	moveq	r3, ip
  63083c:	0a00000d 	beq	630878 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c4>
  630840:	e2810004 	add	r0, r1, #4	; 0x4
  630844:	e3a03000 	mov	r3, #0	; 0x0
  630848:	e0600002 	rsb	r0, r0, r2
  63084c:	e3c00003 	bic	r0, r0, #3	; 0x3
  630850:	e2800004 	add	r0, r0, #4	; 0x4
  630854:	e08c2003 	add	r2, ip, r3
  630858:	e3520000 	cmp	r2, #0	; 0x0
  63085c:	17912003 	ldrne	r2, [r1, r3]
  630860:	178c2003 	strne	r2, [ip, r3]
  630864:	e2833004 	add	r3, r3, #4	; 0x4
  630868:	e1530000 	cmp	r3, r0
  63086c:	1afffff8 	bne	630854 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3a0>
  630870:	e0812003 	add	r2, r1, r3
  630874:	e08c3003 	add	r3, ip, r3
  630878:	e594e010 	ldr	lr, [r4, #16]
  63087c:	e2833004 	add	r3, r3, #4	; 0x4
  630880:	e58d302c 	str	r3, [sp, #44]
  630884:	e15e0002 	cmp	lr, r2
  630888:	0a00000e 	beq	6308c8 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  63088c:	e1a01002 	mov	r1, r2
  630890:	e3530000 	cmp	r3, #0	; 0x0
  630894:	15910000 	ldrne	r0, [r1]
  630898:	e2811004 	add	r1, r1, #4	; 0x4
  63089c:	15830000 	strne	r0, [r3]
  6308a0:	e15e0001 	cmp	lr, r1
  6308a4:	e2833004 	add	r3, r3, #4	; 0x4
  6308a8:	1afffff8 	bne	630890 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3dc>
  6308ac:	e2822004 	add	r2, r2, #4	; 0x4
  6308b0:	e59d002c 	ldr	r0, [sp, #44]
  6308b4:	e062300e 	rsb	r3, r2, lr
  6308b8:	e3c33003 	bic	r3, r3, #3	; 0x3
  6308bc:	e2833004 	add	r3, r3, #4	; 0x4
  6308c0:	e0800003 	add	r0, r0, r3
  6308c4:	e58d002c 	str	r0, [sp, #44]
  6308c8:	e594000c 	ldr	r0, [r4, #12]
  6308cc:	e3500000 	cmp	r0, #0	; 0x0
  6308d0:	0a000003 	beq	6308e4 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x430>
  6308d4:	e3a01000 	mov	r1, #0	; 0x0
  6308d8:	e58dc00c 	str	ip, [sp, #12]
  6308dc:	ebf56ea7 	bl	38c380 <_Z10CustomFreePvi>
  6308e0:	e59dc00c 	ldr	ip, [sp, #12]
  6308e4:	e59d202c 	ldr	r2, [sp, #44]
  6308e8:	e59d103c 	ldr	r1, [sp, #60]
  6308ec:	e584c00c 	str	ip, [r4, #12]
  6308f0:	e08c3001 	add	r3, ip, r1
  6308f4:	e5842010 	str	r2, [r4, #16]
  6308f8:	e5843014 	str	r3, [r4, #20]
  6308fc:	eaffff64 	b	630694 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e0>
  630900:	e3e0e103 	mvn	lr, #-1073741824	; 0xc0000000
  630904:	e15c000e 	cmp	ip, lr
  630908:	21a0c00e 	movcs	ip, lr
  63090c:	e35c0000 	cmp	ip, #0	; 0x0
  630910:	058dc03c 	streq	ip, [sp, #60]
  630914:	0affffc2 	beq	630824 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x370>
  630918:	eaffffb8 	b	630800 <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x34c>
  63091c:	e28a0008 	add	r0, sl, #8	; 0x8
  630920:	e3e01000 	mvn	r1, #0	; 0x0
  630924:	eb194d6d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  630928:	e3500000 	cmp	r0, #0	; 0x0
  63092c:	caffff86 	bgt	63074c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x298>
  630930:	e1a0000a 	mov	r0, sl
  630934:	e3a01000 	mov	r1, #0	; 0x0
  630938:	ebf56e90 	bl	38c380 <_Z10CustomFreePvi>
  63093c:	eaffff82 	b	63074c <_ZN13CarRentalShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x298>
  630940:	ebf50039 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  630944:	00854fdc 	.word	0x00854fdc
  630948:	00004038 	.word	0x00004038
  63094c:	00725c70 	.word	0x00725c70
  630950:	000047e0 	.word	0x000047e0
  630954:	00725c24 	.word	0x00725c24
  630958:	000041b8 	.word	0x000041b8
  63095c:	00725c08 	.word	0x00725c08
  630960:	00725be8 	.word	0x00725be8
  630964:	00003058 	.word	0x00003058
