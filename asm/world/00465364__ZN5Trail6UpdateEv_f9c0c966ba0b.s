/* _ZN5Trail6UpdateEv
 * Trail::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4766
 * Address: 0x00465364  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 4766
 * Status: analysis listing
 */

00465364 <_ZN5Trail6UpdateEv>:
  465364:	e92d4070 	push	{r4, r5, r6, lr}
  465368:	e5903010 	ldr	r3, [r0, #16]
  46536c:	e3a01000 	mov	r1, #0	; 0x0
  465370:	e24dd008 	sub	sp, sp, #8	; 0x8
  465374:	e1530001 	cmp	r3, r1
  465378:	e1a04000 	mov	r4, r0
  46537c:	e580102c 	str	r1, [r0, #44]
  465380:	da000021 	ble	46540c <_ZN5Trail6UpdateEv+0xa8>
  465384:	e5903024 	ldr	r3, [r0, #36]
  465388:	e5932018 	ldr	r2, [r3, #24]
  46538c:	e2422001 	sub	r2, r2, #1	; 0x1
  465390:	e1c22fc2 	bic	r2, r2, r2, asr #31
  465394:	e5832018 	str	r2, [r3, #24]
  465398:	e5902024 	ldr	r2, [r0, #36]
  46539c:	e5923018 	ldr	r3, [r2, #24]
  4653a0:	e1530001 	cmp	r3, r1
  4653a4:	c3a0301c 	movgt	r3, #28	; 0x1c
  4653a8:	ca00000a 	bgt	4653d8 <_ZN5Trail6UpdateEv+0x74>
  4653ac:	ea000059 	b	465518 <_ZN5Trail6UpdateEv+0x1b4>
  4653b0:	e5920018 	ldr	r0, [r2, #24]
  4653b4:	e2400001 	sub	r0, r0, #1	; 0x1
  4653b8:	e1c00fc0 	bic	r0, r0, r0, asr #31
  4653bc:	e5820018 	str	r0, [r2, #24]
  4653c0:	e5942024 	ldr	r2, [r4, #36]
  4653c4:	e0820003 	add	r0, r2, r3
  4653c8:	e283301c 	add	r3, r3, #28	; 0x1c
  4653cc:	e5900018 	ldr	r0, [r0, #24]
  4653d0:	e3500000 	cmp	r0, #0	; 0x0
  4653d4:	da00004f 	ble	465518 <_ZN5Trail6UpdateEv+0x1b4>
  4653d8:	e5940010 	ldr	r0, [r4, #16]
  4653dc:	e2811001 	add	r1, r1, #1	; 0x1
  4653e0:	e594502c 	ldr	r5, [r4, #44]
  4653e4:	e0822003 	add	r2, r2, r3
  4653e8:	e1500001 	cmp	r0, r1
  4653ec:	e2855001 	add	r5, r5, #1	; 0x1
  4653f0:	e584502c 	str	r5, [r4, #44]
  4653f4:	caffffed 	bgt	4653b0 <_ZN5Trail6UpdateEv+0x4c>
  4653f8:	e2455001 	sub	r5, r5, #1	; 0x1
  4653fc:	e0855085 	add	r5, r5, r5, lsl #1
  465400:	e1a05085 	lsl	r5, r5, #1
  465404:	e3550000 	cmp	r5, #0	; 0x0
  465408:	ca00000a 	bgt	465438 <_ZN5Trail6UpdateEv+0xd4>
  46540c:	e5943054 	ldr	r3, [r4, #84]
  465410:	e3a05000 	mov	r5, #0	; 0x0
  465414:	e3530000 	cmp	r3, #0	; 0x0
  465418:	0a000034 	beq	4654f0 <_ZN5Trail6UpdateEv+0x18c>
  46541c:	e1a00003 	mov	r0, r3
  465420:	e1a01005 	mov	r1, r5
  465424:	e5933000 	ldr	r3, [r3]
  465428:	e1a0e00f 	mov	lr, pc
  46542c:	e593f054 	ldr	pc, [r3, #84]
  465430:	e28dd008 	add	sp, sp, #8	; 0x8
  465434:	e8bd8070 	pop	{r4, r5, r6, pc}
  465438:	e5943050 	ldr	r3, [r4, #80]
  46543c:	e3530000 	cmp	r3, #0	; 0x0
  465440:	0a00003b 	beq	465534 <_ZN5Trail6UpdateEv+0x1d0>
  465444:	e594201c 	ldr	r2, [r4, #28]
  465448:	e1a0000d 	mov	r0, sp
  46544c:	e5835014 	str	r5, [r3, #20]
  465450:	e284104c 	add	r1, r4, #76	; 0x4c
  465454:	e3a05000 	mov	r5, #0	; 0x0
  465458:	e5835018 	str	r5, [r3, #24]
  46545c:	e583201c 	str	r2, [r3, #28]
  465460:	e3a02005 	mov	r2, #5	; 0x5
  465464:	ebffbd1c 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  465468:	e5942010 	ldr	r2, [r4, #16]
  46546c:	e1a0600d 	mov	r6, sp
  465470:	e59d3004 	ldr	r3, [sp, #4]
  465474:	e1520005 	cmp	r2, r5
  465478:	da000016 	ble	4654d8 <_ZN5Trail6UpdateEv+0x174>
  46547c:	e1a02005 	mov	r2, r5
  465480:	e5941024 	ldr	r1, [r4, #36]
  465484:	edd47a01 	flds	s15, [r4, #4]
  465488:	eef87ae7 	fsitos	s15, s15
  46548c:	e5d40043 	ldrb	r0, [r4, #67]
  465490:	e0811005 	add	r1, r1, r5
  465494:	edd16a06 	flds	s13, [r1, #24]
  465498:	ee070a10 	fmsr	s14, r0
  46549c:	e2822001 	add	r2, r2, #1	; 0x1
  4654a0:	e285501c 	add	r5, r5, #28	; 0x1c
  4654a4:	eef86ae6 	fsitos	s13, s13
  4654a8:	eec67aa7 	fdivs	s15, s13, s15
  4654ac:	eeb87ac7 	fsitos	s14, s14
  4654b0:	ee677a27 	fmuls	s15, s14, s15
  4654b4:	eefd7ae7 	ftosizs	s15, s15
  4654b8:	ee171a90 	fmrs	r1, s15
  4654bc:	e6ef1071 	uxtb	r1, r1
  4654c0:	e5c3103f 	strb	r1, [r3, #63]
  4654c4:	e5c3101b 	strb	r1, [r3, #27]
  4654c8:	e2833048 	add	r3, r3, #72	; 0x48
  4654cc:	e5941010 	ldr	r1, [r4, #16]
  4654d0:	e1510002 	cmp	r1, r2
  4654d4:	caffffe9 	bgt	465480 <_ZN5Trail6UpdateEv+0x11c>
  4654d8:	e1a0000d 	mov	r0, sp
  4654dc:	e3a05001 	mov	r5, #1	; 0x1
  4654e0:	ebffbe2f 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  4654e4:	e5943054 	ldr	r3, [r4, #84]
  4654e8:	e3530000 	cmp	r3, #0	; 0x0
  4654ec:	1affffca 	bne	46541c <_ZN5Trail6UpdateEv+0xb8>
  4654f0:	e59f0064 	ldr	r0, [pc, #100]	; 46555c <_ZN5Trail6UpdateEv+0x1f8>
  4654f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4654f8:	e59f2060 	ldr	r2, [pc, #96]	; 465560 <_ZN5Trail6UpdateEv+0x1fc>
  4654fc:	e59f3060 	ldr	r3, [pc, #96]	; 465564 <_ZN5Trail6UpdateEv+0x200>
  465500:	e08f0000 	add	r0, pc, r0
  465504:	e08f2002 	add	r2, pc, r2
  465508:	e08f3003 	add	r3, pc, r3
  46550c:	ebfc2f9b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  465510:	e5943054 	ldr	r3, [r4, #84]
  465514:	eaffffc0 	b	46541c <_ZN5Trail6UpdateEv+0xb8>
  465518:	e594502c 	ldr	r5, [r4, #44]
  46551c:	e2455001 	sub	r5, r5, #1	; 0x1
  465520:	e0855085 	add	r5, r5, r5, lsl #1
  465524:	e1a05085 	lsl	r5, r5, #1
  465528:	e3550000 	cmp	r5, #0	; 0x0
  46552c:	daffffb6 	ble	46540c <_ZN5Trail6UpdateEv+0xa8>
  465530:	eaffffc0 	b	465438 <_ZN5Trail6UpdateEv+0xd4>
  465534:	e59f002c 	ldr	r0, [pc, #44]	; 465568 <_ZN5Trail6UpdateEv+0x204>
  465538:	e3a010a6 	mov	r1, #166	; 0xa6
  46553c:	e59f2028 	ldr	r2, [pc, #40]	; 46556c <_ZN5Trail6UpdateEv+0x208>
  465540:	e59f3028 	ldr	r3, [pc, #40]	; 465570 <_ZN5Trail6UpdateEv+0x20c>
  465544:	e08f0000 	add	r0, pc, r0
  465548:	e08f2002 	add	r2, pc, r2
  46554c:	e08f3003 	add	r3, pc, r3
  465550:	ebfc2f8a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  465554:	e5943050 	ldr	r3, [r4, #80]
  465558:	eaffffb9 	b	465444 <_ZN5Trail6UpdateEv+0xe0>
  46555c:	008c4894 	.word	0x008c4894
  465560:	008d5570 	.word	0x008d5570
  465564:	008c48c8 	.word	0x008c48c8
  465568:	008c4850 	.word	0x008c4850
  46556c:	008d435c 	.word	0x008d435c
  465570:	008c4884 	.word	0x008c4884
