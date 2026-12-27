/* _ZN11Persistence11BlockString4ReadEP10DataStream
 * Persistence::BlockString::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28451
 * Address: 0x004522dc  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 28451
 * Status: analysis listing
 */

004522dc <_ZN11Persistence11BlockString4ReadEP10DataStream>:
  4522dc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4522e0:	e1a07001 	mov	r7, r1
  4522e4:	e1a06000 	mov	r6, r0
  4522e8:	ebfffedd 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  4522ec:	e1a00007 	mov	r0, r7
  4522f0:	eb038c3c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4522f4:	e2505000 	subs	r5, r0, #0	; 0x0
  4522f8:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  4522fc:	e59f1150 	ldr	r1, [pc, #336]	; 452454 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x178>
  452300:	e2850001 	add	r0, r5, #1	; 0x1
  452304:	e3a020d8 	mov	r2, #216	; 0xd8
  452308:	e3a03002 	mov	r3, #2	; 0x2
  45230c:	e08f1001 	add	r1, pc, r1
  452310:	ebfce7e5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  452314:	e3550000 	cmp	r5, #0	; 0x0
  452318:	e1a04000 	mov	r4, r0
  45231c:	0a000005 	beq	452338 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x5c>
  452320:	e1a00007 	mov	r0, r7
  452324:	e5973000 	ldr	r3, [r7]
  452328:	e1a01004 	mov	r1, r4
  45232c:	e1a02005 	mov	r2, r5
  452330:	e1a0e00f 	mov	lr, pc
  452334:	e593f00c 	ldr	pc, [r3, #12]
  452338:	e3a03000 	mov	r3, #0	; 0x0
  45233c:	e1a00004 	mov	r0, r4
  452340:	e7c43005 	strb	r3, [r4, r5]
  452344:	ebfc7886 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  452348:	e1a05000 	mov	r5, r0
  45234c:	e596000c 	ldr	r0, [r6, #12]
  452350:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  452354:	e240300c 	sub	r3, r0, #12	; 0xc
  452358:	e510200c 	ldr	r2, [r0, #-12]
  45235c:	8a000039 	bhi	452448 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x16c>
  452360:	e1540000 	cmp	r4, r0
  452364:	2a000008 	bcs	45238c <_ZN11Persistence11BlockString4ReadEP10DataStream+0xb0>
  452368:	e286000c 	add	r0, r6, #12	; 0xc
  45236c:	e3a01000 	mov	r1, #0	; 0x0
  452370:	e1a03005 	mov	r3, r5
  452374:	eb000701 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  452378:	e3550000 	cmp	r5, #0	; 0x0
  45237c:	1a000027 	bne	452420 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x144>
  452380:	e1a00004 	mov	r0, r4
  452384:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  452388:	eafce8b5 	b	38c664 <_ZdlPv>
  45238c:	e0801002 	add	r1, r0, r2
  452390:	e1540001 	cmp	r4, r1
  452394:	8afffff3 	bhi	452368 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x8c>
  452398:	e5931008 	ldr	r1, [r3, #8]
  45239c:	e3510000 	cmp	r1, #0	; 0x0
  4523a0:	cafffff0 	bgt	452368 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x8c>
  4523a4:	e0602004 	rsb	r2, r0, r4
  4523a8:	e1550002 	cmp	r5, r2
  4523ac:	9a00000e 	bls	4523ec <_ZN11Persistence11BlockString4ReadEP10DataStream+0x110>
  4523b0:	e3520000 	cmp	r2, #0	; 0x0
  4523b4:	0a000006 	beq	4523d4 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xf8>
  4523b8:	e3550001 	cmp	r5, #1	; 0x1
  4523bc:	0a000012 	beq	45240c <_ZN11Persistence11BlockString4ReadEP10DataStream+0x130>
  4523c0:	e1a01004 	mov	r1, r4
  4523c4:	e1a02005 	mov	r2, r5
  4523c8:	ebfc7898 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4523cc:	e596300c 	ldr	r3, [r6, #12]
  4523d0:	e243300c 	sub	r3, r3, #12	; 0xc
  4523d4:	e1a02003 	mov	r2, r3
  4523d8:	e3a01000 	mov	r1, #0	; 0x0
  4523dc:	e5831008 	str	r1, [r3, #8]
  4523e0:	e6825005 	str	r5, [r2], r5
  4523e4:	e5c2100c 	strb	r1, [r2, #12]
  4523e8:	eaffffe4 	b	452380 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xa4>
  4523ec:	e3550001 	cmp	r5, #1	; 0x1
  4523f0:	0a000005 	beq	45240c <_ZN11Persistence11BlockString4ReadEP10DataStream+0x130>
  4523f4:	e1a01004 	mov	r1, r4
  4523f8:	e1a02005 	mov	r2, r5
  4523fc:	ebfc7aec 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  452400:	e596300c 	ldr	r3, [r6, #12]
  452404:	e243300c 	sub	r3, r3, #12	; 0xc
  452408:	eafffff1 	b	4523d4 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xf8>
  45240c:	e5d43000 	ldrb	r3, [r4]
  452410:	e5c03000 	strb	r3, [r0]
  452414:	e596300c 	ldr	r3, [r6, #12]
  452418:	e243300c 	sub	r3, r3, #12	; 0xc
  45241c:	eaffffec 	b	4523d4 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xf8>
  452420:	e3550001 	cmp	r5, #1	; 0x1
  452424:	e596000c 	ldr	r0, [r6, #12]
  452428:	0a000003 	beq	45243c <_ZN11Persistence11BlockString4ReadEP10DataStream+0x160>
  45242c:	e1a02005 	mov	r2, r5
  452430:	e1a01004 	mov	r1, r4
  452434:	ebfc7ade 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  452438:	eaffffd0 	b	452380 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xa4>
  45243c:	e5d43000 	ldrb	r3, [r4]
  452440:	e5c03000 	strb	r3, [r0]
  452444:	eaffffcd 	b	452380 <_ZN11Persistence11BlockString4ReadEP10DataStream+0xa4>
  452448:	e59f0008 	ldr	r0, [pc, #8]	; 452458 <_ZN11Persistence11BlockString4ReadEP10DataStream+0x17c>
  45244c:	e08f0000 	add	r0, pc, r0
  452450:	eb1f9c36 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  452454:	008e4b44 	.word	0x008e4b44
  452458:	008dc070 	.word	0x008dc070
