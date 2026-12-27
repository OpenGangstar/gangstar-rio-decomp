/* _ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb
 * MiniMap::_calculateXYOffset(glitch::core::vector3d<float> const&, glitch::core::rect<int> const&, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20536
 * Address: 0x00436060  Size: 0x81c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 20536
 * Status: analysis listing
 */

00436060 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>:
  436060:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  436064:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  436068:	e1a04001 	mov	r4, r1
  43606c:	ed91ba23 	flds	s22, [r1, #140]
  436070:	e24dd034 	sub	sp, sp, #52	; 0x34
  436074:	e1a05000 	mov	r5, r0
  436078:	e3a01000 	mov	r1, #0	; 0x0
  43607c:	e59400b4 	ldr	r0, [r4, #180]
  436080:	e1a06002 	mov	r6, r2
  436084:	edd0aa12 	flds	s21, [r0, #72]
  436088:	e5851004 	str	r1, [r5, #4]
  43608c:	e1a0b003 	mov	fp, r3
  436090:	e5851000 	str	r1, [r5]
  436094:	e5dd208c 	ldrb	r2, [sp, #140]
  436098:	e5941030 	ldr	r1, [r4, #48]
  43609c:	e594002c 	ldr	r0, [r4, #44]
  4360a0:	e5dd7088 	ldrb	r7, [sp, #136]
  4360a4:	e58d2004 	str	r2, [sp, #4]
  4360a8:	eb06d453 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4360ac:	e1a03000 	mov	r3, r0
  4360b0:	e594002c 	ldr	r0, [r4, #44]
  4360b4:	e5d31015 	ldrb	r1, [r3, #21]
  4360b8:	e5d33014 	ldrb	r3, [r3, #20]
  4360bc:	e1831401 	orr	r1, r3, r1, lsl #8
  4360c0:	e6bf1071 	sxth	r1, r1
  4360c4:	eb06d453 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4360c8:	e1a0a000 	mov	sl, r0
  4360cc:	e594002c 	ldr	r0, [r4, #44]
  4360d0:	e5da1001 	ldrb	r1, [sl, #1]
  4360d4:	e5da3000 	ldrb	r3, [sl]
  4360d8:	e1831401 	orr	r1, r3, r1, lsl #8
  4360dc:	eb06d452 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  4360e0:	e5da1005 	ldrb	r1, [sl, #5]
  4360e4:	e5da9003 	ldrb	r9, [sl, #3]
  4360e8:	e5dac002 	ldrb	ip, [sl, #2]
  4360ec:	e5daa004 	ldrb	sl, [sl, #4]
  4360f0:	e18c9409 	orr	r9, ip, r9, lsl #8
  4360f4:	e18aa401 	orr	sl, sl, r1, lsl #8
  4360f8:	e6bf9079 	sxth	r9, r9
  4360fc:	e6bfa07a 	sxth	sl, sl
  436100:	e5d03009 	ldrb	r3, [r0, #9]
  436104:	e5d02006 	ldrb	r2, [r0, #6]
  436108:	e5d08007 	ldrb	r8, [r0, #7]
  43610c:	e5d00008 	ldrb	r0, [r0, #8]
  436110:	e1803403 	orr	r3, r0, r3, lsl #8
  436114:	e1828408 	orr	r8, r2, r8, lsl #8
  436118:	e6bf3073 	sxth	r3, r3
  43611c:	e58d3000 	str	r3, [sp]
  436120:	eb032d1f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  436124:	e6bf8078 	sxth	r8, r8
  436128:	e1a01000 	mov	r1, r0
  43612c:	e28d0024 	add	r0, sp, #36	; 0x24
  436130:	eb033008 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  436134:	eb032d1a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  436138:	eb032fe6 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  43613c:	eddd7a0a 	flds	s15, [sp, #40]
  436140:	ed9d7a09 	flds	s14, [sp, #36]
  436144:	ed9f6a8c 	flds	s12, [pc, #560]
  436148:	edd06a01 	flds	s13, [r0, #4]
  43614c:	ee777ae6 	fsubs	s15, s15, s13
  436150:	edd05a00 	flds	s11, [r0]
  436154:	ed8d6a0b 	fsts	s12, [sp, #44]
  436158:	ee676aa7 	fmuls	s13, s15, s15
  43615c:	edcd7a0a 	fsts	s15, [sp, #40]
  436160:	ee377a65 	fsubs	s14, s14, s11
  436164:	ee476a07 	fmacs	s13, s14, s14
  436168:	ed8d7a09 	fsts	s14, [sp, #36]
  43616c:	ee766a86 	fadds	s13, s13, s12
  436170:	eef46a46 	fcmps	s13, s12
  436174:	eeb05a67 	fcpys	s10, s15
  436178:	eef1fa10 	fmstat
  43617c:	eef05a47 	fcpys	s11, s14
  436180:	1a000061 	bne	43630c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2ac>
  436184:	e3570000 	cmp	r7, #0	; 0x0
  436188:	1a000026 	bne	436228 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x1c8>
  43618c:	e5943084 	ldr	r3, [r4, #132]
  436190:	e28d0018 	add	r0, sp, #24	; 0x18
  436194:	ed968a00 	flds	s16, [r6]
  436198:	ed9faa77 	flds	s20, [pc, #476]
  43619c:	e1a01003 	mov	r1, r3
  4361a0:	e5933000 	ldr	r3, [r3]
  4361a4:	e1a0e00f 	mov	lr, pc
  4361a8:	e593f06c 	ldr	pc, [r3, #108]
  4361ac:	e5943084 	ldr	r3, [r4, #132]
  4361b0:	e28d000c 	add	r0, sp, #12	; 0xc
  4361b4:	edd68a01 	flds	s17, [r6, #4]
  4361b8:	e1a01003 	mov	r1, r3
  4361bc:	ed9d9a06 	flds	s18, [sp, #24]
  4361c0:	e5933000 	ldr	r3, [r3]
  4361c4:	ee389a49 	fsubs	s18, s16, s18
  4361c8:	e1a0e00f 	mov	lr, pc
  4361cc:	e593f06c 	ldr	pc, [r3, #108]
  4361d0:	eddd7a04 	flds	s15, [sp, #16]
  4361d4:	ee788ae7 	fsubs	s17, s17, s15
  4361d8:	ee687aa8 	fmuls	s15, s17, s17
  4361dc:	ee497a09 	fmacs	s15, s18, s18
  4361e0:	ee37aa8a 	fadds	s20, s15, s20
  4361e4:	eeb18aca 	fsqrts	s16, s20
  4361e8:	eeb48a48 	fcmps	s16, s16
  4361ec:	eef09a48 	fcpys	s19, s16
  4361f0:	eef1fa10 	fmstat
  4361f4:	1a000038 	bne	4362dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x27c>
  4361f8:	eef59a40 	fcmpzs	s19
  4361fc:	eef1fa10 	fmstat
  436200:	1a000061 	bne	43638c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x32c>
  436204:	e59d3000 	ldr	r3, [sp]
  436208:	e08980c8 	add	r8, r9, r8, asr #1
  43620c:	e5858000 	str	r8, [r5]
  436210:	e08aa0c3 	add	sl, sl, r3, asr #1
  436214:	e585a004 	str	sl, [r5, #4]
  436218:	e1a00005 	mov	r0, r5
  43621c:	e28dd034 	add	sp, sp, #52	; 0x34
  436220:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  436224:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  436228:	edd67a01 	flds	s15, [r6, #4]
  43622c:	ee656a05 	fmuls	s13, s10, s10
  436230:	ed964a00 	flds	s8, [r6]
  436234:	edd64a02 	flds	s9, [r6, #8]
  436238:	ee277aa7 	fmuls	s14, s15, s15
  43623c:	ee456aa5 	fmacs	s13, s11, s11
  436240:	ee047a04 	fmacs	s14, s8, s8
  436244:	ee466a06 	fmacs	s13, s12, s12
  436248:	ee047aa4 	fmacs	s14, s9, s9
  43624c:	ee657a27 	fmuls	s15, s10, s15
  436250:	eef16ae6 	fsqrts	s13, s13
  436254:	eeb17ac7 	fsqrts	s14, s14
  436258:	ee457a84 	fmacs	s15, s11, s8
  43625c:	ee467a24 	fmacs	s15, s12, s9
  436260:	ee267a87 	fmuls	s14, s13, s14
  436264:	eec77a87 	fdivs	s15, s15, s14
  436268:	eeb77a00 	fconsts	s14, #112
  43626c:	eef47ac7 	fcmpes	s15, s14
  436270:	eef1fa10 	fmstat
  436274:	cef07a47 	fcpysgt	s15, s14
  436278:	da00001e 	ble	4362f8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x298>
  43627c:	eeb75ae7 	fcvtds	d5, s15
  436280:	ec510b15 	vmov	r0, r1, d5
  436284:	ebfceb32 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  436288:	eddd7a09 	flds	s15, [sp, #36]
  43628c:	eef57ac0 	fcmpezs	s15
  436290:	eef1fa10 	fmstat
  436294:	ec410b16 	vmov	d6, r0, r1
  436298:	eeb78bc6 	fcvtsd	s16, d6
  43629c:	ceb18a48 	fnegsgt	s16, s16
  4362a0:	eeb58a40 	fcmpzs	s16
  4362a4:	eef1fa10 	fmstat
  4362a8:	0a000025 	beq	436344 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2e4>
  4362ac:	eddf7a30 	flds	s15, [pc, #192]
  4362b0:	eeb48a67 	fcmps	s16, s15
  4362b4:	eef1fa10 	fmstat
  4362b8:	1a0000bd 	bne	4365b4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x554>
  4362bc:	e5943088 	ldr	r3, [r4, #136]
  4362c0:	e0638008 	rsb	r8, r3, r8
  4362c4:	e5858000 	str	r8, [r5]
  4362c8:	e5853004 	str	r3, [r5, #4]
  4362cc:	e0888009 	add	r8, r8, r9
  4362d0:	e083a00a 	add	sl, r3, sl
  4362d4:	e8850500 	stm	r5, {r8, sl}
  4362d8:	eaffffce 	b	436218 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x1b8>
  4362dc:	ee1a0a10 	fmrs	r0, s20
  4362e0:	ebfce950 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4362e4:	ee090a90 	fmsr	s19, r0
  4362e8:	eef59a40 	fcmpzs	s19
  4362ec:	eef1fa10 	fmstat
  4362f0:	0affffc3 	beq	436204 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x1a4>
  4362f4:	ea000024 	b	43638c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x32c>
  4362f8:	eebf7a00 	fconsts	s14, #240
  4362fc:	eef47a47 	fcmps	s15, s14
  436300:	eef1fa10 	fmstat
  436304:	4ef07a47 	fcpysmi	s15, s14
  436308:	eaffffdb 	b	43627c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x21c>
  43630c:	eeb16ae6 	fsqrts	s12, s13
  436310:	eeb46a46 	fcmps	s12, s12
  436314:	eef1fa10 	fmstat
  436318:	1a00000f 	bne	43635c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2fc>
  43631c:	eef76a00 	fconsts	s13, #112
  436320:	eec66a86 	fdivs	s13, s13, s12
  436324:	ed9d6a0b 	flds	s12, [sp, #44]
  436328:	ee665a87 	fmuls	s11, s13, s14
  43632c:	ee266a86 	fmuls	s12, s13, s12
  436330:	edcd5a09 	fsts	s11, [sp, #36]
  436334:	ee265aa7 	fmuls	s10, s13, s15
  436338:	ed8d6a0b 	fsts	s12, [sp, #44]
  43633c:	ed8d5a0a 	fsts	s10, [sp, #40]
  436340:	eaffff8f 	b	436184 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x124>
  436344:	e5943088 	ldr	r3, [r4, #136]
  436348:	e0888fa8 	add	r8, r8, r8, lsr #31
  43634c:	e1a080c8 	asr	r8, r8, #1
  436350:	e5858000 	str	r8, [r5]
  436354:	e5853004 	str	r3, [r5, #4]
  436358:	eaffffdb 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  43635c:	ee160a90 	fmrs	r0, s13
  436360:	ebfce930 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  436364:	ed9d7a09 	flds	s14, [sp, #36]
  436368:	eddd7a0a 	flds	s15, [sp, #40]
  43636c:	ee060a10 	fmsr	s12, r0
  436370:	eaffffe9 	b	43631c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2bc>
  436374:	3f490fdb 	.word	0x3f490fdb
  436378:	248d3132 	.word	0x248d3132
  43637c:	00000000 	.word	0x00000000
  436380:	461c4000 	.word	0x461c4000
  436384:	40490fdb 	.word	0x40490fdb
  436388:	42652ee0 	.word	0x42652ee0
  43638c:	edddca0a 	flds	s25, [sp, #40]
  436390:	ee2cdaac 	fmuls	s26, s25, s25
  436394:	edddba09 	flds	s23, [sp, #36]
  436398:	ed9dca0b 	flds	s24, [sp, #44]
  43639c:	ee0bdaab 	fmacs	s26, s23, s23
  4363a0:	ee0cda0c 	fmacs	s26, s24, s24
  4363a4:	eeb48a48 	fcmps	s16, s16
  4363a8:	eeb1dacd 	fsqrts	s26, s26
  4363ac:	eef1fa10 	fmstat
  4363b0:	0a000002 	beq	4363c0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x360>
  4363b4:	ee1a0a10 	fmrs	r0, s20
  4363b8:	ebfce91a 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4363bc:	ee080a10 	fmsr	s16, r0
  4363c0:	ee687aac 	fmuls	s15, s17, s25
  4363c4:	ed1f7a14 	flds	s14, [pc, #-80]
  4363c8:	ee497a2b 	fmacs	s15, s18, s23
  4363cc:	ee4c7a07 	fmacs	s15, s24, s14
  4363d0:	ee2d7a08 	fmuls	s14, s26, s16
  4363d4:	eec77a87 	fdivs	s15, s15, s14
  4363d8:	eeb77a00 	fconsts	s14, #112
  4363dc:	eef47ac7 	fcmpes	s15, s14
  4363e0:	eef1fa10 	fmstat
  4363e4:	cef07a47 	fcpysgt	s15, s14
  4363e8:	ca000003 	bgt	4363fc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x39c>
  4363ec:	eebf7a00 	fconsts	s14, #240
  4363f0:	eef47a47 	fcmps	s15, s14
  4363f4:	eef1fa10 	fmstat
  4363f8:	4ef07a47 	fcpysmi	s15, s14
  4363fc:	eeb75ae7 	fcvtds	d5, s15
  436400:	ec510b15 	vmov	r0, r1, d5
  436404:	ebfcead2 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  436408:	ed9d6a09 	flds	s12, [sp, #36]
  43640c:	eef05a46 	fcpys	s11, s12
  436410:	ed5f6a28 	flds	s13, [pc, #-160]
  436414:	eddd7a0a 	flds	s15, [sp, #40]
  436418:	ed1f7a29 	flds	s14, [pc, #-164]
  43641c:	e59b3004 	ldr	r3, [fp, #4]
  436420:	e59b2008 	ldr	r2, [fp, #8]
  436424:	ee475aa6 	fmacs	s11, s15, s13
  436428:	ee567a26 	fmscs	s15, s12, s13
  43642c:	eef06a67 	fcpys	s13, s15
  436430:	ee757a87 	fadds	s15, s11, s14
  436434:	ee687aa7 	fmuls	s15, s17, s15
  436438:	ee766a87 	fadds	s13, s13, s14
  43643c:	ee497a26 	fmacs	s15, s18, s13
  436440:	eddd6a0b 	flds	s13, [sp, #44]
  436444:	ee467a87 	fmacs	s15, s13, s14
  436448:	ec410b16 	vmov	d6, r0, r1
  43644c:	e59b100c 	ldr	r1, [fp, #12]
  436450:	e0633001 	rsb	r3, r3, r1
  436454:	eef47ac7 	fcmpes	s15, s14
  436458:	eef67a00 	fconsts	s15, #96
  43645c:	eef1fa10 	fmstat
  436460:	eeb78bc6 	fcvtsd	s16, d6
  436464:	ee063a90 	fmsr	s13, r3
  436468:	e59b3000 	ldr	r3, [fp]
  43646c:	e0633002 	rsb	r3, r3, r2
  436470:	ee073a10 	fmsr	s14, r3
  436474:	eef86ae6 	fsitos	s13, s13
  436478:	ee266aa7 	fmuls	s12, s13, s15
  43647c:	eeb87ac7 	fsitos	s14, s14
  436480:	eeb76ac6 	fcvtds	d6, s12
  436484:	ee277a27 	fmuls	s14, s14, s15
  436488:	ee266b06 	fmuld	d6, d6, d6
  43648c:	eeb77ac7 	fcvtds	d7, s14
  436490:	ee076b07 	fmacd	d6, d7, d7
  436494:	eeb17bc6 	fsqrtd	d7, d6
  436498:	eeca5a8b 	fdivs	s11, s21, s22
  43649c:	eeb47b47 	fcmpd	d7, d7
  4364a0:	ceb18a48 	fnegsgt	s16, s16
  4364a4:	eef1fa10 	fmstat
  4364a8:	ee658aa9 	fmuls	s17, s11, s19
  4364ac:	0a000002 	beq	4364bc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x45c>
  4364b0:	ec510b16 	vmov	r0, r1, d6
  4364b4:	ebfce90b 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4364b8:	ec410b17 	vmov	d7, r0, r1
  4364bc:	eebd7bc7 	ftosizd	s14, d7
  4364c0:	ed5f7a52 	flds	s15, [pc, #-328]
  4364c4:	ee787ae7 	fsubs	s15, s17, s15
  4364c8:	eeb87ac7 	fsitos	s14, s14
  4364cc:	eef47ac7 	fcmpes	s15, s14
  4364d0:	eef1fa10 	fmstat
  4364d4:	5a00002f 	bpl	436598 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x538>
  4364d8:	ed1f7a57 	flds	s14, [pc, #-348]
  4364dc:	ee387a07 	fadds	s14, s16, s14
  4364e0:	ed5f7a58 	flds	s15, [pc, #-352]
  4364e4:	ee276a27 	fmuls	s12, s14, s15
  4364e8:	ed9f7bd8 	vldr	d7, [pc, #864]	; 436850 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x7f0>
  4364ec:	eeb76ac6 	fcvtds	d6, s12
  4364f0:	ee269b07 	fmuld	d9, d6, d7
  4364f4:	ec510b19 	vmov	r0, r1, d9
  4364f8:	ebfce8d3 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4364fc:	ec410b17 	vmov	d7, r0, r1
  436500:	ec510b19 	vmov	r0, r1, d9
  436504:	eeb7abc7 	fcvtsd	s20, d7
  436508:	ebfce87b 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  43650c:	eddf7ad1 	flds	s15, [pc, #836]
  436510:	e59d6000 	ldr	r6, [sp]
  436514:	e0882fa8 	add	r2, r8, r8, lsr #31
  436518:	e0863fa6 	add	r3, r6, r6, lsr #31
  43651c:	ee686a8a 	fmuls	s13, s17, s20
  436520:	ec410b15 	vmov	d5, r0, r1
  436524:	eeb76bc5 	fcvtsd	s12, d5
  436528:	ee287a86 	fmuls	s14, s17, s12
  43652c:	ee466a27 	fmacs	s13, s12, s15
  436530:	ee1a7a27 	fmscs	s14, s20, s15
  436534:	ee766aa7 	fadds	s13, s13, s15
  436538:	ee777a27 	fadds	s15, s14, s15
  43653c:	eefd6ae6 	ftosizs	s13, s13
  436540:	eefd7ae7 	ftosizs	s15, s15
  436544:	ee160a90 	fmrs	r0, s13
  436548:	e08030c3 	add	r3, r0, r3, asr #1
  43654c:	e5853004 	str	r3, [r5, #4]
  436550:	ee171a90 	fmrs	r1, s15
  436554:	e08120c2 	add	r2, r1, r2, asr #1
  436558:	e5852000 	str	r2, [r5]
  43655c:	e5941088 	ldr	r1, [r4, #136]
  436560:	e1520001 	cmp	r2, r1
  436564:	da00000b 	ble	436598 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x538>
  436568:	e0610008 	rsb	r0, r1, r8
  43656c:	e1520000 	cmp	r2, r0
  436570:	aa000008 	bge	436598 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x538>
  436574:	e1530001 	cmp	r3, r1
  436578:	da000006 	ble	436598 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x538>
  43657c:	e0611006 	rsb	r1, r1, r6
  436580:	e1530001 	cmp	r3, r1
  436584:	aa000003 	bge	436598 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x538>
  436588:	e0822009 	add	r2, r2, r9
  43658c:	e083300a 	add	r3, r3, sl
  436590:	e885000c 	stm	r5, {r2, r3}
  436594:	eaffff1f 	b	436218 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x1b8>
  436598:	e59d2004 	ldr	r2, [sp, #4]
  43659c:	e3520000 	cmp	r2, #0	; 0x0
  4365a0:	13e03000 	mvnne	r3, #0	; 0x0
  4365a4:	15853004 	strne	r3, [r5, #4]
  4365a8:	15853000 	strne	r3, [r5]
  4365ac:	0affff3b 	beq	4362a0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x240>
  4365b0:	eaffff18 	b	436218 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x1b8>
  4365b4:	eddf7aa8 	flds	s15, [pc, #672]
  4365b8:	eeb48a67 	fcmps	s16, s15
  4365bc:	eef1fa10 	fmstat
  4365c0:	0a00000b 	beq	4365f4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x594>
  4365c4:	eddf7aa5 	flds	s15, [pc, #660]
  4365c8:	eeb48a67 	fcmps	s16, s15
  4365cc:	eef1fa10 	fmstat
  4365d0:	1a00000f 	bne	436614 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5b4>
  4365d4:	e5943088 	ldr	r3, [r4, #136]
  4365d8:	e59d1000 	ldr	r1, [sp]
  4365dc:	e0638008 	rsb	r8, r3, r8
  4365e0:	e5858000 	str	r8, [r5]
  4365e4:	e0632001 	rsb	r2, r3, r1
  4365e8:	e5852004 	str	r2, [r5, #4]
  4365ec:	e1a03002 	mov	r3, r2
  4365f0:	eaffff35 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  4365f4:	e59d0000 	ldr	r0, [sp]
  4365f8:	e5942088 	ldr	r2, [r4, #136]
  4365fc:	e0803fa0 	add	r3, r0, r0, lsr #31
  436600:	e0628008 	rsb	r8, r2, r8
  436604:	e5858000 	str	r8, [r5]
  436608:	e1a030c3 	asr	r3, r3, #1
  43660c:	e5853004 	str	r3, [r5, #4]
  436610:	eaffff2d 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  436614:	eddf7a92 	flds	s15, [pc, #584]
  436618:	eeb48a67 	fcmps	s16, s15
  43661c:	eef1fa10 	fmstat
  436620:	0a00000d 	beq	43665c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5fc>
  436624:	eddf7a8f 	flds	s15, [pc, #572]
  436628:	eeb48a67 	fcmps	s16, s15
  43662c:	eef1fa10 	fmstat
  436630:	0a000009 	beq	43665c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5fc>
  436634:	eddf7a8c 	flds	s15, [pc, #560]
  436638:	eeb48a67 	fcmps	s16, s15
  43663c:	eef1fa10 	fmstat
  436640:	1a00000d 	bne	43667c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x61c>
  436644:	e5948088 	ldr	r8, [r4, #136]
  436648:	e59d6000 	ldr	r6, [sp]
  43664c:	e5858000 	str	r8, [r5]
  436650:	e0683006 	rsb	r3, r8, r6
  436654:	e5853004 	str	r3, [r5, #4]
  436658:	eaffff1b 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  43665c:	e5943088 	ldr	r3, [r4, #136]
  436660:	e0888fa8 	add	r8, r8, r8, lsr #31
  436664:	e59d2000 	ldr	r2, [sp]
  436668:	e1a080c8 	asr	r8, r8, #1
  43666c:	e5858000 	str	r8, [r5]
  436670:	e0633002 	rsb	r3, r3, r2
  436674:	e5853004 	str	r3, [r5, #4]
  436678:	eaffff13 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  43667c:	eddf7a7b 	flds	s15, [pc, #492]
  436680:	eeb48a67 	fcmps	s16, s15
  436684:	eef1fa10 	fmstat
  436688:	1a000006 	bne	4366a8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x648>
  43668c:	e59dc000 	ldr	ip, [sp]
  436690:	e5948088 	ldr	r8, [r4, #136]
  436694:	e08c3fac 	add	r3, ip, ip, lsr #31
  436698:	e5858000 	str	r8, [r5]
  43669c:	e1a030c3 	asr	r3, r3, #1
  4366a0:	e5853004 	str	r3, [r5, #4]
  4366a4:	eaffff08 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  4366a8:	eddf7a71 	flds	s15, [pc, #452]
  4366ac:	eeb48a67 	fcmps	s16, s15
  4366b0:	eef1fa10 	fmstat
  4366b4:	1a000004 	bne	4366cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x66c>
  4366b8:	e5948088 	ldr	r8, [r4, #136]
  4366bc:	e1a03008 	mov	r3, r8
  4366c0:	e5858000 	str	r8, [r5]
  4366c4:	e5858004 	str	r8, [r5, #4]
  4366c8:	eafffeff 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  4366cc:	eeb48ae7 	fcmpes	s16, s15
  4366d0:	eef1fa10 	fmstat
  4366d4:	da000013 	ble	436728 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x6c8>
  4366d8:	eddf7a66 	flds	s15, [pc, #408]
  4366dc:	eeb48ae7 	fcmpes	s16, s15
  4366e0:	eef1fa10 	fmstat
  4366e4:	5a00000f 	bpl	436728 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x6c8>
  4366e8:	ee787a27 	fadds	s15, s16, s15
  4366ec:	ed9f7a5a 	flds	s14, [pc, #360]
  4366f0:	e5943088 	ldr	r3, [r4, #136]
  4366f4:	e3e02001 	mvn	r2, #1	; 0x1
  4366f8:	ee053a10 	fmsr	s10, r3
  4366fc:	e0228392 	mla	r2, r2, r3, r8
  436700:	ee062a90 	fmsr	s13, r2
  436704:	e5853004 	str	r3, [r5, #4]
  436708:	ee877a87 	fdivs	s14, s15, s14
  43670c:	eef86ae6 	fsitos	s13, s13
  436710:	eef87ac5 	fsitos	s15, s10
  436714:	ee467a87 	fmacs	s15, s13, s14
  436718:	eefd7ae7 	ftosizs	s15, s15
  43671c:	ee178a90 	fmrs	r8, s15
  436720:	edc57a00 	fsts	s15, [r5]
  436724:	eafffee8 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  436728:	eddf7a52 	flds	s15, [pc, #328]
  43672c:	eeb48ae7 	fcmpes	s16, s15
  436730:	eef1fa10 	fmstat
  436734:	da000015 	ble	436790 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x730>
  436738:	ed9f7a48 	flds	s14, [pc, #288]
  43673c:	eeb48ac7 	fcmpes	s16, s14
  436740:	eef1fa10 	fmstat
  436744:	5a000011 	bpl	436790 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x730>
  436748:	ee787a67 	fsubs	s15, s16, s15
  43674c:	ed9f7a42 	flds	s14, [pc, #264]
  436750:	e5943088 	ldr	r3, [r4, #136]
  436754:	e3e02001 	mvn	r2, #1	; 0x1
  436758:	ee053a10 	fmsr	s10, r3
  43675c:	e0638008 	rsb	r8, r3, r8
  436760:	e5858000 	str	r8, [r5]
  436764:	e59d0000 	ldr	r0, [sp]
  436768:	e0200392 	mla	r0, r2, r3, r0
  43676c:	ee060a90 	fmsr	s13, r0
  436770:	ee877a87 	fdivs	s14, s15, s14
  436774:	eef86ae6 	fsitos	s13, s13
  436778:	eef87ac5 	fsitos	s15, s10
  43677c:	ee467a87 	fmacs	s15, s13, s14
  436780:	eefd7ae7 	ftosizs	s15, s15
  436784:	edc57a01 	fsts	s15, [r5, #4]
  436788:	ee173a90 	fmrs	r3, s15
  43678c:	eafffece 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  436790:	eddf7a32 	flds	s15, [pc, #200]
  436794:	eeb48ae7 	fcmpes	s16, s15
  436798:	eef1fa10 	fmstat
  43679c:	ca000010 	bgt	4367e4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x784>
  4367a0:	eddf7a31 	flds	s15, [pc, #196]
  4367a4:	eeb48ae7 	fcmpes	s16, s15
  4367a8:	eef1fa10 	fmstat
  4367ac:	4a00000c 	bmi	4367e4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x784>
  4367b0:	eddf7a2f 	flds	s15, [pc, #188]
  4367b4:	ee378ac8 	fsubs	s16, s15, s16
  4367b8:	e5948088 	ldr	r8, [r4, #136]
  4367bc:	e3e03001 	mvn	r3, #1	; 0x1
  4367c0:	e59d0000 	ldr	r0, [sp]
  4367c4:	eddf7a24 	flds	s15, [pc, #144]
  4367c8:	ee058a10 	fmsr	s10, r8
  4367cc:	e5858000 	str	r8, [r5]
  4367d0:	e0200893 	mla	r0, r3, r8, r0
  4367d4:	ee060a90 	fmsr	s13, r0
  4367d8:	ee887a27 	fdivs	s14, s16, s15
  4367dc:	eef86ae6 	fsitos	s13, s13
  4367e0:	eaffffe4 	b	436778 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x718>
  4367e4:	eeb58ac0 	fcmpezs	s16
  4367e8:	e5943088 	ldr	r3, [r4, #136]
  4367ec:	e59d0000 	ldr	r0, [sp]
  4367f0:	ee053a10 	fmsr	s10, r3
  4367f4:	e0632000 	rsb	r2, r3, r0
  4367f8:	e5852004 	str	r2, [r5, #4]
  4367fc:	eef1fa10 	fmstat
  436800:	5ddf7a17 	fldspl	s15, [pc, #92]
  436804:	5e388a67 	fsubspl	s16, s16, s15
  436808:	5ddf7a1a 	fldspl	s15, [pc, #104]
  43680c:	4ddf7a16 	fldsmi	s15, [pc, #88]
  436810:	e3e02001 	mvn	r2, #1	; 0x1
  436814:	e0228392 	mla	r2, r2, r3, r8
  436818:	ee062a90 	fmsr	s13, r2
  43681c:	e5953004 	ldr	r3, [r5, #4]
  436820:	5e388a67 	fsubspl	s16, s16, s15
  436824:	4e378ac8 	fsubsmi	s16, s15, s16
  436828:	eddf7a0b 	flds	s15, [pc, #44]
  43682c:	5eb18a48 	fnegspl	s16, s16
  436830:	ee887a27 	fdivs	s14, s16, s15
  436834:	eef86ae6 	fsitos	s13, s13
  436838:	eef87ac5 	fsitos	s15, s10
  43683c:	ee467a87 	fmacs	s15, s13, s14
  436840:	eefd7ae7 	ftosizs	s15, s15
  436844:	ee178a90 	fmrs	r8, s15
  436848:	edc57a00 	fsts	s15, [r5]
  43684c:	eafffe9e 	b	4362cc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x26c>
  436850:	a2529d39 	.word	0xa2529d39
  436854:	3f91df46 	.word	0x3f91df46
  436858:	00000000 	.word	0x00000000
  43685c:	3fc90fdb 	.word	0x3fc90fdb
  436860:	4016cbe4 	.word	0x4016cbe4
  436864:	40490fdb 	.word	0x40490fdb
  436868:	c0490fdb 	.word	0xc0490fdb
  43686c:	c016cbe4 	.word	0xc016cbe4
  436870:	bfc90fdb 	.word	0xbfc90fdb
  436874:	bf490fdb 	.word	0xbf490fdb
  436878:	3f490fdb 	.word	0x3f490fdb
