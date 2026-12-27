/* _ZN14ScriptCommands14SystemOpenShop5setupEv
 * ScriptCommands::SystemOpenShop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35308
 * Address: 0x006124f8  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35308
 * Status: analysis listing
 */

006124f8 <_ZN14ScriptCommands14SystemOpenShop5setupEv>:
  6124f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6124fc:	e2801010 	add	r1, r0, #16	; 0x10
  612500:	e24dd030 	sub	sp, sp, #48	; 0x30
  612504:	e5900004 	ldr	r0, [r0, #4]
  612508:	ebf9c15b 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  61250c:	e59f1230 	ldr	r1, [pc, #560]	; 612744 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x24c>
  612510:	e08f1001 	add	r1, pc, r1
  612514:	e5907030 	ldr	r7, [r0, #48]
  612518:	e1a04000 	mov	r4, r0
  61251c:	e1a00007 	mov	r0, r7
  612520:	ebf57b75 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  612524:	e2505000 	subs	r5, r0, #0	; 0x0
  612528:	0a00001b 	beq	61259c <_ZN14ScriptCommands14SystemOpenShop5setupEv+0xa4>
  61252c:	ebf5fa6a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  612530:	e59f1210 	ldr	r1, [pc, #528]	; 612748 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x250>
  612534:	e3a03001 	mov	r3, #1	; 0x1
  612538:	e3a0205f 	mov	r2, #95	; 0x5f
  61253c:	e08f1001 	add	r1, pc, r1
  612540:	e28d5010 	add	r5, sp, #16	; 0x10
  612544:	e1a06000 	mov	r6, r0
  612548:	e3a00058 	mov	r0, #88	; 0x58
  61254c:	ebf5e756 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612550:	e1a07000 	mov	r7, r0
  612554:	ebf6b25c 	bl	3beecc <_ZN16GSCustomShopMenuC1Ev>
  612558:	e1a00006 	mov	r0, r6
  61255c:	e1a01007 	mov	r1, r7
  612560:	ebf64f27 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  612564:	e5941030 	ldr	r1, [r4, #48]
  612568:	e28d202c 	add	r2, sp, #44	; 0x2c
  61256c:	e1a00005 	mov	r0, r5
  612570:	ebf78ab4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  612574:	e1a00007 	mov	r0, r7
  612578:	e3a01001 	mov	r1, #1	; 0x1
  61257c:	e1a02005 	mov	r2, r5
  612580:	ebf6b28b 	bl	3befb4 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  612584:	e59d0010 	ldr	r0, [sp, #16]
  612588:	e28d1018 	add	r1, sp, #24	; 0x18
  61258c:	e240000c 	sub	r0, r0, #12	; 0xc
  612590:	ebf7cab2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  612594:	e28dd030 	add	sp, sp, #48	; 0x30
  612598:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61259c:	e59f11a8 	ldr	r1, [pc, #424]	; 61274c <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x254>
  6125a0:	e1a00007 	mov	r0, r7
  6125a4:	e08f1001 	add	r1, pc, r1
  6125a8:	ebf57b53 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  6125ac:	e2506000 	subs	r6, r0, #0	; 0x0
  6125b0:	0a00001a 	beq	612620 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x128>
  6125b4:	ebf5fa48 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  6125b8:	e59f1190 	ldr	r1, [pc, #400]	; 612750 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x258>
  6125bc:	e3a03001 	mov	r3, #1	; 0x1
  6125c0:	e3a0205f 	mov	r2, #95	; 0x5f
  6125c4:	e08f1001 	add	r1, pc, r1
  6125c8:	e28d600c 	add	r6, sp, #12	; 0xc
  6125cc:	e1a07000 	mov	r7, r0
  6125d0:	e3a00058 	mov	r0, #88	; 0x58
  6125d4:	ebf5e734 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6125d8:	e1a08000 	mov	r8, r0
  6125dc:	ebf6b23a 	bl	3beecc <_ZN16GSCustomShopMenuC1Ev>
  6125e0:	e1a00007 	mov	r0, r7
  6125e4:	e1a01008 	mov	r1, r8
  6125e8:	ebf64f05 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  6125ec:	e5941030 	ldr	r1, [r4, #48]
  6125f0:	e28d2028 	add	r2, sp, #40	; 0x28
  6125f4:	e1a00006 	mov	r0, r6
  6125f8:	ebf78a92 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  6125fc:	e1a00008 	mov	r0, r8
  612600:	e1a01005 	mov	r1, r5
  612604:	e1a02006 	mov	r2, r6
  612608:	ebf6b269 	bl	3befb4 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  61260c:	e59d000c 	ldr	r0, [sp, #12]
  612610:	e28d1014 	add	r1, sp, #20	; 0x14
  612614:	e240000c 	sub	r0, r0, #12	; 0xc
  612618:	ebf7ca90 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  61261c:	eaffffdc 	b	612594 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x9c>
  612620:	e59f112c 	ldr	r1, [pc, #300]	; 612754 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x25c>
  612624:	e1a00007 	mov	r0, r7
  612628:	e08f1001 	add	r1, pc, r1
  61262c:	ebf57b32 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  612630:	e3500000 	cmp	r0, #0	; 0x0
  612634:	0a00000e 	beq	612674 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x17c>
  612638:	ebf5fa27 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  61263c:	e28d5008 	add	r5, sp, #8	; 0x8
  612640:	eb000f2e 	bl	616300 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>
  612644:	e5941030 	ldr	r1, [r4, #48]
  612648:	e28d2024 	add	r2, sp, #36	; 0x24
  61264c:	e1a07000 	mov	r7, r0
  612650:	e1a00005 	mov	r0, r5
  612654:	ebf78a7b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  612658:	e1a00007 	mov	r0, r7
  61265c:	e1a01006 	mov	r1, r6
  612660:	e1a02005 	mov	r2, r5
  612664:	ebf6d4b2 	bl	3c7934 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  612668:	e1a00005 	mov	r0, r5
  61266c:	ebf78aa4 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  612670:	eaffffc7 	b	612594 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x9c>
  612674:	e59f10dc 	ldr	r1, [pc, #220]	; 612758 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x260>
  612678:	e1a00007 	mov	r0, r7
  61267c:	e08f1001 	add	r1, pc, r1
  612680:	ebf57b1d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  612684:	e3500000 	cmp	r0, #0	; 0x0
  612688:	0a00000e 	beq	6126c8 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x1d0>
  61268c:	ebf5fa12 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  612690:	e28d5004 	add	r5, sp, #4	; 0x4
  612694:	eb000f19 	bl	616300 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>
  612698:	e5941030 	ldr	r1, [r4, #48]
  61269c:	e28d2020 	add	r2, sp, #32	; 0x20
  6126a0:	e1a06000 	mov	r6, r0
  6126a4:	e1a00005 	mov	r0, r5
  6126a8:	ebf78a66 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  6126ac:	e1a00006 	mov	r0, r6
  6126b0:	e3a01001 	mov	r1, #1	; 0x1
  6126b4:	e1a02005 	mov	r2, r5
  6126b8:	ebf6d49d 	bl	3c7934 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6126bc:	e1a00005 	mov	r0, r5
  6126c0:	ebf78a8f 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  6126c4:	eaffffb2 	b	612594 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x9c>
  6126c8:	e59f108c 	ldr	r1, [pc, #140]	; 61275c <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x264>
  6126cc:	e1a00007 	mov	r0, r7
  6126d0:	e08f1001 	add	r1, pc, r1
  6126d4:	ebf57b08 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  6126d8:	e3500000 	cmp	r0, #0	; 0x0
  6126dc:	0affffac 	beq	612594 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x9c>
  6126e0:	ebf5f9fd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  6126e4:	e59f1074 	ldr	r1, [pc, #116]	; 612760 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x268>
  6126e8:	e3a03001 	mov	r3, #1	; 0x1
  6126ec:	e3a0205f 	mov	r2, #95	; 0x5f
  6126f0:	e08f1001 	add	r1, pc, r1
  6126f4:	e1a0500d 	mov	r5, sp
  6126f8:	e1a06000 	mov	r6, r0
  6126fc:	e3a00028 	mov	r0, #40	; 0x28
  612700:	ebf5e6e9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612704:	e1a07000 	mov	r7, r0
  612708:	ebf69e1b 	bl	3b9f7c <_ZN15GSCarRentalMenuC1Ev>
  61270c:	e1a00006 	mov	r0, r6
  612710:	e1a01007 	mov	r1, r7
  612714:	ebf64eba 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  612718:	e5941030 	ldr	r1, [r4, #48]
  61271c:	e28d201c 	add	r2, sp, #28	; 0x1c
  612720:	e1a0000d 	mov	r0, sp
  612724:	ebf78a47 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  612728:	e1a00007 	mov	r0, r7
  61272c:	e3a01001 	mov	r1, #1	; 0x1
  612730:	e1a0200d 	mov	r2, sp
  612734:	ebf69e62 	bl	3ba0c4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  612738:	e1a0000d 	mov	r0, sp
  61273c:	ebf78a70 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  612740:	eaffff93 	b	612594 <_ZN14ScriptCommands14SystemOpenShop5setupEv+0x9c>
  612744:	00742644 	.word	0x00742644
  612748:	00717f14 	.word	0x00717f14
  61274c:	007425c8 	.word	0x007425c8
  612750:	00717e8c 	.word	0x00717e8c
  612754:	00742560 	.word	0x00742560
  612758:	00742528 	.word	0x00742528
  61275c:	007424ec 	.word	0x007424ec
  612760:	00717d60 	.word	0x00717d60
