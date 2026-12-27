/* _ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSCustomShopMenu::setShop(bool, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4959
 * Address: 0x003befb4  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4959
 * Status: analysis listing
 */

003befb4 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3befb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3befb8:	e5c01050 	strb	r1, [r0, #80]
  3befbc:	e1a06002 	mov	r6, r2
  3befc0:	e1a04000 	mov	r4, r0
  3befc4:	ebff4690 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3befc8:	e1a05000 	mov	r5, r0
  3befcc:	e5900004 	ldr	r0, [r0, #4]
  3befd0:	eb07ffd2 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3befd4:	e5953014 	ldr	r3, [r5, #20]
  3befd8:	e3530000 	cmp	r3, #0	; 0x0
  3befdc:	0a000022 	beq	3bf06c <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb8>
  3befe0:	e59f00ac 	ldr	r0, [pc, #172]	; 3bf094 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe0>
  3befe4:	e307caf0 	movw	ip, #31472	; 0x7af0
  3befe8:	e59f10a8 	ldr	r1, [pc, #168]	; 3bf098 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  3befec:	e340c001 	movt	ip, #1	; 0x1
  3beff0:	e79f0000 	ldr	r0, [pc, r0]
  3beff4:	e3a03001 	mov	r3, #1	; 0x1
  3beff8:	e3a02020 	mov	r2, #32	; 0x20
  3beffc:	e08f1001 	add	r1, pc, r1
  3bf000:	e590e000 	ldr	lr, [r0]
  3bf004:	e3a00034 	mov	r0, #52	; 0x34
  3bf008:	e79e500c 	ldr	r5, [lr, ip]
  3bf00c:	ebff34a6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bf010:	e1a01006 	mov	r1, r6
  3bf014:	e1a07000 	mov	r7, r0
  3bf018:	eb09c6b6 	bl	630af8 <_ZN10CustomShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3bf01c:	e5857010 	str	r7, [r5, #16]
  3bf020:	e594304c 	ldr	r3, [r4, #76]
  3bf024:	e1570003 	cmp	r7, r3
  3bf028:	0a000006 	beq	3bf048 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x94>
  3bf02c:	e3530000 	cmp	r3, #0	; 0x0
  3bf030:	0a000003 	beq	3bf044 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  3bf034:	e1a00003 	mov	r0, r3
  3bf038:	e5933000 	ldr	r3, [r3]
  3bf03c:	e1a0e00f 	mov	lr, pc
  3bf040:	e593f004 	ldr	pc, [r3, #4]
  3bf044:	e584704c 	str	r7, [r4, #76]
  3bf048:	e5d43050 	ldrb	r3, [r4, #80]
  3bf04c:	e3530000 	cmp	r3, #0	; 0x0
  3bf050:	03a03004 	moveq	r3, #4	; 0x4
  3bf054:	05873008 	streq	r3, [r7, #8]
  3bf058:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3bf05c:	e1a00004 	mov	r0, r4
  3bf060:	e1a01006 	mov	r1, r6
  3bf064:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3bf068:	eaffffbc 	b	3bef60 <_ZN16GSCustomShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3bf06c:	e59f1028 	ldr	r1, [pc, #40]	; 3bf09c <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8>
  3bf070:	e300243d 	movw	r2, #1085	; 0x43d
  3bf074:	e3a03001 	mov	r3, #1	; 0x1
  3bf078:	e3a00010 	mov	r0, #16	; 0x10
  3bf07c:	e08f1001 	add	r1, pc, r1
  3bf080:	ebff3489 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bf084:	e1a07000 	mov	r7, r0
  3bf088:	eb080708 	bl	5c0cb0 <_ZN16CustomShopLayoutC1Ev>
  3bf08c:	e5857014 	str	r7, [r5, #20]
  3bf090:	eaffffd2 	b	3befe0 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2c>
  3bf094:	00acac94 	.word	0x00acac94
  3bf098:	0096e31c 	.word	0x0096e31c
  3bf09c:	0096e2c4 	.word	0x0096e2c4
