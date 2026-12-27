/* _ZN15WorldDescriptorC2EPKc
 * WorldDescriptor::WorldDescriptor(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24013
 * Address: 0x003f131c  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24013
 * Status: analysis listing
 */

003f131c <_ZN15WorldDescriptorC2EPKc>:
  3f131c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f1320:	e59f60e8 	ldr	r6, [pc, #232]	; 3f1410 <_ZN15WorldDescriptorC2EPKc+0xf4>
  3f1324:	e1a04000 	mov	r4, r0
  3f1328:	e59f00e4 	ldr	r0, [pc, #228]	; 3f1414 <_ZN15WorldDescriptorC2EPKc+0xf8>
  3f132c:	e08f6006 	add	r6, pc, r6
  3f1330:	e59f30e0 	ldr	r3, [pc, #224]	; 3f1418 <_ZN15WorldDescriptorC2EPKc+0xfc>
  3f1334:	e24dde43 	sub	sp, sp, #1072	; 0x430
  3f1338:	e3a02001 	mov	r2, #1	; 0x1
  3f133c:	e7968000 	ldr	r8, [r6, r0]
  3f1340:	e24dd008 	sub	sp, sp, #8	; 0x8
  3f1344:	e7963003 	ldr	r3, [r6, r3]
  3f1348:	e28d7018 	add	r7, sp, #24	; 0x18
  3f134c:	e2477004 	sub	r7, r7, #4	; 0x4
  3f1350:	e28d5008 	add	r5, sp, #8	; 0x8
  3f1354:	e598c000 	ldr	ip, [r8]
  3f1358:	e283300c 	add	r3, r3, #12	; 0xc
  3f135c:	e2455004 	sub	r5, r5, #4	; 0x4
  3f1360:	e5843014 	str	r3, [r4, #20]
  3f1364:	e5843004 	str	r3, [r4, #4]
  3f1368:	e1a00007 	mov	r0, r7
  3f136c:	e5843008 	str	r3, [r4, #8]
  3f1370:	e584300c 	str	r3, [r4, #12]
  3f1374:	e58dc434 	str	ip, [sp, #1076]
  3f1378:	eb0513ae 	bl	536238 <_ZN9ResStreamC1EPKci>
  3f137c:	e3a02001 	mov	r2, #1	; 0x1
  3f1380:	e1a01007 	mov	r1, r7
  3f1384:	e1a00005 	mov	r0, r5
  3f1388:	eb050fb7 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3f138c:	e1a00005 	mov	r0, r5
  3f1390:	eb051014 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f1394:	e1a01004 	mov	r1, r4
  3f1398:	e4810004 	str	r0, [r1], #4
  3f139c:	e1a00005 	mov	r0, r5
  3f13a0:	eb0510ab 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f13a4:	e1a00005 	mov	r0, r5
  3f13a8:	e2841008 	add	r1, r4, #8	; 0x8
  3f13ac:	eb0510a8 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f13b0:	e284100c 	add	r1, r4, #12	; 0xc
  3f13b4:	e1a00005 	mov	r0, r5
  3f13b8:	eb0510a5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f13bc:	e1a00005 	mov	r0, r5
  3f13c0:	eb051008 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f13c4:	e2841014 	add	r1, r4, #20	; 0x14
  3f13c8:	e5840010 	str	r0, [r4, #16]
  3f13cc:	e1a00005 	mov	r0, r5
  3f13d0:	eb05109f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f13d4:	e59f3040 	ldr	r3, [pc, #64]	; 3f141c <_ZN15WorldDescriptorC2EPKc+0x100>
  3f13d8:	e1a00007 	mov	r0, r7
  3f13dc:	e7963003 	ldr	r3, [r6, r3]
  3f13e0:	e2833008 	add	r3, r3, #8	; 0x8
  3f13e4:	e58d3004 	str	r3, [sp, #4]
  3f13e8:	eb0513c5 	bl	536304 <_ZN9ResStreamD1Ev>
  3f13ec:	e59d2434 	ldr	r2, [sp, #1076]
  3f13f0:	e5983000 	ldr	r3, [r8]
  3f13f4:	e1a00004 	mov	r0, r4
  3f13f8:	e1520003 	cmp	r2, r3
  3f13fc:	1a000002 	bne	3f140c <_ZN15WorldDescriptorC2EPKc+0xf0>
  3f1400:	e28dd038 	add	sp, sp, #56	; 0x38
  3f1404:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3f1408:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f140c:	ebfdfd86 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3f1410:	00a94178 	.word	0x00a94178
  3f1414:	00004038 	.word	0x00004038
  3f1418:	000041b8 	.word	0x000041b8
  3f141c:	00003058 	.word	0x00003058
