/* _ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::Load(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 450
 * Address: 0x003e778c  Size: 0x928
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 450
 * Status: analysis listing
 */

003e778c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e778c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e7790:	e24dde6a 	sub	sp, sp, #1696	; 0x6a0
  3e7794:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e7798:	e59f28f8 	ldr	r2, [pc, #2296]	; 3e8098 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90c>
  3e779c:	e28d3fa2 	add	r3, sp, #648	; 0x288
  3e77a0:	e59fc8f4 	ldr	ip, [pc, #2292]	; 3e809c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x910>
  3e77a4:	e243e004 	sub	lr, r3, #4	; 0x4
  3e77a8:	e08f2002 	add	r2, pc, r2
  3e77ac:	e58d2008 	str	r2, [sp, #8]
  3e77b0:	e1a05000 	mov	r5, r0
  3e77b4:	e58de018 	str	lr, [sp, #24]
  3e77b8:	e1a0000e 	mov	r0, lr
  3e77bc:	e59de008 	ldr	lr, [sp, #8]
  3e77c0:	e28d4f9e 	add	r4, sp, #632	; 0x278
  3e77c4:	e58d3014 	str	r3, [sp, #20]
  3e77c8:	e244400c 	sub	r4, r4, #12	; 0xc
  3e77cc:	e58dc01c 	str	ip, [sp, #28]
  3e77d0:	e3a02001 	mov	r2, #1	; 0x1
  3e77d4:	e79e300c 	ldr	r3, [lr, ip]
  3e77d8:	e5933000 	ldr	r3, [r3]
  3e77dc:	e58d36a4 	str	r3, [sp, #1700]
  3e77e0:	e5911000 	ldr	r1, [r1]
  3e77e4:	eb053a93 	bl	536238 <_ZN9ResStreamC1EPKci>
  3e77e8:	e3a02000 	mov	r2, #0	; 0x0
  3e77ec:	e59d1018 	ldr	r1, [sp, #24]
  3e77f0:	e1a00004 	mov	r0, r4
  3e77f4:	eb05369c 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3e77f8:	e3a01004 	mov	r1, #4	; 0x4
  3e77fc:	e1a00004 	mov	r0, r4
  3e7800:	eb0536cd 	bl	53533c <_ZN10DataStream4SkipEi>
  3e7804:	e1a00004 	mov	r0, r4
  3e7808:	eb0536f6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e780c:	e5850060 	str	r0, [r5, #96]
  3e7810:	e1a00004 	mov	r0, r4
  3e7814:	eb0536f3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7818:	e5850064 	str	r0, [r5, #100]
  3e781c:	e1a00004 	mov	r0, r4
  3e7820:	eb0536f0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7824:	e5850068 	str	r0, [r5, #104]
  3e7828:	e1a00004 	mov	r0, r4
  3e782c:	eb0536ed 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7830:	e585006c 	str	r0, [r5, #108]
  3e7834:	e1a00004 	mov	r0, r4
  3e7838:	eb0536ea 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e783c:	e5850070 	str	r0, [r5, #112]
  3e7840:	e1a00004 	mov	r0, r4
  3e7844:	eb0536e7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7848:	e5850074 	str	r0, [r5, #116]
  3e784c:	e1a00004 	mov	r0, r4
  3e7850:	eb0536e4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7854:	e5850078 	str	r0, [r5, #120]
  3e7858:	e1a00004 	mov	r0, r4
  3e785c:	eb0536e1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7860:	e3a01004 	mov	r1, #4	; 0x4
  3e7864:	e585007c 	str	r0, [r5, #124]
  3e7868:	e1a00004 	mov	r0, r4
  3e786c:	eb0536b2 	bl	53533c <_ZN10DataStream4SkipEi>
  3e7870:	e1a00004 	mov	r0, r4
  3e7874:	e2851054 	add	r1, r5, #84	; 0x54
  3e7878:	eb053775 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e787c:	e1a00004 	mov	r0, r4
  3e7880:	e2851058 	add	r1, r5, #88	; 0x58
  3e7884:	eb053772 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7888:	e1a00004 	mov	r0, r4
  3e788c:	e285105c 	add	r1, r5, #92	; 0x5c
  3e7890:	eb05376f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7894:	e1a00004 	mov	r0, r4
  3e7898:	eb0536d2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e789c:	e3500000 	cmp	r0, #0	; 0x0
  3e78a0:	e58d000c 	str	r0, [sp, #12]
  3e78a4:	da0000dc 	ble	3e7c1c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x490>
  3e78a8:	e59f37f0 	ldr	r3, [pc, #2032]	; 3e80a0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x914>
  3e78ac:	e3a06000 	mov	r6, #0	; 0x0
  3e78b0:	e59d1008 	ldr	r1, [sp, #8]
  3e78b4:	e28d8058 	add	r8, sp, #88	; 0x58
  3e78b8:	e59f27e4 	ldr	r2, [pc, #2020]	; 3e80a4 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x918>
  3e78bc:	e28d0058 	add	r0, sp, #88	; 0x58
  3e78c0:	e240000c 	sub	r0, r0, #12	; 0xc
  3e78c4:	e285c030 	add	ip, r5, #48	; 0x30
  3e78c8:	e7919003 	ldr	r9, [r1, r3]
  3e78cc:	e28d3f52 	add	r3, sp, #328	; 0x148
  3e78d0:	e2433008 	sub	r3, r3, #8	; 0x8
  3e78d4:	e58d3024 	str	r3, [sp, #36]
  3e78d8:	e28d3f66 	add	r3, sp, #408	; 0x198
  3e78dc:	e1a0a009 	mov	sl, r9
  3e78e0:	e2433008 	sub	r3, r3, #8	; 0x8
  3e78e4:	e289900c 	add	r9, r9, #12	; 0xc
  3e78e8:	e58d3028 	str	r3, [sp, #40]
  3e78ec:	e28d3f7a 	add	r3, sp, #488	; 0x1e8
  3e78f0:	e2433008 	sub	r3, r3, #8	; 0x8
  3e78f4:	e58d302c 	str	r3, [sp, #44]
  3e78f8:	e28d30a8 	add	r3, sp, #168	; 0xa8
  3e78fc:	e58d0010 	str	r0, [sp, #16]
  3e7900:	e2433008 	sub	r3, r3, #8	; 0x8
  3e7904:	e285e024 	add	lr, r5, #36	; 0x24
  3e7908:	e58d3030 	str	r3, [sp, #48]
  3e790c:	e2850018 	add	r0, r5, #24	; 0x18
  3e7910:	e285303c 	add	r3, r5, #60	; 0x3c
  3e7914:	e285100c 	add	r1, r5, #12	; 0xc
  3e7918:	e58d2020 	str	r2, [sp, #32]
  3e791c:	e58d3044 	str	r3, [sp, #68]
  3e7920:	e58dc038 	str	ip, [sp, #56]
  3e7924:	e58de03c 	str	lr, [sp, #60]
  3e7928:	e58d0040 	str	r0, [sp, #64]
  3e792c:	e58d1034 	str	r1, [sp, #52]
  3e7930:	e3a01004 	mov	r1, #4	; 0x4
  3e7934:	e1a00004 	mov	r0, r4
  3e7938:	e3a07000 	mov	r7, #0	; 0x0
  3e793c:	e58d905c 	str	r9, [sp, #92]
  3e7940:	e58d9088 	str	r9, [sp, #136]
  3e7944:	e58d7050 	str	r7, [sp, #80]
  3e7948:	e58d7054 	str	r7, [sp, #84]
  3e794c:	e58d7058 	str	r7, [sp, #88]
  3e7950:	eb053679 	bl	53533c <_ZN10DataStream4SkipEi>
  3e7954:	e1a00004 	mov	r0, r4
  3e7958:	eb0536a2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e795c:	e58d004c 	str	r0, [sp, #76]
  3e7960:	e1a00004 	mov	r0, r4
  3e7964:	eb05369f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7968:	e1a01000 	mov	r1, r0
  3e796c:	e2480008 	sub	r0, r8, #8	; 0x8
  3e7970:	eb00c91d 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3e7974:	e59d3050 	ldr	r3, [sp, #80]
  3e7978:	e59d2054 	ldr	r2, [sp, #84]
  3e797c:	e0632002 	rsb	r2, r3, r2
  3e7980:	e1b02122 	lsrs	r2, r2, #2
  3e7984:	0a000012 	beq	3e79d4 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x248>
  3e7988:	e1a0b007 	mov	fp, r7
  3e798c:	e58d8004 	str	r8, [sp, #4]
  3e7990:	e1a08005 	mov	r8, r5
  3e7994:	e1a05004 	mov	r5, r4
  3e7998:	e1a04007 	mov	r4, r7
  3e799c:	e1a07003 	mov	r7, r3
  3e79a0:	e1a00005 	mov	r0, r5
  3e79a4:	e28bb001 	add	fp, fp, #1	; 0x1
  3e79a8:	eb05368e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e79ac:	e7870104 	str	r0, [r7, r4, lsl #2]
  3e79b0:	e1a0400b 	mov	r4, fp
  3e79b4:	e59d7050 	ldr	r7, [sp, #80]
  3e79b8:	e59d3054 	ldr	r3, [sp, #84]
  3e79bc:	e0673003 	rsb	r3, r7, r3
  3e79c0:	e15b0143 	cmp	fp, r3, asr #2
  3e79c4:	3afffff5 	bcc	3e79a0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x214>
  3e79c8:	e1a04005 	mov	r4, r5
  3e79cc:	e1a05008 	mov	r5, r8
  3e79d0:	e59d8004 	ldr	r8, [sp, #4]
  3e79d4:	e2881004 	add	r1, r8, #4	; 0x4
  3e79d8:	e1a00004 	mov	r0, r4
  3e79dc:	eb05371c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e79e0:	e1a00004 	mov	r0, r4
  3e79e4:	eb05367f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e79e8:	e58d0060 	str	r0, [sp, #96]
  3e79ec:	e1a00004 	mov	r0, r4
  3e79f0:	eb05367c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e79f4:	e58d0064 	str	r0, [sp, #100]
  3e79f8:	e1a00004 	mov	r0, r4
  3e79fc:	eb053679 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a00:	e58d0068 	str	r0, [sp, #104]
  3e7a04:	e1a00004 	mov	r0, r4
  3e7a08:	eb053676 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a0c:	e58d006c 	str	r0, [sp, #108]
  3e7a10:	e1a00004 	mov	r0, r4
  3e7a14:	eb05364e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3e7a18:	e5cd0070 	strb	r0, [sp, #112]
  3e7a1c:	e1a00004 	mov	r0, r4
  3e7a20:	eb053670 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a24:	e58d0074 	str	r0, [sp, #116]
  3e7a28:	e1a00004 	mov	r0, r4
  3e7a2c:	eb05366d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a30:	e58d0078 	str	r0, [sp, #120]
  3e7a34:	e1a00004 	mov	r0, r4
  3e7a38:	eb05366a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a3c:	e58d007c 	str	r0, [sp, #124]
  3e7a40:	e1a00004 	mov	r0, r4
  3e7a44:	eb053667 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a48:	e58d0080 	str	r0, [sp, #128]
  3e7a4c:	e1a00004 	mov	r0, r4
  3e7a50:	eb053664 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a54:	e2881030 	add	r1, r8, #48	; 0x30
  3e7a58:	e58d0084 	str	r0, [sp, #132]
  3e7a5c:	e1a00004 	mov	r0, r4
  3e7a60:	eb0536fb 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7a64:	e1a00004 	mov	r0, r4
  3e7a68:	eb05365e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a6c:	e58d008c 	str	r0, [sp, #140]
  3e7a70:	e1a00004 	mov	r0, r4
  3e7a74:	eb05365b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a78:	e58d0090 	str	r0, [sp, #144]
  3e7a7c:	e1a00004 	mov	r0, r4
  3e7a80:	eb053658 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a84:	e58d0094 	str	r0, [sp, #148]
  3e7a88:	e1a00004 	mov	r0, r4
  3e7a8c:	eb053655 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a90:	e58d0098 	str	r0, [sp, #152]
  3e7a94:	e1a00004 	mov	r0, r4
  3e7a98:	eb053652 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3e7a9c:	e59d3098 	ldr	r3, [sp, #152]
  3e7aa0:	e3530001 	cmp	r3, #1	; 0x1
  3e7aa4:	e58d009c 	str	r0, [sp, #156]
  3e7aa8:	0a0000c0 	beq	3e7db0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x624>
  3e7aac:	e3530002 	cmp	r3, #2	; 0x2
  3e7ab0:	0a000076 	beq	3e7c90 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x504>
  3e7ab4:	e3530000 	cmp	r3, #0	; 0x0
  3e7ab8:	1a000046 	bne	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7abc:	e28dbf8e 	add	fp, sp, #568	; 0x238
  3e7ac0:	e59d1010 	ldr	r1, [sp, #16]
  3e7ac4:	e24bb008 	sub	fp, fp, #8	; 0x8
  3e7ac8:	e1a02006 	mov	r2, r6
  3e7acc:	e1a0000b 	mov	r0, fp
  3e7ad0:	eb03490b 	bl	4b9f04 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi>
  3e7ad4:	e5957040 	ldr	r7, [r5, #64]
  3e7ad8:	e5953044 	ldr	r3, [r5, #68]
  3e7adc:	e1570003 	cmp	r7, r3
  3e7ae0:	0a0000fe 	beq	3e7ee0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x754>
  3e7ae4:	e3570000 	cmp	r7, #0	; 0x0
  3e7ae8:	0a00014c 	beq	3e8020 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x894>
  3e7aec:	e59dc008 	ldr	ip, [sp, #8]
  3e7af0:	e59d2020 	ldr	r2, [sp, #32]
  3e7af4:	e59de014 	ldr	lr, [sp, #20]
  3e7af8:	e59fb5a8 	ldr	fp, [pc, #1448]	; 3e80a8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x91c>
  3e7afc:	e79c3002 	ldr	r3, [ip, r2]
  3e7b00:	e24e100c 	sub	r1, lr, #12	; 0xc
  3e7b04:	e24e2008 	sub	r2, lr, #8	; 0x8
  3e7b08:	e2833008 	add	r3, r3, #8	; 0x8
  3e7b0c:	e5873000 	str	r3, [r7]
  3e7b10:	e59d3234 	ldr	r3, [sp, #564]
  3e7b14:	e5873004 	str	r3, [r7, #4]
  3e7b18:	e59d3238 	ldr	r3, [sp, #568]
  3e7b1c:	e5873008 	str	r3, [r7, #8]
  3e7b20:	e59d323c 	ldr	r3, [sp, #572]
  3e7b24:	e587300c 	str	r3, [r7, #12]
  3e7b28:	e5dd3240 	ldrb	r3, [sp, #576]
  3e7b2c:	e5c73010 	strb	r3, [r7, #16]
  3e7b30:	e5dd3241 	ldrb	r3, [sp, #577]
  3e7b34:	e5c73011 	strb	r3, [r7, #17]
  3e7b38:	e5dd3242 	ldrb	r3, [sp, #578]
  3e7b3c:	e5c73012 	strb	r3, [r7, #18]
  3e7b40:	e5dd3243 	ldrb	r3, [sp, #579]
  3e7b44:	e5c73013 	strb	r3, [r7, #19]
  3e7b48:	e59d3244 	ldr	r3, [sp, #580]
  3e7b4c:	e5873014 	str	r3, [r7, #20]
  3e7b50:	e59d3248 	ldr	r3, [sp, #584]
  3e7b54:	e5873018 	str	r3, [r7, #24]
  3e7b58:	e59d324c 	ldr	r3, [sp, #588]
  3e7b5c:	e587301c 	str	r3, [r7, #28]
  3e7b60:	e59d3250 	ldr	r3, [sp, #592]
  3e7b64:	e5873020 	str	r3, [r7, #32]
  3e7b68:	e59d3254 	ldr	r3, [sp, #596]
  3e7b6c:	e5873024 	str	r3, [r7, #36]
  3e7b70:	e5dd3258 	ldrb	r3, [sp, #600]
  3e7b74:	e5c73028 	strb	r3, [r7, #40]
  3e7b78:	e59d325c 	ldr	r3, [sp, #604]
  3e7b7c:	e587302c 	str	r3, [r7, #44]
  3e7b80:	e59d3260 	ldr	r3, [sp, #608]
  3e7b84:	e5873030 	str	r3, [r7, #48]
  3e7b88:	e59d3264 	ldr	r3, [sp, #612]
  3e7b8c:	e5873034 	str	r3, [r7, #52]
  3e7b90:	e79c300b 	ldr	r3, [ip, fp]
  3e7b94:	e2833008 	add	r3, r3, #8	; 0x8
  3e7b98:	e5873000 	str	r3, [r7]
  3e7b9c:	e59d0268 	ldr	r0, [sp, #616]
  3e7ba0:	e240000c 	sub	r0, r0, #12	; 0xc
  3e7ba4:	eb00753d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3e7ba8:	e5870038 	str	r0, [r7, #56]
  3e7bac:	e5957040 	ldr	r7, [r5, #64]
  3e7bb0:	e287303c 	add	r3, r7, #60	; 0x3c
  3e7bb4:	e5853040 	str	r3, [r5, #64]
  3e7bb8:	e59d0008 	ldr	r0, [sp, #8]
  3e7bbc:	e59d7268 	ldr	r7, [sp, #616]
  3e7bc0:	e247700c 	sub	r7, r7, #12	; 0xc
  3e7bc4:	e790300b 	ldr	r3, [r0, fp]
  3e7bc8:	e157000a 	cmp	r7, sl
  3e7bcc:	e2833008 	add	r3, r3, #8	; 0x8
  3e7bd0:	e58d3230 	str	r3, [sp, #560]
  3e7bd4:	1a000126 	bne	3e8074 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8e8>
  3e7bd8:	e59d7088 	ldr	r7, [sp, #136]
  3e7bdc:	e247700c 	sub	r7, r7, #12	; 0xc
  3e7be0:	e157000a 	cmp	r7, sl
  3e7be4:	1a000119 	bne	3e8050 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c4>
  3e7be8:	e59d705c 	ldr	r7, [sp, #92]
  3e7bec:	e247700c 	sub	r7, r7, #12	; 0xc
  3e7bf0:	e157000a 	cmp	r7, sl
  3e7bf4:	1a00010c 	bne	3e802c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8a0>
  3e7bf8:	e59d0050 	ldr	r0, [sp, #80]
  3e7bfc:	e3500000 	cmp	r0, #0	; 0x0
  3e7c00:	0a000001 	beq	3e7c0c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x480>
  3e7c04:	e3a01000 	mov	r1, #0	; 0x0
  3e7c08:	ebfe91dc 	bl	38c380 <_Z10CustomFreePvi>
  3e7c0c:	e59d100c 	ldr	r1, [sp, #12]
  3e7c10:	e2866001 	add	r6, r6, #1	; 0x1
  3e7c14:	e1560001 	cmp	r6, r1
  3e7c18:	1affff44 	bne	3e7930 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1a4>
  3e7c1c:	e3a01004 	mov	r1, #4	; 0x4
  3e7c20:	e1a00004 	mov	r0, r4
  3e7c24:	eb0535c4 	bl	53533c <_ZN10DataStream4SkipEi>
  3e7c28:	e1a00004 	mov	r0, r4
  3e7c2c:	e2851048 	add	r1, r5, #72	; 0x48
  3e7c30:	eb053687 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7c34:	e1a00004 	mov	r0, r4
  3e7c38:	e285104c 	add	r1, r5, #76	; 0x4c
  3e7c3c:	eb053684 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7c40:	e1a00004 	mov	r0, r4
  3e7c44:	e2851050 	add	r1, r5, #80	; 0x50
  3e7c48:	eb053681 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e7c4c:	e59d2008 	ldr	r2, [sp, #8]
  3e7c50:	e59f3454 	ldr	r3, [pc, #1108]	; 3e80ac <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x920>
  3e7c54:	e59d0018 	ldr	r0, [sp, #24]
  3e7c58:	e7923003 	ldr	r3, [r2, r3]
  3e7c5c:	e2833008 	add	r3, r3, #8	; 0x8
  3e7c60:	e58d326c 	str	r3, [sp, #620]
  3e7c64:	eb0539a6 	bl	536304 <_ZN9ResStreamD1Ev>
  3e7c68:	e59d0008 	ldr	r0, [sp, #8]
  3e7c6c:	e59dc01c 	ldr	ip, [sp, #28]
  3e7c70:	e59d26a4 	ldr	r2, [sp, #1700]
  3e7c74:	e790300c 	ldr	r3, [r0, ip]
  3e7c78:	e5933000 	ldr	r3, [r3]
  3e7c7c:	e1520003 	cmp	r2, r3
  3e7c80:	1a0000e8 	bne	3e8028 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x89c>
  3e7c84:	e28ddfab 	add	sp, sp, #684	; 0x2ac
  3e7c88:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3e7c8c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e7c90:	e59d304c 	ldr	r3, [sp, #76]
  3e7c94:	e3730001 	cmn	r3, #1	; 0x1
  3e7c98:	0a00009a 	beq	3e7f08 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x77c>
  3e7c9c:	e28d70f8 	add	r7, sp, #248	; 0xf8
  3e7ca0:	e59d1010 	ldr	r1, [sp, #16]
  3e7ca4:	e2477008 	sub	r7, r7, #8	; 0x8
  3e7ca8:	e1a02006 	mov	r2, r6
  3e7cac:	e1a00007 	mov	r0, r7
  3e7cb0:	eb034d8e 	bl	4bb2f0 <_ZN10WeaponItemC1EPN7Structs8ShopItemEi>
  3e7cb4:	e5951010 	ldr	r1, [r5, #16]
  3e7cb8:	e5953014 	ldr	r3, [r5, #20]
  3e7cbc:	e1510003 	cmp	r1, r3
  3e7cc0:	0a00008c 	beq	3e7ef8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x76c>
  3e7cc4:	e3510000 	cmp	r1, #0	; 0x0
  3e7cc8:	0a000035 	beq	3e7da4 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x618>
  3e7ccc:	e59dc008 	ldr	ip, [sp, #8]
  3e7cd0:	e59d3020 	ldr	r3, [sp, #32]
  3e7cd4:	e79c2003 	ldr	r2, [ip, r3]
  3e7cd8:	e59f33d0 	ldr	r3, [pc, #976]	; 3e80b0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x924>
  3e7cdc:	e2822008 	add	r2, r2, #8	; 0x8
  3e7ce0:	e5812000 	str	r2, [r1]
  3e7ce4:	e59d20f4 	ldr	r2, [sp, #244]
  3e7ce8:	e5812004 	str	r2, [r1, #4]
  3e7cec:	e59d20f8 	ldr	r2, [sp, #248]
  3e7cf0:	e5812008 	str	r2, [r1, #8]
  3e7cf4:	e59d20fc 	ldr	r2, [sp, #252]
  3e7cf8:	e581200c 	str	r2, [r1, #12]
  3e7cfc:	e5dd2100 	ldrb	r2, [sp, #256]
  3e7d00:	e5c12010 	strb	r2, [r1, #16]
  3e7d04:	e5dd2101 	ldrb	r2, [sp, #257]
  3e7d08:	e5c12011 	strb	r2, [r1, #17]
  3e7d0c:	e5dd2102 	ldrb	r2, [sp, #258]
  3e7d10:	e5c12012 	strb	r2, [r1, #18]
  3e7d14:	e5dd2103 	ldrb	r2, [sp, #259]
  3e7d18:	e5c12013 	strb	r2, [r1, #19]
  3e7d1c:	e59d2104 	ldr	r2, [sp, #260]
  3e7d20:	e5812014 	str	r2, [r1, #20]
  3e7d24:	e59d2108 	ldr	r2, [sp, #264]
  3e7d28:	e5812018 	str	r2, [r1, #24]
  3e7d2c:	e59d210c 	ldr	r2, [sp, #268]
  3e7d30:	e581201c 	str	r2, [r1, #28]
  3e7d34:	e59d2110 	ldr	r2, [sp, #272]
  3e7d38:	e5812020 	str	r2, [r1, #32]
  3e7d3c:	e59d2114 	ldr	r2, [sp, #276]
  3e7d40:	e5812024 	str	r2, [r1, #36]
  3e7d44:	e5dd2118 	ldrb	r2, [sp, #280]
  3e7d48:	e5c12028 	strb	r2, [r1, #40]
  3e7d4c:	e59d211c 	ldr	r2, [sp, #284]
  3e7d50:	e581202c 	str	r2, [r1, #44]
  3e7d54:	e59d2120 	ldr	r2, [sp, #288]
  3e7d58:	e5812030 	str	r2, [r1, #48]
  3e7d5c:	e59d2124 	ldr	r2, [sp, #292]
  3e7d60:	e79c3003 	ldr	r3, [ip, r3]
  3e7d64:	e5812034 	str	r2, [r1, #52]
  3e7d68:	e2833008 	add	r3, r3, #8	; 0x8
  3e7d6c:	e5813000 	str	r3, [r1]
  3e7d70:	e59d3128 	ldr	r3, [sp, #296]
  3e7d74:	e5813038 	str	r3, [r1, #56]
  3e7d78:	e59d312c 	ldr	r3, [sp, #300]
  3e7d7c:	e581303c 	str	r3, [r1, #60]
  3e7d80:	e59d3130 	ldr	r3, [sp, #304]
  3e7d84:	e5813040 	str	r3, [r1, #64]
  3e7d88:	e5dd3134 	ldrb	r3, [sp, #308]
  3e7d8c:	e5c13044 	strb	r3, [r1, #68]
  3e7d90:	e59d3138 	ldr	r3, [sp, #312]
  3e7d94:	e5813048 	str	r3, [r1, #72]
  3e7d98:	e59d313c 	ldr	r3, [sp, #316]
  3e7d9c:	e581304c 	str	r3, [r1, #76]
  3e7da0:	e5951010 	ldr	r1, [r5, #16]
  3e7da4:	e2813050 	add	r3, r1, #80	; 0x50
  3e7da8:	e5853010 	str	r3, [r5, #16]
  3e7dac:	eaffff89 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7db0:	e5952054 	ldr	r2, [r5, #84]
  3e7db4:	e59db05c 	ldr	fp, [sp, #92]
  3e7db8:	e1a01002 	mov	r1, r2
  3e7dbc:	e512700c 	ldr	r7, [r2, #-12]
  3e7dc0:	e1a0000b 	mov	r0, fp
  3e7dc4:	e51b300c 	ldr	r3, [fp, #-12]
  3e7dc8:	e1570003 	cmp	r7, r3
  3e7dcc:	31a02007 	movcc	r2, r7
  3e7dd0:	21a02003 	movcs	r2, r3
  3e7dd4:	e58d3000 	str	r3, [sp]
  3e7dd8:	ebfe23cd 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e7ddc:	e59d3000 	ldr	r3, [sp]
  3e7de0:	e3500000 	cmp	r0, #0	; 0x0
  3e7de4:	1a00000c 	bne	3e7e1c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x690>
  3e7de8:	e1530007 	cmp	r3, r7
  3e7dec:	1a00000a 	bne	3e7e1c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x690>
  3e7df0:	e1a02006 	mov	r2, r6
  3e7df4:	e59d1010 	ldr	r1, [sp, #16]
  3e7df8:	e59d002c 	ldr	r0, [sp, #44]
  3e7dfc:	eb034afa 	bl	4ba9ec <_ZN10CustomItemC1EPN7Structs8ShopItemEi>
  3e7e00:	e59d0040 	ldr	r0, [sp, #64]
  3e7e04:	e59d102c 	ldr	r1, [sp, #44]
  3e7e08:	eb00403d 	bl	3f7f04 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EE9push_backERKS0_>
  3e7e0c:	e59d002c 	ldr	r0, [sp, #44]
  3e7e10:	ebfffe2f 	bl	3e76d4 <_ZN10CustomItemD1Ev>
  3e7e14:	e59db05c 	ldr	fp, [sp, #92]
  3e7e18:	e51b300c 	ldr	r3, [fp, #-12]
  3e7e1c:	e595205c 	ldr	r2, [r5, #92]
  3e7e20:	e1a0000b 	mov	r0, fp
  3e7e24:	e1a01002 	mov	r1, r2
  3e7e28:	e512700c 	ldr	r7, [r2, #-12]
  3e7e2c:	e58d3000 	str	r3, [sp]
  3e7e30:	e1530007 	cmp	r3, r7
  3e7e34:	31a02003 	movcc	r2, r3
  3e7e38:	21a02007 	movcs	r2, r7
  3e7e3c:	ebfe23b4 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e7e40:	e59d3000 	ldr	r3, [sp]
  3e7e44:	e3500000 	cmp	r0, #0	; 0x0
  3e7e48:	1a00000c 	bne	3e7e80 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  3e7e4c:	e1570003 	cmp	r7, r3
  3e7e50:	1a00000a 	bne	3e7e80 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  3e7e54:	e1a02006 	mov	r2, r6
  3e7e58:	e59d1010 	ldr	r1, [sp, #16]
  3e7e5c:	e59d0028 	ldr	r0, [sp, #40]
  3e7e60:	eb034ae1 	bl	4ba9ec <_ZN10CustomItemC1EPN7Structs8ShopItemEi>
  3e7e64:	e59d003c 	ldr	r0, [sp, #60]
  3e7e68:	e59d1028 	ldr	r1, [sp, #40]
  3e7e6c:	eb004024 	bl	3f7f04 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EE9push_backERKS0_>
  3e7e70:	e59d0028 	ldr	r0, [sp, #40]
  3e7e74:	ebfffe16 	bl	3e76d4 <_ZN10CustomItemD1Ev>
  3e7e78:	e59db05c 	ldr	fp, [sp, #92]
  3e7e7c:	e51b300c 	ldr	r3, [fp, #-12]
  3e7e80:	e5952058 	ldr	r2, [r5, #88]
  3e7e84:	e1a0000b 	mov	r0, fp
  3e7e88:	e1a01002 	mov	r1, r2
  3e7e8c:	e512700c 	ldr	r7, [r2, #-12]
  3e7e90:	e58d3000 	str	r3, [sp]
  3e7e94:	e1530007 	cmp	r3, r7
  3e7e98:	31a02003 	movcc	r2, r3
  3e7e9c:	21a02007 	movcs	r2, r7
  3e7ea0:	ebfe239b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e7ea4:	e59d3000 	ldr	r3, [sp]
  3e7ea8:	e3500000 	cmp	r0, #0	; 0x0
  3e7eac:	1affff49 	bne	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7eb0:	e1570003 	cmp	r7, r3
  3e7eb4:	1affff47 	bne	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7eb8:	e1a02006 	mov	r2, r6
  3e7ebc:	e59d1010 	ldr	r1, [sp, #16]
  3e7ec0:	e59d0024 	ldr	r0, [sp, #36]
  3e7ec4:	eb034ac8 	bl	4ba9ec <_ZN10CustomItemC1EPN7Structs8ShopItemEi>
  3e7ec8:	e59d0038 	ldr	r0, [sp, #56]
  3e7ecc:	e59d1024 	ldr	r1, [sp, #36]
  3e7ed0:	eb00400b 	bl	3f7f04 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EE9push_backERKS0_>
  3e7ed4:	e59d0024 	ldr	r0, [sp, #36]
  3e7ed8:	ebfffdfd 	bl	3e76d4 <_ZN10CustomItemD1Ev>
  3e7edc:	eaffff3d 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7ee0:	e1a0200b 	mov	r2, fp
  3e7ee4:	e1a01007 	mov	r1, r7
  3e7ee8:	e59d0044 	ldr	r0, [sp, #68]
  3e7eec:	e59fb1b4 	ldr	fp, [pc, #436]	; 3e80a8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x91c>
  3e7ef0:	eb0078fb 	bl	4062e4 <_ZNSt6vectorI13CarRentalItem13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3e7ef4:	eaffff2f 	b	3e7bb8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x42c>
  3e7ef8:	e1a02007 	mov	r2, r7
  3e7efc:	e59d0034 	ldr	r0, [sp, #52]
  3e7f00:	eb007b05 	bl	406b1c <_ZNSt6vectorI10WeaponItem13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3e7f04:	eaffff33 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e7f08:	e59d1010 	ldr	r1, [sp, #16]
  3e7f0c:	e1a02006 	mov	r2, r6
  3e7f10:	e59d0030 	ldr	r0, [sp, #48]
  3e7f14:	eb034cf5 	bl	4bb2f0 <_ZN10WeaponItemC1EPN7Structs8ShopItemEi>
  3e7f18:	e995000a 	ldmib	r5, {r1, r3}
  3e7f1c:	e1510003 	cmp	r1, r3
  3e7f20:	0a00003a 	beq	3e8010 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x884>
  3e7f24:	e3510000 	cmp	r1, #0	; 0x0
  3e7f28:	0a000035 	beq	3e8004 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x878>
  3e7f2c:	e59d0008 	ldr	r0, [sp, #8]
  3e7f30:	e59de020 	ldr	lr, [sp, #32]
  3e7f34:	e59f3174 	ldr	r3, [pc, #372]	; 3e80b0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x924>
  3e7f38:	e790200e 	ldr	r2, [r0, lr]
  3e7f3c:	e2822008 	add	r2, r2, #8	; 0x8
  3e7f40:	e5812000 	str	r2, [r1]
  3e7f44:	e59d20a4 	ldr	r2, [sp, #164]
  3e7f48:	e5812004 	str	r2, [r1, #4]
  3e7f4c:	e59d20a8 	ldr	r2, [sp, #168]
  3e7f50:	e5812008 	str	r2, [r1, #8]
  3e7f54:	e59d20ac 	ldr	r2, [sp, #172]
  3e7f58:	e581200c 	str	r2, [r1, #12]
  3e7f5c:	e5dd20b0 	ldrb	r2, [sp, #176]
  3e7f60:	e5c12010 	strb	r2, [r1, #16]
  3e7f64:	e5dd20b1 	ldrb	r2, [sp, #177]
  3e7f68:	e5c12011 	strb	r2, [r1, #17]
  3e7f6c:	e5dd20b2 	ldrb	r2, [sp, #178]
  3e7f70:	e5c12012 	strb	r2, [r1, #18]
  3e7f74:	e5dd20b3 	ldrb	r2, [sp, #179]
  3e7f78:	e5c12013 	strb	r2, [r1, #19]
  3e7f7c:	e59d20b4 	ldr	r2, [sp, #180]
  3e7f80:	e5812014 	str	r2, [r1, #20]
  3e7f84:	e59d20b8 	ldr	r2, [sp, #184]
  3e7f88:	e5812018 	str	r2, [r1, #24]
  3e7f8c:	e59d20bc 	ldr	r2, [sp, #188]
  3e7f90:	e581201c 	str	r2, [r1, #28]
  3e7f94:	e59d20c0 	ldr	r2, [sp, #192]
  3e7f98:	e5812020 	str	r2, [r1, #32]
  3e7f9c:	e59d20c4 	ldr	r2, [sp, #196]
  3e7fa0:	e5812024 	str	r2, [r1, #36]
  3e7fa4:	e5dd20c8 	ldrb	r2, [sp, #200]
  3e7fa8:	e5c12028 	strb	r2, [r1, #40]
  3e7fac:	e59d20cc 	ldr	r2, [sp, #204]
  3e7fb0:	e581202c 	str	r2, [r1, #44]
  3e7fb4:	e59d20d0 	ldr	r2, [sp, #208]
  3e7fb8:	e5812030 	str	r2, [r1, #48]
  3e7fbc:	e59d20d4 	ldr	r2, [sp, #212]
  3e7fc0:	e7903003 	ldr	r3, [r0, r3]
  3e7fc4:	e5812034 	str	r2, [r1, #52]
  3e7fc8:	e2833008 	add	r3, r3, #8	; 0x8
  3e7fcc:	e5813000 	str	r3, [r1]
  3e7fd0:	e59d30d8 	ldr	r3, [sp, #216]
  3e7fd4:	e5813038 	str	r3, [r1, #56]
  3e7fd8:	e59d30dc 	ldr	r3, [sp, #220]
  3e7fdc:	e581303c 	str	r3, [r1, #60]
  3e7fe0:	e59d30e0 	ldr	r3, [sp, #224]
  3e7fe4:	e5813040 	str	r3, [r1, #64]
  3e7fe8:	e5dd30e4 	ldrb	r3, [sp, #228]
  3e7fec:	e5c13044 	strb	r3, [r1, #68]
  3e7ff0:	e59d30e8 	ldr	r3, [sp, #232]
  3e7ff4:	e5813048 	str	r3, [r1, #72]
  3e7ff8:	e59d30ec 	ldr	r3, [sp, #236]
  3e7ffc:	e581304c 	str	r3, [r1, #76]
  3e8000:	e5951004 	ldr	r1, [r5, #4]
  3e8004:	e2811050 	add	r1, r1, #80	; 0x50
  3e8008:	e5851004 	str	r1, [r5, #4]
  3e800c:	eafffef1 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e8010:	e1a00005 	mov	r0, r5
  3e8014:	e59d2030 	ldr	r2, [sp, #48]
  3e8018:	eb007abf 	bl	406b1c <_ZNSt6vectorI10WeaponItem13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3e801c:	eafffeed 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e8020:	e59fb080 	ldr	fp, [pc, #128]	; 3e80a8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x91c>
  3e8024:	eafffee1 	b	3e7bb0 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x424>
  3e8028:	ebfe227f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3e802c:	e2870008 	add	r0, r7, #8	; 0x8
  3e8030:	e3e01000 	mvn	r1, #0	; 0x0
  3e8034:	eb226fa9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e8038:	e3500000 	cmp	r0, #0	; 0x0
  3e803c:	cafffeed 	bgt	3e7bf8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x46c>
  3e8040:	e1a00007 	mov	r0, r7
  3e8044:	e3a01000 	mov	r1, #0	; 0x0
  3e8048:	ebfe90cc 	bl	38c380 <_Z10CustomFreePvi>
  3e804c:	eafffee9 	b	3e7bf8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x46c>
  3e8050:	e2870008 	add	r0, r7, #8	; 0x8
  3e8054:	e3e01000 	mvn	r1, #0	; 0x0
  3e8058:	eb226fa0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e805c:	e3500000 	cmp	r0, #0	; 0x0
  3e8060:	cafffee0 	bgt	3e7be8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x45c>
  3e8064:	e1a00007 	mov	r0, r7
  3e8068:	e3a01000 	mov	r1, #0	; 0x0
  3e806c:	ebfe90c3 	bl	38c380 <_Z10CustomFreePvi>
  3e8070:	eafffedc 	b	3e7be8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x45c>
  3e8074:	e2870008 	add	r0, r7, #8	; 0x8
  3e8078:	e3e01000 	mvn	r1, #0	; 0x0
  3e807c:	eb226f97 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e8080:	e3500000 	cmp	r0, #0	; 0x0
  3e8084:	cafffed3 	bgt	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e8088:	e1a00007 	mov	r0, r7
  3e808c:	e3a01000 	mov	r1, #0	; 0x0
  3e8090:	ebfe90ba 	bl	38c380 <_Z10CustomFreePvi>
  3e8094:	eafffecf 	b	3e7bd8 <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  3e8098:	00a9dcfc 	.word	0x00a9dcfc
  3e809c:	00004038 	.word	0x00004038
  3e80a0:	000041b8 	.word	0x000041b8
  3e80a4:	00000924 	.word	0x00000924
  3e80a8:	00000f34 	.word	0x00000f34
  3e80ac:	00003058 	.word	0x00003058
  3e80b0:	00001dcc 	.word	0x00001dcc
