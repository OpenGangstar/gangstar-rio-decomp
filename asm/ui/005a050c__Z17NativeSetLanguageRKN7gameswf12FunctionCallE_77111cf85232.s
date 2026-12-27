/* _Z17NativeSetLanguageRKN7gameswf12FunctionCallE
 * NativeSetLanguage(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35632
 * Address: 0x005a050c  Size: 0x398
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35632
 * Status: analysis listing
 */

005a050c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE>:
  5a050c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5a0510:	e1a04000 	mov	r4, r0
  5a0514:	e590100c 	ldr	r1, [r0, #12]
  5a0518:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a051c:	e5902014 	ldr	r2, [r0, #20]
  5a0520:	e3403001 	movt	r3, #1	; 0x1
  5a0524:	e59f031c 	ldr	r0, [pc, #796]	; 5a0848 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x33c>
  5a0528:	e24dd030 	sub	sp, sp, #48	; 0x30
  5a052c:	e5911000 	ldr	r1, [r1]
  5a0530:	e79f0000 	ldr	r0, [pc, r0]
  5a0534:	e0822082 	add	r2, r2, r2, lsl #1
  5a0538:	e5900000 	ldr	r0, [r0]
  5a053c:	e7906003 	ldr	r6, [r0, r3]
  5a0540:	e0810102 	add	r0, r1, r2, lsl #2
  5a0544:	e596a01c 	ldr	sl, [r6, #28]
  5a0548:	eb11df5a 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a054c:	ec410b16 	vmov	d6, r0, r1
  5a0550:	eefd6bc6 	ftosizd	s13, d6
  5a0554:	e59f02f0 	ldr	r0, [pc, #752]	; 5a084c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x340>
  5a0558:	e59f12f0 	ldr	r1, [pc, #752]	; 5a0850 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x344>
  5a055c:	e08f0000 	add	r0, pc, r0
  5a0560:	e08f1001 	add	r1, pc, r1
  5a0564:	ee169a90 	fmrs	r9, s13
  5a0568:	ebf741ad 	bl	370c24 <_ZN3glf11GlobalsBaseD1Ev-0x924>
  5a056c:	e2493001 	sub	r3, r9, #1	; 0x1
  5a0570:	e1a08000 	mov	r8, r0
  5a0574:	e3530008 	cmp	r3, #8	; 0x8
  5a0578:	908ff103 	addls	pc, pc, r3, lsl #2
  5a057c:	ea00007e 	b	5a077c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x270>
  5a0580:	ea000080 	b	5a0788 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x27c>
  5a0584:	ea000082 	b	5a0794 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x288>
  5a0588:	ea000084 	b	5a07a0 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x294>
  5a058c:	ea000086 	b	5a07ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x2a0>
  5a0590:	ea000088 	b	5a07b8 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x2ac>
  5a0594:	ea00008a 	b	5a07c4 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x2b8>
  5a0598:	ea00008c 	b	5a07d0 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x2c4>
  5a059c:	ea000000 	b	5a05a4 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x98>
  5a05a0:	ea000072 	b	5a0770 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x264>
  5a05a4:	e59f72a8 	ldr	r7, [pc, #680]	; 5a0854 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x348>
  5a05a8:	e08f7007 	add	r7, pc, r7
  5a05ac:	e59f52a4 	ldr	r5, [pc, #676]	; 5a0858 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x34c>
  5a05b0:	e1a03009 	mov	r3, r9
  5a05b4:	e59f22a0 	ldr	r2, [pc, #672]	; 5a085c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x350>
  5a05b8:	e3a00004 	mov	r0, #4	; 0x4
  5a05bc:	e08f5005 	add	r5, pc, r5
  5a05c0:	e08f2002 	add	r2, pc, r2
  5a05c4:	e1a01005 	mov	r1, r5
  5a05c8:	ebf740b7 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a05cc:	e59f228c 	ldr	r2, [pc, #652]	; 5a0860 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x354>
  5a05d0:	e1a01005 	mov	r1, r5
  5a05d4:	e1a03007 	mov	r3, r7
  5a05d8:	e08f2002 	add	r2, pc, r2
  5a05dc:	e3a00004 	mov	r0, #4	; 0x4
  5a05e0:	ebf740b1 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a05e4:	e3a02002 	mov	r2, #2	; 0x2
  5a05e8:	e1a03008 	mov	r3, r8
  5a05ec:	e3a01001 	mov	r1, #1	; 0x1
  5a05f0:	e1a00007 	mov	r0, r7
  5a05f4:	ebf741ae 	bl	370cb4 <_ZN3glf11GlobalsBaseD1Ev-0x894>
  5a05f8:	e1a00008 	mov	r0, r8
  5a05fc:	ebf74314 	bl	371254 <_ZN3glf11GlobalsBaseD1Ev-0x2f4>
  5a0600:	e594200c 	ldr	r2, [r4, #12]
  5a0604:	e5943014 	ldr	r3, [r4, #20]
  5a0608:	e5922000 	ldr	r2, [r2]
  5a060c:	e0833083 	add	r3, r3, r3, lsl #1
  5a0610:	e0820103 	add	r0, r2, r3, lsl #2
  5a0614:	eb11df27 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a0618:	ec410b17 	vmov	d7, r0, r1
  5a061c:	eefd7bc7 	ftosizd	s15, d7
  5a0620:	ee170a90 	fmrs	r0, s15
  5a0624:	ebf746e5 	bl	3721c0 <_ZN3glf20AndroidgetLangIngameEi>
  5a0628:	e594200c 	ldr	r2, [r4, #12]
  5a062c:	e5943014 	ldr	r3, [r4, #20]
  5a0630:	e5922000 	ldr	r2, [r2]
  5a0634:	e0833083 	add	r3, r3, r3, lsl #1
  5a0638:	e0820103 	add	r0, r2, r3, lsl #2
  5a063c:	eb11df1d 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a0640:	ec410b16 	vmov	d6, r0, r1
  5a0644:	eefd7bc6 	ftosizd	s15, d6
  5a0648:	e1a00006 	mov	r0, r6
  5a064c:	ee171a90 	fmrs	r1, s15
  5a0650:	ebfe0dce 	bl	523d90 <_ZN13StringManager8loadPackEj>
  5a0654:	e594200c 	ldr	r2, [r4, #12]
  5a0658:	e5943014 	ldr	r3, [r4, #20]
  5a065c:	e5922000 	ldr	r2, [r2]
  5a0660:	e0833083 	add	r3, r3, r3, lsl #1
  5a0664:	e0820103 	add	r0, r2, r3, lsl #2
  5a0668:	eb11df12 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a066c:	ec410b16 	vmov	d6, r0, r1
  5a0670:	eefd7bc6 	ftosizd	s15, d6
  5a0674:	e1a00006 	mov	r0, r6
  5a0678:	ee171a90 	fmrs	r1, s15
  5a067c:	ebfe0e59 	bl	523fe8 <_ZN13StringManager10switchPackEj>
  5a0680:	e3a00000 	mov	r0, #0	; 0x0
  5a0684:	eb0f69bb 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5a0688:	e3a00000 	mov	r0, #0	; 0x0
  5a068c:	eb0f6a97 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5a0690:	e5940014 	ldr	r0, [r4, #20]
  5a0694:	e594300c 	ldr	r3, [r4, #12]
  5a0698:	e0800080 	add	r0, r0, r0, lsl #1
  5a069c:	e5933000 	ldr	r3, [r3]
  5a06a0:	e0830100 	add	r0, r3, r0, lsl #2
  5a06a4:	eb11df03 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a06a8:	ec410b17 	vmov	d7, r0, r1
  5a06ac:	eefd7bc7 	ftosizd	s15, d7
  5a06b0:	ee170a90 	fmrs	r0, s15
  5a06b4:	ebfe076d 	bl	522470 <_ZN13StringManager7isAsianEi>
  5a06b8:	e3500000 	cmp	r0, #0	; 0x0
  5a06bc:	1a000057 	bne	5a0820 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x314>
  5a06c0:	ebf7c0d1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a06c4:	eb006c6f 	bl	5bb888 <_ZN7MenuMgr15asianFontEnableEv>
  5a06c8:	e59f4194 	ldr	r4, [pc, #404]	; 5a0864 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x358>
  5a06cc:	e08f4004 	add	r4, pc, r4
  5a06d0:	e5943000 	ldr	r3, [r4]
  5a06d4:	e3130001 	tst	r3, #1	; 0x1
  5a06d8:	0a00003f 	beq	5a07dc <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x2d0>
  5a06dc:	e59f4184 	ldr	r4, [pc, #388]	; 5a0868 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x35c>
  5a06e0:	ebf7c192 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a06e4:	e08f4004 	add	r4, pc, r4
  5a06e8:	e1a01004 	mov	r1, r4
  5a06ec:	ebfe873b 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  5a06f0:	e3500000 	cmp	r0, #0	; 0x0
  5a06f4:	0a000003 	beq	5a0708 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x1fc>
  5a06f8:	ebf7c18c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a06fc:	e1a01004 	mov	r1, r4
  5a0700:	e3a02000 	mov	r2, #0	; 0x0
  5a0704:	ebfe836e 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5a0708:	ebf7c188 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a070c:	e59f2158 	ldr	r2, [pc, #344]	; 5a086c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x360>
  5a0710:	e28d4028 	add	r4, sp, #40	; 0x28
  5a0714:	e1a0500d 	mov	r5, sp
  5a0718:	e08f2002 	add	r2, pc, r2
  5a071c:	e1a01000 	mov	r1, r0
  5a0720:	e1a0000d 	mov	r0, sp
  5a0724:	eb0054f3 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a0728:	e59f0140 	ldr	r0, [pc, #320]	; 5a0870 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x364>
  5a072c:	e1a0100d 	mov	r1, sp
  5a0730:	e08f0000 	add	r0, pc, r0
  5a0734:	eb0de092 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5a0738:	e1a0000d 	mov	r0, sp
  5a073c:	eb0de02d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a0740:	e1a00004 	mov	r0, r4
  5a0744:	ebfad4b5 	bl	455a20 <_ZN11PreferencesC1Ev>
  5a0748:	ebfadade 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5a074c:	e1a01000 	mov	r1, r0
  5a0750:	e1a00004 	mov	r0, r4
  5a0754:	ebfad4df 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5a0758:	e3a00000 	mov	r0, #0	; 0x0
  5a075c:	ebfe0ebd 	bl	524258 <_ZN13StringManager27showLanguageSelectionScreenEb>
  5a0760:	e1a00004 	mov	r0, r4
  5a0764:	ebfad4c7 	bl	455a88 <_ZN11PreferencesD1Ev>
  5a0768:	e28dd030 	add	sp, sp, #48	; 0x30
  5a076c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5a0770:	e59f70fc 	ldr	r7, [pc, #252]	; 5a0874 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x368>
  5a0774:	e08f7007 	add	r7, pc, r7
  5a0778:	eaffff8b 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a077c:	e59f70f4 	ldr	r7, [pc, #244]	; 5a0878 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x36c>
  5a0780:	e08f7007 	add	r7, pc, r7
  5a0784:	eaffff88 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a0788:	e59f70ec 	ldr	r7, [pc, #236]	; 5a087c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x370>
  5a078c:	e08f7007 	add	r7, pc, r7
  5a0790:	eaffff85 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a0794:	e59f70e4 	ldr	r7, [pc, #228]	; 5a0880 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x374>
  5a0798:	e08f7007 	add	r7, pc, r7
  5a079c:	eaffff82 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07a0:	e59f70dc 	ldr	r7, [pc, #220]	; 5a0884 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x378>
  5a07a4:	e08f7007 	add	r7, pc, r7
  5a07a8:	eaffff7f 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07ac:	e59f70d4 	ldr	r7, [pc, #212]	; 5a0888 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x37c>
  5a07b0:	e08f7007 	add	r7, pc, r7
  5a07b4:	eaffff7c 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07b8:	e59f70cc 	ldr	r7, [pc, #204]	; 5a088c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x380>
  5a07bc:	e08f7007 	add	r7, pc, r7
  5a07c0:	eaffff79 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07c4:	e59f70c4 	ldr	r7, [pc, #196]	; 5a0890 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x384>
  5a07c8:	e08f7007 	add	r7, pc, r7
  5a07cc:	eaffff76 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07d0:	e59f70bc 	ldr	r7, [pc, #188]	; 5a0894 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x388>
  5a07d4:	e08f7007 	add	r7, pc, r7
  5a07d8:	eaffff73 	b	5a05ac <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0xa0>
  5a07dc:	e1a00004 	mov	r0, r4
  5a07e0:	ebf741b4 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5a07e4:	e3500000 	cmp	r0, #0	; 0x0
  5a07e8:	0affffbb 	beq	5a06dc <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x1d0>
  5a07ec:	e59f50a4 	ldr	r5, [pc, #164]	; 5a0898 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x38c>
  5a07f0:	e08f5005 	add	r5, pc, r5
  5a07f4:	e1a00005 	mov	r0, r5
  5a07f8:	ebfdfe84 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5a07fc:	e1a00004 	mov	r0, r4
  5a0800:	ebf7425a 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5a0804:	e59f3090 	ldr	r3, [pc, #144]	; 5a089c <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x390>
  5a0808:	e1a00005 	mov	r0, r5
  5a080c:	e79f1003 	ldr	r1, [pc, r3]
  5a0810:	e59f3088 	ldr	r3, [pc, #136]	; 5a08a0 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x394>
  5a0814:	e79f2003 	ldr	r2, [pc, r3]
  5a0818:	ebf74080 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5a081c:	eaffffae 	b	5a06dc <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x1d0>
  5a0820:	e1a0000a 	mov	r0, sl
  5a0824:	ebfe0711 	bl	522470 <_ZN13StringManager7isAsianEi>
  5a0828:	e3500000 	cmp	r0, #0	; 0x0
  5a082c:	1affffa3 	bne	5a06c0 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x1b4>
  5a0830:	ebf7c075 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a0834:	eb006c13 	bl	5bb888 <_ZN7MenuMgr15asianFontEnableEv>
  5a0838:	ebf7c073 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a083c:	e3a01001 	mov	r1, #1	; 0x1
  5a0840:	eb0068d6 	bl	5baba0 <_ZN7MenuMgr13preloadGlyphsEb>
  5a0844:	eaffff9f 	b	5a06c8 <_Z17NativeSetLanguageRKN7gameswf12FunctionCallE+0x1bc>
  5a0848:	008e9754 	.word	0x008e9754
  5a084c:	007af7ec 	.word	0x007af7ec
  5a0850:	0079cb40 	.word	0x0079cb40
  5a0854:	0081d700 	.word	0x0081d700
  5a0858:	007af7a0 	.word	0x007af7a0
  5a085c:	007af7a0 	.word	0x007af7a0
  5a0860:	007af7a8 	.word	0x007af7a8
  5a0864:	00a8fefc 	.word	0x00a8fefc
  5a0868:	00a8ff8c 	.word	0x00a8ff8c
  5a086c:	007af684 	.word	0x007af684
  5a0870:	00a8ff40 	.word	0x00a8ff40
  5a0874:	007a4e5c 	.word	0x007a4e5c
  5a0878:	007c9658 	.word	0x007c9658
  5a087c:	007a4e14 	.word	0x007a4e14
  5a0880:	007ab318 	.word	0x007ab318
  5a0884:	00823234 	.word	0x00823234
  5a0888:	007adc60 	.word	0x007adc60
  5a088c:	007a4dec 	.word	0x007a4dec
  5a0890:	007a4e04 	.word	0x007a4e04
  5a0894:	007a4dd8 	.word	0x007a4dd8
  5a0898:	00a8fe80 	.word	0x00a8fe80
  5a089c:	008e5f40 	.word	0x008e5f40
  5a08a0:	008e64c8 	.word	0x008e64c8
