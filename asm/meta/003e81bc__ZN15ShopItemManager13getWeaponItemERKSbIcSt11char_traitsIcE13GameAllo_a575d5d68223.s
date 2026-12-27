/* _ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::getWeaponItem(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33166
 * Address: 0x003e81bc  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33166
 * Status: analysis listing
 */

003e81bc <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e81bc:	e59f2104 	ldr	r2, [pc, #260]	; 3e82c8 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  3e81c0:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e81c4:	e79f2002 	ldr	r2, [pc, r2]
  3e81c8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3e81cc:	e5904000 	ldr	r4, [r0]
  3e81d0:	e5922000 	ldr	r2, [r2]
  3e81d4:	e3403001 	movt	r3, #1	; 0x1
  3e81d8:	e1a08000 	mov	r8, r0
  3e81dc:	e1a0a001 	mov	sl, r1
  3e81e0:	e7929003 	ldr	r9, [r2, r3]
  3e81e4:	e5983004 	ldr	r3, [r8, #4]
  3e81e8:	e1a00009 	mov	r0, r9
  3e81ec:	e1a07004 	mov	r7, r4
  3e81f0:	e1530004 	cmp	r3, r4
  3e81f4:	0a000013 	beq	3e8248 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  3e81f8:	e5941004 	ldr	r1, [r4, #4]
  3e81fc:	e2844050 	add	r4, r4, #80	; 0x50
  3e8200:	eb04f0d0 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e8204:	e59a6000 	ldr	r6, [sl]
  3e8208:	e1a0b000 	mov	fp, r0
  3e820c:	ebfe20d4 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e8210:	e1a0100b 	mov	r1, fp
  3e8214:	e1a05000 	mov	r5, r0
  3e8218:	e1a00006 	mov	r0, r6
  3e821c:	e516600c 	ldr	r6, [r6, #-12]
  3e8220:	e1550006 	cmp	r5, r6
  3e8224:	31a02005 	movcc	r2, r5
  3e8228:	21a02006 	movcs	r2, r6
  3e822c:	ebfe22b8 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e8230:	e3500000 	cmp	r0, #0	; 0x0
  3e8234:	1affffea 	bne	3e81e4 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e8238:	e1560005 	cmp	r6, r5
  3e823c:	1affffe8 	bne	3e81e4 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e8240:	e1a00007 	mov	r0, r7
  3e8244:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e8248:	e598400c 	ldr	r4, [r8, #12]
  3e824c:	e5983010 	ldr	r3, [r8, #16]
  3e8250:	e1a00009 	mov	r0, r9
  3e8254:	e1a07004 	mov	r7, r4
  3e8258:	e1530004 	cmp	r3, r4
  3e825c:	0a000016 	beq	3e82bc <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x100>
  3e8260:	e5941004 	ldr	r1, [r4, #4]
  3e8264:	e2844050 	add	r4, r4, #80	; 0x50
  3e8268:	eb04f0b6 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e826c:	e59a6000 	ldr	r6, [sl]
  3e8270:	e1a0b000 	mov	fp, r0
  3e8274:	ebfe20ba 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e8278:	e1a0100b 	mov	r1, fp
  3e827c:	e1a05000 	mov	r5, r0
  3e8280:	e1a00006 	mov	r0, r6
  3e8284:	e516600c 	ldr	r6, [r6, #-12]
  3e8288:	e1550006 	cmp	r5, r6
  3e828c:	31a02005 	movcc	r2, r5
  3e8290:	21a02006 	movcs	r2, r6
  3e8294:	ebfe229e 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e8298:	e3500000 	cmp	r0, #0	; 0x0
  3e829c:	1affffea 	bne	3e824c <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  3e82a0:	e1560005 	cmp	r6, r5
  3e82a4:	0affffe5 	beq	3e8240 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x84>
  3e82a8:	e5983010 	ldr	r3, [r8, #16]
  3e82ac:	e1a00009 	mov	r0, r9
  3e82b0:	e1a07004 	mov	r7, r4
  3e82b4:	e1530004 	cmp	r3, r4
  3e82b8:	1affffe8 	bne	3e8260 <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa4>
  3e82bc:	e3a07000 	mov	r7, #0	; 0x0
  3e82c0:	e1a00007 	mov	r0, r7
  3e82c4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e82c8:	00aa1ac0 	.word	0x00aa1ac0
