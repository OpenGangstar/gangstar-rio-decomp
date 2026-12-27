/* _ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GameObjectManager::Load(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32264
 * Address: 0x005daa68  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 32264
 * Status: analysis listing
 */

005daa68 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5daa68:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5daa6c:	e59f21a8 	ldr	r2, [pc, #424]	; 5dac1c <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b4>
  5daa70:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  5daa74:	e59fa1a4 	ldr	sl, [pc, #420]	; 5dac20 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b8>
  5daa78:	e24dd004 	sub	sp, sp, #4	; 0x4
  5daa7c:	e1a07000 	mov	r7, r0
  5daa80:	e08fa00a 	add	sl, pc, sl
  5daa84:	e28d9020 	add	r9, sp, #32	; 0x20
  5daa88:	e58d2004 	str	r2, [sp, #4]
  5daa8c:	e2499004 	sub	r9, r9, #4	; 0x4
  5daa90:	e59dc004 	ldr	ip, [sp, #4]
  5daa94:	e28d4010 	add	r4, sp, #16	; 0x10
  5daa98:	e3a02001 	mov	r2, #1	; 0x1
  5daa9c:	e2444004 	sub	r4, r4, #4	; 0x4
  5daaa0:	e1a00009 	mov	r0, r9
  5daaa4:	e79a300c 	ldr	r3, [sl, ip]
  5daaa8:	e5933000 	ldr	r3, [r3]
  5daaac:	e58d343c 	str	r3, [sp, #1084]
  5daab0:	e5911000 	ldr	r1, [r1]
  5daab4:	ebfd6ddf 	bl	536238 <_ZN9ResStreamC1EPKci>
  5daab8:	e3a02000 	mov	r2, #0	; 0x0
  5daabc:	e1a01009 	mov	r1, r9
  5daac0:	e1a00004 	mov	r0, r4
  5daac4:	ebfd69e8 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5daac8:	e1a00004 	mov	r0, r4
  5daacc:	ebfd6a45 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5daad0:	e59f314c 	ldr	r3, [pc, #332]	; 5dac24 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1bc>
  5daad4:	e79a3003 	ldr	r3, [sl, r3]
  5daad8:	e5932000 	ldr	r2, [r3]
  5daadc:	e3500000 	cmp	r0, #0	; 0x0
  5daae0:	e0802002 	add	r2, r0, r2
  5daae4:	e1a08000 	mov	r8, r0
  5daae8:	e5832000 	str	r2, [r3]
  5daaec:	da000033 	ble	5dabc0 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x158>
  5daaf0:	e3a06000 	mov	r6, #0	; 0x0
  5daaf4:	ea00001b 	b	5dab68 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x100>
  5daaf8:	e1a01004 	mov	r1, r4
  5daafc:	e1a00007 	mov	r0, r7
  5dab00:	eb0004bc 	bl	5dbdf8 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  5dab04:	e1a05000 	mov	r5, r0
  5dab08:	e1a00004 	mov	r0, r4
  5dab0c:	ebfd6a03 	bl	535320 <_ZNK10DataStream4TellEv>
  5dab10:	e15b0000 	cmp	fp, r0
  5dab14:	0a000003 	beq	5dab28 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc0>
  5dab18:	e1a0100b 	mov	r1, fp
  5dab1c:	e1a00004 	mov	r0, r4
  5dab20:	e3a02000 	mov	r2, #0	; 0x0
  5dab24:	ebfd69f6 	bl	535304 <_ZN10DataStream4SeekEii>
  5dab28:	e3550000 	cmp	r5, #0	; 0x0
  5dab2c:	0a00000a 	beq	5dab5c <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf4>
  5dab30:	e5953008 	ldr	r3, [r5, #8]
  5dab34:	e3130001 	tst	r3, #1	; 0x1
  5dab38:	1a000001 	bne	5dab44 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdc>
  5dab3c:	e3130002 	tst	r3, #2	; 0x2
  5dab40:	0a00002f 	beq	5dac04 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x19c>
  5dab44:	e1a00005 	mov	r0, r5
  5dab48:	ebf7c059 	bl	3cacb4 <_ZNK11LevelObject15getFrameActionsEv>
  5dab4c:	e1a01005 	mov	r1, r5
  5dab50:	e1a02000 	mov	r2, r0
  5dab54:	e1a00007 	mov	r0, r7
  5dab58:	eb000c3e 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  5dab5c:	e2866001 	add	r6, r6, #1	; 0x1
  5dab60:	e1560008 	cmp	r6, r8
  5dab64:	0a000015 	beq	5dabc0 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x158>
  5dab68:	e1a00004 	mov	r0, r4
  5dab6c:	ebfd6a1d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dab70:	e1a0b000 	mov	fp, r0
  5dab74:	e1a00004 	mov	r0, r4
  5dab78:	ebfd69e8 	bl	535320 <_ZNK10DataStream4TellEv>
  5dab7c:	e080b00b 	add	fp, r0, fp
  5dab80:	e1a00004 	mov	r0, r4
  5dab84:	ebfd6b7a 	bl	535974 <_ZN10DataStream5Peek4Ev>
  5dab88:	e240000e 	sub	r0, r0, #14	; 0xe
  5dab8c:	e3500001 	cmp	r0, #1	; 0x1
  5dab90:	8affffd8 	bhi	5daaf8 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  5dab94:	e1a00004 	mov	r0, r4
  5dab98:	ebfd69e0 	bl	535320 <_ZNK10DataStream4TellEv>
  5dab9c:	e15b0000 	cmp	fp, r0
  5daba0:	0affffed 	beq	5dab5c <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf4>
  5daba4:	e1a0100b 	mov	r1, fp
  5daba8:	e1a00004 	mov	r0, r4
  5dabac:	e3a02000 	mov	r2, #0	; 0x0
  5dabb0:	e2866001 	add	r6, r6, #1	; 0x1
  5dabb4:	ebfd69d2 	bl	535304 <_ZN10DataStream4SeekEii>
  5dabb8:	e1560008 	cmp	r6, r8
  5dabbc:	1affffe9 	bne	5dab68 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x100>
  5dabc0:	e1a00007 	mov	r0, r7
  5dabc4:	eb000018 	bl	5dac2c <_ZN17GameObjectManager20ConnectTeleportNodesEv>
  5dabc8:	e59f3058 	ldr	r3, [pc, #88]	; 5dac28 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c0>
  5dabcc:	e1a00009 	mov	r0, r9
  5dabd0:	e79a3003 	ldr	r3, [sl, r3]
  5dabd4:	e2833008 	add	r3, r3, #8	; 0x8
  5dabd8:	e58d300c 	str	r3, [sp, #12]
  5dabdc:	ebfd6dc8 	bl	536304 <_ZN9ResStreamD1Ev>
  5dabe0:	e59d2004 	ldr	r2, [sp, #4]
  5dabe4:	e79a3002 	ldr	r3, [sl, r2]
  5dabe8:	e59d243c 	ldr	r2, [sp, #1084]
  5dabec:	e5933000 	ldr	r3, [r3]
  5dabf0:	e1520003 	cmp	r2, r3
  5dabf4:	1a000007 	bne	5dac18 <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b0>
  5dabf8:	e28dd044 	add	sp, sp, #68	; 0x44
  5dabfc:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5dac00:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5dac04:	e1a01005 	mov	r1, r5
  5dac08:	e1a00007 	mov	r0, r7
  5dac0c:	e3a02002 	mov	r2, #2	; 0x2
  5dac10:	eb000c10 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  5dac14:	eaffffd0 	b	5dab5c <_ZN17GameObjectManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf4>
  5dac18:	ebf65783 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5dac1c:	00004038 	.word	0x00004038
  5dac20:	008aaa24 	.word	0x008aaa24
  5dac24:	00001a84 	.word	0x00001a84
  5dac28:	00003058 	.word	0x00003058
