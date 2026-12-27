/* _ZN10Helicopter10NewAndLoadER10DataStreamb
 * Helicopter::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19979
 * Address: 0x004e5284  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 19979
 * Status: analysis listing
 */

004e5284 <_ZN10Helicopter10NewAndLoadER10DataStreamb>:
  4e5284:	e59f3110 	ldr	r3, [pc, #272]	; 4e539c <_ZN10Helicopter10NewAndLoadER10DataStreamb+0x118>
  4e5288:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4e528c:	e59f710c 	ldr	r7, [pc, #268]	; 4e53a0 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0x11c>
  4e5290:	e08f3003 	add	r3, pc, r3
  4e5294:	e24dde17 	sub	sp, sp, #368	; 0x170
  4e5298:	e1a06000 	mov	r6, r0
  4e529c:	e1a08001 	mov	r8, r1
  4e52a0:	e7937007 	ldr	r7, [r3, r7]
  4e52a4:	e1a01006 	mov	r1, r6
  4e52a8:	e1a0000d 	mov	r0, sp
  4e52ac:	e3a04000 	mov	r4, #0	; 0x0
  4e52b0:	e58d400c 	str	r4, [sp, #12]
  4e52b4:	e287300c 	add	r3, r7, #12	; 0xc
  4e52b8:	e58d4010 	str	r4, [sp, #16]
  4e52bc:	e1a0500d 	mov	r5, sp
  4e52c0:	e58d316c 	str	r3, [sp, #364]
  4e52c4:	e58d3004 	str	r3, [sp, #4]
  4e52c8:	e58d3028 	str	r3, [sp, #40]
  4e52cc:	e58d3030 	str	r3, [sp, #48]
  4e52d0:	e58d3034 	str	r3, [sp, #52]
  4e52d4:	e58d30d4 	str	r3, [sp, #212]
  4e52d8:	e58d3104 	str	r3, [sp, #260]
  4e52dc:	e58d3124 	str	r3, [sp, #292]
  4e52e0:	e58d3168 	str	r3, [sp, #360]
  4e52e4:	e58d4014 	str	r4, [sp, #20]
  4e52e8:	e58d409c 	str	r4, [sp, #156]
  4e52ec:	e58d40a0 	str	r4, [sp, #160]
  4e52f0:	e58d40a4 	str	r4, [sp, #164]
  4e52f4:	ebffa86d 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4e52f8:	e1a00006 	mov	r0, r6
  4e52fc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  4e5300:	eb0140d3 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4e5304:	e1a00006 	mov	r0, r6
  4e5308:	e28d1f5b 	add	r1, sp, #364	; 0x16c
  4e530c:	eb0140d0 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4e5310:	e1a01008 	mov	r1, r8
  4e5314:	e1a0000d 	mov	r0, sp
  4e5318:	eb000021 	bl	4e53a4 <_ZN10Helicopter10NewAndLoadERKN7Structs10HelicopterEb>
  4e531c:	e59d616c 	ldr	r6, [sp, #364]
  4e5320:	e246600c 	sub	r6, r6, #12	; 0xc
  4e5324:	e1560007 	cmp	r6, r7
  4e5328:	e1a08000 	mov	r8, r0
  4e532c:	1a000008 	bne	4e5354 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xd0>
  4e5330:	e59d4168 	ldr	r4, [sp, #360]
  4e5334:	e244400c 	sub	r4, r4, #12	; 0xc
  4e5338:	e1540007 	cmp	r4, r7
  4e533c:	1a00000d 	bne	4e5378 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xf4>
  4e5340:	e1a0000d 	mov	r0, sp
  4e5344:	eb00bd68 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  4e5348:	e1a00008 	mov	r0, r8
  4e534c:	e28dde17 	add	sp, sp, #368	; 0x170
  4e5350:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4e5354:	e2860008 	add	r0, r6, #8	; 0x8
  4e5358:	e3e01000 	mvn	r1, #0	; 0x0
  4e535c:	eb1e7adf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4e5360:	e1500004 	cmp	r0, r4
  4e5364:	cafffff1 	bgt	4e5330 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xac>
  4e5368:	e1a00006 	mov	r0, r6
  4e536c:	e1a01004 	mov	r1, r4
  4e5370:	ebfa9c02 	bl	38c380 <_Z10CustomFreePvi>
  4e5374:	eaffffed 	b	4e5330 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xac>
  4e5378:	e2840008 	add	r0, r4, #8	; 0x8
  4e537c:	e3e01000 	mvn	r1, #0	; 0x0
  4e5380:	eb1e7ad6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4e5384:	e3500000 	cmp	r0, #0	; 0x0
  4e5388:	caffffec 	bgt	4e5340 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xbc>
  4e538c:	e1a00004 	mov	r0, r4
  4e5390:	e3a01000 	mov	r1, #0	; 0x0
  4e5394:	ebfa9bf9 	bl	38c380 <_Z10CustomFreePvi>
  4e5398:	eaffffe8 	b	4e5340 <_ZN10Helicopter10NewAndLoadER10DataStreamb+0xbc>
  4e539c:	009a0214 	.word	0x009a0214
  4e53a0:	000041b8 	.word	0x000041b8
