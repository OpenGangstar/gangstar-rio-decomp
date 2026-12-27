/* _ZN7Structs16VehicleSoundPack4ReadER10DataStream
 * Structs::VehicleSoundPack::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7799
 * Address: 0x0053f500  Size: 0x624
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7799
 * Status: analysis listing
 */

0053f500 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream>:
  53f500:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  53f504:	e1a04000 	mov	r4, r0
  53f508:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  53f50c:	e1a00001 	mov	r0, r1
  53f510:	e1a05001 	mov	r5, r1
  53f514:	ebffd7d7 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f518:	e1a01004 	mov	r1, r4
  53f51c:	e59f75f8 	ldr	r7, [pc, #1528]	; 53fb1c <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x61c>
  53f520:	e59f65f8 	ldr	r6, [pc, #1528]	; 53fb20 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x620>
  53f524:	e2848038 	add	r8, r4, #56	; 0x38
  53f528:	e08f7007 	add	r7, pc, r7
  53f52c:	e4810004 	str	r0, [r1], #4
  53f530:	e1a00005 	mov	r0, r5
  53f534:	ebffd846 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53f538:	e1a00005 	mov	r0, r5
  53f53c:	ebffd7a9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f540:	e5840008 	str	r0, [r4, #8]
  53f544:	e1a00005 	mov	r0, r5
  53f548:	ebffd781 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f54c:	e5c4000c 	strb	r0, [r4, #12]
  53f550:	e1a00005 	mov	r0, r5
  53f554:	ebffd7c7 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f558:	e5840010 	str	r0, [r4, #16]
  53f55c:	e1a00005 	mov	r0, r5
  53f560:	ebffd77b 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f564:	e5c40014 	strb	r0, [r4, #20]
  53f568:	e1a00005 	mov	r0, r5
  53f56c:	ebffd778 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f570:	e5c40015 	strb	r0, [r4, #21]
  53f574:	e1a00005 	mov	r0, r5
  53f578:	ebffd775 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f57c:	e5c40016 	strb	r0, [r4, #22]
  53f580:	e1a00005 	mov	r0, r5
  53f584:	ebffd772 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f588:	e5c40017 	strb	r0, [r4, #23]
  53f58c:	e1a00005 	mov	r0, r5
  53f590:	ebffd76f 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f594:	e5c40018 	strb	r0, [r4, #24]
  53f598:	e1a00005 	mov	r0, r5
  53f59c:	ebffd76c 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f5a0:	e5c40019 	strb	r0, [r4, #25]
  53f5a4:	e1a00005 	mov	r0, r5
  53f5a8:	ebffd769 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f5ac:	e5c4001a 	strb	r0, [r4, #26]
  53f5b0:	e1a00005 	mov	r0, r5
  53f5b4:	ebffd766 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f5b8:	e5c4001b 	strb	r0, [r4, #27]
  53f5bc:	e1a00005 	mov	r0, r5
  53f5c0:	ebffd763 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  53f5c4:	e5c4001c 	strb	r0, [r4, #28]
  53f5c8:	e1a00005 	mov	r0, r5
  53f5cc:	ebffd785 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f5d0:	e5840020 	str	r0, [r4, #32]
  53f5d4:	e1a00005 	mov	r0, r5
  53f5d8:	ebffd782 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f5dc:	e5840024 	str	r0, [r4, #36]
  53f5e0:	e1a00005 	mov	r0, r5
  53f5e4:	ebffd77f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f5e8:	e5840028 	str	r0, [r4, #40]
  53f5ec:	e1a00005 	mov	r0, r5
  53f5f0:	ebffd77c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f5f4:	e584002c 	str	r0, [r4, #44]
  53f5f8:	e1a00005 	mov	r0, r5
  53f5fc:	ebffd779 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f600:	e5840030 	str	r0, [r4, #48]
  53f604:	e1a00005 	mov	r0, r5
  53f608:	ebffd776 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f60c:	e5840034 	str	r0, [r4, #52]
  53f610:	e1a00005 	mov	r0, r5
  53f614:	ebffd773 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f618:	e28d2018 	add	r2, sp, #24	; 0x18
  53f61c:	e7976006 	ldr	r6, [r7, r6]
  53f620:	e286600c 	add	r6, r6, #12	; 0xc
  53f624:	e5226010 	str	r6, [r2, #-16]!
  53f628:	e1a01000 	mov	r1, r0
  53f62c:	e1a00008 	mov	r0, r8
  53f630:	ebfad85b 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53f634:	e59d0008 	ldr	r0, [sp, #8]
  53f638:	e28d1014 	add	r1, sp, #20	; 0x14
  53f63c:	e240000c 	sub	r0, r0, #12	; 0xc
  53f640:	ebfb1686 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53f644:	e5943038 	ldr	r3, [r4, #56]
  53f648:	e594203c 	ldr	r2, [r4, #60]
  53f64c:	e0632002 	rsb	r2, r3, r2
  53f650:	e1b02122 	lsrs	r2, r2, #2
  53f654:	0a00000b 	beq	53f688 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x188>
  53f658:	e3a01000 	mov	r1, #0	; 0x0
  53f65c:	e1a07001 	mov	r7, r1
  53f660:	e0831101 	add	r1, r3, r1, lsl #2
  53f664:	e1a00005 	mov	r0, r5
  53f668:	ebffd7f9 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53f66c:	e5943038 	ldr	r3, [r4, #56]
  53f670:	e594203c 	ldr	r2, [r4, #60]
  53f674:	e2877001 	add	r7, r7, #1	; 0x1
  53f678:	e1a01007 	mov	r1, r7
  53f67c:	e0632002 	rsb	r2, r3, r2
  53f680:	e1570142 	cmp	r7, r2, asr #2
  53f684:	3afffff5 	bcc	53f660 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x160>
  53f688:	e1a00005 	mov	r0, r5
  53f68c:	ebffd755 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f690:	e1a01000 	mov	r1, r0
  53f694:	e2840044 	add	r0, r4, #68	; 0x44
  53f698:	eb003c18 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f69c:	e5948044 	ldr	r8, [r4, #68]
  53f6a0:	e5943048 	ldr	r3, [r4, #72]
  53f6a4:	e0683003 	rsb	r3, r8, r3
  53f6a8:	e1b03123 	lsrs	r3, r3, #2
  53f6ac:	0a00000b 	beq	53f6e0 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x1e0>
  53f6b0:	e3a0a000 	mov	sl, #0	; 0x0
  53f6b4:	e1a0700a 	mov	r7, sl
  53f6b8:	e1a00005 	mov	r0, r5
  53f6bc:	e2877001 	add	r7, r7, #1	; 0x1
  53f6c0:	ebffd748 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f6c4:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f6c8:	e1a0a007 	mov	sl, r7
  53f6cc:	e5948044 	ldr	r8, [r4, #68]
  53f6d0:	e5943048 	ldr	r3, [r4, #72]
  53f6d4:	e0683003 	rsb	r3, r8, r3
  53f6d8:	e1570143 	cmp	r7, r3, asr #2
  53f6dc:	3afffff5 	bcc	53f6b8 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x1b8>
  53f6e0:	e1a00005 	mov	r0, r5
  53f6e4:	ebffd73f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f6e8:	e1a01000 	mov	r1, r0
  53f6ec:	e2840050 	add	r0, r4, #80	; 0x50
  53f6f0:	eb003c02 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f6f4:	e5948050 	ldr	r8, [r4, #80]
  53f6f8:	e5943054 	ldr	r3, [r4, #84]
  53f6fc:	e0683003 	rsb	r3, r8, r3
  53f700:	e1b03123 	lsrs	r3, r3, #2
  53f704:	0a00000b 	beq	53f738 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x238>
  53f708:	e3a0a000 	mov	sl, #0	; 0x0
  53f70c:	e1a0700a 	mov	r7, sl
  53f710:	e1a00005 	mov	r0, r5
  53f714:	e2877001 	add	r7, r7, #1	; 0x1
  53f718:	ebffd732 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f71c:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f720:	e1a0a007 	mov	sl, r7
  53f724:	e5948050 	ldr	r8, [r4, #80]
  53f728:	e5943054 	ldr	r3, [r4, #84]
  53f72c:	e0683003 	rsb	r3, r8, r3
  53f730:	e1570143 	cmp	r7, r3, asr #2
  53f734:	3afffff5 	bcc	53f710 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x210>
  53f738:	e1a00005 	mov	r0, r5
  53f73c:	ebffd729 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f740:	e1a01000 	mov	r1, r0
  53f744:	e284005c 	add	r0, r4, #92	; 0x5c
  53f748:	eb003bec 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f74c:	e594805c 	ldr	r8, [r4, #92]
  53f750:	e5943060 	ldr	r3, [r4, #96]
  53f754:	e0683003 	rsb	r3, r8, r3
  53f758:	e1b03123 	lsrs	r3, r3, #2
  53f75c:	0a00000b 	beq	53f790 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x290>
  53f760:	e3a0a000 	mov	sl, #0	; 0x0
  53f764:	e1a0700a 	mov	r7, sl
  53f768:	e1a00005 	mov	r0, r5
  53f76c:	e2877001 	add	r7, r7, #1	; 0x1
  53f770:	ebffd71c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f774:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f778:	e1a0a007 	mov	sl, r7
  53f77c:	e594805c 	ldr	r8, [r4, #92]
  53f780:	e5943060 	ldr	r3, [r4, #96]
  53f784:	e0683003 	rsb	r3, r8, r3
  53f788:	e1570143 	cmp	r7, r3, asr #2
  53f78c:	3afffff5 	bcc	53f768 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x268>
  53f790:	e1a00005 	mov	r0, r5
  53f794:	e284706c 	add	r7, r4, #108	; 0x6c
  53f798:	ebffd736 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f79c:	e5840068 	str	r0, [r4, #104]
  53f7a0:	e1a00005 	mov	r0, r5
  53f7a4:	ebffd70f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f7a8:	e28d2018 	add	r2, sp, #24	; 0x18
  53f7ac:	e5226014 	str	r6, [r2, #-20]!
  53f7b0:	e1a01000 	mov	r1, r0
  53f7b4:	e1a00007 	mov	r0, r7
  53f7b8:	ebfad7f9 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53f7bc:	e59d0004 	ldr	r0, [sp, #4]
  53f7c0:	e28d1010 	add	r1, sp, #16	; 0x10
  53f7c4:	e240000c 	sub	r0, r0, #12	; 0xc
  53f7c8:	ebfb1624 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53f7cc:	e594306c 	ldr	r3, [r4, #108]
  53f7d0:	e5942070 	ldr	r2, [r4, #112]
  53f7d4:	e0632002 	rsb	r2, r3, r2
  53f7d8:	e1b02122 	lsrs	r2, r2, #2
  53f7dc:	0a00000b 	beq	53f810 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x310>
  53f7e0:	e3a01000 	mov	r1, #0	; 0x0
  53f7e4:	e1a07001 	mov	r7, r1
  53f7e8:	e0831101 	add	r1, r3, r1, lsl #2
  53f7ec:	e1a00005 	mov	r0, r5
  53f7f0:	ebffd797 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53f7f4:	e594306c 	ldr	r3, [r4, #108]
  53f7f8:	e5942070 	ldr	r2, [r4, #112]
  53f7fc:	e2877001 	add	r7, r7, #1	; 0x1
  53f800:	e1a01007 	mov	r1, r7
  53f804:	e0632002 	rsb	r2, r3, r2
  53f808:	e1570142 	cmp	r7, r2, asr #2
  53f80c:	3afffff5 	bcc	53f7e8 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x2e8>
  53f810:	e1a00005 	mov	r0, r5
  53f814:	ebffd6f3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f818:	e1a01000 	mov	r1, r0
  53f81c:	e2840078 	add	r0, r4, #120	; 0x78
  53f820:	eb003bb6 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f824:	e5948078 	ldr	r8, [r4, #120]
  53f828:	e594307c 	ldr	r3, [r4, #124]
  53f82c:	e0683003 	rsb	r3, r8, r3
  53f830:	e1b03123 	lsrs	r3, r3, #2
  53f834:	0a00000b 	beq	53f868 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x368>
  53f838:	e3a0a000 	mov	sl, #0	; 0x0
  53f83c:	e1a0700a 	mov	r7, sl
  53f840:	e1a00005 	mov	r0, r5
  53f844:	e2877001 	add	r7, r7, #1	; 0x1
  53f848:	ebffd6e6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f84c:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f850:	e1a0a007 	mov	sl, r7
  53f854:	e5948078 	ldr	r8, [r4, #120]
  53f858:	e594307c 	ldr	r3, [r4, #124]
  53f85c:	e0683003 	rsb	r3, r8, r3
  53f860:	e1570143 	cmp	r7, r3, asr #2
  53f864:	3afffff5 	bcc	53f840 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x340>
  53f868:	e1a00005 	mov	r0, r5
  53f86c:	ebffd6dd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f870:	e1a01000 	mov	r1, r0
  53f874:	e2840084 	add	r0, r4, #132	; 0x84
  53f878:	eb003ba0 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f87c:	e5948084 	ldr	r8, [r4, #132]
  53f880:	e5943088 	ldr	r3, [r4, #136]
  53f884:	e0683003 	rsb	r3, r8, r3
  53f888:	e1b03123 	lsrs	r3, r3, #2
  53f88c:	0a00000b 	beq	53f8c0 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x3c0>
  53f890:	e3a0a000 	mov	sl, #0	; 0x0
  53f894:	e1a0700a 	mov	r7, sl
  53f898:	e1a00005 	mov	r0, r5
  53f89c:	e2877001 	add	r7, r7, #1	; 0x1
  53f8a0:	ebffd6d0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f8a4:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f8a8:	e1a0a007 	mov	sl, r7
  53f8ac:	e5948084 	ldr	r8, [r4, #132]
  53f8b0:	e5943088 	ldr	r3, [r4, #136]
  53f8b4:	e0683003 	rsb	r3, r8, r3
  53f8b8:	e1570143 	cmp	r7, r3, asr #2
  53f8bc:	3afffff5 	bcc	53f898 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x398>
  53f8c0:	e1a00005 	mov	r0, r5
  53f8c4:	ebffd6c7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f8c8:	e1a01000 	mov	r1, r0
  53f8cc:	e2840090 	add	r0, r4, #144	; 0x90
  53f8d0:	eb003b8a 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f8d4:	e5948090 	ldr	r8, [r4, #144]
  53f8d8:	e5943094 	ldr	r3, [r4, #148]
  53f8dc:	e0683003 	rsb	r3, r8, r3
  53f8e0:	e1b03123 	lsrs	r3, r3, #2
  53f8e4:	0a00000b 	beq	53f918 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x418>
  53f8e8:	e3a0a000 	mov	sl, #0	; 0x0
  53f8ec:	e1a0700a 	mov	r7, sl
  53f8f0:	e1a00005 	mov	r0, r5
  53f8f4:	e2877001 	add	r7, r7, #1	; 0x1
  53f8f8:	ebffd6ba 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f8fc:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f900:	e1a0a007 	mov	sl, r7
  53f904:	e5948090 	ldr	r8, [r4, #144]
  53f908:	e5943094 	ldr	r3, [r4, #148]
  53f90c:	e0683003 	rsb	r3, r8, r3
  53f910:	e1570143 	cmp	r7, r3, asr #2
  53f914:	3afffff5 	bcc	53f8f0 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x3f0>
  53f918:	e1a00005 	mov	r0, r5
  53f91c:	ebffd6d5 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f920:	e584009c 	str	r0, [r4, #156]
  53f924:	e1a00005 	mov	r0, r5
  53f928:	ebffd6ae 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f92c:	e58400a0 	str	r0, [r4, #160]
  53f930:	e1a00005 	mov	r0, r5
  53f934:	ebffd6ab 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f938:	e58400a4 	str	r0, [r4, #164]
  53f93c:	e1a00005 	mov	r0, r5
  53f940:	ebffd6a8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f944:	e58400a8 	str	r0, [r4, #168]
  53f948:	e1a00005 	mov	r0, r5
  53f94c:	ebffd6a5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f950:	e58400ac 	str	r0, [r4, #172]
  53f954:	e1a00005 	mov	r0, r5
  53f958:	ebffd6a2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f95c:	e58400b0 	str	r0, [r4, #176]
  53f960:	e1a00005 	mov	r0, r5
  53f964:	ebffd6c3 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f968:	e58400b4 	str	r0, [r4, #180]
  53f96c:	e1a00005 	mov	r0, r5
  53f970:	ebffd69c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f974:	e28410bc 	add	r1, r4, #188	; 0xbc
  53f978:	e58400b8 	str	r0, [r4, #184]
  53f97c:	e1a00005 	mov	r0, r5
  53f980:	ebffd733 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53f984:	e1a00005 	mov	r0, r5
  53f988:	ebffd6ba 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53f98c:	e28410c4 	add	r1, r4, #196	; 0xc4
  53f990:	e58400c0 	str	r0, [r4, #192]
  53f994:	e1a00005 	mov	r0, r5
  53f998:	ebffd72d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53f99c:	e1a00005 	mov	r0, r5
  53f9a0:	ebffd690 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f9a4:	e58400c8 	str	r0, [r4, #200]
  53f9a8:	e1a00005 	mov	r0, r5
  53f9ac:	ebffd68d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f9b0:	e58400cc 	str	r0, [r4, #204]
  53f9b4:	e1a00005 	mov	r0, r5
  53f9b8:	ebffd68a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f9bc:	e1a01000 	mov	r1, r0
  53f9c0:	e28400d0 	add	r0, r4, #208	; 0xd0
  53f9c4:	eb003b4d 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f9c8:	e59480d0 	ldr	r8, [r4, #208]
  53f9cc:	e59430d4 	ldr	r3, [r4, #212]
  53f9d0:	e0683003 	rsb	r3, r8, r3
  53f9d4:	e1b03123 	lsrs	r3, r3, #2
  53f9d8:	0a00000b 	beq	53fa0c <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x50c>
  53f9dc:	e3a0a000 	mov	sl, #0	; 0x0
  53f9e0:	e1a0700a 	mov	r7, sl
  53f9e4:	e1a00005 	mov	r0, r5
  53f9e8:	e2877001 	add	r7, r7, #1	; 0x1
  53f9ec:	ebffd67d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53f9f0:	e788010a 	str	r0, [r8, sl, lsl #2]
  53f9f4:	e1a0a007 	mov	sl, r7
  53f9f8:	e59480d0 	ldr	r8, [r4, #208]
  53f9fc:	e59430d4 	ldr	r3, [r4, #212]
  53fa00:	e0683003 	rsb	r3, r8, r3
  53fa04:	e1570143 	cmp	r7, r3, asr #2
  53fa08:	3afffff5 	bcc	53f9e4 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x4e4>
  53fa0c:	e1a00005 	mov	r0, r5
  53fa10:	e28470dc 	add	r7, r4, #220	; 0xdc
  53fa14:	ebffd673 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fa18:	e28d2018 	add	r2, sp, #24	; 0x18
  53fa1c:	e5226018 	str	r6, [r2, #-24]!
  53fa20:	e1a0200d 	mov	r2, sp
  53fa24:	e1a01000 	mov	r1, r0
  53fa28:	e1a00007 	mov	r0, r7
  53fa2c:	ebfad75c 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53fa30:	e59d0000 	ldr	r0, [sp]
  53fa34:	e28d100c 	add	r1, sp, #12	; 0xc
  53fa38:	e240000c 	sub	r0, r0, #12	; 0xc
  53fa3c:	ebfb1587 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53fa40:	e59430dc 	ldr	r3, [r4, #220]
  53fa44:	e59420e0 	ldr	r2, [r4, #224]
  53fa48:	e0632002 	rsb	r2, r3, r2
  53fa4c:	e1b02122 	lsrs	r2, r2, #2
  53fa50:	0a00000b 	beq	53fa84 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x584>
  53fa54:	e3a01000 	mov	r1, #0	; 0x0
  53fa58:	e1a06001 	mov	r6, r1
  53fa5c:	e0831101 	add	r1, r3, r1, lsl #2
  53fa60:	e1a00005 	mov	r0, r5
  53fa64:	ebffd6fa 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53fa68:	e59430dc 	ldr	r3, [r4, #220]
  53fa6c:	e59420e0 	ldr	r2, [r4, #224]
  53fa70:	e2866001 	add	r6, r6, #1	; 0x1
  53fa74:	e1a01006 	mov	r1, r6
  53fa78:	e0632002 	rsb	r2, r3, r2
  53fa7c:	e1560142 	cmp	r6, r2, asr #2
  53fa80:	3afffff5 	bcc	53fa5c <_ZN7Structs16VehicleSoundPack4ReadER10DataStream+0x55c>
  53fa84:	e1a00005 	mov	r0, r5
  53fa88:	ebffd67a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53fa8c:	e28410ec 	add	r1, r4, #236	; 0xec
  53fa90:	e58400e8 	str	r0, [r4, #232]
  53fa94:	e1a00005 	mov	r0, r5
  53fa98:	ebffd6ed 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53fa9c:	e1a00005 	mov	r0, r5
  53faa0:	ebffd674 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53faa4:	e58400f0 	str	r0, [r4, #240]
  53faa8:	e1a00005 	mov	r0, r5
  53faac:	ebffd64d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fab0:	e58400f4 	str	r0, [r4, #244]
  53fab4:	e1a00005 	mov	r0, r5
  53fab8:	ebffd64a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fabc:	e58400f8 	str	r0, [r4, #248]
  53fac0:	e1a00005 	mov	r0, r5
  53fac4:	ebffd647 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fac8:	e2841c01 	add	r1, r4, #256	; 0x100
  53facc:	e58400fc 	str	r0, [r4, #252]
  53fad0:	e1a00005 	mov	r0, r5
  53fad4:	ebffd6de 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53fad8:	e1a00005 	mov	r0, r5
  53fadc:	ebffd665 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53fae0:	e5840104 	str	r0, [r4, #260]
  53fae4:	e1a00005 	mov	r0, r5
  53fae8:	ebffd662 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  53faec:	e5840108 	str	r0, [r4, #264]
  53faf0:	e1a00005 	mov	r0, r5
  53faf4:	ebffd63b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53faf8:	e584010c 	str	r0, [r4, #268]
  53fafc:	e1a00005 	mov	r0, r5
  53fb00:	ebffd638 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fb04:	e5840110 	str	r0, [r4, #272]
  53fb08:	e1a00005 	mov	r0, r5
  53fb0c:	ebffd635 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53fb10:	e5840114 	str	r0, [r4, #276]
  53fb14:	e28dd01c 	add	sp, sp, #28	; 0x1c
  53fb18:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  53fb1c:	00945f7c 	.word	0x00945f7c
  53fb20:	000041b8 	.word	0x000041b8
