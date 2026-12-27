/* _ZN16GSWeaponShopMenu15setSelectedItemEP4Item
 * GSWeaponShopMenu::setSelectedItem(Item*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6469
 * Address: 0x003c8d28  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6469
 * Status: analysis listing
 */

003c8d28 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item>:
  3c8d28:	e92d4070 	push	{r4, r5, r6, lr}
  3c8d2c:	e5903004 	ldr	r3, [r0, #4]
  3c8d30:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c8d34:	e1a04000 	mov	r4, r0
  3c8d38:	e1530001 	cmp	r3, r1
  3c8d3c:	0a00001c 	beq	3c8db4 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0x8c>
  3c8d40:	e59f30a0 	ldr	r3, [pc, #160]	; 3c8de8 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0xc0>
  3c8d44:	e5801004 	str	r1, [r0, #4]
  3c8d48:	e79f3003 	ldr	r3, [pc, r3]
  3c8d4c:	e5935000 	ldr	r5, [r3]
  3c8d50:	e5956004 	ldr	r6, [r5, #4]
  3c8d54:	e3560000 	cmp	r6, #0	; 0x0
  3c8d58:	0a000017 	beq	3c8dbc <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0x94>
  3c8d5c:	e5913024 	ldr	r3, [r1, #36]
  3c8d60:	e5962000 	ldr	r2, [r6]
  3c8d64:	e3530000 	cmp	r3, #0	; 0x0
  3c8d68:	e5924070 	ldr	r4, [r2, #112]
  3c8d6c:	e58d3004 	str	r3, [sp, #4]
  3c8d70:	0a000005 	beq	3c8d8c <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0x64>
  3c8d74:	e5932000 	ldr	r2, [r3]
  3c8d78:	e3a01001 	mov	r1, #1	; 0x1
  3c8d7c:	e512000c 	ldr	r0, [r2, #-12]
  3c8d80:	e2800004 	add	r0, r0, #4	; 0x4
  3c8d84:	e0830000 	add	r0, r3, r0
  3c8d88:	ebfef7ac 	bl	386c40 <__aeabi_uwrite8+0x610>
  3c8d8c:	e1a00006 	mov	r0, r6
  3c8d90:	e28d1004 	add	r1, sp, #4	; 0x4
  3c8d94:	e12fff34 	blx	r4
  3c8d98:	e59d3004 	ldr	r3, [sp, #4]
  3c8d9c:	e3530000 	cmp	r3, #0	; 0x0
  3c8da0:	0a000003 	beq	3c8db4 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0x8c>
  3c8da4:	e5932000 	ldr	r2, [r3]
  3c8da8:	e512000c 	ldr	r0, [r2, #-12]
  3c8dac:	e0830000 	add	r0, r3, r0
  3c8db0:	ebff0209 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3c8db4:	e28dd008 	add	sp, sp, #8	; 0x8
  3c8db8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c8dbc:	e59f0028 	ldr	r0, [pc, #40]	; 3c8dec <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0xc4>
  3c8dc0:	e3a010a6 	mov	r1, #166	; 0xa6
  3c8dc4:	e59f2024 	ldr	r2, [pc, #36]	; 3c8df0 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0xc8>
  3c8dc8:	e59f3024 	ldr	r3, [pc, #36]	; 3c8df4 <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0xcc>
  3c8dcc:	e08f0000 	add	r0, pc, r0
  3c8dd0:	e08f2002 	add	r2, pc, r2
  3c8dd4:	e08f3003 	add	r3, pc, r3
  3c8dd8:	ebfea168 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3c8ddc:	e5941004 	ldr	r1, [r4, #4]
  3c8de0:	e5956004 	ldr	r6, [r5, #4]
  3c8de4:	eaffffdc 	b	3c8d5c <_ZN16GSWeaponShopMenu15setSelectedItemEP4Item+0x34>
  3c8de8:	00abcd74 	.word	0x00abcd74
  3c8dec:	00960fc8 	.word	0x00960fc8
  3c8df0:	00966030 	.word	0x00966030
  3c8df4:	00960ffc 	.word	0x00960ffc
