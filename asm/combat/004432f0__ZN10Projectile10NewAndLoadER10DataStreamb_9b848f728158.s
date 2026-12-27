/* _ZN10Projectile10NewAndLoadER10DataStreamb
 * Projectile::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5178
 * Address: 0x004432f0  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 5178
 * Status: analysis listing
 */

004432f0 <_ZN10Projectile10NewAndLoadER10DataStreamb>:
  4432f0:	e59f3204 	ldr	r3, [pc, #516]	; 4434fc <_ZN10Projectile10NewAndLoadER10DataStreamb+0x20c>
  4432f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4432f8:	e59f5200 	ldr	r5, [pc, #512]	; 443500 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x210>
  4432fc:	e08f3003 	add	r3, pc, r3
  443300:	e24dd090 	sub	sp, sp, #144	; 0x90
  443304:	e1a04000 	mov	r4, r0
  443308:	e1a08001 	mov	r8, r1
  44330c:	e7935005 	ldr	r5, [r3, r5]
  443310:	e1a01004 	mov	r1, r4
  443314:	e1a0000d 	mov	r0, sp
  443318:	e3a06000 	mov	r6, #0	; 0x0
  44331c:	e58d600c 	str	r6, [sp, #12]
  443320:	e285300c 	add	r3, r5, #12	; 0xc
  443324:	e58d6010 	str	r6, [sp, #16]
  443328:	e58d3074 	str	r3, [sp, #116]
  44332c:	e58d3004 	str	r3, [sp, #4]
  443330:	e58d3028 	str	r3, [sp, #40]
  443334:	e58d3030 	str	r3, [sp, #48]
  443338:	e58d3034 	str	r3, [sp, #52]
  44333c:	e58d6014 	str	r6, [sp, #20]
  443340:	ebff71fd 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  443344:	e1a00004 	mov	r0, r4
  443348:	eb03c826 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  44334c:	e58d0064 	str	r0, [sp, #100]
  443350:	e1a00004 	mov	r0, r4
  443354:	eb03c823 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443358:	e58d0068 	str	r0, [sp, #104]
  44335c:	e1a00004 	mov	r0, r4
  443360:	eb03c820 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443364:	e58d006c 	str	r0, [sp, #108]
  443368:	e1a00004 	mov	r0, r4
  44336c:	eb03c81d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443370:	e28d1074 	add	r1, sp, #116	; 0x74
  443374:	e58d0070 	str	r0, [sp, #112]
  443378:	e1a00004 	mov	r0, r4
  44337c:	eb03c8b4 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  443380:	e1a00004 	mov	r0, r4
  443384:	eb03c817 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443388:	e58d0078 	str	r0, [sp, #120]
  44338c:	e1a00004 	mov	r0, r4
  443390:	eb03c814 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  443394:	e58d007c 	str	r0, [sp, #124]
  443398:	e1a00004 	mov	r0, r4
  44339c:	eb03c811 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4433a0:	e58d0080 	str	r0, [sp, #128]
  4433a4:	e1a00004 	mov	r0, r4
  4433a8:	eb03c80e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4433ac:	e58d0084 	str	r0, [sp, #132]
  4433b0:	e1a00004 	mov	r0, r4
  4433b4:	eb03c80b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4433b8:	e58d0088 	str	r0, [sp, #136]
  4433bc:	e1a00004 	mov	r0, r4
  4433c0:	eb03c808 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4433c4:	e1a01008 	mov	r1, r8
  4433c8:	e58d008c 	str	r0, [sp, #140]
  4433cc:	e1a0000d 	mov	r0, sp
  4433d0:	eb00004b 	bl	443504 <_ZN10Projectile10NewAndLoadERKN7Structs10ProjectileEb>
  4433d4:	e59d4074 	ldr	r4, [sp, #116]
  4433d8:	e244400c 	sub	r4, r4, #12	; 0xc
  4433dc:	e1540005 	cmp	r4, r5
  4433e0:	e1a07000 	mov	r7, r0
  4433e4:	1a000017 	bne	443448 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x158>
  4433e8:	e59d4034 	ldr	r4, [sp, #52]
  4433ec:	e244400c 	sub	r4, r4, #12	; 0xc
  4433f0:	e1550004 	cmp	r5, r4
  4433f4:	1a000037 	bne	4434d8 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x1e8>
  4433f8:	e59d4030 	ldr	r4, [sp, #48]
  4433fc:	e244400c 	sub	r4, r4, #12	; 0xc
  443400:	e1550004 	cmp	r5, r4
  443404:	1a00002a 	bne	4434b4 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x1c4>
  443408:	e59d4028 	ldr	r4, [sp, #40]
  44340c:	e244400c 	sub	r4, r4, #12	; 0xc
  443410:	e1550004 	cmp	r5, r4
  443414:	1a00001d 	bne	443490 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x1a0>
  443418:	e59d000c 	ldr	r0, [sp, #12]
  44341c:	e3500000 	cmp	r0, #0	; 0x0
  443420:	0a000001 	beq	44342c <_ZN10Projectile10NewAndLoadER10DataStreamb+0x13c>
  443424:	e3a01000 	mov	r1, #0	; 0x0
  443428:	ebfd23d4 	bl	38c380 <_Z10CustomFreePvi>
  44342c:	e59d4004 	ldr	r4, [sp, #4]
  443430:	e244400c 	sub	r4, r4, #12	; 0xc
  443434:	e1550004 	cmp	r5, r4
  443438:	1a00000b 	bne	44346c <_ZN10Projectile10NewAndLoadER10DataStreamb+0x17c>
  44343c:	e1a00007 	mov	r0, r7
  443440:	e28dd090 	add	sp, sp, #144	; 0x90
  443444:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  443448:	e2840008 	add	r0, r4, #8	; 0x8
  44344c:	e3e01000 	mvn	r1, #0	; 0x0
  443450:	eb2102a2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  443454:	e1500006 	cmp	r0, r6
  443458:	caffffe2 	bgt	4433e8 <_ZN10Projectile10NewAndLoadER10DataStreamb+0xf8>
  44345c:	e1a00004 	mov	r0, r4
  443460:	e1a01006 	mov	r1, r6
  443464:	ebfd23c5 	bl	38c380 <_Z10CustomFreePvi>
  443468:	eaffffde 	b	4433e8 <_ZN10Projectile10NewAndLoadER10DataStreamb+0xf8>
  44346c:	e2840008 	add	r0, r4, #8	; 0x8
  443470:	e3e01000 	mvn	r1, #0	; 0x0
  443474:	eb210299 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  443478:	e3500000 	cmp	r0, #0	; 0x0
  44347c:	caffffee 	bgt	44343c <_ZN10Projectile10NewAndLoadER10DataStreamb+0x14c>
  443480:	e1a00004 	mov	r0, r4
  443484:	e3a01000 	mov	r1, #0	; 0x0
  443488:	ebfd23bc 	bl	38c380 <_Z10CustomFreePvi>
  44348c:	eaffffea 	b	44343c <_ZN10Projectile10NewAndLoadER10DataStreamb+0x14c>
  443490:	e2840008 	add	r0, r4, #8	; 0x8
  443494:	e3e01000 	mvn	r1, #0	; 0x0
  443498:	eb210290 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44349c:	e3500000 	cmp	r0, #0	; 0x0
  4434a0:	caffffdc 	bgt	443418 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x128>
  4434a4:	e1a00004 	mov	r0, r4
  4434a8:	e3a01000 	mov	r1, #0	; 0x0
  4434ac:	ebfd23b3 	bl	38c380 <_Z10CustomFreePvi>
  4434b0:	eaffffd8 	b	443418 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x128>
  4434b4:	e2840008 	add	r0, r4, #8	; 0x8
  4434b8:	e3e01000 	mvn	r1, #0	; 0x0
  4434bc:	eb210287 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4434c0:	e3500000 	cmp	r0, #0	; 0x0
  4434c4:	caffffcf 	bgt	443408 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x118>
  4434c8:	e1a00004 	mov	r0, r4
  4434cc:	e3a01000 	mov	r1, #0	; 0x0
  4434d0:	ebfd23aa 	bl	38c380 <_Z10CustomFreePvi>
  4434d4:	eaffffcb 	b	443408 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x118>
  4434d8:	e2840008 	add	r0, r4, #8	; 0x8
  4434dc:	e3e01000 	mvn	r1, #0	; 0x0
  4434e0:	eb21027e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4434e4:	e3500000 	cmp	r0, #0	; 0x0
  4434e8:	caffffc2 	bgt	4433f8 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x108>
  4434ec:	e1a00004 	mov	r0, r4
  4434f0:	e3a01000 	mov	r1, #0	; 0x0
  4434f4:	ebfd23a1 	bl	38c380 <_Z10CustomFreePvi>
  4434f8:	eaffffbe 	b	4433f8 <_ZN10Projectile10NewAndLoadER10DataStreamb+0x108>
  4434fc:	00a421a8 	.word	0x00a421a8
  443500:	000041b8 	.word	0x000041b8
