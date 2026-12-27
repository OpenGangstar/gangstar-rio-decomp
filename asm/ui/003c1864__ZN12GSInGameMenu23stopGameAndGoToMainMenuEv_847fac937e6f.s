/* _ZN12GSInGameMenu23stopGameAndGoToMainMenuEv
 * GSInGameMenu::stopGameAndGoToMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1473
 * Address: 0x003c1864  Size: 0x85c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1473
 * Status: analysis listing
 */

003c1864 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv>:
  3c1864:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c1868:	e59f4800 	ldr	r4, [pc, #2048]	; 3c2070 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x80c>
  3c186c:	e59f5800 	ldr	r5, [pc, #2048]	; 3c2074 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x810>
  3c1870:	e24ddd12 	sub	sp, sp, #1152	; 0x480
  3c1874:	e08f4004 	add	r4, pc, r4
  3c1878:	e59f67f8 	ldr	r6, [pc, #2040]	; 3c2078 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x814>
  3c187c:	e59f07f8 	ldr	r0, [pc, #2040]	; 3c207c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x818>
  3c1880:	e24dd004 	sub	sp, sp, #4	; 0x4
  3c1884:	e7943005 	ldr	r3, [r4, r5]
  3c1888:	e08f6006 	add	r6, pc, r6
  3c188c:	e08f0000 	add	r0, pc, r0
  3c1890:	e5961000 	ldr	r1, [r6]
  3c1894:	e5933000 	ldr	r3, [r3]
  3c1898:	e58d347c 	str	r3, [sp, #1148]
  3c189c:	eb150d99 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3c18a0:	e5966000 	ldr	r6, [r6]
  3c18a4:	e3560000 	cmp	r6, #0	; 0x0
  3c18a8:	0a000049 	beq	3c19d4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x170>
  3c18ac:	e3560001 	cmp	r6, #1	; 0x1
  3c18b0:	0a000087 	beq	3c1ad4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x270>
  3c18b4:	e3560002 	cmp	r6, #2	; 0x2
  3c18b8:	0a0000a3 	beq	3c1b4c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x2e8>
  3c18bc:	e3560003 	cmp	r6, #3	; 0x3
  3c18c0:	0a0000c3 	beq	3c1bd4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x370>
  3c18c4:	e3560004 	cmp	r6, #4	; 0x4
  3c18c8:	0a00004a 	beq	3c19f8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x194>
  3c18cc:	e3560005 	cmp	r6, #5	; 0x5
  3c18d0:	0a00008e 	beq	3c1b10 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x2ac>
  3c18d4:	e3560006 	cmp	r6, #6	; 0x6
  3c18d8:	0a0000a2 	beq	3c1b68 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x304>
  3c18dc:	e3560007 	cmp	r6, #7	; 0x7
  3c18e0:	0a000165 	beq	3c1e7c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x618>
  3c18e4:	e3560008 	cmp	r6, #8	; 0x8
  3c18e8:	0a0000e2 	beq	3c1c78 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x414>
  3c18ec:	e3560009 	cmp	r6, #9	; 0x9
  3c18f0:	0a0001a0 	beq	3c1f78 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x714>
  3c18f4:	e356000a 	cmp	r6, #10	; 0xa
  3c18f8:	0a00013a 	beq	3c1de8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x584>
  3c18fc:	e356000b 	cmp	r6, #11	; 0xb
  3c1900:	0a000051 	beq	3c1a4c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1e8>
  3c1904:	e356000c 	cmp	r6, #12	; 0xc
  3c1908:	0a000116 	beq	3c1d68 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x504>
  3c190c:	e356000d 	cmp	r6, #13	; 0xd
  3c1910:	0a000176 	beq	3c1ef0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x68c>
  3c1914:	e356000e 	cmp	r6, #14	; 0xe
  3c1918:	0a0001ab 	beq	3c1fcc <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x768>
  3c191c:	e356000f 	cmp	r6, #15	; 0xf
  3c1920:	0a0001ae 	beq	3c1fe0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x77c>
  3c1924:	e3560010 	cmp	r6, #16	; 0x10
  3c1928:	0a00019c 	beq	3c1fa0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x73c>
  3c192c:	e3560011 	cmp	r6, #17	; 0x11
  3c1930:	0a0001b5 	beq	3c200c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x7a8>
  3c1934:	e3560012 	cmp	r6, #18	; 0x12
  3c1938:	0a0000aa 	beq	3c1be8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x384>
  3c193c:	e3560013 	cmp	r6, #19	; 0x13
  3c1940:	1a000036 	bne	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1944:	ebff3d64 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c1948:	ebff92ac 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c194c:	ebff3cb3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c1950:	e59f1728 	ldr	r1, [pc, #1832]	; 3c2080 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x81c>
  3c1954:	e3a02000 	mov	r2, #0	; 0x0
  3c1958:	e08f1001 	add	r1, pc, r1
  3c195c:	eb065374 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c1960:	ebff3ca7 	bl	390c04 <_ZN6Script6runNowEv>
  3c1964:	ebff3d5c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c1968:	e59f1714 	ldr	r1, [pc, #1812]	; 3c2084 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x820>
  3c196c:	e3a03001 	mov	r3, #1	; 0x1
  3c1970:	e3a0205f 	mov	r2, #95	; 0x5f
  3c1974:	e08f1001 	add	r1, pc, r1
  3c1978:	e1a06000 	mov	r6, r0
  3c197c:	e3a00010 	mov	r0, #16	; 0x10
  3c1980:	ebff2a49 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c1984:	e1a07000 	mov	r7, r0
  3c1988:	eb000a0f 	bl	3c41cc <_ZN6GSMainC1Ev>
  3c198c:	e1a00006 	mov	r0, r6
  3c1990:	e1a01007 	mov	r1, r7
  3c1994:	ebff921a 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  3c1998:	e5973004 	ldr	r3, [r7, #4]
  3c199c:	e3530000 	cmp	r3, #0	; 0x0
  3c19a0:	0a000003 	beq	3c19b4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x150>
  3c19a4:	e1a00003 	mov	r0, r3
  3c19a8:	e5933000 	ldr	r3, [r3]
  3c19ac:	e1a0e00f 	mov	lr, pc
  3c19b0:	e593f004 	ldr	pc, [r3, #4]
  3c19b4:	e3a0001c 	mov	r0, #28	; 0x1c
  3c19b8:	ebff2b27 	bl	38c65c <_Znwj>
  3c19bc:	e1a06000 	mov	r6, r0
  3c19c0:	eb001507 	bl	3c6de4 <_ZN6GSMain8MainMenuC1Ev>
  3c19c4:	e5876004 	str	r6, [r7, #4]
  3c19c8:	e1a00007 	mov	r0, r7
  3c19cc:	eb00131d 	bl	3c6648 <_ZN6GSMain17playMainMenuMusicEv>
  3c19d0:	ea000012 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c19d4:	e59f36ac 	ldr	r3, [pc, #1708]	; 3c2088 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x824>
  3c19d8:	e3a02001 	mov	r2, #1	; 0x1
  3c19dc:	e7943003 	ldr	r3, [r4, r3]
  3c19e0:	e5c32000 	strb	r2, [r3]
  3c19e4:	eb027d2c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c19e8:	e5900004 	ldr	r0, [r0, #4]
  3c19ec:	eb082d29 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3c19f0:	e3500005 	cmp	r0, #5	; 0x5
  3c19f4:	0a000011 	beq	3c1a40 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1dc>
  3c19f8:	e28d6030 	add	r6, sp, #48	; 0x30
  3c19fc:	e2466004 	sub	r6, r6, #4	; 0x4
  3c1a00:	e1a00006 	mov	r0, r6
  3c1a04:	eb0256bd 	bl	457500 <_ZN8SaveGameC1Ev>
  3c1a08:	eb026a6f 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3c1a0c:	e1a01000 	mov	r1, r0
  3c1a10:	e1a00006 	mov	r0, r6
  3c1a14:	eb025713 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3c1a18:	e1a00006 	mov	r0, r6
  3c1a1c:	eb0256d2 	bl	45756c <_ZN8SaveGameD1Ev>
  3c1a20:	e7943005 	ldr	r3, [r4, r5]
  3c1a24:	e59d247c 	ldr	r2, [sp, #1148]
  3c1a28:	e5933000 	ldr	r3, [r3]
  3c1a2c:	e1520003 	cmp	r2, r3
  3c1a30:	1a00018d 	bne	3c206c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x808>
  3c1a34:	e28dd084 	add	sp, sp, #132	; 0x84
  3c1a38:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3c1a3c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c1a40:	eb027d15 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1a44:	eb028038 	bl	461b2c <_ZN12StoryManager12missionAbortEv>
  3c1a48:	eafffff4 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1a4c:	e59f3638 	ldr	r3, [pc, #1592]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1a50:	e28d7050 	add	r7, sp, #80	; 0x50
  3c1a54:	e59f1634 	ldr	r1, [pc, #1588]	; 3c2090 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x82c>
  3c1a58:	e247700c 	sub	r7, r7, #12	; 0xc
  3c1a5c:	e28d2060 	add	r2, sp, #96	; 0x60
  3c1a60:	e1a00007 	mov	r0, r7
  3c1a64:	e7943003 	ldr	r3, [r4, r3]
  3c1a68:	e242200c 	sub	r2, r2, #12	; 0xc
  3c1a6c:	e08f1001 	add	r1, pc, r1
  3c1a70:	e59f661c 	ldr	r6, [pc, #1564]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1a74:	e5938000 	ldr	r8, [r3]
  3c1a78:	eb00cd72 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3c1a7c:	e1a01007 	mov	r1, r7
  3c1a80:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  3c1a84:	e1a00008 	mov	r0, r8
  3c1a88:	eb041ed0 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1a8c:	e1a08000 	mov	r8, r0
  3c1a90:	e1a00007 	mov	r0, r7
  3c1a94:	eb00cd9a 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  3c1a98:	e7943006 	ldr	r3, [r4, r6]
  3c1a9c:	e5933010 	ldr	r3, [r3, #16]
  3c1aa0:	e5933004 	ldr	r3, [r3, #4]
  3c1aa4:	e3530000 	cmp	r3, #0	; 0x0
  3c1aa8:	daffffdc 	ble	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1aac:	e3a07000 	mov	r7, #0	; 0x0
  3c1ab0:	e1a00008 	mov	r0, r8
  3c1ab4:	e2877001 	add	r7, r7, #1	; 0x1
  3c1ab8:	ebff3a74 	bl	390490 <_ZN5Skill12UpgradeSkillEv>
  3c1abc:	e7943006 	ldr	r3, [r4, r6]
  3c1ac0:	e5933010 	ldr	r3, [r3, #16]
  3c1ac4:	e5933004 	ldr	r3, [r3, #4]
  3c1ac8:	e1530007 	cmp	r3, r7
  3c1acc:	cafffff7 	bgt	3c1ab0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x24c>
  3c1ad0:	eaffffd2 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1ad4:	e1a00006 	mov	r0, r6
  3c1ad8:	eb02ec71 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  3c1adc:	ebff3bca 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1ae0:	e5903004 	ldr	r3, [r0, #4]
  3c1ae4:	e3530000 	cmp	r3, #0	; 0x0
  3c1ae8:	0a000004 	beq	3c1b00 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x29c>
  3c1aec:	ebff3bc6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1af0:	e3e01000 	mvn	r1, #0	; 0x0
  3c1af4:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3c1af8:	e5900004 	ldr	r0, [r0, #4]
  3c1afc:	eb07eb62 	bl	5bc88c <_ZN16InGameTextLayout18setMissionCompleteEii>
  3c1b00:	eb027ce5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1b04:	e5900004 	ldr	r0, [r0, #4]
  3c1b08:	eb082a09 	bl	5cc334 <_ZN7Mission4idleEv>
  3c1b0c:	eaffffc3 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b10:	e59f3574 	ldr	r3, [pc, #1396]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1b14:	e7946003 	ldr	r6, [r4, r3]
  3c1b18:	e5963000 	ldr	r3, [r6]
  3c1b1c:	e1a00003 	mov	r0, r3
  3c1b20:	e5933000 	ldr	r3, [r3]
  3c1b24:	e1a0e00f 	mov	lr, pc
  3c1b28:	e593f140 	ldr	pc, [r3, #320]
  3c1b2c:	e3500000 	cmp	r0, #0	; 0x0
  3c1b30:	0affffba 	beq	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b34:	e5963000 	ldr	r3, [r6]
  3c1b38:	e1a00003 	mov	r0, r3
  3c1b3c:	e5933000 	ldr	r3, [r3]
  3c1b40:	e1a0e00f 	mov	lr, pc
  3c1b44:	e593f1e0 	ldr	pc, [r3, #480]
  3c1b48:	eaffffb4 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b4c:	e59f3538 	ldr	r3, [pc, #1336]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1b50:	e3a01000 	mov	r1, #0	; 0x0
  3c1b54:	e1a02001 	mov	r2, r1
  3c1b58:	e7943003 	ldr	r3, [r4, r3]
  3c1b5c:	e5930000 	ldr	r0, [r3]
  3c1b60:	eb03c776 	bl	4b3940 <_ZN6Player13switchContextENS_8eContextEb>
  3c1b64:	eaffffad 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b68:	e59f3528 	ldr	r3, [pc, #1320]	; 3c2098 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x834>
  3c1b6c:	e3a01002 	mov	r1, #2	; 0x2
  3c1b70:	e7940003 	ldr	r0, [r4, r3]
  3c1b74:	eb087059 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3c1b78:	e2506000 	subs	r6, r0, #0	; 0x0
  3c1b7c:	0affffa7 	beq	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b80:	e3a08008 	mov	r8, #8	; 0x8
  3c1b84:	e3a09000 	mov	r9, #0	; 0x0
  3c1b88:	ea000002 	b	3c1b98 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x334>
  3c1b8c:	e5966014 	ldr	r6, [r6, #20]
  3c1b90:	e3560000 	cmp	r6, #0	; 0x0
  3c1b94:	0affffa1 	beq	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1b98:	e596304c 	ldr	r3, [r6, #76]
  3c1b9c:	e5932010 	ldr	r2, [r3, #16]
  3c1ba0:	e352000d 	cmp	r2, #13	; 0xd
  3c1ba4:	0a00002d 	beq	3c1c60 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x3fc>
  3c1ba8:	e1c301d8 	ldrd	r0, [r3, #24]
  3c1bac:	e0002008 	and	r2, r0, r8
  3c1bb0:	e0013009 	and	r3, r1, r9
  3c1bb4:	e1921003 	orrs	r1, r2, r3
  3c1bb8:	0afffff3 	beq	3c1b8c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x328>
  3c1bbc:	e5963000 	ldr	r3, [r6]
  3c1bc0:	e1a00006 	mov	r0, r6
  3c1bc4:	e3a01001 	mov	r1, #1	; 0x1
  3c1bc8:	e1a0e00f 	mov	lr, pc
  3c1bcc:	e593f13c 	ldr	pc, [r3, #316]
  3c1bd0:	eaffffed 	b	3c1b8c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x328>
  3c1bd4:	ebff3c55 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c1bd8:	eb05feb9 	bl	5416c4 <_ZN12SoundManager13stopAllSoundsEv>
  3c1bdc:	ebff3c53 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c1be0:	eb06033f 	bl	5428e4 <_ZN12SoundManager11endCutsceneEv>
  3c1be4:	eaffff8d 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1be8:	ebff3c50 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c1bec:	e59f24a8 	ldr	r2, [pc, #1192]	; 3c209c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x838>
  3c1bf0:	e3a03000 	mov	r3, #0	; 0x0
  3c1bf4:	e3a06001 	mov	r6, #1	; 0x1
  3c1bf8:	e08f2002 	add	r2, pc, r2
  3c1bfc:	e1a01000 	mov	r1, r0
  3c1c00:	e1a0000d 	mov	r0, sp
  3c1c04:	eb016165 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c1c08:	e1a0000d 	mov	r0, sp
  3c1c0c:	eb155af9 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c1c10:	ebff3cd3 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3c1c14:	eb023e69 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  3c1c18:	e59f2480 	ldr	r2, [pc, #1152]	; 3c20a0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x83c>
  3c1c1c:	e59fc464 	ldr	ip, [pc, #1124]	; 3c2088 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x824>
  3c1c20:	e3073ad4 	movw	r3, #31444	; 0x7ad4
  3c1c24:	e59f0478 	ldr	r0, [pc, #1144]	; 3c20a4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x840>
  3c1c28:	e3403001 	movt	r3, #1	; 0x1
  3c1c2c:	e7941002 	ldr	r1, [r4, r2]
  3c1c30:	e3a02000 	mov	r2, #0	; 0x0
  3c1c34:	e794e00c 	ldr	lr, [r4, ip]
  3c1c38:	e59fc468 	ldr	ip, [pc, #1128]	; 3c20a8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x844>
  3c1c3c:	e7940000 	ldr	r0, [r4, r0]
  3c1c40:	e5911000 	ldr	r1, [r1]
  3c1c44:	e794c00c 	ldr	ip, [r4, ip]
  3c1c48:	e5ce6000 	strb	r6, [lr]
  3c1c4c:	e5802000 	str	r2, [r0]
  3c1c50:	e5cc2000 	strb	r2, [ip]
  3c1c54:	e7910003 	ldr	r0, [r1, r3]
  3c1c58:	eb05bf01 	bl	531864 <_ZN15TouchScreenBase7disableEv>
  3c1c5c:	eaffff6f 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1c60:	e5963000 	ldr	r3, [r6]
  3c1c64:	e1a00006 	mov	r0, r6
  3c1c68:	e1a0e00f 	mov	lr, pc
  3c1c6c:	e593f0cc 	ldr	pc, [r3, #204]
  3c1c70:	e596304c 	ldr	r3, [r6, #76]
  3c1c74:	eaffffcb 	b	3c1ba8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x344>
  3c1c78:	e28d8060 	add	r8, sp, #96	; 0x60
  3c1c7c:	e59f1428 	ldr	r1, [pc, #1064]	; 3c20ac <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x848>
  3c1c80:	e2488004 	sub	r8, r8, #4	; 0x4
  3c1c84:	e28d7030 	add	r7, sp, #48	; 0x30
  3c1c88:	e2477004 	sub	r7, r7, #4	; 0x4
  3c1c8c:	e3a02001 	mov	r2, #1	; 0x1
  3c1c90:	e08f1001 	add	r1, pc, r1
  3c1c94:	e1a00008 	mov	r0, r8
  3c1c98:	eb05d166 	bl	536238 <_ZN9ResStreamC1EPKci>
  3c1c9c:	e3a02000 	mov	r2, #0	; 0x0
  3c1ca0:	e1a01008 	mov	r1, r8
  3c1ca4:	e1a00007 	mov	r0, r7
  3c1ca8:	eb05cd6f 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3c1cac:	e1a01006 	mov	r1, r6
  3c1cb0:	e1a00007 	mov	r0, r7
  3c1cb4:	e59f63d8 	ldr	r6, [pc, #984]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1cb8:	eb05cd9f 	bl	53533c <_ZN10DataStream4SkipEi>
  3c1cbc:	e1a00007 	mov	r0, r7
  3c1cc0:	eb05cdc8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c1cc4:	e794a006 	ldr	sl, [r4, r6]
  3c1cc8:	e58a0000 	str	r0, [sl]
  3c1ccc:	e1a00007 	mov	r0, r7
  3c1cd0:	eb05cdc4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c1cd4:	e28a1008 	add	r1, sl, #8	; 0x8
  3c1cd8:	e58a0004 	str	r0, [sl, #4]
  3c1cdc:	e1a00007 	mov	r0, r7
  3c1ce0:	eb05ce5b 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1ce4:	e28a100c 	add	r1, sl, #12	; 0xc
  3c1ce8:	e1a00007 	mov	r0, r7
  3c1cec:	eb05ce58 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1cf0:	e1a00007 	mov	r0, r7
  3c1cf4:	eb05cdbb 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c1cf8:	e1a01000 	mov	r1, r0
  3c1cfc:	e28a0010 	add	r0, sl, #16	; 0x10
  3c1d00:	eb016039 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3c1d04:	e59a3014 	ldr	r3, [sl, #20]
  3c1d08:	e59a9010 	ldr	r9, [sl, #16]
  3c1d0c:	e0693003 	rsb	r3, r9, r3
  3c1d10:	e1b03123 	lsrs	r3, r3, #2
  3c1d14:	0a00000c 	beq	3c1d4c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x4e8>
  3c1d18:	e3a0b000 	mov	fp, #0	; 0x0
  3c1d1c:	e1a0a00b 	mov	sl, fp
  3c1d20:	e1a00007 	mov	r0, r7
  3c1d24:	e28aa001 	add	sl, sl, #1	; 0x1
  3c1d28:	eb05cdae 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3c1d2c:	e7943006 	ldr	r3, [r4, r6]
  3c1d30:	e789010b 	str	r0, [r9, fp, lsl #2]
  3c1d34:	e1a0b00a 	mov	fp, sl
  3c1d38:	e5932014 	ldr	r2, [r3, #20]
  3c1d3c:	e5939010 	ldr	r9, [r3, #16]
  3c1d40:	e0693002 	rsb	r3, r9, r2
  3c1d44:	e15a0143 	cmp	sl, r3, asr #2
  3c1d48:	3afffff4 	bcc	3c1d20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x4bc>
  3c1d4c:	e59f335c 	ldr	r3, [pc, #860]	; 3c20b0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x84c>
  3c1d50:	e1a00008 	mov	r0, r8
  3c1d54:	e7943003 	ldr	r3, [r4, r3]
  3c1d58:	e2833008 	add	r3, r3, #8	; 0x8
  3c1d5c:	e58d302c 	str	r3, [sp, #44]
  3c1d60:	eb05d167 	bl	536304 <_ZN9ResStreamD1Ev>
  3c1d64:	eaffff2d 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1d68:	e59f331c 	ldr	r3, [pc, #796]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1d6c:	e28d7040 	add	r7, sp, #64	; 0x40
  3c1d70:	e59f133c 	ldr	r1, [pc, #828]	; 3c20b4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x850>
  3c1d74:	e28d2050 	add	r2, sp, #80	; 0x50
  3c1d78:	e1a00007 	mov	r0, r7
  3c1d7c:	e59f6310 	ldr	r6, [pc, #784]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1d80:	e7943003 	ldr	r3, [r4, r3]
  3c1d84:	e08f1001 	add	r1, pc, r1
  3c1d88:	e5938000 	ldr	r8, [r3]
  3c1d8c:	eb00ccad 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3c1d90:	e1a01007 	mov	r1, r7
  3c1d94:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  3c1d98:	e1a00008 	mov	r0, r8
  3c1d9c:	eb041e0b 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1da0:	e1a08000 	mov	r8, r0
  3c1da4:	e1a00007 	mov	r0, r7
  3c1da8:	eb00ccd5 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  3c1dac:	e7943006 	ldr	r3, [r4, r6]
  3c1db0:	e5933010 	ldr	r3, [r3, #16]
  3c1db4:	e5933008 	ldr	r3, [r3, #8]
  3c1db8:	e3530000 	cmp	r3, #0	; 0x0
  3c1dbc:	daffff17 	ble	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1dc0:	e3a07000 	mov	r7, #0	; 0x0
  3c1dc4:	e1a00008 	mov	r0, r8
  3c1dc8:	e2877001 	add	r7, r7, #1	; 0x1
  3c1dcc:	ebff39af 	bl	390490 <_ZN5Skill12UpgradeSkillEv>
  3c1dd0:	e7943006 	ldr	r3, [r4, r6]
  3c1dd4:	e5933010 	ldr	r3, [r3, #16]
  3c1dd8:	e5933008 	ldr	r3, [r3, #8]
  3c1ddc:	e1530007 	cmp	r3, r7
  3c1de0:	cafffff7 	bgt	3c1dc4 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x560>
  3c1de4:	eaffff0d 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1de8:	e59f329c 	ldr	r3, [pc, #668]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1dec:	e59f62a0 	ldr	r6, [pc, #672]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1df0:	e7947003 	ldr	r7, [r4, r3]
  3c1df4:	e5970000 	ldr	r0, [r7]
  3c1df8:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  3c1dfc:	eb041de6 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  3c1e00:	e5978000 	ldr	r8, [r7]
  3c1e04:	e59f12ac 	ldr	r1, [pc, #684]	; 3c20b8 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x854>
  3c1e08:	e28d7050 	add	r7, sp, #80	; 0x50
  3c1e0c:	e2477008 	sub	r7, r7, #8	; 0x8
  3c1e10:	e28d2060 	add	r2, sp, #96	; 0x60
  3c1e14:	e2422008 	sub	r2, r2, #8	; 0x8
  3c1e18:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  3c1e1c:	e08f1001 	add	r1, pc, r1
  3c1e20:	e1a00007 	mov	r0, r7
  3c1e24:	eb00cc87 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3c1e28:	e1a00008 	mov	r0, r8
  3c1e2c:	e1a01007 	mov	r1, r7
  3c1e30:	eb041de6 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1e34:	e1a08000 	mov	r8, r0
  3c1e38:	e1a00007 	mov	r0, r7
  3c1e3c:	eb00ccb0 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  3c1e40:	e7943006 	ldr	r3, [r4, r6]
  3c1e44:	e5933010 	ldr	r3, [r3, #16]
  3c1e48:	e5933000 	ldr	r3, [r3]
  3c1e4c:	e3530000 	cmp	r3, #0	; 0x0
  3c1e50:	dafffef2 	ble	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1e54:	e3a07000 	mov	r7, #0	; 0x0
  3c1e58:	e1a00008 	mov	r0, r8
  3c1e5c:	e2877001 	add	r7, r7, #1	; 0x1
  3c1e60:	ebff398a 	bl	390490 <_ZN5Skill12UpgradeSkillEv>
  3c1e64:	e7943006 	ldr	r3, [r4, r6]
  3c1e68:	e5933010 	ldr	r3, [r3, #16]
  3c1e6c:	e5933000 	ldr	r3, [r3]
  3c1e70:	e1530007 	cmp	r3, r7
  3c1e74:	cafffff7 	bgt	3c1e58 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x5f4>
  3c1e78:	eafffee8 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1e7c:	eb027c06 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1e80:	e59f3204 	ldr	r3, [pc, #516]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1e84:	e3a07000 	mov	r7, #0	; 0x0
  3c1e88:	e3a01001 	mov	r1, #1	; 0x1
  3c1e8c:	e7946003 	ldr	r6, [r4, r3]
  3c1e90:	e5903004 	ldr	r3, [r0, #4]
  3c1e94:	e5837038 	str	r7, [r3, #56]
  3c1e98:	e5963000 	ldr	r3, [r6]
  3c1e9c:	e1a00003 	mov	r0, r3
  3c1ea0:	e5933000 	ldr	r3, [r3]
  3c1ea4:	e1a0e00f 	mov	lr, pc
  3c1ea8:	e593f120 	ldr	pc, [r3, #288]
  3c1eac:	e5960000 	ldr	r0, [r6]
  3c1eb0:	e1a01007 	mov	r1, r7
  3c1eb4:	eb03bf7f 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  3c1eb8:	e5960000 	ldr	r0, [r6]
  3c1ebc:	e1a02007 	mov	r2, r7
  3c1ec0:	e3e01000 	mvn	r1, #0	; 0x0
  3c1ec4:	eb03d698 	bl	4b792c <_ZN6Player8setLevelEib>
  3c1ec8:	e5963000 	ldr	r3, [r6]
  3c1ecc:	e1a01007 	mov	r1, r7
  3c1ed0:	e3e02000 	mvn	r2, #0	; 0x0
  3c1ed4:	e5832680 	str	r2, [r3, #1664]
  3c1ed8:	e5960000 	ldr	r0, [r6]
  3c1edc:	eb03d713 	bl	4b7b30 <_ZN6Player19setOldLevelProgressEi>
  3c1ee0:	e5960000 	ldr	r0, [r6]
  3c1ee4:	e1a01007 	mov	r1, r7
  3c1ee8:	eb03d70e 	bl	4b7b28 <_ZN6Player19setNewLevelProgressEi>
  3c1eec:	eafffecb 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1ef0:	e59f3194 	ldr	r3, [pc, #404]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1ef4:	e28d7040 	add	r7, sp, #64	; 0x40
  3c1ef8:	e59f11bc 	ldr	r1, [pc, #444]	; 3c20bc <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x858>
  3c1efc:	e2477004 	sub	r7, r7, #4	; 0x4
  3c1f00:	e28d2050 	add	r2, sp, #80	; 0x50
  3c1f04:	e1a00007 	mov	r0, r7
  3c1f08:	e7943003 	ldr	r3, [r4, r3]
  3c1f0c:	e2422004 	sub	r2, r2, #4	; 0x4
  3c1f10:	e08f1001 	add	r1, pc, r1
  3c1f14:	e59f6178 	ldr	r6, [pc, #376]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1f18:	e5938000 	ldr	r8, [r3]
  3c1f1c:	eb00cc49 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3c1f20:	e1a01007 	mov	r1, r7
  3c1f24:	e2888eb1 	add	r8, r8, #2832	; 0xb10
  3c1f28:	e1a00008 	mov	r0, r8
  3c1f2c:	eb041da7 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c1f30:	e1a08000 	mov	r8, r0
  3c1f34:	e1a00007 	mov	r0, r7
  3c1f38:	eb00cc71 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  3c1f3c:	e7943006 	ldr	r3, [r4, r6]
  3c1f40:	e5933010 	ldr	r3, [r3, #16]
  3c1f44:	e593300c 	ldr	r3, [r3, #12]
  3c1f48:	e3530000 	cmp	r3, #0	; 0x0
  3c1f4c:	dafffeb3 	ble	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1f50:	e3a07000 	mov	r7, #0	; 0x0
  3c1f54:	e1a00008 	mov	r0, r8
  3c1f58:	e2877001 	add	r7, r7, #1	; 0x1
  3c1f5c:	ebff394b 	bl	390490 <_ZN5Skill12UpgradeSkillEv>
  3c1f60:	e7943006 	ldr	r3, [r4, r6]
  3c1f64:	e5933010 	ldr	r3, [r3, #16]
  3c1f68:	e593300c 	ldr	r3, [r3, #12]
  3c1f6c:	e1530007 	cmp	r3, r7
  3c1f70:	cafffff7 	bgt	3c1f54 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x6f0>
  3c1f74:	eafffea9 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1f78:	eb027bc7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1f7c:	eb0286a7 	bl	463a20 <_ZN12StoryManager15LockAllShopItemEv>
  3c1f80:	e59f3104 	ldr	r3, [pc, #260]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c1f84:	e7942003 	ldr	r2, [r4, r3]
  3c1f88:	e59f3104 	ldr	r3, [pc, #260]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1f8c:	e5920000 	ldr	r0, [r2]
  3c1f90:	e7943003 	ldr	r3, [r4, r3]
  3c1f94:	e5931004 	ldr	r1, [r3, #4]
  3c1f98:	eb03cc72 	bl	4b5168 <_ZN6Player7setCashEi>
  3c1f9c:	eafffe9f 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1fa0:	eb01bcc7 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  3c1fa4:	e1a06000 	mov	r6, r0
  3c1fa8:	e5900000 	ldr	r0, [r0]
  3c1fac:	eb01b965 	bl	430548 <_ZN3GPS5cleanEv>
  3c1fb0:	e1a00006 	mov	r0, r6
  3c1fb4:	e5963044 	ldr	r3, [r6, #68]
  3c1fb8:	e5863048 	str	r3, [r6, #72]
  3c1fbc:	eb01bd4b 	bl	4314f0 <_ZN10GPSManager17disableMissionGPSEv>
  3c1fc0:	e1a00006 	mov	r0, r6
  3c1fc4:	eb01bcec 	bl	43137c <_ZN10GPSManager16disableManualGPSEv>
  3c1fc8:	eafffe94 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1fcc:	eb027bb2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1fd0:	eb028692 	bl	463a20 <_ZN12StoryManager15LockAllShopItemEv>
  3c1fd4:	eb027bb0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1fd8:	eb0286a0 	bl	463a60 <_ZN12StoryManager19ThrowOutAllShopItemEv>
  3c1fdc:	eafffe8f 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c1fe0:	eb027bad 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1fe4:	eb028695 	bl	463a40 <_ZN12StoryManager18UnequipAllShopItemEv>
  3c1fe8:	eb027bab 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c1fec:	e59f30a0 	ldr	r3, [pc, #160]	; 3c2094 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x830>
  3c1ff0:	e7946003 	ldr	r6, [r4, r3]
  3c1ff4:	e5961008 	ldr	r1, [r6, #8]
  3c1ff8:	eb028732 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  3c1ffc:	eb027ba6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c2000:	e596100c 	ldr	r1, [r6, #12]
  3c2004:	eb02872f 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  3c2008:	eafffe84 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c200c:	e59f3078 	ldr	r3, [pc, #120]	; 3c208c <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x828>
  3c2010:	e7946003 	ldr	r6, [r4, r3]
  3c2014:	e5963000 	ldr	r3, [r6]
  3c2018:	e1a00003 	mov	r0, r3
  3c201c:	e5933000 	ldr	r3, [r3]
  3c2020:	e1a0e00f 	mov	lr, pc
  3c2024:	e593f0c8 	ldr	pc, [r3, #200]
  3c2028:	e5963000 	ldr	r3, [r6]
  3c202c:	e3a01001 	mov	r1, #1	; 0x1
  3c2030:	e1a00003 	mov	r0, r3
  3c2034:	e5933000 	ldr	r3, [r3]
  3c2038:	e1a0e00f 	mov	lr, pc
  3c203c:	e593f0dc 	ldr	pc, [r3, #220]
  3c2040:	e59f2058 	ldr	r2, [pc, #88]	; 3c20a0 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x83c>
  3c2044:	e3073af4 	movw	r3, #31476	; 0x7af4
  3c2048:	e3403001 	movt	r3, #1	; 0x1
  3c204c:	e7942002 	ldr	r2, [r4, r2]
  3c2050:	e5922000 	ldr	r2, [r2]
  3c2054:	e7920003 	ldr	r0, [r2, r3]
  3c2058:	eb01f108 	bl	43e480 <_ZN15CControlManager4exitEv>
  3c205c:	eb04fd50 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c2060:	e3a01000 	mov	r1, #0	; 0x0
  3c2064:	eb050093 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  3c2068:	eafffe6c 	b	3c1a20 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv+0x1bc>
  3c206c:	ebfeba6e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c2070:	00ac3c30 	.word	0x00ac3c30
  3c2074:	00004038 	.word	0x00004038
  3c2078:	00ac8ab8 	.word	0x00ac8ab8
  3c207c:	0096be18 	.word	0x0096be18
  3c2080:	0096bdc0 	.word	0x0096bdc0
  3c2084:	00968adc 	.word	0x00968adc
  3c2088:	00001f0c 	.word	0x00001f0c
  3c208c:	00003748 	.word	0x00003748
  3c2090:	0096bc8c 	.word	0x0096bc8c
  3c2094:	0000324c 	.word	0x0000324c
  3c2098:	00003600 	.word	0x00003600
  3c209c:	0096b70c 	.word	0x0096b70c
  3c20a0:	000047e0 	.word	0x000047e0
  3c20a4:	00003ca0 	.word	0x00003ca0
  3c20a8:	000013d0 	.word	0x000013d0
  3c20ac:	0096ba54 	.word	0x0096ba54
  3c20b0:	00003058 	.word	0x00003058
  3c20b4:	0096b980 	.word	0x0096b980
  3c20b8:	0096b8d4 	.word	0x0096b8d4
  3c20bc:	0096b7fc 	.word	0x0096b7fc
