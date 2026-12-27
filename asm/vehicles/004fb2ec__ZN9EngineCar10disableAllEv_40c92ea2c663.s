/* _ZN9EngineCar10disableAllEv
 * EngineCar::disableAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17670
 * Address: 0x004fb2ec  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17670
 * Status: analysis listing
 */

004fb2ec <_ZN9EngineCar10disableAllEv>:
  4fb2ec:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4fb2f0:	e5903174 	ldr	r3, [r0, #372]
  4fb2f4:	e5902170 	ldr	r2, [r0, #368]
  4fb2f8:	e1a0a000 	mov	sl, r0
  4fb2fc:	e59f60ac 	ldr	r6, [pc, #172]	; 4fb3b0 <_ZN9EngineCar10disableAllEv+0xc4>
  4fb300:	e0625003 	rsb	r5, r2, r3
  4fb304:	e08f6006 	add	r6, pc, r6
  4fb308:	e1b05145 	asrs	r5, r5, #2
  4fb30c:	1a000021 	bne	4fb398 <_ZN9EngineCar10disableAllEv+0xac>
  4fb310:	e1530002 	cmp	r3, r2
  4fb314:	01a08005 	moveq	r8, r5
  4fb318:	0a00000c 	beq	4fb350 <_ZN9EngineCar10disableAllEv+0x64>
  4fb31c:	e2821004 	add	r1, r2, #4	; 0x4
  4fb320:	e3a08000 	mov	r8, #0	; 0x0
  4fb324:	e0611003 	rsb	r1, r1, r3
  4fb328:	e3c11003 	bic	r1, r1, #3	; 0x3
  4fb32c:	e2811004 	add	r1, r1, #4	; 0x4
  4fb330:	e0853008 	add	r3, r5, r8
  4fb334:	e3530000 	cmp	r3, #0	; 0x0
  4fb338:	17923008 	ldrne	r3, [r2, r8]
  4fb33c:	17853008 	strne	r3, [r5, r8]
  4fb340:	e2888004 	add	r8, r8, #4	; 0x4
  4fb344:	e1580001 	cmp	r8, r1
  4fb348:	1afffff8 	bne	4fb330 <_ZN9EngineCar10disableAllEv+0x44>
  4fb34c:	e0858008 	add	r8, r5, r8
  4fb350:	e1a04005 	mov	r4, r5
  4fb354:	e59f7058 	ldr	r7, [pc, #88]	; 4fb3b4 <_ZN9EngineCar10disableAllEv+0xc8>
  4fb358:	ea000002 	b	4fb368 <_ZN9EngineCar10disableAllEv+0x7c>
  4fb35c:	e7960007 	ldr	r0, [r6, r7]
  4fb360:	e4941004 	ldr	r1, [r4], #4
  4fb364:	eb038f32 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4fb368:	e1580004 	cmp	r8, r4
  4fb36c:	e3a02000 	mov	r2, #0	; 0x0
  4fb370:	1afffff9 	bne	4fb35c <_ZN9EngineCar10disableAllEv+0x70>
  4fb374:	e7960007 	ldr	r0, [r6, r7]
  4fb378:	e1a0100a 	mov	r1, sl
  4fb37c:	eb038f2c 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4fb380:	e3550000 	cmp	r5, #0	; 0x0
  4fb384:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4fb388:	e1a00005 	mov	r0, r5
  4fb38c:	e3a01000 	mov	r1, #0	; 0x0
  4fb390:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4fb394:	eafa43f9 	b	38c380 <_Z10CustomFreePvi>
  4fb398:	e1a00105 	lsl	r0, r5, #2
  4fb39c:	ebfa43f1 	bl	38c368 <_Z11CustomAllocj>
  4fb3a0:	e59a2170 	ldr	r2, [sl, #368]
  4fb3a4:	e59a3174 	ldr	r3, [sl, #372]
  4fb3a8:	e1a05000 	mov	r5, r0
  4fb3ac:	eaffffd7 	b	4fb310 <_ZN9EngineCar10disableAllEv+0x24>
  4fb3b0:	0098a1a0 	.word	0x0098a1a0
  4fb3b4:	00003600 	.word	0x00003600
