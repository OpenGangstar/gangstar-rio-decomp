/* _ZN19CharacterSFXManagerC2Ev
 * CharacterSFXManager::CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28527
 * Address: 0x0053b164  Size: 0x3ec
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 28527
 * Status: analysis listing
 */

0053b164 <_ZN19CharacterSFXManagerC2Ev>:
  53b164:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53b168:	ed2d8b02 	vstmdb	sp!, {d8}
  53b16c:	e59fa3bc 	ldr	sl, [pc, #956]	; 53b530 <_ZN19CharacterSFXManagerC2Ev+0x3cc>
  53b170:	e59f13bc 	ldr	r1, [pc, #956]	; 53b534 <_ZN19CharacterSFXManagerC2Ev+0x3d0>
  53b174:	e24ddd22 	sub	sp, sp, #2176	; 0x880
  53b178:	e24dd004 	sub	sp, sp, #4	; 0x4
  53b17c:	e08fa00a 	add	sl, pc, sl
  53b180:	e28d3e46 	add	r3, sp, #1120	; 0x460
  53b184:	e28d6030 	add	r6, sp, #48	; 0x30
  53b188:	e2433004 	sub	r3, r3, #4	; 0x4
  53b18c:	e58d3008 	str	r3, [sp, #8]
  53b190:	e79a3001 	ldr	r3, [sl, r1]
  53b194:	e1a05000 	mov	r5, r0
  53b198:	e58d1010 	str	r1, [sp, #16]
  53b19c:	e3a02001 	mov	r2, #1	; 0x1
  53b1a0:	e59f1390 	ldr	r1, [pc, #912]	; 53b538 <_ZN19CharacterSFXManagerC2Ev+0x3d4>
  53b1a4:	e2466004 	sub	r6, r6, #4	; 0x4
  53b1a8:	e5933000 	ldr	r3, [r3]
  53b1ac:	e08f1001 	add	r1, pc, r1
  53b1b0:	e59d0008 	ldr	r0, [sp, #8]
  53b1b4:	e59f7380 	ldr	r7, [pc, #896]	; 53b53c <_ZN19CharacterSFXManagerC2Ev+0x3d8>
  53b1b8:	e58d387c 	str	r3, [sp, #2172]
  53b1bc:	ebffec1d 	bl	536238 <_ZN9ResStreamC1EPKci>
  53b1c0:	e59d1008 	ldr	r1, [sp, #8]
  53b1c4:	e3a02000 	mov	r2, #0	; 0x0
  53b1c8:	e1a00006 	mov	r0, r6
  53b1cc:	e08f7007 	add	r7, pc, r7
  53b1d0:	ebffe825 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53b1d4:	e1a00006 	mov	r0, r6
  53b1d8:	ebffe882 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b1dc:	e3a03002 	mov	r3, #2	; 0x2
  53b1e0:	e1a01007 	mov	r1, r7
  53b1e4:	e3a02021 	mov	r2, #33	; 0x21
  53b1e8:	e5850000 	str	r0, [r5]
  53b1ec:	e1a00100 	lsl	r0, r0, #2
  53b1f0:	ebf9442d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b1f4:	e5953000 	ldr	r3, [r5]
  53b1f8:	e3530000 	cmp	r3, #0	; 0x0
  53b1fc:	e5850004 	str	r0, [r5, #4]
  53b200:	da000010 	ble	53b248 <_ZN19CharacterSFXManagerC2Ev+0xe4>
  53b204:	e3a04000 	mov	r4, #0	; 0x0
  53b208:	e3a03001 	mov	r3, #1	; 0x1
  53b20c:	e3a02029 	mov	r2, #41	; 0x29
  53b210:	e1a01007 	mov	r1, r7
  53b214:	e3a00f5e 	mov	r0, #376	; 0x178
  53b218:	ebf94423 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b21c:	e1a08000 	mov	r8, r0
  53b220:	ebffff69 	bl	53afcc <_ZN7Structs16CharacterSoundFXC1Ev>
  53b224:	e1a00008 	mov	r0, r8
  53b228:	e1a01006 	mov	r1, r6
  53b22c:	ebfffe17 	bl	53aa90 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream>
  53b230:	e5953004 	ldr	r3, [r5, #4]
  53b234:	e7838104 	str	r8, [r3, r4, lsl #2]
  53b238:	e2844001 	add	r4, r4, #1	; 0x1
  53b23c:	e5953000 	ldr	r3, [r5]
  53b240:	e1530004 	cmp	r3, r4
  53b244:	caffffef 	bgt	53b208 <_ZN19CharacterSFXManagerC2Ev+0xa4>
  53b248:	e59f82f0 	ldr	r8, [pc, #752]	; 53b540 <_ZN19CharacterSFXManagerC2Ev+0x3dc>
  53b24c:	e1a00006 	mov	r0, r6
  53b250:	ebffe864 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b254:	e3a02097 	mov	r2, #151	; 0x97
  53b258:	e08f8008 	add	r8, pc, r8
  53b25c:	e3a03001 	mov	r3, #1	; 0x1
  53b260:	e1a01008 	mov	r1, r8
  53b264:	e3a00008 	mov	r0, #8	; 0x8
  53b268:	ebf9440f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b26c:	e59f32d0 	ldr	r3, [pc, #720]	; 53b544 <_ZN19CharacterSFXManagerC2Ev+0x3e0>
  53b270:	e79a3003 	ldr	r3, [sl, r3]
  53b274:	e283300c 	add	r3, r3, #12	; 0xc
  53b278:	e1a04000 	mov	r4, r0
  53b27c:	e1a01000 	mov	r1, r0
  53b280:	e1a00006 	mov	r0, r6
  53b284:	e5843004 	str	r3, [r4, #4]
  53b288:	e5843000 	str	r3, [r4]
  53b28c:	ebffe8f0 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53b290:	e2841004 	add	r1, r4, #4	; 0x4
  53b294:	e1a00006 	mov	r0, r6
  53b298:	ebffe8ed 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53b29c:	e5854008 	str	r4, [r5, #8]
  53b2a0:	e1a00006 	mov	r0, r6
  53b2a4:	e28d4020 	add	r4, sp, #32	; 0x20
  53b2a8:	ebffec45 	bl	5363c4 <_ZN6Stream5CloseEv>
  53b2ac:	e59d0008 	ldr	r0, [sp, #8]
  53b2b0:	ebffdd21 	bl	53273c <_ZN12BufferStream5CloseEv>
  53b2b4:	e28d3040 	add	r3, sp, #64	; 0x40
  53b2b8:	e59f1288 	ldr	r1, [pc, #648]	; 53b548 <_ZN19CharacterSFXManagerC2Ev+0x3e4>
  53b2bc:	e2433004 	sub	r3, r3, #4	; 0x4
  53b2c0:	e1a00003 	mov	r0, r3
  53b2c4:	e3a02001 	mov	r2, #1	; 0x1
  53b2c8:	e08f1001 	add	r1, pc, r1
  53b2cc:	e2444004 	sub	r4, r4, #4	; 0x4
  53b2d0:	e58d300c 	str	r3, [sp, #12]
  53b2d4:	ebffebd7 	bl	536238 <_ZN9ResStreamC1EPKci>
  53b2d8:	e59d100c 	ldr	r1, [sp, #12]
  53b2dc:	e3a02000 	mov	r2, #0	; 0x0
  53b2e0:	e1a00004 	mov	r0, r4
  53b2e4:	ebffe7e0 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53b2e8:	e1a00004 	mov	r0, r4
  53b2ec:	ebffe83d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b2f0:	e3a03002 	mov	r3, #2	; 0x2
  53b2f4:	e1a01008 	mov	r1, r8
  53b2f8:	e3a020a5 	mov	r2, #165	; 0xa5
  53b2fc:	e585000c 	str	r0, [r5, #12]
  53b300:	e1a00100 	lsl	r0, r0, #2
  53b304:	ebf943e8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b308:	e595300c 	ldr	r3, [r5, #12]
  53b30c:	e3530000 	cmp	r3, #0	; 0x0
  53b310:	e5850010 	str	r0, [r5, #16]
  53b314:	da00006b 	ble	53b4c8 <_ZN19CharacterSFXManagerC2Ev+0x364>
  53b318:	e3a07000 	mov	r7, #0	; 0x0
  53b31c:	ed9f8a82 	flds	s16, [pc, #520]
  53b320:	e1a06007 	mov	r6, r7
  53b324:	e58da014 	str	sl, [sp, #20]
  53b328:	e58d8004 	str	r8, [sp, #4]
  53b32c:	e3a020a8 	mov	r2, #168	; 0xa8
  53b330:	e3a03001 	mov	r3, #1	; 0x1
  53b334:	e59d1004 	ldr	r1, [sp, #4]
  53b338:	e3a00018 	mov	r0, #24	; 0x18
  53b33c:	ebf943da 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b340:	e1a09000 	mov	r9, r0
  53b344:	e1a00004 	mov	r0, r4
  53b348:	e5896000 	str	r6, [r9]
  53b34c:	e5896004 	str	r6, [r9, #4]
  53b350:	e5896008 	str	r6, [r9, #8]
  53b354:	e589600c 	str	r6, [r9, #12]
  53b358:	e5896010 	str	r6, [r9, #16]
  53b35c:	e5896014 	str	r6, [r9, #20]
  53b360:	ebffe820 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b364:	e1a01000 	mov	r1, r0
  53b368:	e1a00009 	mov	r0, r9
  53b36c:	eb004ce3 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53b370:	e5993000 	ldr	r3, [r9]
  53b374:	e5992004 	ldr	r2, [r9, #4]
  53b378:	e0632002 	rsb	r2, r3, r2
  53b37c:	e1b02122 	lsrs	r2, r2, #2
  53b380:	0a000012 	beq	53b3d0 <_ZN19CharacterSFXManagerC2Ev+0x26c>
  53b384:	e1a08007 	mov	r8, r7
  53b388:	e1a0a005 	mov	sl, r5
  53b38c:	e1a07004 	mov	r7, r4
  53b390:	e1a0b006 	mov	fp, r6
  53b394:	e1a05006 	mov	r5, r6
  53b398:	e1a04003 	mov	r4, r3
  53b39c:	e1a00007 	mov	r0, r7
  53b3a0:	e28bb001 	add	fp, fp, #1	; 0x1
  53b3a4:	ebffe80f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b3a8:	e7840105 	str	r0, [r4, r5, lsl #2]
  53b3ac:	e1a0500b 	mov	r5, fp
  53b3b0:	e5994000 	ldr	r4, [r9]
  53b3b4:	e5993004 	ldr	r3, [r9, #4]
  53b3b8:	e0643003 	rsb	r3, r4, r3
  53b3bc:	e15b0143 	cmp	fp, r3, asr #2
  53b3c0:	3afffff5 	bcc	53b39c <_ZN19CharacterSFXManagerC2Ev+0x238>
  53b3c4:	e1a04007 	mov	r4, r7
  53b3c8:	e1a0500a 	mov	r5, sl
  53b3cc:	e1a07008 	mov	r7, r8
  53b3d0:	e1a00004 	mov	r0, r4
  53b3d4:	ebffe803 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b3d8:	e1a01000 	mov	r1, r0
  53b3dc:	e289000c 	add	r0, r9, #12	; 0xc
  53b3e0:	eb004cc6 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53b3e4:	e599300c 	ldr	r3, [r9, #12]
  53b3e8:	e5992010 	ldr	r2, [r9, #16]
  53b3ec:	e0632002 	rsb	r2, r3, r2
  53b3f0:	e1b02122 	lsrs	r2, r2, #2
  53b3f4:	0a000013 	beq	53b448 <_ZN19CharacterSFXManagerC2Ev+0x2e4>
  53b3f8:	e3a02000 	mov	r2, #0	; 0x0
  53b3fc:	e1a08007 	mov	r8, r7
  53b400:	e1a0a005 	mov	sl, r5
  53b404:	e1a07004 	mov	r7, r4
  53b408:	e1a0b002 	mov	fp, r2
  53b40c:	e1a05002 	mov	r5, r2
  53b410:	e1a04003 	mov	r4, r3
  53b414:	e1a00007 	mov	r0, r7
  53b418:	e28bb001 	add	fp, fp, #1	; 0x1
  53b41c:	ebffe7f1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b420:	e7840105 	str	r0, [r4, r5, lsl #2]
  53b424:	e1a0500b 	mov	r5, fp
  53b428:	e599400c 	ldr	r4, [r9, #12]
  53b42c:	e5993010 	ldr	r3, [r9, #16]
  53b430:	e0643003 	rsb	r3, r4, r3
  53b434:	e15b0143 	cmp	fp, r3, asr #2
  53b438:	3afffff5 	bcc	53b414 <_ZN19CharacterSFXManagerC2Ev+0x2b0>
  53b43c:	e1a04007 	mov	r4, r7
  53b440:	e1a0500a 	mov	r5, sl
  53b444:	e1a07008 	mov	r7, r8
  53b448:	e5953010 	ldr	r3, [r5, #16]
  53b44c:	e1a00107 	lsl	r0, r7, #2
  53b450:	e7839107 	str	r9, [r3, r7, lsl #2]
  53b454:	e5953010 	ldr	r3, [r5, #16]
  53b458:	e7933107 	ldr	r3, [r3, r7, lsl #2]
  53b45c:	e5932004 	ldr	r2, [r3, #4]
  53b460:	e5933000 	ldr	r3, [r3]
  53b464:	e0632002 	rsb	r2, r3, r2
  53b468:	e1b02122 	lsrs	r2, r2, #2
  53b46c:	0a000010 	beq	53b4b4 <_ZN19CharacterSFXManagerC2Ev+0x350>
  53b470:	e3a01000 	mov	r1, #0	; 0x0
  53b474:	e1a02001 	mov	r2, r1
  53b478:	e793c101 	ldr	ip, [r3, r1, lsl #2]
  53b47c:	ee07ca90 	fmsr	s15, ip
  53b480:	eef87ae7 	fsitos	s15, s15
  53b484:	e2822001 	add	r2, r2, #1	; 0x1
  53b488:	ee677a88 	fmuls	s15, s15, s16
  53b48c:	eefd7ae7 	ftosizs	s15, s15
  53b490:	ee17ca90 	fmrs	ip, s15
  53b494:	e783c101 	str	ip, [r3, r1, lsl #2]
  53b498:	e5953010 	ldr	r3, [r5, #16]
  53b49c:	e1a01002 	mov	r1, r2
  53b4a0:	e7933000 	ldr	r3, [r3, r0]
  53b4a4:	e8931008 	ldm	r3, {r3, ip}
  53b4a8:	e063c00c 	rsb	ip, r3, ip
  53b4ac:	e152014c 	cmp	r2, ip, asr #2
  53b4b0:	3afffff0 	bcc	53b478 <_ZN19CharacterSFXManagerC2Ev+0x314>
  53b4b4:	e595300c 	ldr	r3, [r5, #12]
  53b4b8:	e2877001 	add	r7, r7, #1	; 0x1
  53b4bc:	e1530007 	cmp	r3, r7
  53b4c0:	caffff99 	bgt	53b32c <_ZN19CharacterSFXManagerC2Ev+0x1c8>
  53b4c4:	e59da014 	ldr	sl, [sp, #20]
  53b4c8:	e1a00004 	mov	r0, r4
  53b4cc:	e59f4078 	ldr	r4, [pc, #120]	; 53b54c <_ZN19CharacterSFXManagerC2Ev+0x3e8>
  53b4d0:	ebffebbb 	bl	5363c4 <_ZN6Stream5CloseEv>
  53b4d4:	e59d000c 	ldr	r0, [sp, #12]
  53b4d8:	ebffdc97 	bl	53273c <_ZN12BufferStream5CloseEv>
  53b4dc:	e59d000c 	ldr	r0, [sp, #12]
  53b4e0:	e79a4004 	ldr	r4, [sl, r4]
  53b4e4:	e2844008 	add	r4, r4, #8	; 0x8
  53b4e8:	e58d401c 	str	r4, [sp, #28]
  53b4ec:	ebffeb84 	bl	536304 <_ZN9ResStreamD1Ev>
  53b4f0:	e59d0008 	ldr	r0, [sp, #8]
  53b4f4:	e58d402c 	str	r4, [sp, #44]
  53b4f8:	ebffeb81 	bl	536304 <_ZN9ResStreamD1Ev>
  53b4fc:	e59d1010 	ldr	r1, [sp, #16]
  53b500:	e1a00005 	mov	r0, r5
  53b504:	e59d287c 	ldr	r2, [sp, #2172]
  53b508:	e79a3001 	ldr	r3, [sl, r1]
  53b50c:	e5933000 	ldr	r3, [r3]
  53b510:	e1520003 	cmp	r2, r3
  53b514:	1a000003 	bne	53b528 <_ZN19CharacterSFXManagerC2Ev+0x3c4>
  53b518:	e28dd084 	add	sp, sp, #132	; 0x84
  53b51c:	e28ddb02 	add	sp, sp, #2048	; 0x800
  53b520:	ecbd8b02 	vldmia	sp!, {d8}
  53b524:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53b528:	ebf8d53f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  53b52c:	42055555 	.word	0x42055555
  53b530:	0094a328 	.word	0x0094a328
  53b534:	00004038 	.word	0x00004038
  53b538:	0080b0d0 	.word	0x0080b0d0
  53b53c:	0080b0c8 	.word	0x0080b0c8
  53b540:	0080b03c 	.word	0x0080b03c
  53b544:	000041b8 	.word	0x000041b8
  53b548:	0080b01c 	.word	0x0080b01c
  53b54c:	00003058 	.word	0x00003058
