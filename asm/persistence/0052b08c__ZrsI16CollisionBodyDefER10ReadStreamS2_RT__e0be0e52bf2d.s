/* _ZrsI16CollisionBodyDefER10ReadStreamS2_RT_
 * ReadStream& operator>><CollisionBodyDef>(ReadStream&, CollisionBodyDef&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29998
 * Address: 0x0052b08c  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29998
 * Status: analysis listing
 */

0052b08c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_>:
  52b08c:	eef77a00 	fconsts	s15, #112
  52b090:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52b094:	ed2d8b02 	vstmdb	sp!, {d8}
  52b098:	e1a05001 	mov	r5, r1
  52b09c:	ed9f8ad0 	flds	s16, [pc, #832]
  52b0a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52b0a4:	ed818a0e 	fsts	s16, [r1, #56]
  52b0a8:	ed818a0d 	fsts	s16, [r1, #52]
  52b0ac:	ed818a08 	fsts	s16, [r1, #32]
  52b0b0:	ed818a07 	fsts	s16, [r1, #28]
  52b0b4:	ed818a06 	fsts	s16, [r1, #24]
  52b0b8:	ed818a05 	fsts	s16, [r1, #20]
  52b0bc:	ed818a04 	fsts	s16, [r1, #16]
  52b0c0:	ed818a03 	fsts	s16, [r1, #12]
  52b0c4:	ed818a02 	fsts	s16, [r1, #8]
  52b0c8:	ed818a01 	fsts	s16, [r1, #4]
  52b0cc:	e3a04000 	mov	r4, #0	; 0x0
  52b0d0:	e3a06001 	mov	r6, #1	; 0x1
  52b0d4:	e5814000 	str	r4, [r1]
  52b0d8:	e5c14027 	strb	r4, [r1, #39]
  52b0dc:	edc57a0c 	fsts	s15, [r5, #48]
  52b0e0:	e281100c 	add	r1, r1, #12	; 0xc
  52b0e4:	e5c56028 	strb	r6, [r5, #40]
  52b0e8:	e5c54026 	strb	r4, [r5, #38]
  52b0ec:	e1a07000 	mov	r7, r0
  52b0f0:	e5c56025 	strb	r6, [r5, #37]
  52b0f4:	e5c56024 	strb	r6, [r5, #36]
  52b0f8:	e585402c 	str	r4, [r5, #44]
  52b0fc:	eb0074aa 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b100:	e2851004 	add	r1, r5, #4	; 0x4
  52b104:	eb0074a8 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b108:	e2851008 	add	r1, r5, #8	; 0x8
  52b10c:	eb0074a6 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b110:	e1a00007 	mov	r0, r7
  52b114:	e28d1007 	add	r1, sp, #7	; 0x7
  52b118:	ebfffdb3 	bl	52a7ec <_ZrsIbER10ReadStreamS1_RT_>
  52b11c:	e5dd3007 	ldrb	r3, [sp, #7]
  52b120:	e1530004 	cmp	r3, r4
  52b124:	1a000058 	bne	52b28c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x200>
  52b128:	e1a0100d 	mov	r1, sp
  52b12c:	e5973000 	ldr	r3, [r7]
  52b130:	e3a02004 	mov	r2, #4	; 0x4
  52b134:	e1a00007 	mov	r0, r7
  52b138:	e1a0e00f 	mov	lr, pc
  52b13c:	e593f000 	ldr	pc, [r3]
  52b140:	e59d2000 	ldr	r2, [sp]
  52b144:	e5d73008 	ldrb	r3, [r7, #8]
  52b148:	e3530000 	cmp	r3, #0	; 0x0
  52b14c:	120218ff 	andne	r1, r2, #16711680	; 0xff0000
  52b150:	11a00c22 	lsrne	r0, r2, #24
  52b154:	12023cff 	andne	r3, r2, #65280	; 0xff00
  52b158:	01a03002 	moveq	r3, r2
  52b15c:	11802c02 	orrne	r2, r0, r2, lsl #24
  52b160:	11822421 	orrne	r2, r2, r1, lsr #8
  52b164:	11823403 	orrne	r3, r2, r3, lsl #8
  52b168:	158d3000 	strne	r3, [sp]
  52b16c:	e5954040 	ldr	r4, [r5, #64]
  52b170:	11a02003 	movne	r2, r3
  52b174:	e595103c 	ldr	r1, [r5, #60]
  52b178:	e0616004 	rsb	r6, r1, r4
  52b17c:	e1a06146 	asr	r6, r6, #2
  52b180:	e1530006 	cmp	r3, r6
  52b184:	30813103 	addcc	r3, r1, r3, lsl #2
  52b188:	35853040 	strcc	r3, [r5, #64]
  52b18c:	31a03002 	movcc	r3, r2
  52b190:	3a000001 	bcc	52b19c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x110>
  52b194:	e0536006 	subs	r6, r3, r6
  52b198:	1a00002b 	bne	52b24c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x1c0>
  52b19c:	e3530000 	cmp	r3, #0	; 0x0
  52b1a0:	da000025 	ble	52b23c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x1b0>
  52b1a4:	e59f8240 	ldr	r8, [pc, #576]	; 52b3ec <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x360>
  52b1a8:	e3a04000 	mov	r4, #0	; 0x0
  52b1ac:	e59fa23c 	ldr	sl, [pc, #572]	; 52b3f0 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x364>
  52b1b0:	e1a06004 	mov	r6, r4
  52b1b4:	e1a09004 	mov	r9, r4
  52b1b8:	e08f8008 	add	r8, pc, r8
  52b1bc:	e08fa00a 	add	sl, pc, sl
  52b1c0:	eddf8a88 	flds	s17, [pc, #544]
  52b1c4:	ed9f8a86 	flds	s16, [pc, #536]
  52b1c8:	e1a0100a 	mov	r1, sl
  52b1cc:	e3a020b2 	mov	r2, #178	; 0xb2
  52b1d0:	e3a03001 	mov	r3, #1	; 0x1
  52b1d4:	e3a00020 	mov	r0, #32	; 0x20
  52b1d8:	ebf98433 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52b1dc:	e5983000 	ldr	r3, [r8]
  52b1e0:	e2833008 	add	r3, r3, #8	; 0x8
  52b1e4:	e1a0b000 	mov	fp, r0
  52b1e8:	e5803000 	str	r3, [r0]
  52b1ec:	edc08a03 	fsts	s17, [r0, #12]
  52b1f0:	e5806004 	str	r6, [r0, #4]
  52b1f4:	ed808a04 	fsts	s16, [r0, #16]
  52b1f8:	e5806008 	str	r6, [r0, #8]
  52b1fc:	ed808a05 	fsts	s16, [r0, #20]
  52b200:	e1c061be 	strh	r6, [r0, #30]
  52b204:	e3a03001 	mov	r3, #1	; 0x1
  52b208:	e1a0100b 	mov	r1, fp
  52b20c:	e1c031ba 	strh	r3, [r0, #26]
  52b210:	e3e03000 	mvn	r3, #0	; 0x0
  52b214:	e1c031bc 	strh	r3, [r0, #28]
  52b218:	e1a00007 	mov	r0, r7
  52b21c:	e5cb9018 	strb	r9, [fp, #24]
  52b220:	ebfffeb1 	bl	52acec <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_>
  52b224:	e595303c 	ldr	r3, [r5, #60]
  52b228:	e783b104 	str	fp, [r3, r4, lsl #2]
  52b22c:	e2844001 	add	r4, r4, #1	; 0x1
  52b230:	e59d3000 	ldr	r3, [sp]
  52b234:	e1530004 	cmp	r3, r4
  52b238:	caffffe2 	bgt	52b1c8 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x13c>
  52b23c:	e1a00007 	mov	r0, r7
  52b240:	e28dd00c 	add	sp, sp, #12	; 0xc
  52b244:	ecbd8b02 	vldmia	sp!, {d8}
  52b248:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52b24c:	e5953044 	ldr	r3, [r5, #68]
  52b250:	e0643003 	rsb	r3, r4, r3
  52b254:	e1560143 	cmp	r6, r3, asr #2
  52b258:	8a00001c 	bhi	52b2d0 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x244>
  52b25c:	e1a03006 	mov	r3, r6
  52b260:	e3a02000 	mov	r2, #0	; 0x0
  52b264:	e3540000 	cmp	r4, #0	; 0x0
  52b268:	15842000 	strne	r2, [r4]
  52b26c:	e2533001 	subs	r3, r3, #1	; 0x1
  52b270:	e2844004 	add	r4, r4, #4	; 0x4
  52b274:	1afffffa 	bne	52b264 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x1d8>
  52b278:	e5952040 	ldr	r2, [r5, #64]
  52b27c:	e59d3000 	ldr	r3, [sp]
  52b280:	e0826106 	add	r6, r2, r6, lsl #2
  52b284:	e5856040 	str	r6, [r5, #64]
  52b288:	eaffffc3 	b	52b19c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x110>
  52b28c:	e59f1160 	ldr	r1, [pc, #352]	; 52b3f4 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x368>
  52b290:	e1a03006 	mov	r3, r6
  52b294:	e3a020a6 	mov	r2, #166	; 0xa6
  52b298:	e3a00014 	mov	r0, #20	; 0x14
  52b29c:	e08f1001 	add	r1, pc, r1
  52b2a0:	ebf98401 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52b2a4:	e1a06000 	mov	r6, r0
  52b2a8:	ed808a02 	fsts	s16, [r0, #8]
  52b2ac:	ed808a01 	fsts	s16, [r0, #4]
  52b2b0:	e5804010 	str	r4, [r0, #16]
  52b2b4:	e1a01006 	mov	r1, r6
  52b2b8:	e1a00007 	mov	r0, r7
  52b2bc:	e5864000 	str	r4, [r6]
  52b2c0:	e586400c 	str	r4, [r6, #12]
  52b2c4:	ebfffd85 	bl	52a8e0 <_ZrsI13Box2DUserInfoER10ReadStreamS2_RT_>
  52b2c8:	e585602c 	str	r6, [r5, #44]
  52b2cc:	eaffff95 	b	52b128 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x9c>
  52b2d0:	e59f2120 	ldr	r2, [pc, #288]	; 52b3f8 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x36c>
  52b2d4:	e285003c 	add	r0, r5, #60	; 0x3c
  52b2d8:	e1a01006 	mov	r1, r6
  52b2dc:	e08f2002 	add	r2, pc, r2
  52b2e0:	eb007e54 	bl	54ac38 <_ZNKSt6vectorIP12b2FixtureDef13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  52b2e4:	e595903c 	ldr	r9, [r5, #60]
  52b2e8:	e0699004 	rsb	r9, r9, r4
  52b2ec:	e1a09149 	asr	r9, r9, #2
  52b2f0:	e250a000 	subs	sl, r0, #0	; 0x0
  52b2f4:	01a0800a 	moveq	r8, sl
  52b2f8:	1a000034 	bne	52b3d0 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x344>
  52b2fc:	e0889109 	add	r9, r8, r9, lsl #2
  52b300:	e1a03006 	mov	r3, r6
  52b304:	e3a02000 	mov	r2, #0	; 0x0
  52b308:	e3590000 	cmp	r9, #0	; 0x0
  52b30c:	15892000 	strne	r2, [r9]
  52b310:	e2533001 	subs	r3, r3, #1	; 0x1
  52b314:	e2899004 	add	r9, r9, #4	; 0x4
  52b318:	1afffffa 	bne	52b308 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x27c>
  52b31c:	e595203c 	ldr	r2, [r5, #60]
  52b320:	e1520004 	cmp	r2, r4
  52b324:	01a03008 	moveq	r3, r8
  52b328:	0a00000c 	beq	52b360 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x2d4>
  52b32c:	e2820004 	add	r0, r2, #4	; 0x4
  52b330:	e0600004 	rsb	r0, r0, r4
  52b334:	e3c00003 	bic	r0, r0, #3	; 0x3
  52b338:	e2800004 	add	r0, r0, #4	; 0x4
  52b33c:	e0881003 	add	r1, r8, r3
  52b340:	e3510000 	cmp	r1, #0	; 0x0
  52b344:	17921003 	ldrne	r1, [r2, r3]
  52b348:	17881003 	strne	r1, [r8, r3]
  52b34c:	e2833004 	add	r3, r3, #4	; 0x4
  52b350:	e1530000 	cmp	r3, r0
  52b354:	1afffff8 	bne	52b33c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x2b0>
  52b358:	e0822003 	add	r2, r2, r3
  52b35c:	e0883003 	add	r3, r8, r3
  52b360:	e5951040 	ldr	r1, [r5, #64]
  52b364:	e0836106 	add	r6, r3, r6, lsl #2
  52b368:	e1510002 	cmp	r1, r2
  52b36c:	0a00000c 	beq	52b3a4 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x318>
  52b370:	e2820004 	add	r0, r2, #4	; 0x4
  52b374:	e3a03000 	mov	r3, #0	; 0x0
  52b378:	e0601001 	rsb	r1, r0, r1
  52b37c:	e3c10003 	bic	r0, r1, #3	; 0x3
  52b380:	e2800004 	add	r0, r0, #4	; 0x4
  52b384:	e0861003 	add	r1, r6, r3
  52b388:	e3510000 	cmp	r1, #0	; 0x0
  52b38c:	17921003 	ldrne	r1, [r2, r3]
  52b390:	17861003 	strne	r1, [r6, r3]
  52b394:	e2833004 	add	r3, r3, #4	; 0x4
  52b398:	e1530000 	cmp	r3, r0
  52b39c:	1afffff8 	bne	52b384 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x2f8>
  52b3a0:	e0866003 	add	r6, r6, r3
  52b3a4:	e595003c 	ldr	r0, [r5, #60]
  52b3a8:	e3500000 	cmp	r0, #0	; 0x0
  52b3ac:	0a000001 	beq	52b3b8 <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x32c>
  52b3b0:	e3a01000 	mov	r1, #0	; 0x0
  52b3b4:	ebf983f1 	bl	38c380 <_Z10CustomFreePvi>
  52b3b8:	e088a00a 	add	sl, r8, sl
  52b3bc:	e5856040 	str	r6, [r5, #64]
  52b3c0:	e585a044 	str	sl, [r5, #68]
  52b3c4:	e585803c 	str	r8, [r5, #60]
  52b3c8:	e59d3000 	ldr	r3, [sp]
  52b3cc:	eaffff72 	b	52b19c <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x110>
  52b3d0:	e1a0a10a 	lsl	sl, sl, #2
  52b3d4:	e1a0000a 	mov	r0, sl
  52b3d8:	ebf983e2 	bl	38c368 <_Z11CustomAllocj>
  52b3dc:	e1a08000 	mov	r8, r0
  52b3e0:	eaffffc5 	b	52b2fc <_ZrsI16CollisionBodyDefER10ReadStreamS2_RT_+0x270>
  52b3e4:	00000000 	.word	0x00000000
  52b3e8:	3e4ccccd 	.word	0x3e4ccccd
  52b3ec:	0095c98c 	.word	0x0095c98c
  52b3f0:	0081ad08 	.word	0x0081ad08
  52b3f4:	0081ac28 	.word	0x0081ac28
  52b3f8:	007644cc 	.word	0x007644cc
