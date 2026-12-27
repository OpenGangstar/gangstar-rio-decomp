/* _ZN6Script11setUpCheatsEv
 * Script::setUpCheats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31438
 * Address: 0x004837c4  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 31438
 * Status: analysis listing
 */

004837c4 <_ZN6Script11setUpCheatsEv>:
  4837c4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4837c8:	e5902004 	ldr	r2, [r0, #4]
  4837cc:	e59f54d4 	ldr	r5, [pc, #1236]	; 483ca8 <_ZN6Script11setUpCheatsEv+0x4e4>
  4837d0:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4837d4:	e3520000 	cmp	r2, #0	; 0x0
  4837d8:	e1a06000 	mov	r6, r0
  4837dc:	e08f5005 	add	r5, pc, r5
  4837e0:	da00000f 	ble	483824 <_ZN6Script11setUpCheatsEv+0x60>
  4837e4:	e3a04000 	mov	r4, #0	; 0x0
  4837e8:	e3008105 	movw	r8, #261	; 0x105
  4837ec:	e5963014 	ldr	r3, [r6, #20]
  4837f0:	e1a07104 	lsl	r7, r4, #2
  4837f4:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4837f8:	e2530000 	subs	r0, r3, #0	; 0x0
  4837fc:	0a000005 	beq	483818 <_ZN6Script11setUpCheatsEv+0x54>
  483800:	e5933000 	ldr	r3, [r3]
  483804:	e1a0e00f 	mov	lr, pc
  483808:	e593f020 	ldr	pc, [r3, #32]
  48380c:	e1500008 	cmp	r0, r8
  483810:	0a0000ef 	beq	483bd4 <_ZN6Script11setUpCheatsEv+0x410>
  483814:	e5962004 	ldr	r2, [r6, #4]
  483818:	e2844001 	add	r4, r4, #1	; 0x1
  48381c:	e1540002 	cmp	r4, r2
  483820:	bafffff1 	blt	4837ec <_ZN6Script11setUpCheatsEv+0x28>
  483824:	e1a00006 	mov	r0, r6
  483828:	ebffffca 	bl	483758 <_ZNK6Script15getMinimumLevelEv>
  48382c:	e2506000 	subs	r6, r0, #0	; 0x0
  483830:	ba0000eb 	blt	483be4 <_ZN6Script11setUpCheatsEv+0x420>
  483834:	e59f9470 	ldr	r9, [pc, #1136]	; 483cac <_ZN6Script11setUpCheatsEv+0x4e8>
  483838:	e7953009 	ldr	r3, [r5, r9]
  48383c:	e5930000 	ldr	r0, [r3]
  483840:	e590367c 	ldr	r3, [r0, #1660]
  483844:	e1560003 	cmp	r6, r3
  483848:	0a00001f 	beq	4838cc <_ZN6Script11setUpCheatsEv+0x108>
  48384c:	e3530000 	cmp	r3, #0	; 0x0
  483850:	da00000c 	ble	483888 <_ZN6Script11setUpCheatsEv+0xc4>
  483854:	e3a04000 	mov	r4, #0	; 0x0
  483858:	ebff758f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  48385c:	e1a01004 	mov	r1, r4
  483860:	ebff800e 	bl	4638a0 <_ZN12StoryManager24LockAllShopItemWithLevelEi>
  483864:	ebff758c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  483868:	e1a01004 	mov	r1, r4
  48386c:	ebff809f 	bl	463af0 <_ZNK12StoryManager26LockAllSafeHousesWithLevelEi>
  483870:	e7953009 	ldr	r3, [r5, r9]
  483874:	e2844001 	add	r4, r4, #1	; 0x1
  483878:	e5930000 	ldr	r0, [r3]
  48387c:	e590367c 	ldr	r3, [r0, #1660]
  483880:	e1540003 	cmp	r4, r3
  483884:	bafffff3 	blt	483858 <_ZN6Script11setUpCheatsEv+0x94>
  483888:	e3a01000 	mov	r1, #0	; 0x0
  48388c:	eb00cf93 	bl	4b76e0 <_ZN6Player13setReputationEi>
  483890:	e7954009 	ldr	r4, [r5, r9]
  483894:	e3a02001 	mov	r2, #1	; 0x1
  483898:	e3a01000 	mov	r1, #0	; 0x0
  48389c:	e5940000 	ldr	r0, [r4]
  4838a0:	eb00d021 	bl	4b792c <_ZN6Player8setLevelEib>
  4838a4:	e5940000 	ldr	r0, [r4]
  4838a8:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4838ac:	eb01173a 	bl	4c959c <_ZN6Skills11ResetSkillsEv>
  4838b0:	e1a01006 	mov	r1, r6
  4838b4:	e5940000 	ldr	r0, [r4]
  4838b8:	eb00cee8 	bl	4b7460 <_ZN6Player12ForceLevelUpEi>
  4838bc:	e5940000 	ldr	r0, [r4]
  4838c0:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4838c4:	eb01198b 	bl	4c9ef8 <_ZN6Skills7LevelUpEv>
  4838c8:	e5940000 	ldr	r0, [r4]
  4838cc:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  4838d0:	eb011983 	bl	4c9ee4 <_ZN6Skills23GetAvailableSkillPointsEv>
  4838d4:	e3500000 	cmp	r0, #0	; 0x0
  4838d8:	e58d0008 	str	r0, [sp, #8]
  4838dc:	0a000085 	beq	483af8 <_ZN6Script11setUpCheatsEv+0x334>
  4838e0:	e28d3044 	add	r3, sp, #68	; 0x44
  4838e4:	e58d3010 	str	r3, [sp, #16]
  4838e8:	e59f33c0 	ldr	r3, [pc, #960]	; 483cb0 <_ZN6Script11setUpCheatsEv+0x4ec>
  4838ec:	e3a04000 	mov	r4, #0	; 0x0
  4838f0:	e3a06008 	mov	r6, #8	; 0x8
  4838f4:	e1a0b005 	mov	fp, r5
  4838f8:	e08f3003 	add	r3, pc, r3
  4838fc:	e58d3018 	str	r3, [sp, #24]
  483900:	e59f33ac 	ldr	r3, [pc, #940]	; 483cb4 <_ZN6Script11setUpCheatsEv+0x4f0>
  483904:	e3a02000 	mov	r2, #0	; 0x0
  483908:	e58d2004 	str	r2, [sp, #4]
  48390c:	e28d2040 	add	r2, sp, #64	; 0x40
  483910:	e08f3003 	add	r3, pc, r3
  483914:	e58d301c 	str	r3, [sp, #28]
  483918:	e59f3398 	ldr	r3, [pc, #920]	; 483cb8 <_ZN6Script11setUpCheatsEv+0x4f4>
  48391c:	e58d200c 	str	r2, [sp, #12]
  483920:	e28d203c 	add	r2, sp, #60	; 0x3c
  483924:	e58d2020 	str	r2, [sp, #32]
  483928:	e7958003 	ldr	r8, [r5, r3]
  48392c:	e59f3388 	ldr	r3, [pc, #904]	; 483cbc <_ZN6Script11setUpCheatsEv+0x4f8>
  483930:	e08f3003 	add	r3, pc, r3
  483934:	e58d3028 	str	r3, [sp, #40]
  483938:	e7953009 	ldr	r3, [r5, r9]
  48393c:	e58d3014 	str	r3, [sp, #20]
  483940:	e59f3378 	ldr	r3, [pc, #888]	; 483cc0 <_ZN6Script11setUpCheatsEv+0x4fc>
  483944:	e08f3003 	add	r3, pc, r3
  483948:	e58d302c 	str	r3, [sp, #44]
  48394c:	e28d3038 	add	r3, sp, #56	; 0x38
  483950:	e58d3024 	str	r3, [sp, #36]
  483954:	e59d2014 	ldr	r2, [sp, #20]
  483958:	e3a00013 	mov	r0, #19	; 0x13
  48395c:	e592a000 	ldr	sl, [r2]
  483960:	ebfc2280 	bl	38c368 <_Z11CustomAllocj>
  483964:	e59d1018 	ldr	r1, [sp, #24]
  483968:	e3a02006 	mov	r2, #6	; 0x6
  48396c:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  483970:	e1a05000 	mov	r5, r0
  483974:	e280700c 	add	r7, r0, #12	; 0xc
  483978:	e5802004 	str	r2, [r0, #4]
  48397c:	e1a00007 	mov	r0, r7
  483980:	e5854008 	str	r4, [r5, #8]
  483984:	ebfbb58a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  483988:	e5854008 	str	r4, [r5, #8]
  48398c:	e3a03006 	mov	r3, #6	; 0x6
  483990:	e5853000 	str	r3, [r5]
  483994:	e5c74006 	strb	r4, [r7, #6]
  483998:	e1a0000a 	mov	r0, sl
  48399c:	e59d1010 	ldr	r1, [sp, #16]
  4839a0:	e58d7044 	str	r7, [sp, #68]
  4839a4:	eb011904 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4839a8:	e59d5044 	ldr	r5, [sp, #68]
  4839ac:	e245500c 	sub	r5, r5, #12	; 0xc
  4839b0:	e1550008 	cmp	r5, r8
  4839b4:	1a0000b2 	bne	483c84 <_ZN6Script11setUpCheatsEv+0x4c0>
  4839b8:	e79b3009 	ldr	r3, [fp, r9]
  4839bc:	e3a00015 	mov	r0, #21	; 0x15
  4839c0:	e593a000 	ldr	sl, [r3]
  4839c4:	ebfc2267 	bl	38c368 <_Z11CustomAllocj>
  4839c8:	e59d101c 	ldr	r1, [sp, #28]
  4839cc:	e1a02006 	mov	r2, r6
  4839d0:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  4839d4:	e1a05000 	mov	r5, r0
  4839d8:	e280700c 	add	r7, r0, #12	; 0xc
  4839dc:	e5806004 	str	r6, [r0, #4]
  4839e0:	e1a00007 	mov	r0, r7
  4839e4:	e5854008 	str	r4, [r5, #8]
  4839e8:	ebfbb571 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4839ec:	e5856000 	str	r6, [r5]
  4839f0:	e5854008 	str	r4, [r5, #8]
  4839f4:	e1a0000a 	mov	r0, sl
  4839f8:	e5c74008 	strb	r4, [r7, #8]
  4839fc:	e59d100c 	ldr	r1, [sp, #12]
  483a00:	e58d7040 	str	r7, [sp, #64]
  483a04:	eb0118ec 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  483a08:	e59d5040 	ldr	r5, [sp, #64]
  483a0c:	e245500c 	sub	r5, r5, #12	; 0xc
  483a10:	e1550008 	cmp	r5, r8
  483a14:	1a000091 	bne	483c60 <_ZN6Script11setUpCheatsEv+0x49c>
  483a18:	e79b3009 	ldr	r3, [fp, r9]
  483a1c:	e3a00014 	mov	r0, #20	; 0x14
  483a20:	e593a000 	ldr	sl, [r3]
  483a24:	ebfc224f 	bl	38c368 <_Z11CustomAllocj>
  483a28:	e59d1028 	ldr	r1, [sp, #40]
  483a2c:	e3a02007 	mov	r2, #7	; 0x7
  483a30:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  483a34:	e1a05000 	mov	r5, r0
  483a38:	e280700c 	add	r7, r0, #12	; 0xc
  483a3c:	e5802004 	str	r2, [r0, #4]
  483a40:	e1a00007 	mov	r0, r7
  483a44:	e5854008 	str	r4, [r5, #8]
  483a48:	ebfbb559 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  483a4c:	e5854008 	str	r4, [r5, #8]
  483a50:	e3a02007 	mov	r2, #7	; 0x7
  483a54:	e5852000 	str	r2, [r5]
  483a58:	e5c74007 	strb	r4, [r7, #7]
  483a5c:	e1a0000a 	mov	r0, sl
  483a60:	e59d1020 	ldr	r1, [sp, #32]
  483a64:	e58d703c 	str	r7, [sp, #60]
  483a68:	eb0118d3 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  483a6c:	e59d503c 	ldr	r5, [sp, #60]
  483a70:	e245500c 	sub	r5, r5, #12	; 0xc
  483a74:	e1550008 	cmp	r5, r8
  483a78:	1a00006f 	bne	483c3c <_ZN6Script11setUpCheatsEv+0x478>
  483a7c:	e79b3009 	ldr	r3, [fp, r9]
  483a80:	e3a00015 	mov	r0, #21	; 0x15
  483a84:	e593a000 	ldr	sl, [r3]
  483a88:	ebfc2236 	bl	38c368 <_Z11CustomAllocj>
  483a8c:	e59d102c 	ldr	r1, [sp, #44]
  483a90:	e1a02006 	mov	r2, r6
  483a94:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  483a98:	e1a05000 	mov	r5, r0
  483a9c:	e280700c 	add	r7, r0, #12	; 0xc
  483aa0:	e5806004 	str	r6, [r0, #4]
  483aa4:	e1a00007 	mov	r0, r7
  483aa8:	e5854008 	str	r4, [r5, #8]
  483aac:	ebfbb540 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  483ab0:	e5856000 	str	r6, [r5]
  483ab4:	e5854008 	str	r4, [r5, #8]
  483ab8:	e1a0000a 	mov	r0, sl
  483abc:	e5c74008 	strb	r4, [r7, #8]
  483ac0:	e59d1024 	ldr	r1, [sp, #36]
  483ac4:	e58d7038 	str	r7, [sp, #56]
  483ac8:	eb0118bb 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  483acc:	e59d5038 	ldr	r5, [sp, #56]
  483ad0:	e245500c 	sub	r5, r5, #12	; 0xc
  483ad4:	e1550008 	cmp	r5, r8
  483ad8:	1a00004e 	bne	483c18 <_ZN6Script11setUpCheatsEv+0x454>
  483adc:	e59d3004 	ldr	r3, [sp, #4]
  483ae0:	e59d2008 	ldr	r2, [sp, #8]
  483ae4:	e2833001 	add	r3, r3, #1	; 0x1
  483ae8:	e58d3004 	str	r3, [sp, #4]
  483aec:	e1520003 	cmp	r2, r3
  483af0:	caffff97 	bgt	483954 <_ZN6Script11setUpCheatsEv+0x190>
  483af4:	e1a0500b 	mov	r5, fp
  483af8:	e59f21b8 	ldr	r2, [pc, #440]	; 483cb8 <_ZN6Script11setUpCheatsEv+0x4f4>
  483afc:	e3a07000 	mov	r7, #0	; 0x0
  483b00:	e59f31bc 	ldr	r3, [pc, #444]	; 483cc4 <_ZN6Script11setUpCheatsEv+0x500>
  483b04:	e1a08007 	mov	r8, r7
  483b08:	e795a009 	ldr	sl, [r5, r9]
  483b0c:	e1a0b005 	mov	fp, r5
  483b10:	e08f3003 	add	r3, pc, r3
  483b14:	e3a09006 	mov	r9, #6	; 0x6
  483b18:	e58d3004 	str	r3, [sp, #4]
  483b1c:	e28d3034 	add	r3, sp, #52	; 0x34
  483b20:	e58d200c 	str	r2, [sp, #12]
  483b24:	e58d3008 	str	r3, [sp, #8]
  483b28:	ea000017 	b	483b8c <_ZN6Script11setUpCheatsEv+0x3c8>
  483b2c:	e59a6000 	ldr	r6, [sl]
  483b30:	ebfc220c 	bl	38c368 <_Z11CustomAllocj>
  483b34:	e59d1004 	ldr	r1, [sp, #4]
  483b38:	e1a02009 	mov	r2, r9
  483b3c:	e2866eb1 	add	r6, r6, #2832	; 0xb10
  483b40:	e1a04000 	mov	r4, r0
  483b44:	e280500c 	add	r5, r0, #12	; 0xc
  483b48:	e5809004 	str	r9, [r0, #4]
  483b4c:	e1a00005 	mov	r0, r5
  483b50:	e5848008 	str	r8, [r4, #8]
  483b54:	ebfbb516 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  483b58:	e5849000 	str	r9, [r4]
  483b5c:	e5848008 	str	r8, [r4, #8]
  483b60:	e1a00006 	mov	r0, r6
  483b64:	e5c58006 	strb	r8, [r5, #6]
  483b68:	e59d1008 	ldr	r1, [sp, #8]
  483b6c:	e58d5034 	str	r5, [sp, #52]
  483b70:	eb011891 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  483b74:	e59d200c 	ldr	r2, [sp, #12]
  483b78:	e59d4034 	ldr	r4, [sp, #52]
  483b7c:	e79b3002 	ldr	r3, [fp, r2]
  483b80:	e244400c 	sub	r4, r4, #12	; 0xc
  483b84:	e1540003 	cmp	r4, r3
  483b88:	1a000019 	bne	483bf4 <_ZN6Script11setUpCheatsEv+0x430>
  483b8c:	e59a0000 	ldr	r0, [sl]
  483b90:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  483b94:	eb0118d2 	bl	4c9ee4 <_ZN6Skills23GetAvailableSkillPointsEv>
  483b98:	e1570000 	cmp	r7, r0
  483b9c:	e3a00013 	mov	r0, #19	; 0x13
  483ba0:	e2877001 	add	r7, r7, #1	; 0x1
  483ba4:	baffffe0 	blt	483b2c <_ZN6Script11setUpCheatsEv+0x368>
  483ba8:	e59a3000 	ldr	r3, [sl]
  483bac:	e3032004 	movw	r2, #12292	; 0x3004
  483bb0:	e1a00003 	mov	r0, r3
  483bb4:	e593167c 	ldr	r1, [r3, #1660]
  483bb8:	e3033003 	movw	r3, #12291	; 0x3003
  483bbc:	e3510000 	cmp	r1, #0	; 0x0
  483bc0:	a1a01002 	movge	r1, r2
  483bc4:	b1a01003 	movlt	r1, r3
  483bc8:	eb03f525 	bl	581064 <_ZN9Character12setNameStrIDEi>
  483bcc:	e28dd04c 	add	sp, sp, #76	; 0x4c
  483bd0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  483bd4:	e5963014 	ldr	r3, [r6, #20]
  483bd8:	e7930007 	ldr	r0, [r3, r7]
  483bdc:	eb064889 	bl	615e08 <_ZN14ScriptCommands7VarWait13setVariableIdEv>
  483be0:	eaffff0b 	b	483814 <_ZN6Script11setUpCheatsEv+0x50>
  483be4:	e59f90c0 	ldr	r9, [pc, #192]	; 483cac <_ZN6Script11setUpCheatsEv+0x4e8>
  483be8:	e7953009 	ldr	r3, [r5, r9]
  483bec:	e5930000 	ldr	r0, [r3]
  483bf0:	eaffff35 	b	4838cc <_ZN6Script11setUpCheatsEv+0x108>
  483bf4:	e3e01000 	mvn	r1, #0	; 0x0
  483bf8:	e2840008 	add	r0, r4, #8	; 0x8
  483bfc:	eb2000b7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  483c00:	e3500000 	cmp	r0, #0	; 0x0
  483c04:	caffffe0 	bgt	483b8c <_ZN6Script11setUpCheatsEv+0x3c8>
  483c08:	e1a00004 	mov	r0, r4
  483c0c:	e1a01008 	mov	r1, r8
  483c10:	ebfc21da 	bl	38c380 <_Z10CustomFreePvi>
  483c14:	eaffffdc 	b	483b8c <_ZN6Script11setUpCheatsEv+0x3c8>
  483c18:	e2850008 	add	r0, r5, #8	; 0x8
  483c1c:	e3e01000 	mvn	r1, #0	; 0x0
  483c20:	eb2000ae 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  483c24:	e3500000 	cmp	r0, #0	; 0x0
  483c28:	caffffab 	bgt	483adc <_ZN6Script11setUpCheatsEv+0x318>
  483c2c:	e1a00005 	mov	r0, r5
  483c30:	e1a01004 	mov	r1, r4
  483c34:	ebfc21d1 	bl	38c380 <_Z10CustomFreePvi>
  483c38:	eaffffa7 	b	483adc <_ZN6Script11setUpCheatsEv+0x318>
  483c3c:	e2850008 	add	r0, r5, #8	; 0x8
  483c40:	e3e01000 	mvn	r1, #0	; 0x0
  483c44:	eb2000a5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  483c48:	e3500000 	cmp	r0, #0	; 0x0
  483c4c:	caffff8a 	bgt	483a7c <_ZN6Script11setUpCheatsEv+0x2b8>
  483c50:	e1a00005 	mov	r0, r5
  483c54:	e1a01004 	mov	r1, r4
  483c58:	ebfc21c8 	bl	38c380 <_Z10CustomFreePvi>
  483c5c:	eaffff86 	b	483a7c <_ZN6Script11setUpCheatsEv+0x2b8>
  483c60:	e2850008 	add	r0, r5, #8	; 0x8
  483c64:	e3e01000 	mvn	r1, #0	; 0x0
  483c68:	eb20009c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  483c6c:	e3500000 	cmp	r0, #0	; 0x0
  483c70:	caffff68 	bgt	483a18 <_ZN6Script11setUpCheatsEv+0x254>
  483c74:	e1a00005 	mov	r0, r5
  483c78:	e1a01004 	mov	r1, r4
  483c7c:	ebfc21bf 	bl	38c380 <_Z10CustomFreePvi>
  483c80:	eaffff64 	b	483a18 <_ZN6Script11setUpCheatsEv+0x254>
  483c84:	e2850008 	add	r0, r5, #8	; 0x8
  483c88:	e3e01000 	mvn	r1, #0	; 0x0
  483c8c:	eb200093 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  483c90:	e3500000 	cmp	r0, #0	; 0x0
  483c94:	caffff47 	bgt	4839b8 <_ZN6Script11setUpCheatsEv+0x1f4>
  483c98:	e1a00005 	mov	r0, r5
  483c9c:	e1a01004 	mov	r1, r4
  483ca0:	ebfc21b6 	bl	38c380 <_Z10CustomFreePvi>
  483ca4:	eaffff43 	b	4839b8 <_ZN6Script11setUpCheatsEv+0x1f4>
  483ca8:	00a01cc8 	.word	0x00a01cc8
  483cac:	00003748 	.word	0x00003748
  483cb0:	008a9df8 	.word	0x008a9df8
  483cb4:	008a9de8 	.word	0x008a9de8
  483cb8:	000041b8 	.word	0x000041b8
  483cbc:	008a9dd4 	.word	0x008a9dd4
  483cc0:	008a9dc8 	.word	0x008a9dc8
  483cc4:	008a9be0 	.word	0x008a9be0
