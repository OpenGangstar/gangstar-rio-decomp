/* _Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE
 * NativeBuyMoneyWithMoney(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15075
 * Address: 0x005b029c  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15075
 * Status: analysis listing
 */

005b029c <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE>:
  5b029c:	e92d4030 	push	{r4, r5, lr}
  5b02a0:	e590300c 	ldr	r3, [r0, #12]
  5b02a4:	e5900014 	ldr	r0, [r0, #20]
  5b02a8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b02ac:	e5933000 	ldr	r3, [r3]
  5b02b0:	e0800080 	add	r0, r0, r0, lsl #1
  5b02b4:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  5b02b8:	e0830100 	add	r0, r3, r0, lsl #2
  5b02bc:	e2422003 	sub	r2, r2, #3	; 0x3
  5b02c0:	e6ef2072 	uxtb	r2, r2
  5b02c4:	e3520001 	cmp	r2, #1	; 0x1
  5b02c8:	9a00005a 	bls	5b0438 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x19c>
  5b02cc:	e3a04000 	mov	r4, #0	; 0x0
  5b02d0:	e3e01000 	mvn	r1, #0	; 0x0
  5b02d4:	e28d200c 	add	r2, sp, #12	; 0xc
  5b02d8:	e1a00004 	mov	r0, r4
  5b02dc:	ebfb857e 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5b02e0:	e28d5010 	add	r5, sp, #16	; 0x10
  5b02e4:	e59f1188 	ldr	r1, [pc, #392]	; 5b0474 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1d8>
  5b02e8:	e08f1001 	add	r1, pc, r1
  5b02ec:	e5250010 	str	r0, [r5, #-16]!
  5b02f0:	e1a0000d 	mov	r0, sp
  5b02f4:	ebf91f6a 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5b02f8:	e59f3178 	ldr	r3, [pc, #376]	; 5b0478 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1dc>
  5b02fc:	e59f2178 	ldr	r2, [pc, #376]	; 5b047c <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1e0>
  5b0300:	e79f3003 	ldr	r3, [pc, r3]
  5b0304:	e79f2002 	ldr	r2, [pc, r2]
  5b0308:	e5933000 	ldr	r3, [r3]
  5b030c:	e2500000 	subs	r0, r0, #0	; 0x0
  5b0310:	13a00001 	movne	r0, #1	; 0x1
  5b0314:	e3530000 	cmp	r3, #0	; 0x0
  5b0318:	e5820000 	str	r0, [r2]
  5b031c:	0a000026 	beq	5b03bc <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x120>
  5b0320:	e1a00003 	mov	r0, r3
  5b0324:	ebfc1bc4 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5b0328:	e2504000 	subs	r4, r0, #0	; 0x0
  5b032c:	0a000022 	beq	5b03bc <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x120>
  5b0330:	e5943020 	ldr	r3, [r4, #32]
  5b0334:	e3530000 	cmp	r3, #0	; 0x0
  5b0338:	0a000007 	beq	5b035c <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0xc0>
  5b033c:	e3a01000 	mov	r1, #0	; 0x0
  5b0340:	ebfb5e9e 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  5b0344:	ebffa3aa 	bl	5991f4 <_Z12GetShopStatev>
  5b0348:	e3a01000 	mov	r1, #0	; 0x0
  5b034c:	ebf83cf5 	bl	3bf728 <_ZN16GSCustomShopMenu19GetBackUpCustomItemEN15ShopItemManager8BodyPartE>
  5b0350:	e1a01000 	mov	r1, r0
  5b0354:	e1a00004 	mov	r0, r4
  5b0358:	ebfb5d83 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5b035c:	e5943024 	ldr	r3, [r4, #36]
  5b0360:	e3530000 	cmp	r3, #0	; 0x0
  5b0364:	0a000008 	beq	5b038c <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0xf0>
  5b0368:	e3a01001 	mov	r1, #1	; 0x1
  5b036c:	e1a00004 	mov	r0, r4
  5b0370:	ebfb5e92 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  5b0374:	ebffa39e 	bl	5991f4 <_Z12GetShopStatev>
  5b0378:	e3a01001 	mov	r1, #1	; 0x1
  5b037c:	ebf83ce9 	bl	3bf728 <_ZN16GSCustomShopMenu19GetBackUpCustomItemEN15ShopItemManager8BodyPartE>
  5b0380:	e1a01000 	mov	r1, r0
  5b0384:	e1a00004 	mov	r0, r4
  5b0388:	ebfb5d77 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5b038c:	e5943028 	ldr	r3, [r4, #40]
  5b0390:	e3530000 	cmp	r3, #0	; 0x0
  5b0394:	0a000008 	beq	5b03bc <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x120>
  5b0398:	e3a01002 	mov	r1, #2	; 0x2
  5b039c:	e1a00004 	mov	r0, r4
  5b03a0:	ebfb5e86 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  5b03a4:	ebffa392 	bl	5991f4 <_Z12GetShopStatev>
  5b03a8:	e3a01002 	mov	r1, #2	; 0x2
  5b03ac:	ebf83cdd 	bl	3bf728 <_ZN16GSCustomShopMenu19GetBackUpCustomItemEN15ShopItemManager8BodyPartE>
  5b03b0:	e1a01000 	mov	r1, r0
  5b03b4:	e1a00004 	mov	r0, r4
  5b03b8:	ebfb5d6b 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5b03bc:	e59f30bc 	ldr	r3, [pc, #188]	; 5b0480 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1e4>
  5b03c0:	e79f3003 	ldr	r3, [pc, r3]
  5b03c4:	e5d33000 	ldrb	r3, [r3]
  5b03c8:	e3530000 	cmp	r3, #0	; 0x0
  5b03cc:	0a000011 	beq	5b0418 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x17c>
  5b03d0:	ebf7818d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b03d4:	e5903014 	ldr	r3, [r0, #20]
  5b03d8:	e3530000 	cmp	r3, #0	; 0x0
  5b03dc:	0a00001b 	beq	5b0450 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1b4>
  5b03e0:	e59f109c 	ldr	r1, [pc, #156]	; 5b0484 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x1e8>
  5b03e4:	e1a0000d 	mov	r0, sp
  5b03e8:	e08f1001 	add	r1, pc, r1
  5b03ec:	ebf91f2c 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5b03f0:	e3500000 	cmp	r0, #0	; 0x0
  5b03f4:	03a00003 	moveq	r0, #3	; 0x3
  5b03f8:	13a00004 	movne	r0, #4	; 0x4
  5b03fc:	ebffeb38 	bl	5ab0e4 <_Z23NativeSwitchShopFromIGMi>
  5b0400:	e59d0000 	ldr	r0, [sp]
  5b0404:	e28d1004 	add	r1, sp, #4	; 0x4
  5b0408:	e240000c 	sub	r0, r0, #12	; 0xc
  5b040c:	ebf95313 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5b0410:	e28dd014 	add	sp, sp, #20	; 0x14
  5b0414:	e8bd8030 	pop	{r4, r5, pc}
  5b0418:	ebf7817b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b041c:	e3a03001 	mov	r3, #1	; 0x1
  5b0420:	e28d1008 	add	r1, sp, #8	; 0x8
  5b0424:	e5c030c8 	strb	r3, [r0, #200]
  5b0428:	e59d0000 	ldr	r0, [sp]
  5b042c:	e240000c 	sub	r0, r0, #12	; 0xc
  5b0430:	ebf9530a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5b0434:	eafffff5 	b	5b0410 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x174>
  5b0438:	eb119e35 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5b043c:	e2504000 	subs	r4, r0, #0	; 0x0
  5b0440:	0affffa1 	beq	5b02cc <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x30>
  5b0444:	ebf70046 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b0448:	e0841000 	add	r1, r4, r0
  5b044c:	eaffffa0 	b	5b02d4 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x38>
  5b0450:	ebf7816d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0454:	e590301c 	ldr	r3, [r0, #28]
  5b0458:	e3530000 	cmp	r3, #0	; 0x0
  5b045c:	1affffdf 	bne	5b03e0 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x144>
  5b0460:	ebf78169 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0464:	e5903028 	ldr	r3, [r0, #40]
  5b0468:	e3530000 	cmp	r3, #0	; 0x0
  5b046c:	1affffdb 	bne	5b03e0 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x144>
  5b0470:	eaffffe2 	b	5b0400 <_Z23NativeBuyMoneyWithMoneyRKN7gameswf12FunctionCallE+0x164>
  5b0474:	0080ac0c 	.word	0x0080ac0c
  5b0478:	008d88ec 	.word	0x008d88ec
  5b047c:	008d788c 	.word	0x008d788c
  5b0480:	008d8e14 	.word	0x008d8e14
  5b0484:	0080ab0c 	.word	0x0080ab0c
