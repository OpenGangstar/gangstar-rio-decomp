/* _ZN12StreamReader10readStringEP11IStreamBasePcy
 * StreamReader::readString(IStreamBase*, char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20685
 * Address: 0x0038f30c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20685
 * Status: analysis listing
 */

0038f30c <_ZN12StreamReader10readStringEP11IStreamBasePcy>:
  38f30c:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  38f310:	e3e04000 	mvn	r4, #0	; 0x0
  38f314:	e0944002 	adds	r4, r4, r2
  38f318:	e24dd008 	sub	sp, sp, #8	; 0x8
  38f31c:	e3e05000 	mvn	r5, #0	; 0x0
  38f320:	e1a0a002 	mov	sl, r2
  38f324:	e0a55003 	adc	r5, r5, r3
  38f328:	e1a0b003 	mov	fp, r3
  38f32c:	e1a07001 	mov	r7, r1
  38f330:	e590c000 	ldr	ip, [r0]
  38f334:	e28d1004 	add	r1, sp, #4	; 0x4
  38f338:	e3a02004 	mov	r2, #4	; 0x4
  38f33c:	e3a03000 	mov	r3, #0	; 0x0
  38f340:	e1a06000 	mov	r6, r0
  38f344:	e1a0e00f 	mov	lr, pc
  38f348:	e59cf014 	ldr	pc, [ip, #20]
  38f34c:	e3550000 	cmp	r5, #0	; 0x0
  38f350:	e59d8004 	ldr	r8, [sp, #4]
  38f354:	8a000016 	bhi	38f3b4 <_ZN12StreamReader10readStringEP11IStreamBasePcy+0xa8>
  38f358:	0a000013 	beq	38f3ac <_ZN12StreamReader10readStringEP11IStreamBasePcy+0xa0>
  38f35c:	e1a02004 	mov	r2, r4
  38f360:	e1a00006 	mov	r0, r6
  38f364:	e596c000 	ldr	ip, [r6]
  38f368:	e1a01007 	mov	r1, r7
  38f36c:	e1a03005 	mov	r3, r5
  38f370:	e0874004 	add	r4, r7, r4
  38f374:	e1a0e00f 	mov	lr, pc
  38f378:	e59cf014 	ldr	pc, [ip, #20]
  38f37c:	e35b0000 	cmp	fp, #0	; 0x0
  38f380:	e3a00000 	mov	r0, #0	; 0x0
  38f384:	e5c40000 	strb	r0, [r4]
  38f388:	8a000005 	bhi	38f3a4 <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x98>
  38f38c:	0a000002 	beq	38f39c <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x90>
  38f390:	e2000001 	and	r0, r0, #1	; 0x1
  38f394:	e28dd008 	add	sp, sp, #8	; 0x8
  38f398:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  38f39c:	e15a0008 	cmp	sl, r8
  38f3a0:	9afffffa 	bls	38f390 <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x84>
  38f3a4:	e3a00001 	mov	r0, #1	; 0x1
  38f3a8:	eafffff8 	b	38f390 <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x84>
  38f3ac:	e1540008 	cmp	r4, r8
  38f3b0:	9affffe9 	bls	38f35c <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x50>
  38f3b4:	e1a04008 	mov	r4, r8
  38f3b8:	e3a05000 	mov	r5, #0	; 0x0
  38f3bc:	eaffffe6 	b	38f35c <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x50>
