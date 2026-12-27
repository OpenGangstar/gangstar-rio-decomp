/* _ZN16InGameMenuLayoutC2Ev
 * InGameMenuLayout::InGameMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32842
 * Address: 0x005c214c  Size: 0x3d0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32842
 * Status: analysis listing
 */

005c214c <_ZN16InGameMenuLayoutC2Ev>:
  5c214c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c2150:	e59f537c 	ldr	r5, [pc, #892]	; 5c24d4 <_ZN16InGameMenuLayoutC2Ev+0x388>
  5c2154:	e59f137c 	ldr	r1, [pc, #892]	; 5c24d8 <_ZN16InGameMenuLayoutC2Ev+0x38c>
  5c2158:	e24ddf7b 	sub	sp, sp, #492	; 0x1ec
  5c215c:	e08f5005 	add	r5, pc, r5
  5c2160:	e1a04000 	mov	r4, r0
  5c2164:	e3a03001 	mov	r3, #1	; 0x1
  5c2168:	e3002825 	movw	r2, #2085	; 0x825
  5c216c:	e795c001 	ldr	ip, [r5, r1]
  5c2170:	e3a00f46 	mov	r0, #280	; 0x118
  5c2174:	e58d1020 	str	r1, [sp, #32]
  5c2178:	e28def5e 	add	lr, sp, #376	; 0x178
  5c217c:	e59f1358 	ldr	r1, [pc, #856]	; 5c24dc <_ZN16InGameMenuLayoutC2Ev+0x390>
  5c2180:	e28d6d07 	add	r6, sp, #448	; 0x1c0
  5c2184:	e59cc000 	ldr	ip, [ip]
  5c2188:	e28d7f67 	add	r7, sp, #412	; 0x19c
  5c218c:	e08f1001 	add	r1, pc, r1
  5c2190:	e58de008 	str	lr, [sp, #8]
  5c2194:	e28de0e8 	add	lr, sp, #232	; 0xe8
  5c2198:	e58de00c 	str	lr, [sp, #12]
  5c219c:	e58dc1e4 	str	ip, [sp, #484]
  5c21a0:	e28de0c4 	add	lr, sp, #196	; 0xc4
  5c21a4:	e58de010 	str	lr, [sp, #16]
  5c21a8:	e28de0a0 	add	lr, sp, #160	; 0xa0
  5c21ac:	e58de014 	str	lr, [sp, #20]
  5c21b0:	ebf7283d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c21b4:	e59f3324 	ldr	r3, [pc, #804]	; 5c24e0 <_ZN16InGameMenuLayoutC2Ev+0x394>
  5c21b8:	e28d1058 	add	r1, sp, #88	; 0x58
  5c21bc:	e58d1018 	str	r1, [sp, #24]
  5c21c0:	e28d2034 	add	r2, sp, #52	; 0x34
  5c21c4:	e59f1318 	ldr	r1, [pc, #792]	; 5c24e4 <_ZN16InGameMenuLayoutC2Ev+0x398>
  5c21c8:	e28d8f55 	add	r8, sp, #340	; 0x154
  5c21cc:	e7953003 	ldr	r3, [r5, r3]
  5c21d0:	e28d9e13 	add	r9, sp, #304	; 0x130
  5c21d4:	e58d201c 	str	r2, [sp, #28]
  5c21d8:	e08f1001 	add	r1, pc, r1
  5c21dc:	e28daf43 	add	sl, sp, #268	; 0x10c
  5c21e0:	e28db07c 	add	fp, sp, #124	; 0x7c
  5c21e4:	e5932000 	ldr	r2, [r3]
  5c21e8:	e58d3024 	str	r3, [sp, #36]
  5c21ec:	e58d0004 	str	r0, [sp, #4]
  5c21f0:	ebffdd06 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c21f4:	e59f32ec 	ldr	r3, [pc, #748]	; 5c24e8 <_ZN16InGameMenuLayoutC2Ev+0x39c>
  5c21f8:	e3a02000 	mov	r2, #0	; 0x0
  5c21fc:	e59dc004 	ldr	ip, [sp, #4]
  5c2200:	e3a00001 	mov	r0, #1	; 0x1
  5c2204:	e59f12e0 	ldr	r1, [pc, #736]	; 5c24ec <_ZN16InGameMenuLayoutC2Ev+0x3a0>
  5c2208:	e7953003 	ldr	r3, [r5, r3]
  5c220c:	e584c004 	str	ip, [r4, #4]
  5c2210:	e08f1001 	add	r1, pc, r1
  5c2214:	e2833008 	add	r3, r3, #8	; 0x8
  5c2218:	e5843000 	str	r3, [r4]
  5c221c:	e59f32cc 	ldr	r3, [pc, #716]	; 5c24f0 <_ZN16InGameMenuLayoutC2Ev+0x3a4>
  5c2220:	e5c40008 	strb	r0, [r4, #8]
  5c2224:	e7950003 	ldr	r0, [r5, r3]
  5c2228:	eb006d3d 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c222c:	e5943004 	ldr	r3, [r4, #4]
  5c2230:	e3a01000 	mov	r1, #0	; 0x0
  5c2234:	e584000c 	str	r0, [r4, #12]
  5c2238:	e1a00006 	mov	r0, r6
  5c223c:	e58d3004 	str	r3, [sp, #4]
  5c2240:	eb0f5dc0 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2244:	e59d3004 	ldr	r3, [sp, #4]
  5c2248:	e1a00007 	mov	r0, r7
  5c224c:	e59f22a0 	ldr	r2, [pc, #672]	; 5c24f4 <_ZN16InGameMenuLayoutC2Ev+0x3a8>
  5c2250:	e1a01003 	mov	r1, r3
  5c2254:	e1a03006 	mov	r3, r6
  5c2258:	e08f2002 	add	r2, pc, r2
  5c225c:	eb11720b 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c2260:	e59f3290 	ldr	r3, [pc, #656]	; 5c24f8 <_ZN16InGameMenuLayoutC2Ev+0x3ac>
  5c2264:	e1a02004 	mov	r2, r4
  5c2268:	e1a00007 	mov	r0, r7
  5c226c:	e7951003 	ldr	r1, [r5, r3]
  5c2270:	eb0f6239 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c2274:	e1a00007 	mov	r0, r7
  5c2278:	eb0f5dda 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c227c:	e1a00006 	mov	r0, r6
  5c2280:	eb0f5dd8 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2284:	e3a01000 	mov	r1, #0	; 0x0
  5c2288:	e59d0008 	ldr	r0, [sp, #8]
  5c228c:	e5946004 	ldr	r6, [r4, #4]
  5c2290:	eb0f5dac 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2294:	e59f2260 	ldr	r2, [pc, #608]	; 5c24fc <_ZN16InGameMenuLayoutC2Ev+0x3b0>
  5c2298:	e1a00008 	mov	r0, r8
  5c229c:	e1a01006 	mov	r1, r6
  5c22a0:	e59d3008 	ldr	r3, [sp, #8]
  5c22a4:	e08f2002 	add	r2, pc, r2
  5c22a8:	eb1171f8 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c22ac:	e59f324c 	ldr	r3, [pc, #588]	; 5c2500 <_ZN16InGameMenuLayoutC2Ev+0x3b4>
  5c22b0:	e1a02004 	mov	r2, r4
  5c22b4:	e1a00008 	mov	r0, r8
  5c22b8:	e7956003 	ldr	r6, [r5, r3]
  5c22bc:	e1a01006 	mov	r1, r6
  5c22c0:	eb0f6225 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c22c4:	e1a00008 	mov	r0, r8
  5c22c8:	eb0f5dc6 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c22cc:	e59d0008 	ldr	r0, [sp, #8]
  5c22d0:	eb0f5dc4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c22d4:	e3a01000 	mov	r1, #0	; 0x0
  5c22d8:	e1a00009 	mov	r0, r9
  5c22dc:	e5947004 	ldr	r7, [r4, #4]
  5c22e0:	eb0f5d98 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c22e4:	e59f2218 	ldr	r2, [pc, #536]	; 5c2504 <_ZN16InGameMenuLayoutC2Ev+0x3b8>
  5c22e8:	e1a03009 	mov	r3, r9
  5c22ec:	e1a01007 	mov	r1, r7
  5c22f0:	e08f2002 	add	r2, pc, r2
  5c22f4:	e1a0000a 	mov	r0, sl
  5c22f8:	eb1171e4 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c22fc:	e1a01006 	mov	r1, r6
  5c2300:	e1a02004 	mov	r2, r4
  5c2304:	e1a0000a 	mov	r0, sl
  5c2308:	eb0f6213 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c230c:	e1a0000a 	mov	r0, sl
  5c2310:	eb0f5db4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2314:	e1a00009 	mov	r0, r9
  5c2318:	eb0f5db2 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c231c:	e3a01000 	mov	r1, #0	; 0x0
  5c2320:	e59d000c 	ldr	r0, [sp, #12]
  5c2324:	e5947004 	ldr	r7, [r4, #4]
  5c2328:	eb0f5d86 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c232c:	e59f21d4 	ldr	r2, [pc, #468]	; 5c2508 <_ZN16InGameMenuLayoutC2Ev+0x3bc>
  5c2330:	e59d300c 	ldr	r3, [sp, #12]
  5c2334:	e1a01007 	mov	r1, r7
  5c2338:	e08f2002 	add	r2, pc, r2
  5c233c:	e59d0010 	ldr	r0, [sp, #16]
  5c2340:	eb1171d2 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c2344:	e1a01006 	mov	r1, r6
  5c2348:	e1a02004 	mov	r2, r4
  5c234c:	e59d0010 	ldr	r0, [sp, #16]
  5c2350:	eb0f6201 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c2354:	e59d0010 	ldr	r0, [sp, #16]
  5c2358:	eb0f5da2 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c235c:	e59d000c 	ldr	r0, [sp, #12]
  5c2360:	eb0f5da0 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2364:	e3a01000 	mov	r1, #0	; 0x0
  5c2368:	e59d0014 	ldr	r0, [sp, #20]
  5c236c:	e5947004 	ldr	r7, [r4, #4]
  5c2370:	eb0f5d74 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c2374:	e59f2190 	ldr	r2, [pc, #400]	; 5c250c <_ZN16InGameMenuLayoutC2Ev+0x3c0>
  5c2378:	e1a0000b 	mov	r0, fp
  5c237c:	e59d3014 	ldr	r3, [sp, #20]
  5c2380:	e1a01007 	mov	r1, r7
  5c2384:	e08f2002 	add	r2, pc, r2
  5c2388:	eb1171c0 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c238c:	e1a01006 	mov	r1, r6
  5c2390:	e1a02004 	mov	r2, r4
  5c2394:	e1a0000b 	mov	r0, fp
  5c2398:	eb0f61ef 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c239c:	e1a0000b 	mov	r0, fp
  5c23a0:	eb0f5d90 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c23a4:	e59d0014 	ldr	r0, [sp, #20]
  5c23a8:	eb0f5d8e 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c23ac:	e3a01000 	mov	r1, #0	; 0x0
  5c23b0:	e59d0018 	ldr	r0, [sp, #24]
  5c23b4:	e5947004 	ldr	r7, [r4, #4]
  5c23b8:	eb0f5d62 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c23bc:	e59f214c 	ldr	r2, [pc, #332]	; 5c2510 <_ZN16InGameMenuLayoutC2Ev+0x3c4>
  5c23c0:	e59d3018 	ldr	r3, [sp, #24]
  5c23c4:	e1a01007 	mov	r1, r7
  5c23c8:	e08f2002 	add	r2, pc, r2
  5c23cc:	e59d001c 	ldr	r0, [sp, #28]
  5c23d0:	eb1171ae 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c23d4:	e1a02004 	mov	r2, r4
  5c23d8:	e1a01006 	mov	r1, r6
  5c23dc:	e59d001c 	ldr	r0, [sp, #28]
  5c23e0:	eb0f61dd 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c23e4:	e59d001c 	ldr	r0, [sp, #28]
  5c23e8:	eb0f5d7e 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c23ec:	e59d0018 	ldr	r0, [sp, #24]
  5c23f0:	eb0f5d7c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c23f4:	e594000c 	ldr	r0, [r4, #12]
  5c23f8:	ebfbd38f 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c23fc:	e59f3110 	ldr	r3, [pc, #272]	; 5c2514 <_ZN16InGameMenuLayoutC2Ev+0x3c8>
  5c2400:	e7956003 	ldr	r6, [r5, r3]
  5c2404:	e1a07000 	mov	r7, r0
  5c2408:	e5960000 	ldr	r0, [r6]
  5c240c:	ebfbd38a 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2410:	e5901010 	ldr	r1, [r0, #16]
  5c2414:	e1a00007 	mov	r0, r7
  5c2418:	ebfb1553 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c241c:	e594000c 	ldr	r0, [r4, #12]
  5c2420:	ebfbd385 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2424:	e1a07000 	mov	r7, r0
  5c2428:	e5960000 	ldr	r0, [r6]
  5c242c:	ebfbd382 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2430:	e5901014 	ldr	r1, [r0, #20]
  5c2434:	e1a00007 	mov	r0, r7
  5c2438:	ebfb154b 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c243c:	e594000c 	ldr	r0, [r4, #12]
  5c2440:	ebfbd37d 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2444:	e1a07000 	mov	r7, r0
  5c2448:	e5960000 	ldr	r0, [r6]
  5c244c:	ebfbd37a 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c2450:	e5901018 	ldr	r1, [r0, #24]
  5c2454:	e1a00007 	mov	r0, r7
  5c2458:	ebfb1543 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c245c:	e1a00004 	mov	r0, r4
  5c2460:	eb000160 	bl	5c29e8 <_ZN16InGameMenuLayout9setCameraEv>
  5c2464:	e59f30ac 	ldr	r3, [pc, #172]	; 5c2518 <_ZN16InGameMenuLayoutC2Ev+0x3cc>
  5c2468:	e7953003 	ldr	r3, [r5, r3]
  5c246c:	e5d33000 	ldrb	r3, [r3]
  5c2470:	e3530000 	cmp	r3, #0	; 0x0
  5c2474:	0a00000c 	beq	5c24ac <_ZN16InGameMenuLayoutC2Ev+0x360>
  5c2478:	e59d3024 	ldr	r3, [sp, #36]
  5c247c:	e28d6028 	add	r6, sp, #40	; 0x28
  5c2480:	e28d2030 	add	r2, sp, #48	; 0x30
  5c2484:	e1a00006 	mov	r0, r6
  5c2488:	e5931000 	ldr	r1, [r3]
  5c248c:	eb1ab122 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c2490:	e1a00006 	mov	r0, r6
  5c2494:	e5941004 	ldr	r1, [r4, #4]
  5c2498:	ebffd654 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c249c:	e59d0028 	ldr	r0, [sp, #40]
  5c24a0:	e28d102c 	add	r1, sp, #44	; 0x2c
  5c24a4:	e240000c 	sub	r0, r0, #12	; 0xc
  5c24a8:	eb1aaeb2 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c24ac:	e59d1020 	ldr	r1, [sp, #32]
  5c24b0:	e1a00004 	mov	r0, r4
  5c24b4:	e59d21e4 	ldr	r2, [sp, #484]
  5c24b8:	e7953001 	ldr	r3, [r5, r1]
  5c24bc:	e5933000 	ldr	r3, [r3]
  5c24c0:	e1520003 	cmp	r2, r3
  5c24c4:	1a000001 	bne	5c24d0 <_ZN16InGameMenuLayoutC2Ev+0x384>
  5c24c8:	e28ddf7b 	add	sp, sp, #492	; 0x1ec
  5c24cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c24d0:	ebf6b955 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c24d4:	008c3348 	.word	0x008c3348
  5c24d8:	00004038 	.word	0x00004038
  5c24dc:	0078f62c 	.word	0x0078f62c
  5c24e0:	00003a20 	.word	0x00003a20
  5c24e4:	0076851c 	.word	0x0076851c
  5c24e8:	00000ab4 	.word	0x00000ab4
  5c24ec:	00778f14 	.word	0x00778f14
  5c24f0:	00003600 	.word	0x00003600
  5c24f4:	0078f98c 	.word	0x0078f98c
  5c24f8:	000048e8 	.word	0x000048e8
  5c24fc:	0078f950 	.word	0x0078f950
  5c2500:	00002b40 	.word	0x00002b40
  5c2504:	0078f920 	.word	0x0078f920
  5c2508:	0078f8f4 	.word	0x0078f8f4
  5c250c:	0078f8c4 	.word	0x0078f8c4
  5c2510:	0078f89c 	.word	0x0078f89c
  5c2514:	00003748 	.word	0x00003748
  5c2518:	00000794 	.word	0x00000794
