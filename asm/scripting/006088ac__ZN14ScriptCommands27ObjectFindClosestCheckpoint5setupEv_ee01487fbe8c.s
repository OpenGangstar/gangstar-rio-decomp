/* _ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv
 * ScriptCommands::ObjectFindClosestCheckpoint::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33942
 * Address: 0x006088ac  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33942
 * Status: analysis listing
 */

006088ac <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv>:
  6088ac:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6088b0:	e2801014 	add	r1, r0, #20	; 0x14
  6088b4:	e1a05000 	mov	r5, r0
  6088b8:	e24dd008 	sub	sp, sp, #8	; 0x8
  6088bc:	e5900004 	ldr	r0, [r0, #4]
  6088c0:	ebf9e86d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6088c4:	e59f40f4 	ldr	r4, [pc, #244]	; 6089c0 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x114>
  6088c8:	e59f70f4 	ldr	r7, [pc, #244]	; 6089c4 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x118>
  6088cc:	e3a02000 	mov	r2, #0	; 0x0
  6088d0:	e59f60f0 	ldr	r6, [pc, #240]	; 6089c8 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x11c>
  6088d4:	e08f4004 	add	r4, pc, r4
  6088d8:	e59f10ec 	ldr	r1, [pc, #236]	; 6089cc <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x120>
  6088dc:	e7943007 	ldr	r3, [r4, r7]
  6088e0:	e7948006 	ldr	r8, [r4, r6]
  6088e4:	e7941001 	ldr	r1, [r4, r1]
  6088e8:	e5832000 	str	r2, [r3]
  6088ec:	e5983000 	ldr	r3, [r8]
  6088f0:	e5810000 	str	r0, [r1]
  6088f4:	e5959018 	ldr	r9, [r5, #24]
  6088f8:	e1530009 	cmp	r3, r9
  6088fc:	0a00000e 	beq	60893c <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x90>
  608900:	e249900c 	sub	r9, r9, #12	; 0xc
  608904:	e5991008 	ldr	r1, [r9, #8]
  608908:	e1510002 	cmp	r1, r2
  60890c:	ba00001e 	blt	60898c <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0xe0>
  608910:	e59f20b8 	ldr	r2, [pc, #184]	; 6089d0 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x124>
  608914:	e7942002 	ldr	r2, [r4, r2]
  608918:	e1590002 	cmp	r9, r2
  60891c:	1a000021 	bne	6089a8 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0xfc>
  608920:	e289900c 	add	r9, r9, #12	; 0xc
  608924:	e28da004 	add	sl, sp, #4	; 0x4
  608928:	e243000c 	sub	r0, r3, #12	; 0xc
  60892c:	e1a0100a 	mov	r1, sl
  608930:	ebf7f1ca 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  608934:	e7943006 	ldr	r3, [r4, r6]
  608938:	e5839000 	str	r9, [r3]
  60893c:	e59f3090 	ldr	r3, [pc, #144]	; 6089d4 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x128>
  608940:	eddf7a1d 	flds	s15, [pc, #116]
  608944:	e59fc08c 	ldr	ip, [pc, #140]	; 6089d8 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x12c>
  608948:	e3a01000 	mov	r1, #0	; 0x0
  60894c:	e7946003 	ldr	r6, [r4, r3]
  608950:	e59f3084 	ldr	r3, [pc, #132]	; 6089dc <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x130>
  608954:	e1a00006 	mov	r0, r6
  608958:	e794c00c 	ldr	ip, [r4, ip]
  60895c:	edcc7a00 	fsts	s15, [ip]
  608960:	e7942003 	ldr	r2, [r4, r3]
  608964:	e59f3074 	ldr	r3, [pc, #116]	; 6089e0 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x134>
  608968:	e7943003 	ldr	r3, [r4, r3]
  60896c:	ebff56d6 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  608970:	e7943007 	ldr	r3, [r4, r7]
  608974:	e1a00006 	mov	r0, r6
  608978:	e5951010 	ldr	r1, [r5, #16]
  60897c:	e5932000 	ldr	r2, [r3]
  608980:	ebff56e9 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  608984:	e28dd008 	add	sp, sp, #8	; 0x8
  608988:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  60898c:	e28da004 	add	sl, sp, #4	; 0x4
  608990:	e1a00009 	mov	r0, r9
  608994:	e1a0100a 	mov	r1, sl
  608998:	ebf80708 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  60899c:	e5983000 	ldr	r3, [r8]
  6089a0:	e1a09000 	mov	r9, r0
  6089a4:	eaffffdf 	b	608928 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x7c>
  6089a8:	e2890008 	add	r0, r9, #8	; 0x8
  6089ac:	e3a01001 	mov	r1, #1	; 0x1
  6089b0:	eb19ed93 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  6089b4:	e5983000 	ldr	r3, [r8]
  6089b8:	eaffffd8 	b	608920 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint5setupEv+0x74>
  6089bc:	5368d4a5 	.word	0x5368d4a5
  6089c0:	0087cbd0 	.word	0x0087cbd0
  6089c4:	00003500 	.word	0x00003500
  6089c8:	0000165c 	.word	0x0000165c
  6089cc:	00002bf8 	.word	0x00002bf8
  6089d0:	000041b8 	.word	0x000041b8
  6089d4:	00003600 	.word	0x00003600
  6089d8:	00000be4 	.word	0x00000be4
  6089dc:	0000398c 	.word	0x0000398c
  6089e0:	00003bdc 	.word	0x00003bdc
