/* _ZN14ScriptCommands15ActorStartClimb5setupEv
 * ScriptCommands::ActorStartClimb::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17298
 * Address: 0x005fb7a8  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17298
 * Status: analysis listing
 */

005fb7a8 <_ZN14ScriptCommands15ActorStartClimb5setupEv>:
  5fb7a8:	e92d4030 	push	{r4, r5, lr}
  5fb7ac:	e2801010 	add	r1, r0, #16	; 0x10
  5fb7b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fb7b4:	e5900004 	ldr	r0, [r0, #4]
  5fb7b8:	ebfa1caf 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fb7bc:	e3a01000 	mov	r1, #0	; 0x0
  5fb7c0:	e1a04000 	mov	r4, r0
  5fb7c4:	ebfdd0b2 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  5fb7c8:	e5d4363c 	ldrb	r3, [r4, #1596]
  5fb7cc:	e3530000 	cmp	r3, #0	; 0x0
  5fb7d0:	0a00002b 	beq	5fb884 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xdc>
  5fb7d4:	e5943638 	ldr	r3, [r4, #1592]
  5fb7d8:	e2433001 	sub	r3, r3, #1	; 0x1
  5fb7dc:	e3530009 	cmp	r3, #9	; 0x9
  5fb7e0:	908ff103 	addls	pc, pc, r3, lsl #2
  5fb7e4:	ea000017 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb7e8:	ea000039 	b	5fb8d4 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x12c>
  5fb7ec:	ea00003f 	b	5fb8f0 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x148>
  5fb7f0:	ea000006 	b	5fb810 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x68>
  5fb7f4:	ea000044 	b	5fb90c <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x164>
  5fb7f8:	ea000055 	b	5fb954 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x1ac>
  5fb7fc:	ea00005b 	b	5fb970 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x1c8>
  5fb800:	ea000064 	b	5fb998 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x1f0>
  5fb804:	ea000075 	b	5fb9e0 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x238>
  5fb808:	ea00007b 	b	5fb9fc <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x254>
  5fb80c:	ea00001e 	b	5fb88c <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xe4>
  5fb810:	e5943430 	ldr	r3, [r4, #1072]
  5fb814:	e3a02001 	mov	r2, #1	; 0x1
  5fb818:	e5c4265c 	strb	r2, [r4, #1628]
  5fb81c:	e1a00003 	mov	r0, r3
  5fb820:	e5933000 	ldr	r3, [r3]
  5fb824:	e1a0e00f 	mov	lr, pc
  5fb828:	e593f0a4 	ldr	pc, [r3, #164]
  5fb82c:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb830:	e3a02033 	mov	r2, #51	; 0x33
  5fb834:	edd07a02 	flds	s15, [r0, #8]
  5fb838:	e1a00004 	mov	r0, r4
  5fb83c:	ee173a90 	fmrs	r3, s15
  5fb840:	e5843660 	str	r3, [r4, #1632]
  5fb844:	ebfdee58 	bl	5771ac <_ZN9Character9setActionEii>
  5fb848:	e3a05000 	mov	r5, #0	; 0x0
  5fb84c:	e59fc1d8 	ldr	ip, [pc, #472]	; 5fba2c <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x284>
  5fb850:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb854:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5fb858:	e1a03005 	mov	r3, r5
  5fb85c:	e1a00004 	mov	r0, r4
  5fb860:	e79fc00c 	ldr	ip, [pc, ip]
  5fb864:	e58d5004 	str	r5, [sp, #4]
  5fb868:	e58dc000 	str	ip, [sp]
  5fb86c:	ebfdee83 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fb870:	e1a00004 	mov	r0, r4
  5fb874:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb878:	e3a02001 	mov	r2, #1	; 0x1
  5fb87c:	ebfdab8f 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  5fb880:	e5c4563c 	strb	r5, [r4, #1596]
  5fb884:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fb888:	e8bd8030 	pop	{r4, r5, pc}
  5fb88c:	e3a03001 	mov	r3, #1	; 0x1
  5fb890:	eddf7a63 	flds	s15, [pc, #396]
  5fb894:	ed9f7a63 	flds	s14, [pc, #396]
  5fb898:	ee17ca90 	fmrs	ip, s15
  5fb89c:	ee172a10 	fmrs	r2, s14
  5fb8a0:	e584c64c 	str	ip, [r4, #1612]
  5fb8a4:	e5842658 	str	r2, [r4, #1624]
  5fb8a8:	e1a00004 	mov	r0, r4
  5fb8ac:	e584c640 	str	ip, [r4, #1600]
  5fb8b0:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb8b4:	e5c43654 	strb	r3, [r4, #1620]
  5fb8b8:	e3a02031 	mov	r2, #49	; 0x31
  5fb8bc:	e5c4365c 	strb	r3, [r4, #1628]
  5fb8c0:	e584c648 	str	ip, [r4, #1608]
  5fb8c4:	e584c644 	str	ip, [r4, #1604]
  5fb8c8:	e5843650 	str	r3, [r4, #1616]
  5fb8cc:	ebfdee36 	bl	5771ac <_ZN9Character9setActionEii>
  5fb8d0:	eaffffdc 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb8d4:	e3a03000 	mov	r3, #0	; 0x0
  5fb8d8:	e1a00004 	mov	r0, r4
  5fb8dc:	e5c4365c 	strb	r3, [r4, #1628]
  5fb8e0:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb8e4:	e3a02035 	mov	r2, #53	; 0x35
  5fb8e8:	ebfdee2f 	bl	5771ac <_ZN9Character9setActionEii>
  5fb8ec:	eaffffd5 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb8f0:	e3a03000 	mov	r3, #0	; 0x0
  5fb8f4:	e1a00004 	mov	r0, r4
  5fb8f8:	e5c4365c 	strb	r3, [r4, #1628]
  5fb8fc:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb900:	e3a02032 	mov	r2, #50	; 0x32
  5fb904:	ebfdee28 	bl	5771ac <_ZN9Character9setActionEii>
  5fb908:	eaffffce 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb90c:	e3a03001 	mov	r3, #1	; 0x1
  5fb910:	eddf7a43 	flds	s15, [pc, #268]
  5fb914:	ed9f7a43 	flds	s14, [pc, #268]
  5fb918:	ee17ca90 	fmrs	ip, s15
  5fb91c:	ee172a10 	fmrs	r2, s14
  5fb920:	e584c64c 	str	ip, [r4, #1612]
  5fb924:	e5842658 	str	r2, [r4, #1624]
  5fb928:	e1a00004 	mov	r0, r4
  5fb92c:	e584c640 	str	ip, [r4, #1600]
  5fb930:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb934:	e5c43654 	strb	r3, [r4, #1620]
  5fb938:	e3a02034 	mov	r2, #52	; 0x34
  5fb93c:	e5c4365c 	strb	r3, [r4, #1628]
  5fb940:	e584c648 	str	ip, [r4, #1608]
  5fb944:	e584c644 	str	ip, [r4, #1604]
  5fb948:	e5843650 	str	r3, [r4, #1616]
  5fb94c:	ebfdee16 	bl	5771ac <_ZN9Character9setActionEii>
  5fb950:	eaffffbc 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb954:	e3a03000 	mov	r3, #0	; 0x0
  5fb958:	e1a00004 	mov	r0, r4
  5fb95c:	e5c4365c 	strb	r3, [r4, #1628]
  5fb960:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb964:	e3a0202c 	mov	r2, #44	; 0x2c
  5fb968:	ebfdee0f 	bl	5771ac <_ZN9Character9setActionEii>
  5fb96c:	eaffffb5 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb970:	e5943430 	ldr	r3, [r4, #1072]
  5fb974:	e3a02001 	mov	r2, #1	; 0x1
  5fb978:	e5c4265c 	strb	r2, [r4, #1628]
  5fb97c:	e1a00003 	mov	r0, r3
  5fb980:	e5933000 	ldr	r3, [r3]
  5fb984:	e1a0e00f 	mov	lr, pc
  5fb988:	e593f0a4 	ldr	pc, [r3, #164]
  5fb98c:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb990:	e3a0202d 	mov	r2, #45	; 0x2d
  5fb994:	eaffffa6 	b	5fb834 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x8c>
  5fb998:	e3a03001 	mov	r3, #1	; 0x1
  5fb99c:	eddf7a20 	flds	s15, [pc, #128]
  5fb9a0:	ed9f7a20 	flds	s14, [pc, #128]
  5fb9a4:	ee17ca90 	fmrs	ip, s15
  5fb9a8:	ee172a10 	fmrs	r2, s14
  5fb9ac:	e584c64c 	str	ip, [r4, #1612]
  5fb9b0:	e5842658 	str	r2, [r4, #1624]
  5fb9b4:	e1a00004 	mov	r0, r4
  5fb9b8:	e584c640 	str	ip, [r4, #1600]
  5fb9bc:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb9c0:	e5c43654 	strb	r3, [r4, #1620]
  5fb9c4:	e3a0202e 	mov	r2, #46	; 0x2e
  5fb9c8:	e5c4365c 	strb	r3, [r4, #1628]
  5fb9cc:	e584c648 	str	ip, [r4, #1608]
  5fb9d0:	e584c644 	str	ip, [r4, #1604]
  5fb9d4:	e5843650 	str	r3, [r4, #1616]
  5fb9d8:	ebfdedf3 	bl	5771ac <_ZN9Character9setActionEii>
  5fb9dc:	eaffff99 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb9e0:	e3a03000 	mov	r3, #0	; 0x0
  5fb9e4:	e1a00004 	mov	r0, r4
  5fb9e8:	e5c4365c 	strb	r3, [r4, #1628]
  5fb9ec:	e3a0102b 	mov	r1, #43	; 0x2b
  5fb9f0:	e3a0202f 	mov	r2, #47	; 0x2f
  5fb9f4:	ebfdedec 	bl	5771ac <_ZN9Character9setActionEii>
  5fb9f8:	eaffff92 	b	5fb848 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0xa0>
  5fb9fc:	e5943430 	ldr	r3, [r4, #1072]
  5fba00:	e3a02001 	mov	r2, #1	; 0x1
  5fba04:	e5c4265c 	strb	r2, [r4, #1628]
  5fba08:	e1a00003 	mov	r0, r3
  5fba0c:	e5933000 	ldr	r3, [r3]
  5fba10:	e1a0e00f 	mov	lr, pc
  5fba14:	e593f0a4 	ldr	pc, [r3, #164]
  5fba18:	e3a0102b 	mov	r1, #43	; 0x2b
  5fba1c:	e3a02030 	mov	r2, #48	; 0x30
  5fba20:	eaffff83 	b	5fb834 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x8c>
  5fba24:	00000000 	.word	0x00000000
  5fba28:	459c4000 	.word	0x459c4000
  5fba2c:	0088bf84 	.word	0x0088bf84
