/* _ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSWeaponShopMenu::setShop(bool, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11785
 * Address: 0x003c7934  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11785
 * Status: analysis listing
 */

003c7934 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3c7934:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c7938:	e5c0100c 	strb	r1, [r0, #12]
  3c793c:	e1a06002 	mov	r6, r2
  3c7940:	e1a04000 	mov	r4, r0
  3c7944:	ebff2430 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7948:	e1a05000 	mov	r5, r0
  3c794c:	e5900004 	ldr	r0, [r0, #4]
  3c7950:	eb07dd72 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c7954:	e595301c 	ldr	r3, [r5, #28]
  3c7958:	e3530000 	cmp	r3, #0	; 0x0
  3c795c:	0a000022 	beq	3c79ec <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb8>
  3c7960:	e59f00ac 	ldr	r0, [pc, #172]	; 3c7a14 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe0>
  3c7964:	e307caf0 	movw	ip, #31472	; 0x7af0
  3c7968:	e59f10a8 	ldr	r1, [pc, #168]	; 3c7a18 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  3c796c:	e340c001 	movt	ip, #1	; 0x1
  3c7970:	e79f0000 	ldr	r0, [pc, r0]
  3c7974:	e3a03001 	mov	r3, #1	; 0x1
  3c7978:	e3a02020 	mov	r2, #32	; 0x20
  3c797c:	e08f1001 	add	r1, pc, r1
  3c7980:	e590e000 	ldr	lr, [r0]
  3c7984:	e3a00034 	mov	r0, #52	; 0x34
  3c7988:	e79e500c 	ldr	r5, [lr, ip]
  3c798c:	ebff1246 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c7990:	e1a01006 	mov	r1, r6
  3c7994:	e1a07000 	mov	r7, r0
  3c7998:	eb09a77d 	bl	631794 <_ZN10WeaponShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c799c:	e5857010 	str	r7, [r5, #16]
  3c79a0:	e5943018 	ldr	r3, [r4, #24]
  3c79a4:	e1570003 	cmp	r7, r3
  3c79a8:	0a000006 	beq	3c79c8 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x94>
  3c79ac:	e3530000 	cmp	r3, #0	; 0x0
  3c79b0:	0a000003 	beq	3c79c4 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  3c79b4:	e1a00003 	mov	r0, r3
  3c79b8:	e5933000 	ldr	r3, [r3]
  3c79bc:	e1a0e00f 	mov	lr, pc
  3c79c0:	e593f004 	ldr	pc, [r3, #4]
  3c79c4:	e5847018 	str	r7, [r4, #24]
  3c79c8:	e5d4300c 	ldrb	r3, [r4, #12]
  3c79cc:	e3530000 	cmp	r3, #0	; 0x0
  3c79d0:	03a03002 	moveq	r3, #2	; 0x2
  3c79d4:	05873008 	streq	r3, [r7, #8]
  3c79d8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3c79dc:	e1a00004 	mov	r0, r4
  3c79e0:	e1a01006 	mov	r1, r6
  3c79e4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3c79e8:	eaffffc8 	b	3c7910 <_ZN16GSWeaponShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3c79ec:	e59f1028 	ldr	r1, [pc, #40]	; 3c7a1c <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8>
  3c79f0:	e3002483 	movw	r2, #1155	; 0x483
  3c79f4:	e3a03001 	mov	r3, #1	; 0x1
  3c79f8:	e3a00010 	mov	r0, #16	; 0x10
  3c79fc:	e08f1001 	add	r1, pc, r1
  3c7a00:	ebff1229 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c7a04:	e1a07000 	mov	r7, r0
  3c7a08:	eb07ef3f 	bl	5c370c <_ZN16WeaponShopLayoutC1Ev>
  3c7a0c:	e585701c 	str	r7, [r5, #28]
  3c7a10:	eaffffd2 	b	3c7960 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2c>
  3c7a14:	00ac2314 	.word	0x00ac2314
  3c7a18:	0096599c 	.word	0x0096599c
  3c7a1c:	00965944 	.word	0x00965944
