/* _ZN16GSWeaponShopMenu13askForClosingEv
 * GSWeaponShopMenu::askForClosing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25443
 * Address: 0x003c8ec4  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25443
 * Status: analysis listing
 */

003c8ec4 <_ZN16GSWeaponShopMenu13askForClosingEv>:
  3c8ec4:	e92d4070 	push	{r4, r5, r6, lr}
  3c8ec8:	e3a03001 	mov	r3, #1	; 0x1
  3c8ecc:	e5c03034 	strb	r3, [r0, #52]
  3c8ed0:	ebff1ecd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8ed4:	e3e03000 	mvn	r3, #0	; 0x0
  3c8ed8:	e59f40b8 	ldr	r4, [pc, #184]	; 3c8f98 <_ZN16GSWeaponShopMenu13askForClosingEv+0xd4>
  3c8edc:	e08f4004 	add	r4, pc, r4
  3c8ee0:	e58030e4 	str	r3, [r0, #228]
  3c8ee4:	ebff1ec8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c8ee8:	e3a01000 	mov	r1, #0	; 0x0
  3c8eec:	eb07f29c 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3c8ef0:	ebff1ff9 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c8ef4:	ebff7541 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c8ef8:	ebff1ff7 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c8efc:	e5902010 	ldr	r2, [r0, #16]
  3c8f00:	e5903014 	ldr	r3, [r0, #20]
  3c8f04:	e0622003 	rsb	r2, r2, r3
  3c8f08:	e1b02122 	lsrs	r2, r2, #2
  3c8f0c:	0a000013 	beq	3c8f60 <_ZN16GSWeaponShopMenu13askForClosingEv+0x9c>
  3c8f10:	e5135004 	ldr	r5, [r3, #-4]
  3c8f14:	e3550000 	cmp	r5, #0	; 0x0
  3c8f18:	0a000010 	beq	3c8f60 <_ZN16GSWeaponShopMenu13askForClosingEv+0x9c>
  3c8f1c:	e5953000 	ldr	r3, [r5]
  3c8f20:	e1a00005 	mov	r0, r5
  3c8f24:	e1a0e00f 	mov	lr, pc
  3c8f28:	e593f008 	ldr	pc, [r3, #8]
  3c8f2c:	e3500000 	cmp	r0, #0	; 0x0
  3c8f30:	0a00000a 	beq	3c8f60 <_ZN16GSWeaponShopMenu13askForClosingEv+0x9c>
  3c8f34:	e59f2060 	ldr	r2, [pc, #96]	; 3c8f9c <_ZN16GSWeaponShopMenu13askForClosingEv+0xd8>
  3c8f38:	e7943002 	ldr	r3, [r4, r2]
  3c8f3c:	e1500003 	cmp	r0, r3
  3c8f40:	1a000003 	bne	3c8f54 <_ZN16GSWeaponShopMenu13askForClosingEv+0x90>
  3c8f44:	ea00000c 	b	3c8f7c <_ZN16GSWeaponShopMenu13askForClosingEv+0xb8>
  3c8f48:	e7943002 	ldr	r3, [r4, r2]
  3c8f4c:	e1500003 	cmp	r0, r3
  3c8f50:	0a000009 	beq	3c8f7c <_ZN16GSWeaponShopMenu13askForClosingEv+0xb8>
  3c8f54:	e5900004 	ldr	r0, [r0, #4]
  3c8f58:	e3500000 	cmp	r0, #0	; 0x0
  3c8f5c:	1afffff9 	bne	3c8f48 <_ZN16GSWeaponShopMenu13askForClosingEv+0x84>
  3c8f60:	e3a00000 	mov	r0, #0	; 0x0
  3c8f64:	ebffe5f1 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  3c8f68:	e59f3030 	ldr	r3, [pc, #48]	; 3c8fa0 <_ZN16GSWeaponShopMenu13askForClosingEv+0xdc>
  3c8f6c:	e3a02000 	mov	r2, #0	; 0x0
  3c8f70:	e7943003 	ldr	r3, [r4, r3]
  3c8f74:	e5c32000 	strb	r2, [r3]
  3c8f78:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c8f7c:	e1a00005 	mov	r0, r5
  3c8f80:	ebffe5ea 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  3c8f84:	e59f3014 	ldr	r3, [pc, #20]	; 3c8fa0 <_ZN16GSWeaponShopMenu13askForClosingEv+0xdc>
  3c8f88:	e3a02000 	mov	r2, #0	; 0x0
  3c8f8c:	e7943003 	ldr	r3, [r4, r3]
  3c8f90:	e5c32000 	strb	r2, [r3]
  3c8f94:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c8f98:	00abc5c8 	.word	0x00abc5c8
  3c8f9c:	00003974 	.word	0x00003974
  3c8fa0:	00003d30 	.word	0x00003d30
