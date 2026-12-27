/* _ZN17DeathScreenLayoutC2Ev
 * DeathScreenLayout::DeathScreenLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11482
 * Address: 0x005c41bc  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DeathScreenLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11482
 * Status: analysis listing
 */

005c41bc <_ZN17DeathScreenLayoutC2Ev>:
  5c41bc:	e59f10ac 	ldr	r1, [pc, #172]	; 5c4270 <_ZN17DeathScreenLayoutC2Ev+0xb4>
  5c41c0:	e3a03001 	mov	r3, #1	; 0x1
  5c41c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c41c8:	e300294e 	movw	r2, #2382	; 0x94e
  5c41cc:	e1a04000 	mov	r4, r0
  5c41d0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c41d4:	e08f1001 	add	r1, pc, r1
  5c41d8:	e3a00f46 	mov	r0, #280	; 0x118
  5c41dc:	ebf72032 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c41e0:	e59f508c 	ldr	r5, [pc, #140]	; 5c4274 <_ZN17DeathScreenLayoutC2Ev+0xb8>
  5c41e4:	e59f108c 	ldr	r1, [pc, #140]	; 5c4278 <_ZN17DeathScreenLayoutC2Ev+0xbc>
  5c41e8:	e08f5005 	add	r5, pc, r5
  5c41ec:	e59f6088 	ldr	r6, [pc, #136]	; 5c427c <_ZN17DeathScreenLayoutC2Ev+0xc0>
  5c41f0:	e08f1001 	add	r1, pc, r1
  5c41f4:	e1a02005 	mov	r2, r5
  5c41f8:	e08f6006 	add	r6, pc, r6
  5c41fc:	e1a07000 	mov	r7, r0
  5c4200:	ebffd502 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5c4204:	e59f2074 	ldr	r2, [pc, #116]	; 5c4280 <_ZN17DeathScreenLayoutC2Ev+0xc4>
  5c4208:	e3a01001 	mov	r1, #1	; 0x1
  5c420c:	e59f3070 	ldr	r3, [pc, #112]	; 5c4284 <_ZN17DeathScreenLayoutC2Ev+0xc8>
  5c4210:	e5847004 	str	r7, [r4, #4]
  5c4214:	e7962002 	ldr	r2, [r6, r2]
  5c4218:	e7963003 	ldr	r3, [r6, r3]
  5c421c:	e5c41008 	strb	r1, [r4, #8]
  5c4220:	e2833008 	add	r3, r3, #8	; 0x8
  5c4224:	e5843000 	str	r3, [r4]
  5c4228:	e5d23000 	ldrb	r3, [r2]
  5c422c:	e3530000 	cmp	r3, #0	; 0x0
  5c4230:	0a00000b 	beq	5c4264 <_ZN17DeathScreenLayoutC2Ev+0xa8>
  5c4234:	e28d6004 	add	r6, sp, #4	; 0x4
  5c4238:	e1a01005 	mov	r1, r5
  5c423c:	e28d200c 	add	r2, sp, #12	; 0xc
  5c4240:	e1a00006 	mov	r0, r6
  5c4244:	eb1aa9b4 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c4248:	e1a00006 	mov	r0, r6
  5c424c:	e5941004 	ldr	r1, [r4, #4]
  5c4250:	ebffcee6 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5c4254:	e59d0004 	ldr	r0, [sp, #4]
  5c4258:	e28d1008 	add	r1, sp, #8	; 0x8
  5c425c:	e240000c 	sub	r0, r0, #12	; 0xc
  5c4260:	eb1aa744 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c4264:	e1a00004 	mov	r0, r4
  5c4268:	e28dd014 	add	sp, sp, #20	; 0x14
  5c426c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c4270:	0078d5e4 	.word	0x0078d5e4
  5c4274:	0078daf4 	.word	0x0078daf4
  5c4278:	0078dae0 	.word	0x0078dae0
  5c427c:	008c12ac 	.word	0x008c12ac
  5c4280:	00000794 	.word	0x00000794
  5c4284:	00002f70 	.word	0x00002f70
