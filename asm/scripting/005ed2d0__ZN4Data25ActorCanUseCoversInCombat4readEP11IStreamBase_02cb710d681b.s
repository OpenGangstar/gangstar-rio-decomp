/* _ZN4Data25ActorCanUseCoversInCombat4readEP11IStreamBase
 * Data::ActorCanUseCoversInCombat::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35676
 * Address: 0x005ed2d0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCanUseCoversInCombat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35676
 * Status: analysis listing
 */

005ed2d0 <_ZN4Data25ActorCanUseCoversInCombat4readEP11IStreamBase>:
  5ed2d0:	e92d4070 	push	{r4, r5, r6, lr}
  5ed2d4:	e1a04001 	mov	r4, r1
  5ed2d8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed2dc:	e2801004 	add	r1, r0, #4	; 0x4
  5ed2e0:	e3a03000 	mov	r3, #0	; 0x0
  5ed2e4:	e1a05000 	mov	r5, r0
  5ed2e8:	e594c000 	ldr	ip, [r4]
  5ed2ec:	e1a00004 	mov	r0, r4
  5ed2f0:	e3a02004 	mov	r2, #4	; 0x4
  5ed2f4:	e1a0e00f 	mov	lr, pc
  5ed2f8:	e59cf014 	ldr	pc, [ip, #20]
  5ed2fc:	e3a03001 	mov	r3, #1	; 0x1
  5ed300:	e3530000 	cmp	r3, #0	; 0x0
  5ed304:	e58d3000 	str	r3, [sp]
  5ed308:	1a00000f 	bne	5ed34c <_ZN4Data25ActorCanUseCoversInCombat4readEP11IStreamBase+0x7c>
  5ed30c:	e2853005 	add	r3, r5, #5	; 0x5
  5ed310:	e2852006 	add	r2, r5, #6	; 0x6
  5ed314:	e5d20001 	ldrb	r0, [r2, #1]
  5ed318:	e1520003 	cmp	r2, r3
  5ed31c:	e5531001 	ldrb	r1, [r3, #-1]
  5ed320:	e0201001 	eor	r1, r0, r1
  5ed324:	e5431001 	strb	r1, [r3, #-1]
  5ed328:	e5d20001 	ldrb	r0, [r2, #1]
  5ed32c:	e0211000 	eor	r1, r1, r0
  5ed330:	e5c21001 	strb	r1, [r2, #1]
  5ed334:	e5530001 	ldrb	r0, [r3, #-1]
  5ed338:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed33c:	e0211000 	eor	r1, r1, r0
  5ed340:	e5431001 	strb	r1, [r3, #-1]
  5ed344:	e2833001 	add	r3, r3, #1	; 0x1
  5ed348:	8afffff1 	bhi	5ed314 <_ZN4Data25ActorCanUseCoversInCombat4readEP11IStreamBase+0x44>
  5ed34c:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed350:	e594c000 	ldr	ip, [r4]
  5ed354:	e3a02001 	mov	r2, #1	; 0x1
  5ed358:	e3a03000 	mov	r3, #0	; 0x0
  5ed35c:	e1a00004 	mov	r0, r4
  5ed360:	e2851008 	add	r1, r5, #8	; 0x8
  5ed364:	e1a0e00f 	mov	lr, pc
  5ed368:	e59cf014 	ldr	pc, [ip, #20]
  5ed36c:	e3a02004 	mov	r2, #4	; 0x4
  5ed370:	e3a03000 	mov	r3, #0	; 0x0
  5ed374:	e594c000 	ldr	ip, [r4]
  5ed378:	e1a00004 	mov	r0, r4
  5ed37c:	e1a01006 	mov	r1, r6
  5ed380:	e1a0e00f 	mov	lr, pc
  5ed384:	e59cf014 	ldr	pc, [ip, #20]
  5ed388:	e285500c 	add	r5, r5, #12	; 0xc
  5ed38c:	e1a00006 	mov	r0, r6
  5ed390:	eb00a382 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed394:	e59d1004 	ldr	r1, [sp, #4]
  5ed398:	e1a00005 	mov	r0, r5
  5ed39c:	ebfd6d61 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed3a0:	e1a00005 	mov	r0, r5
  5ed3a4:	eb00aace 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed3a8:	e59d2004 	ldr	r2, [sp, #4]
  5ed3ac:	e3a03000 	mov	r3, #0	; 0x0
  5ed3b0:	e1a01000 	mov	r1, r0
  5ed3b4:	e1a00004 	mov	r0, r4
  5ed3b8:	ebf68818 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed3bc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed3c0:	e8bd8070 	pop	{r4, r5, r6, pc}
