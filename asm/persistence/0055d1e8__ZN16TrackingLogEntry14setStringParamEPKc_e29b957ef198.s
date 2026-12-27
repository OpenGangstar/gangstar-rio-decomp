/* _ZN16TrackingLogEntry14setStringParamEPKc
 * TrackingLogEntry::setStringParam(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14416
 * Address: 0x0055d1e8  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLogEntry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14416
 * Status: analysis listing
 */

0055d1e8 <_ZN16TrackingLogEntry14setStringParamEPKc>:
  55d1e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  55d1ec:	e2516000 	subs	r6, r1, #0	; 0x0
  55d1f0:	e1a05000 	mov	r5, r0
  55d1f4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d1f8:	e1a00006 	mov	r0, r6
  55d1fc:	ebf84cd8 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  55d200:	e3500080 	cmp	r0, #128	; 0x80
  55d204:	e1a04000 	mov	r4, r0
  55d208:	ca000041 	bgt	55d314 <_ZN16TrackingLogEntry14setStringParamEPKc+0x12c>
  55d20c:	e5950030 	ldr	r0, [r5, #48]
  55d210:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  55d214:	e240200c 	sub	r2, r0, #12	; 0xc
  55d218:	e510100c 	ldr	r1, [r0, #-12]
  55d21c:	91a03002 	movls	r3, r2
  55d220:	8a000072 	bhi	55d3f0 <_ZN16TrackingLogEntry14setStringParamEPKc+0x208>
  55d224:	e1560000 	cmp	r6, r0
  55d228:	3a000005 	bcc	55d244 <_ZN16TrackingLogEntry14setStringParamEPKc+0x5c>
  55d22c:	e0801001 	add	r1, r0, r1
  55d230:	e1560001 	cmp	r6, r1
  55d234:	8a000002 	bhi	55d244 <_ZN16TrackingLogEntry14setStringParamEPKc+0x5c>
  55d238:	e5921008 	ldr	r1, [r2, #8]
  55d23c:	e3510000 	cmp	r1, #0	; 0x0
  55d240:	da000039 	ble	55d32c <_ZN16TrackingLogEntry14setStringParamEPKc+0x144>
  55d244:	e5921004 	ldr	r1, [r2, #4]
  55d248:	e1540001 	cmp	r4, r1
  55d24c:	9a00005f 	bls	55d3d0 <_ZN16TrackingLogEntry14setStringParamEPKc+0x1e8>
  55d250:	e1a08081 	lsl	r8, r1, #1
  55d254:	e1540008 	cmp	r4, r8
  55d258:	21a08004 	movcs	r8, r4
  55d25c:	e288301d 	add	r3, r8, #29	; 0x1d
  55d260:	e288000d 	add	r0, r8, #13	; 0xd
  55d264:	e3530a01 	cmp	r3, #4096	; 0x1000
  55d268:	93a02000 	movls	r2, #0	; 0x0
  55d26c:	83a02001 	movhi	r2, #1	; 0x1
  55d270:	e1510008 	cmp	r1, r8
  55d274:	23a02000 	movcs	r2, #0	; 0x0
  55d278:	e3520000 	cmp	r2, #0	; 0x0
  55d27c:	0a000008 	beq	55d2a4 <_ZN16TrackingLogEntry14setStringParamEPKc+0xbc>
  55d280:	e1a03a03 	lsl	r3, r3, #20
  55d284:	e2888a01 	add	r8, r8, #4096	; 0x1000
  55d288:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  55d28c:	e1a03a23 	lsr	r3, r3, #20
  55d290:	e0633008 	rsb	r3, r3, r8
  55d294:	e1530002 	cmp	r3, r2
  55d298:	31a08003 	movcc	r8, r3
  55d29c:	21a08002 	movcs	r8, r2
  55d2a0:	e288000d 	add	r0, r8, #13	; 0xd
  55d2a4:	ebf8bc2f 	bl	38c368 <_Z11CustomAllocj>
  55d2a8:	e3a0a000 	mov	sl, #0	; 0x0
  55d2ac:	e59f316c 	ldr	r3, [pc, #364]	; 55d420 <_ZN16TrackingLogEntry14setStringParamEPKc+0x238>
  55d2b0:	e79f3003 	ldr	r3, [pc, r3]
  55d2b4:	e5808004 	str	r8, [r0, #4]
  55d2b8:	e1a07000 	mov	r7, r0
  55d2bc:	e580a008 	str	sl, [r0, #8]
  55d2c0:	e5958030 	ldr	r8, [r5, #48]
  55d2c4:	e248800c 	sub	r8, r8, #12	; 0xc
  55d2c8:	e1580003 	cmp	r8, r3
  55d2cc:	1a00004a 	bne	55d3fc <_ZN16TrackingLogEntry14setStringParamEPKc+0x214>
  55d2d0:	e1a03007 	mov	r3, r7
  55d2d4:	e287700c 	add	r7, r7, #12	; 0xc
  55d2d8:	e5857030 	str	r7, [r5, #48]
  55d2dc:	e1a02003 	mov	r2, r3
  55d2e0:	e3540000 	cmp	r4, #0	; 0x0
  55d2e4:	e3a01000 	mov	r1, #0	; 0x0
  55d2e8:	e5831008 	str	r1, [r3, #8]
  55d2ec:	e6824004 	str	r4, [r2], r4
  55d2f0:	e5c2100c 	strb	r1, [r2, #12]
  55d2f4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d2f8:	e3540001 	cmp	r4, #1	; 0x1
  55d2fc:	e5950030 	ldr	r0, [r5, #48]
  55d300:	0a000037 	beq	55d3e4 <_ZN16TrackingLogEntry14setStringParamEPKc+0x1fc>
  55d304:	e1a01006 	mov	r1, r6
  55d308:	e1a02004 	mov	r2, r4
  55d30c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  55d310:	eaf84f27 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55d314:	e5950030 	ldr	r0, [r5, #48]
  55d318:	e3a04080 	mov	r4, #128	; 0x80
  55d31c:	e240200c 	sub	r2, r0, #12	; 0xc
  55d320:	e510100c 	ldr	r1, [r0, #-12]
  55d324:	e1a03002 	mov	r3, r2
  55d328:	eaffffbd 	b	55d224 <_ZN16TrackingLogEntry14setStringParamEPKc+0x3c>
  55d32c:	e0602006 	rsb	r2, r0, r6
  55d330:	e1520004 	cmp	r2, r4
  55d334:	2a00000e 	bcs	55d374 <_ZN16TrackingLogEntry14setStringParamEPKc+0x18c>
  55d338:	e3520000 	cmp	r2, #0	; 0x0
  55d33c:	0a000006 	beq	55d35c <_ZN16TrackingLogEntry14setStringParamEPKc+0x174>
  55d340:	e3540001 	cmp	r4, #1	; 0x1
  55d344:	0a000017 	beq	55d3a8 <_ZN16TrackingLogEntry14setStringParamEPKc+0x1c0>
  55d348:	e1a01006 	mov	r1, r6
  55d34c:	e1a02004 	mov	r2, r4
  55d350:	ebf84cb6 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  55d354:	e5953030 	ldr	r3, [r5, #48]
  55d358:	e243300c 	sub	r3, r3, #12	; 0xc
  55d35c:	e1a02003 	mov	r2, r3
  55d360:	e3a01000 	mov	r1, #0	; 0x0
  55d364:	e5831008 	str	r1, [r3, #8]
  55d368:	e6824004 	str	r4, [r2], r4
  55d36c:	e5c2100c 	strb	r1, [r2, #12]
  55d370:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d374:	e3540001 	cmp	r4, #1	; 0x1
  55d378:	0a00000a 	beq	55d3a8 <_ZN16TrackingLogEntry14setStringParamEPKc+0x1c0>
  55d37c:	e1a01006 	mov	r1, r6
  55d380:	e1a02004 	mov	r2, r4
  55d384:	ebf84f0a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55d388:	e5953030 	ldr	r3, [r5, #48]
  55d38c:	e3a01000 	mov	r1, #0	; 0x0
  55d390:	e243300c 	sub	r3, r3, #12	; 0xc
  55d394:	e1a02003 	mov	r2, r3
  55d398:	e5831008 	str	r1, [r3, #8]
  55d39c:	e6824004 	str	r4, [r2], r4
  55d3a0:	e5c2100c 	strb	r1, [r2, #12]
  55d3a4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d3a8:	e5d63000 	ldrb	r3, [r6]
  55d3ac:	e3a01000 	mov	r1, #0	; 0x0
  55d3b0:	e5c03000 	strb	r3, [r0]
  55d3b4:	e5953030 	ldr	r3, [r5, #48]
  55d3b8:	e243300c 	sub	r3, r3, #12	; 0xc
  55d3bc:	e1a02003 	mov	r2, r3
  55d3c0:	e5831008 	str	r1, [r3, #8]
  55d3c4:	e6824004 	str	r4, [r2], r4
  55d3c8:	e5c2100c 	strb	r1, [r2, #12]
  55d3cc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d3d0:	e5922008 	ldr	r2, [r2, #8]
  55d3d4:	e3520000 	cmp	r2, #0	; 0x0
  55d3d8:	c1a08004 	movgt	r8, r4
  55d3dc:	caffff9e 	bgt	55d25c <_ZN16TrackingLogEntry14setStringParamEPKc+0x74>
  55d3e0:	eaffffbd 	b	55d2dc <_ZN16TrackingLogEntry14setStringParamEPKc+0xf4>
  55d3e4:	e5d63000 	ldrb	r3, [r6]
  55d3e8:	e5c03000 	strb	r3, [r0]
  55d3ec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  55d3f0:	e59f002c 	ldr	r0, [pc, #44]	; 55d424 <_ZN16TrackingLogEntry14setStringParamEPKc+0x23c>
  55d3f4:	e08f0000 	add	r0, pc, r0
  55d3f8:	eb1b704c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55d3fc:	e2880008 	add	r0, r8, #8	; 0x8
  55d400:	e3e01000 	mvn	r1, #0	; 0x0
  55d404:	eb1c9ab5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d408:	e150000a 	cmp	r0, sl
  55d40c:	caffffaf 	bgt	55d2d0 <_ZN16TrackingLogEntry14setStringParamEPKc+0xe8>
  55d410:	e1a00008 	mov	r0, r8
  55d414:	e1a0100a 	mov	r1, sl
  55d418:	ebf8bbd8 	bl	38c380 <_Z10CustomFreePvi>
  55d41c:	eaffffab 	b	55d2d0 <_ZN16TrackingLogEntry14setStringParamEPKc+0xe8>
  55d420:	0092c3ac 	.word	0x0092c3ac
  55d424:	007d10c8 	.word	0x007d10c8
