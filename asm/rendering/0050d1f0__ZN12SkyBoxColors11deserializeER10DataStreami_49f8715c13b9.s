/* _ZN12SkyBoxColors11deserializeER10DataStreami
 * SkyBoxColors::deserialize(DataStream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36240
 * Address: 0x0050d1f0  Size: 0x280
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SkyBoxColors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36240
 * Status: analysis listing
 */

0050d1f0 <_ZN12SkyBoxColors11deserializeER10DataStreami>:
  50d1f0:	e92d4070 	push	{r4, r5, r6, lr}
  50d1f4:	e1a04000 	mov	r4, r0
  50d1f8:	e1a00001 	mov	r0, r1
  50d1fc:	e1a05001 	mov	r5, r1
  50d200:	e1a06002 	mov	r6, r2
  50d204:	eb00a052 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  50d208:	e5c40000 	strb	r0, [r4]
  50d20c:	e1a00005 	mov	r0, r5
  50d210:	eb00a056 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d214:	e5c40004 	strb	r0, [r4, #4]
  50d218:	e1a00005 	mov	r0, r5
  50d21c:	eb00a053 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d220:	e5c40005 	strb	r0, [r4, #5]
  50d224:	e1a00005 	mov	r0, r5
  50d228:	eb00a050 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d22c:	e5c40006 	strb	r0, [r4, #6]
  50d230:	e1a00005 	mov	r0, r5
  50d234:	eb00a04d 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d238:	e5c40008 	strb	r0, [r4, #8]
  50d23c:	e1a00005 	mov	r0, r5
  50d240:	eb00a04a 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d244:	e5c40009 	strb	r0, [r4, #9]
  50d248:	e1a00005 	mov	r0, r5
  50d24c:	eb00a047 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d250:	e5c4000a 	strb	r0, [r4, #10]
  50d254:	e1a00005 	mov	r0, r5
  50d258:	eb00a044 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d25c:	e5c4000c 	strb	r0, [r4, #12]
  50d260:	e1a00005 	mov	r0, r5
  50d264:	eb00a041 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d268:	e5c4000d 	strb	r0, [r4, #13]
  50d26c:	e1a00005 	mov	r0, r5
  50d270:	eb00a03e 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d274:	e5c4000e 	strb	r0, [r4, #14]
  50d278:	e1a00005 	mov	r0, r5
  50d27c:	eb00a03b 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d280:	e5c40010 	strb	r0, [r4, #16]
  50d284:	e1a00005 	mov	r0, r5
  50d288:	eb00a038 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d28c:	e5c40011 	strb	r0, [r4, #17]
  50d290:	e1a00005 	mov	r0, r5
  50d294:	eb00a035 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d298:	e5c40012 	strb	r0, [r4, #18]
  50d29c:	e1a00005 	mov	r0, r5
  50d2a0:	eb00a032 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d2a4:	e5c40014 	strb	r0, [r4, #20]
  50d2a8:	e1a00005 	mov	r0, r5
  50d2ac:	eb00a02f 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d2b0:	e5c40015 	strb	r0, [r4, #21]
  50d2b4:	e1a00005 	mov	r0, r5
  50d2b8:	eb00a02c 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d2bc:	e3560007 	cmp	r6, #7	; 0x7
  50d2c0:	e5c40016 	strb	r0, [r4, #22]
  50d2c4:	ca000024 	bgt	50d35c <_ZN12SkyBoxColors11deserializeER10DataStreami+0x16c>
  50d2c8:	e3560003 	cmp	r6, #3	; 0x3
  50d2cc:	ca000050 	bgt	50d414 <_ZN12SkyBoxColors11deserializeER10DataStreami+0x224>
  50d2d0:	e5940010 	ldr	r0, [r4, #16]
  50d2d4:	e594100c 	ldr	r1, [r4, #12]
  50d2d8:	e5942008 	ldr	r2, [r4, #8]
  50d2dc:	e5943004 	ldr	r3, [r4, #4]
  50d2e0:	e5840014 	str	r0, [r4, #20]
  50d2e4:	e5841018 	str	r1, [r4, #24]
  50d2e8:	e584201c 	str	r2, [r4, #28]
  50d2ec:	e5843020 	str	r3, [r4, #32]
  50d2f0:	e1a00005 	mov	r0, r5
  50d2f4:	eb00a01d 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d2f8:	e5c40024 	strb	r0, [r4, #36]
  50d2fc:	e1a00005 	mov	r0, r5
  50d300:	eb00a01a 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d304:	e5c40025 	strb	r0, [r4, #37]
  50d308:	e1a00005 	mov	r0, r5
  50d30c:	eb00a017 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d310:	e5c40026 	strb	r0, [r4, #38]
  50d314:	e5943024 	ldr	r3, [r4, #36]
  50d318:	e5843028 	str	r3, [r4, #40]
  50d31c:	e1a00005 	mov	r0, r5
  50d320:	eb00a012 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d324:	e5c4002c 	strb	r0, [r4, #44]
  50d328:	e1a00005 	mov	r0, r5
  50d32c:	eb00a00f 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d330:	e5c4002d 	strb	r0, [r4, #45]
  50d334:	e1a00005 	mov	r0, r5
  50d338:	eb00a00c 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d33c:	e5c4002e 	strb	r0, [r4, #46]
  50d340:	e1a00005 	mov	r0, r5
  50d344:	eb00a04b 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50d348:	e5840030 	str	r0, [r4, #48]
  50d34c:	e1a00005 	mov	r0, r5
  50d350:	eb00a048 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50d354:	e5840034 	str	r0, [r4, #52]
  50d358:	e8bd8070 	pop	{r4, r5, r6, pc}
  50d35c:	e1a00005 	mov	r0, r5
  50d360:	eb00a002 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d364:	e5c40018 	strb	r0, [r4, #24]
  50d368:	e1a00005 	mov	r0, r5
  50d36c:	eb009fff 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d370:	e5c40019 	strb	r0, [r4, #25]
  50d374:	e1a00005 	mov	r0, r5
  50d378:	eb009ffc 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d37c:	e5c4001a 	strb	r0, [r4, #26]
  50d380:	e1a00005 	mov	r0, r5
  50d384:	eb009ff9 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d388:	e5c4001c 	strb	r0, [r4, #28]
  50d38c:	e1a00005 	mov	r0, r5
  50d390:	eb009ff6 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d394:	e5c4001d 	strb	r0, [r4, #29]
  50d398:	e1a00005 	mov	r0, r5
  50d39c:	eb009ff3 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3a0:	e5c4001e 	strb	r0, [r4, #30]
  50d3a4:	e1a00005 	mov	r0, r5
  50d3a8:	eb009ff0 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3ac:	e5c40020 	strb	r0, [r4, #32]
  50d3b0:	e1a00005 	mov	r0, r5
  50d3b4:	eb009fed 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3b8:	e5c40021 	strb	r0, [r4, #33]
  50d3bc:	e1a00005 	mov	r0, r5
  50d3c0:	eb009fea 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3c4:	e5c40022 	strb	r0, [r4, #34]
  50d3c8:	e1a00005 	mov	r0, r5
  50d3cc:	eb009fe7 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3d0:	e5c40024 	strb	r0, [r4, #36]
  50d3d4:	e1a00005 	mov	r0, r5
  50d3d8:	eb009fe4 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3dc:	e5c40025 	strb	r0, [r4, #37]
  50d3e0:	e1a00005 	mov	r0, r5
  50d3e4:	eb009fe1 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3e8:	e5c40026 	strb	r0, [r4, #38]
  50d3ec:	e1a00005 	mov	r0, r5
  50d3f0:	eb009fde 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d3f4:	e5c40028 	strb	r0, [r4, #40]
  50d3f8:	e1a00005 	mov	r0, r5
  50d3fc:	eb009fdb 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d400:	e5c40029 	strb	r0, [r4, #41]
  50d404:	e1a00005 	mov	r0, r5
  50d408:	eb009fd8 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d40c:	e5c4002a 	strb	r0, [r4, #42]
  50d410:	eaffffc1 	b	50d31c <_ZN12SkyBoxColors11deserializeER10DataStreami+0x12c>
  50d414:	e5942014 	ldr	r2, [r4, #20]
  50d418:	e1a00005 	mov	r0, r5
  50d41c:	e5943010 	ldr	r3, [r4, #16]
  50d420:	e5842018 	str	r2, [r4, #24]
  50d424:	e5843014 	str	r3, [r4, #20]
  50d428:	eb009fd0 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d42c:	e5c4001c 	strb	r0, [r4, #28]
  50d430:	e1a00005 	mov	r0, r5
  50d434:	eb009fcd 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d438:	e5c4001d 	strb	r0, [r4, #29]
  50d43c:	e1a00005 	mov	r0, r5
  50d440:	eb009fca 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d444:	e5c4001e 	strb	r0, [r4, #30]
  50d448:	e1a00005 	mov	r0, r5
  50d44c:	eb009fc7 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d450:	e5c40020 	strb	r0, [r4, #32]
  50d454:	e1a00005 	mov	r0, r5
  50d458:	eb009fc4 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d45c:	e5c40021 	strb	r0, [r4, #33]
  50d460:	e1a00005 	mov	r0, r5
  50d464:	eb009fc1 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d468:	e5c40022 	strb	r0, [r4, #34]
  50d46c:	eaffff9f 	b	50d2f0 <_ZN12SkyBoxColors11deserializeER10DataStreami+0x100>
