/* _ZN16GSWeaponShopMenuD1Ev
 * GSWeaponShopMenu::~GSWeaponShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11571
 * Address: 0x003c780c  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11571
 * Status: analysis listing
 */

003c780c <_ZN16GSWeaponShopMenuD1Ev>:
  3c780c:	e92d4070 	push	{r4, r5, r6, lr}
  3c7810:	e59f60b4 	ldr	r6, [pc, #180]	; 3c78cc <_ZN16GSWeaponShopMenuD1Ev+0xc0>
  3c7814:	e59f30b4 	ldr	r3, [pc, #180]	; 3c78d0 <_ZN16GSWeaponShopMenuD1Ev+0xc4>
  3c7818:	e1a04000 	mov	r4, r0
  3c781c:	e08f6006 	add	r6, pc, r6
  3c7820:	e7963003 	ldr	r3, [r6, r3]
  3c7824:	e2833008 	add	r3, r3, #8	; 0x8
  3c7828:	e5803000 	str	r3, [r0]
  3c782c:	eb000571 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  3c7830:	e59f309c 	ldr	r3, [pc, #156]	; 3c78d4 <_ZN16GSWeaponShopMenuD1Ev+0xc8>
  3c7834:	e3a02000 	mov	r2, #0	; 0x0
  3c7838:	e7963003 	ldr	r3, [r6, r3]
  3c783c:	e5c32000 	strb	r2, [r3]
  3c7840:	ebff2471 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7844:	e590301c 	ldr	r3, [r0, #28]
  3c7848:	e1a05000 	mov	r5, r0
  3c784c:	e3530000 	cmp	r3, #0	; 0x0
  3c7850:	0a000003 	beq	3c7864 <_ZN16GSWeaponShopMenuD1Ev+0x58>
  3c7854:	e1a00003 	mov	r0, r3
  3c7858:	e5933000 	ldr	r3, [r3]
  3c785c:	e1a0e00f 	mov	lr, pc
  3c7860:	e593f004 	ldr	pc, [r3, #4]
  3c7864:	e3a03000 	mov	r3, #0	; 0x0
  3c7868:	e585301c 	str	r3, [r5, #28]
  3c786c:	e5943018 	ldr	r3, [r4, #24]
  3c7870:	e3530000 	cmp	r3, #0	; 0x0
  3c7874:	0a000003 	beq	3c7888 <_ZN16GSWeaponShopMenuD1Ev+0x7c>
  3c7878:	e1a00003 	mov	r0, r3
  3c787c:	e5933000 	ldr	r3, [r3]
  3c7880:	e1a0e00f 	mov	lr, pc
  3c7884:	e593f004 	ldr	pc, [r3, #4]
  3c7888:	e59f3048 	ldr	r3, [pc, #72]	; 3c78d8 <_ZN16GSWeaponShopMenuD1Ev+0xcc>
  3c788c:	e5945008 	ldr	r5, [r4, #8]
  3c7890:	e7963003 	ldr	r3, [r6, r3]
  3c7894:	e245500c 	sub	r5, r5, #12	; 0xc
  3c7898:	e1550003 	cmp	r5, r3
  3c789c:	1a000001 	bne	3c78a8 <_ZN16GSWeaponShopMenuD1Ev+0x9c>
  3c78a0:	e1a00004 	mov	r0, r4
  3c78a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c78a8:	e2850008 	add	r0, r5, #8	; 0x8
  3c78ac:	e3e01000 	mvn	r1, #0	; 0x0
  3c78b0:	eb22f18a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3c78b4:	e3500000 	cmp	r0, #0	; 0x0
  3c78b8:	cafffff8 	bgt	3c78a0 <_ZN16GSWeaponShopMenuD1Ev+0x94>
  3c78bc:	e1a00005 	mov	r0, r5
  3c78c0:	e3a01000 	mov	r1, #0	; 0x0
  3c78c4:	ebff12ad 	bl	38c380 <_Z10CustomFreePvi>
  3c78c8:	eafffff4 	b	3c78a0 <_ZN16GSWeaponShopMenuD1Ev+0x94>
  3c78cc:	00abdc88 	.word	0x00abdc88
  3c78d0:	00001894 	.word	0x00001894
  3c78d4:	00003e4c 	.word	0x00003e4c
  3c78d8:	000041b8 	.word	0x000041b8
