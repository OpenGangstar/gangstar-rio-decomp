/* _Z26GetRandomPosInsideTriangleRK11TriangleUID
 * GetRandomPosInsideTriangle(TriangleUID const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22040
 * Address: 0x004c32a8  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRandomPosInsideTriangle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22040
 * Status: analysis listing
 */

004c32a8 <_Z26GetRandomPosInsideTriangleRK11TriangleUID>:
  4c32a8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4c32ac:	eddf7a62 	flds	s15, [pc, #392]
  4c32b0:	e24dd030 	sub	sp, sp, #48	; 0x30
  4c32b4:	edcd7a05 	fsts	s15, [sp, #20]
  4c32b8:	e1d1c0b2 	ldrh	ip, [r1, #2]
  4c32bc:	e1a0e001 	mov	lr, r1
  4c32c0:	e59f3178 	ldr	r3, [pc, #376]	; 4c3440 <_Z26GetRandomPosInsideTriangleRK11TriangleUID+0x198>
  4c32c4:	e28d400c 	add	r4, sp, #12	; 0xc
  4c32c8:	e5d17002 	ldrb	r7, [r1, #2]
  4c32cc:	e28d6024 	add	r6, sp, #36	; 0x24
  4c32d0:	e79f3003 	ldr	r3, [pc, r3]
  4c32d4:	e1a0c1ac 	lsr	ip, ip, #3
  4c32d8:	e2077007 	and	r7, r7, #7	; 0x7
  4c32dc:	edcd7a09 	fsts	s15, [sp, #36]
  4c32e0:	e593200c 	ldr	r2, [r3, #12]
  4c32e4:	e08cc18c 	add	ip, ip, ip, lsl #3
  4c32e8:	e1a03287 	lsl	r3, r7, #5
  4c32ec:	edcd7a0a 	fsts	s15, [sp, #40]
  4c32f0:	e082c10c 	add	ip, r2, ip, lsl #2
  4c32f4:	edcd7a0b 	fsts	s15, [sp, #44]
  4c32f8:	edcd7a06 	fsts	s15, [sp, #24]
  4c32fc:	edcd7a07 	fsts	s15, [sp, #28]
  4c3300:	edcd7a08 	fsts	s15, [sp, #32]
  4c3304:	edcd7a03 	fsts	s15, [sp, #12]
  4c3308:	edcd7a04 	fsts	s15, [sp, #16]
  4c330c:	e58d6000 	str	r6, [sp]
  4c3310:	e58d4008 	str	r4, [sp, #8]
  4c3314:	e28d5018 	add	r5, sp, #24	; 0x18
  4c3318:	e0437107 	sub	r7, r3, r7, lsl #2
  4c331c:	e58d5004 	str	r5, [sp, #4]
  4c3320:	e1a03004 	mov	r3, r4
  4c3324:	e1de40b0 	ldrh	r4, [lr]
  4c3328:	e59ce008 	ldr	lr, [ip, #8]
  4c332c:	e1a01006 	mov	r1, r6
  4c3330:	e1a02005 	mov	r2, r5
  4c3334:	e59c5014 	ldr	r5, [ip, #20]
  4c3338:	e1a040a4 	lsr	r4, r4, #1
  4c333c:	e1a08000 	mov	r8, r0
  4c3340:	e79ee007 	ldr	lr, [lr, r7]
  4c3344:	e08e4284 	add	r4, lr, r4, lsl #5
  4c3348:	e284e00c 	add	lr, r4, #12	; 0xc
  4c334c:	e1d460bc 	ldrh	r6, [r4, #12]
  4c3350:	e0866086 	add	r6, r6, r6, lsl #1
  4c3354:	e1a06086 	lsl	r6, r6, #1
  4c3358:	e0854006 	add	r4, r5, r6
  4c335c:	e19560f6 	ldrsh	r6, [r5, r6]
  4c3360:	e1d450f2 	ldrsh	r5, [r4, #2]
  4c3364:	e1d440f4 	ldrsh	r4, [r4, #4]
  4c3368:	ee064a90 	fmsr	s13, r4
  4c336c:	e1a06106 	lsl	r6, r6, #2
  4c3370:	eef86ae6 	fsitos	s13, s13
  4c3374:	ee076a90 	fmsr	s15, r6
  4c3378:	e1a05105 	lsl	r5, r5, #2
  4c337c:	ee075a10 	fmsr	s14, r5
  4c3380:	eef87ae7 	fsitos	s15, s15
  4c3384:	edcd6a0b 	fsts	s13, [sp, #44]
  4c3388:	eeb87ac7 	fsitos	s14, s14
  4c338c:	edcd7a09 	fsts	s15, [sp, #36]
  4c3390:	ed8d7a0a 	fsts	s14, [sp, #40]
  4c3394:	e1de50b2 	ldrh	r5, [lr, #2]
  4c3398:	e59c6014 	ldr	r6, [ip, #20]
  4c339c:	e0855085 	add	r5, r5, r5, lsl #1
  4c33a0:	e1a05085 	lsl	r5, r5, #1
  4c33a4:	e0864005 	add	r4, r6, r5
  4c33a8:	e19660f5 	ldrsh	r6, [r6, r5]
  4c33ac:	e1d450f2 	ldrsh	r5, [r4, #2]
  4c33b0:	e1d440f4 	ldrsh	r4, [r4, #4]
  4c33b4:	ee074a90 	fmsr	s15, r4
  4c33b8:	e1a06106 	lsl	r6, r6, #2
  4c33bc:	eef87ae7 	fsitos	s15, s15
  4c33c0:	ee066a90 	fmsr	s13, r6
  4c33c4:	e1a05105 	lsl	r5, r5, #2
  4c33c8:	ee075a10 	fmsr	s14, r5
  4c33cc:	eef86ae6 	fsitos	s13, s13
  4c33d0:	eeb87ac7 	fsitos	s14, s14
  4c33d4:	edcd6a06 	fsts	s13, [sp, #24]
  4c33d8:	edcd7a08 	fsts	s15, [sp, #32]
  4c33dc:	ed8d7a07 	fsts	s14, [sp, #28]
  4c33e0:	e1dee0b4 	ldrh	lr, [lr, #4]
  4c33e4:	e59c4014 	ldr	r4, [ip, #20]
  4c33e8:	e08ee08e 	add	lr, lr, lr, lsl #1
  4c33ec:	e1a0e08e 	lsl	lr, lr, #1
  4c33f0:	e084c00e 	add	ip, r4, lr
  4c33f4:	e19440fe 	ldrsh	r4, [r4, lr]
  4c33f8:	e1dce0f2 	ldrsh	lr, [ip, #2]
  4c33fc:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  4c3400:	ee06ca90 	fmsr	s13, ip
  4c3404:	e1a04104 	lsl	r4, r4, #2
  4c3408:	eef86ae6 	fsitos	s13, s13
  4c340c:	e1a0e10e 	lsl	lr, lr, #2
  4c3410:	ee074a90 	fmsr	s15, r4
  4c3414:	ee07ea10 	fmsr	s14, lr
  4c3418:	eef87ae7 	fsitos	s15, s15
  4c341c:	edcd6a05 	fsts	s13, [sp, #20]
  4c3420:	eeb87ac7 	fsitos	s14, s14
  4c3424:	edcd7a03 	fsts	s15, [sp, #12]
  4c3428:	ed8d7a04 	fsts	s14, [sp, #16]
  4c342c:	ebffff71 	bl	4c31f8 <_Z26GetRandomPosInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_>
  4c3430:	e1a00008 	mov	r0, r8
  4c3434:	e28dd030 	add	sp, sp, #48	; 0x30
  4c3438:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4c343c:	00000000 	.word	0x00000000
  4c3440:	009c6854 	.word	0x009c6854
