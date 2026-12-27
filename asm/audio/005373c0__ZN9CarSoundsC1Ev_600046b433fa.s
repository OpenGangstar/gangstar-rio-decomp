/* _ZN9CarSoundsC1Ev
 * CarSounds::CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6066
 * Address: 0x005373c0  Size: 0x4c4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6066
 * Status: analysis listing
 */

005373c0 <_ZN9CarSoundsC1Ev>:
  5373c0:	eef77a00 	fconsts	s15, #112
  5373c4:	e1a02000 	mov	r2, r0
  5373c8:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  5373cc:	ed9f7afc 	flds	s14, [pc, #1008]
  5373d0:	e59f63f8 	ldr	r6, [pc, #1016]	; 5377d0 <_ZN9CarSoundsC1Ev+0x410>
  5373d4:	ed827a0d 	fsts	s14, [r2, #52]
  5373d8:	e59f73f4 	ldr	r7, [pc, #1012]	; 5377d4 <_ZN9CarSoundsC1Ev+0x414>
  5373dc:	e3a04000 	mov	r4, #0	; 0x0
  5373e0:	e08f6006 	add	r6, pc, r6
  5373e4:	e24dd030 	sub	sp, sp, #48	; 0x30
  5373e8:	e1a03004 	mov	r3, r4
  5373ec:	e28000a8 	add	r0, r0, #168	; 0xa8
  5373f0:	e7961007 	ldr	r1, [r6, r7]
  5373f4:	e282cf8e 	add	ip, r2, #568	; 0x238
  5373f8:	e3e08000 	mvn	r8, #0	; 0x0
  5373fc:	e3e09000 	mvn	r9, #0	; 0x0
  537400:	e2811008 	add	r1, r1, #8	; 0x8
  537404:	ed827a07 	fsts	s14, [r2, #28]
  537408:	ed9f7aee 	flds	s14, [pc, #952]
  53740c:	e5824018 	str	r4, [r2, #24]
  537410:	ed827a0b 	fsts	s14, [r2, #44]
  537414:	ed827a0a 	fsts	s14, [r2, #40]
  537418:	edc27a09 	fsts	s15, [r2, #36]
  53741c:	ed9f7aea 	flds	s14, [pc, #936]
  537420:	edc27a08 	fsts	s15, [r2, #32]
  537424:	ed827a0c 	fsts	s14, [r2, #48]
  537428:	e1c080f8 	strd	r8, [r0, #8]
  53742c:	e5803010 	str	r3, [r0, #16]
  537430:	e5803014 	str	r3, [r0, #20]
  537434:	e5803018 	str	r3, [r0, #24]
  537438:	e580301c 	str	r3, [r0, #28]
  53743c:	e5803020 	str	r3, [r0, #32]
  537440:	e4801028 	str	r1, [r0], #40
  537444:	e150000c 	cmp	r0, ip
  537448:	1afffff6 	bne	537428 <_ZN9CarSoundsC1Ev+0x68>
  53744c:	e59f4384 	ldr	r4, [pc, #900]	; 5377d8 <_ZN9CarSoundsC1Ev+0x418>
  537450:	e1a01009 	mov	r1, r9
  537454:	e282aff2 	add	sl, r2, #968	; 0x3c8
  537458:	e1a0c008 	mov	ip, r8
  53745c:	e7965004 	ldr	r5, [r6, r4]
  537460:	e2855008 	add	r5, r5, #8	; 0x8
  537464:	e580c008 	str	ip, [r0, #8]
  537468:	e580100c 	str	r1, [r0, #12]
  53746c:	e5803010 	str	r3, [r0, #16]
  537470:	e5803014 	str	r3, [r0, #20]
  537474:	e5803018 	str	r3, [r0, #24]
  537478:	e580301c 	str	r3, [r0, #28]
  53747c:	e5803020 	str	r3, [r0, #32]
  537480:	e4805028 	str	r5, [r0], #40
  537484:	e150000a 	cmp	r0, sl
  537488:	1afffff5 	bne	537464 <_ZN9CarSoundsC1Ev+0xa4>
  53748c:	e7968007 	ldr	r8, [r6, r7]
  537490:	e2820ffa 	add	r0, r2, #1000	; 0x3e8
  537494:	e2805e19 	add	r5, r0, #400	; 0x190
  537498:	e2888008 	add	r8, r8, #8	; 0x8
  53749c:	e580c008 	str	ip, [r0, #8]
  5374a0:	e580100c 	str	r1, [r0, #12]
  5374a4:	e5803010 	str	r3, [r0, #16]
  5374a8:	e5803014 	str	r3, [r0, #20]
  5374ac:	e5803018 	str	r3, [r0, #24]
  5374b0:	e580301c 	str	r3, [r0, #28]
  5374b4:	e5803020 	str	r3, [r0, #32]
  5374b8:	e4808028 	str	r8, [r0], #40
  5374bc:	e1500005 	cmp	r0, r5
  5374c0:	1afffff5 	bne	53749c <_ZN9CarSoundsC1Ev+0xdc>
  5374c4:	e7964004 	ldr	r4, [r6, r4]
  5374c8:	e2820e57 	add	r0, r2, #1392	; 0x570
  5374cc:	e2805f66 	add	r5, r0, #408	; 0x198
  5374d0:	e2800008 	add	r0, r0, #8	; 0x8
  5374d4:	e2844008 	add	r4, r4, #8	; 0x8
  5374d8:	e580c008 	str	ip, [r0, #8]
  5374dc:	e580100c 	str	r1, [r0, #12]
  5374e0:	e5803010 	str	r3, [r0, #16]
  5374e4:	e5803014 	str	r3, [r0, #20]
  5374e8:	e5803018 	str	r3, [r0, #24]
  5374ec:	e580301c 	str	r3, [r0, #28]
  5374f0:	e5803020 	str	r3, [r0, #32]
  5374f4:	e4804028 	str	r4, [r0], #40
  5374f8:	e1500005 	cmp	r0, r5
  5374fc:	1afffff5 	bne	5374d8 <_ZN9CarSoundsC1Ev+0x118>
  537500:	e3a00e73 	mov	r0, #1840	; 0x730
  537504:	e3008758 	movw	r8, #1880	; 0x758
  537508:	e0825000 	add	r5, r2, r0
  53750c:	e58d5000 	str	r5, [sp]
  537510:	e7966007 	ldr	r6, [r6, r7]
  537514:	e0825008 	add	r5, r2, r8
  537518:	e59d7000 	ldr	r7, [sp]
  53751c:	e3a0ae7a 	mov	sl, #1952	; 0x7a0
  537520:	e58d5004 	str	r5, [sp, #4]
  537524:	e082500a 	add	r5, r2, sl
  537528:	e2877004 	add	r7, r7, #4	; 0x4
  53752c:	e58d7000 	str	r7, [sp]
  537530:	e59d7004 	ldr	r7, [sp, #4]
  537534:	e30097c8 	movw	r9, #1992	; 0x7c8
  537538:	e58d5008 	str	r5, [sp, #8]
  53753c:	e0825009 	add	r5, r2, r9
  537540:	e2877004 	add	r7, r7, #4	; 0x4
  537544:	e58d7004 	str	r7, [sp, #4]
  537548:	e59d7008 	ldr	r7, [sp, #8]
  53754c:	e3a0bb02 	mov	fp, #2048	; 0x800
  537550:	e58d500c 	str	r5, [sp, #12]
  537554:	e082500b 	add	r5, r2, fp
  537558:	e2877004 	add	r7, r7, #4	; 0x4
  53755c:	e58d7008 	str	r7, [sp, #8]
  537560:	e59d700c 	ldr	r7, [sp, #12]
  537564:	e2866008 	add	r6, r6, #8	; 0x8
  537568:	e58d5010 	str	r5, [sp, #16]
  53756c:	e2825e82 	add	r5, r2, #2080	; 0x820
  537570:	e2877004 	add	r7, r7, #4	; 0x4
  537574:	e58d700c 	str	r7, [sp, #12]
  537578:	e59d7010 	ldr	r7, [sp, #16]
  53757c:	e2855008 	add	r5, r5, #8	; 0x8
  537580:	e58d5014 	str	r5, [sp, #20]
  537584:	e2825e86 	add	r5, r2, #2144	; 0x860
  537588:	e2877004 	add	r7, r7, #4	; 0x4
  53758c:	e58d7010 	str	r7, [sp, #16]
  537590:	e59d7014 	ldr	r7, [sp, #20]
  537594:	e2855008 	add	r5, r5, #8	; 0x8
  537598:	e58d5018 	str	r5, [sp, #24]
  53759c:	e2825e89 	add	r5, r2, #2192	; 0x890
  5375a0:	e2877004 	add	r7, r7, #4	; 0x4
  5375a4:	e58d7014 	str	r7, [sp, #20]
  5375a8:	e59d7018 	ldr	r7, [sp, #24]
  5375ac:	eddf7a86 	flds	s15, [pc, #536]
  5375b0:	e58d501c 	str	r5, [sp, #28]
  5375b4:	e2825e8d 	add	r5, r2, #2256	; 0x8d0
  5375b8:	e2877004 	add	r7, r7, #4	; 0x4
  5375bc:	e58d7018 	str	r7, [sp, #24]
  5375c0:	e59d701c 	ldr	r7, [sp, #28]
  5375c4:	e58d5020 	str	r5, [sp, #32]
  5375c8:	e2825e8f 	add	r5, r2, #2288	; 0x8f0
  5375cc:	e2877004 	add	r7, r7, #4	; 0x4
  5375d0:	e58d701c 	str	r7, [sp, #28]
  5375d4:	e59d7020 	ldr	r7, [sp, #32]
  5375d8:	e2855008 	add	r5, r5, #8	; 0x8
  5375dc:	e58d5024 	str	r5, [sp, #36]
  5375e0:	e2825e93 	add	r5, r2, #2352	; 0x930
  5375e4:	e2877004 	add	r7, r7, #4	; 0x4
  5375e8:	e58d7020 	str	r7, [sp, #32]
  5375ec:	e59d7024 	ldr	r7, [sp, #36]
  5375f0:	e58d5028 	str	r5, [sp, #40]
  5375f4:	e2825e9a 	add	r5, r2, #2464	; 0x9a0
  5375f8:	e2877004 	add	r7, r7, #4	; 0x4
  5375fc:	e58d7024 	str	r7, [sp, #36]
  537600:	e59d7028 	ldr	r7, [sp, #40]
  537604:	e2855008 	add	r5, r5, #8	; 0x8
  537608:	e58d502c 	str	r5, [sp, #44]
  53760c:	e2825e97 	add	r5, r2, #2416	; 0x970
  537610:	e2877004 	add	r7, r7, #4	; 0x4
  537614:	e58d7028 	str	r7, [sp, #40]
  537618:	e59d702c 	ldr	r7, [sp, #44]
  53761c:	e2855008 	add	r5, r5, #8	; 0x8
  537620:	e2877004 	add	r7, r7, #4	; 0x4
  537624:	e58d702c 	str	r7, [sp, #44]
  537628:	e782c000 	str	ip, [r2, r0]
  53762c:	e2827e95 	add	r7, r2, #2384	; 0x950
  537630:	e59d0000 	ldr	r0, [sp]
  537634:	e5801000 	str	r1, [r0]
  537638:	e1a00002 	mov	r0, r2
  53763c:	e5823738 	str	r3, [r2, #1848]
  537640:	e582373c 	str	r3, [r2, #1852]
  537644:	e5823740 	str	r3, [r2, #1856]
  537648:	e5823744 	str	r3, [r2, #1860]
  53764c:	e5823748 	str	r3, [r2, #1864]
  537650:	e5826728 	str	r6, [r2, #1832]
  537654:	e782c008 	str	ip, [r2, r8]
  537658:	e59d8004 	ldr	r8, [sp, #4]
  53765c:	e5881000 	str	r1, [r8]
  537660:	e5823760 	str	r3, [r2, #1888]
  537664:	e5823764 	str	r3, [r2, #1892]
  537668:	e5823768 	str	r3, [r2, #1896]
  53766c:	e582376c 	str	r3, [r2, #1900]
  537670:	e5823770 	str	r3, [r2, #1904]
  537674:	e5824750 	str	r4, [r2, #1872]
  537678:	e782c00a 	str	ip, [r2, sl]
  53767c:	e59d8008 	ldr	r8, [sp, #8]
  537680:	e5881000 	str	r1, [r8]
  537684:	e58237a8 	str	r3, [r2, #1960]
  537688:	e58237ac 	str	r3, [r2, #1964]
  53768c:	e58237b0 	str	r3, [r2, #1968]
  537690:	e58237b4 	str	r3, [r2, #1972]
  537694:	e58237b8 	str	r3, [r2, #1976]
  537698:	e5826798 	str	r6, [r2, #1944]
  53769c:	e782c009 	str	ip, [r2, r9]
  5376a0:	e59d800c 	ldr	r8, [sp, #12]
  5376a4:	e5881000 	str	r1, [r8]
  5376a8:	e58237d0 	str	r3, [r2, #2000]
  5376ac:	e58237d4 	str	r3, [r2, #2004]
  5376b0:	e58237d8 	str	r3, [r2, #2008]
  5376b4:	e58237dc 	str	r3, [r2, #2012]
  5376b8:	e58237e0 	str	r3, [r2, #2016]
  5376bc:	e58247c0 	str	r4, [r2, #1984]
  5376c0:	e782c00b 	str	ip, [r2, fp]
  5376c4:	e59d8010 	ldr	r8, [sp, #16]
  5376c8:	e5881000 	str	r1, [r8]
  5376cc:	e582c828 	str	ip, [r2, #2088]
  5376d0:	e5823808 	str	r3, [r2, #2056]
  5376d4:	e582380c 	str	r3, [r2, #2060]
  5376d8:	e5823810 	str	r3, [r2, #2064]
  5376dc:	e5823814 	str	r3, [r2, #2068]
  5376e0:	e5823818 	str	r3, [r2, #2072]
  5376e4:	e58267f8 	str	r6, [r2, #2040]
  5376e8:	e59d8014 	ldr	r8, [sp, #20]
  5376ec:	e5881000 	str	r1, [r8]
  5376f0:	e582c868 	str	ip, [r2, #2152]
  5376f4:	e5823830 	str	r3, [r2, #2096]
  5376f8:	e5823834 	str	r3, [r2, #2100]
  5376fc:	e5823838 	str	r3, [r2, #2104]
  537700:	e582383c 	str	r3, [r2, #2108]
  537704:	e5823840 	str	r3, [r2, #2112]
  537708:	e5824820 	str	r4, [r2, #2080]
  53770c:	e59d8018 	ldr	r8, [sp, #24]
  537710:	e5881000 	str	r1, [r8]
  537714:	e582c890 	str	ip, [r2, #2192]
  537718:	e5823870 	str	r3, [r2, #2160]
  53771c:	e5823874 	str	r3, [r2, #2164]
  537720:	e5823878 	str	r3, [r2, #2168]
  537724:	e582387c 	str	r3, [r2, #2172]
  537728:	e5823880 	str	r3, [r2, #2176]
  53772c:	e5826860 	str	r6, [r2, #2144]
  537730:	e59d801c 	ldr	r8, [sp, #28]
  537734:	e5881000 	str	r1, [r8]
  537738:	e582c8d0 	str	ip, [r2, #2256]
  53773c:	e5823898 	str	r3, [r2, #2200]
  537740:	e582389c 	str	r3, [r2, #2204]
  537744:	e58238a0 	str	r3, [r2, #2208]
  537748:	e58238a4 	str	r3, [r2, #2212]
  53774c:	e58238a8 	str	r3, [r2, #2216]
  537750:	e5824888 	str	r4, [r2, #2184]
  537754:	e59d8020 	ldr	r8, [sp, #32]
  537758:	e5881000 	str	r1, [r8]
  53775c:	e582c8f8 	str	ip, [r2, #2296]
  537760:	e58238d8 	str	r3, [r2, #2264]
  537764:	e58238dc 	str	r3, [r2, #2268]
  537768:	e58238e0 	str	r3, [r2, #2272]
  53776c:	e58238e4 	str	r3, [r2, #2276]
  537770:	e58238e8 	str	r3, [r2, #2280]
  537774:	e58268c8 	str	r6, [r2, #2248]
  537778:	e59d8024 	ldr	r8, [sp, #36]
  53777c:	e5881000 	str	r1, [r8]
  537780:	e582c930 	str	ip, [r2, #2352]
  537784:	e5823900 	str	r3, [r2, #2304]
  537788:	e5823904 	str	r3, [r2, #2308]
  53778c:	e5823908 	str	r3, [r2, #2312]
  537790:	e582390c 	str	r3, [r2, #2316]
  537794:	e5823910 	str	r3, [r2, #2320]
  537798:	e58248f0 	str	r4, [r2, #2288]
  53779c:	e59d8028 	ldr	r8, [sp, #40]
  5377a0:	e5881000 	str	r1, [r8]
  5377a4:	e5823938 	str	r3, [r2, #2360]
  5377a8:	e582393c 	str	r3, [r2, #2364]
  5377ac:	e5823940 	str	r3, [r2, #2368]
  5377b0:	e5823944 	str	r3, [r2, #2372]
  5377b4:	e5823948 	str	r3, [r2, #2376]
  5377b8:	e5826928 	str	r6, [r2, #2344]
  5377bc:	e587c008 	str	ip, [r7, #8]
  5377c0:	ea000005 	b	5377dc <_ZN9CarSoundsC1Ev+0x41c>
  5377c4:	7f7fffff 	.word	0x7f7fffff
  5377c8:	43b40000 	.word	0x43b40000
  5377cc:	00000000 	.word	0x00000000
  5377d0:	0094e0c4 	.word	0x0094e0c4
  5377d4:	00001950 	.word	0x00001950
  5377d8:	00002e28 	.word	0x00002e28
  5377dc:	e587100c 	str	r1, [r7, #12]
  5377e0:	e5873010 	str	r3, [r7, #16]
  5377e4:	e5823964 	str	r3, [r2, #2404]
  5377e8:	e5823968 	str	r3, [r2, #2408]
  5377ec:	e582396c 	str	r3, [r2, #2412]
  5377f0:	e5873020 	str	r3, [r7, #32]
  5377f4:	e5826950 	str	r6, [r2, #2384]
  5377f8:	e585100c 	str	r1, [r5, #12]
  5377fc:	e585c008 	str	ip, [r5, #8]
  537800:	e5853010 	str	r3, [r5, #16]
  537804:	e5853014 	str	r3, [r5, #20]
  537808:	e5853018 	str	r3, [r5, #24]
  53780c:	e5853020 	str	r3, [r5, #32]
  537810:	e585301c 	str	r3, [r5, #28]
  537814:	e5826978 	str	r6, [r2, #2424]
  537818:	e582c9a8 	str	ip, [r2, #2472]
  53781c:	e59dc02c 	ldr	ip, [sp, #44]
  537820:	e58c1000 	str	r1, [ip]
  537824:	edc27a04 	fsts	s15, [r2, #16]
  537828:	e58249a0 	str	r4, [r2, #2464]
  53782c:	e3e01000 	mvn	r1, #0	; 0x0
  537830:	e5823074 	str	r3, [r2, #116]
  537834:	e5821078 	str	r1, [r2, #120]
  537838:	e58239b0 	str	r3, [r2, #2480]
  53783c:	e58239b4 	str	r3, [r2, #2484]
  537840:	e58239b8 	str	r3, [r2, #2488]
  537844:	e58239bc 	str	r3, [r2, #2492]
  537848:	e58239c0 	str	r3, [r2, #2496]
  53784c:	e5c23008 	strb	r3, [r2, #8]
  537850:	e5c23014 	strb	r3, [r2, #20]
  537854:	e5823000 	str	r3, [r2]
  537858:	e58233cc 	str	r3, [r2, #972]
  53785c:	e58233d0 	str	r3, [r2, #976]
  537860:	e58233d4 	str	r3, [r2, #980]
  537864:	e582370c 	str	r3, [r2, #1804]
  537868:	e5823710 	str	r3, [r2, #1808]
  53786c:	e5823714 	str	r3, [r2, #1812]
  537870:	e5c23850 	strb	r3, [r2, #2128]
  537874:	e58239cc 	str	r3, [r2, #2508]
  537878:	e28dd030 	add	sp, sp, #48	; 0x30
  53787c:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  537880:	e12fff1e 	bx	lr
