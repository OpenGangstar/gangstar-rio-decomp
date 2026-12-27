/* _ZN10CFlyingHud20toggleDrivingButtonsEb
 * CFlyingHud::toggleDrivingButtons(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34711
 * Address: 0x003f3fd4  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34711
 * Status: analysis listing
 */

003f3fd4 <_ZN10CFlyingHud20toggleDrivingButtonsEb>:
  3f3fd4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3f3fd8:	e5d03004 	ldrb	r3, [r0, #4]
  3f3fdc:	e59f5358 	ldr	r5, [pc, #856]	; 3f433c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x368>
  3f3fe0:	e1a04000 	mov	r4, r0
  3f3fe4:	e3530000 	cmp	r3, #0	; 0x0
  3f3fe8:	e08f5005 	add	r5, pc, r5
  3f3fec:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f3ff0:	e3510000 	cmp	r1, #0	; 0x0
  3f3ff4:	0a00004b 	beq	3f4128 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x154>
  3f3ff8:	e1c020d8 	ldrd	r2, [r0, #8]
  3f3ffc:	e3a06001 	mov	r6, #1	; 0x1
  3f4000:	e3a07000 	mov	r7, #0	; 0x0
  3f4004:	e0020006 	and	r0, r2, r6
  3f4008:	e0031007 	and	r1, r3, r7
  3f400c:	e190c001 	orrs	ip, r0, r1
  3f4010:	1a0000b2 	bne	3f42e0 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x30c>
  3f4014:	e3a06002 	mov	r6, #2	; 0x2
  3f4018:	e3a07000 	mov	r7, #0	; 0x0
  3f401c:	e0020006 	and	r0, r2, r6
  3f4020:	e0031007 	and	r1, r3, r7
  3f4024:	e190c001 	orrs	ip, r0, r1
  3f4028:	1a0000a4 	bne	3f42c0 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x2ec>
  3f402c:	e3a06004 	mov	r6, #4	; 0x4
  3f4030:	e3a07000 	mov	r7, #0	; 0x0
  3f4034:	e0020006 	and	r0, r2, r6
  3f4038:	e0031007 	and	r1, r3, r7
  3f403c:	e190c001 	orrs	ip, r0, r1
  3f4040:	1a00007e 	bne	3f4240 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x26c>
  3f4044:	e3a06008 	mov	r6, #8	; 0x8
  3f4048:	e3a07000 	mov	r7, #0	; 0x0
  3f404c:	e0020006 	and	r0, r2, r6
  3f4050:	e0031007 	and	r1, r3, r7
  3f4054:	e1903001 	orrs	r3, r0, r1
  3f4058:	1a00008b 	bne	3f428c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x2b8>
  3f405c:	e59f62dc 	ldr	r6, [pc, #732]	; 3f4340 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x36c>
  3f4060:	e7957006 	ldr	r7, [r5, r6]
  3f4064:	e5973000 	ldr	r3, [r7]
  3f4068:	e1a00003 	mov	r0, r3
  3f406c:	e5933000 	ldr	r3, [r3]
  3f4070:	e1a0e00f 	mov	lr, pc
  3f4074:	e593f140 	ldr	pc, [r3, #320]
  3f4078:	e3500000 	cmp	r0, #0	; 0x0
  3f407c:	0a000008 	beq	3f40a4 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0xd0>
  3f4080:	e5973000 	ldr	r3, [r7]
  3f4084:	e1a00003 	mov	r0, r3
  3f4088:	e5933000 	ldr	r3, [r3]
  3f408c:	e1a0e00f 	mov	lr, pc
  3f4090:	e593f140 	ldr	pc, [r3, #320]
  3f4094:	e5900050 	ldr	r0, [r0, #80]
  3f4098:	eb079a4d 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3f409c:	e3500000 	cmp	r0, #0	; 0x0
  3f40a0:	1a000057 	bne	3f4204 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x230>
  3f40a4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f40a8:	e3a08701 	mov	r8, #262144	; 0x40000
  3f40ac:	e3a09000 	mov	r9, #0	; 0x0
  3f40b0:	e0020008 	and	r0, r2, r8
  3f40b4:	e0031009 	and	r1, r3, r9
  3f40b8:	e190c001 	orrs	ip, r0, r1
  3f40bc:	1a000096 	bne	3f431c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x348>
  3f40c0:	e3a08702 	mov	r8, #524288	; 0x80000
  3f40c4:	e3a09000 	mov	r9, #0	; 0x0
  3f40c8:	e0020008 	and	r0, r2, r8
  3f40cc:	e0031009 	and	r1, r3, r9
  3f40d0:	e1903001 	orrs	r3, r0, r1
  3f40d4:	1a000089 	bne	3f4300 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x32c>
  3f40d8:	e7955006 	ldr	r5, [r5, r6]
  3f40dc:	e5953000 	ldr	r3, [r5]
  3f40e0:	e1a00003 	mov	r0, r3
  3f40e4:	e5933000 	ldr	r3, [r3]
  3f40e8:	e1a0e00f 	mov	lr, pc
  3f40ec:	e593f140 	ldr	pc, [r3, #320]
  3f40f0:	e3500000 	cmp	r0, #0	; 0x0
  3f40f4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f40f8:	e5953000 	ldr	r3, [r5]
  3f40fc:	e1a00003 	mov	r0, r3
  3f4100:	e5933000 	ldr	r3, [r3]
  3f4104:	e1a0e00f 	mov	lr, pc
  3f4108:	e593f140 	ldr	pc, [r3, #320]
  3f410c:	e5900050 	ldr	r0, [r0, #80]
  3f4110:	eb079a2f 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3f4114:	e3500000 	cmp	r0, #0	; 0x0
  3f4118:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f411c:	e5943010 	ldr	r3, [r4, #16]
  3f4120:	e593303c 	ldr	r3, [r3, #60]
  3f4124:	ea00002b 	b	3f41d8 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x204>
  3f4128:	e5903010 	ldr	r3, [r0, #16]
  3f412c:	e5933038 	ldr	r3, [r3, #56]
  3f4130:	e1a00003 	mov	r0, r3
  3f4134:	e5933000 	ldr	r3, [r3]
  3f4138:	e1a0e00f 	mov	lr, pc
  3f413c:	e593f010 	ldr	pc, [r3, #16]
  3f4140:	e5943010 	ldr	r3, [r4, #16]
  3f4144:	e593303c 	ldr	r3, [r3, #60]
  3f4148:	e1a00003 	mov	r0, r3
  3f414c:	e5933000 	ldr	r3, [r3]
  3f4150:	e1a0e00f 	mov	lr, pc
  3f4154:	e593f010 	ldr	pc, [r3, #16]
  3f4158:	e5943010 	ldr	r3, [r4, #16]
  3f415c:	e5933048 	ldr	r3, [r3, #72]
  3f4160:	e1a00003 	mov	r0, r3
  3f4164:	e5933000 	ldr	r3, [r3]
  3f4168:	e1a0e00f 	mov	lr, pc
  3f416c:	e593f010 	ldr	pc, [r3, #16]
  3f4170:	e5943010 	ldr	r3, [r4, #16]
  3f4174:	e593304c 	ldr	r3, [r3, #76]
  3f4178:	e1a00003 	mov	r0, r3
  3f417c:	e5933000 	ldr	r3, [r3]
  3f4180:	e1a0e00f 	mov	lr, pc
  3f4184:	e593f010 	ldr	pc, [r3, #16]
  3f4188:	e5943010 	ldr	r3, [r4, #16]
  3f418c:	e5933050 	ldr	r3, [r3, #80]
  3f4190:	e1a00003 	mov	r0, r3
  3f4194:	e5933000 	ldr	r3, [r3]
  3f4198:	e1a0e00f 	mov	lr, pc
  3f419c:	e593f010 	ldr	pc, [r3, #16]
  3f41a0:	e5943010 	ldr	r3, [r4, #16]
  3f41a4:	e5933054 	ldr	r3, [r3, #84]
  3f41a8:	e1a00003 	mov	r0, r3
  3f41ac:	e5933000 	ldr	r3, [r3]
  3f41b0:	e1a0e00f 	mov	lr, pc
  3f41b4:	e593f010 	ldr	pc, [r3, #16]
  3f41b8:	e5943010 	ldr	r3, [r4, #16]
  3f41bc:	e5933068 	ldr	r3, [r3, #104]
  3f41c0:	e1a00003 	mov	r0, r3
  3f41c4:	e5933000 	ldr	r3, [r3]
  3f41c8:	e1a0e00f 	mov	lr, pc
  3f41cc:	e593f010 	ldr	pc, [r3, #16]
  3f41d0:	e5943010 	ldr	r3, [r4, #16]
  3f41d4:	e593306c 	ldr	r3, [r3, #108]
  3f41d8:	e1a00003 	mov	r0, r3
  3f41dc:	e5933000 	ldr	r3, [r3]
  3f41e0:	e1a0e00f 	mov	lr, pc
  3f41e4:	e593f010 	ldr	pc, [r3, #16]
  3f41e8:	e5943010 	ldr	r3, [r4, #16]
  3f41ec:	e5933070 	ldr	r3, [r3, #112]
  3f41f0:	e1a00003 	mov	r0, r3
  3f41f4:	e5933000 	ldr	r3, [r3]
  3f41f8:	e1a0e00f 	mov	lr, pc
  3f41fc:	e593f010 	ldr	pc, [r3, #16]
  3f4200:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3f4204:	e1c420d8 	ldrd	r2, [r4, #8]
  3f4208:	e3a08701 	mov	r8, #262144	; 0x40000
  3f420c:	e3a09000 	mov	r9, #0	; 0x0
  3f4210:	e0020008 	and	r0, r2, r8
  3f4214:	e0031009 	and	r1, r3, r9
  3f4218:	e190c001 	orrs	ip, r0, r1
  3f421c:	0affffa7 	beq	3f40c0 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0xec>
  3f4220:	e5943010 	ldr	r3, [r4, #16]
  3f4224:	e593306c 	ldr	r3, [r3, #108]
  3f4228:	e1a00003 	mov	r0, r3
  3f422c:	e5933000 	ldr	r3, [r3]
  3f4230:	e1a0e00f 	mov	lr, pc
  3f4234:	e593f014 	ldr	pc, [r3, #20]
  3f4238:	e1c420d8 	ldrd	r2, [r4, #8]
  3f423c:	eaffff9f 	b	3f40c0 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0xec>
  3f4240:	e5943010 	ldr	r3, [r4, #16]
  3f4244:	e3a06008 	mov	r6, #8	; 0x8
  3f4248:	e3a07000 	mov	r7, #0	; 0x0
  3f424c:	e5933048 	ldr	r3, [r3, #72]
  3f4250:	e1a00003 	mov	r0, r3
  3f4254:	e5933000 	ldr	r3, [r3]
  3f4258:	e1a0e00f 	mov	lr, pc
  3f425c:	e593f014 	ldr	pc, [r3, #20]
  3f4260:	e5943010 	ldr	r3, [r4, #16]
  3f4264:	e593304c 	ldr	r3, [r3, #76]
  3f4268:	e1a00003 	mov	r0, r3
  3f426c:	e5933000 	ldr	r3, [r3]
  3f4270:	e1a0e00f 	mov	lr, pc
  3f4274:	e593f014 	ldr	pc, [r3, #20]
  3f4278:	e1c420d8 	ldrd	r2, [r4, #8]
  3f427c:	e0020006 	and	r0, r2, r6
  3f4280:	e0031007 	and	r1, r3, r7
  3f4284:	e1903001 	orrs	r3, r0, r1
  3f4288:	0affff73 	beq	3f405c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x88>
  3f428c:	e5943010 	ldr	r3, [r4, #16]
  3f4290:	e5933050 	ldr	r3, [r3, #80]
  3f4294:	e1a00003 	mov	r0, r3
  3f4298:	e5933000 	ldr	r3, [r3]
  3f429c:	e1a0e00f 	mov	lr, pc
  3f42a0:	e593f014 	ldr	pc, [r3, #20]
  3f42a4:	e5943010 	ldr	r3, [r4, #16]
  3f42a8:	e5933054 	ldr	r3, [r3, #84]
  3f42ac:	e1a00003 	mov	r0, r3
  3f42b0:	e5933000 	ldr	r3, [r3]
  3f42b4:	e1a0e00f 	mov	lr, pc
  3f42b8:	e593f014 	ldr	pc, [r3, #20]
  3f42bc:	eaffff66 	b	3f405c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x88>
  3f42c0:	e5943010 	ldr	r3, [r4, #16]
  3f42c4:	e593303c 	ldr	r3, [r3, #60]
  3f42c8:	e1a00003 	mov	r0, r3
  3f42cc:	e5933000 	ldr	r3, [r3]
  3f42d0:	e1a0e00f 	mov	lr, pc
  3f42d4:	e593f014 	ldr	pc, [r3, #20]
  3f42d8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f42dc:	eaffff52 	b	3f402c <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x58>
  3f42e0:	e5943010 	ldr	r3, [r4, #16]
  3f42e4:	e5933038 	ldr	r3, [r3, #56]
  3f42e8:	e1a00003 	mov	r0, r3
  3f42ec:	e5933000 	ldr	r3, [r3]
  3f42f0:	e1a0e00f 	mov	lr, pc
  3f42f4:	e593f014 	ldr	pc, [r3, #20]
  3f42f8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f42fc:	eaffff44 	b	3f4014 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x40>
  3f4300:	e5943010 	ldr	r3, [r4, #16]
  3f4304:	e5933070 	ldr	r3, [r3, #112]
  3f4308:	e1a00003 	mov	r0, r3
  3f430c:	e5933000 	ldr	r3, [r3]
  3f4310:	e1a0e00f 	mov	lr, pc
  3f4314:	e593f014 	ldr	pc, [r3, #20]
  3f4318:	eaffff6e 	b	3f40d8 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0x104>
  3f431c:	e5943010 	ldr	r3, [r4, #16]
  3f4320:	e5933068 	ldr	r3, [r3, #104]
  3f4324:	e1a00003 	mov	r0, r3
  3f4328:	e5933000 	ldr	r3, [r3]
  3f432c:	e1a0e00f 	mov	lr, pc
  3f4330:	e593f014 	ldr	pc, [r3, #20]
  3f4334:	e1c420d8 	ldrd	r2, [r4, #8]
  3f4338:	eaffff60 	b	3f40c0 <_ZN10CFlyingHud20toggleDrivingButtonsEb+0xec>
  3f433c:	00a914bc 	.word	0x00a914bc
  3f4340:	00003748 	.word	0x00003748
