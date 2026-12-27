/* _ZN4Data4Prop4readEP11IStreamBase
 * Data::Prop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 837
 * Address: 0x0054f160  Size: 0x2d4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::Prop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 837
 * Status: analysis listing
 */

0054f160 <_ZN4Data4Prop4readEP11IStreamBase>:
  54f160:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  54f164:	e1a05001 	mov	r5, r1
  54f168:	e24dd014 	sub	sp, sp, #20	; 0x14
  54f16c:	e3a03000 	mov	r3, #0	; 0x0
  54f170:	e28d700c 	add	r7, sp, #12	; 0xc
  54f174:	e1a04000 	mov	r4, r0
  54f178:	e1a01007 	mov	r1, r7
  54f17c:	e595c000 	ldr	ip, [r5]
  54f180:	e1a00005 	mov	r0, r5
  54f184:	e3a02004 	mov	r2, #4	; 0x4
  54f188:	e1a0e00f 	mov	lr, pc
  54f18c:	e59cf014 	ldr	pc, [ip, #20]
  54f190:	e3a03001 	mov	r3, #1	; 0x1
  54f194:	e59f6290 	ldr	r6, [pc, #656]	; 54f42c <_ZN4Data4Prop4readEP11IStreamBase+0x2cc>
  54f198:	e3530000 	cmp	r3, #0	; 0x0
  54f19c:	e58d3000 	str	r3, [sp]
  54f1a0:	e08f6006 	add	r6, pc, r6
  54f1a4:	1a00000f 	bne	54f1e8 <_ZN4Data4Prop4readEP11IStreamBase+0x88>
  54f1a8:	e2873002 	add	r3, r7, #2	; 0x2
  54f1ac:	e2877001 	add	r7, r7, #1	; 0x1
  54f1b0:	e5d31001 	ldrb	r1, [r3, #1]
  54f1b4:	e1570003 	cmp	r7, r3
  54f1b8:	e5572001 	ldrb	r2, [r7, #-1]
  54f1bc:	e0212002 	eor	r2, r1, r2
  54f1c0:	e5472001 	strb	r2, [r7, #-1]
  54f1c4:	e5d31001 	ldrb	r1, [r3, #1]
  54f1c8:	e0222001 	eor	r2, r2, r1
  54f1cc:	e5c32001 	strb	r2, [r3, #1]
  54f1d0:	e5571001 	ldrb	r1, [r7, #-1]
  54f1d4:	e2433001 	sub	r3, r3, #1	; 0x1
  54f1d8:	e0222001 	eor	r2, r2, r1
  54f1dc:	e5472001 	strb	r2, [r7, #-1]
  54f1e0:	e2877001 	add	r7, r7, #1	; 0x1
  54f1e4:	3afffff1 	bcc	54f1b0 <_ZN4Data4Prop4readEP11IStreamBase+0x50>
  54f1e8:	e2847004 	add	r7, r4, #4	; 0x4
  54f1ec:	e59d100c 	ldr	r1, [sp, #12]
  54f1f0:	e1a00007 	mov	r0, r7
  54f1f4:	ebffe5cb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  54f1f8:	e5941004 	ldr	r1, [r4, #4]
  54f1fc:	e241300c 	sub	r3, r1, #12	; 0xc
  54f200:	e5932008 	ldr	r2, [r3, #8]
  54f204:	e3520000 	cmp	r2, #0	; 0x0
  54f208:	ba00000f 	blt	54f24c <_ZN4Data4Prop4readEP11IStreamBase+0xec>
  54f20c:	e59f021c 	ldr	r0, [pc, #540]	; 54f430 <_ZN4Data4Prop4readEP11IStreamBase+0x2d0>
  54f210:	e7960000 	ldr	r0, [r6, r0]
  54f214:	e1530000 	cmp	r3, r0
  54f218:	0a00000b 	beq	54f24c <_ZN4Data4Prop4readEP11IStreamBase+0xec>
  54f21c:	e3520000 	cmp	r2, #0	; 0x0
  54f220:	0a000006 	beq	54f240 <_ZN4Data4Prop4readEP11IStreamBase+0xe0>
  54f224:	e3a01000 	mov	r1, #0	; 0x0
  54f228:	e1a00007 	mov	r0, r7
  54f22c:	e1a03001 	mov	r3, r1
  54f230:	e1a02001 	mov	r2, r1
  54f234:	ebfc1351 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  54f238:	e5943004 	ldr	r3, [r4, #4]
  54f23c:	e243300c 	sub	r3, r3, #12	; 0xc
  54f240:	e3e02000 	mvn	r2, #0	; 0x0
  54f244:	e5832008 	str	r2, [r3, #8]
  54f248:	e5941004 	ldr	r1, [r4, #4]
  54f24c:	e59d200c 	ldr	r2, [sp, #12]
  54f250:	e3a03000 	mov	r3, #0	; 0x0
  54f254:	e1a00005 	mov	r0, r5
  54f258:	e28d7008 	add	r7, sp, #8	; 0x8
  54f25c:	ebf9006f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  54f260:	e3a03000 	mov	r3, #0	; 0x0
  54f264:	e595c000 	ldr	ip, [r5]
  54f268:	e1a00005 	mov	r0, r5
  54f26c:	e1a01007 	mov	r1, r7
  54f270:	e3a02004 	mov	r2, #4	; 0x4
  54f274:	e1a0e00f 	mov	lr, pc
  54f278:	e59cf014 	ldr	pc, [ip, #20]
  54f27c:	e3a03001 	mov	r3, #1	; 0x1
  54f280:	e3530000 	cmp	r3, #0	; 0x0
  54f284:	e58d3000 	str	r3, [sp]
  54f288:	1a00000f 	bne	54f2cc <_ZN4Data4Prop4readEP11IStreamBase+0x16c>
  54f28c:	e2873002 	add	r3, r7, #2	; 0x2
  54f290:	e2877001 	add	r7, r7, #1	; 0x1
  54f294:	e5d31001 	ldrb	r1, [r3, #1]
  54f298:	e1570003 	cmp	r7, r3
  54f29c:	e5572001 	ldrb	r2, [r7, #-1]
  54f2a0:	e0212002 	eor	r2, r1, r2
  54f2a4:	e5472001 	strb	r2, [r7, #-1]
  54f2a8:	e5d31001 	ldrb	r1, [r3, #1]
  54f2ac:	e0222001 	eor	r2, r2, r1
  54f2b0:	e5c32001 	strb	r2, [r3, #1]
  54f2b4:	e5571001 	ldrb	r1, [r7, #-1]
  54f2b8:	e2433001 	sub	r3, r3, #1	; 0x1
  54f2bc:	e0222001 	eor	r2, r2, r1
  54f2c0:	e5472001 	strb	r2, [r7, #-1]
  54f2c4:	e2877001 	add	r7, r7, #1	; 0x1
  54f2c8:	3afffff1 	bcc	54f294 <_ZN4Data4Prop4readEP11IStreamBase+0x134>
  54f2cc:	e2847008 	add	r7, r4, #8	; 0x8
  54f2d0:	e59d1008 	ldr	r1, [sp, #8]
  54f2d4:	e1a00007 	mov	r0, r7
  54f2d8:	ebffe592 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  54f2dc:	e5941008 	ldr	r1, [r4, #8]
  54f2e0:	e241300c 	sub	r3, r1, #12	; 0xc
  54f2e4:	e5932008 	ldr	r2, [r3, #8]
  54f2e8:	e3520000 	cmp	r2, #0	; 0x0
  54f2ec:	ba00000f 	blt	54f330 <_ZN4Data4Prop4readEP11IStreamBase+0x1d0>
  54f2f0:	e59f0138 	ldr	r0, [pc, #312]	; 54f430 <_ZN4Data4Prop4readEP11IStreamBase+0x2d0>
  54f2f4:	e7960000 	ldr	r0, [r6, r0]
  54f2f8:	e1530000 	cmp	r3, r0
  54f2fc:	0a00000b 	beq	54f330 <_ZN4Data4Prop4readEP11IStreamBase+0x1d0>
  54f300:	e3520000 	cmp	r2, #0	; 0x0
  54f304:	0a000006 	beq	54f324 <_ZN4Data4Prop4readEP11IStreamBase+0x1c4>
  54f308:	e3a01000 	mov	r1, #0	; 0x0
  54f30c:	e1a00007 	mov	r0, r7
  54f310:	e1a03001 	mov	r3, r1
  54f314:	e1a02001 	mov	r2, r1
  54f318:	ebfc1318 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  54f31c:	e5943008 	ldr	r3, [r4, #8]
  54f320:	e243300c 	sub	r3, r3, #12	; 0xc
  54f324:	e3e02000 	mvn	r2, #0	; 0x0
  54f328:	e5832008 	str	r2, [r3, #8]
  54f32c:	e5941008 	ldr	r1, [r4, #8]
  54f330:	e59d2008 	ldr	r2, [sp, #8]
  54f334:	e3a03000 	mov	r3, #0	; 0x0
  54f338:	e1a00005 	mov	r0, r5
  54f33c:	e28d7004 	add	r7, sp, #4	; 0x4
  54f340:	ebf90036 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  54f344:	e3a03000 	mov	r3, #0	; 0x0
  54f348:	e595c000 	ldr	ip, [r5]
  54f34c:	e1a00005 	mov	r0, r5
  54f350:	e1a01007 	mov	r1, r7
  54f354:	e3a02004 	mov	r2, #4	; 0x4
  54f358:	e1a0e00f 	mov	lr, pc
  54f35c:	e59cf014 	ldr	pc, [ip, #20]
  54f360:	e3a03001 	mov	r3, #1	; 0x1
  54f364:	e3530000 	cmp	r3, #0	; 0x0
  54f368:	e58d3000 	str	r3, [sp]
  54f36c:	1a00000f 	bne	54f3b0 <_ZN4Data4Prop4readEP11IStreamBase+0x250>
  54f370:	e2873002 	add	r3, r7, #2	; 0x2
  54f374:	e2877001 	add	r7, r7, #1	; 0x1
  54f378:	e5d31001 	ldrb	r1, [r3, #1]
  54f37c:	e1570003 	cmp	r7, r3
  54f380:	e5572001 	ldrb	r2, [r7, #-1]
  54f384:	e0212002 	eor	r2, r1, r2
  54f388:	e5472001 	strb	r2, [r7, #-1]
  54f38c:	e5d31001 	ldrb	r1, [r3, #1]
  54f390:	e0222001 	eor	r2, r2, r1
  54f394:	e5c32001 	strb	r2, [r3, #1]
  54f398:	e5571001 	ldrb	r1, [r7, #-1]
  54f39c:	e2433001 	sub	r3, r3, #1	; 0x1
  54f3a0:	e0222001 	eor	r2, r2, r1
  54f3a4:	e5472001 	strb	r2, [r7, #-1]
  54f3a8:	e2877001 	add	r7, r7, #1	; 0x1
  54f3ac:	3afffff1 	bcc	54f378 <_ZN4Data4Prop4readEP11IStreamBase+0x218>
  54f3b0:	e284700c 	add	r7, r4, #12	; 0xc
  54f3b4:	e59d1004 	ldr	r1, [sp, #4]
  54f3b8:	e1a00007 	mov	r0, r7
  54f3bc:	ebffe559 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  54f3c0:	e594100c 	ldr	r1, [r4, #12]
  54f3c4:	e241300c 	sub	r3, r1, #12	; 0xc
  54f3c8:	e5932008 	ldr	r2, [r3, #8]
  54f3cc:	e3520000 	cmp	r2, #0	; 0x0
  54f3d0:	ba00000f 	blt	54f414 <_ZN4Data4Prop4readEP11IStreamBase+0x2b4>
  54f3d4:	e59f0054 	ldr	r0, [pc, #84]	; 54f430 <_ZN4Data4Prop4readEP11IStreamBase+0x2d0>
  54f3d8:	e7960000 	ldr	r0, [r6, r0]
  54f3dc:	e1530000 	cmp	r3, r0
  54f3e0:	0a00000b 	beq	54f414 <_ZN4Data4Prop4readEP11IStreamBase+0x2b4>
  54f3e4:	e3520000 	cmp	r2, #0	; 0x0
  54f3e8:	0a000006 	beq	54f408 <_ZN4Data4Prop4readEP11IStreamBase+0x2a8>
  54f3ec:	e3a01000 	mov	r1, #0	; 0x0
  54f3f0:	e1a00007 	mov	r0, r7
  54f3f4:	e1a03001 	mov	r3, r1
  54f3f8:	e1a02001 	mov	r2, r1
  54f3fc:	ebfc12df 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  54f400:	e594300c 	ldr	r3, [r4, #12]
  54f404:	e243300c 	sub	r3, r3, #12	; 0xc
  54f408:	e3e02000 	mvn	r2, #0	; 0x0
  54f40c:	e5832008 	str	r2, [r3, #8]
  54f410:	e594100c 	ldr	r1, [r4, #12]
  54f414:	e1a00005 	mov	r0, r5
  54f418:	e59d2004 	ldr	r2, [sp, #4]
  54f41c:	e3a03000 	mov	r3, #0	; 0x0
  54f420:	ebf8fffe 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  54f424:	e28dd014 	add	sp, sp, #20	; 0x14
  54f428:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  54f42c:	00936304 	.word	0x00936304
  54f430:	000041b8 	.word	0x000041b8
