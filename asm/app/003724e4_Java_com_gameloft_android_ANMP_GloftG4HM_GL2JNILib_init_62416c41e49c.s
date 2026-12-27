/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9700
 * Address: 0x003724e4  Size: 0xb6c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9700
 * Status: analysis listing
 */

003724e4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init>:
  3724e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3724e8:	e1a04000 	mov	r4, r0
  3724ec:	e59f09f4 	ldr	r0, [pc, #2548]	; 372ee8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa04>
  3724f0:	e24dd084 	sub	sp, sp, #132	; 0x84
  3724f4:	e1a05001 	mov	r5, r1
  3724f8:	e59f89ec 	ldr	r8, [pc, #2540]	; 372eec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa08>
  3724fc:	e08f0000 	add	r0, pc, r0
  372500:	e59fb9e8 	ldr	fp, [pc, #2536]	; 372ef0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa0c>
  372504:	eb005a73 	bl	388ed8 <__emutls_get_address>
  372508:	e59f19e4 	ldr	r1, [pc, #2532]	; 372ef4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa10>
  37250c:	e08f8008 	add	r8, pc, r8
  372510:	e08f1001 	add	r1, pc, r1
  372514:	e5804000 	str	r4, [r0]
  372518:	e1a00004 	mov	r0, r4
  37251c:	e5943000 	ldr	r3, [r4]
  372520:	e1a0e00f 	mov	lr, pc
  372524:	e593f36c 	ldr	pc, [r3, #876]
  372528:	e1a01005 	mov	r1, r5
  37252c:	e5943000 	ldr	r3, [r4]
  372530:	e1a00004 	mov	r0, r4
  372534:	e1a0e00f 	mov	lr, pc
  372538:	e593f054 	ldr	pc, [r3, #84]
  37253c:	e798200b 	ldr	r2, [r8, fp]
  372540:	e59f39b0 	ldr	r3, [pc, #2480]	; 372ef8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa14>
  372544:	e5922000 	ldr	r2, [r2]
  372548:	e08f3003 	add	r3, pc, r3
  37254c:	e3520000 	cmp	r2, #0	; 0x0
  372550:	e1a01000 	mov	r1, r0
  372554:	e5830000 	str	r0, [r3]
  372558:	1a000005 	bne	372574 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x90>
  37255c:	e59f2998 	ldr	r2, [pc, #2456]	; 372efc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa18>
  372560:	e3a01001 	mov	r1, #1	; 0x1
  372564:	e7982002 	ldr	r2, [r8, r2]
  372568:	e5922000 	ldr	r2, [r2]
  37256c:	e5821000 	str	r1, [r2]
  372570:	e5931000 	ldr	r1, [r3]
  372574:	e59f2984 	ldr	r2, [pc, #2436]	; 372f00 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa1c>
  372578:	e1a00004 	mov	r0, r4
  37257c:	e59f3980 	ldr	r3, [pc, #2432]	; 372f04 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa20>
  372580:	e594c000 	ldr	ip, [r4]
  372584:	e08f2002 	add	r2, pc, r2
  372588:	e08f3003 	add	r3, pc, r3
  37258c:	e59f5974 	ldr	r5, [pc, #2420]	; 372f08 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa24>
  372590:	e1a0e00f 	mov	lr, pc
  372594:	e59cf1c4 	ldr	pc, [ip, #452]
  372598:	e59fc96c 	ldr	ip, [pc, #2412]	; 372f0c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa28>
  37259c:	e59f696c 	ldr	r6, [pc, #2412]	; 372f10 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa2c>
  3725a0:	e08f5005 	add	r5, pc, r5
  3725a4:	e08fc00c 	add	ip, pc, ip
  3725a8:	e59f2964 	ldr	r2, [pc, #2404]	; 372f14 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa30>
  3725ac:	e08f6006 	add	r6, pc, r6
  3725b0:	e28de02c 	add	lr, sp, #44	; 0x2c
  3725b4:	e5951000 	ldr	r1, [r5]
  3725b8:	e08f2002 	add	r2, pc, r2
  3725bc:	e58de004 	str	lr, [sp, #4]
  3725c0:	e1a03006 	mov	r3, r6
  3725c4:	e59f794c 	ldr	r7, [pc, #2380]	; 372f18 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa34>
  3725c8:	e59f994c 	ldr	r9, [pc, #2380]	; 372f1c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa38>
  3725cc:	e08f7007 	add	r7, pc, r7
  3725d0:	e59fa948 	ldr	sl, [pc, #2376]	; 372f20 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa3c>
  3725d4:	e08f9009 	add	r9, pc, r9
  3725d8:	e08fa00a 	add	sl, pc, sl
  3725dc:	e58c0000 	str	r0, [ip]
  3725e0:	e1a00004 	mov	r0, r4
  3725e4:	e594c000 	ldr	ip, [r4]
  3725e8:	e1a0e00f 	mov	lr, pc
  3725ec:	e59cf1c4 	ldr	pc, [ip, #452]
  3725f0:	e59fc92c 	ldr	ip, [pc, #2348]	; 372f24 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa40>
  3725f4:	e59f292c 	ldr	r2, [pc, #2348]	; 372f28 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa44>
  3725f8:	e1a03006 	mov	r3, r6
  3725fc:	e08fc00c 	add	ip, pc, ip
  372600:	e5951000 	ldr	r1, [r5]
  372604:	e08f2002 	add	r2, pc, r2
  372608:	e58c0000 	str	r0, [ip]
  37260c:	e1a00004 	mov	r0, r4
  372610:	e594c000 	ldr	ip, [r4]
  372614:	e1a0e00f 	mov	lr, pc
  372618:	e59cf1c4 	ldr	pc, [ip, #452]
  37261c:	e59fc908 	ldr	ip, [pc, #2312]	; 372f2c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa48>
  372620:	e59f2908 	ldr	r2, [pc, #2312]	; 372f30 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa4c>
  372624:	e08fc00c 	add	ip, pc, ip
  372628:	e59f3904 	ldr	r3, [pc, #2308]	; 372f34 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa50>
  37262c:	e5951000 	ldr	r1, [r5]
  372630:	e08f2002 	add	r2, pc, r2
  372634:	e08f3003 	add	r3, pc, r3
  372638:	e58c0000 	str	r0, [ip]
  37263c:	e1a00004 	mov	r0, r4
  372640:	e594c000 	ldr	ip, [r4]
  372644:	e1a0e00f 	mov	lr, pc
  372648:	e59cf1c4 	ldr	pc, [ip, #452]
  37264c:	e59fc8e4 	ldr	ip, [pc, #2276]	; 372f38 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa54>
  372650:	e59f28e4 	ldr	r2, [pc, #2276]	; 372f3c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa58>
  372654:	e08fc00c 	add	ip, pc, ip
  372658:	e59f38e0 	ldr	r3, [pc, #2272]	; 372f40 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa5c>
  37265c:	e5951000 	ldr	r1, [r5]
  372660:	e08f2002 	add	r2, pc, r2
  372664:	e08f3003 	add	r3, pc, r3
  372668:	e58c0000 	str	r0, [ip]
  37266c:	e1a00004 	mov	r0, r4
  372670:	e594c000 	ldr	ip, [r4]
  372674:	e1a0e00f 	mov	lr, pc
  372678:	e59cf1c4 	ldr	pc, [ip, #452]
  37267c:	e59fc8c0 	ldr	ip, [pc, #2240]	; 372f44 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa60>
  372680:	e59f28c0 	ldr	r2, [pc, #2240]	; 372f48 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa64>
  372684:	e08fc00c 	add	ip, pc, ip
  372688:	e59f38bc 	ldr	r3, [pc, #2236]	; 372f4c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa68>
  37268c:	e5951000 	ldr	r1, [r5]
  372690:	e08f2002 	add	r2, pc, r2
  372694:	e08f3003 	add	r3, pc, r3
  372698:	e58c0000 	str	r0, [ip]
  37269c:	e1a00004 	mov	r0, r4
  3726a0:	e594c000 	ldr	ip, [r4]
  3726a4:	e1a0e00f 	mov	lr, pc
  3726a8:	e59cf1c4 	ldr	pc, [ip, #452]
  3726ac:	e59fc89c 	ldr	ip, [pc, #2204]	; 372f50 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa6c>
  3726b0:	e59f289c 	ldr	r2, [pc, #2204]	; 372f54 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa70>
  3726b4:	e1a03007 	mov	r3, r7
  3726b8:	e08fc00c 	add	ip, pc, ip
  3726bc:	e5951000 	ldr	r1, [r5]
  3726c0:	e08f2002 	add	r2, pc, r2
  3726c4:	e58c0000 	str	r0, [ip]
  3726c8:	e1a00004 	mov	r0, r4
  3726cc:	e594c000 	ldr	ip, [r4]
  3726d0:	e1a0e00f 	mov	lr, pc
  3726d4:	e59cf1c4 	ldr	pc, [ip, #452]
  3726d8:	e59fc878 	ldr	ip, [pc, #2168]	; 372f58 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa74>
  3726dc:	e59f2878 	ldr	r2, [pc, #2168]	; 372f5c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa78>
  3726e0:	e1a03009 	mov	r3, r9
  3726e4:	e08fc00c 	add	ip, pc, ip
  3726e8:	e5951000 	ldr	r1, [r5]
  3726ec:	e08f2002 	add	r2, pc, r2
  3726f0:	e58c0000 	str	r0, [ip]
  3726f4:	e1a00004 	mov	r0, r4
  3726f8:	e594c000 	ldr	ip, [r4]
  3726fc:	e1a0e00f 	mov	lr, pc
  372700:	e59cf1c4 	ldr	pc, [ip, #452]
  372704:	e59fc854 	ldr	ip, [pc, #2132]	; 372f60 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa7c>
  372708:	e59f2854 	ldr	r2, [pc, #2132]	; 372f64 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa80>
  37270c:	e1a03007 	mov	r3, r7
  372710:	e08fc00c 	add	ip, pc, ip
  372714:	e5951000 	ldr	r1, [r5]
  372718:	e08f2002 	add	r2, pc, r2
  37271c:	e58c0000 	str	r0, [ip]
  372720:	e1a00004 	mov	r0, r4
  372724:	e594c000 	ldr	ip, [r4]
  372728:	e1a0e00f 	mov	lr, pc
  37272c:	e59cf1c4 	ldr	pc, [ip, #452]
  372730:	e59fc830 	ldr	ip, [pc, #2096]	; 372f68 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa84>
  372734:	e59f2830 	ldr	r2, [pc, #2096]	; 372f6c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa88>
  372738:	e1a03007 	mov	r3, r7
  37273c:	e08fc00c 	add	ip, pc, ip
  372740:	e5951000 	ldr	r1, [r5]
  372744:	e08f2002 	add	r2, pc, r2
  372748:	e58c0000 	str	r0, [ip]
  37274c:	e1a00004 	mov	r0, r4
  372750:	e594c000 	ldr	ip, [r4]
  372754:	e1a0e00f 	mov	lr, pc
  372758:	e59cf1c4 	ldr	pc, [ip, #452]
  37275c:	e59fc80c 	ldr	ip, [pc, #2060]	; 372f70 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa8c>
  372760:	e59f280c 	ldr	r2, [pc, #2060]	; 372f74 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa90>
  372764:	e08fc00c 	add	ip, pc, ip
  372768:	e59f3808 	ldr	r3, [pc, #2056]	; 372f78 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa94>
  37276c:	e5951000 	ldr	r1, [r5]
  372770:	e08f2002 	add	r2, pc, r2
  372774:	e08f3003 	add	r3, pc, r3
  372778:	e58c0000 	str	r0, [ip]
  37277c:	e1a00004 	mov	r0, r4
  372780:	e594c000 	ldr	ip, [r4]
  372784:	e1a0e00f 	mov	lr, pc
  372788:	e59cf1c4 	ldr	pc, [ip, #452]
  37278c:	e59fc7e8 	ldr	ip, [pc, #2024]	; 372f7c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa98>
  372790:	e59f27e8 	ldr	r2, [pc, #2024]	; 372f80 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xa9c>
  372794:	e1a03006 	mov	r3, r6
  372798:	e08fc00c 	add	ip, pc, ip
  37279c:	e5951000 	ldr	r1, [r5]
  3727a0:	e08f2002 	add	r2, pc, r2
  3727a4:	e58c0000 	str	r0, [ip]
  3727a8:	e1a00004 	mov	r0, r4
  3727ac:	e594c000 	ldr	ip, [r4]
  3727b0:	e1a0e00f 	mov	lr, pc
  3727b4:	e59cf1c4 	ldr	pc, [ip, #452]
  3727b8:	e59fc7c4 	ldr	ip, [pc, #1988]	; 372f84 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaa0>
  3727bc:	e59f27c4 	ldr	r2, [pc, #1988]	; 372f88 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaa4>
  3727c0:	e1a03006 	mov	r3, r6
  3727c4:	e08fc00c 	add	ip, pc, ip
  3727c8:	e5951000 	ldr	r1, [r5]
  3727cc:	e08f2002 	add	r2, pc, r2
  3727d0:	e58c0000 	str	r0, [ip]
  3727d4:	e1a00004 	mov	r0, r4
  3727d8:	e594c000 	ldr	ip, [r4]
  3727dc:	e1a0e00f 	mov	lr, pc
  3727e0:	e59cf1c4 	ldr	pc, [ip, #452]
  3727e4:	e59fc7a0 	ldr	ip, [pc, #1952]	; 372f8c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaa8>
  3727e8:	e59f27a0 	ldr	r2, [pc, #1952]	; 372f90 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaac>
  3727ec:	e1a03006 	mov	r3, r6
  3727f0:	e08fc00c 	add	ip, pc, ip
  3727f4:	e5951000 	ldr	r1, [r5]
  3727f8:	e08f2002 	add	r2, pc, r2
  3727fc:	e58c0000 	str	r0, [ip]
  372800:	e1a00004 	mov	r0, r4
  372804:	e594c000 	ldr	ip, [r4]
  372808:	e1a0e00f 	mov	lr, pc
  37280c:	e59cf1c4 	ldr	pc, [ip, #452]
  372810:	e59fc77c 	ldr	ip, [pc, #1916]	; 372f94 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xab0>
  372814:	e59f277c 	ldr	r2, [pc, #1916]	; 372f98 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xab4>
  372818:	e1a03006 	mov	r3, r6
  37281c:	e08fc00c 	add	ip, pc, ip
  372820:	e5951000 	ldr	r1, [r5]
  372824:	e08f2002 	add	r2, pc, r2
  372828:	e58c0000 	str	r0, [ip]
  37282c:	e1a00004 	mov	r0, r4
  372830:	e594c000 	ldr	ip, [r4]
  372834:	e1a0e00f 	mov	lr, pc
  372838:	e59cf1c4 	ldr	pc, [ip, #452]
  37283c:	e59fc758 	ldr	ip, [pc, #1880]	; 372f9c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xab8>
  372840:	e59f2758 	ldr	r2, [pc, #1880]	; 372fa0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xabc>
  372844:	e1a03006 	mov	r3, r6
  372848:	e08fc00c 	add	ip, pc, ip
  37284c:	e5951000 	ldr	r1, [r5]
  372850:	e08f2002 	add	r2, pc, r2
  372854:	e58c0000 	str	r0, [ip]
  372858:	e1a00004 	mov	r0, r4
  37285c:	e594c000 	ldr	ip, [r4]
  372860:	e1a0e00f 	mov	lr, pc
  372864:	e59cf1c4 	ldr	pc, [ip, #452]
  372868:	e59fc734 	ldr	ip, [pc, #1844]	; 372fa4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xac0>
  37286c:	e59f2734 	ldr	r2, [pc, #1844]	; 372fa8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xac4>
  372870:	e1a03006 	mov	r3, r6
  372874:	e08fc00c 	add	ip, pc, ip
  372878:	e5951000 	ldr	r1, [r5]
  37287c:	e08f2002 	add	r2, pc, r2
  372880:	e58c0000 	str	r0, [ip]
  372884:	e1a00004 	mov	r0, r4
  372888:	e594c000 	ldr	ip, [r4]
  37288c:	e1a0e00f 	mov	lr, pc
  372890:	e59cf1c4 	ldr	pc, [ip, #452]
  372894:	e59fc710 	ldr	ip, [pc, #1808]	; 372fac <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xac8>
  372898:	e59f2710 	ldr	r2, [pc, #1808]	; 372fb0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xacc>
  37289c:	e1a03009 	mov	r3, r9
  3728a0:	e08fc00c 	add	ip, pc, ip
  3728a4:	e5951000 	ldr	r1, [r5]
  3728a8:	e08f2002 	add	r2, pc, r2
  3728ac:	e58c0000 	str	r0, [ip]
  3728b0:	e1a00004 	mov	r0, r4
  3728b4:	e594c000 	ldr	ip, [r4]
  3728b8:	e1a0e00f 	mov	lr, pc
  3728bc:	e59cf1c4 	ldr	pc, [ip, #452]
  3728c0:	e59fc6ec 	ldr	ip, [pc, #1772]	; 372fb4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xad0>
  3728c4:	e59f26ec 	ldr	r2, [pc, #1772]	; 372fb8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xad4>
  3728c8:	e1a03009 	mov	r3, r9
  3728cc:	e08fc00c 	add	ip, pc, ip
  3728d0:	e5951000 	ldr	r1, [r5]
  3728d4:	e08f2002 	add	r2, pc, r2
  3728d8:	e58c0000 	str	r0, [ip]
  3728dc:	e1a00004 	mov	r0, r4
  3728e0:	e594c000 	ldr	ip, [r4]
  3728e4:	e1a0e00f 	mov	lr, pc
  3728e8:	e59cf1c4 	ldr	pc, [ip, #452]
  3728ec:	e59fc6c8 	ldr	ip, [pc, #1736]	; 372fbc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xad8>
  3728f0:	e59f26c8 	ldr	r2, [pc, #1736]	; 372fc0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xadc>
  3728f4:	e1a0300a 	mov	r3, sl
  3728f8:	e08fc00c 	add	ip, pc, ip
  3728fc:	e5951000 	ldr	r1, [r5]
  372900:	e08f2002 	add	r2, pc, r2
  372904:	e58c0000 	str	r0, [ip]
  372908:	e1a00004 	mov	r0, r4
  37290c:	e594c000 	ldr	ip, [r4]
  372910:	e1a0e00f 	mov	lr, pc
  372914:	e59cf1c4 	ldr	pc, [ip, #452]
  372918:	e59fc6a4 	ldr	ip, [pc, #1700]	; 372fc4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xae0>
  37291c:	e59f26a4 	ldr	r2, [pc, #1700]	; 372fc8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xae4>
  372920:	e1a0300a 	mov	r3, sl
  372924:	e08fc00c 	add	ip, pc, ip
  372928:	e5951000 	ldr	r1, [r5]
  37292c:	e08f2002 	add	r2, pc, r2
  372930:	e58c0000 	str	r0, [ip]
  372934:	e1a00004 	mov	r0, r4
  372938:	e594c000 	ldr	ip, [r4]
  37293c:	e1a0e00f 	mov	lr, pc
  372940:	e59cf1c4 	ldr	pc, [ip, #452]
  372944:	e59fc680 	ldr	ip, [pc, #1664]	; 372fcc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xae8>
  372948:	e59f2680 	ldr	r2, [pc, #1664]	; 372fd0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaec>
  37294c:	e1a0300a 	mov	r3, sl
  372950:	e08fc00c 	add	ip, pc, ip
  372954:	e5951000 	ldr	r1, [r5]
  372958:	e08f2002 	add	r2, pc, r2
  37295c:	e58c0000 	str	r0, [ip]
  372960:	e1a00004 	mov	r0, r4
  372964:	e594c000 	ldr	ip, [r4]
  372968:	e1a0e00f 	mov	lr, pc
  37296c:	e59cf1c4 	ldr	pc, [ip, #452]
  372970:	e59fc65c 	ldr	ip, [pc, #1628]	; 372fd4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaf0>
  372974:	e59f265c 	ldr	r2, [pc, #1628]	; 372fd8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaf4>
  372978:	e1a0300a 	mov	r3, sl
  37297c:	e08fc00c 	add	ip, pc, ip
  372980:	e5951000 	ldr	r1, [r5]
  372984:	e08f2002 	add	r2, pc, r2
  372988:	e58c0000 	str	r0, [ip]
  37298c:	e1a00004 	mov	r0, r4
  372990:	e594c000 	ldr	ip, [r4]
  372994:	e1a0e00f 	mov	lr, pc
  372998:	e59cf1c4 	ldr	pc, [ip, #452]
  37299c:	e59fc638 	ldr	ip, [pc, #1592]	; 372fdc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xaf8>
  3729a0:	e59f2638 	ldr	r2, [pc, #1592]	; 372fe0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xafc>
  3729a4:	e1a0300a 	mov	r3, sl
  3729a8:	e08fc00c 	add	ip, pc, ip
  3729ac:	e5951000 	ldr	r1, [r5]
  3729b0:	e08f2002 	add	r2, pc, r2
  3729b4:	e58c0000 	str	r0, [ip]
  3729b8:	e1a00004 	mov	r0, r4
  3729bc:	e594c000 	ldr	ip, [r4]
  3729c0:	e1a0e00f 	mov	lr, pc
  3729c4:	e59cf1c4 	ldr	pc, [ip, #452]
  3729c8:	e59fc614 	ldr	ip, [pc, #1556]	; 372fe4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb00>
  3729cc:	e59f2614 	ldr	r2, [pc, #1556]	; 372fe8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb04>
  3729d0:	e1a03006 	mov	r3, r6
  3729d4:	e08fc00c 	add	ip, pc, ip
  3729d8:	e5951000 	ldr	r1, [r5]
  3729dc:	e08f2002 	add	r2, pc, r2
  3729e0:	e58c0000 	str	r0, [ip]
  3729e4:	e1a00004 	mov	r0, r4
  3729e8:	e594c000 	ldr	ip, [r4]
  3729ec:	e1a0e00f 	mov	lr, pc
  3729f0:	e59cf1c4 	ldr	pc, [ip, #452]
  3729f4:	e59fc5f0 	ldr	ip, [pc, #1520]	; 372fec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb08>
  3729f8:	e59f25f0 	ldr	r2, [pc, #1520]	; 372ff0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb0c>
  3729fc:	e1a03006 	mov	r3, r6
  372a00:	e08fc00c 	add	ip, pc, ip
  372a04:	e5951000 	ldr	r1, [r5]
  372a08:	e08f2002 	add	r2, pc, r2
  372a0c:	e58c0000 	str	r0, [ip]
  372a10:	e1a00004 	mov	r0, r4
  372a14:	e594c000 	ldr	ip, [r4]
  372a18:	e1a0e00f 	mov	lr, pc
  372a1c:	e59cf1c4 	ldr	pc, [ip, #452]
  372a20:	e59fc5cc 	ldr	ip, [pc, #1484]	; 372ff4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb10>
  372a24:	e59f25cc 	ldr	r2, [pc, #1484]	; 372ff8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb14>
  372a28:	e1a0300a 	mov	r3, sl
  372a2c:	e08fc00c 	add	ip, pc, ip
  372a30:	e5951000 	ldr	r1, [r5]
  372a34:	e08f2002 	add	r2, pc, r2
  372a38:	e58c0000 	str	r0, [ip]
  372a3c:	e1a00004 	mov	r0, r4
  372a40:	e594c000 	ldr	ip, [r4]
  372a44:	e1a0e00f 	mov	lr, pc
  372a48:	e59cf1c4 	ldr	pc, [ip, #452]
  372a4c:	e59fc5a8 	ldr	ip, [pc, #1448]	; 372ffc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb18>
  372a50:	e59f25a8 	ldr	r2, [pc, #1448]	; 373000 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb1c>
  372a54:	e1a03006 	mov	r3, r6
  372a58:	e08fc00c 	add	ip, pc, ip
  372a5c:	e5951000 	ldr	r1, [r5]
  372a60:	e08f2002 	add	r2, pc, r2
  372a64:	e58c0000 	str	r0, [ip]
  372a68:	e1a00004 	mov	r0, r4
  372a6c:	e594c000 	ldr	ip, [r4]
  372a70:	e1a0e00f 	mov	lr, pc
  372a74:	e59cf1c4 	ldr	pc, [ip, #452]
  372a78:	e59fc584 	ldr	ip, [pc, #1412]	; 373004 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb20>
  372a7c:	e59f2584 	ldr	r2, [pc, #1412]	; 373008 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb24>
  372a80:	e08fc00c 	add	ip, pc, ip
  372a84:	e59f3580 	ldr	r3, [pc, #1408]	; 37300c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb28>
  372a88:	e5951000 	ldr	r1, [r5]
  372a8c:	e08f2002 	add	r2, pc, r2
  372a90:	e08f3003 	add	r3, pc, r3
  372a94:	e58c0000 	str	r0, [ip]
  372a98:	e1a00004 	mov	r0, r4
  372a9c:	e594c000 	ldr	ip, [r4]
  372aa0:	e1a0e00f 	mov	lr, pc
  372aa4:	e59cf1c4 	ldr	pc, [ip, #452]
  372aa8:	e59fc560 	ldr	ip, [pc, #1376]	; 373010 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb2c>
  372aac:	e59f2560 	ldr	r2, [pc, #1376]	; 373014 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb30>
  372ab0:	e08fc00c 	add	ip, pc, ip
  372ab4:	e59f355c 	ldr	r3, [pc, #1372]	; 373018 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb34>
  372ab8:	e5951000 	ldr	r1, [r5]
  372abc:	e08f2002 	add	r2, pc, r2
  372ac0:	e08f3003 	add	r3, pc, r3
  372ac4:	e58c0000 	str	r0, [ip]
  372ac8:	e1a00004 	mov	r0, r4
  372acc:	e594c000 	ldr	ip, [r4]
  372ad0:	e1a0e00f 	mov	lr, pc
  372ad4:	e59cf1c4 	ldr	pc, [ip, #452]
  372ad8:	e59f353c 	ldr	r3, [pc, #1340]	; 37301c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb38>
  372adc:	e59f153c 	ldr	r1, [pc, #1340]	; 373020 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb3c>
  372ae0:	e28d207c 	add	r2, sp, #124	; 0x7c
  372ae4:	e08f3003 	add	r3, pc, r3
  372ae8:	e08f1001 	add	r1, pc, r1
  372aec:	e5830000 	str	r0, [r3]
  372af0:	e59d0004 	ldr	r0, [sp, #4]
  372af4:	eb23ef88 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372af8:	e59d0004 	ldr	r0, [sp, #4]
  372afc:	eb000ce4 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372b00:	e3a03000 	mov	r3, #0	; 0x0
  372b04:	e5803000 	str	r3, [r0]
  372b08:	e59f3514 	ldr	r3, [pc, #1300]	; 373024 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb40>
  372b0c:	e59d502c 	ldr	r5, [sp, #44]
  372b10:	e7984003 	ldr	r4, [r8, r3]
  372b14:	e245500c 	sub	r5, r5, #12	; 0xc
  372b18:	e1550004 	cmp	r5, r4
  372b1c:	1a000097 	bne	372d80 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x89c>
  372b20:	e59f1500 	ldr	r1, [pc, #1280]	; 373028 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb44>
  372b24:	e28d5028 	add	r5, sp, #40	; 0x28
  372b28:	e28d2078 	add	r2, sp, #120	; 0x78
  372b2c:	e1a00005 	mov	r0, r5
  372b30:	e08f1001 	add	r1, pc, r1
  372b34:	eb23ef78 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372b38:	e1a00005 	mov	r0, r5
  372b3c:	eb000cd4 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372b40:	e3a03001 	mov	r3, #1	; 0x1
  372b44:	e5803000 	str	r3, [r0]
  372b48:	e59d5028 	ldr	r5, [sp, #40]
  372b4c:	e245500c 	sub	r5, r5, #12	; 0xc
  372b50:	e1540005 	cmp	r4, r5
  372b54:	1a0000da 	bne	372ec4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x9e0>
  372b58:	e59f14cc 	ldr	r1, [pc, #1228]	; 37302c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb48>
  372b5c:	e28d5024 	add	r5, sp, #36	; 0x24
  372b60:	e28d2074 	add	r2, sp, #116	; 0x74
  372b64:	e1a00005 	mov	r0, r5
  372b68:	e08f1001 	add	r1, pc, r1
  372b6c:	eb23ef6a 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372b70:	e1a00005 	mov	r0, r5
  372b74:	eb000cc6 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372b78:	e3a03002 	mov	r3, #2	; 0x2
  372b7c:	e5803000 	str	r3, [r0]
  372b80:	e59d5024 	ldr	r5, [sp, #36]
  372b84:	e245500c 	sub	r5, r5, #12	; 0xc
  372b88:	e1540005 	cmp	r4, r5
  372b8c:	1a0000c3 	bne	372ea0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x9bc>
  372b90:	e59f1498 	ldr	r1, [pc, #1176]	; 373030 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb4c>
  372b94:	e28d5020 	add	r5, sp, #32	; 0x20
  372b98:	e28d2070 	add	r2, sp, #112	; 0x70
  372b9c:	e1a00005 	mov	r0, r5
  372ba0:	e08f1001 	add	r1, pc, r1
  372ba4:	eb23ef5c 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372ba8:	e1a00005 	mov	r0, r5
  372bac:	eb000cb8 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372bb0:	e3a03003 	mov	r3, #3	; 0x3
  372bb4:	e5803000 	str	r3, [r0]
  372bb8:	e59d5020 	ldr	r5, [sp, #32]
  372bbc:	e245500c 	sub	r5, r5, #12	; 0xc
  372bc0:	e1540005 	cmp	r4, r5
  372bc4:	1a0000ac 	bne	372e7c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x998>
  372bc8:	e59f1464 	ldr	r1, [pc, #1124]	; 373034 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb50>
  372bcc:	e28d501c 	add	r5, sp, #28	; 0x1c
  372bd0:	e28d206c 	add	r2, sp, #108	; 0x6c
  372bd4:	e1a00005 	mov	r0, r5
  372bd8:	e08f1001 	add	r1, pc, r1
  372bdc:	eb23ef4e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372be0:	e1a00005 	mov	r0, r5
  372be4:	eb000caa 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372be8:	e3a03004 	mov	r3, #4	; 0x4
  372bec:	e5803000 	str	r3, [r0]
  372bf0:	e59d501c 	ldr	r5, [sp, #28]
  372bf4:	e245500c 	sub	r5, r5, #12	; 0xc
  372bf8:	e1540005 	cmp	r4, r5
  372bfc:	1a000095 	bne	372e58 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x974>
  372c00:	e59f1430 	ldr	r1, [pc, #1072]	; 373038 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb54>
  372c04:	e28d5018 	add	r5, sp, #24	; 0x18
  372c08:	e28d2068 	add	r2, sp, #104	; 0x68
  372c0c:	e1a00005 	mov	r0, r5
  372c10:	e08f1001 	add	r1, pc, r1
  372c14:	eb23ef40 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372c18:	e1a00005 	mov	r0, r5
  372c1c:	eb000c9c 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372c20:	e3a03005 	mov	r3, #5	; 0x5
  372c24:	e5803000 	str	r3, [r0]
  372c28:	e59d5018 	ldr	r5, [sp, #24]
  372c2c:	e245500c 	sub	r5, r5, #12	; 0xc
  372c30:	e1540005 	cmp	r4, r5
  372c34:	1a00007e 	bne	372e34 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x950>
  372c38:	e59f13fc 	ldr	r1, [pc, #1020]	; 37303c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb58>
  372c3c:	e28d5014 	add	r5, sp, #20	; 0x14
  372c40:	e28d2064 	add	r2, sp, #100	; 0x64
  372c44:	e1a00005 	mov	r0, r5
  372c48:	e08f1001 	add	r1, pc, r1
  372c4c:	eb23ef32 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372c50:	e1a00005 	mov	r0, r5
  372c54:	eb000c8e 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372c58:	e3a03006 	mov	r3, #6	; 0x6
  372c5c:	e5803000 	str	r3, [r0]
  372c60:	e59d5014 	ldr	r5, [sp, #20]
  372c64:	e245500c 	sub	r5, r5, #12	; 0xc
  372c68:	e1540005 	cmp	r4, r5
  372c6c:	1a000067 	bne	372e10 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x92c>
  372c70:	e59f13c8 	ldr	r1, [pc, #968]	; 373040 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb5c>
  372c74:	e28d5010 	add	r5, sp, #16	; 0x10
  372c78:	e28d2060 	add	r2, sp, #96	; 0x60
  372c7c:	e1a00005 	mov	r0, r5
  372c80:	e08f1001 	add	r1, pc, r1
  372c84:	eb23ef24 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372c88:	e1a00005 	mov	r0, r5
  372c8c:	eb000c80 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372c90:	e3a03007 	mov	r3, #7	; 0x7
  372c94:	e5803000 	str	r3, [r0]
  372c98:	e59d5010 	ldr	r5, [sp, #16]
  372c9c:	e245500c 	sub	r5, r5, #12	; 0xc
  372ca0:	e1540005 	cmp	r4, r5
  372ca4:	1a000050 	bne	372dec <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x908>
  372ca8:	e59f1394 	ldr	r1, [pc, #916]	; 373044 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb60>
  372cac:	e28d500c 	add	r5, sp, #12	; 0xc
  372cb0:	e28d205c 	add	r2, sp, #92	; 0x5c
  372cb4:	e1a00005 	mov	r0, r5
  372cb8:	e08f1001 	add	r1, pc, r1
  372cbc:	eb23ef16 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372cc0:	e1a00005 	mov	r0, r5
  372cc4:	eb000c72 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372cc8:	e3a03008 	mov	r3, #8	; 0x8
  372ccc:	e5803000 	str	r3, [r0]
  372cd0:	e59d500c 	ldr	r5, [sp, #12]
  372cd4:	e245500c 	sub	r5, r5, #12	; 0xc
  372cd8:	e1540005 	cmp	r4, r5
  372cdc:	1a000039 	bne	372dc8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x8e4>
  372ce0:	e59f1360 	ldr	r1, [pc, #864]	; 373048 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb64>
  372ce4:	e28d5008 	add	r5, sp, #8	; 0x8
  372ce8:	e28d2058 	add	r2, sp, #88	; 0x58
  372cec:	e1a00005 	mov	r0, r5
  372cf0:	e08f1001 	add	r1, pc, r1
  372cf4:	eb23ef08 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  372cf8:	e1a00005 	mov	r0, r5
  372cfc:	eb000c64 	bl	375e94 <_ZN3glf3App4ImplD0Ev+0x64>
  372d00:	e3a03009 	mov	r3, #9	; 0x9
  372d04:	e5803000 	str	r3, [r0]
  372d08:	e59d5008 	ldr	r5, [sp, #8]
  372d0c:	e245500c 	sub	r5, r5, #12	; 0xc
  372d10:	e1540005 	cmp	r4, r5
  372d14:	1a000022 	bne	372da4 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x8c0>
  372d18:	e798300b 	ldr	r3, [r8, fp]
  372d1c:	e5933000 	ldr	r3, [r3]
  372d20:	e3530000 	cmp	r3, #0	; 0x0
  372d24:	1a000005 	bne	372d40 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x85c>
  372d28:	e59f331c 	ldr	r3, [pc, #796]	; 37304c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb68>
  372d2c:	e7983003 	ldr	r3, [r8, r3]
  372d30:	e5933000 	ldr	r3, [r3]
  372d34:	e5932000 	ldr	r2, [r3]
  372d38:	e2822001 	add	r2, r2, #1	; 0x1
  372d3c:	e5832000 	str	r2, [r3]
  372d40:	eb000253 	bl	373694 <_ZN3glf11AndroidInitEv>
  372d44:	e798300b 	ldr	r3, [r8, fp]
  372d48:	e5933000 	ldr	r3, [r3]
  372d4c:	e3530000 	cmp	r3, #0	; 0x0
  372d50:	1a000005 	bne	372d6c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x888>
  372d54:	e59f32f0 	ldr	r3, [pc, #752]	; 37304c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0xb68>
  372d58:	e7983003 	ldr	r3, [r8, r3]
  372d5c:	e5933000 	ldr	r3, [r3]
  372d60:	e5932000 	ldr	r2, [r3]
  372d64:	e2822001 	add	r2, r2, #1	; 0x1
  372d68:	e5832000 	str	r2, [r3]
  372d6c:	e798300b 	ldr	r3, [r8, fp]
  372d70:	e3a02001 	mov	r2, #1	; 0x1
  372d74:	e5832000 	str	r2, [r3]
  372d78:	e28dd084 	add	sp, sp, #132	; 0x84
  372d7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  372d80:	e2850008 	add	r0, r5, #8	; 0x8
  372d84:	e3e01000 	mvn	r1, #0	; 0x0
  372d88:	eb244454 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372d8c:	e3500000 	cmp	r0, #0	; 0x0
  372d90:	caffff62 	bgt	372b20 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x63c>
  372d94:	e1a00005 	mov	r0, r5
  372d98:	e28d1054 	add	r1, sp, #84	; 0x54
  372d9c:	eb23ec74 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372da0:	eaffff5e 	b	372b20 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x63c>
  372da4:	e2850008 	add	r0, r5, #8	; 0x8
  372da8:	e3e01000 	mvn	r1, #0	; 0x0
  372dac:	eb24444b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372db0:	e3500000 	cmp	r0, #0	; 0x0
  372db4:	caffffd7 	bgt	372d18 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x834>
  372db8:	e1a00005 	mov	r0, r5
  372dbc:	e28d1030 	add	r1, sp, #48	; 0x30
  372dc0:	eb23ec6b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372dc4:	eaffffd3 	b	372d18 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x834>
  372dc8:	e0850003 	add	r0, r5, r3
  372dcc:	e3e01000 	mvn	r1, #0	; 0x0
  372dd0:	eb244442 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372dd4:	e3500000 	cmp	r0, #0	; 0x0
  372dd8:	caffffc0 	bgt	372ce0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x7fc>
  372ddc:	e1a00005 	mov	r0, r5
  372de0:	e28d1034 	add	r1, sp, #52	; 0x34
  372de4:	eb23ec62 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372de8:	eaffffbc 	b	372ce0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x7fc>
  372dec:	e2850008 	add	r0, r5, #8	; 0x8
  372df0:	e3e01000 	mvn	r1, #0	; 0x0
  372df4:	eb244439 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372df8:	e3500000 	cmp	r0, #0	; 0x0
  372dfc:	caffffa9 	bgt	372ca8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x7c4>
  372e00:	e1a00005 	mov	r0, r5
  372e04:	e28d1038 	add	r1, sp, #56	; 0x38
  372e08:	eb23ec59 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372e0c:	eaffffa5 	b	372ca8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x7c4>
  372e10:	e2850008 	add	r0, r5, #8	; 0x8
  372e14:	e3e01000 	mvn	r1, #0	; 0x0
  372e18:	eb244430 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372e1c:	e3500000 	cmp	r0, #0	; 0x0
  372e20:	caffff92 	bgt	372c70 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x78c>
  372e24:	e1a00005 	mov	r0, r5
  372e28:	e28d103c 	add	r1, sp, #60	; 0x3c
  372e2c:	eb23ec50 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372e30:	eaffff8e 	b	372c70 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x78c>
  372e34:	e2850008 	add	r0, r5, #8	; 0x8
  372e38:	e3e01000 	mvn	r1, #0	; 0x0
  372e3c:	eb244427 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372e40:	e3500000 	cmp	r0, #0	; 0x0
  372e44:	caffff7b 	bgt	372c38 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x754>
  372e48:	e1a00005 	mov	r0, r5
  372e4c:	e28d1040 	add	r1, sp, #64	; 0x40
  372e50:	eb23ec47 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372e54:	eaffff77 	b	372c38 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x754>
  372e58:	e2850008 	add	r0, r5, #8	; 0x8
  372e5c:	e3e01000 	mvn	r1, #0	; 0x0
  372e60:	eb24441e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372e64:	e3500000 	cmp	r0, #0	; 0x0
  372e68:	caffff64 	bgt	372c00 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x71c>
  372e6c:	e1a00005 	mov	r0, r5
  372e70:	e28d1044 	add	r1, sp, #68	; 0x44
  372e74:	eb23ec3e 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372e78:	eaffff60 	b	372c00 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x71c>
  372e7c:	e2850008 	add	r0, r5, #8	; 0x8
  372e80:	e3e01000 	mvn	r1, #0	; 0x0
  372e84:	eb244415 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372e88:	e3500000 	cmp	r0, #0	; 0x0
  372e8c:	caffff4d 	bgt	372bc8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x6e4>
  372e90:	e1a00005 	mov	r0, r5
  372e94:	e28d1048 	add	r1, sp, #72	; 0x48
  372e98:	eb23ec35 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372e9c:	eaffff49 	b	372bc8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x6e4>
  372ea0:	e2850008 	add	r0, r5, #8	; 0x8
  372ea4:	e3e01000 	mvn	r1, #0	; 0x0
  372ea8:	eb24440c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372eac:	e3500000 	cmp	r0, #0	; 0x0
  372eb0:	caffff36 	bgt	372b90 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x6ac>
  372eb4:	e1a00005 	mov	r0, r5
  372eb8:	e28d104c 	add	r1, sp, #76	; 0x4c
  372ebc:	eb23ec2c 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372ec0:	eaffff32 	b	372b90 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x6ac>
  372ec4:	e2850008 	add	r0, r5, #8	; 0x8
  372ec8:	e3e01000 	mvn	r1, #0	; 0x0
  372ecc:	eb244403 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  372ed0:	e3500000 	cmp	r0, #0	; 0x0
  372ed4:	caffff1f 	bgt	372b58 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x674>
  372ed8:	e1a00005 	mov	r0, r5
  372edc:	e28d1050 	add	r1, sp, #80	; 0x50
  372ee0:	eb23ec23 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  372ee4:	eaffff1b 	b	372b58 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init+0x674>
  372ee8:	00b17b10 	.word	0x00b17b10
  372eec:	00b12f98 	.word	0x00b12f98
  372ef0:	00001a30 	.word	0x00001a30
  372ef4:	00b29c84 	.word	0x00b29c84
  372ef8:	00b29c50 	.word	0x00b29c50
  372efc:	0000485c 	.word	0x0000485c
  372f00:	0091d2f4 	.word	0x0091d2f4
  372f04:	0091d2fc 	.word	0x0091d2fc
  372f08:	00b29bf8 	.word	0x00b29bf8
  372f0c:	00b29bf8 	.word	0x00b29bf8
  372f10:	0091d2fc 	.word	0x0091d2fc
  372f14:	0091d2e4 	.word	0x0091d2e4
  372f18:	0091d34c 	.word	0x0091d34c
  372f1c:	0091d36c 	.word	0x0091d36c
  372f20:	0091d454 	.word	0x0091d454
  372f24:	00b29ba4 	.word	0x00b29ba4
  372f28:	0091d2a8 	.word	0x0091d2a8
  372f2c:	00b29b80 	.word	0x00b29b80
  372f30:	0091d288 	.word	0x0091d288
  372f34:	0091d294 	.word	0x0091d294
  372f38:	00b29b54 	.word	0x00b29b54
  372f3c:	0091d274 	.word	0x0091d274
  372f40:	0091d284 	.word	0x0091d284
  372f44:	00b29b28 	.word	0x00b29b28
  372f48:	0091d260 	.word	0x0091d260
  372f4c:	0091d270 	.word	0x0091d270
  372f50:	00b29af8 	.word	0x00b29af8
  372f54:	0091d24c 	.word	0x0091d24c
  372f58:	00b29ad0 	.word	0x00b29ad0
  372f5c:	0091d244 	.word	0x0091d244
  372f60:	00b29aa8 	.word	0x00b29aa8
  372f64:	0091d230 	.word	0x0091d230
  372f68:	00b29a80 	.word	0x00b29a80
  372f6c:	0091d220 	.word	0x0091d220
  372f70:	00b29a5c 	.word	0x00b29a5c
  372f74:	0091d20c 	.word	0x0091d20c
  372f78:	0091d21c 	.word	0x0091d21c
  372f7c:	00b29a2c 	.word	0x00b29a2c
  372f80:	0091d1f4 	.word	0x0091d1f4
  372f84:	00b29a04 	.word	0x00b29a04
  372f88:	0091d1d8 	.word	0x0091d1d8
  372f8c:	00b299dc 	.word	0x00b299dc
  372f90:	0091d1b4 	.word	0x0091d1b4
  372f94:	00b299b4 	.word	0x00b299b4
  372f98:	0091d1a4 	.word	0x0091d1a4
  372f9c:	00b2998c 	.word	0x00b2998c
  372fa0:	0091d188 	.word	0x0091d188
  372fa4:	00b29964 	.word	0x00b29964
  372fa8:	0091d16c 	.word	0x0091d16c
  372fac:	00b2993c 	.word	0x00b2993c
  372fb0:	0091d150 	.word	0x0091d150
  372fb4:	00b29914 	.word	0x00b29914
  372fb8:	0091d134 	.word	0x0091d134
  372fbc:	00b298ec 	.word	0x00b298ec
  372fc0:	0091d118 	.word	0x0091d118
  372fc4:	00b298c4 	.word	0x00b298c4
  372fc8:	0091d108 	.word	0x0091d108
  372fcc:	00b2989c 	.word	0x00b2989c
  372fd0:	0091d0ec 	.word	0x0091d0ec
  372fd4:	00b29874 	.word	0x00b29874
  372fd8:	0091d0c8 	.word	0x0091d0c8
  372fdc:	00b2984c 	.word	0x00b2984c
  372fe0:	0091d0ac 	.word	0x0091d0ac
  372fe4:	00b29824 	.word	0x00b29824
  372fe8:	0091d090 	.word	0x0091d090
  372fec:	00b297fc 	.word	0x00b297fc
  372ff0:	0091d074 	.word	0x0091d074
  372ff4:	00b297d4 	.word	0x00b297d4
  372ff8:	0091d05c 	.word	0x0091d05c
  372ffc:	00b297b4 	.word	0x00b297b4
  373000:	0091d044 	.word	0x0091d044
  373004:	00b29790 	.word	0x00b29790
  373008:	0091d02c 	.word	0x0091d02c
  37300c:	0091d038 	.word	0x0091d038
  373010:	00b29754 	.word	0x00b29754
  373014:	0091d010 	.word	0x0091d010
  373018:	0091d018 	.word	0x0091d018
  37301c:	00b29724 	.word	0x00b29724
  373020:	0091cff4 	.word	0x0091cff4
  373024:	00004b4c 	.word	0x00004b4c
  373028:	0091cfb4 	.word	0x0091cfb4
  37302c:	0091cf84 	.word	0x0091cf84
  373030:	0091cf54 	.word	0x0091cf54
  373034:	0091cf24 	.word	0x0091cf24
  373038:	0091cef4 	.word	0x0091cef4
  37303c:	0091cec8 	.word	0x0091cec8
  373040:	0091ce98 	.word	0x0091ce98
  373044:	0091ce68 	.word	0x0091ce68
  373048:	0091ce3c 	.word	0x0091ce3c
  37304c:	00003ff8 	.word	0x00003ff8
