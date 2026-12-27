/* _ZN27MissionConditionStayBetween8evaluateEi
 * MissionConditionStayBetween::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33407
 * Address: 0x0047f0d0  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33407
 * Status: analysis listing
 */

0047f0d0 <_ZN27MissionConditionStayBetween8evaluateEi>:
  47f0d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47f0d4:	ed2d8b02 	vstmdb	sp!, {d8}
  47f0d8:	e5903008 	ldr	r3, [r0, #8]
  47f0dc:	e59f41f0 	ldr	r4, [pc, #496]	; 47f2d4 <_ZN27MissionConditionStayBetween8evaluateEi+0x204>
  47f0e0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  47f0e4:	e1a05000 	mov	r5, r0
  47f0e8:	e5932024 	ldr	r2, [r3, #36]
  47f0ec:	e08f4004 	add	r4, pc, r4
  47f0f0:	e3520000 	cmp	r2, #0	; 0x0
  47f0f4:	0a00006e 	beq	47f2b4 <_ZN27MissionConditionStayBetween8evaluateEi+0x1e4>
  47f0f8:	e1a00003 	mov	r0, r3
  47f0fc:	e5933000 	ldr	r3, [r3]
  47f100:	e1a0e00f 	mov	lr, pc
  47f104:	e593f098 	ldr	pc, [r3, #152]
  47f108:	e3500000 	cmp	r0, #0	; 0x0
  47f10c:	0a000005 	beq	47f128 <_ZN27MissionConditionStayBetween8evaluateEi+0x58>
  47f110:	e3a00000 	mov	r0, #0	; 0x0
  47f114:	e30330df 	movw	r3, #12511	; 0x30df
  47f118:	e5853014 	str	r3, [r5, #20]
  47f11c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  47f120:	ecbd8b02 	vldmia	sp!, {d8}
  47f124:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47f128:	e5d53018 	ldrb	r3, [r5, #24]
  47f12c:	e3530000 	cmp	r3, #0	; 0x0
  47f130:	1afffff6 	bne	47f110 <_ZN27MissionConditionStayBetween8evaluateEi+0x40>
  47f134:	e59f619c 	ldr	r6, [pc, #412]	; 47f2d8 <_ZN27MissionConditionStayBetween8evaluateEi+0x208>
  47f138:	e7943006 	ldr	r3, [r4, r6]
  47f13c:	e5937000 	ldr	r7, [r3]
  47f140:	e1a00007 	mov	r0, r7
  47f144:	e5973000 	ldr	r3, [r7]
  47f148:	e1a0e00f 	mov	lr, pc
  47f14c:	e593f140 	ldr	pc, [r3, #320]
  47f150:	e3500000 	cmp	r0, #0	; 0x0
  47f154:	0a000004 	beq	47f16c <_ZN27MissionConditionStayBetween8evaluateEi+0x9c>
  47f158:	e1a00007 	mov	r0, r7
  47f15c:	e5973000 	ldr	r3, [r7]
  47f160:	e1a0e00f 	mov	lr, pc
  47f164:	e593f140 	ldr	pc, [r3, #320]
  47f168:	e1a07000 	mov	r7, r0
  47f16c:	e1a01007 	mov	r1, r7
  47f170:	e28d000c 	add	r0, sp, #12	; 0xc
  47f174:	e5973000 	ldr	r3, [r7]
  47f178:	e1a0e00f 	mov	lr, pc
  47f17c:	e593f06c 	ldr	pc, [r3, #108]
  47f180:	e5953008 	ldr	r3, [r5, #8]
  47f184:	e1a0000d 	mov	r0, sp
  47f188:	e1a01003 	mov	r1, r3
  47f18c:	e5933000 	ldr	r3, [r3]
  47f190:	e1a0e00f 	mov	lr, pc
  47f194:	e593f06c 	ldr	pc, [r3, #108]
  47f198:	eddd6a04 	flds	s13, [sp, #16]
  47f19c:	eddd7a01 	flds	s15, [sp, #4]
  47f1a0:	ee767ae7 	fsubs	s15, s13, s15
  47f1a4:	eddd6a03 	flds	s13, [sp, #12]
  47f1a8:	ed957a03 	flds	s14, [r5, #12]
  47f1ac:	ee278aa7 	fmuls	s16, s15, s15
  47f1b0:	eddd7a00 	flds	s15, [sp]
  47f1b4:	ee767ae7 	fsubs	s15, s13, s15
  47f1b8:	eddd6a05 	flds	s13, [sp, #20]
  47f1bc:	ee078aa7 	fmacs	s16, s15, s15
  47f1c0:	eddd7a02 	flds	s15, [sp, #8]
  47f1c4:	ee767ae7 	fsubs	s15, s13, s15
  47f1c8:	ee078aa7 	fmacs	s16, s15, s15
  47f1cc:	eeb18ac8 	fsqrts	s16, s16
  47f1d0:	eeb47ac8 	fcmpes	s14, s16
  47f1d4:	eef1fa10 	fmstat
  47f1d8:	430330de 	movwmi	r3, #12510	; 0x30de
  47f1dc:	43a00000 	movmi	r0, #0	; 0x0
  47f1e0:	45853014 	strmi	r3, [r5, #20]
  47f1e4:	4affffcc 	bmi	47f11c <_ZN27MissionConditionStayBetween8evaluateEi+0x4c>
  47f1e8:	edd57a04 	flds	s15, [r5, #16]
  47f1ec:	eef47ac8 	fcmpes	s15, s16
  47f1f0:	eef1fa10 	fmstat
  47f1f4:	caffffc5 	bgt	47f110 <_ZN27MissionConditionStayBetween8evaluateEi+0x40>
  47f1f8:	e5951008 	ldr	r1, [r5, #8]
  47f1fc:	e3a08002 	mov	r8, #2	; 0x2
  47f200:	e3a09000 	mov	r9, #0	; 0x0
  47f204:	e591004c 	ldr	r0, [r1, #76]
  47f208:	e1c0a1d8 	ldrd	sl, [r0, #24]
  47f20c:	e00a2008 	and	r2, sl, r8
  47f210:	e00b3009 	and	r3, fp, r9
  47f214:	e192c003 	orrs	ip, r2, r3
  47f218:	15917960 	ldrne	r7, [r1, #2400]
  47f21c:	1a00000a 	bne	47f24c <_ZN27MissionConditionStayBetween8evaluateEi+0x17c>
  47f220:	e5d03020 	ldrb	r3, [r0, #32]
  47f224:	e3530000 	cmp	r3, #0	; 0x0
  47f228:	0a000023 	beq	47f2bc <_ZN27MissionConditionStayBetween8evaluateEi+0x1ec>
  47f22c:	e59137d0 	ldr	r3, [r1, #2000]
  47f230:	e3530000 	cmp	r3, #0	; 0x0
  47f234:	da000020 	ble	47f2bc <_ZN27MissionConditionStayBetween8evaluateEi+0x1ec>
  47f238:	e59137dc 	ldr	r3, [r1, #2012]
  47f23c:	e5933000 	ldr	r3, [r3]
  47f240:	e3530000 	cmp	r3, #0	; 0x0
  47f244:	15937960 	ldrne	r7, [r3, #2400]
  47f248:	0a00001b 	beq	47f2bc <_ZN27MissionConditionStayBetween8evaluateEi+0x1ec>
  47f24c:	e7944006 	ldr	r4, [r4, r6]
  47f250:	e5943000 	ldr	r3, [r4]
  47f254:	e1530007 	cmp	r3, r7
  47f258:	0a000019 	beq	47f2c4 <_ZN27MissionConditionStayBetween8evaluateEi+0x1f4>
  47f25c:	e1a00003 	mov	r0, r3
  47f260:	e5933000 	ldr	r3, [r3]
  47f264:	e1a0e00f 	mov	lr, pc
  47f268:	e593f140 	ldr	pc, [r3, #320]
  47f26c:	e3500000 	cmp	r0, #0	; 0x0
  47f270:	0a000006 	beq	47f290 <_ZN27MissionConditionStayBetween8evaluateEi+0x1c0>
  47f274:	e5943000 	ldr	r3, [r4]
  47f278:	e1a00003 	mov	r0, r3
  47f27c:	e5933000 	ldr	r3, [r3]
  47f280:	e1a0e00f 	mov	lr, pc
  47f284:	e593f140 	ldr	pc, [r3, #320]
  47f288:	e1570000 	cmp	r7, r0
  47f28c:	0a00000c 	beq	47f2c4 <_ZN27MissionConditionStayBetween8evaluateEi+0x1f4>
  47f290:	ebfc2e18 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47f294:	edd57a04 	flds	s15, [r5, #16]
  47f298:	ed957a03 	flds	s14, [r5, #12]
  47f29c:	ee388a67 	fsubs	s16, s16, s15
  47f2a0:	ee377a67 	fsubs	s14, s14, s15
  47f2a4:	eec87a07 	fdivs	s15, s16, s14
  47f2a8:	e59000e0 	ldr	r0, [r0, #224]
  47f2ac:	ee171a90 	fmrs	r1, s15
  47f2b0:	ebfead11 	bl	42a6fc <_ZN5Gauge13setPercentageEf>
  47f2b4:	e3a00001 	mov	r0, #1	; 0x1
  47f2b8:	eaffff97 	b	47f11c <_ZN27MissionConditionStayBetween8evaluateEi+0x4c>
  47f2bc:	e3a07000 	mov	r7, #0	; 0x0
  47f2c0:	eaffffe1 	b	47f24c <_ZN27MissionConditionStayBetween8evaluateEi+0x17c>
  47f2c4:	e30330df 	movw	r3, #12511	; 0x30df
  47f2c8:	e3a00000 	mov	r0, #0	; 0x0
  47f2cc:	e5853014 	str	r3, [r5, #20]
  47f2d0:	eaffff91 	b	47f11c <_ZN27MissionConditionStayBetween8evaluateEi+0x4c>
  47f2d4:	00a063b8 	.word	0x00a063b8
  47f2d8:	00003748 	.word	0x00003748
