/* _ZN15ShopItemManagerD2Ev
 * ShopItemManager::~ShopItemManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16863
 * Address: 0x003e71fc  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16863
 * Status: analysis listing
 */

003e71fc <_ZN15ShopItemManagerD2Ev>:
  3e71fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3e7200:	e59f9250 	ldr	r9, [pc, #592]	; 3e7458 <_ZN15ShopItemManagerD2Ev+0x25c>
  3e7204:	e59f3250 	ldr	r3, [pc, #592]	; 3e745c <_ZN15ShopItemManagerD2Ev+0x260>
  3e7208:	e1a06000 	mov	r6, r0
  3e720c:	e08f9009 	add	r9, pc, r9
  3e7210:	e590405c 	ldr	r4, [r0, #92]
  3e7214:	e7997003 	ldr	r7, [r9, r3]
  3e7218:	e244400c 	sub	r4, r4, #12	; 0xc
  3e721c:	e1540007 	cmp	r4, r7
  3e7220:	1a000083 	bne	3e7434 <_ZN15ShopItemManagerD2Ev+0x238>
  3e7224:	e5964058 	ldr	r4, [r6, #88]
  3e7228:	e244400c 	sub	r4, r4, #12	; 0xc
  3e722c:	e1570004 	cmp	r7, r4
  3e7230:	1a000076 	bne	3e7410 <_ZN15ShopItemManagerD2Ev+0x214>
  3e7234:	e5964054 	ldr	r4, [r6, #84]
  3e7238:	e244400c 	sub	r4, r4, #12	; 0xc
  3e723c:	e1570004 	cmp	r7, r4
  3e7240:	1a000069 	bne	3e73ec <_ZN15ShopItemManagerD2Ev+0x1f0>
  3e7244:	e5964050 	ldr	r4, [r6, #80]
  3e7248:	e244400c 	sub	r4, r4, #12	; 0xc
  3e724c:	e1570004 	cmp	r7, r4
  3e7250:	1a00005c 	bne	3e73c8 <_ZN15ShopItemManagerD2Ev+0x1cc>
  3e7254:	e596404c 	ldr	r4, [r6, #76]
  3e7258:	e244400c 	sub	r4, r4, #12	; 0xc
  3e725c:	e1570004 	cmp	r7, r4
  3e7260:	1a00004f 	bne	3e73a4 <_ZN15ShopItemManagerD2Ev+0x1a8>
  3e7264:	e5964048 	ldr	r4, [r6, #72]
  3e7268:	e244400c 	sub	r4, r4, #12	; 0xc
  3e726c:	e1570004 	cmp	r7, r4
  3e7270:	1a000042 	bne	3e7380 <_ZN15ShopItemManagerD2Ev+0x184>
  3e7274:	e596403c 	ldr	r4, [r6, #60]
  3e7278:	e5968040 	ldr	r8, [r6, #64]
  3e727c:	e1540008 	cmp	r4, r8
  3e7280:	0a00000a 	beq	3e72b0 <_ZN15ShopItemManagerD2Ev+0xb4>
  3e7284:	e59f31d4 	ldr	r3, [pc, #468]	; 3e7460 <_ZN15ShopItemManagerD2Ev+0x264>
  3e7288:	e799a003 	ldr	sl, [r9, r3]
  3e728c:	e28aa008 	add	sl, sl, #8	; 0x8
  3e7290:	e5945038 	ldr	r5, [r4, #56]
  3e7294:	e584a000 	str	sl, [r4]
  3e7298:	e284403c 	add	r4, r4, #60	; 0x3c
  3e729c:	e245500c 	sub	r5, r5, #12	; 0xc
  3e72a0:	e1570005 	cmp	r7, r5
  3e72a4:	1a00002c 	bne	3e735c <_ZN15ShopItemManagerD2Ev+0x160>
  3e72a8:	e1580004 	cmp	r8, r4
  3e72ac:	1afffff7 	bne	3e7290 <_ZN15ShopItemManagerD2Ev+0x94>
  3e72b0:	e596003c 	ldr	r0, [r6, #60]
  3e72b4:	e3500000 	cmp	r0, #0	; 0x0
  3e72b8:	0a000001 	beq	3e72c4 <_ZN15ShopItemManagerD2Ev+0xc8>
  3e72bc:	e3a01000 	mov	r1, #0	; 0x0
  3e72c0:	ebfe942e 	bl	38c380 <_Z10CustomFreePvi>
  3e72c4:	e2860030 	add	r0, r6, #48	; 0x30
  3e72c8:	eb0042d6 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e72cc:	e2860024 	add	r0, r6, #36	; 0x24
  3e72d0:	eb0042d4 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e72d4:	e2860018 	add	r0, r6, #24	; 0x18
  3e72d8:	eb0042d2 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e72dc:	e596300c 	ldr	r3, [r6, #12]
  3e72e0:	e5962010 	ldr	r2, [r6, #16]
  3e72e4:	e1530002 	cmp	r3, r2
  3e72e8:	0a000005 	beq	3e7304 <_ZN15ShopItemManagerD2Ev+0x108>
  3e72ec:	e59f1170 	ldr	r1, [pc, #368]	; 3e7464 <_ZN15ShopItemManagerD2Ev+0x268>
  3e72f0:	e7991001 	ldr	r1, [r9, r1]
  3e72f4:	e2811008 	add	r1, r1, #8	; 0x8
  3e72f8:	e4831050 	str	r1, [r3], #80
  3e72fc:	e1520003 	cmp	r2, r3
  3e7300:	1afffffc 	bne	3e72f8 <_ZN15ShopItemManagerD2Ev+0xfc>
  3e7304:	e596000c 	ldr	r0, [r6, #12]
  3e7308:	e3500000 	cmp	r0, #0	; 0x0
  3e730c:	0a000001 	beq	3e7318 <_ZN15ShopItemManagerD2Ev+0x11c>
  3e7310:	e3a01000 	mov	r1, #0	; 0x0
  3e7314:	ebfe9419 	bl	38c380 <_Z10CustomFreePvi>
  3e7318:	e5963000 	ldr	r3, [r6]
  3e731c:	e5962004 	ldr	r2, [r6, #4]
  3e7320:	e1530002 	cmp	r3, r2
  3e7324:	0a000005 	beq	3e7340 <_ZN15ShopItemManagerD2Ev+0x144>
  3e7328:	e59f1134 	ldr	r1, [pc, #308]	; 3e7464 <_ZN15ShopItemManagerD2Ev+0x268>
  3e732c:	e7991001 	ldr	r1, [r9, r1]
  3e7330:	e2811008 	add	r1, r1, #8	; 0x8
  3e7334:	e4831050 	str	r1, [r3], #80
  3e7338:	e1520003 	cmp	r2, r3
  3e733c:	1afffffc 	bne	3e7334 <_ZN15ShopItemManagerD2Ev+0x138>
  3e7340:	e5960000 	ldr	r0, [r6]
  3e7344:	e3500000 	cmp	r0, #0	; 0x0
  3e7348:	0a000001 	beq	3e7354 <_ZN15ShopItemManagerD2Ev+0x158>
  3e734c:	e3a01000 	mov	r1, #0	; 0x0
  3e7350:	ebfe940a 	bl	38c380 <_Z10CustomFreePvi>
  3e7354:	e1a00006 	mov	r0, r6
  3e7358:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e735c:	e3e01000 	mvn	r1, #0	; 0x0
  3e7360:	e2850008 	add	r0, r5, #8	; 0x8
  3e7364:	eb2272dd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7368:	e3500000 	cmp	r0, #0	; 0x0
  3e736c:	caffffcd 	bgt	3e72a8 <_ZN15ShopItemManagerD2Ev+0xac>
  3e7370:	e1a00005 	mov	r0, r5
  3e7374:	e3a01000 	mov	r1, #0	; 0x0
  3e7378:	ebfe9400 	bl	38c380 <_Z10CustomFreePvi>
  3e737c:	eaffffc9 	b	3e72a8 <_ZN15ShopItemManagerD2Ev+0xac>
  3e7380:	e2840008 	add	r0, r4, #8	; 0x8
  3e7384:	e3e01000 	mvn	r1, #0	; 0x0
  3e7388:	eb2272d4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e738c:	e3500000 	cmp	r0, #0	; 0x0
  3e7390:	caffffb7 	bgt	3e7274 <_ZN15ShopItemManagerD2Ev+0x78>
  3e7394:	e1a00004 	mov	r0, r4
  3e7398:	e3a01000 	mov	r1, #0	; 0x0
  3e739c:	ebfe93f7 	bl	38c380 <_Z10CustomFreePvi>
  3e73a0:	eaffffb3 	b	3e7274 <_ZN15ShopItemManagerD2Ev+0x78>
  3e73a4:	e2840008 	add	r0, r4, #8	; 0x8
  3e73a8:	e3e01000 	mvn	r1, #0	; 0x0
  3e73ac:	eb2272cb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e73b0:	e3500000 	cmp	r0, #0	; 0x0
  3e73b4:	caffffaa 	bgt	3e7264 <_ZN15ShopItemManagerD2Ev+0x68>
  3e73b8:	e1a00004 	mov	r0, r4
  3e73bc:	e3a01000 	mov	r1, #0	; 0x0
  3e73c0:	ebfe93ee 	bl	38c380 <_Z10CustomFreePvi>
  3e73c4:	eaffffa6 	b	3e7264 <_ZN15ShopItemManagerD2Ev+0x68>
  3e73c8:	e2840008 	add	r0, r4, #8	; 0x8
  3e73cc:	e3e01000 	mvn	r1, #0	; 0x0
  3e73d0:	eb2272c2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e73d4:	e3500000 	cmp	r0, #0	; 0x0
  3e73d8:	caffff9d 	bgt	3e7254 <_ZN15ShopItemManagerD2Ev+0x58>
  3e73dc:	e1a00004 	mov	r0, r4
  3e73e0:	e3a01000 	mov	r1, #0	; 0x0
  3e73e4:	ebfe93e5 	bl	38c380 <_Z10CustomFreePvi>
  3e73e8:	eaffff99 	b	3e7254 <_ZN15ShopItemManagerD2Ev+0x58>
  3e73ec:	e2840008 	add	r0, r4, #8	; 0x8
  3e73f0:	e3e01000 	mvn	r1, #0	; 0x0
  3e73f4:	eb2272b9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e73f8:	e3500000 	cmp	r0, #0	; 0x0
  3e73fc:	caffff90 	bgt	3e7244 <_ZN15ShopItemManagerD2Ev+0x48>
  3e7400:	e1a00004 	mov	r0, r4
  3e7404:	e3a01000 	mov	r1, #0	; 0x0
  3e7408:	ebfe93dc 	bl	38c380 <_Z10CustomFreePvi>
  3e740c:	eaffff8c 	b	3e7244 <_ZN15ShopItemManagerD2Ev+0x48>
  3e7410:	e2840008 	add	r0, r4, #8	; 0x8
  3e7414:	e3e01000 	mvn	r1, #0	; 0x0
  3e7418:	eb2272b0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e741c:	e3500000 	cmp	r0, #0	; 0x0
  3e7420:	caffff83 	bgt	3e7234 <_ZN15ShopItemManagerD2Ev+0x38>
  3e7424:	e1a00004 	mov	r0, r4
  3e7428:	e3a01000 	mov	r1, #0	; 0x0
  3e742c:	ebfe93d3 	bl	38c380 <_Z10CustomFreePvi>
  3e7430:	eaffff7f 	b	3e7234 <_ZN15ShopItemManagerD2Ev+0x38>
  3e7434:	e2840008 	add	r0, r4, #8	; 0x8
  3e7438:	e3e01000 	mvn	r1, #0	; 0x0
  3e743c:	eb2272a7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7440:	e3500000 	cmp	r0, #0	; 0x0
  3e7444:	caffff76 	bgt	3e7224 <_ZN15ShopItemManagerD2Ev+0x28>
  3e7448:	e1a00004 	mov	r0, r4
  3e744c:	e3a01000 	mov	r1, #0	; 0x0
  3e7450:	ebfe93ca 	bl	38c380 <_Z10CustomFreePvi>
  3e7454:	eaffff72 	b	3e7224 <_ZN15ShopItemManagerD2Ev+0x28>
  3e7458:	00a9e298 	.word	0x00a9e298
  3e745c:	000041b8 	.word	0x000041b8
  3e7460:	00000f34 	.word	0x00000f34
  3e7464:	00001dcc 	.word	0x00001dcc
