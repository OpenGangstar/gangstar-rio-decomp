/* _ZN7DayTime5SleepEv
 * DayTime::Sleep()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3336
 * Address: 0x005d7fa0  Size: 0x5c8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 3336
 * Status: analysis listing
 */

005d7fa0 <_ZN7DayTime5SleepEv>:
  5d7fa0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d7fa4:	ed2d8b02 	vstmdb	sp!, {d8}
  5d7fa8:	e59f4560 	ldr	r4, [pc, #1376]	; 5d8510 <_ZN7DayTime5SleepEv+0x570>
  5d7fac:	e59f6560 	ldr	r6, [pc, #1376]	; 5d8514 <_ZN7DayTime5SleepEv+0x574>
  5d7fb0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5d7fb4:	e59f055c 	ldr	r0, [pc, #1372]	; 5d8518 <_ZN7DayTime5SleepEv+0x578>
  5d7fb8:	e08f4004 	add	r4, pc, r4
  5d7fbc:	e08f0000 	add	r0, pc, r0
  5d7fc0:	eb0cb3d0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d7fc4:	e7947006 	ldr	r7, [r4, r6]
  5d7fc8:	e5973000 	ldr	r3, [r7]
  5d7fcc:	e3130001 	tst	r3, #1	; 0x1
  5d7fd0:	0a00009f 	beq	5d8254 <_ZN7DayTime5SleepEv+0x2b4>
  5d7fd4:	e59f5540 	ldr	r5, [pc, #1344]	; 5d851c <_ZN7DayTime5SleepEv+0x57c>
  5d7fd8:	e7948005 	ldr	r8, [r4, r5]
  5d7fdc:	e1a00008 	mov	r0, r8
  5d7fe0:	ebffe97c 	bl	5d25d8 <_ZNK7DayTime7getTimeEv>
  5d7fe4:	e7947006 	ldr	r7, [r4, r6]
  5d7fe8:	e5973000 	ldr	r3, [r7]
  5d7fec:	e3130001 	tst	r3, #1	; 0x1
  5d7ff0:	ee080a10 	fmsr	s16, r0
  5d7ff4:	0a0000ae 	beq	5d82b4 <_ZN7DayTime5SleepEv+0x314>
  5d7ff8:	e7947005 	ldr	r7, [r4, r5]
  5d7ffc:	e1a00007 	mov	r0, r7
  5d8000:	ebffe974 	bl	5d25d8 <_ZNK7DayTime7getTimeEv>
  5d8004:	ee060a90 	fmsr	s13, r0
  5d8008:	eeb77ae6 	fcvtds	d7, s13
  5d800c:	e59f050c 	ldr	r0, [pc, #1292]	; 5d8520 <_ZN7DayTime5SleepEv+0x580>
  5d8010:	e08f0000 	add	r0, pc, r0
  5d8014:	ec532b17 	vmov	r2, r3, d7
  5d8018:	eb0cb3ba 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d801c:	e7948006 	ldr	r8, [r4, r6]
  5d8020:	e5983000 	ldr	r3, [r8]
  5d8024:	e3130001 	tst	r3, #1	; 0x1
  5d8028:	0a0000c1 	beq	5d8334 <_ZN7DayTime5SleepEv+0x394>
  5d802c:	e7947005 	ldr	r7, [r4, r5]
  5d8030:	e1a00007 	mov	r0, r7
  5d8034:	ebffe94e 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  5d8038:	e1a01000 	mov	r1, r0
  5d803c:	e59f04e0 	ldr	r0, [pc, #1248]	; 5d8524 <_ZN7DayTime5SleepEv+0x584>
  5d8040:	e08f0000 	add	r0, pc, r0
  5d8044:	eb0cb3af 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8048:	e59f34d8 	ldr	r3, [pc, #1240]	; 5d8528 <_ZN7DayTime5SleepEv+0x588>
  5d804c:	e30d143b 	movw	r1, #54331	; 0xd43b
  5d8050:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d8054:	e34311b5 	movt	r1, #12725	; 0x31b5
  5d8058:	e3402526 	movt	r2, #1318	; 0x526
  5d805c:	e794c003 	ldr	ip, [r4, r3]
  5d8060:	e59f34c4 	ldr	r3, [pc, #1220]	; 5d852c <_ZN7DayTime5SleepEv+0x58c>
  5d8064:	e59cc000 	ldr	ip, [ip]
  5d8068:	e7940003 	ldr	r0, [r4, r3]
  5d806c:	e30b3e59 	movw	r3, #48729	; 0xbe59
  5d8070:	e3443a90 	movt	r3, #19088	; 0x4a90
  5d8074:	e0c9ec91 	smull	lr, r9, r1, ip
  5d8078:	e5900000 	ldr	r0, [r0]
  5d807c:	e1a08fcc 	asr	r8, ip, #31
  5d8080:	e0cae091 	smull	lr, sl, r1, r0
  5d8084:	e0688c49 	rsb	r8, r8, r9, asr #24
  5d8088:	e59f14a0 	ldr	r1, [pc, #1184]	; 5d8530 <_ZN7DayTime5SleepEv+0x590>
  5d808c:	e1a0efc0 	asr	lr, r0, #31
  5d8090:	e068c892 	mls	r8, r2, r8, ip
  5d8094:	e7949001 	ldr	r9, [r4, r1]
  5d8098:	e59f1494 	ldr	r1, [pc, #1172]	; 5d8534 <_ZN7DayTime5SleepEv+0x594>
  5d809c:	e06eac4a 	rsb	sl, lr, sl, asr #24
  5d80a0:	e06a0a92 	mls	sl, r2, sl, r0
  5d80a4:	e794b001 	ldr	fp, [r4, r1]
  5d80a8:	e59f1488 	ldr	r1, [pc, #1160]	; 5d8538 <_ZN7DayTime5SleepEv+0x598>
  5d80ac:	e5999000 	ldr	r9, [r9]
  5d80b0:	e59bb000 	ldr	fp, [fp]
  5d80b4:	e794c001 	ldr	ip, [r4, r1]
  5d80b8:	e59f147c 	ldr	r1, [pc, #1148]	; 5d853c <_ZN7DayTime5SleepEv+0x59c>
  5d80bc:	e1a02fc9 	asr	r2, r9, #31
  5d80c0:	e58d2008 	str	r2, [sp, #8]
  5d80c4:	e59cc000 	ldr	ip, [ip]
  5d80c8:	e794e001 	ldr	lr, [r4, r1]
  5d80cc:	e1a01fc8 	asr	r1, r8, #31
  5d80d0:	e08bb00c 	add	fp, fp, ip
  5d80d4:	e0c92993 	smull	r2, r9, r3, r9
  5d80d8:	e59e0000 	ldr	r0, [lr]
  5d80dc:	e1a0efca 	asr	lr, sl, #31
  5d80e0:	e08bb000 	add	fp, fp, r0
  5d80e4:	e0c80893 	smull	r0, r8, r3, r8
  5d80e8:	e1a0cfcb 	asr	ip, fp, #31
  5d80ec:	e0ca2a93 	smull	r2, sl, r3, sl
  5d80f0:	e0cb2b93 	smull	r2, fp, r3, fp
  5d80f4:	e0618a48 	rsb	r8, r1, r8, asr #20
  5d80f8:	e59d3008 	ldr	r3, [sp, #8]
  5d80fc:	e1a01008 	mov	r1, r8
  5d8100:	e59f0438 	ldr	r0, [pc, #1080]	; 5d8540 <_ZN7DayTime5SleepEv+0x5a0>
  5d8104:	e06eaa4a 	rsb	sl, lr, sl, asr #20
  5d8108:	e0639a49 	rsb	r9, r3, r9, asr #20
  5d810c:	e08f0000 	add	r0, pc, r0
  5d8110:	e0882009 	add	r2, r8, r9
  5d8114:	e1a03009 	mov	r3, r9
  5d8118:	e06cba4b 	rsb	fp, ip, fp, asr #20
  5d811c:	eb0cb379 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8120:	e59f041c 	ldr	r0, [pc, #1052]	; 5d8544 <_ZN7DayTime5SleepEv+0x5a4>
  5d8124:	e08be00a 	add	lr, fp, sl
  5d8128:	e1a0300b 	mov	r3, fp
  5d812c:	e1a0200e 	mov	r2, lr
  5d8130:	e1a0100a 	mov	r1, sl
  5d8134:	e08f0000 	add	r0, pc, r0
  5d8138:	e58de008 	str	lr, [sp, #8]
  5d813c:	eb0cb371 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8140:	e7943006 	ldr	r3, [r4, r6]
  5d8144:	e5932000 	ldr	r2, [r3]
  5d8148:	e3120001 	tst	r2, #1	; 0x1
  5d814c:	0a000067 	beq	5d82f0 <_ZN7DayTime5SleepEv+0x350>
  5d8150:	e7940005 	ldr	r0, [r4, r5]
  5d8154:	e58d000c 	str	r0, [sp, #12]
  5d8158:	ebffe905 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  5d815c:	ee06aa90 	fmsr	s13, sl
  5d8160:	eef87ae6 	fsitos	s15, s13
  5d8164:	eeb48ae7 	fcmpes	s16, s15
  5d8168:	eef1fa10 	fmstat
  5d816c:	e1a07000 	mov	r7, r0
  5d8170:	ba000004 	blt	5d8188 <_ZN7DayTime5SleepEv+0x1e8>
  5d8174:	ed9d7a02 	flds	s14, [sp, #8]
  5d8178:	eef87ac7 	fsitos	s15, s14
  5d817c:	eeb48ae7 	fcmpes	s16, s15
  5d8180:	eef1fa10 	fmstat
  5d8184:	4a000098 	bmi	5d83ec <_ZN7DayTime5SleepEv+0x44c>
  5d8188:	e59f03b8 	ldr	r0, [pc, #952]	; 5d8548 <_ZN7DayTime5SleepEv+0x5a8>
  5d818c:	e08f0000 	add	r0, pc, r0
  5d8190:	eb0cb35c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8194:	e3570017 	cmp	r7, #23	; 0x17
  5d8198:	d1580007 	cmple	r8, r7
  5d819c:	c2688018 	rsbgt	r8, r8, #24	; 0x18
  5d81a0:	ce079a10 	fmsrgt	s14, r9
  5d81a4:	c06a8008 	rsbgt	r8, sl, r8
  5d81a8:	de069a90 	fmsrle	s13, r9
  5d81ac:	c0888007 	addgt	r8, r8, r7
  5d81b0:	d2670018 	rsble	r0, r7, #24	; 0x18
  5d81b4:	cef87ac7 	fsitosgt	s15, s14
  5d81b8:	de070a10 	fmsrle	s14, r0
  5d81bc:	ce078a10 	fmsrgt	s14, r8
  5d81c0:	e7948006 	ldr	r8, [r4, r6]
  5d81c4:	e5983000 	ldr	r3, [r8]
  5d81c8:	def87ae6 	fsitosle	s15, s13
  5d81cc:	ee06ba90 	fmsr	s13, fp
  5d81d0:	e3130001 	tst	r3, #1	; 0x1
  5d81d4:	eeb87ac7 	fsitos	s14, s14
  5d81d8:	ee878a27 	fdivs	s16, s14, s15
  5d81dc:	eef87ae6 	fsitos	s15, s13
  5d81e0:	ee677a88 	fmuls	s15, s15, s16
  5d81e4:	eefd7ae7 	ftosizs	s15, s15
  5d81e8:	ee179a90 	fmrs	r9, s15
  5d81ec:	0a00006e 	beq	5d83ac <_ZN7DayTime5SleepEv+0x40c>
  5d81f0:	e7948005 	ldr	r8, [r4, r5]
  5d81f4:	e089100a 	add	r1, r9, sl
  5d81f8:	e3a0200a 	mov	r2, #10	; 0xa
  5d81fc:	e1a00008 	mov	r0, r8
  5d8200:	ebffe89c 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  5d8204:	eeb77ac8 	fcvtds	d7, s16
  5d8208:	e59f033c 	ldr	r0, [pc, #828]	; 5d854c <_ZN7DayTime5SleepEv+0x5ac>
  5d820c:	e1a01009 	mov	r1, r9
  5d8210:	e08f0000 	add	r0, pc, r0
  5d8214:	ec532b17 	vmov	r2, r3, d7
  5d8218:	eb0cb33a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d821c:	e7946006 	ldr	r6, [r4, r6]
  5d8220:	e5963000 	ldr	r3, [r6]
  5d8224:	e3130001 	tst	r3, #1	; 0x1
  5d8228:	0a000050 	beq	5d8370 <_ZN7DayTime5SleepEv+0x3d0>
  5d822c:	e7940005 	ldr	r0, [r4, r5]
  5d8230:	ebffe8cf 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  5d8234:	e1a01007 	mov	r1, r7
  5d8238:	e1a02000 	mov	r2, r0
  5d823c:	e59f030c 	ldr	r0, [pc, #780]	; 5d8550 <_ZN7DayTime5SleepEv+0x5b0>
  5d8240:	e08f0000 	add	r0, pc, r0
  5d8244:	e28dd014 	add	sp, sp, #20	; 0x14
  5d8248:	ecbd8b02 	vldmia	sp!, {d8}
  5d824c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d8250:	ea0cb32c 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8254:	e1a00007 	mov	r0, r7
  5d8258:	ebf66316 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d825c:	e3500000 	cmp	r0, #0	; 0x0
  5d8260:	0affff5b 	beq	5d7fd4 <_ZN7DayTime5SleepEv+0x34>
  5d8264:	e59f52b0 	ldr	r5, [pc, #688]	; 5d851c <_ZN7DayTime5SleepEv+0x57c>
  5d8268:	e7948005 	ldr	r8, [r4, r5]
  5d826c:	e1a00008 	mov	r0, r8
  5d8270:	ebffe277 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d8274:	e1a00007 	mov	r0, r7
  5d8278:	ebf663bc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d827c:	e59f32d0 	ldr	r3, [pc, #720]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d8280:	e1a00008 	mov	r0, r8
  5d8284:	e7941003 	ldr	r1, [r4, r3]
  5d8288:	e59f32c8 	ldr	r3, [pc, #712]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d828c:	e7942003 	ldr	r2, [r4, r3]
  5d8290:	ebf661e2 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d8294:	e7948005 	ldr	r8, [r4, r5]
  5d8298:	e1a00008 	mov	r0, r8
  5d829c:	ebffe8cd 	bl	5d25d8 <_ZNK7DayTime7getTimeEv>
  5d82a0:	e7947006 	ldr	r7, [r4, r6]
  5d82a4:	e5973000 	ldr	r3, [r7]
  5d82a8:	e3130001 	tst	r3, #1	; 0x1
  5d82ac:	ee080a10 	fmsr	s16, r0
  5d82b0:	1affff50 	bne	5d7ff8 <_ZN7DayTime5SleepEv+0x58>
  5d82b4:	e1a00007 	mov	r0, r7
  5d82b8:	ebf662fe 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d82bc:	e3500000 	cmp	r0, #0	; 0x0
  5d82c0:	0affff4c 	beq	5d7ff8 <_ZN7DayTime5SleepEv+0x58>
  5d82c4:	e1a00008 	mov	r0, r8
  5d82c8:	ebffe261 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d82cc:	e1a00007 	mov	r0, r7
  5d82d0:	ebf663a6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d82d4:	e59f3278 	ldr	r3, [pc, #632]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d82d8:	e1a00008 	mov	r0, r8
  5d82dc:	e7941003 	ldr	r1, [r4, r3]
  5d82e0:	e59f3270 	ldr	r3, [pc, #624]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d82e4:	e7942003 	ldr	r2, [r4, r3]
  5d82e8:	ebf661cc 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d82ec:	eaffff41 	b	5d7ff8 <_ZN7DayTime5SleepEv+0x58>
  5d82f0:	e1a00003 	mov	r0, r3
  5d82f4:	e58d3004 	str	r3, [sp, #4]
  5d82f8:	ebf662ee 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d82fc:	e3500000 	cmp	r0, #0	; 0x0
  5d8300:	0affff92 	beq	5d8150 <_ZN7DayTime5SleepEv+0x1b0>
  5d8304:	e1a00007 	mov	r0, r7
  5d8308:	ebffe251 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d830c:	e59d3004 	ldr	r3, [sp, #4]
  5d8310:	e1a00003 	mov	r0, r3
  5d8314:	ebf66395 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d8318:	e59f3234 	ldr	r3, [pc, #564]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d831c:	e1a00007 	mov	r0, r7
  5d8320:	e7941003 	ldr	r1, [r4, r3]
  5d8324:	e59f322c 	ldr	r3, [pc, #556]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d8328:	e7942003 	ldr	r2, [r4, r3]
  5d832c:	ebf661bb 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d8330:	eaffff86 	b	5d8150 <_ZN7DayTime5SleepEv+0x1b0>
  5d8334:	e1a00008 	mov	r0, r8
  5d8338:	ebf662de 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d833c:	e3500000 	cmp	r0, #0	; 0x0
  5d8340:	0affff39 	beq	5d802c <_ZN7DayTime5SleepEv+0x8c>
  5d8344:	e1a00007 	mov	r0, r7
  5d8348:	ebffe241 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d834c:	e1a00008 	mov	r0, r8
  5d8350:	ebf66386 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d8354:	e59f31f8 	ldr	r3, [pc, #504]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d8358:	e1a00007 	mov	r0, r7
  5d835c:	e7941003 	ldr	r1, [r4, r3]
  5d8360:	e59f31f0 	ldr	r3, [pc, #496]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d8364:	e7942003 	ldr	r2, [r4, r3]
  5d8368:	ebf661ac 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d836c:	eaffff2e 	b	5d802c <_ZN7DayTime5SleepEv+0x8c>
  5d8370:	e1a00006 	mov	r0, r6
  5d8374:	ebf662cf 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d8378:	e3500000 	cmp	r0, #0	; 0x0
  5d837c:	0affffaa 	beq	5d822c <_ZN7DayTime5SleepEv+0x28c>
  5d8380:	e1a00008 	mov	r0, r8
  5d8384:	ebffe232 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d8388:	e1a00006 	mov	r0, r6
  5d838c:	ebf66377 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d8390:	e59f31bc 	ldr	r3, [pc, #444]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d8394:	e1a00008 	mov	r0, r8
  5d8398:	e7941003 	ldr	r1, [r4, r3]
  5d839c:	e59f31b4 	ldr	r3, [pc, #436]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d83a0:	e7942003 	ldr	r2, [r4, r3]
  5d83a4:	ebf6619d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d83a8:	eaffff9f 	b	5d822c <_ZN7DayTime5SleepEv+0x28c>
  5d83ac:	e1a00008 	mov	r0, r8
  5d83b0:	ebf662c0 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d83b4:	e3500000 	cmp	r0, #0	; 0x0
  5d83b8:	0affff8c 	beq	5d81f0 <_ZN7DayTime5SleepEv+0x250>
  5d83bc:	e794b005 	ldr	fp, [r4, r5]
  5d83c0:	e1a0000b 	mov	r0, fp
  5d83c4:	ebffe222 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d83c8:	e1a00008 	mov	r0, r8
  5d83cc:	ebf66367 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d83d0:	e59f317c 	ldr	r3, [pc, #380]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d83d4:	e1a0000b 	mov	r0, fp
  5d83d8:	e7941003 	ldr	r1, [r4, r3]
  5d83dc:	e59f3174 	ldr	r3, [pc, #372]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d83e0:	e7942003 	ldr	r2, [r4, r3]
  5d83e4:	ebf6618d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d83e8:	eaffff80 	b	5d81f0 <_ZN7DayTime5SleepEv+0x250>
  5d83ec:	e59f0168 	ldr	r0, [pc, #360]	; 5d855c <_ZN7DayTime5SleepEv+0x5bc>
  5d83f0:	e06aa007 	rsb	sl, sl, r7
  5d83f4:	e08f0000 	add	r0, pc, r0
  5d83f8:	eb0cb2c2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d83fc:	ee07aa10 	fmsr	s14, sl
  5d8400:	ee06ba90 	fmsr	s13, fp
  5d8404:	eeb87ac7 	fsitos	s14, s14
  5d8408:	e794a006 	ldr	sl, [r4, r6]
  5d840c:	e59a3000 	ldr	r3, [sl]
  5d8410:	e3130001 	tst	r3, #1	; 0x1
  5d8414:	eef87ae6 	fsitos	s15, s13
  5d8418:	ee878a27 	fdivs	s16, s14, s15
  5d841c:	ee079a10 	fmsr	s14, r9
  5d8420:	eef87ac7 	fsitos	s15, s14
  5d8424:	ee677a88 	fmuls	s15, s15, s16
  5d8428:	eefd7ae7 	ftosizs	s15, s15
  5d842c:	ee179a90 	fmrs	r9, s15
  5d8430:	0a000018 	beq	5d8498 <_ZN7DayTime5SleepEv+0x4f8>
  5d8434:	e794a005 	ldr	sl, [r4, r5]
  5d8438:	e0891008 	add	r1, r9, r8
  5d843c:	e3a0200a 	mov	r2, #10	; 0xa
  5d8440:	e1a0000a 	mov	r0, sl
  5d8444:	ebffe80b 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  5d8448:	eeb77ac8 	fcvtds	d7, s16
  5d844c:	e59f010c 	ldr	r0, [pc, #268]	; 5d8560 <_ZN7DayTime5SleepEv+0x5c0>
  5d8450:	e1a01009 	mov	r1, r9
  5d8454:	e08f0000 	add	r0, pc, r0
  5d8458:	ec532b17 	vmov	r2, r3, d7
  5d845c:	eb0cb2a9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8460:	e7946006 	ldr	r6, [r4, r6]
  5d8464:	e5963000 	ldr	r3, [r6]
  5d8468:	e3130001 	tst	r3, #1	; 0x1
  5d846c:	0a000018 	beq	5d84d4 <_ZN7DayTime5SleepEv+0x534>
  5d8470:	e7940005 	ldr	r0, [r4, r5]
  5d8474:	ebffe83e 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  5d8478:	e1a01007 	mov	r1, r7
  5d847c:	e1a02000 	mov	r2, r0
  5d8480:	e59f00dc 	ldr	r0, [pc, #220]	; 5d8564 <_ZN7DayTime5SleepEv+0x5c4>
  5d8484:	e08f0000 	add	r0, pc, r0
  5d8488:	e28dd014 	add	sp, sp, #20	; 0x14
  5d848c:	ecbd8b02 	vldmia	sp!, {d8}
  5d8490:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d8494:	ea0cb29b 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5d8498:	e1a0000a 	mov	r0, sl
  5d849c:	ebf66285 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d84a0:	e3500000 	cmp	r0, #0	; 0x0
  5d84a4:	0affffe2 	beq	5d8434 <_ZN7DayTime5SleepEv+0x494>
  5d84a8:	e59d000c 	ldr	r0, [sp, #12]
  5d84ac:	ebffe1e8 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d84b0:	e1a0000a 	mov	r0, sl
  5d84b4:	ebf6632d 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d84b8:	e59f3094 	ldr	r3, [pc, #148]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d84bc:	e59d000c 	ldr	r0, [sp, #12]
  5d84c0:	e7941003 	ldr	r1, [r4, r3]
  5d84c4:	e59f308c 	ldr	r3, [pc, #140]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d84c8:	e7942003 	ldr	r2, [r4, r3]
  5d84cc:	ebf66153 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d84d0:	eaffffd7 	b	5d8434 <_ZN7DayTime5SleepEv+0x494>
  5d84d4:	e1a00006 	mov	r0, r6
  5d84d8:	ebf66276 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d84dc:	e3500000 	cmp	r0, #0	; 0x0
  5d84e0:	0affffe2 	beq	5d8470 <_ZN7DayTime5SleepEv+0x4d0>
  5d84e4:	e1a0000a 	mov	r0, sl
  5d84e8:	ebffe1d9 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5d84ec:	e1a00006 	mov	r0, r6
  5d84f0:	ebf6631e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d84f4:	e59f3058 	ldr	r3, [pc, #88]	; 5d8554 <_ZN7DayTime5SleepEv+0x5b4>
  5d84f8:	e1a0000a 	mov	r0, sl
  5d84fc:	e7941003 	ldr	r1, [r4, r3]
  5d8500:	e59f3050 	ldr	r3, [pc, #80]	; 5d8558 <_ZN7DayTime5SleepEv+0x5b8>
  5d8504:	e7942003 	ldr	r2, [r4, r3]
  5d8508:	ebf66144 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d850c:	eaffffd7 	b	5d8470 <_ZN7DayTime5SleepEv+0x4d0>
  5d8510:	008ad4ec 	.word	0x008ad4ec
  5d8514:	00002a20 	.word	0x00002a20
  5d8518:	0077aa4c 	.word	0x0077aa4c
  5d851c:	000037d8 	.word	0x000037d8
  5d8520:	0077aa04 	.word	0x0077aa04
  5d8524:	0077a9e0 	.word	0x0077a9e0
  5d8528:	00004a64 	.word	0x00004a64
  5d852c:	000009c8 	.word	0x000009c8
  5d8530:	00002998 	.word	0x00002998
  5d8534:	00002f48 	.word	0x00002f48
  5d8538:	0000379c 	.word	0x0000379c
  5d853c:	00000eec 	.word	0x00000eec
  5d8540:	0077a920 	.word	0x0077a920
  5d8544:	0077a910 	.word	0x0077a910
  5d8548:	0077a910 	.word	0x0077a910
  5d854c:	0077a858 	.word	0x0077a858
  5d8550:	0077a86c 	.word	0x0077a86c
  5d8554:	00003878 	.word	0x00003878
  5d8558:	00001838 	.word	0x00001838
  5d855c:	0077a664 	.word	0x0077a664
  5d8560:	0077a614 	.word	0x0077a614
  5d8564:	0077a5f8 	.word	0x0077a5f8
