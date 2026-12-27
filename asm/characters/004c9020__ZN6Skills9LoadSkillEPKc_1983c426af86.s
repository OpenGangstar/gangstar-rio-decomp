/* _ZN6Skills9LoadSkillEPKc
 * Skills::LoadSkill(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23146
 * Address: 0x004c9020  Size: 0x57c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23146
 * Status: analysis listing
 */

004c9020 <_ZN6Skills9LoadSkillEPKc>:
  4c9020:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c9024:	e59f252c 	ldr	r2, [pc, #1324]	; 4c9558 <_ZN6Skills9LoadSkillEPKc+0x538>
  4c9028:	e24dde46 	sub	sp, sp, #1120	; 0x460
  4c902c:	e59fa528 	ldr	sl, [pc, #1320]	; 4c955c <_ZN6Skills9LoadSkillEPKc+0x53c>
  4c9030:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4c9034:	e1a07000 	mov	r7, r0
  4c9038:	e08fa00a 	add	sl, pc, sl
  4c903c:	e28d4048 	add	r4, sp, #72	; 0x48
  4c9040:	e58d2010 	str	r2, [sp, #16]
  4c9044:	e2443004 	sub	r3, r4, #4	; 0x4
  4c9048:	e59dc010 	ldr	ip, [sp, #16]
  4c904c:	e1a00003 	mov	r0, r3
  4c9050:	e58d300c 	str	r3, [sp, #12]
  4c9054:	e28d6038 	add	r6, sp, #56	; 0x38
  4c9058:	e3a02001 	mov	r2, #1	; 0x1
  4c905c:	e2466008 	sub	r6, r6, #8	; 0x8
  4c9060:	e79a300c 	ldr	r3, [sl, ip]
  4c9064:	e5933000 	ldr	r3, [r3]
  4c9068:	e58d3464 	str	r3, [sp, #1124]
  4c906c:	eb01b471 	bl	536238 <_ZN9ResStreamC1EPKci>
  4c9070:	e59d100c 	ldr	r1, [sp, #12]
  4c9074:	e3a02000 	mov	r2, #0	; 0x0
  4c9078:	e1a00006 	mov	r0, r6
  4c907c:	eb01b07a 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4c9080:	e1a00006 	mov	r0, r6
  4c9084:	eb01b0d7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c9088:	e2508000 	subs	r8, r0, #0	; 0x0
  4c908c:	da000026 	ble	4c912c <_ZN6Skills9LoadSkillEPKc+0x10c>
  4c9090:	e5971004 	ldr	r1, [r7, #4]
  4c9094:	e3a02000 	mov	r2, #0	; 0x0
  4c9098:	e5973000 	ldr	r3, [r7]
  4c909c:	e58d2040 	str	r2, [sp, #64]
  4c90a0:	e0632001 	rsb	r2, r3, r1
  4c90a4:	e1a02142 	asr	r2, r2, #2
  4c90a8:	e1580002 	cmp	r8, r2
  4c90ac:	3a000042 	bcc	4c91bc <_ZN6Skills9LoadSkillEPKc+0x19c>
  4c90b0:	e2443008 	sub	r3, r4, #8	; 0x8
  4c90b4:	e0622008 	rsb	r2, r2, r8
  4c90b8:	e1a00007 	mov	r0, r7
  4c90bc:	eb013fae 	bl	518f7c <_ZNSt6vectorIP5Skill13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  4c90c0:	e5973000 	ldr	r3, [r7]
  4c90c4:	e59f2494 	ldr	r2, [pc, #1172]	; 4c9560 <_ZN6Skills9LoadSkillEPKc+0x540>
  4c90c8:	e3a04000 	mov	r4, #0	; 0x0
  4c90cc:	e59fe490 	ldr	lr, [pc, #1168]	; 4c9564 <_ZN6Skills9LoadSkillEPKc+0x544>
  4c90d0:	e1a0900a 	mov	r9, sl
  4c90d4:	e08f2002 	add	r2, pc, r2
  4c90d8:	e58d201c 	str	r2, [sp, #28]
  4c90dc:	e59f2484 	ldr	r2, [pc, #1156]	; 4c9568 <_ZN6Skills9LoadSkillEPKc+0x548>
  4c90e0:	e58de02c 	str	lr, [sp, #44]
  4c90e4:	e08f2002 	add	r2, pc, r2
  4c90e8:	e58d2020 	str	r2, [sp, #32]
  4c90ec:	e59f2478 	ldr	r2, [pc, #1144]	; 4c956c <_ZN6Skills9LoadSkillEPKc+0x54c>
  4c90f0:	e08f2002 	add	r2, pc, r2
  4c90f4:	e58d2024 	str	r2, [sp, #36]
  4c90f8:	e59f2470 	ldr	r2, [pc, #1136]	; 4c9570 <_ZN6Skills9LoadSkillEPKc+0x550>
  4c90fc:	e08f2002 	add	r2, pc, r2
  4c9100:	e58d2028 	str	r2, [sp, #40]
  4c9104:	ea000000 	b	4c910c <_ZN6Skills9LoadSkillEPKc+0xec>
  4c9108:	e5973000 	ldr	r3, [r7]
  4c910c:	e793b104 	ldr	fp, [r3, r4, lsl #2]
  4c9110:	e1a0a104 	lsl	sl, r4, #2
  4c9114:	e35b0000 	cmp	fp, #0	; 0x0
  4c9118:	0a00002a 	beq	4c91c8 <_ZN6Skills9LoadSkillEPKc+0x1a8>
  4c911c:	e2844001 	add	r4, r4, #1	; 0x1
  4c9120:	e1540008 	cmp	r4, r8
  4c9124:	1afffff7 	bne	4c9108 <_ZN6Skills9LoadSkillEPKc+0xe8>
  4c9128:	e1a0a009 	mov	sl, r9
  4c912c:	e3a01004 	mov	r1, #4	; 0x4
  4c9130:	e1a00006 	mov	r0, r6
  4c9134:	eb01b080 	bl	53533c <_ZN10DataStream4SkipEi>
  4c9138:	e1a00006 	mov	r0, r6
  4c913c:	eb01b0a9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c9140:	e3a01004 	mov	r1, #4	; 0x4
  4c9144:	e587001c 	str	r0, [r7, #28]
  4c9148:	e1a00006 	mov	r0, r6
  4c914c:	eb01b07a 	bl	53533c <_ZN10DataStream4SkipEi>
  4c9150:	e1a00006 	mov	r0, r6
  4c9154:	e287100c 	add	r1, r7, #12	; 0xc
  4c9158:	eb01b13d 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c915c:	e1a00006 	mov	r0, r6
  4c9160:	e2871010 	add	r1, r7, #16	; 0x10
  4c9164:	eb01b13a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9168:	e1a00006 	mov	r0, r6
  4c916c:	e2871014 	add	r1, r7, #20	; 0x14
  4c9170:	eb01b137 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9174:	e1a00006 	mov	r0, r6
  4c9178:	e2871018 	add	r1, r7, #24	; 0x18
  4c917c:	eb01b134 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9180:	e59f33ec 	ldr	r3, [pc, #1004]	; 4c9574 <_ZN6Skills9LoadSkillEPKc+0x554>
  4c9184:	e59d000c 	ldr	r0, [sp, #12]
  4c9188:	e79a3003 	ldr	r3, [sl, r3]
  4c918c:	e2833008 	add	r3, r3, #8	; 0x8
  4c9190:	e58d3030 	str	r3, [sp, #48]
  4c9194:	eb01b45a 	bl	536304 <_ZN9ResStreamD1Ev>
  4c9198:	e59d2010 	ldr	r2, [sp, #16]
  4c919c:	e79a3002 	ldr	r3, [sl, r2]
  4c91a0:	e59d2464 	ldr	r2, [sp, #1124]
  4c91a4:	e5933000 	ldr	r3, [r3]
  4c91a8:	e1520003 	cmp	r2, r3
  4c91ac:	1a0000df 	bne	4c9530 <_ZN6Skills9LoadSkillEPKc+0x510>
  4c91b0:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4c91b4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  4c91b8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c91bc:	e0832108 	add	r2, r3, r8, lsl #2
  4c91c0:	e5872004 	str	r2, [r7, #4]
  4c91c4:	eaffffbe 	b	4c90c4 <_ZN6Skills9LoadSkillEPKc+0xa4>
  4c91c8:	e3a01004 	mov	r1, #4	; 0x4
  4c91cc:	e1a00006 	mov	r0, r6
  4c91d0:	eb01b059 	bl	53533c <_ZN10DataStream4SkipEi>
  4c91d4:	e3a00024 	mov	r0, #36	; 0x24
  4c91d8:	ebfb0d1f 	bl	38c65c <_Znwj>
  4c91dc:	e1a05000 	mov	r5, r0
  4c91e0:	ebfffe27 	bl	4c8a84 <_ZN5SkillC1Ev>
  4c91e4:	e1a00006 	mov	r0, r6
  4c91e8:	eb01b07e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c91ec:	e5850004 	str	r0, [r5, #4]
  4c91f0:	e1a00006 	mov	r0, r6
  4c91f4:	eb01b07b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c91f8:	e1a01000 	mov	r1, r0
  4c91fc:	e2850008 	add	r0, r5, #8	; 0x8
  4c9200:	eb015053 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4c9204:	e5953008 	ldr	r3, [r5, #8]
  4c9208:	e595200c 	ldr	r2, [r5, #12]
  4c920c:	e0632002 	rsb	r2, r3, r2
  4c9210:	e1b02122 	lsrs	r2, r2, #2
  4c9214:	0a000017 	beq	4c9278 <_ZN6Skills9LoadSkillEPKc+0x258>
  4c9218:	e58d7014 	str	r7, [sp, #20]
  4c921c:	e1a07006 	mov	r7, r6
  4c9220:	e58d9018 	str	r9, [sp, #24]
  4c9224:	e1a06005 	mov	r6, r5
  4c9228:	e1a09008 	mov	r9, r8
  4c922c:	e1a0500b 	mov	r5, fp
  4c9230:	e1a08004 	mov	r8, r4
  4c9234:	e1a04003 	mov	r4, r3
  4c9238:	e1a00007 	mov	r0, r7
  4c923c:	e28bb001 	add	fp, fp, #1	; 0x1
  4c9240:	eb01b068 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c9244:	e7840105 	str	r0, [r4, r5, lsl #2]
  4c9248:	e1a0500b 	mov	r5, fp
  4c924c:	e5964008 	ldr	r4, [r6, #8]
  4c9250:	e596300c 	ldr	r3, [r6, #12]
  4c9254:	e0643003 	rsb	r3, r4, r3
  4c9258:	e15b0143 	cmp	fp, r3, asr #2
  4c925c:	3afffff5 	bcc	4c9238 <_ZN6Skills9LoadSkillEPKc+0x218>
  4c9260:	e1a04008 	mov	r4, r8
  4c9264:	e1a05006 	mov	r5, r6
  4c9268:	e1a08009 	mov	r8, r9
  4c926c:	e1a06007 	mov	r6, r7
  4c9270:	e59d9018 	ldr	r9, [sp, #24]
  4c9274:	e59d7014 	ldr	r7, [sp, #20]
  4c9278:	e1a00006 	mov	r0, r6
  4c927c:	eb01b059 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c9280:	e1a01000 	mov	r1, r0
  4c9284:	e2850014 	add	r0, r5, #20	; 0x14
  4c9288:	eb015031 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4c928c:	e5953014 	ldr	r3, [r5, #20]
  4c9290:	e5952018 	ldr	r2, [r5, #24]
  4c9294:	e0632002 	rsb	r2, r3, r2
  4c9298:	e1b02122 	lsrs	r2, r2, #2
  4c929c:	0a000019 	beq	4c9308 <_ZN6Skills9LoadSkillEPKc+0x2e8>
  4c92a0:	e3a02000 	mov	r2, #0	; 0x0
  4c92a4:	e58d7014 	str	r7, [sp, #20]
  4c92a8:	e58d9018 	str	r9, [sp, #24]
  4c92ac:	e1a07006 	mov	r7, r6
  4c92b0:	e1a09008 	mov	r9, r8
  4c92b4:	e1a06005 	mov	r6, r5
  4c92b8:	e1a08004 	mov	r8, r4
  4c92bc:	e1a0b002 	mov	fp, r2
  4c92c0:	e1a04003 	mov	r4, r3
  4c92c4:	e1a05002 	mov	r5, r2
  4c92c8:	e1a00007 	mov	r0, r7
  4c92cc:	e28bb001 	add	fp, fp, #1	; 0x1
  4c92d0:	eb01b044 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c92d4:	e7840105 	str	r0, [r4, r5, lsl #2]
  4c92d8:	e1a0500b 	mov	r5, fp
  4c92dc:	e5964014 	ldr	r4, [r6, #20]
  4c92e0:	e5963018 	ldr	r3, [r6, #24]
  4c92e4:	e0643003 	rsb	r3, r4, r3
  4c92e8:	e15b0143 	cmp	fp, r3, asr #2
  4c92ec:	3afffff5 	bcc	4c92c8 <_ZN6Skills9LoadSkillEPKc+0x2a8>
  4c92f0:	e1a04008 	mov	r4, r8
  4c92f4:	e1a05006 	mov	r5, r6
  4c92f8:	e1a08009 	mov	r8, r9
  4c92fc:	e1a06007 	mov	r6, r7
  4c9300:	e59d9018 	ldr	r9, [sp, #24]
  4c9304:	e59d7014 	ldr	r7, [sp, #20]
  4c9308:	e285b020 	add	fp, r5, #32	; 0x20
  4c930c:	e1a00006 	mov	r0, r6
  4c9310:	e1a0100b 	mov	r1, fp
  4c9314:	eb01b0ce 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4c9318:	e1a0000b 	mov	r0, fp
  4c931c:	e59d101c 	ldr	r1, [sp, #28]
  4c9320:	ebfcbb5f 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c9324:	e250c000 	subs	ip, r0, #0	; 0x0
  4c9328:	0a000026 	beq	4c93c8 <_ZN6Skills9LoadSkillEPKc+0x3a8>
  4c932c:	e1a0000b 	mov	r0, fp
  4c9330:	e59d1020 	ldr	r1, [sp, #32]
  4c9334:	ebfcbb5a 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c9338:	e3500000 	cmp	r0, #0	; 0x0
  4c933c:	0a00003b 	beq	4c9430 <_ZN6Skills9LoadSkillEPKc+0x410>
  4c9340:	e1a0000b 	mov	r0, fp
  4c9344:	e59d1024 	ldr	r1, [sp, #36]
  4c9348:	ebfcbb55 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c934c:	e3500000 	cmp	r0, #0	; 0x0
  4c9350:	0a00004d 	beq	4c948c <_ZN6Skills9LoadSkillEPKc+0x46c>
  4c9354:	e1a0000b 	mov	r0, fp
  4c9358:	e59d1028 	ldr	r1, [sp, #40]
  4c935c:	ebfcbb50 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c9360:	e3500000 	cmp	r0, #0	; 0x0
  4c9364:	0a00005f 	beq	4c94e8 <_ZN6Skills9LoadSkillEPKc+0x4c8>
  4c9368:	e59dc02c 	ldr	ip, [sp, #44]
  4c936c:	e1a0a005 	mov	sl, r5
  4c9370:	e799300c 	ldr	r3, [r9, ip]
  4c9374:	e2833008 	add	r3, r3, #8	; 0x8
  4c9378:	e48a3004 	str	r3, [sl], #4
  4c937c:	e59f31f4 	ldr	r3, [pc, #500]	; 4c9578 <_ZN6Skills9LoadSkillEPKc+0x558>
  4c9380:	e59ab01c 	ldr	fp, [sl, #28]
  4c9384:	e7993003 	ldr	r3, [r9, r3]
  4c9388:	e24bb00c 	sub	fp, fp, #12	; 0xc
  4c938c:	e15b0003 	cmp	fp, r3
  4c9390:	1a000067 	bne	4c9534 <_ZN6Skills9LoadSkillEPKc+0x514>
  4c9394:	e59a0010 	ldr	r0, [sl, #16]
  4c9398:	e3500000 	cmp	r0, #0	; 0x0
  4c939c:	0a000001 	beq	4c93a8 <_ZN6Skills9LoadSkillEPKc+0x388>
  4c93a0:	e3a01000 	mov	r1, #0	; 0x0
  4c93a4:	ebfb0bf5 	bl	38c380 <_Z10CustomFreePvi>
  4c93a8:	e59a0004 	ldr	r0, [sl, #4]
  4c93ac:	e3500000 	cmp	r0, #0	; 0x0
  4c93b0:	0a000001 	beq	4c93bc <_ZN6Skills9LoadSkillEPKc+0x39c>
  4c93b4:	e3a01000 	mov	r1, #0	; 0x0
  4c93b8:	ebfb0bf0 	bl	38c380 <_Z10CustomFreePvi>
  4c93bc:	e1a00005 	mov	r0, r5
  4c93c0:	ebfb0ca7 	bl	38c664 <_ZdlPv>
  4c93c4:	eaffff54 	b	4c911c <_ZN6Skills9LoadSkillEPKc+0xfc>
  4c93c8:	e597e000 	ldr	lr, [r7]
  4c93cc:	e3a02060 	mov	r2, #96	; 0x60
  4c93d0:	e59f11a4 	ldr	r1, [pc, #420]	; 4c957c <_ZN6Skills9LoadSkillEPKc+0x55c>
  4c93d4:	e3a03001 	mov	r3, #1	; 0x1
  4c93d8:	e3a00028 	mov	r0, #40	; 0x28
  4c93dc:	e58dc004 	str	ip, [sp, #4]
  4c93e0:	e08f1001 	add	r1, pc, r1
  4c93e4:	e58de014 	str	lr, [sp, #20]
  4c93e8:	ebfb0baf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c93ec:	e1a01005 	mov	r1, r5
  4c93f0:	e58d0008 	str	r0, [sp, #8]
  4c93f4:	ebff6a38 	bl	4a3cdc <_ZN5SkillC2ERKS_>
  4c93f8:	e59f2180 	ldr	r2, [pc, #384]	; 4c9580 <_ZN6Skills9LoadSkillEPKc+0x560>
  4c93fc:	e1a0000b 	mov	r0, fp
  4c9400:	e59d3008 	ldr	r3, [sp, #8]
  4c9404:	e59dc004 	ldr	ip, [sp, #4]
  4c9408:	e7992002 	ldr	r2, [r9, r2]
  4c940c:	e583c024 	str	ip, [r3, #36]
  4c9410:	e2822008 	add	r2, r2, #8	; 0x8
  4c9414:	e5832000 	str	r2, [r3]
  4c9418:	e59d2014 	ldr	r2, [sp, #20]
  4c941c:	e782300a 	str	r3, [r2, sl]
  4c9420:	e59d1020 	ldr	r1, [sp, #32]
  4c9424:	ebfcbb1e 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c9428:	e3500000 	cmp	r0, #0	; 0x0
  4c942c:	1affffc3 	bne	4c9340 <_ZN6Skills9LoadSkillEPKc+0x320>
  4c9430:	e597c000 	ldr	ip, [r7]
  4c9434:	e3a02062 	mov	r2, #98	; 0x62
  4c9438:	e59f1144 	ldr	r1, [pc, #324]	; 4c9584 <_ZN6Skills9LoadSkillEPKc+0x564>
  4c943c:	e3a03001 	mov	r3, #1	; 0x1
  4c9440:	e3a00024 	mov	r0, #36	; 0x24
  4c9444:	e08f1001 	add	r1, pc, r1
  4c9448:	e58dc004 	str	ip, [sp, #4]
  4c944c:	ebfb0b96 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c9450:	e1a01005 	mov	r1, r5
  4c9454:	e58d0008 	str	r0, [sp, #8]
  4c9458:	ebff6a1f 	bl	4a3cdc <_ZN5SkillC2ERKS_>
  4c945c:	e59f2124 	ldr	r2, [pc, #292]	; 4c9588 <_ZN6Skills9LoadSkillEPKc+0x568>
  4c9460:	e1a0000b 	mov	r0, fp
  4c9464:	e59d3008 	ldr	r3, [sp, #8]
  4c9468:	e7992002 	ldr	r2, [r9, r2]
  4c946c:	e2822008 	add	r2, r2, #8	; 0x8
  4c9470:	e5832000 	str	r2, [r3]
  4c9474:	e59dc004 	ldr	ip, [sp, #4]
  4c9478:	e78c300a 	str	r3, [ip, sl]
  4c947c:	e59d1024 	ldr	r1, [sp, #36]
  4c9480:	ebfcbb07 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c9484:	e3500000 	cmp	r0, #0	; 0x0
  4c9488:	1affffb1 	bne	4c9354 <_ZN6Skills9LoadSkillEPKc+0x334>
  4c948c:	e597c000 	ldr	ip, [r7]
  4c9490:	e3a02064 	mov	r2, #100	; 0x64
  4c9494:	e59f10f0 	ldr	r1, [pc, #240]	; 4c958c <_ZN6Skills9LoadSkillEPKc+0x56c>
  4c9498:	e3a03001 	mov	r3, #1	; 0x1
  4c949c:	e3a00024 	mov	r0, #36	; 0x24
  4c94a0:	e08f1001 	add	r1, pc, r1
  4c94a4:	e58dc004 	str	ip, [sp, #4]
  4c94a8:	ebfb0b7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c94ac:	e1a01005 	mov	r1, r5
  4c94b0:	e58d0008 	str	r0, [sp, #8]
  4c94b4:	ebff6a08 	bl	4a3cdc <_ZN5SkillC2ERKS_>
  4c94b8:	e59f20d0 	ldr	r2, [pc, #208]	; 4c9590 <_ZN6Skills9LoadSkillEPKc+0x570>
  4c94bc:	e1a0000b 	mov	r0, fp
  4c94c0:	e59d3008 	ldr	r3, [sp, #8]
  4c94c4:	e7992002 	ldr	r2, [r9, r2]
  4c94c8:	e2822008 	add	r2, r2, #8	; 0x8
  4c94cc:	e5832000 	str	r2, [r3]
  4c94d0:	e59dc004 	ldr	ip, [sp, #4]
  4c94d4:	e78c300a 	str	r3, [ip, sl]
  4c94d8:	e59d1028 	ldr	r1, [sp, #40]
  4c94dc:	ebfcbaf0 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  4c94e0:	e3500000 	cmp	r0, #0	; 0x0
  4c94e4:	1affff9f 	bne	4c9368 <_ZN6Skills9LoadSkillEPKc+0x348>
  4c94e8:	e597c000 	ldr	ip, [r7]
  4c94ec:	e3a03001 	mov	r3, #1	; 0x1
  4c94f0:	e59f109c 	ldr	r1, [pc, #156]	; 4c9594 <_ZN6Skills9LoadSkillEPKc+0x574>
  4c94f4:	e3a02066 	mov	r2, #102	; 0x66
  4c94f8:	e3a00024 	mov	r0, #36	; 0x24
  4c94fc:	e08f1001 	add	r1, pc, r1
  4c9500:	e58dc004 	str	ip, [sp, #4]
  4c9504:	ebfb0b68 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c9508:	e1a01005 	mov	r1, r5
  4c950c:	e1a0b000 	mov	fp, r0
  4c9510:	ebff69f1 	bl	4a3cdc <_ZN5SkillC2ERKS_>
  4c9514:	e59f307c 	ldr	r3, [pc, #124]	; 4c9598 <_ZN6Skills9LoadSkillEPKc+0x578>
  4c9518:	e7993003 	ldr	r3, [r9, r3]
  4c951c:	e2833008 	add	r3, r3, #8	; 0x8
  4c9520:	e58b3000 	str	r3, [fp]
  4c9524:	e59dc004 	ldr	ip, [sp, #4]
  4c9528:	e78cb00a 	str	fp, [ip, sl]
  4c952c:	eaffff8d 	b	4c9368 <_ZN6Skills9LoadSkillEPKc+0x348>
  4c9530:	ebfa9d3d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4c9534:	e28b0008 	add	r0, fp, #8	; 0x8
  4c9538:	e3e01000 	mvn	r1, #0	; 0x0
  4c953c:	eb1eea67 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c9540:	e3500000 	cmp	r0, #0	; 0x0
  4c9544:	caffff92 	bgt	4c9394 <_ZN6Skills9LoadSkillEPKc+0x374>
  4c9548:	e1a0000b 	mov	r0, fp
  4c954c:	e3a01000 	mov	r1, #0	; 0x0
  4c9550:	ebfb0b8a 	bl	38c380 <_Z10CustomFreePvi>
  4c9554:	eaffff8e 	b	4c9394 <_ZN6Skills9LoadSkillEPKc+0x374>
  4c9558:	00004038 	.word	0x00004038
  4c955c:	009bc46c 	.word	0x009bc46c
  4c9560:	0086461c 	.word	0x0086461c
  4c9564:	000040ac 	.word	0x000040ac
  4c9568:	00864620 	.word	0x00864620
  4c956c:	00864608 	.word	0x00864608
  4c9570:	00864610 	.word	0x00864610
  4c9574:	00003058 	.word	0x00003058
  4c9578:	000041b8 	.word	0x000041b8
  4c957c:	00871ea4 	.word	0x00871ea4
  4c9580:	00003b24 	.word	0x00003b24
  4c9584:	00871e40 	.word	0x00871e40
  4c9588:	00003a10 	.word	0x00003a10
  4c958c:	00871de4 	.word	0x00871de4
  4c9590:	00004ad0 	.word	0x00004ad0
  4c9594:	00871d88 	.word	0x00871d88
  4c9598:	00001c10 	.word	0x00001c10
