/* _ZN13LightZoneInfo7addTimeEi
 * LightZoneInfo::addTime(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16406
 * Address: 0x0050f04c  Size: 0x5b8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16406
 * Status: analysis listing
 */

0050f04c <_ZN13LightZoneInfo7addTimeEi>:
  50f04c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50f050:	e1a04001 	mov	r4, r1
  50f054:	e590301c 	ldr	r3, [r0, #28]
  50f058:	e24ddf47 	sub	sp, sp, #284	; 0x11c
  50f05c:	e5901018 	ldr	r1, [r0, #24]
  50f060:	e1a06000 	mov	r6, r0
  50f064:	e0613003 	rsb	r3, r1, r3
  50f068:	e1a031c3 	asr	r3, r3, #3
  50f06c:	e0832183 	add	r2, r3, r3, lsl #3
  50f070:	e0833082 	add	r3, r3, r2, lsl #1
  50f074:	e0633483 	rsb	r3, r3, r3, lsl #9
  50f078:	e0833903 	add	r3, r3, r3, lsl #18
  50f07c:	e2635000 	rsb	r5, r3, #0	; 0x0
  50f080:	e3550000 	cmp	r5, #0	; 0x0
  50f084:	0a00000d 	beq	50f0c0 <_ZN13LightZoneInfo7addTimeEi+0x74>
  50f088:	e5913000 	ldr	r3, [r1]
  50f08c:	e1530004 	cmp	r3, r4
  50f090:	03a07000 	moveq	r7, #0	; 0x0
  50f094:	0a00006e 	beq	50f254 <_ZN13LightZoneInfo7addTimeEi+0x208>
  50f098:	e3a030d8 	mov	r3, #216	; 0xd8
  50f09c:	e3a07000 	mov	r7, #0	; 0x0
  50f0a0:	ea000003 	b	50f0b4 <_ZN13LightZoneInfo7addTimeEi+0x68>
  50f0a4:	e7912003 	ldr	r2, [r1, r3]
  50f0a8:	e28330d8 	add	r3, r3, #216	; 0xd8
  50f0ac:	e1520004 	cmp	r2, r4
  50f0b0:	0a000067 	beq	50f254 <_ZN13LightZoneInfo7addTimeEi+0x208>
  50f0b4:	e2877001 	add	r7, r7, #1	; 0x1
  50f0b8:	e1570005 	cmp	r7, r5
  50f0bc:	1afffff8 	bne	50f0a4 <_ZN13LightZoneInfo7addTimeEi+0x58>
  50f0c0:	e28d8020 	add	r8, sp, #32	; 0x20
  50f0c4:	e1a00008 	mov	r0, r8
  50f0c8:	ebfff9b3 	bl	50d79c <_ZN11TimedValuesC1Ev>
  50f0cc:	e596701c 	ldr	r7, [r6, #28]
  50f0d0:	e596a020 	ldr	sl, [r6, #32]
  50f0d4:	e157000a 	cmp	r7, sl
  50f0d8:	0a000064 	beq	50f270 <_ZN13LightZoneInfo7addTimeEi+0x224>
  50f0dc:	e3570000 	cmp	r7, #0	; 0x0
  50f0e0:	0a000003 	beq	50f0f4 <_ZN13LightZoneInfo7addTimeEi+0xa8>
  50f0e4:	e1a00007 	mov	r0, r7
  50f0e8:	e1a01008 	mov	r1, r8
  50f0ec:	ebfffd6f 	bl	50e6b0 <_ZN11TimedValuesC1ERKS_>
  50f0f0:	e596701c 	ldr	r7, [r6, #28]
  50f0f4:	e28770d8 	add	r7, r7, #216	; 0xd8
  50f0f8:	e586701c 	str	r7, [r6, #28]
  50f0fc:	e59d0030 	ldr	r0, [sp, #48]
  50f100:	e3500000 	cmp	r0, #0	; 0x0
  50f104:	0a000000 	beq	50f10c <_ZN13LightZoneInfo7addTimeEi+0xc0>
  50f108:	ebf9f555 	bl	38c664 <_ZdlPv>
  50f10c:	e3a070d8 	mov	r7, #216	; 0xd8
  50f110:	e5963018 	ldr	r3, [r6, #24]
  50f114:	e28d80fc 	add	r8, sp, #252	; 0xfc
  50f118:	e0070597 	mul	r7, r7, r5
  50f11c:	e1a00008 	mov	r0, r8
  50f120:	e7834007 	str	r4, [r3, r7]
  50f124:	e59f34cc 	ldr	r3, [pc, #1228]	; 50f5f8 <_ZN13LightZoneInfo7addTimeEi+0x5ac>
  50f128:	e79f3003 	ldr	r3, [pc, r3]
  50f12c:	e593a000 	ldr	sl, [r3]
  50f130:	e5963018 	ldr	r3, [r6, #24]
  50f134:	e00a049a 	mul	sl, sl, r4
  50f138:	e0833007 	add	r3, r3, r7
  50f13c:	e1a0bfca 	asr	fp, sl, #31
  50f140:	e1c3a0f8 	strd	sl, [r3, #8]
  50f144:	e596300c 	ldr	r3, [r6, #12]
  50f148:	e596a010 	ldr	sl, [r6, #16]
  50f14c:	e5969018 	ldr	r9, [r6, #24]
  50f150:	e063a00a 	rsb	sl, r3, sl
  50f154:	ebfff8db 	bl	50d4c8 <_ZN11LightValuesC1Ev>
  50f158:	e0899007 	add	r9, r9, r7
  50f15c:	e1a02008 	mov	r2, r8
  50f160:	e2899010 	add	r9, r9, #16	; 0x10
  50f164:	e1a0a14a 	asr	sl, sl, #2
  50f168:	e1a0100a 	mov	r1, sl
  50f16c:	e1a00009 	mov	r0, r9
  50f170:	eb0017cd 	bl	5150ac <_ZNSt6vectorI11LightValuesSaIS0_EE6resizeEjS0_>
  50f174:	e5963018 	ldr	r3, [r6, #24]
  50f178:	e596201c 	ldr	r2, [r6, #28]
  50f17c:	e0632002 	rsb	r2, r3, r2
  50f180:	e1a021c2 	asr	r2, r2, #3
  50f184:	e0821182 	add	r1, r2, r2, lsl #3
  50f188:	e0822081 	add	r2, r2, r1, lsl #1
  50f18c:	e0622482 	rsb	r2, r2, r2, lsl #9
  50f190:	e0822902 	add	r2, r2, r2, lsl #18
  50f194:	e2621000 	rsb	r1, r2, #0	; 0x0
  50f198:	e3510001 	cmp	r1, #1	; 0x1
  50f19c:	9a00000a 	bls	50f1cc <_ZN13LightZoneInfo7addTimeEi+0x180>
  50f1a0:	e1a00003 	mov	r0, r3
  50f1a4:	eb001987 	bl	5157c8 <_ZN6glitch4core8heapsortI11TimedValuesEEvPT_i>
  50f1a8:	e596201c 	ldr	r2, [r6, #28]
  50f1ac:	e5963018 	ldr	r3, [r6, #24]
  50f1b0:	e0632002 	rsb	r2, r3, r2
  50f1b4:	e1a021c2 	asr	r2, r2, #3
  50f1b8:	e0821182 	add	r1, r2, r2, lsl #3
  50f1bc:	e0822081 	add	r2, r2, r1, lsl #1
  50f1c0:	e0622482 	rsb	r2, r2, r2, lsl #9
  50f1c4:	e0822902 	add	r2, r2, r2, lsl #18
  50f1c8:	e2621000 	rsb	r1, r2, #0	; 0x0
  50f1cc:	e3510000 	cmp	r1, #0	; 0x0
  50f1d0:	0a000105 	beq	50f5ec <_ZN13LightZoneInfo7addTimeEi+0x5a0>
  50f1d4:	e5932000 	ldr	r2, [r3]
  50f1d8:	e1540002 	cmp	r4, r2
  50f1dc:	03a05000 	moveq	r5, #0	; 0x0
  50f1e0:	13a000d8 	movne	r0, #216	; 0xd8
  50f1e4:	01a00005 	moveq	r0, r5
  50f1e8:	13a02000 	movne	r2, #0	; 0x0
  50f1ec:	1a000005 	bne	50f208 <_ZN13LightZoneInfo7addTimeEi+0x1bc>
  50f1f0:	ea000008 	b	50f218 <_ZN13LightZoneInfo7addTimeEi+0x1cc>
  50f1f4:	e793c000 	ldr	ip, [r3, r0]
  50f1f8:	e28060d8 	add	r6, r0, #216	; 0xd8
  50f1fc:	e154000c 	cmp	r4, ip
  50f200:	0a000018 	beq	50f268 <_ZN13LightZoneInfo7addTimeEi+0x21c>
  50f204:	e1a00006 	mov	r0, r6
  50f208:	e2822001 	add	r2, r2, #1	; 0x1
  50f20c:	e1520001 	cmp	r2, r1
  50f210:	1afffff7 	bne	50f1f4 <_ZN13LightZoneInfo7addTimeEi+0x1a8>
  50f214:	e1a00007 	mov	r0, r7
  50f218:	e3510001 	cmp	r1, #1	; 0x1
  50f21c:	9a0000f2 	bls	50f5ec <_ZN13LightZoneInfo7addTimeEi+0x5a0>
  50f220:	e3550000 	cmp	r5, #0	; 0x0
  50f224:	12452001 	subne	r2, r5, #1	; 0x1
  50f228:	13a010d8 	movne	r1, #216	; 0xd8
  50f22c:	01a00003 	moveq	r0, r3
  50f230:	10830000 	addne	r0, r3, r0
  50f234:	028010d8 	addeq	r1, r0, #216	; 0xd8
  50f238:	01a07005 	moveq	r7, r5
  50f23c:	10213291 	mlane	r1, r1, r2, r3
  50f240:	11a07005 	movne	r7, r5
  50f244:	ebfff997 	bl	50d8a8 <_ZN11TimedValues10copyParamsERS_>
  50f248:	e1a00007 	mov	r0, r7
  50f24c:	e28ddf47 	add	sp, sp, #284	; 0x11c
  50f250:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50f254:	e59f03a0 	ldr	r0, [pc, #928]	; 50f5fc <_ZN13LightZoneInfo7addTimeEi+0x5b0>
  50f258:	e1a01004 	mov	r1, r4
  50f25c:	e08f0000 	add	r0, pc, r0
  50f260:	eb0fd728 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  50f264:	eafffff7 	b	50f248 <_ZN13LightZoneInfo7addTimeEi+0x1fc>
  50f268:	e1a05002 	mov	r5, r2
  50f26c:	eaffffe9 	b	50f218 <_ZN13LightZoneInfo7addTimeEi+0x1cc>
  50f270:	e59f2388 	ldr	r2, [pc, #904]	; 50f600 <_ZN13LightZoneInfo7addTimeEi+0x5b4>
  50f274:	e2860018 	add	r0, r6, #24	; 0x18
  50f278:	e3a01001 	mov	r1, #1	; 0x1
  50f27c:	e08f2002 	add	r2, pc, r2
  50f280:	eb002b46 	bl	519fa0 <_ZNKSt6vectorI11TimedValuesSaIS0_EE12_M_check_lenEjPKc>
  50f284:	e5969018 	ldr	r9, [r6, #24]
  50f288:	e3500000 	cmp	r0, #0	; 0x0
  50f28c:	e58d0000 	str	r0, [sp]
  50f290:	0a000008 	beq	50f2b8 <_ZN13LightZoneInfo7addTimeEi+0x26c>
  50f294:	e306384b 	movw	r3, #26699	; 0x684b
  50f298:	e59d1000 	ldr	r1, [sp]
  50f29c:	e340312f 	movt	r3, #303	; 0x12f
  50f2a0:	e1510003 	cmp	r1, r3
  50f2a4:	8a0000d2 	bhi	50f5f4 <_ZN13LightZoneInfo7addTimeEi+0x5a8>
  50f2a8:	e59d2000 	ldr	r2, [sp]
  50f2ac:	e3a000d8 	mov	r0, #216	; 0xd8
  50f2b0:	e0000290 	mul	r0, r0, r2
  50f2b4:	ebf9f4e8 	bl	38c65c <_Znwj>
  50f2b8:	e0691007 	rsb	r1, r9, r7
  50f2bc:	e30d3a13 	movw	r3, #55827	; 0xda13
  50f2c0:	e346384b 	movt	r3, #26699	; 0x684b
  50f2c4:	e58d0008 	str	r0, [sp, #8]
  50f2c8:	e1a011c1 	asr	r1, r1, #3
  50f2cc:	e3a020d8 	mov	r2, #216	; 0xd8
  50f2d0:	e59d0008 	ldr	r0, [sp, #8]
  50f2d4:	e0030193 	mul	r3, r3, r1
  50f2d8:	e0300392 	mlas	r0, r2, r3, r0
  50f2dc:	0a000001 	beq	50f2e8 <_ZN13LightZoneInfo7addTimeEi+0x29c>
  50f2e0:	e1a01008 	mov	r1, r8
  50f2e4:	ebfffcf1 	bl	50e6b0 <_ZN11TimedValuesC1ERKS_>
  50f2e8:	e5969018 	ldr	r9, [r6, #24]
  50f2ec:	e1570009 	cmp	r7, r9
  50f2f0:	059d8008 	ldreq	r8, [sp, #8]
  50f2f4:	0a000009 	beq	50f320 <_ZN13LightZoneInfo7addTimeEi+0x2d4>
  50f2f8:	e59d8008 	ldr	r8, [sp, #8]
  50f2fc:	e3580000 	cmp	r8, #0	; 0x0
  50f300:	0a000002 	beq	50f310 <_ZN13LightZoneInfo7addTimeEi+0x2c4>
  50f304:	e1a00008 	mov	r0, r8
  50f308:	e1a01009 	mov	r1, r9
  50f30c:	ebfffce7 	bl	50e6b0 <_ZN11TimedValuesC1ERKS_>
  50f310:	e28990d8 	add	r9, r9, #216	; 0xd8
  50f314:	e28880d8 	add	r8, r8, #216	; 0xd8
  50f318:	e15a0009 	cmp	sl, r9
  50f31c:	1afffff6 	bne	50f2fc <_ZN13LightZoneInfo7addTimeEi+0x2b0>
  50f320:	e596301c 	ldr	r3, [r6, #28]
  50f324:	e28880d8 	add	r8, r8, #216	; 0xd8
  50f328:	e1570003 	cmp	r7, r3
  50f32c:	e58d3004 	str	r3, [sp, #4]
  50f330:	0a000093 	beq	50f584 <_ZN13LightZoneInfo7addTimeEi+0x538>
  50f334:	e1a0b004 	mov	fp, r4
  50f338:	e3061db7 	movw	r1, #28087	; 0x6db7
  50f33c:	e3062db7 	movw	r2, #28087	; 0x6db7
  50f340:	e3093249 	movw	r3, #37449	; 0x9249
  50f344:	e34b16db 	movt	r1, #46811	; 0xb6db
  50f348:	e34326db 	movt	r2, #14043	; 0x36db
  50f34c:	e3403924 	movt	r3, #2340	; 0x924
  50f350:	e58d100c 	str	r1, [sp, #12]
  50f354:	e58d2010 	str	r2, [sp, #16]
  50f358:	e58d3014 	str	r3, [sp, #20]
  50f35c:	e58d5018 	str	r5, [sp, #24]
  50f360:	e58d601c 	str	r6, [sp, #28]
  50f364:	e3580000 	cmp	r8, #0	; 0x0
  50f368:	0a00007b 	beq	50f55c <_ZN13LightZoneInfo7addTimeEi+0x510>
  50f36c:	e5973000 	ldr	r3, [r7]
  50f370:	e3a01000 	mov	r1, #0	; 0x0
  50f374:	e5883000 	str	r3, [r8]
  50f378:	e1c720d8 	ldrd	r2, [r7, #8]
  50f37c:	e1c820f8 	strd	r2, [r8, #8]
  50f380:	e5972014 	ldr	r2, [r7, #20]
  50f384:	e5973010 	ldr	r3, [r7, #16]
  50f388:	e5881010 	str	r1, [r8, #16]
  50f38c:	e0633002 	rsb	r3, r3, r2
  50f390:	e5881014 	str	r1, [r8, #20]
  50f394:	e5881018 	str	r1, [r8, #24]
  50f398:	e59d200c 	ldr	r2, [sp, #12]
  50f39c:	e1a03143 	asr	r3, r3, #2
  50f3a0:	e0030392 	mul	r3, r2, r3
  50f3a4:	e1530001 	cmp	r3, r1
  50f3a8:	01a04001 	moveq	r4, r1
  50f3ac:	01a00004 	moveq	r0, r4
  50f3b0:	0a000006 	beq	50f3d0 <_ZN13LightZoneInfo7addTimeEi+0x384>
  50f3b4:	e59d1014 	ldr	r1, [sp, #20]
  50f3b8:	e1530001 	cmp	r3, r1
  50f3bc:	8a00008c 	bhi	50f5f4 <_ZN13LightZoneInfo7addTimeEi+0x5a8>
  50f3c0:	e1a04283 	lsl	r4, r3, #5
  50f3c4:	e0444103 	sub	r4, r4, r3, lsl #2
  50f3c8:	e1a00004 	mov	r0, r4
  50f3cc:	ebf9f4a2 	bl	38c65c <_Znwj>
  50f3d0:	e5880010 	str	r0, [r8, #16]
  50f3d4:	e0804004 	add	r4, r0, r4
  50f3d8:	e5880014 	str	r0, [r8, #20]
  50f3dc:	e5884018 	str	r4, [r8, #24]
  50f3e0:	e597e010 	ldr	lr, [r7, #16]
  50f3e4:	e597c014 	ldr	ip, [r7, #20]
  50f3e8:	e15e000c 	cmp	lr, ip
  50f3ec:	0a00001f 	beq	50f470 <_ZN13LightZoneInfo7addTimeEi+0x424>
  50f3f0:	e1a0200e 	mov	r2, lr
  50f3f4:	e1a03000 	mov	r3, r0
  50f3f8:	e3530000 	cmp	r3, #0	; 0x0
  50f3fc:	0a00000d 	beq	50f438 <_ZN13LightZoneInfo7addTimeEi+0x3ec>
  50f400:	e5d21000 	ldrb	r1, [r2]
  50f404:	e5c31000 	strb	r1, [r3]
  50f408:	e5921004 	ldr	r1, [r2, #4]
  50f40c:	e5831004 	str	r1, [r3, #4]
  50f410:	e5921008 	ldr	r1, [r2, #8]
  50f414:	e5831008 	str	r1, [r3, #8]
  50f418:	e592100c 	ldr	r1, [r2, #12]
  50f41c:	e583100c 	str	r1, [r3, #12]
  50f420:	edd27a04 	flds	s15, [r2, #16]
  50f424:	edc37a04 	fsts	s15, [r3, #16]
  50f428:	edd27a05 	flds	s15, [r2, #20]
  50f42c:	edc37a05 	fsts	s15, [r3, #20]
  50f430:	edd27a06 	flds	s15, [r2, #24]
  50f434:	edc37a06 	fsts	s15, [r3, #24]
  50f438:	e282201c 	add	r2, r2, #28	; 0x1c
  50f43c:	e283301c 	add	r3, r3, #28	; 0x1c
  50f440:	e15c0002 	cmp	ip, r2
  50f444:	1affffeb 	bne	50f3f8 <_ZN13LightZoneInfo7addTimeEi+0x3ac>
  50f448:	e28e301c 	add	r3, lr, #28	; 0x1c
  50f44c:	e59d2010 	ldr	r2, [sp, #16]
  50f450:	e063300c 	rsb	r3, r3, ip
  50f454:	e1a03123 	lsr	r3, r3, #2
  50f458:	e0030392 	mul	r3, r2, r3
  50f45c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  50f460:	e2833001 	add	r3, r3, #1	; 0x1
  50f464:	e1a02283 	lsl	r2, r3, #5
  50f468:	e0423103 	sub	r3, r2, r3, lsl #2
  50f46c:	e0800003 	add	r0, r0, r3
  50f470:	e5880014 	str	r0, [r8, #20]
  50f474:	e2873024 	add	r3, r7, #36	; 0x24
  50f478:	e5d7201c 	ldrb	r2, [r7, #28]
  50f47c:	e2889024 	add	r9, r8, #36	; 0x24
  50f480:	e287e06c 	add	lr, r7, #108	; 0x6c
  50f484:	e288c06c 	add	ip, r8, #108	; 0x6c
  50f488:	e28750a4 	add	r5, r7, #164	; 0xa4
  50f48c:	e28840a4 	add	r4, r8, #164	; 0xa4
  50f490:	e5c8201c 	strb	r2, [r8, #28]
  50f494:	e287a0b8 	add	sl, r7, #184	; 0xb8
  50f498:	e5972020 	ldr	r2, [r7, #32]
  50f49c:	e28860b8 	add	r6, r8, #184	; 0xb8
  50f4a0:	e5882020 	str	r2, [r8, #32]
  50f4a4:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  50f4a8:	e889000f 	stm	r9, {r0, r1, r2, r3}
  50f4ac:	edd77a0d 	flds	s15, [r7, #52]
  50f4b0:	edc87a0d 	fsts	s15, [r8, #52]
  50f4b4:	edd77a0e 	flds	s15, [r7, #56]
  50f4b8:	edc87a0e 	fsts	s15, [r8, #56]
  50f4bc:	edd77a0f 	flds	s15, [r7, #60]
  50f4c0:	edc87a0f 	fsts	s15, [r8, #60]
  50f4c4:	edd77a10 	flds	s15, [r7, #64]
  50f4c8:	edc87a10 	fsts	s15, [r8, #64]
  50f4cc:	edd77a11 	flds	s15, [r7, #68]
  50f4d0:	edc87a11 	fsts	s15, [r8, #68]
  50f4d4:	edd77a12 	flds	s15, [r7, #72]
  50f4d8:	edc87a12 	fsts	s15, [r8, #72]
  50f4dc:	edd77a13 	flds	s15, [r7, #76]
  50f4e0:	edc87a13 	fsts	s15, [r8, #76]
  50f4e4:	edd77a14 	flds	s15, [r7, #80]
  50f4e8:	edc87a14 	fsts	s15, [r8, #80]
  50f4ec:	edd77a15 	flds	s15, [r7, #84]
  50f4f0:	edc87a15 	fsts	s15, [r8, #84]
  50f4f4:	edd77a16 	flds	s15, [r7, #88]
  50f4f8:	edc87a16 	fsts	s15, [r8, #88]
  50f4fc:	edd77a17 	flds	s15, [r7, #92]
  50f500:	edc87a17 	fsts	s15, [r8, #92]
  50f504:	edd77a18 	flds	s15, [r7, #96]
  50f508:	edc87a18 	fsts	s15, [r8, #96]
  50f50c:	edd77a19 	flds	s15, [r7, #100]
  50f510:	edc87a19 	fsts	s15, [r8, #100]
  50f514:	edd77a1a 	flds	s15, [r7, #104]
  50f518:	edc87a1a 	fsts	s15, [r8, #104]
  50f51c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  50f520:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50f524:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  50f528:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50f52c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  50f530:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50f534:	e89e0003 	ldm	lr, {r0, r1}
  50f538:	e88c0003 	stm	ip, {r0, r1}
  50f53c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  50f540:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  50f544:	e5953000 	ldr	r3, [r5]
  50f548:	e5843000 	str	r3, [r4]
  50f54c:	e8ba000f 	ldm	sl!, {r0, r1, r2, r3}
  50f550:	e8a6000f 	stmia	r6!, {r0, r1, r2, r3}
  50f554:	e89a0007 	ldm	sl, {r0, r1, r2}
  50f558:	e8860007 	stm	r6, {r0, r1, r2}
  50f55c:	e59d3004 	ldr	r3, [sp, #4]
  50f560:	e28770d8 	add	r7, r7, #216	; 0xd8
  50f564:	e28880d8 	add	r8, r8, #216	; 0xd8
  50f568:	e1530007 	cmp	r3, r7
  50f56c:	1affff7c 	bne	50f364 <_ZN13LightZoneInfo7addTimeEi+0x318>
  50f570:	e59d601c 	ldr	r6, [sp, #28]
  50f574:	e1a0400b 	mov	r4, fp
  50f578:	e59d5018 	ldr	r5, [sp, #24]
  50f57c:	e596101c 	ldr	r1, [r6, #28]
  50f580:	e58d1004 	str	r1, [sp, #4]
  50f584:	e5960018 	ldr	r0, [r6, #24]
  50f588:	e59d2004 	ldr	r2, [sp, #4]
  50f58c:	e1a07000 	mov	r7, r0
  50f590:	e1500002 	cmp	r0, r2
  50f594:	0a000008 	beq	50f5bc <_ZN13LightZoneInfo7addTimeEi+0x570>
  50f598:	e1a0a002 	mov	sl, r2
  50f59c:	e5970010 	ldr	r0, [r7, #16]
  50f5a0:	e3500000 	cmp	r0, #0	; 0x0
  50f5a4:	0a000000 	beq	50f5ac <_ZN13LightZoneInfo7addTimeEi+0x560>
  50f5a8:	ebf9f42d 	bl	38c664 <_ZdlPv>
  50f5ac:	e28770d8 	add	r7, r7, #216	; 0xd8
  50f5b0:	e15a0007 	cmp	sl, r7
  50f5b4:	1afffff8 	bne	50f59c <_ZN13LightZoneInfo7addTimeEi+0x550>
  50f5b8:	e5960018 	ldr	r0, [r6, #24]
  50f5bc:	e3500000 	cmp	r0, #0	; 0x0
  50f5c0:	0a000000 	beq	50f5c8 <_ZN13LightZoneInfo7addTimeEi+0x57c>
  50f5c4:	ebf9f426 	bl	38c664 <_ZdlPv>
  50f5c8:	e586801c 	str	r8, [r6, #28]
  50f5cc:	e59d3008 	ldr	r3, [sp, #8]
  50f5d0:	e5863018 	str	r3, [r6, #24]
  50f5d4:	e3a030d8 	mov	r3, #216	; 0xd8
  50f5d8:	e59d1000 	ldr	r1, [sp]
  50f5dc:	e59d2008 	ldr	r2, [sp, #8]
  50f5e0:	e0232193 	mla	r3, r3, r1, r2
  50f5e4:	e5863020 	str	r3, [r6, #32]
  50f5e8:	eafffec3 	b	50f0fc <_ZN13LightZoneInfo7addTimeEi+0xb0>
  50f5ec:	e1a07005 	mov	r7, r5
  50f5f0:	eaffff14 	b	50f248 <_ZN13LightZoneInfo7addTimeEi+0x1fc>
  50f5f4:	eb1ca631 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>
  50f5f8:	0097798c 	.word	0x0097798c
  50f5fc:	00835030 	.word	0x00835030
  50f600:	0081ac20 	.word	0x0081ac20
