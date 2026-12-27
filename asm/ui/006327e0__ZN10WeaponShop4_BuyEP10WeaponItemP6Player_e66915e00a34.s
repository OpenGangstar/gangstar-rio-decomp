/* _ZN10WeaponShop4_BuyEP10WeaponItemP6Player
 * WeaponShop::_Buy(WeaponItem*, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29223
 * Address: 0x006327e0  Size: 0x7b4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29223
 * Status: analysis listing
 */

006327e0 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player>:
  6327e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6327e4:	e59f4780 	ldr	r4, [pc, #1920]	; 632f6c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x78c>
  6327e8:	e59fa780 	ldr	sl, [pc, #1920]	; 632f70 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x790>
  6327ec:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  6327f0:	e08f4004 	add	r4, pc, r4
  6327f4:	e1a05001 	mov	r5, r1
  6327f8:	e1a06002 	mov	r6, r2
  6327fc:	e794700a 	ldr	r7, [r4, sl]
  632800:	e5973000 	ldr	r3, [r7]
  632804:	e3130001 	tst	r3, #1	; 0x1
  632808:	0a000051 	beq	632954 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x174>
  63280c:	e59f8760 	ldr	r8, [pc, #1888]	; 632f74 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x794>
  632810:	e5951048 	ldr	r1, [r5, #72]
  632814:	e7940008 	ldr	r0, [r4, r8]
  632818:	ebf86a92 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  63281c:	e5953000 	ldr	r3, [r5]
  632820:	e1a00005 	mov	r0, r5
  632824:	e1a01006 	mov	r1, r6
  632828:	e1a0e00f 	mov	lr, pc
  63282c:	e593f000 	ldr	pc, [r3]
  632830:	e3500000 	cmp	r0, #0	; 0x0
  632834:	1a000042 	bne	632944 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x164>
  632838:	e1a00006 	mov	r0, r6
  63283c:	ebfa0abc 	bl	4b5334 <_ZN6Player7getCashEv>
  632840:	e5957008 	ldr	r7, [r5, #8]
  632844:	e5959018 	ldr	r9, [r5, #24]
  632848:	e1500007 	cmp	r0, r7
  63284c:	aa000002 	bge	63285c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7c>
  632850:	e5d63c0c 	ldrb	r3, [r6, #3084]
  632854:	e3530000 	cmp	r3, #0	; 0x0
  632858:	0a000039 	beq	632944 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x164>
  63285c:	e1a00006 	mov	r0, r6
  632860:	e1a01007 	mov	r1, r7
  632864:	ebfa0a73 	bl	4b5238 <_ZN6Player7subCashEi>
  632868:	e794a00a 	ldr	sl, [r4, sl]
  63286c:	e59a3000 	ldr	r3, [sl]
  632870:	e3130001 	tst	r3, #1	; 0x1
  632874:	0a00007b 	beq	632a68 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x288>
  632878:	e5961700 	ldr	r1, [r6, #1792]
  63287c:	e595b048 	ldr	fp, [r5, #72]
  632880:	e7948008 	ldr	r8, [r4, r8]
  632884:	e58d1014 	str	r1, [sp, #20]
  632888:	e1a0100b 	mov	r1, fp
  63288c:	e1a00008 	mov	r0, r8
  632890:	e595a038 	ldr	sl, [r5, #56]
  632894:	ebf86a73 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  632898:	e595c040 	ldr	ip, [r5, #64]
  63289c:	e3700001 	cmn	r0, #1	; 0x1
  6328a0:	0a00003c 	beq	632998 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x1b8>
  6328a4:	e1a02000 	mov	r2, r0
  6328a8:	e59d1014 	ldr	r1, [sp, #20]
  6328ac:	e3a03001 	mov	r3, #1	; 0x1
  6328b0:	e1a00008 	mov	r0, r8
  6328b4:	ebf86c36 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  6328b8:	e1a01006 	mov	r1, r6
  6328bc:	e5953000 	ldr	r3, [r5]
  6328c0:	e1a00005 	mov	r0, r5
  6328c4:	e3a02001 	mov	r2, #1	; 0x1
  6328c8:	e1a0e00f 	mov	lr, pc
  6328cc:	e593f004 	ldr	pc, [r3, #4]
  6328d0:	e2506000 	subs	r6, r0, #0	; 0x0
  6328d4:	0a00001b 	beq	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  6328d8:	e5953048 	ldr	r3, [r5, #72]
  6328dc:	e35300ae 	cmp	r3, #174	; 0xae
  6328e0:	0a0000d1 	beq	632c2c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x44c>
  6328e4:	e3002207 	movw	r2, #519	; 0x207
  6328e8:	e1530002 	cmp	r3, r2
  6328ec:	0a0000ce 	beq	632c2c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x44c>
  6328f0:	e300218e 	movw	r2, #398	; 0x18e
  6328f4:	e1530002 	cmp	r3, r2
  6328f8:	13028332 	movwne	r8, #9010	; 0x2332
  6328fc:	0a0000ca 	beq	632c2c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x44c>
  632900:	eb17f8c6 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632904:	e59f366c 	ldr	r3, [pc, #1644]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632908:	e7943003 	ldr	r3, [r4, r3]
  63290c:	e5933000 	ldr	r3, [r3]
  632910:	e593467c 	ldr	r4, [r3, #1660]
  632914:	e2844001 	add	r4, r4, #1	; 0x1
  632918:	e1a05000 	mov	r5, r0
  63291c:	e1a00003 	mov	r0, r3
  632920:	ebfa0a83 	bl	4b5334 <_ZN6Player7getCashEv>
  632924:	e1a02008 	mov	r2, r8
  632928:	e1a03009 	mov	r3, r9
  63292c:	e30213d7 	movw	r1, #9175	; 0x23d7
  632930:	e88d0090 	stm	sp, {r4, r7}
  632934:	e58d0008 	str	r0, [sp, #8]
  632938:	e1a00005 	mov	r0, r5
  63293c:	eb0009c7 	bl	635060 <_ZN4ShopD0Ev+0x1e8>
  632940:	ea000000 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632944:	e3a06000 	mov	r6, #0	; 0x0
  632948:	e1a00006 	mov	r0, r6
  63294c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  632950:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  632954:	e1a00007 	mov	r0, r7
  632958:	ebf4f956 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  63295c:	e3500000 	cmp	r0, #0	; 0x0
  632960:	0affffa9 	beq	63280c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x2c>
  632964:	e59f8608 	ldr	r8, [pc, #1544]	; 632f74 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x794>
  632968:	e7949008 	ldr	r9, [r4, r8]
  63296c:	e1a00009 	mov	r0, r9
  632970:	ebf861a3 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  632974:	e1a00007 	mov	r0, r7
  632978:	ebf4f9fc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  63297c:	e59f35f8 	ldr	r3, [pc, #1528]	; 632f7c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x79c>
  632980:	e1a00009 	mov	r0, r9
  632984:	e7941003 	ldr	r1, [r4, r3]
  632988:	e59f35f0 	ldr	r3, [pc, #1520]	; 632f80 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7a0>
  63298c:	e7942003 	ldr	r2, [r4, r3]
  632990:	ebf4f822 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  632994:	eaffff9d 	b	632810 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x30>
  632998:	e37a0001 	cmn	sl, #1	; 0x1
  63299c:	0a000041 	beq	632aa8 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x2c8>
  6329a0:	e1a0200c 	mov	r2, ip
  6329a4:	e59d3014 	ldr	r3, [sp, #20]
  6329a8:	e1a00008 	mov	r0, r8
  6329ac:	e1a0100a 	mov	r1, sl
  6329b0:	ebf86ca2 	bl	44dc40 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos>
  6329b4:	e1a00008 	mov	r0, r8
  6329b8:	e1a0100a 	mov	r1, sl
  6329bc:	ebf86ab9 	bl	44d4a8 <_ZN13WeaponManager25getWeaponTypeFromAmmoTypeEi>
  6329c0:	e3700001 	cmn	r0, #1	; 0x1
  6329c4:	e1a05000 	mov	r5, r0
  6329c8:	0a000014 	beq	632a20 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x240>
  6329cc:	e1a00008 	mov	r0, r8
  6329d0:	e59d2014 	ldr	r2, [sp, #20]
  6329d4:	e1a01005 	mov	r1, r5
  6329d8:	ebf865a2 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  6329dc:	e2508000 	subs	r8, r0, #0	; 0x0
  6329e0:	0a00000e 	beq	632a20 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x240>
  6329e4:	ebf85cf3 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  6329e8:	e3500000 	cmp	r0, #0	; 0x0
  6329ec:	1a00000b 	bne	632a20 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x240>
  6329f0:	e5983050 	ldr	r3, [r8, #80]
  6329f4:	e3002146 	movw	r2, #326	; 0x146
  6329f8:	e1530002 	cmp	r3, r2
  6329fc:	0a0000b4 	beq	632cd4 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4f4>
  632a00:	e3530f43 	cmp	r3, #268	; 0x10c
  632a04:	0a0000b2 	beq	632cd4 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4f4>
  632a08:	e35300f8 	cmp	r3, #248	; 0xf8
  632a0c:	0a0000b0 	beq	632cd4 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4f4>
  632a10:	e1a00006 	mov	r0, r6
  632a14:	e1a01005 	mov	r1, r5
  632a18:	e3a02001 	mov	r2, #1	; 0x1
  632a1c:	ebfa0667 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  632a20:	eb17f87e 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632a24:	e59f354c 	ldr	r3, [pc, #1356]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632a28:	e3a06001 	mov	r6, #1	; 0x1
  632a2c:	e7943003 	ldr	r3, [r4, r3]
  632a30:	e5933000 	ldr	r3, [r3]
  632a34:	e593467c 	ldr	r4, [r3, #1660]
  632a38:	e0844006 	add	r4, r4, r6
  632a3c:	e1a05000 	mov	r5, r0
  632a40:	e1a00003 	mov	r0, r3
  632a44:	ebfa0a3a 	bl	4b5334 <_ZN6Player7getCashEv>
  632a48:	e1a02009 	mov	r2, r9
  632a4c:	e1a03004 	mov	r3, r4
  632a50:	e3021333 	movw	r1, #9011	; 0x2333
  632a54:	e58d7000 	str	r7, [sp]
  632a58:	e58d0004 	str	r0, [sp, #4]
  632a5c:	e1a00005 	mov	r0, r5
  632a60:	eb000954 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632a64:	eaffffb7 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632a68:	e1a0000a 	mov	r0, sl
  632a6c:	ebf4f911 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  632a70:	e3500000 	cmp	r0, #0	; 0x0
  632a74:	0affff7f 	beq	632878 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x98>
  632a78:	e794b008 	ldr	fp, [r4, r8]
  632a7c:	e1a0000b 	mov	r0, fp
  632a80:	ebf8615f 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  632a84:	e1a0000a 	mov	r0, sl
  632a88:	ebf4f9b8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  632a8c:	e59f34e8 	ldr	r3, [pc, #1256]	; 632f7c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x79c>
  632a90:	e1a0000b 	mov	r0, fp
  632a94:	e7941003 	ldr	r1, [r4, r3]
  632a98:	e59f34e0 	ldr	r3, [pc, #1248]	; 632f80 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7a0>
  632a9c:	e7942003 	ldr	r2, [r4, r3]
  632aa0:	ebf4f7de 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  632aa4:	eaffff73 	b	632878 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x98>
  632aa8:	e35b0011 	cmp	fp, #17	; 0x11
  632aac:	135b0013 	cmpne	fp, #19	; 0x13
  632ab0:	0a00005f 	beq	632c34 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x454>
  632ab4:	e35b0012 	cmp	fp, #18	; 0x12
  632ab8:	0a00005d 	beq	632c34 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x454>
  632abc:	e3003111 	movw	r3, #273	; 0x111
  632ac0:	e15b0003 	cmp	fp, r3
  632ac4:	0a000087 	beq	632ce8 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x508>
  632ac8:	e35b0035 	cmp	fp, #53	; 0x35
  632acc:	0a0000bd 	beq	632dc8 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x5e8>
  632ad0:	e35b00b5 	cmp	fp, #181	; 0xb5
  632ad4:	0a0000d4 	beq	632e2c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x64c>
  632ad8:	e300320a 	movw	r3, #522	; 0x20a
  632adc:	e15b0003 	cmp	fp, r3
  632ae0:	0a0000ea 	beq	632e90 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x6b0>
  632ae4:	e35b0e15 	cmp	fp, #336	; 0x150
  632ae8:	0a000101 	beq	632ef4 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x714>
  632aec:	e35b0f51 	cmp	fp, #324	; 0x144
  632af0:	1affff93 	bne	632944 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x164>
  632af4:	e58dc010 	str	ip, [sp, #16]
  632af8:	ebf8b8e7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  632afc:	e5905004 	ldr	r5, [r0, #4]
  632b00:	eb17f846 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632b04:	e59f346c 	ldr	r3, [pc, #1132]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632b08:	e7943003 	ldr	r3, [r4, r3]
  632b0c:	e5933000 	ldr	r3, [r3]
  632b10:	e593467c 	ldr	r4, [r3, #1660]
  632b14:	e2844001 	add	r4, r4, #1	; 0x1
  632b18:	e1a06000 	mov	r6, r0
  632b1c:	e1a00003 	mov	r0, r3
  632b20:	ebfa0a03 	bl	4b5334 <_ZN6Player7getCashEv>
  632b24:	e1a03004 	mov	r3, r4
  632b28:	e1a02009 	mov	r2, r9
  632b2c:	e3021334 	movw	r1, #9012	; 0x2334
  632b30:	e58d7000 	str	r7, [sp]
  632b34:	e58d0004 	str	r0, [sp, #4]
  632b38:	e1a00006 	mov	r0, r6
  632b3c:	eb00091d 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632b40:	e5954004 	ldr	r4, [r5, #4]
  632b44:	e5950008 	ldr	r0, [r5, #8]
  632b48:	e1a01004 	mov	r1, r4
  632b4c:	ebf53a77 	bl	381530 <__aeabi_idiv>
  632b50:	e1a01004 	mov	r1, r4
  632b54:	e1a07000 	mov	r7, r0
  632b58:	e595000c 	ldr	r0, [r5, #12]
  632b5c:	ebf53a73 	bl	381530 <__aeabi_idiv>
  632b60:	e1a01004 	mov	r1, r4
  632b64:	e1a06000 	mov	r6, r0
  632b68:	e5950010 	ldr	r0, [r5, #16]
  632b6c:	ebf53a6f 	bl	381530 <__aeabi_idiv>
  632b70:	e595302c 	ldr	r3, [r5, #44]
  632b74:	e59dc010 	ldr	ip, [sp, #16]
  632b78:	e1570003 	cmp	r7, r3
  632b7c:	e5953034 	ldr	r3, [r5, #52]
  632b80:	1585702c 	strne	r7, [r5, #44]
  632b84:	e1560003 	cmp	r6, r3
  632b88:	e5953038 	ldr	r3, [r5, #56]
  632b8c:	15856034 	strne	r6, [r5, #52]
  632b90:	e3a06000 	mov	r6, #0	; 0x0
  632b94:	e59fe3e8 	ldr	lr, [pc, #1000]	; 632f84 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7a4>
  632b98:	e08fe00e 	add	lr, pc, lr
  632b9c:	e1500003 	cmp	r0, r3
  632ba0:	15850038 	strne	r0, [r5, #56]
  632ba4:	11a03000 	movne	r3, r0
  632ba8:	e08c3003 	add	r3, ip, r3
  632bac:	e5853038 	str	r3, [r5, #56]
  632bb0:	e3530063 	cmp	r3, #99	; 0x63
  632bb4:	e28dc01c 	add	ip, sp, #28	; 0x1c
  632bb8:	c3a03063 	movgt	r3, #99	; 0x63
  632bbc:	c5853038 	strgt	r3, [r5, #56]
  632bc0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  632bc4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  632bc8:	e89e0007 	ldm	lr, {r0, r1, r2}
  632bcc:	e88c0007 	stm	ip, {r0, r1, r2}
  632bd0:	ebf4fa44 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  632bd4:	e3023493 	movw	r3, #9363	; 0x2493
  632bd8:	e3493249 	movt	r3, #37449	; 0x9249
  632bdc:	e595202c 	ldr	r2, [r5, #44]
  632be0:	e595c034 	ldr	ip, [r5, #52]
  632be4:	e0c31093 	smull	r1, r3, r3, r0
  632be8:	e1a04fc0 	asr	r4, r0, #31
  632bec:	e5951038 	ldr	r1, [r5, #56]
  632bf0:	e0833000 	add	r3, r3, r0
  632bf4:	e0643143 	rsb	r3, r4, r3, asr #2
  632bf8:	e0633183 	rsb	r3, r3, r3, lsl #3
  632bfc:	e0633000 	rsb	r3, r3, r0
  632c00:	e28d0038 	add	r0, sp, #56	; 0x38
  632c04:	e0803103 	add	r3, r0, r3, lsl #2
  632c08:	e513301c 	ldr	r3, [r3, #-28]
  632c0c:	e0010391 	mul	r1, r1, r3
  632c10:	e5853004 	str	r3, [r5, #4]
  632c14:	e0020392 	mul	r2, r2, r3
  632c18:	e003039c 	mul	r3, ip, r3
  632c1c:	e5851010 	str	r1, [r5, #16]
  632c20:	e5852008 	str	r2, [r5, #8]
  632c24:	e585300c 	str	r3, [r5, #12]
  632c28:	eaffff46 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632c2c:	e30d8779 	movw	r8, #55161	; 0xd779
  632c30:	eaffff32 	b	632900 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x120>
  632c34:	e1a0100c 	mov	r1, ip
  632c38:	e1a00006 	mov	r0, r6
  632c3c:	e596a8a0 	ldr	sl, [r6, #2208]
  632c40:	e596b60c 	ldr	fp, [r6, #1548]
  632c44:	ebfa0a1f 	bl	4b54c8 <_ZN6Player8setArmorEi>
  632c48:	e595303c 	ldr	r3, [r5, #60]
  632c4c:	e59f5324 	ldr	r5, [pc, #804]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632c50:	e586360c 	str	r3, [r6, #1548]
  632c54:	eb17f7f1 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632c58:	e7943005 	ldr	r3, [r4, r5]
  632c5c:	e5933000 	ldr	r3, [r3]
  632c60:	e1a08000 	mov	r8, r0
  632c64:	e1a00003 	mov	r0, r3
  632c68:	e593367c 	ldr	r3, [r3, #1660]
  632c6c:	e2833001 	add	r3, r3, #1	; 0x1
  632c70:	e58d3010 	str	r3, [sp, #16]
  632c74:	ebfa09ae 	bl	4b5334 <_ZN6Player7getCashEv>
  632c78:	e59d3010 	ldr	r3, [sp, #16]
  632c7c:	e3021332 	movw	r1, #9010	; 0x2332
  632c80:	e1a02009 	mov	r2, r9
  632c84:	e58d7000 	str	r7, [sp]
  632c88:	e58d0004 	str	r0, [sp, #4]
  632c8c:	e1a00008 	mov	r0, r8
  632c90:	eb0008c8 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632c94:	e35a0000 	cmp	sl, #0	; 0x0
  632c98:	1a000008 	bne	632cc0 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4e0>
  632c9c:	eb17f7df 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632ca0:	e7943005 	ldr	r3, [r4, r5]
  632ca4:	e3a06001 	mov	r6, #1	; 0x1
  632ca8:	e1a01009 	mov	r1, r9
  632cac:	e5933000 	ldr	r3, [r3]
  632cb0:	e593267c 	ldr	r2, [r3, #1660]
  632cb4:	e0822006 	add	r2, r2, r6
  632cb8:	eb0008dc 	bl	635030 <_ZN4ShopD0Ev+0x1b8>
  632cbc:	eaffff21 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632cc0:	e596360c 	ldr	r3, [r6, #1548]
  632cc4:	e15b0003 	cmp	fp, r3
  632cc8:	bafffff3 	blt	632c9c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4bc>
  632ccc:	e3a06001 	mov	r6, #1	; 0x1
  632cd0:	eaffff1c 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632cd4:	e1a00006 	mov	r0, r6
  632cd8:	e1a01005 	mov	r1, r5
  632cdc:	e3a02000 	mov	r2, #0	; 0x0
  632ce0:	ebfa05b6 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  632ce4:	eaffff4d 	b	632a20 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x240>
  632ce8:	e5960b54 	ldr	r0, [r6, #2900]
  632cec:	ebf95021 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  632cf0:	e59f3290 	ldr	r3, [pc, #656]	; 632f88 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7a8>
  632cf4:	e7948003 	ldr	r8, [r4, r3]
  632cf8:	e5983000 	ldr	r3, [r8]
  632cfc:	e3130001 	tst	r3, #1	; 0x1
  632d00:	0a00001f 	beq	632d84 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x5a4>
  632d04:	e59f5280 	ldr	r5, [pc, #640]	; 632f8c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7ac>
  632d08:	e7940005 	ldr	r0, [r4, r5]
  632d0c:	e3a01000 	mov	r1, #0	; 0x0
  632d10:	ebf7c6a1 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  632d14:	eb17f7c1 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632d18:	e59f3258 	ldr	r3, [pc, #600]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632d1c:	e7944003 	ldr	r4, [r4, r3]
  632d20:	e5943000 	ldr	r3, [r4]
  632d24:	e593867c 	ldr	r8, [r3, #1660]
  632d28:	e2888001 	add	r8, r8, #1	; 0x1
  632d2c:	e1a05000 	mov	r5, r0
  632d30:	e1a00003 	mov	r0, r3
  632d34:	ebfa097e 	bl	4b5334 <_ZN6Player7getCashEv>
  632d38:	e1a03008 	mov	r3, r8
  632d3c:	e3021332 	movw	r1, #9010	; 0x2332
  632d40:	e1a02009 	mov	r2, r9
  632d44:	e58d7000 	str	r7, [sp]
  632d48:	e58d0004 	str	r0, [sp, #4]
  632d4c:	e1a00005 	mov	r0, r5
  632d50:	eb000898 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632d54:	e5960b54 	ldr	r0, [r6, #2900]
  632d58:	ebf95022 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  632d5c:	e3500001 	cmp	r0, #1	; 0x1
  632d60:	e1a06000 	mov	r6, r0
  632d64:	1affffd8 	bne	632ccc <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4ec>
  632d68:	eb17f7ac 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632d6c:	e5943000 	ldr	r3, [r4]
  632d70:	e1a01009 	mov	r1, r9
  632d74:	e593267c 	ldr	r2, [r3, #1660]
  632d78:	e2822001 	add	r2, r2, #1	; 0x1
  632d7c:	eb0008ab 	bl	635030 <_ZN4ShopD0Ev+0x1b8>
  632d80:	eafffef0 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632d84:	e1a00008 	mov	r0, r8
  632d88:	ebf4f84a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  632d8c:	e3500000 	cmp	r0, #0	; 0x0
  632d90:	0affffdb 	beq	632d04 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x524>
  632d94:	e59f51f0 	ldr	r5, [pc, #496]	; 632f8c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7ac>
  632d98:	e794a005 	ldr	sl, [r4, r5]
  632d9c:	e1a0000a 	mov	r0, sl
  632da0:	ebf7b554 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  632da4:	e1a00008 	mov	r0, r8
  632da8:	ebf4f8f0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  632dac:	e59f31dc 	ldr	r3, [pc, #476]	; 632f90 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7b0>
  632db0:	e1a0000a 	mov	r0, sl
  632db4:	e7941003 	ldr	r1, [r4, r3]
  632db8:	e59f31c0 	ldr	r3, [pc, #448]	; 632f80 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x7a0>
  632dbc:	e7942003 	ldr	r2, [r4, r3]
  632dc0:	ebf4f716 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  632dc4:	eaffffcf 	b	632d08 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x528>
  632dc8:	e5960b58 	ldr	r0, [r6, #2904]
  632dcc:	ebf94fe9 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  632dd0:	eb17f792 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632dd4:	e59f319c 	ldr	r3, [pc, #412]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632dd8:	e7944003 	ldr	r4, [r4, r3]
  632ddc:	e5943000 	ldr	r3, [r4]
  632de0:	e593867c 	ldr	r8, [r3, #1660]
  632de4:	e2888001 	add	r8, r8, #1	; 0x1
  632de8:	e1a05000 	mov	r5, r0
  632dec:	e1a00003 	mov	r0, r3
  632df0:	ebfa094f 	bl	4b5334 <_ZN6Player7getCashEv>
  632df4:	e1a03008 	mov	r3, r8
  632df8:	e30d1779 	movw	r1, #55161	; 0xd779
  632dfc:	e1a02009 	mov	r2, r9
  632e00:	e58d7000 	str	r7, [sp]
  632e04:	e58d0004 	str	r0, [sp, #4]
  632e08:	e1a00005 	mov	r0, r5
  632e0c:	eb000869 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632e10:	e5960b58 	ldr	r0, [r6, #2904]
  632e14:	ebf94ff3 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  632e18:	e3500001 	cmp	r0, #1	; 0x1
  632e1c:	e1a06000 	mov	r6, r0
  632e20:	0affffd0 	beq	632d68 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x588>
  632e24:	e3a06001 	mov	r6, #1	; 0x1
  632e28:	eafffec6 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632e2c:	e5960b60 	ldr	r0, [r6, #2912]
  632e30:	ebf94fd0 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  632e34:	eb17f779 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632e38:	e59f3138 	ldr	r3, [pc, #312]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632e3c:	e7944003 	ldr	r4, [r4, r3]
  632e40:	e5943000 	ldr	r3, [r4]
  632e44:	e593867c 	ldr	r8, [r3, #1660]
  632e48:	e2888001 	add	r8, r8, #1	; 0x1
  632e4c:	e1a05000 	mov	r5, r0
  632e50:	e1a00003 	mov	r0, r3
  632e54:	ebfa0936 	bl	4b5334 <_ZN6Player7getCashEv>
  632e58:	e1a03008 	mov	r3, r8
  632e5c:	e30d1779 	movw	r1, #55161	; 0xd779
  632e60:	e1a02009 	mov	r2, r9
  632e64:	e58d7000 	str	r7, [sp]
  632e68:	e58d0004 	str	r0, [sp, #4]
  632e6c:	e1a00005 	mov	r0, r5
  632e70:	eb000850 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632e74:	e5960b60 	ldr	r0, [r6, #2912]
  632e78:	ebf94fda 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  632e7c:	e3500001 	cmp	r0, #1	; 0x1
  632e80:	e1a06000 	mov	r6, r0
  632e84:	0affffb7 	beq	632d68 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x588>
  632e88:	e3a06001 	mov	r6, #1	; 0x1
  632e8c:	eafffead 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632e90:	e5960b5c 	ldr	r0, [r6, #2908]
  632e94:	ebf94fb7 	bl	486d78 <_ZN14ConsumableItem6addOneEv>
  632e98:	eb17f760 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632e9c:	e59f30d4 	ldr	r3, [pc, #212]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632ea0:	e7944003 	ldr	r4, [r4, r3]
  632ea4:	e5943000 	ldr	r3, [r4]
  632ea8:	e593867c 	ldr	r8, [r3, #1660]
  632eac:	e2888001 	add	r8, r8, #1	; 0x1
  632eb0:	e1a05000 	mov	r5, r0
  632eb4:	e1a00003 	mov	r0, r3
  632eb8:	ebfa091d 	bl	4b5334 <_ZN6Player7getCashEv>
  632ebc:	e1a03008 	mov	r3, r8
  632ec0:	e30d1779 	movw	r1, #55161	; 0xd779
  632ec4:	e1a02009 	mov	r2, r9
  632ec8:	e58d7000 	str	r7, [sp]
  632ecc:	e58d0004 	str	r0, [sp, #4]
  632ed0:	e1a00005 	mov	r0, r5
  632ed4:	eb000837 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632ed8:	e5960b5c 	ldr	r0, [r6, #2908]
  632edc:	ebf94fc1 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  632ee0:	e3500001 	cmp	r0, #1	; 0x1
  632ee4:	e1a06000 	mov	r6, r0
  632ee8:	0affff9e 	beq	632d68 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x588>
  632eec:	e3a06001 	mov	r6, #1	; 0x1
  632ef0:	eafffe94 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632ef4:	e1a00006 	mov	r0, r6
  632ef8:	e59f5078 	ldr	r5, [pc, #120]	; 632f78 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x798>
  632efc:	ebfa0934 	bl	4b53d4 <_ZN6Player6decodeEv>
  632f00:	e5963b3c 	ldr	r3, [r6, #2876]
  632f04:	e1a00006 	mov	r0, r6
  632f08:	e2833001 	add	r3, r3, #1	; 0x1
  632f0c:	e5863b3c 	str	r3, [r6, #2876]
  632f10:	ebfa090c 	bl	4b5348 <_ZN6Player6encodeEv>
  632f14:	eb17f741 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  632f18:	e7943005 	ldr	r3, [r4, r5]
  632f1c:	e5933000 	ldr	r3, [r3]
  632f20:	e593a67c 	ldr	sl, [r3, #1660]
  632f24:	e28aa001 	add	sl, sl, #1	; 0x1
  632f28:	e1a08000 	mov	r8, r0
  632f2c:	e1a00003 	mov	r0, r3
  632f30:	ebfa08ff 	bl	4b5334 <_ZN6Player7getCashEv>
  632f34:	e1a0300a 	mov	r3, sl
  632f38:	e3021332 	movw	r1, #9010	; 0x2332
  632f3c:	e1a02009 	mov	r2, r9
  632f40:	e58d7000 	str	r7, [sp]
  632f44:	e58d0004 	str	r0, [sp, #4]
  632f48:	e1a00008 	mov	r0, r8
  632f4c:	eb000819 	bl	634fb8 <_ZN4ShopD0Ev+0x140>
  632f50:	e1a00006 	mov	r0, r6
  632f54:	ebfa091e 	bl	4b53d4 <_ZN6Player6decodeEv>
  632f58:	e5963b3c 	ldr	r3, [r6, #2876]
  632f5c:	e3530001 	cmp	r3, #1	; 0x1
  632f60:	0affff4d 	beq	632c9c <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x4bc>
  632f64:	e3a06001 	mov	r6, #1	; 0x1
  632f68:	eafffe76 	b	632948 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player+0x168>
  632f6c:	00852cb4 	.word	0x00852cb4
  632f70:	000021d8 	.word	0x000021d8
  632f74:	000020f0 	.word	0x000020f0
  632f78:	00003748 	.word	0x00003748
  632f7c:	00001e00 	.word	0x00001e00
  632f80:	00001838 	.word	0x00001838
  632f84:	00723770 	.word	0x00723770
  632f88:	00002200 	.word	0x00002200
  632f8c:	00002558 	.word	0x00002558
  632f90:	00002714 	.word	0x00002714
