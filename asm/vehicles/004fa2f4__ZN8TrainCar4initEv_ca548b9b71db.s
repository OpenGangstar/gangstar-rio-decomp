/* _ZN8TrainCar4initEv
 * TrainCar::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35525
 * Address: 0x004fa2f4  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35525
 * Status: analysis listing
 */

004fa2f4 <_ZN8TrainCar4initEv>:
  4fa2f4:	e92d4070 	push	{r4, r5, r6, lr}
  4fa2f8:	e3a01000 	mov	r1, #0	; 0x0
  4fa2fc:	e1a04000 	mov	r4, r0
  4fa300:	e3a03001 	mov	r3, #1	; 0x1
  4fa304:	e24dd008 	sub	sp, sp, #8	; 0x8
  4fa308:	e1a02001 	mov	r2, r1
  4fa30c:	e590c000 	ldr	ip, [r0]
  4fa310:	e1a0e00f 	mov	lr, pc
  4fa314:	e59cf004 	ldr	pc, [ip, #4]
  4fa318:	e5943024 	ldr	r3, [r4, #36]
  4fa31c:	e3530000 	cmp	r3, #0	; 0x0
  4fa320:	0a000019 	beq	4fa38c <_ZN8TrainCar4initEv+0x98>
  4fa324:	e59f3098 	ldr	r3, [pc, #152]	; 4fa3c4 <_ZN8TrainCar4initEv+0xd0>
  4fa328:	e79f0003 	ldr	r0, [pc, r3]
  4fa32c:	ebfbcfb1 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4fa330:	e5943024 	ldr	r3, [r4, #36]
  4fa334:	e3530000 	cmp	r3, #0	; 0x0
  4fa338:	e5902000 	ldr	r2, [r0]
  4fa33c:	e1a05000 	mov	r5, r0
  4fa340:	e5926070 	ldr	r6, [r2, #112]
  4fa344:	e58d3004 	str	r3, [sp, #4]
  4fa348:	0a000005 	beq	4fa364 <_ZN8TrainCar4initEv+0x70>
  4fa34c:	e5932000 	ldr	r2, [r3]
  4fa350:	e3a01001 	mov	r1, #1	; 0x1
  4fa354:	e512000c 	ldr	r0, [r2, #-12]
  4fa358:	e2800004 	add	r0, r0, #4	; 0x4
  4fa35c:	e0830000 	add	r0, r3, r0
  4fa360:	ebfa3236 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fa364:	e1a00005 	mov	r0, r5
  4fa368:	e28d1004 	add	r1, sp, #4	; 0x4
  4fa36c:	e12fff36 	blx	r6
  4fa370:	e59d3004 	ldr	r3, [sp, #4]
  4fa374:	e3530000 	cmp	r3, #0	; 0x0
  4fa378:	0a000003 	beq	4fa38c <_ZN8TrainCar4initEv+0x98>
  4fa37c:	e5932000 	ldr	r2, [r3]
  4fa380:	e512000c 	ldr	r0, [r2, #-12]
  4fa384:	e0830000 	add	r0, r3, r0
  4fa388:	ebfa3c93 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa38c:	e59430b0 	ldr	r3, [r4, #176]
  4fa390:	e3530000 	cmp	r3, #0	; 0x0
  4fa394:	0a000005 	beq	4fa3b0 <_ZN8TrainCar4initEv+0xbc>
  4fa398:	e1a00004 	mov	r0, r4
  4fa39c:	e5943000 	ldr	r3, [r4]
  4fa3a0:	e1a0e00f 	mov	lr, pc
  4fa3a4:	e593f138 	ldr	pc, [r3, #312]
  4fa3a8:	e28dd008 	add	sp, sp, #8	; 0x8
  4fa3ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fa3b0:	e5943000 	ldr	r3, [r4]
  4fa3b4:	e1a00004 	mov	r0, r4
  4fa3b8:	e1a0e00f 	mov	lr, pc
  4fa3bc:	e593f150 	ldr	pc, [r3, #336]
  4fa3c0:	eafffff4 	b	4fa398 <_ZN8TrainCar4initEv+0xa4>
  4fa3c4:	0098d730 	.word	0x0098d730
