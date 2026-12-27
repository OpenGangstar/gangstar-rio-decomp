/* _ZN7DayTime6deinitEv
 * DayTime::deinit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21882
 * Address: 0x005d22bc  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 21882
 * Status: analysis listing
 */

005d22bc <_ZN7DayTime6deinitEv>:
  5d22bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d22c0:	e59f40a8 	ldr	r4, [pc, #168]	; 5d2370 <_ZN7DayTime6deinitEv+0xb4>
  5d22c4:	e59f50a8 	ldr	r5, [pc, #168]	; 5d2374 <_ZN7DayTime6deinitEv+0xb8>
  5d22c8:	e08f4004 	add	r4, pc, r4
  5d22cc:	e7943005 	ldr	r3, [r4, r5]
  5d22d0:	e5933000 	ldr	r3, [r3]
  5d22d4:	e3530000 	cmp	r3, #0	; 0x0
  5d22d8:	0a000003 	beq	5d22ec <_ZN7DayTime6deinitEv+0x30>
  5d22dc:	e1a00003 	mov	r0, r3
  5d22e0:	e5933000 	ldr	r3, [r3]
  5d22e4:	e1a0e00f 	mov	lr, pc
  5d22e8:	e593f004 	ldr	pc, [r3, #4]
  5d22ec:	e59f2084 	ldr	r2, [pc, #132]	; 5d2378 <_ZN7DayTime6deinitEv+0xbc>
  5d22f0:	e7943005 	ldr	r3, [r4, r5]
  5d22f4:	e7946002 	ldr	r6, [r4, r2]
  5d22f8:	e3a02000 	mov	r2, #0	; 0x0
  5d22fc:	e5832000 	str	r2, [r3]
  5d2300:	e5963000 	ldr	r3, [r6]
  5d2304:	e3130001 	tst	r3, #1	; 0x1
  5d2308:	0a000004 	beq	5d2320 <_ZN7DayTime6deinitEv+0x64>
  5d230c:	e59f5068 	ldr	r5, [pc, #104]	; 5d237c <_ZN7DayTime6deinitEv+0xc0>
  5d2310:	e3a02000 	mov	r2, #0	; 0x0
  5d2314:	e7943005 	ldr	r3, [r4, r5]
  5d2318:	e583204c 	str	r2, [r3, #76]
  5d231c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d2320:	e1a00006 	mov	r0, r6
  5d2324:	ebf67ae3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d2328:	e3500000 	cmp	r0, #0	; 0x0
  5d232c:	0afffff6 	beq	5d230c <_ZN7DayTime6deinitEv+0x50>
  5d2330:	e59f5044 	ldr	r5, [pc, #68]	; 5d237c <_ZN7DayTime6deinitEv+0xc0>
  5d2334:	e7947005 	ldr	r7, [r4, r5]
  5d2338:	e1a00007 	mov	r0, r7
  5d233c:	ebfffa44 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d2340:	e1a00006 	mov	r0, r6
  5d2344:	ebf67b89 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d2348:	e59f3030 	ldr	r3, [pc, #48]	; 5d2380 <_ZN7DayTime6deinitEv+0xc4>
  5d234c:	e1a00007 	mov	r0, r7
  5d2350:	e7941003 	ldr	r1, [r4, r3]
  5d2354:	e59f3028 	ldr	r3, [pc, #40]	; 5d2384 <_ZN7DayTime6deinitEv+0xc8>
  5d2358:	e7942003 	ldr	r2, [r4, r3]
  5d235c:	ebf679af 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d2360:	e7943005 	ldr	r3, [r4, r5]
  5d2364:	e3a02000 	mov	r2, #0	; 0x0
  5d2368:	e583204c 	str	r2, [r3, #76]
  5d236c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d2370:	008b31dc 	.word	0x008b31dc
  5d2374:	00003548 	.word	0x00003548
  5d2378:	00002a20 	.word	0x00002a20
  5d237c:	000037d8 	.word	0x000037d8
  5d2380:	00003878 	.word	0x00003878
  5d2384:	00001838 	.word	0x00001838
