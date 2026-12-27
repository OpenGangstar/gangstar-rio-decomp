/* _ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE
 * ShopItemManager::GetAllOwnedClothes(std::vector<CustomItem*, GameAllocator<CustomItem*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17750
 * Address: 0x003ea140  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17750
 * Status: analysis listing
 */

003ea140 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE>:
  3ea140:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3ea144:	e1a05000 	mov	r5, r0
  3ea148:	e5904018 	ldr	r4, [r0, #24]
  3ea14c:	e24dd014 	sub	sp, sp, #20	; 0x14
  3ea150:	e595301c 	ldr	r3, [r5, #28]
  3ea154:	e1a07001 	mov	r7, r1
  3ea158:	e59f612c 	ldr	r6, [pc, #300]	; 3ea28c <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x14c>
  3ea15c:	e28da00c 	add	sl, sp, #12	; 0xc
  3ea160:	e1530004 	cmp	r3, r4
  3ea164:	e59f8124 	ldr	r8, [pc, #292]	; 3ea290 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x150>
  3ea168:	e08f6006 	add	r6, pc, r6
  3ea16c:	e1a00004 	mov	r0, r4
  3ea170:	0a00000b 	beq	3ea1a4 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x64>
  3ea174:	e7962008 	ldr	r2, [r6, r8]
  3ea178:	e5943000 	ldr	r3, [r4]
  3ea17c:	e5921000 	ldr	r1, [r2]
  3ea180:	e1a0e00f 	mov	lr, pc
  3ea184:	e593f000 	ldr	pc, [r3]
  3ea188:	e3500000 	cmp	r0, #0	; 0x0
  3ea18c:	1a00002c 	bne	3ea244 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x104>
  3ea190:	e2844050 	add	r4, r4, #80	; 0x50
  3ea194:	e595301c 	ldr	r3, [r5, #28]
  3ea198:	e1a00004 	mov	r0, r4
  3ea19c:	e1530004 	cmp	r3, r4
  3ea1a0:	1afffff3 	bne	3ea174 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x34>
  3ea1a4:	e5954024 	ldr	r4, [r5, #36]
  3ea1a8:	e28da008 	add	sl, sp, #8	; 0x8
  3ea1ac:	e5953028 	ldr	r3, [r5, #40]
  3ea1b0:	e59f80d8 	ldr	r8, [pc, #216]	; 3ea290 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x150>
  3ea1b4:	e1a00004 	mov	r0, r4
  3ea1b8:	e1530004 	cmp	r3, r4
  3ea1bc:	0a00000b 	beq	3ea1f0 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0xb0>
  3ea1c0:	e7962008 	ldr	r2, [r6, r8]
  3ea1c4:	e5943000 	ldr	r3, [r4]
  3ea1c8:	e5921000 	ldr	r1, [r2]
  3ea1cc:	e1a0e00f 	mov	lr, pc
  3ea1d0:	e593f000 	ldr	pc, [r3]
  3ea1d4:	e3500000 	cmp	r0, #0	; 0x0
  3ea1d8:	1a00001f 	bne	3ea25c <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x11c>
  3ea1dc:	e2844050 	add	r4, r4, #80	; 0x50
  3ea1e0:	e5953028 	ldr	r3, [r5, #40]
  3ea1e4:	e1a00004 	mov	r0, r4
  3ea1e8:	e1530004 	cmp	r3, r4
  3ea1ec:	1afffff3 	bne	3ea1c0 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x80>
  3ea1f0:	e5954030 	ldr	r4, [r5, #48]
  3ea1f4:	e28da004 	add	sl, sp, #4	; 0x4
  3ea1f8:	e5953034 	ldr	r3, [r5, #52]
  3ea1fc:	e59f808c 	ldr	r8, [pc, #140]	; 3ea290 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x150>
  3ea200:	e1a00004 	mov	r0, r4
  3ea204:	e1530004 	cmp	r3, r4
  3ea208:	0a00000b 	beq	3ea23c <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0xfc>
  3ea20c:	e7962008 	ldr	r2, [r6, r8]
  3ea210:	e5943000 	ldr	r3, [r4]
  3ea214:	e5921000 	ldr	r1, [r2]
  3ea218:	e1a0e00f 	mov	lr, pc
  3ea21c:	e593f000 	ldr	pc, [r3]
  3ea220:	e3500000 	cmp	r0, #0	; 0x0
  3ea224:	1a000012 	bne	3ea274 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x134>
  3ea228:	e2844050 	add	r4, r4, #80	; 0x50
  3ea22c:	e5953034 	ldr	r3, [r5, #52]
  3ea230:	e1a00004 	mov	r0, r4
  3ea234:	e1530004 	cmp	r3, r4
  3ea238:	1afffff3 	bne	3ea20c <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0xcc>
  3ea23c:	e28dd014 	add	sp, sp, #20	; 0x14
  3ea240:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3ea244:	e1a00007 	mov	r0, r7
  3ea248:	e1a0100a 	mov	r1, sl
  3ea24c:	e58d400c 	str	r4, [sp, #12]
  3ea250:	eb00380b 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  3ea254:	e2844050 	add	r4, r4, #80	; 0x50
  3ea258:	eaffffcd 	b	3ea194 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0x54>
  3ea25c:	e1a00007 	mov	r0, r7
  3ea260:	e1a0100a 	mov	r1, sl
  3ea264:	e58d4008 	str	r4, [sp, #8]
  3ea268:	eb003805 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  3ea26c:	e2844050 	add	r4, r4, #80	; 0x50
  3ea270:	eaffffda 	b	3ea1e0 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0xa0>
  3ea274:	e1a00007 	mov	r0, r7
  3ea278:	e1a0100a 	mov	r1, sl
  3ea27c:	e58d4004 	str	r4, [sp, #4]
  3ea280:	eb0037ff 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  3ea284:	e2844050 	add	r4, r4, #80	; 0x50
  3ea288:	eaffffe7 	b	3ea22c <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE+0xec>
  3ea28c:	00a9b33c 	.word	0x00a9b33c
  3ea290:	00003748 	.word	0x00003748
