/* _ZN7Mission6updateEi
 * Mission::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28329
 * Address: 0x005cc598  Size: 0x768
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 28329
 * Status: analysis listing
 */

005cc598 <_ZN7Mission6updateEi>:
  5cc598:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5cc59c:	e5903018 	ldr	r3, [r0, #24]
  5cc5a0:	e1a04000 	mov	r4, r0
  5cc5a4:	e24dd014 	sub	sp, sp, #20	; 0x14
  5cc5a8:	e3530000 	cmp	r3, #0	; 0x0
  5cc5ac:	e1a07001 	mov	r7, r1
  5cc5b0:	c0613003 	rsbgt	r3, r1, r3
  5cc5b4:	c5803018 	strgt	r3, [r0, #24]
  5cc5b8:	ebf7ce9e 	bl	3c0038 <_ZN14GSFailSkipMenu6updateEv>
  5cc5bc:	e594303c 	ldr	r3, [r4, #60]
  5cc5c0:	e59f6708 	ldr	r6, [pc, #1800]	; 5cccd0 <_ZN7Mission6updateEi+0x738>
  5cc5c4:	e2433001 	sub	r3, r3, #1	; 0x1
  5cc5c8:	e08f6006 	add	r6, pc, r6
  5cc5cc:	e3530005 	cmp	r3, #5	; 0x5
  5cc5d0:	908ff103 	addls	pc, pc, r3, lsl #2
  5cc5d4:	ea000037 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc5d8:	ea000098 	b	5cc840 <_ZN7Mission6updateEi+0x2a8>
  5cc5dc:	ea000040 	b	5cc6e4 <_ZN7Mission6updateEi+0x14c>
  5cc5e0:	ea000063 	b	5cc774 <_ZN7Mission6updateEi+0x1dc>
  5cc5e4:	ea00007e 	b	5cc7e4 <_ZN7Mission6updateEi+0x24c>
  5cc5e8:	ea0000a1 	b	5cc874 <_ZN7Mission6updateEi+0x2dc>
  5cc5ec:	eaffffff 	b	5cc5f0 <_ZN7Mission6updateEi+0x58>
  5cc5f0:	e5d430c5 	ldrb	r3, [r4, #197]
  5cc5f4:	e3530000 	cmp	r3, #0	; 0x0
  5cc5f8:	0a0000ee 	beq	5cc9b8 <_ZN7Mission6updateEi+0x420>
  5cc5fc:	e5d430c6 	ldrb	r3, [r4, #198]
  5cc600:	e3530000 	cmp	r3, #0	; 0x0
  5cc604:	03a03001 	moveq	r3, #1	; 0x1
  5cc608:	05c430c6 	strbeq	r3, [r4, #198]
  5cc60c:	ebf76e20 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  5cc610:	e3500000 	cmp	r0, #0	; 0x0
  5cc614:	0a000024 	beq	5cc6ac <_ZN7Mission6updateEi+0x114>
  5cc618:	e28d5008 	add	r5, sp, #8	; 0x8
  5cc61c:	e3a08000 	mov	r8, #0	; 0x0
  5cc620:	e1a00005 	mov	r0, r5
  5cc624:	e59f76a8 	ldr	r7, [pc, #1704]	; 5cccd4 <_ZN7Mission6updateEi+0x73c>
  5cc628:	ebfa2bb4 	bl	457500 <_ZN8SaveGameC1Ev>
  5cc62c:	ebfa3f66 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5cc630:	e08f7007 	add	r7, pc, r7
  5cc634:	e1a01000 	mov	r1, r0
  5cc638:	e1a00005 	mov	r0, r5
  5cc63c:	ebfa2c09 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5cc640:	ebfa3f65 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  5cc644:	e1a01000 	mov	r1, r0
  5cc648:	e1a00005 	mov	r0, r5
  5cc64c:	ebfa31e9 	bl	458df8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc>
  5cc650:	e5c480c5 	strb	r8, [r4, #197]
  5cc654:	e5c480c6 	strb	r8, [r4, #198]
  5cc658:	ebf711b4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5cc65c:	e59f1674 	ldr	r1, [pc, #1652]	; 5cccd8 <_ZN7Mission6updateEi+0x740>
  5cc660:	e3a02000 	mov	r2, #0	; 0x0
  5cc664:	e08f1001 	add	r1, pc, r1
  5cc668:	e1a0a000 	mov	sl, r0
  5cc66c:	ebfdd3a4 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5cc670:	e1a01007 	mov	r1, r7
  5cc674:	e1a0000a 	mov	r0, sl
  5cc678:	e3a02000 	mov	r2, #0	; 0x0
  5cc67c:	ebfdd3a0 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5cc680:	e1a01007 	mov	r1, r7
  5cc684:	e1a0000a 	mov	r0, sl
  5cc688:	e1a02008 	mov	r2, r8
  5cc68c:	ebfddba9 	bl	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
  5cc690:	e59f3644 	ldr	r3, [pc, #1604]	; 5cccdc <_ZN7Mission6updateEi+0x744>
  5cc694:	e7963003 	ldr	r3, [r6, r3]
  5cc698:	e5d37000 	ldrb	r7, [r3]
  5cc69c:	e1570008 	cmp	r7, r8
  5cc6a0:	0a00012e 	beq	5ccb60 <_ZN7Mission6updateEi+0x5c8>
  5cc6a4:	e1a00005 	mov	r0, r5
  5cc6a8:	ebfa2baf 	bl	45756c <_ZN8SaveGameD1Ev>
  5cc6ac:	e5d430c5 	ldrb	r3, [r4, #197]
  5cc6b0:	e3530000 	cmp	r3, #0	; 0x0
  5cc6b4:	0a0000bf 	beq	5cc9b8 <_ZN7Mission6updateEi+0x420>
  5cc6b8:	e5943024 	ldr	r3, [r4, #36]
  5cc6bc:	e3530000 	cmp	r3, #0	; 0x0
  5cc6c0:	ba000005 	blt	5cc6dc <_ZN7Mission6updateEi+0x144>
  5cc6c4:	e594301c 	ldr	r3, [r4, #28]
  5cc6c8:	e3530000 	cmp	r3, #0	; 0x0
  5cc6cc:	da000093 	ble	5cc920 <_ZN7Mission6updateEi+0x388>
  5cc6d0:	e5943018 	ldr	r3, [r4, #24]
  5cc6d4:	e3530000 	cmp	r3, #0	; 0x0
  5cc6d8:	da000090 	ble	5cc920 <_ZN7Mission6updateEi+0x388>
  5cc6dc:	e28dd014 	add	sp, sp, #20	; 0x14
  5cc6e0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5cc6e4:	e59f35f4 	ldr	r3, [pc, #1524]	; 5ccce0 <_ZN7Mission6updateEi+0x748>
  5cc6e8:	e7967003 	ldr	r7, [r6, r3]
  5cc6ec:	e5973000 	ldr	r3, [r7]
  5cc6f0:	e3130001 	tst	r3, #1	; 0x1
  5cc6f4:	0a00009e 	beq	5cc974 <_ZN7Mission6updateEi+0x3dc>
  5cc6f8:	e59f55e4 	ldr	r5, [pc, #1508]	; 5ccce4 <_ZN7Mission6updateEi+0x74c>
  5cc6fc:	e7960005 	ldr	r0, [r6, r5]
  5cc700:	ebfe29ff 	bl	556f04 <_ZN13ScriptManager16checkScreenPressEv>
  5cc704:	e3500000 	cmp	r0, #0	; 0x0
  5cc708:	0a0000f2 	beq	5ccad8 <_ZN7Mission6updateEi+0x540>
  5cc70c:	e3a02003 	mov	r2, #3	; 0x3
  5cc710:	e584203c 	str	r2, [r4, #60]
  5cc714:	e59f25cc 	ldr	r2, [pc, #1484]	; 5ccce8 <_ZN7Mission6updateEi+0x750>
  5cc718:	e3a03064 	mov	r3, #100	; 0x64
  5cc71c:	e3a01000 	mov	r1, #0	; 0x0
  5cc720:	e584301c 	str	r3, [r4, #28]
  5cc724:	e5841020 	str	r1, [r4, #32]
  5cc728:	e7962002 	ldr	r2, [r6, r2]
  5cc72c:	e5843018 	str	r3, [r4, #24]
  5cc730:	e5d23000 	ldrb	r3, [r2]
  5cc734:	e1530001 	cmp	r3, r1
  5cc738:	1a0000e1 	bne	5ccac4 <_ZN7Mission6updateEi+0x52c>
  5cc73c:	e3a03000 	mov	r3, #0	; 0x0
  5cc740:	e584301c 	str	r3, [r4, #28]
  5cc744:	e5843018 	str	r3, [r4, #24]
  5cc748:	e3a03004 	mov	r3, #4	; 0x4
  5cc74c:	e584303c 	str	r3, [r4, #60]
  5cc750:	ebf71132 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc754:	e1a05000 	mov	r5, r0
  5cc758:	ebf71130 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc75c:	e5901014 	ldr	r1, [r0, #20]
  5cc760:	e1a00005 	mov	r0, r5
  5cc764:	ebfe2f4b 	bl	558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  5cc768:	e5c40040 	strb	r0, [r4, #64]
  5cc76c:	ebf6f8e1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cc770:	eaffffd0 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc774:	e5943018 	ldr	r3, [r4, #24]
  5cc778:	e3530000 	cmp	r3, #0	; 0x0
  5cc77c:	da000003 	ble	5cc790 <_ZN7Mission6updateEi+0x1f8>
  5cc780:	ebf71126 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc784:	ebfe285b 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5cc788:	e3500000 	cmp	r0, #0	; 0x0
  5cc78c:	0affffc9 	beq	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc790:	e3a03000 	mov	r3, #0	; 0x0
  5cc794:	e584301c 	str	r3, [r4, #28]
  5cc798:	e5843018 	str	r3, [r4, #24]
  5cc79c:	ebf7111f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc7a0:	ebfe2854 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5cc7a4:	e3500000 	cmp	r0, #0	; 0x0
  5cc7a8:	0a0000dc 	beq	5ccb20 <_ZN7Mission6updateEi+0x588>
  5cc7ac:	e3a03004 	mov	r3, #4	; 0x4
  5cc7b0:	e584303c 	str	r3, [r4, #60]
  5cc7b4:	ebf71119 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc7b8:	e1a05000 	mov	r5, r0
  5cc7bc:	ebf71117 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc7c0:	e5901014 	ldr	r1, [r0, #20]
  5cc7c4:	e1a00005 	mov	r0, r5
  5cc7c8:	ebfe2f32 	bl	558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  5cc7cc:	e5c40040 	strb	r0, [r4, #64]
  5cc7d0:	ebf6f8c8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5cc7d4:	ebf71155 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5cc7d8:	e59410b4 	ldr	r1, [r4, #180]
  5cc7dc:	ebfdd775 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  5cc7e0:	eaffffb4 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc7e4:	e59f7500 	ldr	r7, [pc, #1280]	; 5cccec <_ZN7Mission6updateEi+0x754>
  5cc7e8:	e7968007 	ldr	r8, [r6, r7]
  5cc7ec:	e5983000 	ldr	r3, [r8]
  5cc7f0:	e3130001 	tst	r3, #1	; 0x1
  5cc7f4:	0a00004d 	beq	5cc930 <_ZN7Mission6updateEi+0x398>
  5cc7f8:	e59f54f0 	ldr	r5, [pc, #1264]	; 5cccf0 <_ZN7Mission6updateEi+0x758>
  5cc7fc:	e7960005 	ldr	r0, [r6, r5]
  5cc800:	ebf95fda 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  5cc804:	e5d430b0 	ldrb	r3, [r4, #176]
  5cc808:	e3530000 	cmp	r3, #0	; 0x0
  5cc80c:	1a0000bc 	bne	5ccb04 <_ZN7Mission6updateEi+0x56c>
  5cc810:	e7967007 	ldr	r7, [r6, r7]
  5cc814:	e5973000 	ldr	r3, [r7]
  5cc818:	e3130001 	tst	r3, #1	; 0x1
  5cc81c:	0a000082 	beq	5cca2c <_ZN7Mission6updateEi+0x494>
  5cc820:	e7960005 	ldr	r0, [r6, r5]
  5cc824:	ebf95990 	bl	422e6c <_ZN11CHudManager6unlockEv>
  5cc828:	e3a03005 	mov	r3, #5	; 0x5
  5cc82c:	e584303c 	str	r3, [r4, #60]
  5cc830:	ebfa5199 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cc834:	e3a01001 	mov	r1, #1	; 0x1
  5cc838:	ebfa5708 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  5cc83c:	eaffff9d 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc840:	e5943018 	ldr	r3, [r4, #24]
  5cc844:	e3530000 	cmp	r3, #0	; 0x0
  5cc848:	da000003 	ble	5cc85c <_ZN7Mission6updateEi+0x2c4>
  5cc84c:	ebf710f3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc850:	ebfe2828 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5cc854:	e3500000 	cmp	r0, #0	; 0x0
  5cc858:	0affff96 	beq	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc85c:	e3a03064 	mov	r3, #100	; 0x64
  5cc860:	e584301c 	str	r3, [r4, #28]
  5cc864:	e5843018 	str	r3, [r4, #24]
  5cc868:	e3a03002 	mov	r3, #2	; 0x2
  5cc86c:	e584303c 	str	r3, [r4, #60]
  5cc870:	eaffff90 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc874:	e1a00004 	mov	r0, r4
  5cc878:	eb000186 	bl	5cce98 <_ZNK7Mission8getStateEv>
  5cc87c:	e3500007 	cmp	r0, #7	; 0x7
  5cc880:	0a000024 	beq	5cc918 <_ZN7Mission6updateEi+0x380>
  5cc884:	e59430a4 	ldr	r3, [r4, #164]
  5cc888:	e3530000 	cmp	r3, #0	; 0x0
  5cc88c:	c2846080 	addgt	r6, r4, #128	; 0x80
  5cc890:	c3a05000 	movgt	r5, #0	; 0x0
  5cc894:	ca000004 	bgt	5cc8ac <_ZN7Mission6updateEi+0x314>
  5cc898:	eaffff86 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc89c:	e59430a4 	ldr	r3, [r4, #164]
  5cc8a0:	e2855001 	add	r5, r5, #1	; 0x1
  5cc8a4:	e1530005 	cmp	r3, r5
  5cc8a8:	daffff82 	ble	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc8ac:	e5b63004 	ldr	r3, [r6, #4]!
  5cc8b0:	e1a01007 	mov	r1, r7
  5cc8b4:	e1a00003 	mov	r0, r3
  5cc8b8:	e5933000 	ldr	r3, [r3]
  5cc8bc:	e1a0e00f 	mov	lr, pc
  5cc8c0:	e593f008 	ldr	pc, [r3, #8]
  5cc8c4:	e2508000 	subs	r8, r0, #0	; 0x0
  5cc8c8:	1afffff3 	bne	5cc89c <_ZN7Mission6updateEi+0x304>
  5cc8cc:	e5943070 	ldr	r3, [r4, #112]
  5cc8d0:	e5942014 	ldr	r2, [r4, #20]
  5cc8d4:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  5cc8d8:	e5963018 	ldr	r3, [r6, #24]
  5cc8dc:	e353000a 	cmp	r3, #10	; 0xa
  5cc8e0:	0a000061 	beq	5cca6c <_ZN7Mission6updateEi+0x4d4>
  5cc8e4:	e0845105 	add	r5, r4, r5, lsl #2
  5cc8e8:	ebfa516b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cc8ec:	e3a01001 	mov	r1, #1	; 0x1
  5cc8f0:	ebfa56da 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  5cc8f4:	e5953084 	ldr	r3, [r5, #132]
  5cc8f8:	e1a00003 	mov	r0, r3
  5cc8fc:	e5933000 	ldr	r3, [r3]
  5cc900:	e1a0e00f 	mov	lr, pc
  5cc904:	e593f010 	ldr	pc, [r3, #16]
  5cc908:	e58400a8 	str	r0, [r4, #168]
  5cc90c:	ebfa5162 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cc910:	e59410a8 	ldr	r1, [r4, #168]
  5cc914:	ebfa56cf 	bl	462458 <_ZN12StoryManager18setFailureStringIDEi>
  5cc918:	e1a00004 	mov	r0, r4
  5cc91c:	ebfffe3a 	bl	5cc20c <_ZN7Mission4failEv>
  5cc920:	e1a00004 	mov	r0, r4
  5cc924:	e3e01000 	mvn	r1, #0	; 0x0
  5cc928:	ebfffa11 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5cc92c:	eaffff6a 	b	5cc6dc <_ZN7Mission6updateEi+0x144>
  5cc930:	e1a00008 	mov	r0, r8
  5cc934:	ebf6915f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cc938:	e3500000 	cmp	r0, #0	; 0x0
  5cc93c:	0affffad 	beq	5cc7f8 <_ZN7Mission6updateEi+0x260>
  5cc940:	e59f53a8 	ldr	r5, [pc, #936]	; 5cccf0 <_ZN7Mission6updateEi+0x758>
  5cc944:	e796a005 	ldr	sl, [r6, r5]
  5cc948:	e1a0000a 	mov	r0, sl
  5cc94c:	ebf94e69 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cc950:	e1a00008 	mov	r0, r8
  5cc954:	ebf69205 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cc958:	e59f3394 	ldr	r3, [pc, #916]	; 5cccf4 <_ZN7Mission6updateEi+0x75c>
  5cc95c:	e1a0000a 	mov	r0, sl
  5cc960:	e7961003 	ldr	r1, [r6, r3]
  5cc964:	e59f338c 	ldr	r3, [pc, #908]	; 5cccf8 <_ZN7Mission6updateEi+0x760>
  5cc968:	e7962003 	ldr	r2, [r6, r3]
  5cc96c:	ebf6902b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cc970:	eaffffa1 	b	5cc7fc <_ZN7Mission6updateEi+0x264>
  5cc974:	e1a00007 	mov	r0, r7
  5cc978:	ebf6914e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cc97c:	e3500000 	cmp	r0, #0	; 0x0
  5cc980:	0affff5c 	beq	5cc6f8 <_ZN7Mission6updateEi+0x160>
  5cc984:	e59f5358 	ldr	r5, [pc, #856]	; 5ccce4 <_ZN7Mission6updateEi+0x74c>
  5cc988:	e7968005 	ldr	r8, [r6, r5]
  5cc98c:	e1a00008 	mov	r0, r8
  5cc990:	ebfe1212 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5cc994:	e1a00007 	mov	r0, r7
  5cc998:	ebf691f4 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cc99c:	e59f3358 	ldr	r3, [pc, #856]	; 5cccfc <_ZN7Mission6updateEi+0x764>
  5cc9a0:	e1a00008 	mov	r0, r8
  5cc9a4:	e7961003 	ldr	r1, [r6, r3]
  5cc9a8:	e59f3348 	ldr	r3, [pc, #840]	; 5cccf8 <_ZN7Mission6updateEi+0x760>
  5cc9ac:	e7962003 	ldr	r2, [r6, r3]
  5cc9b0:	ebf6901a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cc9b4:	eaffff50 	b	5cc6fc <_ZN7Mission6updateEi+0x164>
  5cc9b8:	e594301c 	ldr	r3, [r4, #28]
  5cc9bc:	e3530000 	cmp	r3, #0	; 0x0
  5cc9c0:	da000006 	ble	5cc9e0 <_ZN7Mission6updateEi+0x448>
  5cc9c4:	e5943018 	ldr	r3, [r4, #24]
  5cc9c8:	e3530000 	cmp	r3, #0	; 0x0
  5cc9cc:	da000003 	ble	5cc9e0 <_ZN7Mission6updateEi+0x448>
  5cc9d0:	ebf71092 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cc9d4:	ebfe27c7 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5cc9d8:	e3500000 	cmp	r0, #0	; 0x0
  5cc9dc:	0affff35 	beq	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cc9e0:	e3a03000 	mov	r3, #0	; 0x0
  5cc9e4:	e584303c 	str	r3, [r4, #60]
  5cc9e8:	ebf710d0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5cc9ec:	e3e05000 	mvn	r5, #0	; 0x0
  5cc9f0:	ebfdd6df 	bl	542574 <_ZN12SoundManager33resetVolumeSlidersToOptionDefaultEv>
  5cc9f4:	e1a01005 	mov	r1, r5
  5cc9f8:	e5845014 	str	r5, [r4, #20]
  5cc9fc:	e1a00004 	mov	r0, r4
  5cca00:	ebfff9db 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5cca04:	ebf71000 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5cca08:	e5903004 	ldr	r3, [r0, #4]
  5cca0c:	e3530000 	cmp	r3, #0	; 0x0
  5cca10:	0affff28 	beq	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cca14:	ebf70ffc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5cca18:	e1a01005 	mov	r1, r5
  5cca1c:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5cca20:	e5900004 	ldr	r0, [r0, #4]
  5cca24:	ebffbf98 	bl	5bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>
  5cca28:	eaffff22 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5cca2c:	e1a00007 	mov	r0, r7
  5cca30:	ebf69120 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cca34:	e3500000 	cmp	r0, #0	; 0x0
  5cca38:	0affff78 	beq	5cc820 <_ZN7Mission6updateEi+0x288>
  5cca3c:	e7968005 	ldr	r8, [r6, r5]
  5cca40:	e1a00008 	mov	r0, r8
  5cca44:	ebf94e2b 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cca48:	e1a00007 	mov	r0, r7
  5cca4c:	ebf691c7 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cca50:	e59f329c 	ldr	r3, [pc, #668]	; 5cccf4 <_ZN7Mission6updateEi+0x75c>
  5cca54:	e1a00008 	mov	r0, r8
  5cca58:	e7961003 	ldr	r1, [r6, r3]
  5cca5c:	e59f3294 	ldr	r3, [pc, #660]	; 5cccf8 <_ZN7Mission6updateEi+0x760>
  5cca60:	e7962003 	ldr	r2, [r6, r3]
  5cca64:	ebf68fed 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cca68:	eaffff6c 	b	5cc820 <_ZN7Mission6updateEi+0x288>
  5cca6c:	e5963004 	ldr	r3, [r6, #4]
  5cca70:	e3530007 	cmp	r3, #7	; 0x7
  5cca74:	1affff9a 	bne	5cc8e4 <_ZN7Mission6updateEi+0x34c>
  5cca78:	ebfa5107 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cca7c:	e1a01008 	mov	r1, r8
  5cca80:	ebfa5676 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  5cca84:	ebf71065 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5cca88:	e5905708 	ldr	r5, [r0, #1800]
  5cca8c:	ebfa5102 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cca90:	e2455001 	sub	r5, r5, #1	; 0x1
  5cca94:	e1a01005 	mov	r1, r5
  5cca98:	ebfa5676 	bl	462478 <_ZN12StoryManager20setMaxWavesSucceededEi>
  5cca9c:	ebfa50fe 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccaa0:	ebfa567e 	bl	4624a0 <_ZNK12StoryManager20getBestWavesSurvivedEv>
  5ccaa4:	e1550000 	cmp	r5, r0
  5ccaa8:	ca00005c 	bgt	5ccc20 <_ZN7Mission6updateEi+0x688>
  5ccaac:	ebf70fd6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ccab0:	e1a02006 	mov	r2, r6
  5ccab4:	e3a01000 	mov	r1, #0	; 0x0
  5ccab8:	e5900004 	ldr	r0, [r0, #4]
  5ccabc:	ebffbeda 	bl	5bc62c <_ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE>
  5ccac0:	eaffff94 	b	5cc918 <_ZN7Mission6updateEi+0x380>
  5ccac4:	ebf71055 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ccac8:	ebfe278a 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5ccacc:	e3500000 	cmp	r0, #0	; 0x0
  5ccad0:	0affff25 	beq	5cc76c <_ZN7Mission6updateEi+0x1d4>
  5ccad4:	eaffff18 	b	5cc73c <_ZN7Mission6updateEi+0x1a4>
  5ccad8:	ebf71050 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ccadc:	ebfe2785 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  5ccae0:	e3500000 	cmp	r0, #0	; 0x0
  5ccae4:	1affff08 	bne	5cc70c <_ZN7Mission6updateEi+0x174>
  5ccae8:	e594301c 	ldr	r3, [r4, #28]
  5ccaec:	e3530000 	cmp	r3, #0	; 0x0
  5ccaf0:	daffff05 	ble	5cc70c <_ZN7Mission6updateEi+0x174>
  5ccaf4:	e5943018 	ldr	r3, [r4, #24]
  5ccaf8:	e3530000 	cmp	r3, #0	; 0x0
  5ccafc:	cafffeed 	bgt	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5ccb00:	eaffff01 	b	5cc70c <_ZN7Mission6updateEi+0x174>
  5ccb04:	ebf71045 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ccb08:	ebfe277f 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5ccb0c:	e3500000 	cmp	r0, #0	; 0x0
  5ccb10:	1affff3e 	bne	5cc810 <_ZN7Mission6updateEi+0x278>
  5ccb14:	ebf6f7f7 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5ccb18:	ebf957a9 	bl	4229c4 <_ZN11CHudManager4showEv>
  5ccb1c:	eaffff3b 	b	5cc810 <_ZN7Mission6updateEi+0x278>
  5ccb20:	e59f31c0 	ldr	r3, [pc, #448]	; 5ccce8 <_ZN7Mission6updateEi+0x750>
  5ccb24:	e7965003 	ldr	r5, [r6, r3]
  5ccb28:	e5d53000 	ldrb	r3, [r5]
  5ccb2c:	e3530000 	cmp	r3, #0	; 0x0
  5ccb30:	0affff1d 	beq	5cc7ac <_ZN7Mission6updateEi+0x214>
  5ccb34:	ebf70fb4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ccb38:	e5d03070 	ldrb	r3, [r0, #112]
  5ccb3c:	e3530000 	cmp	r3, #0	; 0x0
  5ccb40:	0afffedc 	beq	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5ccb44:	e5d53000 	ldrb	r3, [r5]
  5ccb48:	e3530000 	cmp	r3, #0	; 0x0
  5ccb4c:	1a00002e 	bne	5ccc0c <_ZN7Mission6updateEi+0x674>
  5ccb50:	e3a03f7d 	mov	r3, #500	; 0x1f4
  5ccb54:	e584301c 	str	r3, [r4, #28]
  5ccb58:	e5843018 	str	r3, [r4, #24]
  5ccb5c:	eafffed5 	b	5cc6b8 <_ZN7Mission6updateEi+0x120>
  5ccb60:	ebf70fa9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ccb64:	e5903004 	ldr	r3, [r0, #4]
  5ccb68:	e1530008 	cmp	r3, r8
  5ccb6c:	0afffecc 	beq	5cc6a4 <_ZN7Mission6updateEi+0x10c>
  5ccb70:	e1a00004 	mov	r0, r4
  5ccb74:	e5941014 	ldr	r1, [r4, #20]
  5ccb78:	ebfffa42 	bl	5cb488 <_ZNK7Mission7missionEi>
  5ccb7c:	e590301c 	ldr	r3, [r0, #28]
  5ccb80:	e1a06000 	mov	r6, r0
  5ccb84:	e3530004 	cmp	r3, #4	; 0x4
  5ccb88:	0a00000f 	beq	5ccbcc <_ZN7Mission6updateEi+0x634>
  5ccb8c:	ebf70f9e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ccb90:	e5961008 	ldr	r1, [r6, #8]
  5ccb94:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5ccb98:	e5900004 	ldr	r0, [r0, #4]
  5ccb9c:	ebffbf3a 	bl	5bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>
  5ccba0:	e5942014 	ldr	r2, [r4, #20]
  5ccba4:	e5943070 	ldr	r3, [r4, #112]
  5ccba8:	e1a00004 	mov	r0, r4
  5ccbac:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  5ccbb0:	e5931008 	ldr	r1, [r3, #8]
  5ccbb4:	ebfff96e 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5ccbb8:	ebf6f7ce 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5ccbbc:	e5941024 	ldr	r1, [r4, #36]
  5ccbc0:	e594201c 	ldr	r2, [r4, #28]
  5ccbc4:	ebf96052 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  5ccbc8:	eafffeb5 	b	5cc6a4 <_ZN7Mission6updateEi+0x10c>
  5ccbcc:	e5903018 	ldr	r3, [r0, #24]
  5ccbd0:	e353000a 	cmp	r3, #10	; 0xa
  5ccbd4:	1a000002 	bne	5ccbe4 <_ZN7Mission6updateEi+0x64c>
  5ccbd8:	e5903004 	ldr	r3, [r0, #4]
  5ccbdc:	e3530007 	cmp	r3, #7	; 0x7
  5ccbe0:	0a00001b 	beq	5ccc54 <_ZN7Mission6updateEi+0x6bc>
  5ccbe4:	ebf70f88 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ccbe8:	e594c014 	ldr	ip, [r4, #20]
  5ccbec:	e5942070 	ldr	r2, [r4, #112]
  5ccbf0:	e3031245 	movw	r1, #12869	; 0x3245
  5ccbf4:	e3003bb8 	movw	r3, #3000	; 0xbb8
  5ccbf8:	e792210c 	ldr	r2, [r2, ip, lsl #2]
  5ccbfc:	e5922008 	ldr	r2, [r2, #8]
  5ccc00:	e5900004 	ldr	r0, [r0, #4]
  5ccc04:	ebffbf72 	bl	5bc9d4 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii>
  5ccc08:	eafffea5 	b	5cc6a4 <_ZN7Mission6updateEi+0x10c>
  5ccc0c:	ebf710b2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ccc10:	ebf765fa 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  5ccc14:	e3a03004 	mov	r3, #4	; 0x4
  5ccc18:	e584303c 	str	r3, [r4, #60]
  5ccc1c:	eaffffcb 	b	5ccb50 <_ZN7Mission6updateEi+0x5b8>
  5ccc20:	e28d7008 	add	r7, sp, #8	; 0x8
  5ccc24:	ebfa509c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccc28:	e1a01005 	mov	r1, r5
  5ccc2c:	ebfa5613 	bl	462480 <_ZN12StoryManager20setBestWavesSurvivedEi>
  5ccc30:	e1a00007 	mov	r0, r7
  5ccc34:	ebfa2a31 	bl	457500 <_ZN8SaveGameC1Ev>
  5ccc38:	ebfa3de3 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5ccc3c:	e1a01000 	mov	r1, r0
  5ccc40:	e1a00007 	mov	r0, r7
  5ccc44:	ebfa2a87 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5ccc48:	e1a00007 	mov	r0, r7
  5ccc4c:	ebfa2a46 	bl	45756c <_ZN8SaveGameD1Ev>
  5ccc50:	eaffff95 	b	5ccaac <_ZN7Mission6updateEi+0x514>
  5ccc54:	ebfa5090 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccc58:	e1a01007 	mov	r1, r7
  5ccc5c:	ebfa55ff 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  5ccc60:	ebf70fee 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5ccc64:	e5908708 	ldr	r8, [r0, #1800]
  5ccc68:	ebfa508b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccc6c:	e2488001 	sub	r8, r8, #1	; 0x1
  5ccc70:	e1a01008 	mov	r1, r8
  5ccc74:	ebfa55ff 	bl	462478 <_ZN12StoryManager20setMaxWavesSucceededEi>
  5ccc78:	ebfa5087 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccc7c:	ebfa5607 	bl	4624a0 <_ZNK12StoryManager20getBestWavesSurvivedEv>
  5ccc80:	e1580000 	cmp	r8, r0
  5ccc84:	da00000b 	ble	5cccb8 <_ZN7Mission6updateEi+0x720>
  5ccc88:	ebfa5083 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ccc8c:	e1a01008 	mov	r1, r8
  5ccc90:	ebfa55fa 	bl	462480 <_ZN12StoryManager20setBestWavesSurvivedEi>
  5ccc94:	e1a0000d 	mov	r0, sp
  5ccc98:	ebfa2a18 	bl	457500 <_ZN8SaveGameC1Ev>
  5ccc9c:	e1a0700d 	mov	r7, sp
  5ccca0:	ebfa3dc9 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5ccca4:	e1a01000 	mov	r1, r0
  5ccca8:	e1a0000d 	mov	r0, sp
  5cccac:	ebfa2a6d 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5cccb0:	e1a0000d 	mov	r0, sp
  5cccb4:	ebfa2a2c 	bl	45756c <_ZN8SaveGameD1Ev>
  5cccb8:	ebf70f53 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5cccbc:	e1a02006 	mov	r2, r6
  5cccc0:	e3a01001 	mov	r1, #1	; 0x1
  5cccc4:	e5900004 	ldr	r0, [r0, #4]
  5cccc8:	ebffbe57 	bl	5bc62c <_ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE>
  5ccccc:	eafffe74 	b	5cc6a4 <_ZN7Mission6updateEi+0x10c>
  5cccd0:	008b8edc 	.word	0x008b8edc
  5cccd4:	007611a4 	.word	0x007611a4
  5cccd8:	0076117c 	.word	0x0076117c
  5cccdc:	00003ec8 	.word	0x00003ec8
  5ccce0:	00001684 	.word	0x00001684
  5ccce4:	00000e9c 	.word	0x00000e9c
  5ccce8:	00001b88 	.word	0x00001b88
  5cccec:	00002200 	.word	0x00002200
  5cccf0:	00002558 	.word	0x00002558
  5cccf4:	00002714 	.word	0x00002714
  5cccf8:	00001838 	.word	0x00001838
  5cccfc:	00004830 	.word	0x00004830
