/* _ZN14ScriptCommands12TutorialShow5setupEv
 * ScriptCommands::TutorialShow::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7912
 * Address: 0x006153c8  Size: 0x6d8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7912
 * Status: analysis listing
 */

006153c8 <_ZN14ScriptCommands12TutorialShow5setupEv>:
  6153c8:	e92d4010 	push	{r4, lr}
  6153cc:	e1a04000 	mov	r4, r0
  6153d0:	ebf92eb1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6153d4:	e5903000 	ldr	r3, [r0]
  6153d8:	e3130001 	tst	r3, #1	; 0x1
  6153dc:	08bd8010 	popeq	{r4, pc}
  6153e0:	e59f36b4 	ldr	r3, [pc, #1716]	; 615a9c <_ZN14ScriptCommands12TutorialShow5setupEv+0x6d4>
  6153e4:	e79f3003 	ldr	r3, [pc, r3]
  6153e8:	e5930000 	ldr	r0, [r3]
  6153ec:	ebf5f14f 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  6153f0:	e3500000 	cmp	r0, #0	; 0x0
  6153f4:	0a00003e 	beq	6154f4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x12c>
  6153f8:	e5943010 	ldr	r3, [r4, #16]
  6153fc:	e2433c31 	sub	r3, r3, #12544	; 0x3100
  615400:	e2433005 	sub	r3, r3, #5	; 0x5
  615404:	e3530038 	cmp	r3, #56	; 0x38
  615408:	908ff103 	addls	pc, pc, r3, lsl #2
  61540c:	ea00005c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615410:	ea00014a 	b	615940 <_ZN14ScriptCommands12TutorialShow5setupEv+0x578>
  615414:	ea00005a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615418:	ea000145 	b	615934 <_ZN14ScriptCommands12TutorialShow5setupEv+0x56c>
  61541c:	ea000058 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615420:	ea000140 	b	615928 <_ZN14ScriptCommands12TutorialShow5setupEv+0x560>
  615424:	ea000056 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615428:	ea00013b 	b	61591c <_ZN14ScriptCommands12TutorialShow5setupEv+0x554>
  61542c:	ea000054 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615430:	ea000136 	b	615910 <_ZN14ScriptCommands12TutorialShow5setupEv+0x548>
  615434:	ea000052 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615438:	ea000131 	b	615904 <_ZN14ScriptCommands12TutorialShow5setupEv+0x53c>
  61543c:	ea000050 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615440:	ea00012c 	b	6158f8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x530>
  615444:	ea00004e 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615448:	ea000127 	b	6158ec <_ZN14ScriptCommands12TutorialShow5setupEv+0x524>
  61544c:	ea00004c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615450:	ea000122 	b	6158e0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x518>
  615454:	ea00004a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615458:	ea00011d 	b	6158d4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x50c>
  61545c:	ea000048 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615460:	ea000118 	b	6158c8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x500>
  615464:	ea000046 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615468:	ea000113 	b	6158bc <_ZN14ScriptCommands12TutorialShow5setupEv+0x4f4>
  61546c:	ea000044 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615470:	ea00010e 	b	6158b0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4e8>
  615474:	ea000042 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615478:	ea00003f 	b	61557c <_ZN14ScriptCommands12TutorialShow5setupEv+0x1b4>
  61547c:	ea000040 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615480:	ea000107 	b	6158a4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4dc>
  615484:	ea00003e 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615488:	ea000102 	b	615898 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4d0>
  61548c:	ea00003c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615490:	ea0000fd 	b	61588c <_ZN14ScriptCommands12TutorialShow5setupEv+0x4c4>
  615494:	ea00003a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615498:	ea0000f8 	b	615880 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4b8>
  61549c:	ea000038 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154a0:	ea0000f3 	b	615874 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4ac>
  6154a4:	ea000036 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154a8:	ea0000ee 	b	615868 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4a0>
  6154ac:	ea000034 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154b0:	ea0000e9 	b	61585c <_ZN14ScriptCommands12TutorialShow5setupEv+0x494>
  6154b4:	ea000032 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154b8:	ea0000e4 	b	615850 <_ZN14ScriptCommands12TutorialShow5setupEv+0x488>
  6154bc:	ea000030 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154c0:	ea0000df 	b	615844 <_ZN14ScriptCommands12TutorialShow5setupEv+0x47c>
  6154c4:	ea00002e 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154c8:	ea0000da 	b	615838 <_ZN14ScriptCommands12TutorialShow5setupEv+0x470>
  6154cc:	ea00002c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154d0:	ea0000d5 	b	61582c <_ZN14ScriptCommands12TutorialShow5setupEv+0x464>
  6154d4:	ea00002a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154d8:	ea0000d0 	b	615820 <_ZN14ScriptCommands12TutorialShow5setupEv+0x458>
  6154dc:	ea000028 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154e0:	ea000027 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154e4:	ea000026 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154e8:	ea0000c9 	b	615814 <_ZN14ScriptCommands12TutorialShow5setupEv+0x44c>
  6154ec:	ea000024 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6154f0:	ea0000c4 	b	615808 <_ZN14ScriptCommands12TutorialShow5setupEv+0x440>
  6154f4:	e5943010 	ldr	r3, [r4, #16]
  6154f8:	e2433dc9 	sub	r3, r3, #12864	; 0x3240
  6154fc:	e2433031 	sub	r3, r3, #49	; 0x31
  615500:	e353001b 	cmp	r3, #27	; 0x1b
  615504:	908ff103 	addls	pc, pc, r3, lsl #2
  615508:	ea00001d 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61550c:	ea00015f 	b	615a90 <_ZN14ScriptCommands12TutorialShow5setupEv+0x6c8>
  615510:	ea00015b 	b	615a84 <_ZN14ScriptCommands12TutorialShow5setupEv+0x6bc>
  615514:	ea000157 	b	615a78 <_ZN14ScriptCommands12TutorialShow5setupEv+0x6b0>
  615518:	ea000153 	b	615a6c <_ZN14ScriptCommands12TutorialShow5setupEv+0x6a4>
  61551c:	ea00014f 	b	615a60 <_ZN14ScriptCommands12TutorialShow5setupEv+0x698>
  615520:	ea00014b 	b	615a54 <_ZN14ScriptCommands12TutorialShow5setupEv+0x68c>
  615524:	ea000147 	b	615a48 <_ZN14ScriptCommands12TutorialShow5setupEv+0x680>
  615528:	ea000143 	b	615a3c <_ZN14ScriptCommands12TutorialShow5setupEv+0x674>
  61552c:	ea00013f 	b	615a30 <_ZN14ScriptCommands12TutorialShow5setupEv+0x668>
  615530:	ea00013b 	b	615a24 <_ZN14ScriptCommands12TutorialShow5setupEv+0x65c>
  615534:	ea000137 	b	615a18 <_ZN14ScriptCommands12TutorialShow5setupEv+0x650>
  615538:	ea000133 	b	615a0c <_ZN14ScriptCommands12TutorialShow5setupEv+0x644>
  61553c:	ea00012f 	b	615a00 <_ZN14ScriptCommands12TutorialShow5setupEv+0x638>
  615540:	ea00012b 	b	6159f4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x62c>
  615544:	ea000127 	b	6159e8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x620>
  615548:	ea000123 	b	6159dc <_ZN14ScriptCommands12TutorialShow5setupEv+0x614>
  61554c:	ea00011f 	b	6159d0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x608>
  615550:	ea00011b 	b	6159c4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5fc>
  615554:	ea000117 	b	6159b8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5f0>
  615558:	ea000113 	b	6159ac <_ZN14ScriptCommands12TutorialShow5setupEv+0x5e4>
  61555c:	ea00010f 	b	6159a0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5d8>
  615560:	ea00010b 	b	615994 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5cc>
  615564:	ea000107 	b	615988 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5c0>
  615568:	ea000103 	b	61597c <_ZN14ScriptCommands12TutorialShow5setupEv+0x5b4>
  61556c:	ea0000ff 	b	615970 <_ZN14ScriptCommands12TutorialShow5setupEv+0x5a8>
  615570:	ea0000fb 	b	615964 <_ZN14ScriptCommands12TutorialShow5setupEv+0x59c>
  615574:	ea0000f7 	b	615958 <_ZN14ScriptCommands12TutorialShow5setupEv+0x590>
  615578:	ea0000f3 	b	61594c <_ZN14ScriptCommands12TutorialShow5setupEv+0x584>
  61557c:	e303327e 	movw	r3, #12926	; 0x327e
  615580:	e5843010 	str	r3, [r4, #16]
  615584:	ebf57f6c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  615588:	ebf57f9b 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  61558c:	e3500000 	cmp	r0, #0	; 0x0
  615590:	0a000040 	beq	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615594:	e5943010 	ldr	r3, [r4, #16]
  615598:	e2433c31 	sub	r3, r3, #12544	; 0x3100
  61559c:	e2433005 	sub	r3, r3, #5	; 0x5
  6155a0:	e3530038 	cmp	r3, #56	; 0x38
  6155a4:	908ff103 	addls	pc, pc, r3, lsl #2
  6155a8:	ea00003a 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155ac:	ea000092 	b	6157fc <_ZN14ScriptCommands12TutorialShow5setupEv+0x434>
  6155b0:	ea000038 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155b4:	ea00008d 	b	6157f0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x428>
  6155b8:	ea000036 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155bc:	ea000088 	b	6157e4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x41c>
  6155c0:	ea000034 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155c4:	ea000083 	b	6157d8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x410>
  6155c8:	ea000032 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155cc:	ea00007e 	b	6157cc <_ZN14ScriptCommands12TutorialShow5setupEv+0x404>
  6155d0:	ea000030 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155d4:	ea000079 	b	6157c0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3f8>
  6155d8:	ea00002e 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155dc:	ea000074 	b	6157b4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3ec>
  6155e0:	ea00002c 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155e4:	ea00006f 	b	6157a8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3e0>
  6155e8:	ea00002a 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155ec:	ea00006a 	b	61579c <_ZN14ScriptCommands12TutorialShow5setupEv+0x3d4>
  6155f0:	ea000028 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155f4:	ea000065 	b	615790 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3c8>
  6155f8:	ea000026 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6155fc:	ea000060 	b	615784 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3bc>
  615600:	ea000024 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615604:	ea00005b 	b	615778 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3b0>
  615608:	ea000022 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61560c:	ea000056 	b	61576c <_ZN14ScriptCommands12TutorialShow5setupEv+0x3a4>
  615610:	ea000020 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615614:	ea000051 	b	615760 <_ZN14ScriptCommands12TutorialShow5setupEv+0x398>
  615618:	ea00001e 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61561c:	ea00004c 	b	615754 <_ZN14ScriptCommands12TutorialShow5setupEv+0x38c>
  615620:	ea00001c 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615624:	ea000047 	b	615748 <_ZN14ScriptCommands12TutorialShow5setupEv+0x380>
  615628:	ea00001a 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61562c:	ea000042 	b	61573c <_ZN14ScriptCommands12TutorialShow5setupEv+0x374>
  615630:	ea000018 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615634:	ea00003d 	b	615730 <_ZN14ScriptCommands12TutorialShow5setupEv+0x368>
  615638:	ea000016 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61563c:	ea000038 	b	615724 <_ZN14ScriptCommands12TutorialShow5setupEv+0x35c>
  615640:	ea000014 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615644:	ea000033 	b	615718 <_ZN14ScriptCommands12TutorialShow5setupEv+0x350>
  615648:	ea000012 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61564c:	ea00002e 	b	61570c <_ZN14ScriptCommands12TutorialShow5setupEv+0x344>
  615650:	ea000010 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615654:	ea000029 	b	615700 <_ZN14ScriptCommands12TutorialShow5setupEv+0x338>
  615658:	ea00000e 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61565c:	ea000024 	b	6156f4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x32c>
  615660:	ea00000c 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615664:	ea000009 	b	615690 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2c8>
  615668:	ea00000a 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61566c:	ea00001d 	b	6156e8 <_ZN14ScriptCommands12TutorialShow5setupEv+0x320>
  615670:	ea000008 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615674:	ea000018 	b	6156dc <_ZN14ScriptCommands12TutorialShow5setupEv+0x314>
  615678:	ea000006 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61567c:	ea000005 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615680:	ea000004 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615684:	ea000011 	b	6156d0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x308>
  615688:	ea000002 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61568c:	ea00000c 	b	6156c4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2fc>
  615690:	e303326c 	movw	r3, #12908	; 0x326c
  615694:	e5843010 	str	r3, [r4, #16]
  615698:	ebf5ecdb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  61569c:	e5903004 	ldr	r3, [r0, #4]
  6156a0:	e3530000 	cmp	r3, #0	; 0x0
  6156a4:	08bd8010 	popeq	{r4, pc}
  6156a8:	ebf5ecd7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6156ac:	e5942010 	ldr	r2, [r4, #16]
  6156b0:	e5941014 	ldr	r1, [r4, #20]
  6156b4:	e3a03000 	mov	r3, #0	; 0x0
  6156b8:	e5900004 	ldr	r0, [r0, #4]
  6156bc:	e8bd4010 	pop	{r4, lr}
  6156c0:	eafea2f6 	b	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  6156c4:	e3033270 	movw	r3, #12912	; 0x3270
  6156c8:	e5843010 	str	r3, [r4, #16]
  6156cc:	eafffff1 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6156d0:	e303326f 	movw	r3, #12911	; 0x326f
  6156d4:	e5843010 	str	r3, [r4, #16]
  6156d8:	eaffffee 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6156dc:	e303326e 	movw	r3, #12910	; 0x326e
  6156e0:	e5843010 	str	r3, [r4, #16]
  6156e4:	eaffffeb 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6156e8:	e303326d 	movw	r3, #12909	; 0x326d
  6156ec:	e5843010 	str	r3, [r4, #16]
  6156f0:	eaffffe8 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6156f4:	e303326b 	movw	r3, #12907	; 0x326b
  6156f8:	e5843010 	str	r3, [r4, #16]
  6156fc:	eaffffe5 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615700:	e303326a 	movw	r3, #12906	; 0x326a
  615704:	e5843010 	str	r3, [r4, #16]
  615708:	eaffffe2 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61570c:	e3033269 	movw	r3, #12905	; 0x3269
  615710:	e5843010 	str	r3, [r4, #16]
  615714:	eaffffdf 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615718:	e3033268 	movw	r3, #12904	; 0x3268
  61571c:	e5843010 	str	r3, [r4, #16]
  615720:	eaffffdc 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615724:	e3033267 	movw	r3, #12903	; 0x3267
  615728:	e5843010 	str	r3, [r4, #16]
  61572c:	eaffffd9 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615730:	e3033266 	movw	r3, #12902	; 0x3266
  615734:	e5843010 	str	r3, [r4, #16]
  615738:	eaffffd6 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61573c:	e3033265 	movw	r3, #12901	; 0x3265
  615740:	e5843010 	str	r3, [r4, #16]
  615744:	eaffffd3 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615748:	e3033264 	movw	r3, #12900	; 0x3264
  61574c:	e5843010 	str	r3, [r4, #16]
  615750:	eaffffd0 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615754:	e3033263 	movw	r3, #12899	; 0x3263
  615758:	e5843010 	str	r3, [r4, #16]
  61575c:	eaffffcd 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615760:	e3033262 	movw	r3, #12898	; 0x3262
  615764:	e5843010 	str	r3, [r4, #16]
  615768:	eaffffca 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61576c:	e3033261 	movw	r3, #12897	; 0x3261
  615770:	e5843010 	str	r3, [r4, #16]
  615774:	eaffffc7 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615778:	e3033260 	movw	r3, #12896	; 0x3260
  61577c:	e5843010 	str	r3, [r4, #16]
  615780:	eaffffc4 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615784:	e303325f 	movw	r3, #12895	; 0x325f
  615788:	e5843010 	str	r3, [r4, #16]
  61578c:	eaffffc1 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615790:	e303325e 	movw	r3, #12894	; 0x325e
  615794:	e5843010 	str	r3, [r4, #16]
  615798:	eaffffbe 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  61579c:	e303325d 	movw	r3, #12893	; 0x325d
  6157a0:	e5843010 	str	r3, [r4, #16]
  6157a4:	eaffffbb 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157a8:	e303325c 	movw	r3, #12892	; 0x325c
  6157ac:	e5843010 	str	r3, [r4, #16]
  6157b0:	eaffffb8 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157b4:	e303325b 	movw	r3, #12891	; 0x325b
  6157b8:	e5843010 	str	r3, [r4, #16]
  6157bc:	eaffffb5 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157c0:	e303325a 	movw	r3, #12890	; 0x325a
  6157c4:	e5843010 	str	r3, [r4, #16]
  6157c8:	eaffffb2 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157cc:	e3033259 	movw	r3, #12889	; 0x3259
  6157d0:	e5843010 	str	r3, [r4, #16]
  6157d4:	eaffffaf 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157d8:	e3033258 	movw	r3, #12888	; 0x3258
  6157dc:	e5843010 	str	r3, [r4, #16]
  6157e0:	eaffffac 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157e4:	e3033257 	movw	r3, #12887	; 0x3257
  6157e8:	e5843010 	str	r3, [r4, #16]
  6157ec:	eaffffa9 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157f0:	e3033256 	movw	r3, #12886	; 0x3256
  6157f4:	e5843010 	str	r3, [r4, #16]
  6157f8:	eaffffa6 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  6157fc:	e3033255 	movw	r3, #12885	; 0x3255
  615800:	e5843010 	str	r3, [r4, #16]
  615804:	eaffffa3 	b	615698 <_ZN14ScriptCommands12TutorialShow5setupEv+0x2d0>
  615808:	e303328c 	movw	r3, #12940	; 0x328c
  61580c:	e5843010 	str	r3, [r4, #16]
  615810:	eaffff5b 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615814:	e303328b 	movw	r3, #12939	; 0x328b
  615818:	e5843010 	str	r3, [r4, #16]
  61581c:	eaffff58 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615820:	e303328a 	movw	r3, #12938	; 0x328a
  615824:	e5843010 	str	r3, [r4, #16]
  615828:	eaffff55 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61582c:	e3033289 	movw	r3, #12937	; 0x3289
  615830:	e5843010 	str	r3, [r4, #16]
  615834:	eaffff52 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615838:	e3033288 	movw	r3, #12936	; 0x3288
  61583c:	e5843010 	str	r3, [r4, #16]
  615840:	eaffff4f 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615844:	e3033287 	movw	r3, #12935	; 0x3287
  615848:	e5843010 	str	r3, [r4, #16]
  61584c:	eaffff4c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615850:	e3033286 	movw	r3, #12934	; 0x3286
  615854:	e5843010 	str	r3, [r4, #16]
  615858:	eaffff49 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61585c:	e3033285 	movw	r3, #12933	; 0x3285
  615860:	e5843010 	str	r3, [r4, #16]
  615864:	eaffff46 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615868:	e3033284 	movw	r3, #12932	; 0x3284
  61586c:	e5843010 	str	r3, [r4, #16]
  615870:	eaffff43 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615874:	e3033283 	movw	r3, #12931	; 0x3283
  615878:	e5843010 	str	r3, [r4, #16]
  61587c:	eaffff40 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615880:	e3033282 	movw	r3, #12930	; 0x3282
  615884:	e5843010 	str	r3, [r4, #16]
  615888:	eaffff3d 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61588c:	e3033281 	movw	r3, #12929	; 0x3281
  615890:	e5843010 	str	r3, [r4, #16]
  615894:	eaffff3a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615898:	e3a03dca 	mov	r3, #12928	; 0x3280
  61589c:	e5843010 	str	r3, [r4, #16]
  6158a0:	eaffff37 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158a4:	e303327f 	movw	r3, #12927	; 0x327f
  6158a8:	e5843010 	str	r3, [r4, #16]
  6158ac:	eaffff34 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158b0:	e303327d 	movw	r3, #12925	; 0x327d
  6158b4:	e5843010 	str	r3, [r4, #16]
  6158b8:	eaffff31 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158bc:	e303327c 	movw	r3, #12924	; 0x327c
  6158c0:	e5843010 	str	r3, [r4, #16]
  6158c4:	eaffff2e 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158c8:	e303327b 	movw	r3, #12923	; 0x327b
  6158cc:	e5843010 	str	r3, [r4, #16]
  6158d0:	eaffff2b 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158d4:	e303327a 	movw	r3, #12922	; 0x327a
  6158d8:	e5843010 	str	r3, [r4, #16]
  6158dc:	eaffff28 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158e0:	e3033279 	movw	r3, #12921	; 0x3279
  6158e4:	e5843010 	str	r3, [r4, #16]
  6158e8:	eaffff25 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158ec:	e3033278 	movw	r3, #12920	; 0x3278
  6158f0:	e5843010 	str	r3, [r4, #16]
  6158f4:	eaffff22 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6158f8:	e3033277 	movw	r3, #12919	; 0x3277
  6158fc:	e5843010 	str	r3, [r4, #16]
  615900:	eaffff1f 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615904:	e3033276 	movw	r3, #12918	; 0x3276
  615908:	e5843010 	str	r3, [r4, #16]
  61590c:	eaffff1c 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615910:	e3033275 	movw	r3, #12917	; 0x3275
  615914:	e5843010 	str	r3, [r4, #16]
  615918:	eaffff19 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61591c:	e3033274 	movw	r3, #12916	; 0x3274
  615920:	e5843010 	str	r3, [r4, #16]
  615924:	eaffff16 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615928:	e3033273 	movw	r3, #12915	; 0x3273
  61592c:	e5843010 	str	r3, [r4, #16]
  615930:	eaffff13 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615934:	e3033272 	movw	r3, #12914	; 0x3272
  615938:	e5843010 	str	r3, [r4, #16]
  61593c:	eaffff10 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615940:	e3033271 	movw	r3, #12913	; 0x3271
  615944:	e5843010 	str	r3, [r4, #16]
  615948:	eaffff0d 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61594c:	e303313d 	movw	r3, #12605	; 0x313d
  615950:	e5843010 	str	r3, [r4, #16]
  615954:	eaffff0a 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615958:	e303313b 	movw	r3, #12603	; 0x313b
  61595c:	e5843010 	str	r3, [r4, #16]
  615960:	eaffff07 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615964:	e3033137 	movw	r3, #12599	; 0x3137
  615968:	e5843010 	str	r3, [r4, #16]
  61596c:	eaffff04 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615970:	e3033135 	movw	r3, #12597	; 0x3135
  615974:	e5843010 	str	r3, [r4, #16]
  615978:	eaffff01 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  61597c:	e3033133 	movw	r3, #12595	; 0x3133
  615980:	e5843010 	str	r3, [r4, #16]
  615984:	eafffefe 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615988:	e3033131 	movw	r3, #12593	; 0x3131
  61598c:	e5843010 	str	r3, [r4, #16]
  615990:	eafffefb 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615994:	e303312f 	movw	r3, #12591	; 0x312f
  615998:	e5843010 	str	r3, [r4, #16]
  61599c:	eafffef8 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159a0:	e303312d 	movw	r3, #12589	; 0x312d
  6159a4:	e5843010 	str	r3, [r4, #16]
  6159a8:	eafffef5 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159ac:	e303312b 	movw	r3, #12587	; 0x312b
  6159b0:	e5843010 	str	r3, [r4, #16]
  6159b4:	eafffef2 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159b8:	e3033129 	movw	r3, #12585	; 0x3129
  6159bc:	e5843010 	str	r3, [r4, #16]
  6159c0:	eafffeef 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159c4:	e3033127 	movw	r3, #12583	; 0x3127
  6159c8:	e5843010 	str	r3, [r4, #16]
  6159cc:	eafffeec 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159d0:	e3033125 	movw	r3, #12581	; 0x3125
  6159d4:	e5843010 	str	r3, [r4, #16]
  6159d8:	eafffee9 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159dc:	e3033123 	movw	r3, #12579	; 0x3123
  6159e0:	e5843010 	str	r3, [r4, #16]
  6159e4:	eafffee6 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159e8:	e3033121 	movw	r3, #12577	; 0x3121
  6159ec:	e5843010 	str	r3, [r4, #16]
  6159f0:	eafffee3 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  6159f4:	e303311f 	movw	r3, #12575	; 0x311f
  6159f8:	e5843010 	str	r3, [r4, #16]
  6159fc:	eafffee0 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a00:	e303311d 	movw	r3, #12573	; 0x311d
  615a04:	e5843010 	str	r3, [r4, #16]
  615a08:	eafffedd 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a0c:	e303311b 	movw	r3, #12571	; 0x311b
  615a10:	e5843010 	str	r3, [r4, #16]
  615a14:	eafffeda 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a18:	e3033119 	movw	r3, #12569	; 0x3119
  615a1c:	e5843010 	str	r3, [r4, #16]
  615a20:	eafffed7 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a24:	e3033117 	movw	r3, #12567	; 0x3117
  615a28:	e5843010 	str	r3, [r4, #16]
  615a2c:	eafffed4 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a30:	e3033115 	movw	r3, #12565	; 0x3115
  615a34:	e5843010 	str	r3, [r4, #16]
  615a38:	eafffed1 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a3c:	e3033113 	movw	r3, #12563	; 0x3113
  615a40:	e5843010 	str	r3, [r4, #16]
  615a44:	eafffece 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a48:	e3033111 	movw	r3, #12561	; 0x3111
  615a4c:	e5843010 	str	r3, [r4, #16]
  615a50:	eafffecb 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a54:	e303310f 	movw	r3, #12559	; 0x310f
  615a58:	e5843010 	str	r3, [r4, #16]
  615a5c:	eafffec8 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a60:	e303310d 	movw	r3, #12557	; 0x310d
  615a64:	e5843010 	str	r3, [r4, #16]
  615a68:	eafffec5 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a6c:	e303310b 	movw	r3, #12555	; 0x310b
  615a70:	e5843010 	str	r3, [r4, #16]
  615a74:	eafffec2 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a78:	e3033109 	movw	r3, #12553	; 0x3109
  615a7c:	e5843010 	str	r3, [r4, #16]
  615a80:	eafffebf 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a84:	e3033107 	movw	r3, #12551	; 0x3107
  615a88:	e5843010 	str	r3, [r4, #16]
  615a8c:	eafffebc 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a90:	e3033105 	movw	r3, #12549	; 0x3105
  615a94:	e5843010 	str	r3, [r4, #16]
  615a98:	eafffeb9 	b	615584 <_ZN14ScriptCommands12TutorialShow5setupEv+0x1bc>
  615a9c:	008748a0 	.word	0x008748a0
