/* _ZN12StoryManager26UnlockSpecialLevelFeaturesEv
 * StoryManager::UnlockSpecialLevelFeatures()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30854
 * Address: 0x004614d8  Size: 0x4ac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 30854
 * Status: analysis listing
 */

004614d8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv>:
  4614d8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4614dc:	e59f4478 	ldr	r4, [pc, #1144]	; 46195c <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x484>
  4614e0:	e59fb478 	ldr	fp, [pc, #1144]	; 461960 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x488>
  4614e4:	e24dde49 	sub	sp, sp, #1168	; 0x490
  4614e8:	e08f4004 	add	r4, pc, r4
  4614ec:	e24dd004 	sub	sp, sp, #4	; 0x4
  4614f0:	e28d7070 	add	r7, sp, #112	; 0x70
  4614f4:	e59f1468 	ldr	r1, [pc, #1128]	; 461964 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x48c>
  4614f8:	e794300b 	ldr	r3, [r4, fp]
  4614fc:	e2479004 	sub	r9, r7, #4	; 0x4
  461500:	e28d5030 	add	r5, sp, #48	; 0x30
  461504:	e3a06000 	mov	r6, #0	; 0x0
  461508:	e245500c 	sub	r5, r5, #12	; 0xc
  46150c:	e3a02001 	mov	r2, #1	; 0x1
  461510:	e5933000 	ldr	r3, [r3]
  461514:	e08f1001 	add	r1, pc, r1
  461518:	e1a00009 	mov	r0, r9
  46151c:	e28d8010 	add	r8, sp, #16	; 0x10
  461520:	e58d348c 	str	r3, [sp, #1164]
  461524:	eb035343 	bl	536238 <_ZN9ResStreamC1EPKci>
  461528:	e1a02006 	mov	r2, r6
  46152c:	e1a01009 	mov	r1, r9
  461530:	e1a00005 	mov	r0, r5
  461534:	eb034f4c 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  461538:	e59f3428 	ldr	r3, [pc, #1064]	; 461968 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x490>
  46153c:	e3a01008 	mov	r1, #8	; 0x8
  461540:	e1a00005 	mov	r0, r5
  461544:	e58d6018 	str	r6, [sp, #24]
  461548:	e7943003 	ldr	r3, [r4, r3]
  46154c:	e58d601c 	str	r6, [sp, #28]
  461550:	e283300c 	add	r3, r3, #12	; 0xc
  461554:	e58d6020 	str	r6, [sp, #32]
  461558:	e58d3014 	str	r3, [sp, #20]
  46155c:	e58d3010 	str	r3, [sp, #16]
  461560:	eb034f75 	bl	53533c <_ZN10DataStream4SkipEi>
  461564:	e1a00005 	mov	r0, r5
  461568:	eb034f9e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  46156c:	e58d0008 	str	r0, [sp, #8]
  461570:	e1a00005 	mov	r0, r5
  461574:	eb034f9b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  461578:	e1a01008 	mov	r1, r8
  46157c:	e58d000c 	str	r0, [sp, #12]
  461580:	e1a00005 	mov	r0, r5
  461584:	eb035032 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  461588:	e2881004 	add	r1, r8, #4	; 0x4
  46158c:	e1a00005 	mov	r0, r5
  461590:	eb03502f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  461594:	e1a00005 	mov	r0, r5
  461598:	eb034f92 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  46159c:	e1a01000 	mov	r1, r0
  4615a0:	e2880008 	add	r0, r8, #8	; 0x8
  4615a4:	eb00f5b7 	bl	49ec88 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11e8>
  4615a8:	e59da018 	ldr	sl, [sp, #24]
  4615ac:	e59d301c 	ldr	r3, [sp, #28]
  4615b0:	e06a3003 	rsb	r3, sl, r3
  4615b4:	e1b03123 	lsrs	r3, r3, #2
  4615b8:	0a00000a 	beq	4615e8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x110>
  4615bc:	e1a08006 	mov	r8, r6
  4615c0:	e1a00005 	mov	r0, r5
  4615c4:	e2888001 	add	r8, r8, #1	; 0x1
  4615c8:	eb034f86 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4615cc:	e78a0106 	str	r0, [sl, r6, lsl #2]
  4615d0:	e1a06008 	mov	r6, r8
  4615d4:	e59da018 	ldr	sl, [sp, #24]
  4615d8:	e59d301c 	ldr	r3, [sp, #28]
  4615dc:	e06a3003 	rsb	r3, sl, r3
  4615e0:	e1580143 	cmp	r8, r3, asr #2
  4615e4:	3afffff5 	bcc	4615c0 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0xe8>
  4615e8:	e59f637c 	ldr	r6, [pc, #892]	; 46196c <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x494>
  4615ec:	e59d1008 	ldr	r1, [sp, #8]
  4615f0:	e7943006 	ldr	r3, [r4, r6]
  4615f4:	e5932000 	ldr	r2, [r3]
  4615f8:	e5821684 	str	r1, [r2, #1668]
  4615fc:	e5930000 	ldr	r0, [r3]
  461600:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  461604:	eb019fe4 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  461608:	e59d3008 	ldr	r3, [sp, #8]
  46160c:	e3530000 	cmp	r3, #0	; 0x0
  461610:	ba000008 	blt	461638 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x160>
  461614:	e3a05000 	mov	r5, #0	; 0x0
  461618:	ebfffe1f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  46161c:	e1a01005 	mov	r1, r5
  461620:	e3a02001 	mov	r2, #1	; 0x1
  461624:	e0855002 	add	r5, r5, r2
  461628:	eb000838 	bl	463710 <_ZN12StoryManager26UnlockAllShopItemWithLevelEib>
  46162c:	e59d3008 	ldr	r3, [sp, #8]
  461630:	e1530005 	cmp	r3, r5
  461634:	aafffff7 	bge	461618 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x140>
  461638:	e59f0330 	ldr	r0, [pc, #816]	; 461970 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x498>
  46163c:	e2472008 	sub	r2, r7, #8	; 0x8
  461640:	e7943006 	ldr	r3, [r4, r6]
  461644:	e28d5e49 	add	r5, sp, #1168	; 0x490
  461648:	e08f0000 	add	r0, pc, r0
  46164c:	e28d8060 	add	r8, sp, #96	; 0x60
  461650:	e2801006 	add	r1, r0, #6	; 0x6
  461654:	e593a000 	ldr	sl, [r3]
  461658:	eb00c09f 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  46165c:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  461660:	e5250450 	str	r0, [r5, #-1104]!
  461664:	e1a0000a 	mov	r0, sl
  461668:	e1a01005 	mov	r1, r5
  46166c:	eb019fd7 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  461670:	e2481008 	sub	r1, r8, #8	; 0x8
  461674:	e1a0a000 	mov	sl, r0
  461678:	e59d0040 	ldr	r0, [sp, #64]
  46167c:	e240000c 	sub	r0, r0, #12	; 0xc
  461680:	ebfe8e76 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  461684:	e59d3018 	ldr	r3, [sp, #24]
  461688:	e5931000 	ldr	r1, [r3]
  46168c:	e3510000 	cmp	r1, #0	; 0x0
  461690:	da000014 	ble	4616e8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x210>
  461694:	e3a03000 	mov	r3, #0	; 0x0
  461698:	e59a2004 	ldr	r2, [sl, #4]
  46169c:	e352000e 	cmp	r2, #14	; 0xe
  4616a0:	ca00000d 	bgt	4616dc <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x204>
  4616a4:	e2822001 	add	r2, r2, #1	; 0x1
  4616a8:	e1a0000a 	mov	r0, sl
  4616ac:	e58a2004 	str	r2, [sl, #4]
  4616b0:	e59a2000 	ldr	r2, [sl]
  4616b4:	e58d3004 	str	r3, [sp, #4]
  4616b8:	e1a0e00f 	mov	lr, pc
  4616bc:	e592f000 	ldr	pc, [r2]
  4616c0:	e59a2000 	ldr	r2, [sl]
  4616c4:	e1a0000a 	mov	r0, sl
  4616c8:	e1a0e00f 	mov	lr, pc
  4616cc:	e592f004 	ldr	pc, [r2, #4]
  4616d0:	e59d2018 	ldr	r2, [sp, #24]
  4616d4:	e59d3004 	ldr	r3, [sp, #4]
  4616d8:	e5921000 	ldr	r1, [r2]
  4616dc:	e2833001 	add	r3, r3, #1	; 0x1
  4616e0:	e1530001 	cmp	r3, r1
  4616e4:	baffffeb 	blt	461698 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x1c0>
  4616e8:	e59f0284 	ldr	r0, [pc, #644]	; 461974 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x49c>
  4616ec:	e247200c 	sub	r2, r7, #12	; 0xc
  4616f0:	e7943006 	ldr	r3, [r4, r6]
  4616f4:	e08f0000 	add	r0, pc, r0
  4616f8:	e2801008 	add	r1, r0, #8	; 0x8
  4616fc:	e5937000 	ldr	r7, [r3]
  461700:	eb00c075 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  461704:	e2451004 	sub	r1, r5, #4	; 0x4
  461708:	e2877eb1 	add	r7, r7, #2832	; 0xb10
  46170c:	e58d003c 	str	r0, [sp, #60]
  461710:	e1a00007 	mov	r0, r7
  461714:	eb019fad 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  461718:	e248100c 	sub	r1, r8, #12	; 0xc
  46171c:	e1a07000 	mov	r7, r0
  461720:	e59d003c 	ldr	r0, [sp, #60]
  461724:	e240000c 	sub	r0, r0, #12	; 0xc
  461728:	ebfe8e4c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  46172c:	e59d3018 	ldr	r3, [sp, #24]
  461730:	e5932004 	ldr	r2, [r3, #4]
  461734:	e3520000 	cmp	r2, #0	; 0x0
  461738:	da000012 	ble	461788 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x2b0>
  46173c:	e3a0a000 	mov	sl, #0	; 0x0
  461740:	e5973004 	ldr	r3, [r7, #4]
  461744:	e353000e 	cmp	r3, #14	; 0xe
  461748:	ca00000b 	bgt	46177c <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x2a4>
  46174c:	e2833001 	add	r3, r3, #1	; 0x1
  461750:	e1a00007 	mov	r0, r7
  461754:	e5873004 	str	r3, [r7, #4]
  461758:	e5973000 	ldr	r3, [r7]
  46175c:	e1a0e00f 	mov	lr, pc
  461760:	e593f000 	ldr	pc, [r3]
  461764:	e5973000 	ldr	r3, [r7]
  461768:	e1a00007 	mov	r0, r7
  46176c:	e1a0e00f 	mov	lr, pc
  461770:	e593f004 	ldr	pc, [r3, #4]
  461774:	e59d3018 	ldr	r3, [sp, #24]
  461778:	e5932004 	ldr	r2, [r3, #4]
  46177c:	e28aa001 	add	sl, sl, #1	; 0x1
  461780:	e15a0002 	cmp	sl, r2
  461784:	baffffed 	blt	461740 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x268>
  461788:	e59f01e8 	ldr	r0, [pc, #488]	; 461978 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x4a0>
  46178c:	e1a02008 	mov	r2, r8
  461790:	e7943006 	ldr	r3, [r4, r6]
  461794:	e28d7050 	add	r7, sp, #80	; 0x50
  461798:	e08f0000 	add	r0, pc, r0
  46179c:	e2801007 	add	r1, r0, #7	; 0x7
  4617a0:	e593a000 	ldr	sl, [r3]
  4617a4:	eb00c04c 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  4617a8:	e2451008 	sub	r1, r5, #8	; 0x8
  4617ac:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  4617b0:	e58d0038 	str	r0, [sp, #56]
  4617b4:	e1a0000a 	mov	r0, sl
  4617b8:	eb019f84 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4617bc:	e1a01007 	mov	r1, r7
  4617c0:	e1a0a000 	mov	sl, r0
  4617c4:	e59d0038 	ldr	r0, [sp, #56]
  4617c8:	e240000c 	sub	r0, r0, #12	; 0xc
  4617cc:	ebfe8e23 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4617d0:	e59d3018 	ldr	r3, [sp, #24]
  4617d4:	e5931008 	ldr	r1, [r3, #8]
  4617d8:	e3510000 	cmp	r1, #0	; 0x0
  4617dc:	da000014 	ble	461834 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x35c>
  4617e0:	e3a03000 	mov	r3, #0	; 0x0
  4617e4:	e59a2004 	ldr	r2, [sl, #4]
  4617e8:	e352000e 	cmp	r2, #14	; 0xe
  4617ec:	ca00000d 	bgt	461828 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x350>
  4617f0:	e2822001 	add	r2, r2, #1	; 0x1
  4617f4:	e1a0000a 	mov	r0, sl
  4617f8:	e58a2004 	str	r2, [sl, #4]
  4617fc:	e59a2000 	ldr	r2, [sl]
  461800:	e58d3004 	str	r3, [sp, #4]
  461804:	e1a0e00f 	mov	lr, pc
  461808:	e592f000 	ldr	pc, [r2]
  46180c:	e59a2000 	ldr	r2, [sl]
  461810:	e1a0000a 	mov	r0, sl
  461814:	e1a0e00f 	mov	lr, pc
  461818:	e592f004 	ldr	pc, [r2, #4]
  46181c:	e59d2018 	ldr	r2, [sp, #24]
  461820:	e59d3004 	ldr	r3, [sp, #4]
  461824:	e5921008 	ldr	r1, [r2, #8]
  461828:	e2833001 	add	r3, r3, #1	; 0x1
  46182c:	e1530001 	cmp	r3, r1
  461830:	baffffeb 	blt	4617e4 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x30c>
  461834:	e59f0140 	ldr	r0, [pc, #320]	; 46197c <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x4a4>
  461838:	e2482004 	sub	r2, r8, #4	; 0x4
  46183c:	e7943006 	ldr	r3, [r4, r6]
  461840:	e08f0000 	add	r0, pc, r0
  461844:	e2801008 	add	r1, r0, #8	; 0x8
  461848:	e5936000 	ldr	r6, [r3]
  46184c:	eb00c022 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  461850:	e245100c 	sub	r1, r5, #12	; 0xc
  461854:	e2866eb1 	add	r6, r6, #2832	; 0xb10
  461858:	e58d0034 	str	r0, [sp, #52]
  46185c:	e1a00006 	mov	r0, r6
  461860:	eb019f5a 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  461864:	e2471004 	sub	r1, r7, #4	; 0x4
  461868:	e1a05000 	mov	r5, r0
  46186c:	e59d0034 	ldr	r0, [sp, #52]
  461870:	e240000c 	sub	r0, r0, #12	; 0xc
  461874:	ebfe8df9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  461878:	e59d3018 	ldr	r3, [sp, #24]
  46187c:	e593200c 	ldr	r2, [r3, #12]
  461880:	e3520000 	cmp	r2, #0	; 0x0
  461884:	da000012 	ble	4618d4 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x3fc>
  461888:	e3a06000 	mov	r6, #0	; 0x0
  46188c:	e5953004 	ldr	r3, [r5, #4]
  461890:	e353000e 	cmp	r3, #14	; 0xe
  461894:	ca00000b 	bgt	4618c8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x3f0>
  461898:	e2833001 	add	r3, r3, #1	; 0x1
  46189c:	e1a00005 	mov	r0, r5
  4618a0:	e5853004 	str	r3, [r5, #4]
  4618a4:	e5953000 	ldr	r3, [r5]
  4618a8:	e1a0e00f 	mov	lr, pc
  4618ac:	e593f000 	ldr	pc, [r3]
  4618b0:	e5953000 	ldr	r3, [r5]
  4618b4:	e1a00005 	mov	r0, r5
  4618b8:	e1a0e00f 	mov	lr, pc
  4618bc:	e593f004 	ldr	pc, [r3, #4]
  4618c0:	e59d3018 	ldr	r3, [sp, #24]
  4618c4:	e593200c 	ldr	r2, [r3, #12]
  4618c8:	e2866001 	add	r6, r6, #1	; 0x1
  4618cc:	e1560002 	cmp	r6, r2
  4618d0:	baffffed 	blt	46188c <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x3b4>
  4618d4:	ebfffd70 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4618d8:	e59d1010 	ldr	r1, [sp, #16]
  4618dc:	eb0008f9 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  4618e0:	ebfffd6d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4618e4:	e59d1014 	ldr	r1, [sp, #20]
  4618e8:	eb0008f6 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  4618ec:	e59d0018 	ldr	r0, [sp, #24]
  4618f0:	e3500000 	cmp	r0, #0	; 0x0
  4618f4:	0a000001 	beq	461900 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x428>
  4618f8:	e3a01000 	mov	r1, #0	; 0x0
  4618fc:	ebfcaa9f 	bl	38c380 <_Z10CustomFreePvi>
  461900:	e59d0014 	ldr	r0, [sp, #20]
  461904:	e247100c 	sub	r1, r7, #12	; 0xc
  461908:	e240000c 	sub	r0, r0, #12	; 0xc
  46190c:	ebfe8dd3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  461910:	e59d0010 	ldr	r0, [sp, #16]
  461914:	e2471008 	sub	r1, r7, #8	; 0x8
  461918:	e240000c 	sub	r0, r0, #12	; 0xc
  46191c:	ebfe8dcf 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  461920:	e59f3058 	ldr	r3, [pc, #88]	; 461980 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x4a8>
  461924:	e1a00009 	mov	r0, r9
  461928:	e7943003 	ldr	r3, [r4, r3]
  46192c:	e2833008 	add	r3, r3, #8	; 0x8
  461930:	e58d3024 	str	r3, [sp, #36]
  461934:	eb035272 	bl	536304 <_ZN9ResStreamD1Ev>
  461938:	e794300b 	ldr	r3, [r4, fp]
  46193c:	e59d248c 	ldr	r2, [sp, #1164]
  461940:	e5933000 	ldr	r3, [r3]
  461944:	e1520003 	cmp	r2, r3
  461948:	1a000002 	bne	461958 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv+0x480>
  46194c:	e28dd094 	add	sp, sp, #148	; 0x94
  461950:	e28ddb01 	add	sp, sp, #1024	; 0x400
  461954:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  461958:	ebfc3c33 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  46195c:	00a23fbc 	.word	0x00a23fbc
  461960:	00004038 	.word	0x00004038
  461964:	008cc1d0 	.word	0x008cc1d0
  461968:	000041b8 	.word	0x000041b8
  46196c:	00003748 	.word	0x00003748
  461970:	008cc0a8 	.word	0x008cc0a8
  461974:	008cc004 	.word	0x008cc004
  461978:	008cbf6c 	.word	0x008cbf6c
  46197c:	008cbecc 	.word	0x008cbecc
  461980:	00003058 	.word	0x00003058
