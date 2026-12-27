/* _ZN17SceneAnimationSet17setAnimDataBaseIdEi
 * SceneAnimationSet::setAnimDataBaseId(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17566
 * Address: 0x004cf2c0  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 17566
 * Status: analysis listing
 */

004cf2c0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi>:
  4cf2c0:	e92d4070 	push	{r4, r5, r6, lr}
  4cf2c4:	e1a05001 	mov	r5, r1
  4cf2c8:	e59f10f0 	ldr	r1, [pc, #240]	; 4cf3c0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x100>
  4cf2cc:	e3a02032 	mov	r2, #50	; 0x32
  4cf2d0:	e3a03001 	mov	r3, #1	; 0x1
  4cf2d4:	e1a04000 	mov	r4, r0
  4cf2d8:	e08f1001 	add	r1, pc, r1
  4cf2dc:	e3a00084 	mov	r0, #132	; 0x84
  4cf2e0:	ebfaf3f1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cf2e4:	e1a06000 	mov	r6, r0
  4cf2e8:	eb0c1b3e 	bl	7d5fe8 <_ZN6glitch7collada13CAnimationSetC1Ev>
  4cf2ec:	e3560000 	cmp	r6, #0	; 0x0
  4cf2f0:	0a000002 	beq	4cf300 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x40>
  4cf2f4:	e2860004 	add	r0, r6, #4	; 0x4
  4cf2f8:	e3a01001 	mov	r1, #1	; 0x1
  4cf2fc:	ebfade4f 	bl	386c40 <__aeabi_uwrite8+0x610>
  4cf300:	e5940004 	ldr	r0, [r4, #4]
  4cf304:	e5846004 	str	r6, [r4, #4]
  4cf308:	e3500000 	cmp	r0, #0	; 0x0
  4cf30c:	0a000001 	beq	4cf318 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x58>
  4cf310:	ebfae8b1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4cf314:	e5946004 	ldr	r6, [r4, #4]
  4cf318:	e3560000 	cmp	r6, #0	; 0x0
  4cf31c:	0a00000f 	beq	4cf360 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0xa0>
  4cf320:	e59f209c 	ldr	r2, [pc, #156]	; 4cf3c4 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x104>
  4cf324:	e0855105 	add	r5, r5, r5, lsl #2
  4cf328:	e5963000 	ldr	r3, [r6]
  4cf32c:	e1a00006 	mov	r0, r6
  4cf330:	e79f2002 	ldr	r2, [pc, r2]
  4cf334:	e0821105 	add	r1, r2, r5, lsl #2
  4cf338:	e1a0e00f 	mov	lr, pc
  4cf33c:	e593f01c 	ldr	pc, [r3, #28]
  4cf340:	e5943004 	ldr	r3, [r4, #4]
  4cf344:	e3530000 	cmp	r3, #0	; 0x0
  4cf348:	0a00000e 	beq	4cf388 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0xc8>
  4cf34c:	e1a00003 	mov	r0, r3
  4cf350:	e5933000 	ldr	r3, [r3]
  4cf354:	e1a0e00f 	mov	lr, pc
  4cf358:	e593f028 	ldr	pc, [r3, #40]
  4cf35c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf360:	e59f0060 	ldr	r0, [pc, #96]	; 4cf3c8 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x108>
  4cf364:	e3a010a6 	mov	r1, #166	; 0xa6
  4cf368:	e59f205c 	ldr	r2, [pc, #92]	; 4cf3cc <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x10c>
  4cf36c:	e59f305c 	ldr	r3, [pc, #92]	; 4cf3d0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x110>
  4cf370:	e08f0000 	add	r0, pc, r0
  4cf374:	e08f2002 	add	r2, pc, r2
  4cf378:	e08f3003 	add	r3, pc, r3
  4cf37c:	ebfa87ff 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cf380:	e5946004 	ldr	r6, [r4, #4]
  4cf384:	eaffffe5 	b	4cf320 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x60>
  4cf388:	e59f0044 	ldr	r0, [pc, #68]	; 4cf3d4 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x114>
  4cf38c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cf390:	e59f2040 	ldr	r2, [pc, #64]	; 4cf3d8 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x118>
  4cf394:	e59f3040 	ldr	r3, [pc, #64]	; 4cf3dc <_ZN17SceneAnimationSet17setAnimDataBaseIdEi+0x11c>
  4cf398:	e08f0000 	add	r0, pc, r0
  4cf39c:	e08f2002 	add	r2, pc, r2
  4cf3a0:	e08f3003 	add	r3, pc, r3
  4cf3a4:	ebfa87f5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cf3a8:	e5943004 	ldr	r3, [r4, #4]
  4cf3ac:	e1a00003 	mov	r0, r3
  4cf3b0:	e5933000 	ldr	r3, [r3]
  4cf3b4:	e1a0e00f 	mov	lr, pc
  4cf3b8:	e593f028 	ldr	pc, [r3, #40]
  4cf3bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf3c0:	008740f0 	.word	0x008740f0
  4cf3c4:	009b7334 	.word	0x009b7334
  4cf3c8:	0085aa24 	.word	0x0085aa24
  4cf3cc:	00875a18 	.word	0x00875a18
  4cf3d0:	0085aa58 	.word	0x0085aa58
  4cf3d4:	0085a9fc 	.word	0x0085a9fc
  4cf3d8:	008759f0 	.word	0x008759f0
  4cf3dc:	0085aa30 	.word	0x0085aa30
