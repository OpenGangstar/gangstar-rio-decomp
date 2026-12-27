/* _ZN7Structs7Vehicle4ReadER10DataStream
 * Structs::Vehicle::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22644
 * Address: 0x004cf4b0  Size: 0x390
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22644
 * Status: analysis listing
 */

004cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>:
  4cf4b0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cf4b4:	e1a05001 	mov	r5, r1
  4cf4b8:	e1a04000 	mov	r4, r0
  4cf4bc:	ebfd419e 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4cf4c0:	e1a00005 	mov	r0, r5
  4cf4c4:	eb0197a2 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf4c8:	e5c40064 	strb	r0, [r4, #100]
  4cf4cc:	e1a00005 	mov	r0, r5
  4cf4d0:	eb0197c4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf4d4:	e5840068 	str	r0, [r4, #104]
  4cf4d8:	e1a00005 	mov	r0, r5
  4cf4dc:	eb0197c1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf4e0:	e584006c 	str	r0, [r4, #108]
  4cf4e4:	e1a00005 	mov	r0, r5
  4cf4e8:	eb0197e2 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf4ec:	e5840070 	str	r0, [r4, #112]
  4cf4f0:	e1a00005 	mov	r0, r5
  4cf4f4:	eb019796 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf4f8:	e5c40074 	strb	r0, [r4, #116]
  4cf4fc:	e1a00005 	mov	r0, r5
  4cf500:	eb019793 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf504:	e5c40075 	strb	r0, [r4, #117]
  4cf508:	e1a00005 	mov	r0, r5
  4cf50c:	eb019790 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf510:	e5c40076 	strb	r0, [r4, #118]
  4cf514:	e1a00005 	mov	r0, r5
  4cf518:	eb0197b2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf51c:	e5840078 	str	r0, [r4, #120]
  4cf520:	e1a00005 	mov	r0, r5
  4cf524:	eb0197af 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf528:	e584007c 	str	r0, [r4, #124]
  4cf52c:	e1a00005 	mov	r0, r5
  4cf530:	eb0197ac 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf534:	e5840080 	str	r0, [r4, #128]
  4cf538:	e1a00005 	mov	r0, r5
  4cf53c:	eb0197a9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf540:	e5840084 	str	r0, [r4, #132]
  4cf544:	e1a00005 	mov	r0, r5
  4cf548:	eb0197a6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf54c:	e5840088 	str	r0, [r4, #136]
  4cf550:	e1a00005 	mov	r0, r5
  4cf554:	eb0197c7 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf558:	e584008c 	str	r0, [r4, #140]
  4cf55c:	e1a00005 	mov	r0, r5
  4cf560:	eb0197a0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf564:	e5840090 	str	r0, [r4, #144]
  4cf568:	e1a00005 	mov	r0, r5
  4cf56c:	eb0197c1 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf570:	e5840094 	str	r0, [r4, #148]
  4cf574:	e1a00005 	mov	r0, r5
  4cf578:	eb019775 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf57c:	e5c40098 	strb	r0, [r4, #152]
  4cf580:	e1a00005 	mov	r0, r5
  4cf584:	eb019797 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf588:	e1a01000 	mov	r1, r0
  4cf58c:	e284009c 	add	r0, r4, #156	; 0x9c
  4cf590:	eb01376f 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4cf594:	e594709c 	ldr	r7, [r4, #156]
  4cf598:	e59430a0 	ldr	r3, [r4, #160]
  4cf59c:	e0673003 	rsb	r3, r7, r3
  4cf5a0:	e1b03123 	lsrs	r3, r3, #2
  4cf5a4:	0a00000b 	beq	4cf5d8 <_ZN7Structs7Vehicle4ReadER10DataStream+0x128>
  4cf5a8:	e3a08000 	mov	r8, #0	; 0x0
  4cf5ac:	e1a06008 	mov	r6, r8
  4cf5b0:	e1a00005 	mov	r0, r5
  4cf5b4:	e2866001 	add	r6, r6, #1	; 0x1
  4cf5b8:	eb01978a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf5bc:	e7870108 	str	r0, [r7, r8, lsl #2]
  4cf5c0:	e1a08006 	mov	r8, r6
  4cf5c4:	e594709c 	ldr	r7, [r4, #156]
  4cf5c8:	e59430a0 	ldr	r3, [r4, #160]
  4cf5cc:	e0673003 	rsb	r3, r7, r3
  4cf5d0:	e1560143 	cmp	r6, r3, asr #2
  4cf5d4:	3afffff5 	bcc	4cf5b0 <_ZN7Structs7Vehicle4ReadER10DataStream+0x100>
  4cf5d8:	e1a00005 	mov	r0, r5
  4cf5dc:	eb019781 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf5e0:	e58400a8 	str	r0, [r4, #168]
  4cf5e4:	e1a00005 	mov	r0, r5
  4cf5e8:	eb01977e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf5ec:	e58400ac 	str	r0, [r4, #172]
  4cf5f0:	e1a00005 	mov	r0, r5
  4cf5f4:	eb01979f 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf5f8:	e58400b0 	str	r0, [r4, #176]
  4cf5fc:	e1a00005 	mov	r0, r5
  4cf600:	eb019778 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf604:	e58400b4 	str	r0, [r4, #180]
  4cf608:	e1a00005 	mov	r0, r5
  4cf60c:	eb019799 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf610:	e58400b8 	str	r0, [r4, #184]
  4cf614:	e1a00005 	mov	r0, r5
  4cf618:	eb019772 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf61c:	e58400bc 	str	r0, [r4, #188]
  4cf620:	e1a00005 	mov	r0, r5
  4cf624:	eb01976f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf628:	e58400c0 	str	r0, [r4, #192]
  4cf62c:	e1a00005 	mov	r0, r5
  4cf630:	eb019790 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf634:	e58400c4 	str	r0, [r4, #196]
  4cf638:	e1a00005 	mov	r0, r5
  4cf63c:	eb01978d 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf640:	e58400c8 	str	r0, [r4, #200]
  4cf644:	e1a00005 	mov	r0, r5
  4cf648:	eb01978a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf64c:	e58400cc 	str	r0, [r4, #204]
  4cf650:	e1a00005 	mov	r0, r5
  4cf654:	eb019763 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf658:	e28410d4 	add	r1, r4, #212	; 0xd4
  4cf65c:	e58400d0 	str	r0, [r4, #208]
  4cf660:	e1a00005 	mov	r0, r5
  4cf664:	eb0197fa 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4cf668:	e1a00005 	mov	r0, r5
  4cf66c:	eb019738 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf670:	e5c400d8 	strb	r0, [r4, #216]
  4cf674:	e1a00005 	mov	r0, r5
  4cf678:	eb01975a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf67c:	e58400dc 	str	r0, [r4, #220]
  4cf680:	e1a00005 	mov	r0, r5
  4cf684:	eb019757 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf688:	e58400e0 	str	r0, [r4, #224]
  4cf68c:	e1a00005 	mov	r0, r5
  4cf690:	eb01972f 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf694:	e5c400e4 	strb	r0, [r4, #228]
  4cf698:	e1a00005 	mov	r0, r5
  4cf69c:	eb01972c 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf6a0:	e5c400e5 	strb	r0, [r4, #229]
  4cf6a4:	e1a00005 	mov	r0, r5
  4cf6a8:	eb01974e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6ac:	e58400e8 	str	r0, [r4, #232]
  4cf6b0:	e1a00005 	mov	r0, r5
  4cf6b4:	eb01974b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6b8:	e58400ec 	str	r0, [r4, #236]
  4cf6bc:	e1a00005 	mov	r0, r5
  4cf6c0:	eb019723 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf6c4:	e5c400f0 	strb	r0, [r4, #240]
  4cf6c8:	e1a00005 	mov	r0, r5
  4cf6cc:	eb019745 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6d0:	e58400f4 	str	r0, [r4, #244]
  4cf6d4:	e1a00005 	mov	r0, r5
  4cf6d8:	eb019742 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6dc:	e58400f8 	str	r0, [r4, #248]
  4cf6e0:	e1a00005 	mov	r0, r5
  4cf6e4:	eb01973f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6e8:	e58400fc 	str	r0, [r4, #252]
  4cf6ec:	e1a00005 	mov	r0, r5
  4cf6f0:	eb01973c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf6f4:	e2841f41 	add	r1, r4, #260	; 0x104
  4cf6f8:	e5840100 	str	r0, [r4, #256]
  4cf6fc:	e1a00005 	mov	r0, r5
  4cf700:	eb0197d3 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4cf704:	e1a00005 	mov	r0, r5
  4cf708:	eb019736 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf70c:	e5840108 	str	r0, [r4, #264]
  4cf710:	e1a00005 	mov	r0, r5
  4cf714:	eb019733 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf718:	e584010c 	str	r0, [r4, #268]
  4cf71c:	e1a00005 	mov	r0, r5
  4cf720:	eb019730 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf724:	e5840110 	str	r0, [r4, #272]
  4cf728:	e1a00005 	mov	r0, r5
  4cf72c:	eb019708 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf730:	e5c40114 	strb	r0, [r4, #276]
  4cf734:	e1a00005 	mov	r0, r5
  4cf738:	eb019705 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf73c:	e5c40115 	strb	r0, [r4, #277]
  4cf740:	e1a00005 	mov	r0, r5
  4cf744:	eb019702 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4cf748:	e5c40116 	strb	r0, [r4, #278]
  4cf74c:	e1a00005 	mov	r0, r5
  4cf750:	eb019724 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf754:	e5840118 	str	r0, [r4, #280]
  4cf758:	e1a00005 	mov	r0, r5
  4cf75c:	eb019721 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf760:	e584011c 	str	r0, [r4, #284]
  4cf764:	e1a00005 	mov	r0, r5
  4cf768:	eb01971e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf76c:	e2841f49 	add	r1, r4, #292	; 0x124
  4cf770:	e5840120 	str	r0, [r4, #288]
  4cf774:	e1a00005 	mov	r0, r5
  4cf778:	eb0197b5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4cf77c:	e1a00005 	mov	r0, r5
  4cf780:	eb019718 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf784:	e5840128 	str	r0, [r4, #296]
  4cf788:	e1a00005 	mov	r0, r5
  4cf78c:	eb019739 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf790:	e584012c 	str	r0, [r4, #300]
  4cf794:	e1a00005 	mov	r0, r5
  4cf798:	eb019736 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf79c:	e5840130 	str	r0, [r4, #304]
  4cf7a0:	e1a00005 	mov	r0, r5
  4cf7a4:	eb019733 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7a8:	e5840134 	str	r0, [r4, #308]
  4cf7ac:	e1a00005 	mov	r0, r5
  4cf7b0:	eb019730 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7b4:	e5840138 	str	r0, [r4, #312]
  4cf7b8:	e1a00005 	mov	r0, r5
  4cf7bc:	eb01972d 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7c0:	e584013c 	str	r0, [r4, #316]
  4cf7c4:	e1a00005 	mov	r0, r5
  4cf7c8:	eb01972a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7cc:	e5840140 	str	r0, [r4, #320]
  4cf7d0:	e1a00005 	mov	r0, r5
  4cf7d4:	eb019727 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7d8:	e5840144 	str	r0, [r4, #324]
  4cf7dc:	e1a00005 	mov	r0, r5
  4cf7e0:	eb019724 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7e4:	e5840148 	str	r0, [r4, #328]
  4cf7e8:	e1a00005 	mov	r0, r5
  4cf7ec:	eb019721 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7f0:	e584014c 	str	r0, [r4, #332]
  4cf7f4:	e1a00005 	mov	r0, r5
  4cf7f8:	eb01971e 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf7fc:	e5840150 	str	r0, [r4, #336]
  4cf800:	e1a00005 	mov	r0, r5
  4cf804:	eb0196f7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf808:	e5840154 	str	r0, [r4, #340]
  4cf80c:	e1a00005 	mov	r0, r5
  4cf810:	eb0196f4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf814:	e5840158 	str	r0, [r4, #344]
  4cf818:	e1a00005 	mov	r0, r5
  4cf81c:	eb019715 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf820:	e584015c 	str	r0, [r4, #348]
  4cf824:	e1a00005 	mov	r0, r5
  4cf828:	eb0196ee 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4cf82c:	e5840160 	str	r0, [r4, #352]
  4cf830:	e1a00005 	mov	r0, r5
  4cf834:	eb01970f 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4cf838:	e5840164 	str	r0, [r4, #356]
  4cf83c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
