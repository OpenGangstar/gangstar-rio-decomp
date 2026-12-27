/* _ZN16WeaponShopLayout19NativeBackKeyInshopEv
 * WeaponShopLayout::NativeBackKeyInshop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17680
 * Address: 0x005bee9c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17680
 * Status: analysis listing
 */

005bee9c <_ZN16WeaponShopLayout19NativeBackKeyInshopEv>:
  5bee9c:	e59f305c 	ldr	r3, [pc, #92]	; 5bef00 <_ZN16WeaponShopLayout19NativeBackKeyInshopEv+0x64>
  5beea0:	e92d4030 	push	{r4, r5, lr}
  5beea4:	e79f5003 	ldr	r5, [pc, r3]
  5beea8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5beeac:	e5953000 	ldr	r3, [r5]
  5beeb0:	e1a0400d 	mov	r4, sp
  5beeb4:	e58d3024 	str	r3, [sp, #36]
  5beeb8:	e5901004 	ldr	r1, [r0, #4]
  5beebc:	e1a0000d 	mov	r0, sp
  5beec0:	eb117d50 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5beec4:	e59f1038 	ldr	r1, [pc, #56]	; 5bef04 <_ZN16WeaponShopLayout19NativeBackKeyInshopEv+0x68>
  5beec8:	e3a02000 	mov	r2, #0	; 0x0
  5beecc:	e1a0000d 	mov	r0, sp
  5beed0:	e1a03002 	mov	r3, r2
  5beed4:	e08f1001 	add	r1, pc, r1
  5beed8:	eb0f6f13 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5beedc:	e1a0000d 	mov	r0, sp
  5beee0:	eb0f6ac0 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5beee4:	e59d2024 	ldr	r2, [sp, #36]
  5beee8:	e5953000 	ldr	r3, [r5]
  5beeec:	e1520003 	cmp	r2, r3
  5beef0:	1a000001 	bne	5beefc <_ZN16WeaponShopLayout19NativeBackKeyInshopEv+0x60>
  5beef4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5beef8:	e8bd8030 	pop	{r4, r5, pc}
  5beefc:	ebf6c6ca 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bef00:	008ca638 	.word	0x008ca638
  5bef04:	00792bc0 	.word	0x00792bc0
