/* _ZN9PerfTweak6CreateEPN6glitch7IDeviceE
 * PerfTweak::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20692
 * Address: 0x003b4114  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PerfTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20692
 * Status: analysis listing
 */

003b4114 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE>:
  3b4114:	e59f1290 	ldr	r1, [pc, #656]	; 3b43ac <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x298>
  3b4118:	e3a03001 	mov	r3, #1	; 0x1
  3b411c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b4120:	e301233e 	movw	r2, #4926	; 0x133e
  3b4124:	e24dd0f4 	sub	sp, sp, #244	; 0xf4
  3b4128:	e08f1001 	add	r1, pc, r1
  3b412c:	e1a04000 	mov	r4, r0
  3b4130:	e3a0005c 	mov	r0, #92	; 0x5c
  3b4134:	ebff605c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3b4138:	e59f7270 	ldr	r7, [pc, #624]	; 3b43b0 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x29c>
  3b413c:	e59f8270 	ldr	r8, [pc, #624]	; 3b43b4 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2a0>
  3b4140:	e28db024 	add	fp, sp, #36	; 0x24
  3b4144:	e08f7007 	add	r7, pc, r7
  3b4148:	e3a06000 	mov	r6, #0	; 0x0
  3b414c:	e58d0018 	str	r0, [sp, #24]
  3b4150:	eb156a17 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3b4154:	e59f325c 	ldr	r3, [pc, #604]	; 3b43b8 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2a4>
  3b4158:	e3a02004 	mov	r2, #4	; 0x4
  3b415c:	e59d0018 	ldr	r0, [sp, #24]
  3b4160:	e59f1254 	ldr	r1, [pc, #596]	; 3b43bc <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2a8>
  3b4164:	e7973003 	ldr	r3, [r7, r3]
  3b4168:	e08f1001 	add	r1, pc, r1
  3b416c:	e5804054 	str	r4, [r0, #84]
  3b4170:	e2833008 	add	r3, r3, #8	; 0x8
  3b4174:	e4803040 	str	r3, [r0], #64
  3b4178:	eb22ef02 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3b417c:	e59d1018 	ldr	r1, [sp, #24]
  3b4180:	e1a0000b 	mov	r0, fp
  3b4184:	e5816058 	str	r6, [r1, #88]
  3b4188:	eb0198a3 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3b418c:	e7973008 	ldr	r3, [r7, r8]
  3b4190:	e5932004 	ldr	r2, [r3, #4]
  3b4194:	e5933000 	ldr	r3, [r3]
  3b4198:	e0632002 	rsb	r2, r3, r2
  3b419c:	e1a02142 	asr	r2, r2, #2
  3b41a0:	e0622182 	rsb	r2, r2, r2, lsl #3
  3b41a4:	e0822482 	add	r2, r2, r2, lsl #9
  3b41a8:	e0822902 	add	r2, r2, r2, lsl #18
  3b41ac:	e1520006 	cmp	r2, r6
  3b41b0:	0a000059 	beq	3b431c <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x208>
  3b41b4:	e59f2204 	ldr	r2, [pc, #516]	; 3b43c0 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2ac>
  3b41b8:	e1a09006 	mov	r9, r6
  3b41bc:	e59f1200 	ldr	r1, [pc, #512]	; 3b43c4 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2b0>
  3b41c0:	e28d50e4 	add	r5, sp, #228	; 0xe4
  3b41c4:	e59fa1fc 	ldr	sl, [pc, #508]	; 3b43c8 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2b4>
  3b41c8:	e7972002 	ldr	r2, [r7, r2]
  3b41cc:	e08f1001 	add	r1, pc, r1
  3b41d0:	e59fc1f4 	ldr	ip, [pc, #500]	; 3b43cc <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2b8>
  3b41d4:	e08fa00a 	add	sl, pc, sl
  3b41d8:	e58d1010 	str	r1, [sp, #16]
  3b41dc:	e59f11ec 	ldr	r1, [pc, #492]	; 3b43d0 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2bc>
  3b41e0:	e58d2004 	str	r2, [sp, #4]
  3b41e4:	e282200c 	add	r2, r2, #12	; 0xc
  3b41e8:	e08f1001 	add	r1, pc, r1
  3b41ec:	e58dc00c 	str	ip, [sp, #12]
  3b41f0:	e58d1014 	str	r1, [sp, #20]
  3b41f4:	e28d10ec 	add	r1, sp, #236	; 0xec
  3b41f8:	e58d2008 	str	r2, [sp, #8]
  3b41fc:	e58d101c 	str	r1, [sp, #28]
  3b4200:	e59d2008 	ldr	r2, [sp, #8]
  3b4204:	e0833006 	add	r3, r3, r6
  3b4208:	e58d20e4 	str	r2, [sp, #228]
  3b420c:	e59320b0 	ldr	r2, [r3, #176]
  3b4210:	e59330ac 	ldr	r3, [r3, #172]
  3b4214:	e0632002 	rsb	r2, r3, r2
  3b4218:	e1b02122 	lsrs	r2, r2, #2
  3b421c:	0a000015 	beq	3b4278 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x164>
  3b4220:	e3a04000 	mov	r4, #0	; 0x0
  3b4224:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  3b4228:	e2844001 	add	r4, r4, #1	; 0x1
  3b422c:	e1a00001 	mov	r0, r1
  3b4230:	e58d1000 	str	r1, [sp]
  3b4234:	ebfef0ca 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3b4238:	e59d1000 	ldr	r1, [sp]
  3b423c:	e1a02000 	mov	r2, r0
  3b4240:	e1a00005 	mov	r0, r5
  3b4244:	eb22eb9f 	bl	c6f0c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36f8c>
  3b4248:	e3a02001 	mov	r2, #1	; 0x1
  3b424c:	e1a00005 	mov	r0, r5
  3b4250:	e1a0100a 	mov	r1, sl
  3b4254:	eb22eb9b 	bl	c6f0c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36f8c>
  3b4258:	e7973008 	ldr	r3, [r7, r8]
  3b425c:	e5933000 	ldr	r3, [r3]
  3b4260:	e0833006 	add	r3, r3, r6
  3b4264:	e59320b0 	ldr	r2, [r3, #176]
  3b4268:	e59330ac 	ldr	r3, [r3, #172]
  3b426c:	e0632002 	rsb	r2, r3, r2
  3b4270:	e1540142 	cmp	r4, r2, asr #2
  3b4274:	3affffea 	bcc	3b4224 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x110>
  3b4278:	e1a01009 	mov	r1, r9
  3b427c:	e28b0008 	add	r0, fp, #8	; 0x8
  3b4280:	eb22c624 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  3b4284:	e59d1010 	ldr	r1, [sp, #16]
  3b4288:	e3a02001 	mov	r2, #1	; 0x1
  3b428c:	e1a04000 	mov	r4, r0
  3b4290:	eb22c8d0 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3b4294:	e59d10e4 	ldr	r1, [sp, #228]
  3b4298:	e1a00004 	mov	r0, r4
  3b429c:	e511200c 	ldr	r2, [r1, #-12]
  3b42a0:	eb22c8cc 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3b42a4:	e59d1014 	ldr	r1, [sp, #20]
  3b42a8:	e3a02001 	mov	r2, #1	; 0x1
  3b42ac:	eb22c8c9 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3b42b0:	e59dc00c 	ldr	ip, [sp, #12]
  3b42b4:	e7973008 	ldr	r3, [r7, r8]
  3b42b8:	e797200c 	ldr	r2, [r7, ip]
  3b42bc:	e5933000 	ldr	r3, [r3]
  3b42c0:	e5922000 	ldr	r2, [r2]
  3b42c4:	e0833006 	add	r3, r3, r6
  3b42c8:	e1520003 	cmp	r2, r3
  3b42cc:	059d1018 	ldreq	r1, [sp, #24]
  3b42d0:	05819058 	streq	r9, [r1, #88]
  3b42d4:	e59d40e4 	ldr	r4, [sp, #228]
  3b42d8:	e59d2004 	ldr	r2, [sp, #4]
  3b42dc:	e244400c 	sub	r4, r4, #12	; 0xc
  3b42e0:	e1540002 	cmp	r4, r2
  3b42e4:	1a000027 	bne	3b4388 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x274>
  3b42e8:	e7973008 	ldr	r3, [r7, r8]
  3b42ec:	e2899001 	add	r9, r9, #1	; 0x1
  3b42f0:	e2866f49 	add	r6, r6, #292	; 0x124
  3b42f4:	e5932004 	ldr	r2, [r3, #4]
  3b42f8:	e5933000 	ldr	r3, [r3]
  3b42fc:	e0632002 	rsb	r2, r3, r2
  3b4300:	e1a02142 	asr	r2, r2, #2
  3b4304:	e0622182 	rsb	r2, r2, r2, lsl #3
  3b4308:	e0822482 	add	r2, r2, r2, lsl #9
  3b430c:	e0822902 	add	r2, r2, r2, lsl #18
  3b4310:	e2622000 	rsb	r2, r2, #0	; 0x0
  3b4314:	e1590002 	cmp	r9, r2
  3b4318:	3affffb8 	bcc	3b4200 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0xec>
  3b431c:	e59f40b0 	ldr	r4, [pc, #176]	; 3b43d4 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2c0>
  3b4320:	e59d3018 	ldr	r3, [sp, #24]
  3b4324:	e08f4004 	add	r4, pc, r4
  3b4328:	e2832058 	add	r2, r3, #88	; 0x58
  3b432c:	e1a00003 	mov	r0, r3
  3b4330:	e1a01004 	mov	r1, r4
  3b4334:	ebff5cfd 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4338:	e28d00e0 	add	r0, sp, #224	; 0xe0
  3b433c:	e28b100c 	add	r1, fp, #12	; 0xc
  3b4340:	eb22db74 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3b4344:	e59f308c 	ldr	r3, [pc, #140]	; 3b43d8 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x2c4>
  3b4348:	e59d20e0 	ldr	r2, [sp, #224]
  3b434c:	e1a01004 	mov	r1, r4
  3b4350:	e08f3003 	add	r3, pc, r3
  3b4354:	e59d0018 	ldr	r0, [sp, #24]
  3b4358:	ebff5df3 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b435c:	e59d00e0 	ldr	r0, [sp, #224]
  3b4360:	e28d10e8 	add	r1, sp, #232	; 0xe8
  3b4364:	e240000c 	sub	r0, r0, #12	; 0xc
  3b4368:	eb22e702 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3b436c:	e59d0018 	ldr	r0, [sp, #24]
  3b4370:	eb000019 	bl	3b43dc <_ZN9PerfTweak14registerValuesEv>
  3b4374:	e1a0000b 	mov	r0, fp
  3b4378:	eb22d538 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3b437c:	e59d0018 	ldr	r0, [sp, #24]
  3b4380:	e28dd0f4 	add	sp, sp, #244	; 0xf4
  3b4384:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b4388:	e2840008 	add	r0, r4, #8	; 0x8
  3b438c:	e3e01000 	mvn	r1, #0	; 0x0
  3b4390:	eb233ed2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b4394:	e3500000 	cmp	r0, #0	; 0x0
  3b4398:	caffffd2 	bgt	3b42e8 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x1d4>
  3b439c:	e1a00004 	mov	r0, r4
  3b43a0:	e59d101c 	ldr	r1, [sp, #28]
  3b43a4:	eb22e6f2 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3b43a8:	eaffffce 	b	3b42e8 <_ZN9PerfTweak6CreateEPN6glitch7IDeviceE+0x1d4>
  3b43ac:	00978a44 	.word	0x00978a44
  3b43b0:	00ad1360 	.word	0x00ad1360
  3b43b4:	0000429c 	.word	0x0000429c
  3b43b8:	0000137c 	.word	0x0000137c
  3b43bc:	00978c60 	.word	0x00978c60
  3b43c0:	00004b4c 	.word	0x00004b4c
  3b43c4:	009f3830 	.word	0x009f3830
  3b43c8:	009e61dc 	.word	0x009e61dc
  3b43cc:	000019f8 	.word	0x000019f8
  3b43d0:	0099d708 	.word	0x0099d708
  3b43d4:	009c21cc 	.word	0x009c21cc
  3b43d8:	009c0194 	.word	0x009c0194
