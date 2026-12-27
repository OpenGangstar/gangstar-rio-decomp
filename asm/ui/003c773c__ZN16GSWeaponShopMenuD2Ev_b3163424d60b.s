/* _ZN16GSWeaponShopMenuD2Ev
 * GSWeaponShopMenu::~GSWeaponShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17635
 * Address: 0x003c773c  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17635
 * Status: analysis listing
 */

003c773c <_ZN16GSWeaponShopMenuD2Ev>:
  3c773c:	e92d4070 	push	{r4, r5, r6, lr}
  3c7740:	e59f60b4 	ldr	r6, [pc, #180]	; 3c77fc <_ZN16GSWeaponShopMenuD2Ev+0xc0>
  3c7744:	e59f30b4 	ldr	r3, [pc, #180]	; 3c7800 <_ZN16GSWeaponShopMenuD2Ev+0xc4>
  3c7748:	e1a04000 	mov	r4, r0
  3c774c:	e08f6006 	add	r6, pc, r6
  3c7750:	e7963003 	ldr	r3, [r6, r3]
  3c7754:	e2833008 	add	r3, r3, #8	; 0x8
  3c7758:	e5803000 	str	r3, [r0]
  3c775c:	eb0005a5 	bl	3c8df8 <_ZN16GSWeaponShopMenu17clearSelectedItemEv>
  3c7760:	e59f309c 	ldr	r3, [pc, #156]	; 3c7804 <_ZN16GSWeaponShopMenuD2Ev+0xc8>
  3c7764:	e3a02000 	mov	r2, #0	; 0x0
  3c7768:	e7963003 	ldr	r3, [r6, r3]
  3c776c:	e5c32000 	strb	r2, [r3]
  3c7770:	ebff24a5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7774:	e590301c 	ldr	r3, [r0, #28]
  3c7778:	e1a05000 	mov	r5, r0
  3c777c:	e3530000 	cmp	r3, #0	; 0x0
  3c7780:	0a000003 	beq	3c7794 <_ZN16GSWeaponShopMenuD2Ev+0x58>
  3c7784:	e1a00003 	mov	r0, r3
  3c7788:	e5933000 	ldr	r3, [r3]
  3c778c:	e1a0e00f 	mov	lr, pc
  3c7790:	e593f004 	ldr	pc, [r3, #4]
  3c7794:	e3a03000 	mov	r3, #0	; 0x0
  3c7798:	e585301c 	str	r3, [r5, #28]
  3c779c:	e5943018 	ldr	r3, [r4, #24]
  3c77a0:	e3530000 	cmp	r3, #0	; 0x0
  3c77a4:	0a000003 	beq	3c77b8 <_ZN16GSWeaponShopMenuD2Ev+0x7c>
  3c77a8:	e1a00003 	mov	r0, r3
  3c77ac:	e5933000 	ldr	r3, [r3]
  3c77b0:	e1a0e00f 	mov	lr, pc
  3c77b4:	e593f004 	ldr	pc, [r3, #4]
  3c77b8:	e59f3048 	ldr	r3, [pc, #72]	; 3c7808 <_ZN16GSWeaponShopMenuD2Ev+0xcc>
  3c77bc:	e5945008 	ldr	r5, [r4, #8]
  3c77c0:	e7963003 	ldr	r3, [r6, r3]
  3c77c4:	e245500c 	sub	r5, r5, #12	; 0xc
  3c77c8:	e1550003 	cmp	r5, r3
  3c77cc:	1a000001 	bne	3c77d8 <_ZN16GSWeaponShopMenuD2Ev+0x9c>
  3c77d0:	e1a00004 	mov	r0, r4
  3c77d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c77d8:	e2850008 	add	r0, r5, #8	; 0x8
  3c77dc:	e3e01000 	mvn	r1, #0	; 0x0
  3c77e0:	eb22f1be 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3c77e4:	e3500000 	cmp	r0, #0	; 0x0
  3c77e8:	cafffff8 	bgt	3c77d0 <_ZN16GSWeaponShopMenuD2Ev+0x94>
  3c77ec:	e1a00005 	mov	r0, r5
  3c77f0:	e3a01000 	mov	r1, #0	; 0x0
  3c77f4:	ebff12e1 	bl	38c380 <_Z10CustomFreePvi>
  3c77f8:	eafffff4 	b	3c77d0 <_ZN16GSWeaponShopMenuD2Ev+0x94>
  3c77fc:	00abdd58 	.word	0x00abdd58
  3c7800:	00001894 	.word	0x00001894
  3c7804:	00003e4c 	.word	0x00003e4c
  3c7808:	000041b8 	.word	0x000041b8
