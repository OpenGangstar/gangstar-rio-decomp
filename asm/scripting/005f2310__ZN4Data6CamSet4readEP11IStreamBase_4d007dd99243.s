/* _ZN4Data6CamSet4readEP11IStreamBase
 * Data::CamSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15169
 * Address: 0x005f2310  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CamSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15169
 * Status: analysis listing
 */

005f2310 <_ZN4Data6CamSet4readEP11IStreamBase>:
  5f2310:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f2314:	e1a04001 	mov	r4, r1
  5f2318:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f231c:	e2801004 	add	r1, r0, #4	; 0x4
  5f2320:	e3a03000 	mov	r3, #0	; 0x0
  5f2324:	e1a05000 	mov	r5, r0
  5f2328:	e594c000 	ldr	ip, [r4]
  5f232c:	e1a00004 	mov	r0, r4
  5f2330:	e3a02004 	mov	r2, #4	; 0x4
  5f2334:	e1a0e00f 	mov	lr, pc
  5f2338:	e59cf014 	ldr	pc, [ip, #20]
  5f233c:	e3a03001 	mov	r3, #1	; 0x1
  5f2340:	e3530000 	cmp	r3, #0	; 0x0
  5f2344:	e58d3004 	str	r3, [sp, #4]
  5f2348:	1a00000f 	bne	5f238c <_ZN4Data6CamSet4readEP11IStreamBase+0x7c>
  5f234c:	e2853005 	add	r3, r5, #5	; 0x5
  5f2350:	e2852006 	add	r2, r5, #6	; 0x6
  5f2354:	e5d20001 	ldrb	r0, [r2, #1]
  5f2358:	e1520003 	cmp	r2, r3
  5f235c:	e5531001 	ldrb	r1, [r3, #-1]
  5f2360:	e0201001 	eor	r1, r0, r1
  5f2364:	e5431001 	strb	r1, [r3, #-1]
  5f2368:	e5d20001 	ldrb	r0, [r2, #1]
  5f236c:	e0211000 	eor	r1, r1, r0
  5f2370:	e5c21001 	strb	r1, [r2, #1]
  5f2374:	e5530001 	ldrb	r0, [r3, #-1]
  5f2378:	e2422001 	sub	r2, r2, #1	; 0x1
  5f237c:	e0211000 	eor	r1, r1, r0
  5f2380:	e5431001 	strb	r1, [r3, #-1]
  5f2384:	e2833001 	add	r3, r3, #1	; 0x1
  5f2388:	8afffff1 	bhi	5f2354 <_ZN4Data6CamSet4readEP11IStreamBase+0x44>
  5f238c:	e28d700c 	add	r7, sp, #12	; 0xc
  5f2390:	e594c000 	ldr	ip, [r4]
  5f2394:	e3a02004 	mov	r2, #4	; 0x4
  5f2398:	e3a03000 	mov	r3, #0	; 0x0
  5f239c:	e1a00004 	mov	r0, r4
  5f23a0:	e1a01007 	mov	r1, r7
  5f23a4:	e1a0e00f 	mov	lr, pc
  5f23a8:	e59cf014 	ldr	pc, [ip, #20]
  5f23ac:	e2856008 	add	r6, r5, #8	; 0x8
  5f23b0:	e1a00007 	mov	r0, r7
  5f23b4:	e28d7008 	add	r7, sp, #8	; 0x8
  5f23b8:	eb008f78 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f23bc:	e59d100c 	ldr	r1, [sp, #12]
  5f23c0:	e1a00006 	mov	r0, r6
  5f23c4:	ebfd5957 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f23c8:	e1a00006 	mov	r0, r6
  5f23cc:	eb0096c4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f23d0:	e59d200c 	ldr	r2, [sp, #12]
  5f23d4:	e3a03000 	mov	r3, #0	; 0x0
  5f23d8:	e2856010 	add	r6, r5, #16	; 0x10
  5f23dc:	e1a01000 	mov	r1, r0
  5f23e0:	e1a00004 	mov	r0, r4
  5f23e4:	ebf6740d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f23e8:	e594c000 	ldr	ip, [r4]
  5f23ec:	e3a02001 	mov	r2, #1	; 0x1
  5f23f0:	e3a03000 	mov	r3, #0	; 0x0
  5f23f4:	e1a00004 	mov	r0, r4
  5f23f8:	e285100c 	add	r1, r5, #12	; 0xc
  5f23fc:	e1a0e00f 	mov	lr, pc
  5f2400:	e59cf014 	ldr	pc, [ip, #20]
  5f2404:	e594c000 	ldr	ip, [r4]
  5f2408:	e3a02004 	mov	r2, #4	; 0x4
  5f240c:	e3a03000 	mov	r3, #0	; 0x0
  5f2410:	e1a00004 	mov	r0, r4
  5f2414:	e1a01007 	mov	r1, r7
  5f2418:	e1a0e00f 	mov	lr, pc
  5f241c:	e59cf014 	ldr	pc, [ip, #20]
  5f2420:	e1a00007 	mov	r0, r7
  5f2424:	eb008f5d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2428:	e59d1008 	ldr	r1, [sp, #8]
  5f242c:	e1a00006 	mov	r0, r6
  5f2430:	e2855014 	add	r5, r5, #20	; 0x14
  5f2434:	ebfd593b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2438:	e1a00006 	mov	r0, r6
  5f243c:	eb0096a8 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2440:	e59d2008 	ldr	r2, [sp, #8]
  5f2444:	e3a03000 	mov	r3, #0	; 0x0
  5f2448:	e1a01000 	mov	r1, r0
  5f244c:	e1a00004 	mov	r0, r4
  5f2450:	ebf673f2 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2454:	e1a00004 	mov	r0, r4
  5f2458:	e594c000 	ldr	ip, [r4]
  5f245c:	e1a01005 	mov	r1, r5
  5f2460:	e3a02004 	mov	r2, #4	; 0x4
  5f2464:	e3a03000 	mov	r3, #0	; 0x0
  5f2468:	e1a0e00f 	mov	lr, pc
  5f246c:	e59cf014 	ldr	pc, [ip, #20]
  5f2470:	e1a00005 	mov	r0, r5
  5f2474:	ebfd56d3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2478:	e28dd014 	add	sp, sp, #20	; 0x14
  5f247c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
