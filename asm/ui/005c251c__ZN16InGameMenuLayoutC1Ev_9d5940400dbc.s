/* _ZN16InGameMenuLayoutC1Ev
 * InGameMenuLayout::InGameMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26864
 * Address: 0x005c251c  Size: 0x3d0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26864
 * Status: analysis listing
 */

005c251c <_ZN16InGameMenuLayoutC1Ev>:
  5c251c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c2520:	e59f537c 	ldr	r5, [pc, #892]	; 5c28a4 <_ZN16InGameMenuLayoutC1Ev+0x388>
  5c2524:	e59f137c 	ldr	r1, [pc, #892]	; 5c28a8 <_ZN16InGameMenuLayoutC1Ev+0x38c>
  5c2528:	e24ddf7b 	sub	sp, sp, #492	; 0x1ec
  5c252c:	e08f5005 	add	r5, pc, r5
  5c2530:	e1a04000 	mov	r4, r0
  5c2534:	e3a03001 	mov	r3, #1	; 0x1
  5c2538:	e3002825 	movw	r2, #2085	; 0x825
  5c253c:	e795c001 	ldr	ip, [r5, r1]
  5c2540:	e3a00f46 	mov	r0, #280	; 0x118
  5c2544:	e58d1020 	str	r1, [sp, #32]
  5c2548:	e28def5e 	add	lr, sp, #376	; 0x178
  5c254c:	e59f1358 	ldr	r1, [pc, #856]	; 5c28ac <_ZN16InGameMenuLayoutC1Ev+0x390>
  5c2550:	e28d6d07 	add	r6, sp, #448	; 0x1c0
  5c2554:	e59cc000 	ldr	ip, [ip]
  5c2558:	e28d7f67 	add	r7, sp, #412	; 0x19c
  5c255c:	e08f1001 	add	r1, pc, r1
  5c2560:	e58de008 	str	lr, [sp, #8]
  5c2564:	e28de0e8 	add	lr, sp, #232	; 0xe8
  5c2568:	e58de00c 	str	lr, [sp, #12]
  5c256c:	e58dc1e4 	str	ip, [sp, #484]
  5c2570:	e28de0c4 	add	lr, sp, #196	; 0xc4
  5c2574:	e58de010 	str	lr, [sp, #16]
  5c2578:	e28de0a0 	add	lr, sp, #160	; 0xa0
  5c257c:	e58de014 	str	lr, [sp, #20]
  5c2580:	ebf72749 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c2584:	e59f3324 	ldr	r3, [pc, #804]	; 5c28b0 <_ZN16InGameMenuLayoutC1Ev+0x394>
  5c2588:	e28d1058 	add	r1, sp, #88	; 0x58
  5c258c:	e58d1018 	str	r1, [sp, #24]
  5c2590:	e28d2034 	add	r2, sp, #52	; 0x34
  5c2594:	e59f1318 	ldr	r1, [pc, #792]	; 5c28b4 <_ZN16InGameMenuLayoutC1Ev+0x398>
  5c2598:	e28d8f55 	add	r8, sp, #340	; 0x154
  5c259c:	e7953003 	ldr	r3, [r5, r3]
  5c25a0:	e28d9e13 	add	r9, sp, #304	; 0x130
  5c25a4:	e58d201c 	str	r2, [sp, #28]
  5c25a8:	e08f1001 	add	r1, pc, r1
  5c25ac:	e28daf43 	add	sl, sp, #268	; 0x10c
  5c25b0:	e28db07c 	add	fp, sp, #124	; 0x7c
  5c25b4:	e5932000 	ldr	r2, [r3]
  5c25b8:	e58d3024 	str	r3, [sp, #36]
  5c25bc:	e58d0004 	str	r0, [sp, #4]
  5c25c0:	ebffdc12 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c25c4:	e59f32ec 	ldr	r3, [pc, #748]	; 5c28b8 <_ZN16InGameMenuLayoutC1Ev+0x39c>
  5c25c8:	e3a02000 	mov	r2, #0	; 0x0
  5c25cc:	e59dc004 	ldr	ip, [sp, #4]
  5c25d0:	e3a00001 	mov	r0, #1	; 0x1
  5c25d4:	e59f12e0 	ldr	r1, [pc, #736]	; 5c28bc <_ZN16InGameMenuLayoutC1Ev+0x3a0>
  5c25d8:	e7953003 	ldr	r3, [r5, r3]
  5c25dc:	e584c004 	str	ip, [r4, #4]
  5c25e0:	e08f1001 	add	r1, pc, r1
  5c25e4:	e2833008 	add	r3, r3, #8	; 0x8
  5c25e8:	e5843000 	str	r3, [r4]
  5c25ec:	e59f32cc 	ldr	r3, [pc, #716]	; 5c28c0 <_ZN16InGameMenuLayoutC1Ev+0x3a4>
  5c25f0:	e5c40008 	strb	r0, [r4, #8]
  5c25f4:	e7950003 	ldr	r0, [r5, r3]
  5c25f8:	eb006c49 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c25fc:	e5943004 	ldr	r3, [r4, #4]
  5c2600:	e3a01000 	mov	r1, #0	; 0x0
  5c2604:	e584000c 	str	r0, [r4, #12]
  5c2608:	e1a00006 	mov	r0, r6
  5c260c:	e58d3004 	str	r3, [sp, #4]
  5c2610:	eb0f5ccc 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2614:	e59d3004 	ldr	r3, [sp, #4]
  5c2618:	e1a00007 	mov	r0, r7
  5c261c:	e59f22a0 	ldr	r2, [pc, #672]	; 5c28c4 <_ZN16InGameMenuLayoutC1Ev+0x3a8>
  5c2620:	e1a01003 	mov	r1, r3
  5c2624:	e1a03006 	mov	r3, r6
  5c2628:	e08f2002 	add	r2, pc, r2
  5c262c:	eb117117 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c2630:	e59f3290 	ldr	r3, [pc, #656]	; 5c28c8 <_ZN16InGameMenuLayoutC1Ev+0x3ac>
  5c2634:	e1a02004 	mov	r2, r4
  5c2638:	e1a00007 	mov	r0, r7
  5c263c:	e7951003 	ldr	r1, [r5, r3]
  5c2640:	eb0f6145 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c2644:	e1a00007 	mov	r0, r7
  5c2648:	eb0f5ce6 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c264c:	e1a00006 	mov	r0, r6
  5c2650:	eb0f5ce4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2654:	e3a01000 	mov	r1, #0	; 0x0
  5c2658:	e59d0008 	ldr	r0, [sp, #8]
  5c265c:	e5946004 	ldr	r6, [r4, #4]
  5c2660:	eb0f5cb8 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2664:	e59f2260 	ldr	r2, [pc, #608]	; 5c28cc <_ZN16InGameMenuLayoutC1Ev+0x3b0>
  5c2668:	e1a00008 	mov	r0, r8
  5c266c:	e1a01006 	mov	r1, r6
  5c2670:	e59d3008 	ldr	r3, [sp, #8]
  5c2674:	e08f2002 	add	r2, pc, r2
  5c2678:	eb117104 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c267c:	e59f324c 	ldr	r3, [pc, #588]	; 5c28d0 <_ZN16InGameMenuLayoutC1Ev+0x3b4>
  5c2680:	e1a02004 	mov	r2, r4
  5c2684:	e1a00008 	mov	r0, r8
  5c2688:	e7956003 	ldr	r6, [r5, r3]
  5c268c:	e1a01006 	mov	r1, r6
  5c2690:	eb0f6131 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c2694:	e1a00008 	mov	r0, r8
  5c2698:	eb0f5cd2 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c269c:	e59d0008 	ldr	r0, [sp, #8]
  5c26a0:	eb0f5cd0 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c26a4:	e3a01000 	mov	r1, #0	; 0x0
  5c26a8:	e1a00009 	mov	r0, r9
  5c26ac:	e5947004 	ldr	r7, [r4, #4]
  5c26b0:	eb0f5ca4 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c26b4:	e59f2218 	ldr	r2, [pc, #536]	; 5c28d4 <_ZN16InGameMenuLayoutC1Ev+0x3b8>
  5c26b8:	e1a03009 	mov	r3, r9
  5c26bc:	e1a01007 	mov	r1, r7
  5c26c0:	e08f2002 	add	r2, pc, r2
  5c26c4:	e1a0000a 	mov	r0, sl
  5c26c8:	eb1170f0 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c26cc:	e1a01006 	mov	r1, r6
  5c26d0:	e1a02004 	mov	r2, r4
  5c26d4:	e1a0000a 	mov	r0, sl
  5c26d8:	eb0f611f 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c26dc:	e1a0000a 	mov	r0, sl
  5c26e0:	eb0f5cc0 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c26e4:	e1a00009 	mov	r0, r9
  5c26e8:	eb0f5cbe 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c26ec:	e3a01000 	mov	r1, #0	; 0x0
  5c26f0:	e59d000c 	ldr	r0, [sp, #12]
  5c26f4:	e5947004 	ldr	r7, [r4, #4]
  5c26f8:	eb0f5c92 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c26fc:	e59f21d4 	ldr	r2, [pc, #468]	; 5c28d8 <_ZN16InGameMenuLayoutC1Ev+0x3bc>
  5c2700:	e59d300c 	ldr	r3, [sp, #12]
  5c2704:	e1a01007 	mov	r1, r7
  5c2708:	e08f2002 	add	r2, pc, r2
  5c270c:	e59d0010 	ldr	r0, [sp, #16]
  5c2710:	eb1170de 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c2714:	e1a01006 	mov	r1, r6
  5c2718:	e1a02004 	mov	r2, r4
  5c271c:	e59d0010 	ldr	r0, [sp, #16]
  5c2720:	eb0f610d 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c2724:	e59d0010 	ldr	r0, [sp, #16]
  5c2728:	eb0f5cae 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c272c:	e59d000c 	ldr	r0, [sp, #12]
  5c2730:	eb0f5cac 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2734:	e3a01000 	mov	r1, #0	; 0x0
  5c2738:	e59d0014 	ldr	r0, [sp, #20]
  5c273c:	e5947004 	ldr	r7, [r4, #4]
  5c2740:	eb0f5c80 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2744:	e59f2190 	ldr	r2, [pc, #400]	; 5c28dc <_ZN16InGameMenuLayoutC1Ev+0x3c0>
  5c2748:	e1a0000b 	mov	r0, fp
  5c274c:	e59d3014 	ldr	r3, [sp, #20]
  5c2750:	e1a01007 	mov	r1, r7
  5c2754:	e08f2002 	add	r2, pc, r2
  5c2758:	eb1170cc 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c275c:	e1a01006 	mov	r1, r6
  5c2760:	e1a02004 	mov	r2, r4
  5c2764:	e1a0000b 	mov	r0, fp
  5c2768:	eb0f60fb 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c276c:	e1a0000b 	mov	r0, fp
  5c2770:	eb0f5c9c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2774:	e59d0014 	ldr	r0, [sp, #20]
  5c2778:	eb0f5c9a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c277c:	e3a01000 	mov	r1, #0	; 0x0
  5c2780:	e59d0018 	ldr	r0, [sp, #24]
  5c2784:	e5947004 	ldr	r7, [r4, #4]
  5c2788:	eb0f5c6e 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c278c:	e59f214c 	ldr	r2, [pc, #332]	; 5c28e0 <_ZN16InGameMenuLayoutC1Ev+0x3c4>
  5c2790:	e59d3018 	ldr	r3, [sp, #24]
  5c2794:	e1a01007 	mov	r1, r7
  5c2798:	e08f2002 	add	r2, pc, r2
  5c279c:	e59d001c 	ldr	r0, [sp, #28]
  5c27a0:	eb1170ba 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c27a4:	e1a02004 	mov	r2, r4
  5c27a8:	e1a01006 	mov	r1, r6
  5c27ac:	e59d001c 	ldr	r0, [sp, #28]
  5c27b0:	eb0f60e9 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c27b4:	e59d001c 	ldr	r0, [sp, #28]
  5c27b8:	eb0f5c8a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c27bc:	e59d0018 	ldr	r0, [sp, #24]
  5c27c0:	eb0f5c88 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c27c4:	e594000c 	ldr	r0, [r4, #12]
  5c27c8:	ebfbd29b 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c27cc:	e59f3110 	ldr	r3, [pc, #272]	; 5c28e4 <_ZN16InGameMenuLayoutC1Ev+0x3c8>
  5c27d0:	e7956003 	ldr	r6, [r5, r3]
  5c27d4:	e1a07000 	mov	r7, r0
  5c27d8:	e5960000 	ldr	r0, [r6]
  5c27dc:	ebfbd296 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c27e0:	e5901010 	ldr	r1, [r0, #16]
  5c27e4:	e1a00007 	mov	r0, r7
  5c27e8:	ebfb145f 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c27ec:	e594000c 	ldr	r0, [r4, #12]
  5c27f0:	ebfbd291 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c27f4:	e1a07000 	mov	r7, r0
  5c27f8:	e5960000 	ldr	r0, [r6]
  5c27fc:	ebfbd28e 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2800:	e5901014 	ldr	r1, [r0, #20]
  5c2804:	e1a00007 	mov	r0, r7
  5c2808:	ebfb1457 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c280c:	e594000c 	ldr	r0, [r4, #12]
  5c2810:	ebfbd289 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2814:	e1a07000 	mov	r7, r0
  5c2818:	e5960000 	ldr	r0, [r6]
  5c281c:	ebfbd286 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2820:	e5901018 	ldr	r1, [r0, #24]
  5c2824:	e1a00007 	mov	r0, r7
  5c2828:	ebfb144f 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c282c:	e1a00004 	mov	r0, r4
  5c2830:	eb00006c 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  5c2834:	e59f30ac 	ldr	r3, [pc, #172]	; 5c28e8 <_ZN16InGameMenuLayoutC1Ev+0x3cc>
  5c2838:	e7953003 	ldr	r3, [r5, r3]
  5c283c:	e5d33000 	ldrb	r3, [r3]
  5c2840:	e3530000 	cmp	r3, #0	; 0x0
  5c2844:	0a00000c 	beq	5c287c <_ZN16InGameMenuLayoutC1Ev+0x360>
  5c2848:	e59d3024 	ldr	r3, [sp, #36]
  5c284c:	e28d6028 	add	r6, sp, #40	; 0x28
  5c2850:	e28d2030 	add	r2, sp, #48	; 0x30
  5c2854:	e1a00006 	mov	r0, r6
  5c2858:	e5931000 	ldr	r1, [r3]
  5c285c:	eb1ab02e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c2860:	e1a00006 	mov	r0, r6
  5c2864:	e5941004 	ldr	r1, [r4, #4]
  5c2868:	ebffd560 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c286c:	e59d0028 	ldr	r0, [sp, #40]
  5c2870:	e28d102c 	add	r1, sp, #44	; 0x2c
  5c2874:	e240000c 	sub	r0, r0, #12	; 0xc
  5c2878:	eb1aadbe 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c287c:	e59d1020 	ldr	r1, [sp, #32]
  5c2880:	e1a00004 	mov	r0, r4
  5c2884:	e59d21e4 	ldr	r2, [sp, #484]
  5c2888:	e7953001 	ldr	r3, [r5, r1]
  5c288c:	e5933000 	ldr	r3, [r3]
  5c2890:	e1520003 	cmp	r2, r3
  5c2894:	1a000001 	bne	5c28a0 <_ZN16InGameMenuLayoutC1Ev+0x384>
  5c2898:	e28ddf7b 	add	sp, sp, #492	; 0x1ec
  5c289c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c28a0:	ebf6b861 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c28a4:	008c2f78 	.word	0x008c2f78
  5c28a8:	00004038 	.word	0x00004038
  5c28ac:	0078f25c 	.word	0x0078f25c
  5c28b0:	00003a20 	.word	0x00003a20
  5c28b4:	0076814c 	.word	0x0076814c
  5c28b8:	00000ab4 	.word	0x00000ab4
  5c28bc:	00778b44 	.word	0x00778b44
  5c28c0:	00003600 	.word	0x00003600
  5c28c4:	0078f5bc 	.word	0x0078f5bc
  5c28c8:	000048e8 	.word	0x000048e8
  5c28cc:	0078f580 	.word	0x0078f580
  5c28d0:	00002b40 	.word	0x00002b40
  5c28d4:	0078f550 	.word	0x0078f550
  5c28d8:	0078f524 	.word	0x0078f524
  5c28dc:	0078f4f4 	.word	0x0078f4f4
  5c28e0:	0078f4cc 	.word	0x0078f4cc
  5c28e4:	00003748 	.word	0x00003748
  5c28e8:	00000794 	.word	0x00000794
