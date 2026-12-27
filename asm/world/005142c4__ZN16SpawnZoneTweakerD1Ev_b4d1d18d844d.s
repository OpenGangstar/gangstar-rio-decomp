/* _ZN16SpawnZoneTweakerD1Ev
 * SpawnZoneTweaker::~SpawnZoneTweaker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6291
 * Address: 0x005142c4  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZoneTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6291
 * Status: analysis listing
 */

005142c4 <_ZN16SpawnZoneTweakerD1Ev>:
  5142c4:	e92d4070 	push	{r4, r5, r6, lr}
  5142c8:	e59f4078 	ldr	r4, [pc, #120]	; 514348 <_ZN16SpawnZoneTweakerD1Ev+0x84>
  5142cc:	e59f2078 	ldr	r2, [pc, #120]	; 51434c <_ZN16SpawnZoneTweakerD1Ev+0x88>
  5142d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5142d4:	e08f4004 	add	r4, pc, r4
  5142d8:	e59f3070 	ldr	r3, [pc, #112]	; 514350 <_ZN16SpawnZoneTweakerD1Ev+0x8c>
  5142dc:	e590605c 	ldr	r6, [r0, #92]
  5142e0:	e1a05000 	mov	r5, r0
  5142e4:	e7942002 	ldr	r2, [r4, r2]
  5142e8:	e246600c 	sub	r6, r6, #12	; 0xc
  5142ec:	e7943003 	ldr	r3, [r4, r3]
  5142f0:	e1560002 	cmp	r6, r2
  5142f4:	e2833008 	add	r3, r3, #8	; 0x8
  5142f8:	e5803000 	str	r3, [r0]
  5142fc:	1a000008 	bne	514324 <_ZN16SpawnZoneTweakerD1Ev+0x60>
  514300:	e59f304c 	ldr	r3, [pc, #76]	; 514354 <_ZN16SpawnZoneTweakerD1Ev+0x90>
  514304:	e1a00005 	mov	r0, r5
  514308:	e7943003 	ldr	r3, [r4, r3]
  51430c:	e2833008 	add	r3, r3, #8	; 0x8
  514310:	e5853000 	str	r3, [r5]
  514314:	eb0fe9ee 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  514318:	e1a00005 	mov	r0, r5
  51431c:	e28dd008 	add	sp, sp, #8	; 0x8
  514320:	e8bd8070 	pop	{r4, r5, r6, pc}
  514324:	e2860008 	add	r0, r6, #8	; 0x8
  514328:	e3e01000 	mvn	r1, #0	; 0x0
  51432c:	eb1dbeeb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  514330:	e3500000 	cmp	r0, #0	; 0x0
  514334:	cafffff1 	bgt	514300 <_ZN16SpawnZoneTweakerD1Ev+0x3c>
  514338:	e1a00006 	mov	r0, r6
  51433c:	e28d1004 	add	r1, sp, #4	; 0x4
  514340:	eb1d670b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  514344:	eaffffed 	b	514300 <_ZN16SpawnZoneTweakerD1Ev+0x3c>
  514348:	009711d0 	.word	0x009711d0
  51434c:	00004b4c 	.word	0x00004b4c
  514350:	00002394 	.word	0x00002394
  514354:	00003e54 	.word	0x00003e54
