/* _ZN17DeathScreenLayoutC1Ev
 * DeathScreenLayout::DeathScreenLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22220
 * Address: 0x005c4288  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DeathScreenLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22220
 * Status: analysis listing
 */

005c4288 <_ZN17DeathScreenLayoutC1Ev>:
  5c4288:	e59f10ac 	ldr	r1, [pc, #172]	; 5c433c <_ZN17DeathScreenLayoutC1Ev+0xb4>
  5c428c:	e3a03001 	mov	r3, #1	; 0x1
  5c4290:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c4294:	e300294e 	movw	r2, #2382	; 0x94e
  5c4298:	e1a04000 	mov	r4, r0
  5c429c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c42a0:	e08f1001 	add	r1, pc, r1
  5c42a4:	e3a00f46 	mov	r0, #280	; 0x118
  5c42a8:	ebf71fff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c42ac:	e59f508c 	ldr	r5, [pc, #140]	; 5c4340 <_ZN17DeathScreenLayoutC1Ev+0xb8>
  5c42b0:	e59f108c 	ldr	r1, [pc, #140]	; 5c4344 <_ZN17DeathScreenLayoutC1Ev+0xbc>
  5c42b4:	e08f5005 	add	r5, pc, r5
  5c42b8:	e59f6088 	ldr	r6, [pc, #136]	; 5c4348 <_ZN17DeathScreenLayoutC1Ev+0xc0>
  5c42bc:	e08f1001 	add	r1, pc, r1
  5c42c0:	e1a02005 	mov	r2, r5
  5c42c4:	e08f6006 	add	r6, pc, r6
  5c42c8:	e1a07000 	mov	r7, r0
  5c42cc:	ebffd4cf 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c42d0:	e59f2074 	ldr	r2, [pc, #116]	; 5c434c <_ZN17DeathScreenLayoutC1Ev+0xc4>
  5c42d4:	e3a01001 	mov	r1, #1	; 0x1
  5c42d8:	e59f3070 	ldr	r3, [pc, #112]	; 5c4350 <_ZN17DeathScreenLayoutC1Ev+0xc8>
  5c42dc:	e5847004 	str	r7, [r4, #4]
  5c42e0:	e7962002 	ldr	r2, [r6, r2]
  5c42e4:	e7963003 	ldr	r3, [r6, r3]
  5c42e8:	e5c41008 	strb	r1, [r4, #8]
  5c42ec:	e2833008 	add	r3, r3, #8	; 0x8
  5c42f0:	e5843000 	str	r3, [r4]
  5c42f4:	e5d23000 	ldrb	r3, [r2]
  5c42f8:	e3530000 	cmp	r3, #0	; 0x0
  5c42fc:	0a00000b 	beq	5c4330 <_ZN17DeathScreenLayoutC1Ev+0xa8>
  5c4300:	e28d6004 	add	r6, sp, #4	; 0x4
  5c4304:	e1a01005 	mov	r1, r5
  5c4308:	e28d200c 	add	r2, sp, #12	; 0xc
  5c430c:	e1a00006 	mov	r0, r6
  5c4310:	eb1aa981 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c4314:	e1a00006 	mov	r0, r6
  5c4318:	e5941004 	ldr	r1, [r4, #4]
  5c431c:	ebffceb3 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c4320:	e59d0004 	ldr	r0, [sp, #4]
  5c4324:	e28d1008 	add	r1, sp, #8	; 0x8
  5c4328:	e240000c 	sub	r0, r0, #12	; 0xc
  5c432c:	eb1aa711 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c4330:	e1a00004 	mov	r0, r4
  5c4334:	e28dd014 	add	sp, sp, #20	; 0x14
  5c4338:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c433c:	0078d518 	.word	0x0078d518
  5c4340:	0078da28 	.word	0x0078da28
  5c4344:	0078da14 	.word	0x0078da14
  5c4348:	008c11e0 	.word	0x008c11e0
  5c434c:	00000794 	.word	0x00000794
  5c4350:	00002f70 	.word	0x00002f70
