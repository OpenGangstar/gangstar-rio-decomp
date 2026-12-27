/* _ZN10CustomItem13EquipFromShopEP6Player
 * CustomItem::EquipFromShop(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18052
 * Address: 0x004bb09c  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18052
 * Status: analysis listing
 */

004bb09c <_ZN10CustomItem13EquipFromShopEP6Player>:
  4bb09c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bb0a0:	e1a05000 	mov	r5, r0
  4bb0a4:	e1a00001 	mov	r0, r1
  4bb0a8:	e1a06001 	mov	r6, r1
  4bb0ac:	ebfff062 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4bb0b0:	e59f40fc 	ldr	r4, [pc, #252]	; 4bb1b4 <_ZN10CustomItem13EquipFromShopEP6Player+0x118>
  4bb0b4:	e08f4004 	add	r4, pc, r4
  4bb0b8:	e1a07000 	mov	r7, r0
  4bb0bc:	e1a00005 	mov	r0, r5
  4bb0c0:	eb00003e 	bl	4bb1c0 <_ZN10CustomItem11GetBodyPartEv>
  4bb0c4:	e1a01000 	mov	r1, r0
  4bb0c8:	e1a00007 	mov	r0, r7
  4bb0cc:	ebff333b 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  4bb0d0:	e1a00007 	mov	r0, r7
  4bb0d4:	ebff33fd 	bl	4880d0 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv>
  4bb0d8:	e5953000 	ldr	r3, [r5]
  4bb0dc:	e1a00005 	mov	r0, r5
  4bb0e0:	e1a01006 	mov	r1, r6
  4bb0e4:	e1a0e00f 	mov	lr, pc
  4bb0e8:	e593f000 	ldr	pc, [r3]
  4bb0ec:	e3500000 	cmp	r0, #0	; 0x0
  4bb0f0:	0a000024 	beq	4bb188 <_ZN10CustomItem13EquipFromShopEP6Player+0xec>
  4bb0f4:	e1a00007 	mov	r0, r7
  4bb0f8:	e1a01005 	mov	r1, r5
  4bb0fc:	ebff321a 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  4bb100:	ebfb5775 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  4bb104:	e5902010 	ldr	r2, [r0, #16]
  4bb108:	e5903014 	ldr	r3, [r0, #20]
  4bb10c:	e0622003 	rsb	r2, r2, r3
  4bb110:	e1b02122 	lsrs	r2, r2, #2
  4bb114:	0a000013 	beq	4bb168 <_ZN10CustomItem13EquipFromShopEP6Player+0xcc>
  4bb118:	e5137004 	ldr	r7, [r3, #-4]
  4bb11c:	e3570000 	cmp	r7, #0	; 0x0
  4bb120:	0a000010 	beq	4bb168 <_ZN10CustomItem13EquipFromShopEP6Player+0xcc>
  4bb124:	e5973000 	ldr	r3, [r7]
  4bb128:	e1a00007 	mov	r0, r7
  4bb12c:	e1a0e00f 	mov	lr, pc
  4bb130:	e593f008 	ldr	pc, [r3, #8]
  4bb134:	e3500000 	cmp	r0, #0	; 0x0
  4bb138:	0a00000a 	beq	4bb168 <_ZN10CustomItem13EquipFromShopEP6Player+0xcc>
  4bb13c:	e59f2074 	ldr	r2, [pc, #116]	; 4bb1b8 <_ZN10CustomItem13EquipFromShopEP6Player+0x11c>
  4bb140:	e7943002 	ldr	r3, [r4, r2]
  4bb144:	e1500003 	cmp	r0, r3
  4bb148:	1a000003 	bne	4bb15c <_ZN10CustomItem13EquipFromShopEP6Player+0xc0>
  4bb14c:	ea000016 	b	4bb1ac <_ZN10CustomItem13EquipFromShopEP6Player+0x110>
  4bb150:	e7943002 	ldr	r3, [r4, r2]
  4bb154:	e1500003 	cmp	r0, r3
  4bb158:	0a000013 	beq	4bb1ac <_ZN10CustomItem13EquipFromShopEP6Player+0x110>
  4bb15c:	e5900004 	ldr	r0, [r0, #4]
  4bb160:	e3500000 	cmp	r0, #0	; 0x0
  4bb164:	1afffff9 	bne	4bb150 <_ZN10CustomItem13EquipFromShopEP6Player+0xb4>
  4bb168:	e3a00000 	mov	r0, #0	; 0x0
  4bb16c:	e1a01005 	mov	r1, r5
  4bb170:	ebfc1163 	bl	3bf704 <_ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem>
  4bb174:	e59f3040 	ldr	r3, [pc, #64]	; 4bb1bc <_ZN10CustomItem13EquipFromShopEP6Player+0x120>
  4bb178:	e5952004 	ldr	r2, [r5, #4]
  4bb17c:	e7943003 	ldr	r3, [r4, r3]
  4bb180:	e5832000 	str	r2, [r3]
  4bb184:	ea000002 	b	4bb194 <_ZN10CustomItem13EquipFromShopEP6Player+0xf8>
  4bb188:	e1a00007 	mov	r0, r7
  4bb18c:	e1a01005 	mov	r1, r5
  4bb190:	ebff3269 	bl	487b3c <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem>
  4bb194:	e1a00005 	mov	r0, r5
  4bb198:	e1a01006 	mov	r1, r6
  4bb19c:	e5953000 	ldr	r3, [r5]
  4bb1a0:	e1a0e00f 	mov	lr, pc
  4bb1a4:	e593f02c 	ldr	pc, [r3, #44]
  4bb1a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bb1ac:	e1a00007 	mov	r0, r7
  4bb1b0:	eaffffed 	b	4bb16c <_ZN10CustomItem13EquipFromShopEP6Player+0xd0>
  4bb1b4:	009ca3f0 	.word	0x009ca3f0
  4bb1b8:	00003ae4 	.word	0x00003ae4
  4bb1bc:	0000378c 	.word	0x0000378c
