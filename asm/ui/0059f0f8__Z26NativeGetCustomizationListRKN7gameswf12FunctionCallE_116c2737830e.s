/* _Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE
 * NativeGetCustomizationList(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17227
 * Address: 0x0059f0f8  Size: 0x610
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17227
 * Status: analysis listing
 */

0059f0f8 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE>:
  59f0f8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  59f0fc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  59f100:	e1a06000 	mov	r6, r0
  59f104:	ebf7c774 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59f108:	e59f45e8 	ldr	r4, [pc, #1512]	; 59f6f8 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x600>
  59f10c:	e08f4004 	add	r4, pc, r4
  59f110:	e5902010 	ldr	r2, [r0, #16]
  59f114:	e5903014 	ldr	r3, [r0, #20]
  59f118:	e0622003 	rsb	r2, r2, r3
  59f11c:	e1b02122 	lsrs	r2, r2, #2
  59f120:	0a000013 	beq	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f124:	e5133004 	ldr	r3, [r3, #-4]
  59f128:	e3530000 	cmp	r3, #0	; 0x0
  59f12c:	0a000010 	beq	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f130:	e1a00003 	mov	r0, r3
  59f134:	e5933000 	ldr	r3, [r3]
  59f138:	e1a0e00f 	mov	lr, pc
  59f13c:	e593f008 	ldr	pc, [r3, #8]
  59f140:	e3500000 	cmp	r0, #0	; 0x0
  59f144:	0a00000a 	beq	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f148:	e59f55ac 	ldr	r5, [pc, #1452]	; 59f6fc <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x604>
  59f14c:	e7943005 	ldr	r3, [r4, r5]
  59f150:	e1500003 	cmp	r0, r3
  59f154:	1a000003 	bne	59f168 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x70>
  59f158:	ea000007 	b	59f17c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x84>
  59f15c:	e7943005 	ldr	r3, [r4, r5]
  59f160:	e1500003 	cmp	r0, r3
  59f164:	0a000004 	beq	59f17c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x84>
  59f168:	e5900004 	ldr	r0, [r0, #4]
  59f16c:	e3500000 	cmp	r0, #0	; 0x0
  59f170:	1afffff9 	bne	59f15c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x64>
  59f174:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59f178:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  59f17c:	ebf7c756 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59f180:	e5902010 	ldr	r2, [r0, #16]
  59f184:	e5903014 	ldr	r3, [r0, #20]
  59f188:	e0622003 	rsb	r2, r2, r3
  59f18c:	e1b02122 	lsrs	r2, r2, #2
  59f190:	0a00000e 	beq	59f1d0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0xd8>
  59f194:	e5138004 	ldr	r8, [r3, #-4]
  59f198:	e3580000 	cmp	r8, #0	; 0x0
  59f19c:	0a00000b 	beq	59f1d0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0xd8>
  59f1a0:	e5983000 	ldr	r3, [r8]
  59f1a4:	e1a00008 	mov	r0, r8
  59f1a8:	e1a0e00f 	mov	lr, pc
  59f1ac:	e593f008 	ldr	pc, [r3, #8]
  59f1b0:	e3500000 	cmp	r0, #0	; 0x0
  59f1b4:	0a000005 	beq	59f1d0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0xd8>
  59f1b8:	e7943005 	ldr	r3, [r4, r5]
  59f1bc:	e1500003 	cmp	r0, r3
  59f1c0:	0a000003 	beq	59f1d4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0xdc>
  59f1c4:	e5900004 	ldr	r0, [r0, #4]
  59f1c8:	e3500000 	cmp	r0, #0	; 0x0
  59f1cc:	1afffff9 	bne	59f1b8 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0xc0>
  59f1d0:	e3a08000 	mov	r8, #0	; 0x0
  59f1d4:	e596300c 	ldr	r3, [r6, #12]
  59f1d8:	e5960014 	ldr	r0, [r6, #20]
  59f1dc:	e2400001 	sub	r0, r0, #1	; 0x1
  59f1e0:	e5933000 	ldr	r3, [r3]
  59f1e4:	e0800080 	add	r0, r0, r0, lsl #1
  59f1e8:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  59f1ec:	e0830100 	add	r0, r3, r0, lsl #2
  59f1f0:	e2422003 	sub	r2, r2, #3	; 0x3
  59f1f4:	e6ef2072 	uxtb	r2, r2
  59f1f8:	e3520001 	cmp	r2, #1	; 0x1
  59f1fc:	83a01000 	movhi	r1, #0	; 0x0
  59f200:	9a0000e3 	bls	59f594 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x49c>
  59f204:	e28d701c 	add	r7, sp, #28	; 0x1c
  59f208:	e28d2024 	add	r2, sp, #36	; 0x24
  59f20c:	e1a00007 	mov	r0, r7
  59f210:	ebf9578c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  59f214:	e1a01007 	mov	r1, r7
  59f218:	e1a00008 	mov	r0, r8
  59f21c:	ebf88146 	bl	3bf73c <_ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  59f220:	e59d001c 	ldr	r0, [sp, #28]
  59f224:	e28d1020 	add	r1, sp, #32	; 0x20
  59f228:	e240000c 	sub	r0, r0, #12	; 0xc
  59f22c:	ebf9978b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59f230:	e596200c 	ldr	r2, [r6, #12]
  59f234:	e5960014 	ldr	r0, [r6, #20]
  59f238:	e3073aec 	movw	r3, #31468	; 0x7aec
  59f23c:	e59f14bc 	ldr	r1, [pc, #1212]	; 59f700 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x608>
  59f240:	e3403001 	movt	r3, #1	; 0x1
  59f244:	e2400001 	sub	r0, r0, #1	; 0x1
  59f248:	e5922000 	ldr	r2, [r2]
  59f24c:	e0800080 	add	r0, r0, r0, lsl #1
  59f250:	e794c001 	ldr	ip, [r4, r1]
  59f254:	e7d21100 	ldrb	r1, [r2, r0, lsl #2]
  59f258:	e0820100 	add	r0, r2, r0, lsl #2
  59f25c:	e59cc000 	ldr	ip, [ip]
  59f260:	e2411003 	sub	r1, r1, #3	; 0x3
  59f264:	e6ef1071 	uxtb	r1, r1
  59f268:	e79c7003 	ldr	r7, [ip, r3]
  59f26c:	e3510001 	cmp	r1, #1	; 0x1
  59f270:	9a0000c5 	bls	59f58c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x494>
  59f274:	e59f3488 	ldr	r3, [pc, #1160]	; 59f704 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x60c>
  59f278:	e7943003 	ldr	r3, [r4, r3]
  59f27c:	e5938000 	ldr	r8, [r3]
  59f280:	ebf7c715 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59f284:	e5902010 	ldr	r2, [r0, #16]
  59f288:	e5903014 	ldr	r3, [r0, #20]
  59f28c:	e0622003 	rsb	r2, r2, r3
  59f290:	e1b02122 	lsrs	r2, r2, #2
  59f294:	0a00000e 	beq	59f2d4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x1dc>
  59f298:	e513a004 	ldr	sl, [r3, #-4]
  59f29c:	e35a0000 	cmp	sl, #0	; 0x0
  59f2a0:	0a00000b 	beq	59f2d4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x1dc>
  59f2a4:	e59a3000 	ldr	r3, [sl]
  59f2a8:	e1a0000a 	mov	r0, sl
  59f2ac:	e1a0e00f 	mov	lr, pc
  59f2b0:	e593f008 	ldr	pc, [r3, #8]
  59f2b4:	e3500000 	cmp	r0, #0	; 0x0
  59f2b8:	0a000005 	beq	59f2d4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x1dc>
  59f2bc:	e7943005 	ldr	r3, [r4, r5]
  59f2c0:	e1500003 	cmp	r0, r3
  59f2c4:	0a000003 	beq	59f2d8 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x1e0>
  59f2c8:	e5900004 	ldr	r0, [r0, #4]
  59f2cc:	e3500000 	cmp	r0, #0	; 0x0
  59f2d0:	1afffff9 	bne	59f2bc <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x1c4>
  59f2d4:	e3a0a000 	mov	sl, #0	; 0x0
  59f2d8:	e5da1050 	ldrb	r1, [sl, #80]
  59f2dc:	e3510000 	cmp	r1, #0	; 0x0
  59f2e0:	1a00003d 	bne	59f3dc <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x2e4>
  59f2e4:	e596300c 	ldr	r3, [r6, #12]
  59f2e8:	e2874054 	add	r4, r7, #84	; 0x54
  59f2ec:	e5962014 	ldr	r2, [r6, #20]
  59f2f0:	e58d1004 	str	r1, [sp, #4]
  59f2f4:	e2422001 	sub	r2, r2, #1	; 0x1
  59f2f8:	e58d1008 	str	r1, [sp, #8]
  59f2fc:	e58d100c 	str	r1, [sp, #12]
  59f300:	e5933000 	ldr	r3, [r3]
  59f304:	e0822082 	add	r2, r2, r2, lsl #1
  59f308:	e0830102 	add	r0, r3, r2, lsl #2
  59f30c:	e7d33102 	ldrb	r3, [r3, r2, lsl #2]
  59f310:	e2433003 	sub	r3, r3, #3	; 0x3
  59f314:	e6ef3073 	uxtb	r3, r3
  59f318:	e3530001 	cmp	r3, #1	; 0x1
  59f31c:	9a000073 	bls	59f4f0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x3f8>
  59f320:	e1a00004 	mov	r0, r4
  59f324:	ebf9635e 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f328:	e3500000 	cmp	r0, #0	; 0x0
  59f32c:	1a00004a 	bne	59f45c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x364>
  59f330:	e5974018 	ldr	r4, [r7, #24]
  59f334:	e28d5004 	add	r5, sp, #4	; 0x4
  59f338:	e597301c 	ldr	r3, [r7, #28]
  59f33c:	e28da018 	add	sl, sp, #24	; 0x18
  59f340:	e1a00004 	mov	r0, r4
  59f344:	e1a01008 	mov	r1, r8
  59f348:	e1530004 	cmp	r3, r4
  59f34c:	0a00000a 	beq	59f37c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x284>
  59f350:	e5943000 	ldr	r3, [r4]
  59f354:	e1a0e00f 	mov	lr, pc
  59f358:	e593f000 	ldr	pc, [r3]
  59f35c:	e3500000 	cmp	r0, #0	; 0x0
  59f360:	1a000017 	bne	59f3c4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x2cc>
  59f364:	e2844050 	add	r4, r4, #80	; 0x50
  59f368:	e597301c 	ldr	r3, [r7, #28]
  59f36c:	e1a00004 	mov	r0, r4
  59f370:	e1a01008 	mov	r1, r8
  59f374:	e1530004 	cmp	r3, r4
  59f378:	1afffff4 	bne	59f350 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x258>
  59f37c:	e5963014 	ldr	r3, [r6, #20]
  59f380:	e596200c 	ldr	r2, [r6, #12]
  59f384:	e0833083 	add	r3, r3, r3, lsl #1
  59f388:	e5922000 	ldr	r2, [r2]
  59f38c:	e1a03103 	lsl	r3, r3, #2
  59f390:	e0821003 	add	r1, r2, r3
  59f394:	e19230d3 	ldrsb	r3, [r2, r3]
  59f398:	e3530005 	cmp	r3, #5	; 0x5
  59f39c:	13a00000 	movne	r0, #0	; 0x0
  59f3a0:	05910004 	ldreq	r0, [r1, #4]
  59f3a4:	e1a01005 	mov	r1, r5
  59f3a8:	ebfff1d8 	bl	59bb10 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE>
  59f3ac:	e59d0004 	ldr	r0, [sp, #4]
  59f3b0:	e3500000 	cmp	r0, #0	; 0x0
  59f3b4:	0affff6e 	beq	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f3b8:	e3a01000 	mov	r1, #0	; 0x0
  59f3bc:	ebf7b3ef 	bl	38c380 <_Z10CustomFreePvi>
  59f3c0:	eaffff6b 	b	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f3c4:	e1a00005 	mov	r0, r5
  59f3c8:	e1a0100a 	mov	r1, sl
  59f3cc:	e58d4018 	str	r4, [sp, #24]
  59f3d0:	ebf963ab 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  59f3d4:	e2844050 	add	r4, r4, #80	; 0x50
  59f3d8:	eaffffe2 	b	59f368 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x270>
  59f3dc:	e596300c 	ldr	r3, [r6, #12]
  59f3e0:	e2874054 	add	r4, r7, #84	; 0x54
  59f3e4:	e5962014 	ldr	r2, [r6, #20]
  59f3e8:	e2422001 	sub	r2, r2, #1	; 0x1
  59f3ec:	e5933000 	ldr	r3, [r3]
  59f3f0:	e0822082 	add	r2, r2, r2, lsl #1
  59f3f4:	e7d31102 	ldrb	r1, [r3, r2, lsl #2]
  59f3f8:	e0830102 	add	r0, r3, r2, lsl #2
  59f3fc:	e2411003 	sub	r1, r1, #3	; 0x3
  59f400:	e6ef1071 	uxtb	r1, r1
  59f404:	e3510001 	cmp	r1, #1	; 0x1
  59f408:	83a01000 	movhi	r1, #0	; 0x0
  59f40c:	9a000063 	bls	59f5a0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x4a8>
  59f410:	e1a00004 	mov	r0, r4
  59f414:	ebf96322 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f418:	e2504000 	subs	r4, r0, #0	; 0x0
  59f41c:	1a00003a 	bne	59f50c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x414>
  59f420:	e5963014 	ldr	r3, [r6, #20]
  59f424:	e596200c 	ldr	r2, [r6, #12]
  59f428:	e0833083 	add	r3, r3, r3, lsl #1
  59f42c:	e5922000 	ldr	r2, [r2]
  59f430:	e1a03103 	lsl	r3, r3, #2
  59f434:	e0821003 	add	r1, r2, r3
  59f438:	e19230d3 	ldrsb	r3, [r2, r3]
  59f43c:	e3530005 	cmp	r3, #5	; 0x5
  59f440:	05914004 	ldreq	r4, [r1, #4]
  59f444:	ebffe76a 	bl	5991f4 <_Z12GetShopStatev>
  59f448:	e590104c 	ldr	r1, [r0, #76]
  59f44c:	e1a00004 	mov	r0, r4
  59f450:	e281100c 	add	r1, r1, #12	; 0xc
  59f454:	ebfff1ad 	bl	59bb10 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE>
  59f458:	eaffff45 	b	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f45c:	e596300c 	ldr	r3, [r6, #12]
  59f460:	e287405c 	add	r4, r7, #92	; 0x5c
  59f464:	e5962014 	ldr	r2, [r6, #20]
  59f468:	e2422001 	sub	r2, r2, #1	; 0x1
  59f46c:	e5933000 	ldr	r3, [r3]
  59f470:	e0822082 	add	r2, r2, r2, lsl #1
  59f474:	e7d31102 	ldrb	r1, [r3, r2, lsl #2]
  59f478:	e0830102 	add	r0, r3, r2, lsl #2
  59f47c:	e2411003 	sub	r1, r1, #3	; 0x3
  59f480:	e6ef1071 	uxtb	r1, r1
  59f484:	e3510001 	cmp	r1, #1	; 0x1
  59f488:	83a01000 	movhi	r1, #0	; 0x0
  59f48c:	9a00008d 	bls	59f6c8 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x5d0>
  59f490:	e1a00004 	mov	r0, r4
  59f494:	ebf96302 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f498:	e3500000 	cmp	r0, #0	; 0x0
  59f49c:	1a000063 	bne	59f630 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x538>
  59f4a0:	e5974024 	ldr	r4, [r7, #36]
  59f4a4:	e28d5004 	add	r5, sp, #4	; 0x4
  59f4a8:	e28da014 	add	sl, sp, #20	; 0x14
  59f4ac:	e5973028 	ldr	r3, [r7, #40]
  59f4b0:	e1a00004 	mov	r0, r4
  59f4b4:	e1a01008 	mov	r1, r8
  59f4b8:	e1530004 	cmp	r3, r4
  59f4bc:	0affffae 	beq	59f37c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x284>
  59f4c0:	e5943000 	ldr	r3, [r4]
  59f4c4:	e1a0e00f 	mov	lr, pc
  59f4c8:	e593f000 	ldr	pc, [r3]
  59f4cc:	e3500000 	cmp	r0, #0	; 0x0
  59f4d0:	02844050 	addeq	r4, r4, #80	; 0x50
  59f4d4:	0afffff4 	beq	59f4ac <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x3b4>
  59f4d8:	e1a00005 	mov	r0, r5
  59f4dc:	e1a0100a 	mov	r1, sl
  59f4e0:	e58d4014 	str	r4, [sp, #20]
  59f4e4:	ebf96366 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  59f4e8:	e2844050 	add	r4, r4, #80	; 0x50
  59f4ec:	eaffffee 	b	59f4ac <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x3b4>
  59f4f0:	eb11e207 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f4f4:	e1a01000 	mov	r1, r0
  59f4f8:	e1a00004 	mov	r0, r4
  59f4fc:	ebf962e8 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f500:	e3500000 	cmp	r0, #0	; 0x0
  59f504:	0affff89 	beq	59f330 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x238>
  59f508:	eaffffd3 	b	59f45c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x364>
  59f50c:	e596300c 	ldr	r3, [r6, #12]
  59f510:	e287405c 	add	r4, r7, #92	; 0x5c
  59f514:	e5962014 	ldr	r2, [r6, #20]
  59f518:	e2422001 	sub	r2, r2, #1	; 0x1
  59f51c:	e5933000 	ldr	r3, [r3]
  59f520:	e0822082 	add	r2, r2, r2, lsl #1
  59f524:	e7d31102 	ldrb	r1, [r3, r2, lsl #2]
  59f528:	e0830102 	add	r0, r3, r2, lsl #2
  59f52c:	e2411003 	sub	r1, r1, #3	; 0x3
  59f530:	e6ef1071 	uxtb	r1, r1
  59f534:	e3510001 	cmp	r1, #1	; 0x1
  59f538:	83a01000 	movhi	r1, #0	; 0x0
  59f53c:	9a000064 	bls	59f6d4 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x5dc>
  59f540:	e1a00004 	mov	r0, r4
  59f544:	ebf962d6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f548:	e2504000 	subs	r4, r0, #0	; 0x0
  59f54c:	1a000016 	bne	59f5ac <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x4b4>
  59f550:	e5963014 	ldr	r3, [r6, #20]
  59f554:	e596200c 	ldr	r2, [r6, #12]
  59f558:	e0833083 	add	r3, r3, r3, lsl #1
  59f55c:	e5922000 	ldr	r2, [r2]
  59f560:	e1a03103 	lsl	r3, r3, #2
  59f564:	e0821003 	add	r1, r2, r3
  59f568:	e19230d3 	ldrsb	r3, [r2, r3]
  59f56c:	e3530005 	cmp	r3, #5	; 0x5
  59f570:	05914004 	ldreq	r4, [r1, #4]
  59f574:	ebffe71e 	bl	5991f4 <_Z12GetShopStatev>
  59f578:	e590104c 	ldr	r1, [r0, #76]
  59f57c:	e1a00004 	mov	r0, r4
  59f580:	e2811018 	add	r1, r1, #24	; 0x18
  59f584:	ebfff161 	bl	59bb10 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE>
  59f588:	eafffef9 	b	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f58c:	eb11e1e0 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f590:	eaffff37 	b	59f274 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x17c>
  59f594:	eb11e1de 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f598:	e1a01000 	mov	r1, r0
  59f59c:	eaffff18 	b	59f204 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x10c>
  59f5a0:	eb11e1db 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f5a4:	e1a01000 	mov	r1, r0
  59f5a8:	eaffff98 	b	59f410 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x318>
  59f5ac:	e596300c 	ldr	r3, [r6, #12]
  59f5b0:	e2877058 	add	r7, r7, #88	; 0x58
  59f5b4:	e5962014 	ldr	r2, [r6, #20]
  59f5b8:	e2422001 	sub	r2, r2, #1	; 0x1
  59f5bc:	e5933000 	ldr	r3, [r3]
  59f5c0:	e0822082 	add	r2, r2, r2, lsl #1
  59f5c4:	e7d31102 	ldrb	r1, [r3, r2, lsl #2]
  59f5c8:	e0830102 	add	r0, r3, r2, lsl #2
  59f5cc:	e2411003 	sub	r1, r1, #3	; 0x3
  59f5d0:	e6ef1071 	uxtb	r1, r1
  59f5d4:	e3510001 	cmp	r1, #1	; 0x1
  59f5d8:	83a01000 	movhi	r1, #0	; 0x0
  59f5dc:	9a000042 	bls	59f6ec <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x5f4>
  59f5e0:	e1a00007 	mov	r0, r7
  59f5e4:	ebf962ae 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f5e8:	e3500000 	cmp	r0, #0	; 0x0
  59f5ec:	1afffee0 	bne	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f5f0:	e5963014 	ldr	r3, [r6, #20]
  59f5f4:	e596200c 	ldr	r2, [r6, #12]
  59f5f8:	e0833083 	add	r3, r3, r3, lsl #1
  59f5fc:	e5922000 	ldr	r2, [r2]
  59f600:	e1a03103 	lsl	r3, r3, #2
  59f604:	e0821003 	add	r1, r2, r3
  59f608:	e19230d3 	ldrsb	r3, [r2, r3]
  59f60c:	e3530005 	cmp	r3, #5	; 0x5
  59f610:	11a04000 	movne	r4, r0
  59f614:	05914004 	ldreq	r4, [r1, #4]
  59f618:	ebffe6f5 	bl	5991f4 <_Z12GetShopStatev>
  59f61c:	e590104c 	ldr	r1, [r0, #76]
  59f620:	e1a00004 	mov	r0, r4
  59f624:	e2811024 	add	r1, r1, #36	; 0x24
  59f628:	ebfff138 	bl	59bb10 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE>
  59f62c:	eafffed0 	b	59f174 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x7c>
  59f630:	e596300c 	ldr	r3, [r6, #12]
  59f634:	e2874058 	add	r4, r7, #88	; 0x58
  59f638:	e5962014 	ldr	r2, [r6, #20]
  59f63c:	e2422001 	sub	r2, r2, #1	; 0x1
  59f640:	e5933000 	ldr	r3, [r3]
  59f644:	e0822082 	add	r2, r2, r2, lsl #1
  59f648:	e7d31102 	ldrb	r1, [r3, r2, lsl #2]
  59f64c:	e0830102 	add	r0, r3, r2, lsl #2
  59f650:	e2411003 	sub	r1, r1, #3	; 0x3
  59f654:	e6ef1071 	uxtb	r1, r1
  59f658:	e3510001 	cmp	r1, #1	; 0x1
  59f65c:	83a01000 	movhi	r1, #0	; 0x0
  59f660:	9a00001e 	bls	59f6e0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x5e8>
  59f664:	e1a00004 	mov	r0, r4
  59f668:	ebf9628d 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59f66c:	e3500000 	cmp	r0, #0	; 0x0
  59f670:	128d5004 	addne	r5, sp, #4	; 0x4
  59f674:	1affff40 	bne	59f37c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x284>
  59f678:	e5974030 	ldr	r4, [r7, #48]
  59f67c:	e28d5004 	add	r5, sp, #4	; 0x4
  59f680:	e28da010 	add	sl, sp, #16	; 0x10
  59f684:	e5973034 	ldr	r3, [r7, #52]
  59f688:	e1a00004 	mov	r0, r4
  59f68c:	e1a01008 	mov	r1, r8
  59f690:	e1530004 	cmp	r3, r4
  59f694:	0affff38 	beq	59f37c <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x284>
  59f698:	e5943000 	ldr	r3, [r4]
  59f69c:	e1a0e00f 	mov	lr, pc
  59f6a0:	e593f000 	ldr	pc, [r3]
  59f6a4:	e3500000 	cmp	r0, #0	; 0x0
  59f6a8:	02844050 	addeq	r4, r4, #80	; 0x50
  59f6ac:	0afffff4 	beq	59f684 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x58c>
  59f6b0:	e1a00005 	mov	r0, r5
  59f6b4:	e1a0100a 	mov	r1, sl
  59f6b8:	e58d4010 	str	r4, [sp, #16]
  59f6bc:	ebf962f0 	bl	3f8284 <_ZNSt6vectorIP10CustomItem13GameAllocatorIS1_EE9push_backERKS1_>
  59f6c0:	e2844050 	add	r4, r4, #80	; 0x50
  59f6c4:	eaffffee 	b	59f684 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x58c>
  59f6c8:	eb11e191 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f6cc:	e1a01000 	mov	r1, r0
  59f6d0:	eaffff6e 	b	59f490 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x398>
  59f6d4:	eb11e18e 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f6d8:	e1a01000 	mov	r1, r0
  59f6dc:	eaffff97 	b	59f540 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x448>
  59f6e0:	eb11e18b 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f6e4:	e1a01000 	mov	r1, r0
  59f6e8:	eaffffdd 	b	59f664 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x56c>
  59f6ec:	eb11e188 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59f6f0:	e1a01000 	mov	r1, r0
  59f6f4:	eaffffb9 	b	59f5e0 <_Z26NativeGetCustomizationListRKN7gameswf12FunctionCallE+0x4e8>
  59f6f8:	008e6398 	.word	0x008e6398
  59f6fc:	00003ae4 	.word	0x00003ae4
  59f700:	000047e0 	.word	0x000047e0
  59f704:	00003748 	.word	0x00003748
