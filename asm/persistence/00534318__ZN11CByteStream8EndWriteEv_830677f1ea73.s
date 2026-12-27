/* _ZN11CByteStream8EndWriteEv
 * CByteStream::EndWrite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32681
 * Address: 0x00534318  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32681
 * Status: analysis listing
 */

00534318 <_ZN11CByteStream8EndWriteEv>:
  534318:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53431c:	e590600c 	ldr	r6, [r0, #12]
  534320:	e1a04000 	mov	r4, r0
  534324:	e3a03004 	mov	r3, #4	; 0x4
  534328:	e1a01006 	mov	r1, r6
  53432c:	e580300c 	str	r3, [r0, #12]
  534330:	ebfffbca 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  534334:	e5d45035 	ldrb	r5, [r4, #53]
  534338:	e584600c 	str	r6, [r4, #12]
  53433c:	e3550000 	cmp	r5, #0	; 0x0
  534340:	0a000023 	beq	5343d4 <_ZN11CByteStream8EndWriteEv+0xbc>
  534344:	e5943028 	ldr	r3, [r4, #40]
  534348:	e1a00004 	mov	r0, r4
  53434c:	e594102c 	ldr	r1, [r4, #44]
  534350:	e0631001 	rsb	r1, r3, r1
  534354:	e1a01141 	asr	r1, r1, #2
  534358:	ebfffbc0 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  53435c:	e594702c 	ldr	r7, [r4, #44]
  534360:	e5946028 	ldr	r6, [r4, #40]
  534364:	e0663007 	rsb	r3, r6, r7
  534368:	e1b03123 	lsrs	r3, r3, #2
  53436c:	0a000009 	beq	534398 <_ZN11CByteStream8EndWriteEv+0x80>
  534370:	e3a05000 	mov	r5, #0	; 0x0
  534374:	e0861105 	add	r1, r6, r5, lsl #2
  534378:	e1a00004 	mov	r0, r4
  53437c:	ebfffe60 	bl	533d04 <_ZN11CByteStream12WriteStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  534380:	e594702c 	ldr	r7, [r4, #44]
  534384:	e5946028 	ldr	r6, [r4, #40]
  534388:	e2855001 	add	r5, r5, #1	; 0x1
  53438c:	e0663007 	rsb	r3, r6, r7
  534390:	e1550143 	cmp	r5, r3, asr #2
  534394:	3afffff6 	bcc	534374 <_ZN11CByteStream8EndWriteEv+0x5c>
  534398:	e1560007 	cmp	r6, r7
  53439c:	0a000008 	beq	5343c4 <_ZN11CByteStream8EndWriteEv+0xac>
  5343a0:	e59f30f8 	ldr	r3, [pc, #248]	; 5344a0 <_ZN11CByteStream8EndWriteEv+0x188>
  5343a4:	e1a05006 	mov	r5, r6
  5343a8:	e79fa003 	ldr	sl, [pc, r3]
  5343ac:	e4958004 	ldr	r8, [r5], #4
  5343b0:	e248800c 	sub	r8, r8, #12	; 0xc
  5343b4:	e15a0008 	cmp	sl, r8
  5343b8:	1a000030 	bne	534480 <_ZN11CByteStream8EndWriteEv+0x168>
  5343bc:	e1570005 	cmp	r7, r5
  5343c0:	1afffff9 	bne	5343ac <_ZN11CByteStream8EndWriteEv+0x94>
  5343c4:	e3a03000 	mov	r3, #0	; 0x0
  5343c8:	e584602c 	str	r6, [r4, #44]
  5343cc:	e5c43034 	strb	r3, [r4, #52]
  5343d0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5343d4:	e594301c 	ldr	r3, [r4, #28]
  5343d8:	e1a00004 	mov	r0, r4
  5343dc:	e5941020 	ldr	r1, [r4, #32]
  5343e0:	e0631001 	rsb	r1, r3, r1
  5343e4:	e1a01141 	asr	r1, r1, #2
  5343e8:	ebfffb9c 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  5343ec:	e5947020 	ldr	r7, [r4, #32]
  5343f0:	e594601c 	ldr	r6, [r4, #28]
  5343f4:	e0663007 	rsb	r3, r6, r7
  5343f8:	e1b03123 	lsrs	r3, r3, #2
  5343fc:	0a000008 	beq	534424 <_ZN11CByteStream8EndWriteEv+0x10c>
  534400:	e0861105 	add	r1, r6, r5, lsl #2
  534404:	e1a00004 	mov	r0, r4
  534408:	ebfffdad 	bl	533ac4 <_ZN11CByteStream12WriteStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>
  53440c:	e5947020 	ldr	r7, [r4, #32]
  534410:	e594601c 	ldr	r6, [r4, #28]
  534414:	e2855001 	add	r5, r5, #1	; 0x1
  534418:	e0663007 	rsb	r3, r6, r7
  53441c:	e1550143 	cmp	r5, r3, asr #2
  534420:	3afffff6 	bcc	534400 <_ZN11CByteStream8EndWriteEv+0xe8>
  534424:	e1570006 	cmp	r7, r6
  534428:	0a000008 	beq	534450 <_ZN11CByteStream8EndWriteEv+0x138>
  53442c:	e59f3070 	ldr	r3, [pc, #112]	; 5344a4 <_ZN11CByteStream8EndWriteEv+0x18c>
  534430:	e1a05006 	mov	r5, r6
  534434:	e79fa003 	ldr	sl, [pc, r3]
  534438:	e4958004 	ldr	r8, [r5], #4
  53443c:	e248800c 	sub	r8, r8, #12	; 0xc
  534440:	e158000a 	cmp	r8, sl
  534444:	1a000005 	bne	534460 <_ZN11CByteStream8EndWriteEv+0x148>
  534448:	e1570005 	cmp	r7, r5
  53444c:	1afffff9 	bne	534438 <_ZN11CByteStream8EndWriteEv+0x120>
  534450:	e3a03000 	mov	r3, #0	; 0x0
  534454:	e5846020 	str	r6, [r4, #32]
  534458:	e5c43034 	strb	r3, [r4, #52]
  53445c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  534460:	e3e01000 	mvn	r1, #0	; 0x0
  534464:	e2880008 	add	r0, r8, #8	; 0x8
  534468:	eb1d3e9c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53446c:	e3500000 	cmp	r0, #0	; 0x0
  534470:	cafffff4 	bgt	534448 <_ZN11CByteStream8EndWriteEv+0x130>
  534474:	e1a00008 	mov	r0, r8
  534478:	ebf9601f 	bl	38c4fc <_Z10GlitchFreePv>
  53447c:	eafffff1 	b	534448 <_ZN11CByteStream8EndWriteEv+0x130>
  534480:	e3e01000 	mvn	r1, #0	; 0x0
  534484:	e2880008 	add	r0, r8, #8	; 0x8
  534488:	eb1d3e94 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53448c:	e3500000 	cmp	r0, #0	; 0x0
  534490:	caffffc9 	bgt	5343bc <_ZN11CByteStream8EndWriteEv+0xa4>
  534494:	e1a00008 	mov	r0, r8
  534498:	ebf96017 	bl	38c4fc <_Z10GlitchFreePv>
  53449c:	eaffffc6 	b	5343bc <_ZN11CByteStream8EndWriteEv+0xa4>
  5344a0:	00953038 	.word	0x00953038
  5344a4:	00953ae4 	.word	0x00953ae4
