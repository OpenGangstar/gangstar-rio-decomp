/* _ZN7Structs7LodDescaSERKS0_
 * Structs::LodDesc::operator=(Structs::LodDesc const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20995
 * Address: 0x005e215c  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20995
 * Status: analysis listing
 */

005e215c <_ZN7Structs7LodDescaSERKS0_>:
  5e215c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5e2160:	e1a05001 	mov	r5, r1
  5e2164:	e4d13004 	ldrb	r3, [r1], #4
  5e2168:	e1a04000 	mov	r4, r0
  5e216c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e2170:	e4c03004 	strb	r3, [r0], #4
  5e2174:	ebf8c2c5 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  5e2178:	e5950010 	ldr	r0, [r5, #16]
  5e217c:	e5943010 	ldr	r3, [r4, #16]
  5e2180:	e1530000 	cmp	r3, r0
  5e2184:	0a00000a 	beq	5e21b4 <_ZN7Structs7LodDescaSERKS0_+0x58>
  5e2188:	e28d6004 	add	r6, sp, #4	; 0x4
  5e218c:	e1a0200d 	mov	r2, sp
  5e2190:	e1a01006 	mov	r1, r6
  5e2194:	e240000c 	sub	r0, r0, #12	; 0xc
  5e2198:	ebf88bc0 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  5e219c:	e1a01006 	mov	r1, r6
  5e21a0:	e1a07000 	mov	r7, r0
  5e21a4:	e5940010 	ldr	r0, [r4, #16]
  5e21a8:	e240000c 	sub	r0, r0, #12	; 0xc
  5e21ac:	ebf88bab 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5e21b0:	e5847010 	str	r7, [r4, #16]
  5e21b4:	e2851014 	add	r1, r5, #20	; 0x14
  5e21b8:	e2840014 	add	r0, r4, #20	; 0x14
  5e21bc:	ebf8c2b3 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  5e21c0:	e2851020 	add	r1, r5, #32	; 0x20
  5e21c4:	e2840020 	add	r0, r4, #32	; 0x20
  5e21c8:	e2847054 	add	r7, r4, #84	; 0x54
  5e21cc:	ebf8c2af 	bl	412c90 <_ZNSt6vectorIf13GameAllocatorIfEEaSERKS2_>
  5e21d0:	e285102c 	add	r1, r5, #44	; 0x2c
  5e21d4:	e284002c 	add	r0, r4, #44	; 0x2c
  5e21d8:	eb0000c5 	bl	5e24f4 <_ZNSt6vectorIb13GameAllocatorIbEEaSERKS2_>
  5e21dc:	e2840040 	add	r0, r4, #64	; 0x40
  5e21e0:	e2851040 	add	r1, r5, #64	; 0x40
  5e21e4:	eb0000c2 	bl	5e24f4 <_ZNSt6vectorIb13GameAllocatorIbEEaSERKS2_>
  5e21e8:	e2853054 	add	r3, r5, #84	; 0x54
  5e21ec:	e1570003 	cmp	r7, r3
  5e21f0:	0a000033 	beq	5e22c4 <_ZN7Structs7LodDescaSERKS0_+0x168>
  5e21f4:	e594105c 	ldr	r1, [r4, #92]
  5e21f8:	e595a058 	ldr	sl, [r5, #88]
  5e21fc:	e5956054 	ldr	r6, [r5, #84]
  5e2200:	e5943054 	ldr	r3, [r4, #84]
  5e2204:	e066200a 	rsb	r2, r6, sl
  5e2208:	e0633001 	rsb	r3, r3, r1
  5e220c:	e1a02142 	asr	r2, r2, #2
  5e2210:	e1a03143 	asr	r3, r3, #2
  5e2214:	e0828102 	add	r8, r2, r2, lsl #2
  5e2218:	e0831103 	add	r1, r3, r3, lsl #2
  5e221c:	e0888208 	add	r8, r8, r8, lsl #4
  5e2220:	e0811201 	add	r1, r1, r1, lsl #4
  5e2224:	e0888408 	add	r8, r8, r8, lsl #8
  5e2228:	e0811401 	add	r1, r1, r1, lsl #8
  5e222c:	e0888808 	add	r8, r8, r8, lsl #16
  5e2230:	e0811801 	add	r1, r1, r1, lsl #16
  5e2234:	e0828088 	add	r8, r2, r8, lsl #1
  5e2238:	e0833081 	add	r3, r3, r1, lsl #1
  5e223c:	e1530008 	cmp	r3, r8
  5e2240:	2a000022 	bcs	5e22d0 <_ZN7Structs7LodDescaSERKS0_+0x174>
  5e2244:	e3580000 	cmp	r8, #0	; 0x0
  5e2248:	01a05008 	moveq	r5, r8
  5e224c:	1a00002b 	bne	5e2300 <_ZN7Structs7LodDescaSERKS0_+0x1a4>
  5e2250:	e15a0006 	cmp	sl, r6
  5e2254:	0a000011 	beq	5e22a0 <_ZN7Structs7LodDescaSERKS0_+0x144>
  5e2258:	e286700c 	add	r7, r6, #12	; 0xc
  5e225c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  5e2260:	e067700a 	rsb	r7, r7, sl
  5e2264:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  5e2268:	e3a03000 	mov	r3, #0	; 0x0
  5e226c:	e1a07127 	lsr	r7, r7, #2
  5e2270:	e0070792 	mul	r7, r2, r7
  5e2274:	e3c77103 	bic	r7, r7, #-1073741824	; 0xc0000000
  5e2278:	e2877001 	add	r7, r7, #1	; 0x1
  5e227c:	e0877087 	add	r7, r7, r7, lsl #1
  5e2280:	e1a07107 	lsl	r7, r7, #2
  5e2284:	e095c003 	adds	ip, r5, r3
  5e2288:	e0862003 	add	r2, r6, r3
  5e228c:	e283300c 	add	r3, r3, #12	; 0xc
  5e2290:	18920007 	ldmne	r2, {r0, r1, r2}
  5e2294:	188c0007 	stmne	ip, {r0, r1, r2}
  5e2298:	e1530007 	cmp	r3, r7
  5e229c:	1afffff8 	bne	5e2284 <_ZN7Structs7LodDescaSERKS0_+0x128>
  5e22a0:	e5940054 	ldr	r0, [r4, #84]
  5e22a4:	e3500000 	cmp	r0, #0	; 0x0
  5e22a8:	0a000001 	beq	5e22b4 <_ZN7Structs7LodDescaSERKS0_+0x158>
  5e22ac:	e3a01000 	mov	r1, #0	; 0x0
  5e22b0:	ebf6a832 	bl	38c380 <_Z10CustomFreePvi>
  5e22b4:	e0858008 	add	r8, r5, r8
  5e22b8:	e5845054 	str	r5, [r4, #84]
  5e22bc:	e584805c 	str	r8, [r4, #92]
  5e22c0:	e5848058 	str	r8, [r4, #88]
  5e22c4:	e1a00004 	mov	r0, r4
  5e22c8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e22cc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5e22d0:	e1a00007 	mov	r0, r7
  5e22d4:	ebfff5b0 	bl	5df99c <_ZNKSt6vectorIN7Structs7InfoLodE13GameAllocatorIS1_EE4sizeEv>
  5e22d8:	e1500008 	cmp	r0, r8
  5e22dc:	3a00000d 	bcc	5e2318 <_ZN7Structs7LodDescaSERKS0_+0x1bc>
  5e22e0:	e5951058 	ldr	r1, [r5, #88]
  5e22e4:	e5950054 	ldr	r0, [r5, #84]
  5e22e8:	e5942054 	ldr	r2, [r4, #84]
  5e22ec:	eb00017c 	bl	5e28e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIN7Structs7InfoLodEEEPT_PKS5_S8_S6_>
  5e22f0:	e0888088 	add	r8, r8, r8, lsl #1
  5e22f4:	e5943054 	ldr	r3, [r4, #84]
  5e22f8:	e0838108 	add	r8, r3, r8, lsl #2
  5e22fc:	eaffffef 	b	5e22c0 <_ZN7Structs7LodDescaSERKS0_+0x164>
  5e2300:	e0888088 	add	r8, r8, r8, lsl #1
  5e2304:	e1a08108 	lsl	r8, r8, #2
  5e2308:	e1a00008 	mov	r0, r8
  5e230c:	ebf6a815 	bl	38c368 <_Z11CustomAllocj>
  5e2310:	e1a05000 	mov	r5, r0
  5e2314:	eaffffcd 	b	5e2250 <_ZN7Structs7LodDescaSERKS0_+0xf4>
  5e2318:	e1a00007 	mov	r0, r7
  5e231c:	e5956054 	ldr	r6, [r5, #84]
  5e2320:	ebfff59d 	bl	5df99c <_ZNKSt6vectorIN7Structs7InfoLodE13GameAllocatorIS1_EE4sizeEv>
  5e2324:	e5942054 	ldr	r2, [r4, #84]
  5e2328:	e0801080 	add	r1, r0, r0, lsl #1
  5e232c:	e1a00006 	mov	r0, r6
  5e2330:	e0861101 	add	r1, r6, r1, lsl #2
  5e2334:	eb00016a 	bl	5e28e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIN7Structs7InfoLodEEEPT_PKS5_S8_S6_>
  5e2338:	e1a00007 	mov	r0, r7
  5e233c:	e5956054 	ldr	r6, [r5, #84]
  5e2340:	ebfff595 	bl	5df99c <_ZNKSt6vectorIN7Structs7InfoLodE13GameAllocatorIS1_EE4sizeEv>
  5e2344:	e5953058 	ldr	r3, [r5, #88]
  5e2348:	e5945058 	ldr	r5, [r4, #88]
  5e234c:	e0800080 	add	r0, r0, r0, lsl #1
  5e2350:	e0866100 	add	r6, r6, r0, lsl #2
  5e2354:	e1560003 	cmp	r6, r3
  5e2358:	0affffe4 	beq	5e22f0 <_ZN7Structs7LodDescaSERKS0_+0x194>
  5e235c:	e286100c 	add	r1, r6, #12	; 0xc
  5e2360:	e30a2aab 	movw	r2, #43691	; 0xaaab
  5e2364:	e0611003 	rsb	r1, r1, r3
  5e2368:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  5e236c:	e3a03000 	mov	r3, #0	; 0x0
  5e2370:	e1a01121 	lsr	r1, r1, #2
  5e2374:	e0020192 	mul	r2, r2, r1
  5e2378:	e3c27103 	bic	r7, r2, #-1073741824	; 0xc0000000
  5e237c:	e2877001 	add	r7, r7, #1	; 0x1
  5e2380:	e0877087 	add	r7, r7, r7, lsl #1
  5e2384:	e1a07107 	lsl	r7, r7, #2
  5e2388:	e095c003 	adds	ip, r5, r3
  5e238c:	e0862003 	add	r2, r6, r3
  5e2390:	e283300c 	add	r3, r3, #12	; 0xc
  5e2394:	18920007 	ldmne	r2, {r0, r1, r2}
  5e2398:	188c0007 	stmne	ip, {r0, r1, r2}
  5e239c:	e1530007 	cmp	r3, r7
  5e23a0:	1afffff8 	bne	5e2388 <_ZN7Structs7LodDescaSERKS0_+0x22c>
  5e23a4:	eaffffd1 	b	5e22f0 <_ZN7Structs7LodDescaSERKS0_+0x194>
