/* _ZN9Character10attachPropEPK4Prop
 * Character::attachProp(Prop const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35506
 * Address: 0x0057e1e4  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35506
 * Status: analysis listing
 */

0057e1e4 <_ZN9Character10attachPropEPK4Prop>:
  57e1e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57e1e8:	e59038f0 	ldr	r3, [r0, #2288]
  57e1ec:	e24dd050 	sub	sp, sp, #80	; 0x50
  57e1f0:	e1a06000 	mov	r6, r0
  57e1f4:	e1530001 	cmp	r3, r1
  57e1f8:	e1a05001 	mov	r5, r1
  57e1fc:	0a00005c 	beq	57e374 <_ZN9Character10attachPropEPK4Prop+0x190>
  57e200:	e28d004c 	add	r0, sp, #76	; 0x4c
  57e204:	e5961024 	ldr	r1, [r6, #36]
  57e208:	e5952004 	ldr	r2, [r5, #4]
  57e20c:	eb0469eb 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  57e210:	e59d404c 	ldr	r4, [sp, #76]
  57e214:	e3540000 	cmp	r4, #0	; 0x0
  57e218:	0a000007 	beq	57e23c <_ZN9Character10attachPropEPK4Prop+0x58>
  57e21c:	e5943000 	ldr	r3, [r4]
  57e220:	e3a01001 	mov	r1, #1	; 0x1
  57e224:	e513800c 	ldr	r8, [r3, #-12]
  57e228:	e0847008 	add	r7, r4, r8
  57e22c:	e2870004 	add	r0, r7, #4	; 0x4
  57e230:	ebf82290 	bl	386c78 <__aeabi_uwrite8+0x648>
  57e234:	e3500000 	cmp	r0, #0	; 0x0
  57e238:	0a000038 	beq	57e320 <_ZN9Character10attachPropEPK4Prop+0x13c>
  57e23c:	e5951000 	ldr	r1, [r5]
  57e240:	e3510000 	cmp	r1, #0	; 0x0
  57e244:	0a000040 	beq	57e34c <_ZN9Character10attachPropEPK4Prop+0x168>
  57e248:	e28d7048 	add	r7, sp, #72	; 0x48
  57e24c:	e5952008 	ldr	r2, [r5, #8]
  57e250:	e1a00007 	mov	r0, r7
  57e254:	eb0469d9 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  57e258:	e59d8048 	ldr	r8, [sp, #72]
  57e25c:	e3580000 	cmp	r8, #0	; 0x0
  57e260:	0a000023 	beq	57e2f4 <_ZN9Character10attachPropEPK4Prop+0x110>
  57e264:	e3540000 	cmp	r4, #0	; 0x0
  57e268:	0a000019 	beq	57e2d4 <_ZN9Character10attachPropEPK4Prop+0xf0>
  57e26c:	e28d8004 	add	r8, sp, #4	; 0x4
  57e270:	e3a01000 	mov	r1, #0	; 0x0
  57e274:	e1a00008 	mov	r0, r8
  57e278:	e3a02040 	mov	r2, #64	; 0x40
  57e27c:	ebf7ca3b 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  57e280:	eef77a00 	fconsts	s15, #112
  57e284:	e59d0048 	ldr	r0, [sp, #72]
  57e288:	e3a03001 	mov	r3, #1	; 0x1
  57e28c:	e5cd3044 	strb	r3, [sp, #68]
  57e290:	e3500000 	cmp	r0, #0	; 0x0
  57e294:	edcd7a10 	fsts	s15, [sp, #64]
  57e298:	edcd7a01 	fsts	s15, [sp, #4]
  57e29c:	edcd7a06 	fsts	s15, [sp, #24]
  57e2a0:	edcd7a0b 	fsts	s15, [sp, #44]
  57e2a4:	0a000034 	beq	57e37c <_ZN9Character10attachPropEPK4Prop+0x198>
  57e2a8:	e1a01008 	mov	r1, r8
  57e2ac:	eb0466e4 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  57e2b0:	e1a00004 	mov	r0, r4
  57e2b4:	e1a01007 	mov	r1, r7
  57e2b8:	e5943000 	ldr	r3, [r4]
  57e2bc:	e1a0e00f 	mov	lr, pc
  57e2c0:	e593f070 	ldr	pc, [r3, #112]
  57e2c4:	e59d8048 	ldr	r8, [sp, #72]
  57e2c8:	e58658f0 	str	r5, [r6, #2288]
  57e2cc:	e3580000 	cmp	r8, #0	; 0x0
  57e2d0:	0a000007 	beq	57e2f4 <_ZN9Character10attachPropEPK4Prop+0x110>
  57e2d4:	e5983000 	ldr	r3, [r8]
  57e2d8:	e3a01001 	mov	r1, #1	; 0x1
  57e2dc:	e513500c 	ldr	r5, [r3, #-12]
  57e2e0:	e0884005 	add	r4, r8, r5
  57e2e4:	e2840004 	add	r0, r4, #4	; 0x4
  57e2e8:	ebf82262 	bl	386c78 <__aeabi_uwrite8+0x648>
  57e2ec:	e3500000 	cmp	r0, #0	; 0x0
  57e2f0:	0a000001 	beq	57e2fc <_ZN9Character10attachPropEPK4Prop+0x118>
  57e2f4:	e28dd050 	add	sp, sp, #80	; 0x50
  57e2f8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57e2fc:	e1a00004 	mov	r0, r4
  57e300:	e7983005 	ldr	r3, [r8, r5]
  57e304:	e1a0e00f 	mov	lr, pc
  57e308:	e593f008 	ldr	pc, [r3, #8]
  57e30c:	e7983005 	ldr	r3, [r8, r5]
  57e310:	e1a00004 	mov	r0, r4
  57e314:	e1a0e00f 	mov	lr, pc
  57e318:	e593f004 	ldr	pc, [r3, #4]
  57e31c:	eafffff4 	b	57e2f4 <_ZN9Character10attachPropEPK4Prop+0x110>
  57e320:	e1a00007 	mov	r0, r7
  57e324:	e7943008 	ldr	r3, [r4, r8]
  57e328:	e1a0e00f 	mov	lr, pc
  57e32c:	e593f008 	ldr	pc, [r3, #8]
  57e330:	e7943008 	ldr	r3, [r4, r8]
  57e334:	e1a00007 	mov	r0, r7
  57e338:	e1a0e00f 	mov	lr, pc
  57e33c:	e593f004 	ldr	pc, [r3, #4]
  57e340:	e5951000 	ldr	r1, [r5]
  57e344:	e3510000 	cmp	r1, #0	; 0x0
  57e348:	1affffbe 	bne	57e248 <_ZN9Character10attachPropEPK4Prop+0x64>
  57e34c:	e59f0050 	ldr	r0, [pc, #80]	; 57e3a4 <_ZN9Character10attachPropEPK4Prop+0x1c0>
  57e350:	e3a010a6 	mov	r1, #166	; 0xa6
  57e354:	e59f204c 	ldr	r2, [pc, #76]	; 57e3a8 <_ZN9Character10attachPropEPK4Prop+0x1c4>
  57e358:	e59f304c 	ldr	r3, [pc, #76]	; 57e3ac <_ZN9Character10attachPropEPK4Prop+0x1c8>
  57e35c:	e08f0000 	add	r0, pc, r0
  57e360:	e08f2002 	add	r2, pc, r2
  57e364:	e08f3003 	add	r3, pc, r3
  57e368:	ebf7cc04 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57e36c:	e5951000 	ldr	r1, [r5]
  57e370:	eaffffb4 	b	57e248 <_ZN9Character10attachPropEPK4Prop+0x64>
  57e374:	eb000010 	bl	57e3bc <_ZN9Character10detachPropEv>
  57e378:	eaffffa0 	b	57e200 <_ZN9Character10attachPropEPK4Prop+0x1c>
  57e37c:	e59f002c 	ldr	r0, [pc, #44]	; 57e3b0 <_ZN9Character10attachPropEPK4Prop+0x1cc>
  57e380:	e3a010a6 	mov	r1, #166	; 0xa6
  57e384:	e59f2028 	ldr	r2, [pc, #40]	; 57e3b4 <_ZN9Character10attachPropEPK4Prop+0x1d0>
  57e388:	e59f3028 	ldr	r3, [pc, #40]	; 57e3b8 <_ZN9Character10attachPropEPK4Prop+0x1d4>
  57e38c:	e08f0000 	add	r0, pc, r0
  57e390:	e08f2002 	add	r2, pc, r2
  57e394:	e08f3003 	add	r3, pc, r3
  57e398:	ebf7cbf8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57e39c:	e59d0048 	ldr	r0, [sp, #72]
  57e3a0:	eaffffc0 	b	57e2a8 <_ZN9Character10attachPropEPK4Prop+0xc4>
  57e3a4:	007aba38 	.word	0x007aba38
  57e3a8:	007d1620 	.word	0x007d1620
  57e3ac:	007aba6c 	.word	0x007aba6c
  57e3b0:	007aba08 	.word	0x007aba08
  57e3b4:	007d15f0 	.word	0x007d15f0
  57e3b8:	007aba3c 	.word	0x007aba3c
