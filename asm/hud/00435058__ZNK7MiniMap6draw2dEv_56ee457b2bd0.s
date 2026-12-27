/* _ZNK7MiniMap6draw2dEv
 * MiniMap::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22795
 * Address: 0x00435058  Size: 0x1008
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 22795
 * Status: analysis listing
 */

00435058 <_ZNK7MiniMap6draw2dEv>:
  435058:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43505c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  435060:	e59f83f4 	ldr	r8, [pc, #1012]	; 43545c <_ZNK7MiniMap6draw2dEv+0x404>
  435064:	e59f53f4 	ldr	r5, [pc, #1012]	; 435460 <_ZNK7MiniMap6draw2dEv+0x408>
  435068:	e24dd0e4 	sub	sp, sp, #228	; 0xe4
  43506c:	e08f8008 	add	r8, pc, r8
  435070:	e1a06000 	mov	r6, r0
  435074:	e3a03000 	mov	r3, #0	; 0x0
  435078:	e58d30d8 	str	r3, [sp, #216]
  43507c:	e7984005 	ldr	r4, [r8, r5]
  435080:	e58d30dc 	str	r3, [sp, #220]
  435084:	e5940000 	ldr	r0, [r4]
  435088:	ebfdaa40 	bl	39f990 <_ZNK11Application16IsSecondScreenOnEv>
  43508c:	e3500000 	cmp	r0, #0	; 0x0
  435090:	0ef78a00 	fconstseq	s17, #112
  435094:	0eb09a68 	fcpyseq	s18, s17
  435098:	1a00027e 	bne	435a98 <_ZNK7MiniMap6draw2dEv+0xa40>
  43509c:	e5963084 	ldr	r3, [r6, #132]
  4350a0:	e3530000 	cmp	r3, #0	; 0x0
  4350a4:	0a000278 	beq	435a8c <_ZNK7MiniMap6draw2dEv+0xa34>
  4350a8:	e5962024 	ldr	r2, [r6, #36]
  4350ac:	e3120001 	tst	r2, #1	; 0x1
  4350b0:	0a000275 	beq	435a8c <_ZNK7MiniMap6draw2dEv+0xa34>
  4350b4:	e59620b4 	ldr	r2, [r6, #180]
  4350b8:	e3520000 	cmp	r2, #0	; 0x0
  4350bc:	0a000272 	beq	435a8c <_ZNK7MiniMap6draw2dEv+0xa34>
  4350c0:	e5932024 	ldr	r2, [r3, #36]
  4350c4:	e3520000 	cmp	r2, #0	; 0x0
  4350c8:	0a00026f 	beq	435a8c <_ZNK7MiniMap6draw2dEv+0xa34>
  4350cc:	e1a01003 	mov	r1, r3
  4350d0:	e28d00b4 	add	r0, sp, #180	; 0xb4
  4350d4:	e5933000 	ldr	r3, [r3]
  4350d8:	eef7aa00 	fconsts	s21, #112
  4350dc:	e1a0e00f 	mov	lr, pc
  4350e0:	e593f06c 	ldr	pc, [r3, #108]
  4350e4:	e5963084 	ldr	r3, [r6, #132]
  4350e8:	e28d00a8 	add	r0, sp, #168	; 0xa8
  4350ec:	ed9d8a2d 	flds	s16, [sp, #180]
  4350f0:	e1a01003 	mov	r1, r3
  4350f4:	e5933000 	ldr	r3, [r3]
  4350f8:	e1a0e00f 	mov	lr, pc
  4350fc:	e593f06c 	ldr	pc, [r3, #108]
  435100:	e59640b4 	ldr	r4, [r6, #180]
  435104:	eddd5a2b 	flds	s11, [sp, #172]
  435108:	ed947a0d 	flds	s14, [r4, #52]
  43510c:	ed946a0f 	flds	s12, [r4, #60]
  435110:	edd47a0c 	flds	s15, [r4, #48]
  435114:	edd46a0e 	flds	s13, [r4, #56]
  435118:	e5943000 	ldr	r3, [r4]
  43511c:	ee366a47 	fsubs	s12, s12, s14
  435120:	e3530000 	cmp	r3, #0	; 0x0
  435124:	ee357ac7 	fsubs	s14, s11, s14
  435128:	ee877a06 	fdivs	s14, s14, s12
  43512c:	ee766ae7 	fsubs	s13, s13, s15
  435130:	ee787a67 	fsubs	s15, s16, s15
  435134:	ee7aaac7 	fsubs	s21, s21, s14
  435138:	ee87aaa6 	fdivs	s20, s15, s13
  43513c:	0a000306 	beq	435d5c <_ZNK7MiniMap6draw2dEv+0xd04>
  435140:	ed937a07 	flds	s14, [r3, #28]
  435144:	edd37a06 	flds	s15, [r3, #24]
  435148:	eeb87ac7 	fsitos	s14, s14
  43514c:	eef87ae7 	fsitos	s15, s15
  435150:	ee6a9a87 	fmuls	s19, s21, s14
  435154:	ee2a8a27 	fmuls	s16, s20, s15
  435158:	ee897a89 	fdivs	s14, s19, s18
  43515c:	eec87a28 	fdivs	s15, s16, s17
  435160:	eebd7ac7 	ftosizs	s14, s14
  435164:	eefd7ae7 	ftosizs	s15, s15
  435168:	ee179a10 	fmrs	r9, s14
  43516c:	ee177a90 	fmrs	r7, s15
  435170:	eb03310b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  435174:	e1a01000 	mov	r1, r0
  435178:	e28d009c 	add	r0, sp, #156	; 0x9c
  43517c:	eb0333f5 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  435180:	eb033107 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  435184:	eb0333d3 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  435188:	eddd7a28 	flds	s15, [sp, #160]
  43518c:	ed9d7a27 	flds	s14, [sp, #156]
  435190:	ed9f6ab9 	flds	s12, [pc, #740]
  435194:	edd06a01 	flds	s13, [r0, #4]
  435198:	ee777ae6 	fsubs	s15, s15, s13
  43519c:	ed905a00 	flds	s10, [r0]
  4351a0:	ed8d6a29 	fsts	s12, [sp, #164]
  4351a4:	ee676aa7 	fmuls	s13, s15, s15
  4351a8:	edcd7a28 	fsts	s15, [sp, #160]
  4351ac:	ee377a45 	fsubs	s14, s14, s10
  4351b0:	ee476a07 	fmacs	s13, s14, s14
  4351b4:	ed8d7a27 	fsts	s14, [sp, #156]
  4351b8:	ee766a86 	fadds	s13, s13, s12
  4351bc:	eef46a46 	fcmps	s13, s12
  4351c0:	eef05a67 	fcpys	s11, s15
  4351c4:	eef1fa10 	fmstat
  4351c8:	eeb05a47 	fcpys	s10, s14
  4351cc:	1a0002b2 	bne	435c9c <_ZNK7MiniMap6draw2dEv+0xc44>
  4351d0:	eef07a65 	fcpys	s15, s11
  4351d4:	ed9f7aa8 	flds	s14, [pc, #672]
  4351d8:	ee457a07 	fmacs	s15, s10, s14
  4351dc:	ee467a07 	fmacs	s15, s12, s14
  4351e0:	eeb77a00 	fconsts	s14, #112
  4351e4:	eef47ac7 	fcmpes	s15, s14
  4351e8:	eef1fa10 	fmstat
  4351ec:	cef07a47 	fcpysgt	s15, s14
  4351f0:	da000235 	ble	435acc <_ZNK7MiniMap6draw2dEv+0xa74>
  4351f4:	eeb76ae7 	fcvtds	d6, s15
  4351f8:	ec510b16 	vmov	r0, r1, d6
  4351fc:	ebfcef54 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  435200:	eddd7a27 	flds	s15, [sp, #156]
  435204:	eef57ac0 	fcmpezs	s15
  435208:	e59630b4 	ldr	r3, [r6, #180]
  43520c:	eef1fa10 	fmstat
  435210:	ec410b16 	vmov	d6, r0, r1
  435214:	eef77bc6 	fcvtsd	s15, d6
  435218:	def17a67 	fnegsle	s15, s15
  43521c:	edc37a01 	fsts	s15, [r3, #4]
  435220:	e59630b4 	ldr	r3, [r6, #180]
  435224:	edc3aa05 	fsts	s21, [r3, #20]
  435228:	ed83aa04 	fsts	s20, [r3, #16]
  43522c:	edd67a23 	flds	s15, [r6, #140]
  435230:	e59630b4 	ldr	r3, [r6, #180]
  435234:	edc37a02 	fsts	s15, [r3, #8]
  435238:	e5961030 	ldr	r1, [r6, #48]
  43523c:	e596002c 	ldr	r0, [r6, #44]
  435240:	eb06d7ed 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  435244:	e1a03000 	mov	r3, r0
  435248:	e596002c 	ldr	r0, [r6, #44]
  43524c:	e5d31015 	ldrb	r1, [r3, #21]
  435250:	e5d33014 	ldrb	r3, [r3, #20]
  435254:	e1831401 	orr	r1, r3, r1, lsl #8
  435258:	e6bf1071 	sxth	r1, r1
  43525c:	eb06d7ed 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  435260:	e1a04000 	mov	r4, r0
  435264:	e596002c 	ldr	r0, [r6, #44]
  435268:	e5d41001 	ldrb	r1, [r4, #1]
  43526c:	e5d43000 	ldrb	r3, [r4]
  435270:	e1831401 	orr	r1, r3, r1, lsl #8
  435274:	eb06d7ec 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  435278:	ed967a22 	flds	s14, [r6, #136]
  43527c:	eeb87ac7 	fsitos	s14, s14
  435280:	e596302c 	ldr	r3, [r6, #44]
  435284:	edd37a02 	flds	s15, [r3, #8]
  435288:	e5d4c005 	ldrb	ip, [r4, #5]
  43528c:	e5d4e003 	ldrb	lr, [r4, #3]
  435290:	e5d42002 	ldrb	r2, [r4, #2]
  435294:	e182240e 	orr	r2, r2, lr, lsl #8
  435298:	e59de0d8 	ldr	lr, [sp, #216]
  43529c:	ee677a27 	fmuls	s15, s14, s15
  4352a0:	e6bf2072 	sxth	r2, r2
  4352a4:	eefd7ae7 	ftosizs	s15, s15
  4352a8:	e5d0a009 	ldrb	sl, [r0, #9]
  4352ac:	e5d0b007 	ldrb	fp, [r0, #7]
  4352b0:	e5d03006 	ldrb	r3, [r0, #6]
  4352b4:	e5d01008 	ldrb	r1, [r0, #8]
  4352b8:	e183040b 	orr	r0, r3, fp, lsl #8
  4352bc:	e5d43004 	ldrb	r3, [r4, #4]
  4352c0:	e181140a 	orr	r1, r1, sl, lsl #8
  4352c4:	e58d2024 	str	r2, [sp, #36]
  4352c8:	e183340c 	orr	r3, r3, ip, lsl #8
  4352cc:	e6bf0070 	sxth	r0, r0
  4352d0:	e6bf1071 	sxth	r1, r1
  4352d4:	e58d0014 	str	r0, [sp, #20]
  4352d8:	e58d1018 	str	r1, [sp, #24]
  4352dc:	e6bf3073 	sxth	r3, r3
  4352e0:	e59d4014 	ldr	r4, [sp, #20]
  4352e4:	e04910c1 	sub	r1, r9, r1, asr #1
  4352e8:	e59dc0dc 	ldr	ip, [sp, #220]
  4352ec:	e083e00e 	add	lr, r3, lr
  4352f0:	e59db018 	ldr	fp, [sp, #24]
  4352f4:	e04700c0 	sub	r0, r7, r0, asr #1
  4352f8:	e58d3028 	str	r3, [sp, #40]
  4352fc:	e082c00c 	add	ip, r2, ip
  435300:	ee173a90 	fmrs	r3, s15
  435304:	e063a004 	rsb	sl, r3, r4
  435308:	e063400b 	rsb	r4, r3, fp
  43530c:	e08ee003 	add	lr, lr, r3
  435310:	e0844001 	add	r4, r4, r1
  435314:	e08cc003 	add	ip, ip, r3
  435318:	ee07ea90 	fmsr	s15, lr
  43531c:	ee07ca10 	fmsr	s14, ip
  435320:	e08aa000 	add	sl, sl, r0
  435324:	ee064a90 	fmsr	s13, r4
  435328:	e0800003 	add	r0, r0, r3
  43532c:	ee06aa10 	fmsr	s12, sl
  435330:	e0813003 	add	r3, r1, r3
  435334:	ee050a10 	fmsr	s10, r0
  435338:	ee053a90 	fmsr	s11, r3
  43533c:	eeb86ac6 	fsitos	s12, s12
  435340:	e59620b4 	ldr	r2, [r6, #180]
  435344:	eeb85ac5 	fsitos	s10, s10
  435348:	eef85ae5 	fsitos	s11, s11
  43534c:	eef86ae6 	fsitos	s13, s13
  435350:	eeb87ac7 	fsitos	s14, s14
  435354:	eef87ae7 	fsitos	s15, s15
  435358:	ee255a28 	fmuls	s10, s10, s17
  43535c:	ee655a89 	fmuls	s11, s11, s18
  435360:	ee266a28 	fmuls	s12, s12, s17
  435364:	ee666a89 	fmuls	s13, s13, s18
  435368:	ee277a28 	fmuls	s14, s14, s17
  43536c:	ee677a89 	fmuls	s15, s15, s18
  435370:	eebd5ac5 	ftosizs	s10, s10
  435374:	eefd5ae5 	ftosizs	s11, s11
  435378:	ed8d5a11 	fsts	s10, [sp, #68]
  43537c:	eebd6ac6 	ftosizs	s12, s12
  435380:	edcd5a12 	fsts	s11, [sp, #72]
  435384:	eefd6ae6 	ftosizs	s13, s13
  435388:	ed8d6a13 	fsts	s12, [sp, #76]
  43538c:	eebd7ac7 	ftosizs	s14, s14
  435390:	edcd6a14 	fsts	s13, [sp, #80]
  435394:	eefd7ae7 	ftosizs	s15, s15
  435398:	ed827a06 	fsts	s14, [r2, #24]
  43539c:	edc27a07 	fsts	s15, [r2, #28]
  4353a0:	e59630b4 	ldr	r3, [r6, #180]
  4353a4:	e59d2044 	ldr	r2, [sp, #68]
  4353a8:	e5832020 	str	r2, [r3, #32]
  4353ac:	e59d2048 	ldr	r2, [sp, #72]
  4353b0:	e5832024 	str	r2, [r3, #36]
  4353b4:	e59d204c 	ldr	r2, [sp, #76]
  4353b8:	e5832028 	str	r2, [r3, #40]
  4353bc:	e59d2050 	ldr	r2, [sp, #80]
  4353c0:	e583202c 	str	r2, [r3, #44]
  4353c4:	e59600b4 	ldr	r0, [r6, #180]
  4353c8:	ebfff9b6 	bl	433aa8 <_ZN3Map4drawEv>
  4353cc:	ebffefbc 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  4353d0:	e1a04000 	mov	r4, r0
  4353d4:	e5900000 	ldr	r0, [r0]
  4353d8:	ebffec96 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  4353dc:	e3500000 	cmp	r0, #0	; 0x0
  4353e0:	0a000240 	beq	435ce8 <_ZNK7MiniMap6draw2dEv+0xc90>
  4353e4:	eb03306e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4353e8:	e28da090 	add	sl, sp, #144	; 0x90
  4353ec:	ed9faa22 	flds	s20, [pc, #136]
  4353f0:	e1a01000 	mov	r1, r0
  4353f4:	e1a0000a 	mov	r0, sl
  4353f8:	eb033356 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  4353fc:	eb033068 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  435400:	eb033334 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  435404:	eddd6a24 	flds	s13, [sp, #144]
  435408:	edd07a01 	flds	s15, [r0, #4]
  43540c:	ed907a00 	flds	s14, [r0]
  435410:	ee367ac7 	fsubs	s14, s13, s14
  435414:	eddd6a25 	flds	s13, [sp, #148]
  435418:	e1a0000a 	mov	r0, sl
  43541c:	ed8daa26 	fsts	s20, [sp, #152]
  435420:	ee767ae7 	fsubs	s15, s13, s15
  435424:	ed8d7a24 	fsts	s14, [sp, #144]
  435428:	edcd7a25 	fsts	s15, [sp, #148]
  43542c:	ebfefce9 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  435430:	eddd6a24 	flds	s13, [sp, #144]
  435434:	eddd7a25 	flds	s15, [sp, #148]
  435438:	ee467a8a 	fmacs	s15, s13, s20
  43543c:	eddd6a26 	flds	s13, [sp, #152]
  435440:	ee467a8a 	fmacs	s15, s13, s20
  435444:	eeb77a00 	fconsts	s14, #112
  435448:	eef47ac7 	fcmpes	s15, s14
  43544c:	eef1fa10 	fmstat
  435450:	cef07a47 	fcpysgt	s15, s14
  435454:	da0001a1 	ble	435ae0 <_ZNK7MiniMap6draw2dEv+0xa88>
  435458:	ea000008 	b	435480 <_ZNK7MiniMap6draw2dEv+0x428>
  43545c:	00a50438 	.word	0x00a50438
  435460:	000047e0 	.word	0x000047e0
  435464:	00003748 	.word	0x00003748
  435468:	00003ca8 	.word	0x00003ca8
  43546c:	00002c54 	.word	0x00002c54
  435470:	008f483c 	.word	0x008f483c
  435474:	008f482c 	.word	0x008f482c
  435478:	00003600 	.word	0x00003600
  43547c:	00000000 	.word	0x00000000
  435480:	eeb76ae7 	fcvtds	d6, s15
  435484:	e2677000 	rsb	r7, r7, #0	; 0x0
  435488:	e2699000 	rsb	r9, r9, #0	; 0x0
  43548c:	ec510b16 	vmov	r0, r1, d6
  435490:	ebfceeaf 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  435494:	eddd7a24 	flds	s15, [sp, #144]
  435498:	eef57ac0 	fcmpezs	s15
  43549c:	e5963084 	ldr	r3, [r6, #132]
  4354a0:	eef1fa10 	fmstat
  4354a4:	ec410b17 	vmov	d7, r0, r1
  4354a8:	eef7bbc7 	fcvtsd	s23, d7
  4354ac:	e1a01003 	mov	r1, r3
  4354b0:	e28d0084 	add	r0, sp, #132	; 0x84
  4354b4:	e5933000 	ldr	r3, [r3]
  4354b8:	def1ba6b 	fnegsle	s23, s23
  4354bc:	e1a0e00f 	mov	lr, pc
  4354c0:	e593f06c 	ldr	pc, [r3, #108]
  4354c4:	edd65a23 	flds	s11, [r6, #140]
  4354c8:	e59d1014 	ldr	r1, [sp, #20]
  4354cc:	e59d3018 	ldr	r3, [sp, #24]
  4354d0:	ee077a10 	fmsr	s14, r7
  4354d4:	e59db024 	ldr	fp, [sp, #36]
  4354d8:	ee079a90 	fmsr	s15, r9
  4354dc:	eeb75a00 	fconsts	s10, #112
  4354e0:	e0810fa1 	add	r0, r1, r1, lsr #31
  4354e4:	e0832fa3 	add	r2, r3, r3, lsr #31
  4354e8:	e59d10dc 	ldr	r1, [sp, #220]
  4354ec:	e59d30d8 	ldr	r3, [sp, #216]
  4354f0:	e59dc028 	ldr	ip, [sp, #40]
  4354f4:	e08b1001 	add	r1, fp, r1
  4354f8:	e08100c0 	add	r0, r1, r0, asr #1
  4354fc:	ee060a10 	fmsr	s12, r0
  435500:	e08c3003 	add	r3, ip, r3
  435504:	e08320c2 	add	r2, r3, r2, asr #1
  435508:	ee062a90 	fmsr	s13, r2
  43550c:	e7983005 	ldr	r3, [r8, r5]
  435510:	ee85aa25 	fdivs	s20, s10, s11
  435514:	e5930000 	ldr	r0, [r3]
  435518:	eeb86ac6 	fsitos	s12, s12
  43551c:	eef86ae6 	fsitos	s13, s13
  435520:	eeb87ac7 	fsitos	s14, s14
  435524:	eef87ae7 	fsitos	s15, s15
  435528:	ee2a7a07 	fmuls	s14, s20, s14
  43552c:	ee66aa28 	fmuls	s21, s12, s17
  435530:	ee6a7a27 	fmuls	s15, s20, s15
  435534:	ee26ba89 	fmuls	s22, s13, s18
  435538:	ee47aa28 	fmacs	s21, s14, s17
  43553c:	ee07ba89 	fmacs	s22, s15, s18
  435540:	ebfda918 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  435544:	e3500000 	cmp	r0, #0	; 0x0
  435548:	1a000218 	bne	435db0 <_ZNK7MiniMap6draw2dEv+0xd58>
  43554c:	e5963088 	ldr	r3, [r6, #136]
  435550:	e59dc028 	ldr	ip, [sp, #40]
  435554:	e59d20d8 	ldr	r2, [sp, #216]
  435558:	e063100c 	rsb	r1, r3, ip
  43555c:	e59de018 	ldr	lr, [sp, #24]
  435560:	e0811002 	add	r1, r1, r2
  435564:	e0822003 	add	r2, r2, r3
  435568:	e081e00e 	add	lr, r1, lr
  43556c:	e082c00c 	add	ip, r2, ip
  435570:	ee07ea90 	fmsr	s15, lr
  435574:	ee07ca10 	fmsr	s14, ip
  435578:	eef87ae7 	fsitos	s15, s15
  43557c:	eeb87ac7 	fsitos	s14, s14
  435580:	ee677a89 	fmuls	s15, s15, s18
  435584:	ee277a09 	fmuls	s14, s14, s18
  435588:	eefd7ae7 	ftosizs	s15, s15
  43558c:	eebd7ac7 	ftosizs	s14, s14
  435590:	ee171a90 	fmrs	r1, s15
  435594:	ee175a10 	fmrs	r5, s14
  435598:	e59db024 	ldr	fp, [sp, #36]
  43559c:	eef1ba6b 	fnegs	s23, s23
  4355a0:	e59dc014 	ldr	ip, [sp, #20]
  4355a4:	e59d20dc 	ldr	r2, [sp, #220]
  4355a8:	ed84aa09 	fsts	s20, [r4, #36]
  4355ac:	e08b000c 	add	r0, fp, ip
  4355b0:	ed848a04 	fsts	s16, [r4, #16]
  4355b4:	e0800002 	add	r0, r0, r2
  4355b8:	e08b2002 	add	r2, fp, r2
  4355bc:	e0630000 	rsb	r0, r3, r0
  4355c0:	e0822003 	add	r2, r2, r3
  4355c4:	ee070a90 	fmsr	s15, r0
  4355c8:	ee072a10 	fmsr	s14, r2
  4355cc:	eef87ae7 	fsitos	s15, s15
  4355d0:	e51f3174 	ldr	r3, [pc, #-372]	; 435464 <_ZNK7MiniMap6draw2dEv+0x40c>
  4355d4:	edc4ba0a 	fsts	s23, [r4, #40]
  4355d8:	edc49a05 	fsts	s19, [r4, #20]
  4355dc:	edc4aa06 	fsts	s21, [r4, #24]
  4355e0:	ed84ba07 	fsts	s22, [r4, #28]
  4355e4:	e7983003 	ldr	r3, [r8, r3]
  4355e8:	ed84aa08 	fsts	s20, [r4, #32]
  4355ec:	e5845034 	str	r5, [r4, #52]
  4355f0:	e3a02001 	mov	r2, #1	; 0x1
  4355f4:	e584103c 	str	r1, [r4, #60]
  4355f8:	e5c4202c 	strb	r2, [r4, #44]
  4355fc:	eeb87ac7 	fsitos	s14, s14
  435600:	ee677aa8 	fmuls	s15, s15, s17
  435604:	ee277a28 	fmuls	s14, s14, s17
  435608:	eefd7ae7 	ftosizs	s15, s15
  43560c:	eebd7ac7 	ftosizs	s14, s14
  435610:	edc47a0e 	fsts	s15, [r4, #56]
  435614:	ed847a0c 	fsts	s14, [r4, #48]
  435618:	e5933000 	ldr	r3, [r3]
  43561c:	e1a00003 	mov	r0, r3
  435620:	e5933000 	ldr	r3, [r3]
  435624:	e1a0e00f 	mov	lr, pc
  435628:	e593f140 	ldr	pc, [r3, #320]
  43562c:	e3500000 	cmp	r0, #0	; 0x0
  435630:	0a00000d 	beq	43566c <_ZNK7MiniMap6draw2dEv+0x614>
  435634:	e51f21c4 	ldr	r2, [pc, #-452]	; 435478 <_ZNK7MiniMap6draw2dEv+0x420>
  435638:	e5903050 	ldr	r3, [r0, #80]
  43563c:	e7981002 	ldr	r1, [r8, r2]
  435640:	e1a02303 	lsl	r2, r3, #6
  435644:	e5911010 	ldr	r1, [r1, #16]
  435648:	e0422183 	sub	r2, r2, r3, lsl #3
  43564c:	e0812002 	add	r2, r1, r2
  435650:	e5922010 	ldr	r2, [r2, #16]
  435654:	e3520004 	cmp	r2, #4	; 0x4
  435658:	0a0001bc 	beq	435d50 <_ZNK7MiniMap6draw2dEv+0xcf8>
  43565c:	e3520005 	cmp	r2, #5	; 0x5
  435660:	0a0001ba 	beq	435d50 <_ZNK7MiniMap6draw2dEv+0xcf8>
  435664:	e3530005 	cmp	r3, #5	; 0x5
  435668:	0a0001b8 	beq	435d50 <_ZNK7MiniMap6draw2dEv+0xcf8>
  43566c:	e51fe20c 	ldr	lr, [pc, #-524]	; 435468 <_ZNK7MiniMap6draw2dEv+0x410>
  435670:	e3a04000 	mov	r4, #0	; 0x0
  435674:	e596002c 	ldr	r0, [r6, #44]
  435678:	e28d9044 	add	r9, sp, #68	; 0x44
  43567c:	e5961030 	ldr	r1, [r6, #48]
  435680:	e28db0c0 	add	fp, sp, #192	; 0xc0
  435684:	e59d20dc 	ldr	r2, [sp, #220]
  435688:	e1a07006 	mov	r7, r6
  43568c:	e59d30d8 	ldr	r3, [sp, #216]
  435690:	e1a0a006 	mov	sl, r6
  435694:	e58de02c 	str	lr, [sp, #44]
  435698:	e58d4000 	str	r4, [sp]
  43569c:	eb06d8d8 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  4356a0:	ed5f7a8b 	flds	s15, [pc, #-556]
  4356a4:	edcd7a20 	fsts	s15, [sp, #128]
  4356a8:	edcd7a1e 	fsts	s15, [sp, #120]
  4356ac:	eef77a00 	fconsts	s15, #112
  4356b0:	e3a0c001 	mov	ip, #1	; 0x1
  4356b4:	e58dc000 	str	ip, [sp]
  4356b8:	e51fc254 	ldr	ip, [pc, #-596]	; 43546c <_ZNK7MiniMap6draw2dEv+0x414>
  4356bc:	e28d00d0 	add	r0, sp, #208	; 0xd0
  4356c0:	e1a01006 	mov	r1, r6
  4356c4:	e28d2078 	add	r2, sp, #120	; 0x78
  4356c8:	e1a03009 	mov	r3, r9
  4356cc:	e28de0c8 	add	lr, sp, #200	; 0xc8
  4356d0:	e58dc030 	str	ip, [sp, #48]
  4356d4:	e51fc264 	ldr	ip, [pc, #-612]	; 435478 <_ZNK7MiniMap6draw2dEv+0x420>
  4356d8:	e58de01c 	str	lr, [sp, #28]
  4356dc:	e58db020 	str	fp, [sp, #32]
  4356e0:	e28db06c 	add	fp, sp, #108	; 0x6c
  4356e4:	e58dc010 	str	ip, [sp, #16]
  4356e8:	edcd7a1f 	fsts	s15, [sp, #124]
  4356ec:	e58d4004 	str	r4, [sp, #4]
  4356f0:	eb00025a 	bl	436060 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>
  4356f4:	e59d30d0 	ldr	r3, [sp, #208]
  4356f8:	e59d20dc 	ldr	r2, [sp, #220]
  4356fc:	e59dc0d4 	ldr	ip, [sp, #212]
  435700:	e0822003 	add	r2, r2, r3
  435704:	e59d30d8 	ldr	r3, [sp, #216]
  435708:	e59610b0 	ldr	r1, [r6, #176]
  43570c:	e596002c 	ldr	r0, [r6, #44]
  435710:	e083300c 	add	r3, r3, ip
  435714:	e58d4000 	str	r4, [sp]
  435718:	eb06d8b9 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43571c:	e59de02c 	ldr	lr, [sp, #44]
  435720:	e51f12b8 	ldr	r1, [pc, #-696]	; 435470 <_ZNK7MiniMap6draw2dEv+0x418>
  435724:	e798300e 	ldr	r3, [r8, lr]
  435728:	e08f1001 	add	r1, pc, r1
  43572c:	e58d1038 	str	r1, [sp, #56]
  435730:	e51f12c4 	ldr	r1, [pc, #-708]	; 435474 <_ZNK7MiniMap6draw2dEv+0x41c>
  435734:	e5932000 	ldr	r2, [r3]
  435738:	e08f1001 	add	r1, pc, r1
  43573c:	e58d1034 	str	r1, [sp, #52]
  435740:	e5832004 	str	r2, [r3, #4]
  435744:	e5b7507c 	ldr	r5, [r7, #124]!
  435748:	e1570005 	cmp	r7, r5
  43574c:	0a00006f 	beq	435910 <_ZNK7MiniMap6draw2dEv+0x8b8>
  435750:	e5954014 	ldr	r4, [r5, #20]
  435754:	e3540000 	cmp	r4, #0	; 0x0
  435758:	0a00011a 	beq	435bc8 <_ZNK7MiniMap6draw2dEv+0xb70>
  43575c:	e1a00004 	mov	r0, r4
  435760:	ebfe5551 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435764:	e3500026 	cmp	r0, #38	; 0x26
  435768:	0a000100 	beq	435b70 <_ZNK7MiniMap6draw2dEv+0xb18>
  43576c:	e1a00004 	mov	r0, r4
  435770:	ebfe554d 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435774:	e350002c 	cmp	r0, #44	; 0x2c
  435778:	0a0000fc 	beq	435b70 <_ZNK7MiniMap6draw2dEv+0xb18>
  43577c:	e1a00004 	mov	r0, r4
  435780:	ebfe5549 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435784:	e3500022 	cmp	r0, #34	; 0x22
  435788:	0a0000f8 	beq	435b70 <_ZNK7MiniMap6draw2dEv+0xb18>
  43578c:	e594004c 	ldr	r0, [r4, #76]
  435790:	e5903010 	ldr	r3, [r0, #16]
  435794:	e3530016 	cmp	r3, #22	; 0x16
  435798:	0a000059 	beq	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  43579c:	e59d1010 	ldr	r1, [sp, #16]
  4357a0:	e5943050 	ldr	r3, [r4, #80]
  4357a4:	e7982001 	ldr	r2, [r8, r1]
  4357a8:	e1a01303 	lsl	r1, r3, #6
  4357ac:	e5922010 	ldr	r2, [r2, #16]
  4357b0:	e0413183 	sub	r3, r1, r3, lsl #3
  4357b4:	e0822003 	add	r2, r2, r3
  4357b8:	e5923028 	ldr	r3, [r2, #40]
  4357bc:	e5922024 	ldr	r2, [r2, #36]
  4357c0:	e1520003 	cmp	r2, r3
  4357c4:	0a000005 	beq	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  4357c8:	e5923000 	ldr	r3, [r2]
  4357cc:	e3530000 	cmp	r3, #0	; 0x0
  4357d0:	ba000002 	blt	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  4357d4:	e5d03020 	ldrb	r3, [r0, #32]
  4357d8:	e3530000 	cmp	r3, #0	; 0x0
  4357dc:	0a0000c4 	beq	435af4 <_ZNK7MiniMap6draw2dEv+0xa9c>
  4357e0:	e3a06000 	mov	r6, #0	; 0x0
  4357e4:	e5943024 	ldr	r3, [r4, #36]
  4357e8:	e3530000 	cmp	r3, #0	; 0x0
  4357ec:	0a000101 	beq	435bf8 <_ZNK7MiniMap6draw2dEv+0xba0>
  4357f0:	e1a00004 	mov	r0, r4
  4357f4:	ebfe552c 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  4357f8:	e350002b 	cmp	r0, #43	; 0x2b
  4357fc:	0a000013 	beq	435850 <_ZNK7MiniMap6draw2dEv+0x7f8>
  435800:	e1a00004 	mov	r0, r4
  435804:	ebfe5528 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435808:	e350001f 	cmp	r0, #31	; 0x1f
  43580c:	0a00000f 	beq	435850 <_ZNK7MiniMap6draw2dEv+0x7f8>
  435810:	e1a00004 	mov	r0, r4
  435814:	ebfe5524 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435818:	e3500025 	cmp	r0, #37	; 0x25
  43581c:	0a00000b 	beq	435850 <_ZNK7MiniMap6draw2dEv+0x7f8>
  435820:	e1a00004 	mov	r0, r4
  435824:	ebfe5520 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435828:	e3500028 	cmp	r0, #40	; 0x28
  43582c:	0a000007 	beq	435850 <_ZNK7MiniMap6draw2dEv+0x7f8>
  435830:	e1a00004 	mov	r0, r4
  435834:	ebfe551c 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435838:	e350002c 	cmp	r0, #44	; 0x2c
  43583c:	0a000003 	beq	435850 <_ZNK7MiniMap6draw2dEv+0x7f8>
  435840:	e1a00004 	mov	r0, r4
  435844:	ebfe5518 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  435848:	e350001e 	cmp	r0, #30	; 0x1e
  43584c:	1a000000 	bne	435854 <_ZNK7MiniMap6draw2dEv+0x7fc>
  435850:	e3a06001 	mov	r6, #1	; 0x1
  435854:	e1a01004 	mov	r1, r4
  435858:	e1a0000b 	mov	r0, fp
  43585c:	e5943000 	ldr	r3, [r4]
  435860:	e1a0e00f 	mov	lr, pc
  435864:	e593f06c 	ldr	pc, [r3, #108]
  435868:	e1a0200b 	mov	r2, fp
  43586c:	e1a03009 	mov	r3, r9
  435870:	e59d001c 	ldr	r0, [sp, #28]
  435874:	e1a0100a 	mov	r1, sl
  435878:	e3a0c000 	mov	ip, #0	; 0x0
  43587c:	e58d6004 	str	r6, [sp, #4]
  435880:	e58dc000 	str	ip, [sp]
  435884:	eb0001f5 	bl	436060 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>
  435888:	e59d30c8 	ldr	r3, [sp, #200]
  43588c:	e59d20cc 	ldr	r2, [sp, #204]
  435890:	e58d30d0 	str	r3, [sp, #208]
  435894:	e58d20d4 	str	r2, [sp, #212]
  435898:	e3530000 	cmp	r3, #0	; 0x0
  43589c:	da000018 	ble	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  4358a0:	e3520000 	cmp	r2, #0	; 0x0
  4358a4:	da000016 	ble	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  4358a8:	e59d10dc 	ldr	r1, [sp, #220]
  4358ac:	e5954018 	ldr	r4, [r5, #24]
  4358b0:	e0831001 	add	r1, r3, r1
  4358b4:	e59d30d8 	ldr	r3, [sp, #216]
  4358b8:	ee071a10 	fmsr	s14, r1
  4358bc:	eeb87ac7 	fsitos	s14, s14
  4358c0:	e0823003 	add	r3, r2, r3
  4358c4:	ee073a90 	fmsr	s15, r3
  4358c8:	e1a00004 	mov	r0, r4
  4358cc:	e3a03000 	mov	r3, #0	; 0x0
  4358d0:	eef87ae7 	fsitos	s15, s15
  4358d4:	ee171a10 	fmrs	r1, s14
  4358d8:	ee172a90 	fmrs	r2, s15
  4358dc:	eb06c6ba 	bl	5e73cc <_ZN10AnimObject11SetPositionEfff>
  4358e0:	e1a00004 	mov	r0, r4
  4358e4:	eb06c70b 	bl	5e7518 <_ZN10AnimObject4DrawEv>
  4358e8:	e5954014 	ldr	r4, [r5, #20]
  4358ec:	e3540000 	cmp	r4, #0	; 0x0
  4358f0:	0a000003 	beq	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  4358f4:	e1a00004 	mov	r0, r4
  4358f8:	ebfe54eb 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  4358fc:	e3500026 	cmp	r0, #38	; 0x26
  435900:	0a00008b 	beq	435b34 <_ZNK7MiniMap6draw2dEv+0xadc>
  435904:	e5955000 	ldr	r5, [r5]
  435908:	e1570005 	cmp	r7, r5
  43590c:	1affff8f 	bne	435750 <_ZNK7MiniMap6draw2dEv+0x6f8>
  435910:	e59a3084 	ldr	r3, [sl, #132]
  435914:	e1a0600a 	mov	r6, sl
  435918:	e5930050 	ldr	r0, [r3, #80]
  43591c:	e51f34ac 	ldr	r3, [pc, #-1196]	; 435478 <_ZNK7MiniMap6draw2dEv+0x420>
  435920:	e7982003 	ldr	r2, [r8, r3]
  435924:	e1a03300 	lsl	r3, r0, #6
  435928:	e0433180 	sub	r3, r3, r0, lsl #3
  43592c:	e5922010 	ldr	r2, [r2, #16]
  435930:	e0823003 	add	r3, r2, r3
  435934:	e5933010 	ldr	r3, [r3, #16]
  435938:	e3530007 	cmp	r3, #7	; 0x7
  43593c:	1a0000b3 	bne	435c10 <_ZNK7MiniMap6draw2dEv+0xbb8>
  435940:	eddd9a27 	flds	s19, [sp, #156]
  435944:	ed9d8a28 	flds	s16, [sp, #160]
  435948:	ee695aa9 	fmuls	s11, s19, s19
  43594c:	ed9faaea 	flds	s20, [pc, #936]
  435950:	ee287a08 	fmuls	s14, s16, s16
  435954:	ee757a87 	fadds	s15, s11, s14
  435958:	ee777a8a 	fadds	s15, s15, s20
  43595c:	eef47a4a 	fcmps	s15, s20
  435960:	eef1fa10 	fmstat
  435964:	1a0000bc 	bne	435c5c <_ZNK7MiniMap6draw2dEv+0xc04>
  435968:	eddd7a28 	flds	s15, [sp, #160]
  43596c:	ee755a87 	fadds	s11, s11, s14
  435970:	ed9d6a27 	flds	s12, [sp, #156]
  435974:	eddd6a29 	flds	s13, [sp, #164]
  435978:	ee277aa7 	fmuls	s14, s15, s15
  43597c:	ee067a06 	fmacs	s14, s12, s12
  435980:	ee4a5a0a 	fmacs	s11, s20, s20
  435984:	ee067aa6 	fmacs	s14, s13, s13
  435988:	ee677a88 	fmuls	s15, s15, s16
  43598c:	eeb17ac7 	fsqrts	s14, s14
  435990:	eef15ae5 	fsqrts	s11, s11
  435994:	ee467a29 	fmacs	s15, s12, s19
  435998:	ee4a7a26 	fmacs	s15, s20, s13
  43599c:	ee277a25 	fmuls	s14, s14, s11
  4359a0:	eec77a87 	fdivs	s15, s15, s14
  4359a4:	eeb77a00 	fconsts	s14, #112
  4359a8:	eef47ac7 	fcmpes	s15, s14
  4359ac:	eef1fa10 	fmstat
  4359b0:	cef07a47 	fcpysgt	s15, s14
  4359b4:	ca000003 	bgt	4359c8 <_ZNK7MiniMap6draw2dEv+0x970>
  4359b8:	eebf7a00 	fconsts	s14, #240
  4359bc:	eef47a47 	fcmps	s15, s14
  4359c0:	eef1fa10 	fmstat
  4359c4:	4ef07a47 	fcpysmi	s15, s14
  4359c8:	eeb76ae7 	fcvtds	d6, s15
  4359cc:	ec510b16 	vmov	r0, r1, d6
  4359d0:	ebfced5f 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4359d4:	ed9d6a27 	flds	s12, [sp, #156]
  4359d8:	eef05a46 	fcpys	s11, s12
  4359dc:	eddd7a28 	flds	s15, [sp, #160]
  4359e0:	eddf6ac6 	flds	s13, [pc, #792]
  4359e4:	ed9f7ac4 	flds	s14, [pc, #784]
  4359e8:	ee475aa6 	fmacs	s11, s15, s13
  4359ec:	ee567a26 	fmscs	s15, s12, s13
  4359f0:	eef06a67 	fcpys	s13, s15
  4359f4:	ee757a87 	fadds	s15, s11, s14
  4359f8:	ee677a88 	fmuls	s15, s15, s16
  4359fc:	ee367a87 	fadds	s14, s13, s14
  435a00:	ee477a29 	fmacs	s15, s14, s19
  435a04:	ed9d7a29 	flds	s14, [sp, #164]
  435a08:	ee4a7a07 	fmacs	s15, s20, s14
  435a0c:	eef57ac0 	fcmpezs	s15
  435a10:	ec410b17 	vmov	d7, r0, r1
  435a14:	eeb78bc7 	fcvtsd	s16, d7
  435a18:	eef1fa10 	fmstat
  435a1c:	ceb18a48 	fnegsgt	s16, s16
  435a20:	ebfff4ce 	bl	432d60 <_ZN12TargetMarker11getInstanceEv>
  435a24:	e59d1014 	ldr	r1, [sp, #20]
  435a28:	e59d4018 	ldr	r4, [sp, #24]
  435a2c:	e0812fa1 	add	r2, r1, r1, lsr #31
  435a30:	e0843fa4 	add	r3, r4, r4, lsr #31
  435a34:	ed808a02 	fsts	s16, [r0, #8]
  435a38:	e59dc028 	ldr	ip, [sp, #40]
  435a3c:	e59d00dc 	ldr	r0, [sp, #220]
  435a40:	e59db024 	ldr	fp, [sp, #36]
  435a44:	e59d10d8 	ldr	r1, [sp, #216]
  435a48:	e08b0000 	add	r0, fp, r0
  435a4c:	e08c1001 	add	r1, ip, r1
  435a50:	e08020c2 	add	r2, r0, r2, asr #1
  435a54:	e08130c3 	add	r3, r1, r3, asr #1
  435a58:	ee072a10 	fmsr	s14, r2
  435a5c:	ee073a90 	fmsr	s15, r3
  435a60:	eeb87ac7 	fsitos	s14, s14
  435a64:	eef87ae7 	fsitos	s15, s15
  435a68:	ee688a87 	fmuls	s17, s17, s14
  435a6c:	ee298a27 	fmuls	s16, s18, s15
  435a70:	ebfff4ba 	bl	432d60 <_ZN12TargetMarker11getInstanceEv>
  435a74:	eefd8ae8 	ftosizs	s17, s17
  435a78:	eebd8ac8 	ftosizs	s16, s16
  435a7c:	edc08a05 	fsts	s17, [r0, #20]
  435a80:	ed808a06 	fsts	s16, [r0, #24]
  435a84:	ebfff4b5 	bl	432d60 <_ZN12TargetMarker11getInstanceEv>
  435a88:	eb0017f0 	bl	43ba50 <_ZNK12TargetMarker4drawEv>
  435a8c:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  435a90:	ecbd8b08 	vldmia	sp!, {d8-d11}
  435a94:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  435a98:	ebfd5416 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  435a9c:	e1a03000 	mov	r3, r0
  435aa0:	e5940000 	ldr	r0, [r4]
  435aa4:	ed939a0b 	flds	s18, [r3, #44]
  435aa8:	edd38a0a 	flds	s17, [r3, #40]
  435aac:	ebfda7bd 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  435ab0:	e3500000 	cmp	r0, #0	; 0x0
  435ab4:	0afffd78 	beq	43509c <_ZNK7MiniMap6draw2dEv+0x44>
  435ab8:	e5940000 	ldr	r0, [r4]
  435abc:	e28d10dc 	add	r1, sp, #220	; 0xdc
  435ac0:	e28d20d8 	add	r2, sp, #216	; 0xd8
  435ac4:	ebfda7a8 	bl	39f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>
  435ac8:	eafffd73 	b	43509c <_ZNK7MiniMap6draw2dEv+0x44>
  435acc:	eebf7a00 	fconsts	s14, #240
  435ad0:	eef47a47 	fcmps	s15, s14
  435ad4:	eef1fa10 	fmstat
  435ad8:	4ef07a47 	fcpysmi	s15, s14
  435adc:	eafffdc4 	b	4351f4 <_ZNK7MiniMap6draw2dEv+0x19c>
  435ae0:	eebf7a00 	fconsts	s14, #240
  435ae4:	eef47a47 	fcmps	s15, s14
  435ae8:	eef1fa10 	fmstat
  435aec:	4ef07a47 	fcpysmi	s15, s14
  435af0:	eafffe62 	b	435480 <_ZNK7MiniMap6draw2dEv+0x428>
  435af4:	e59d2030 	ldr	r2, [sp, #48]
  435af8:	e7983002 	ldr	r3, [r8, r2]
  435afc:	e5936000 	ldr	r6, [r3]
  435b00:	e3560000 	cmp	r6, #0	; 0x0
  435b04:	0a00009e 	beq	435d84 <_ZNK7MiniMap6draw2dEv+0xd2c>
  435b08:	e5963004 	ldr	r3, [r6, #4]
  435b0c:	e3530000 	cmp	r3, #0	; 0x0
  435b10:	caffff32 	bgt	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  435b14:	e5943000 	ldr	r3, [r4]
  435b18:	e1a00004 	mov	r0, r4
  435b1c:	e1a0e00f 	mov	lr, pc
  435b20:	e593f02c 	ldr	pc, [r3, #44]
  435b24:	e3500000 	cmp	r0, #0	; 0x0
  435b28:	1affff2c 	bne	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  435b2c:	e5955000 	ldr	r5, [r5]
  435b30:	eaffff74 	b	435908 <_ZNK7MiniMap6draw2dEv+0x8b0>
  435b34:	e59d002c 	ldr	r0, [sp, #44]
  435b38:	e7982000 	ldr	r2, [r8, r0]
  435b3c:	e5926004 	ldr	r6, [r2, #4]
  435b40:	e5923008 	ldr	r3, [r2, #8]
  435b44:	e1560003 	cmp	r6, r3
  435b48:	0a0000ce 	beq	435e88 <_ZNK7MiniMap6draw2dEv+0xe30>
  435b4c:	e3560000 	cmp	r6, #0	; 0x0
  435b50:	15864000 	strne	r4, [r6]
  435b54:	e59d102c 	ldr	r1, [sp, #44]
  435b58:	15926004 	ldrne	r6, [r2, #4]
  435b5c:	e7983001 	ldr	r3, [r8, r1]
  435b60:	e2866004 	add	r6, r6, #4	; 0x4
  435b64:	e5836004 	str	r6, [r3, #4]
  435b68:	e5955000 	ldr	r5, [r5]
  435b6c:	eaffff65 	b	435908 <_ZNK7MiniMap6draw2dEv+0x8b0>
  435b70:	e594304c 	ldr	r3, [r4, #76]
  435b74:	e5933010 	ldr	r3, [r3, #16]
  435b78:	e3530018 	cmp	r3, #24	; 0x18
  435b7c:	1affff17 	bne	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  435b80:	e5942050 	ldr	r2, [r4, #80]
  435b84:	e300316f 	movw	r3, #367	; 0x16f
  435b88:	e1520003 	cmp	r2, r3
  435b8c:	1affff13 	bne	4357e0 <_ZNK7MiniMap6draw2dEv+0x788>
  435b90:	e59de030 	ldr	lr, [sp, #48]
  435b94:	e798c00e 	ldr	ip, [r8, lr]
  435b98:	e59c6000 	ldr	r6, [ip]
  435b9c:	e3560000 	cmp	r6, #0	; 0x0
  435ba0:	0a0000ad 	beq	435e5c <_ZNK7MiniMap6draw2dEv+0xe04>
  435ba4:	e5963004 	ldr	r3, [r6, #4]
  435ba8:	e3530000 	cmp	r3, #0	; 0x0
  435bac:	daffff54 	ble	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  435bb0:	e1a00004 	mov	r0, r4
  435bb4:	eb0156fb 	bl	48b7a8 <_ZNK4Item8unlockedEv>
  435bb8:	e3500000 	cmp	r0, #0	; 0x0
  435bbc:	13a06001 	movne	r6, #1	; 0x1
  435bc0:	1affff07 	bne	4357e4 <_ZNK7MiniMap6draw2dEv+0x78c>
  435bc4:	eaffff4e 	b	435904 <_ZNK7MiniMap6draw2dEv+0x8ac>
  435bc8:	e2852008 	add	r2, r5, #8	; 0x8
  435bcc:	e1a03009 	mov	r3, r9
  435bd0:	e59d0020 	ldr	r0, [sp, #32]
  435bd4:	e1a0100a 	mov	r1, sl
  435bd8:	e58d4004 	str	r4, [sp, #4]
  435bdc:	e58d4000 	str	r4, [sp]
  435be0:	eb00011e 	bl	436060 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>
  435be4:	e59d30c0 	ldr	r3, [sp, #192]
  435be8:	e59d20c4 	ldr	r2, [sp, #196]
  435bec:	e58d30d0 	str	r3, [sp, #208]
  435bf0:	e58d20d4 	str	r2, [sp, #212]
  435bf4:	eaffff27 	b	435898 <_ZNK7MiniMap6draw2dEv+0x840>
  435bf8:	e594304c 	ldr	r3, [r4, #76]
  435bfc:	e5d33020 	ldrb	r3, [r3, #32]
  435c00:	e3530000 	cmp	r3, #0	; 0x0
  435c04:	0afffef9 	beq	4357f0 <_ZNK7MiniMap6draw2dEv+0x798>
  435c08:	e5955000 	ldr	r5, [r5]
  435c0c:	eaffff3d 	b	435908 <_ZNK7MiniMap6draw2dEv+0x8b0>
  435c10:	eb06937b 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  435c14:	e3500000 	cmp	r0, #0	; 0x0
  435c18:	0a000043 	beq	435d2c <_ZNK7MiniMap6draw2dEv+0xcd4>
  435c1c:	e59a3084 	ldr	r3, [sl, #132]
  435c20:	e28d0060 	add	r0, sp, #96	; 0x60
  435c24:	ed9faa34 	flds	s20, [pc, #208]
  435c28:	e1a01003 	mov	r1, r3
  435c2c:	e5933000 	ldr	r3, [r3]
  435c30:	e1a0e00f 	mov	lr, pc
  435c34:	e593f1d8 	ldr	pc, [r3, #472]
  435c38:	eddd9a18 	flds	s19, [sp, #96]
  435c3c:	ed9d8a19 	flds	s16, [sp, #100]
  435c40:	ee695aa9 	fmuls	s11, s19, s19
  435c44:	ee287a08 	fmuls	s14, s16, s16
  435c48:	ee757a87 	fadds	s15, s11, s14
  435c4c:	ee777a8a 	fadds	s15, s15, s20
  435c50:	eef47a4a 	fcmps	s15, s20
  435c54:	eef1fa10 	fmstat
  435c58:	0affff42 	beq	435968 <_ZNK7MiniMap6draw2dEv+0x910>
  435c5c:	eeb17ae7 	fsqrts	s14, s15
  435c60:	eeb47a47 	fcmps	s14, s14
  435c64:	eef1fa10 	fmstat
  435c68:	0a000002 	beq	435c78 <_ZNK7MiniMap6draw2dEv+0xc20>
  435c6c:	ee170a90 	fmrs	r0, s15
  435c70:	ebfceaec 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  435c74:	ee070a10 	fmsr	s14, r0
  435c78:	eef77a00 	fconsts	s15, #112
  435c7c:	eec77a87 	fdivs	s15, s15, s14
  435c80:	ed9f7a1d 	flds	s14, [pc, #116]
  435c84:	ee699aa7 	fmuls	s19, s19, s15
  435c88:	ee288a27 	fmuls	s16, s16, s15
  435c8c:	ee27aa87 	fmuls	s20, s15, s14
  435c90:	ee695aa9 	fmuls	s11, s19, s19
  435c94:	ee287a08 	fmuls	s14, s16, s16
  435c98:	eaffff32 	b	435968 <_ZNK7MiniMap6draw2dEv+0x910>
  435c9c:	eeb16ae6 	fsqrts	s12, s13
  435ca0:	eeb46a46 	fcmps	s12, s12
  435ca4:	eef1fa10 	fmstat
  435ca8:	0a000004 	beq	435cc0 <_ZNK7MiniMap6draw2dEv+0xc68>
  435cac:	ee160a90 	fmrs	r0, s13
  435cb0:	ebfceadc 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  435cb4:	ed9d7a27 	flds	s14, [sp, #156]
  435cb8:	eddd7a28 	flds	s15, [sp, #160]
  435cbc:	ee060a10 	fmsr	s12, r0
  435cc0:	eef76a00 	fconsts	s13, #112
  435cc4:	eec66a86 	fdivs	s13, s13, s12
  435cc8:	ed9d6a29 	flds	s12, [sp, #164]
  435ccc:	ee265a87 	fmuls	s10, s13, s14
  435cd0:	ee266a86 	fmuls	s12, s13, s12
  435cd4:	ed8d5a27 	fsts	s10, [sp, #156]
  435cd8:	ee665aa7 	fmuls	s11, s13, s15
  435cdc:	ed8d6a29 	fsts	s12, [sp, #164]
  435ce0:	edcd5a28 	fsts	s11, [sp, #160]
  435ce4:	eafffd39 	b	4351d0 <_ZNK7MiniMap6draw2dEv+0x178>
  435ce8:	e5940004 	ldr	r0, [r4, #4]
  435cec:	ebffea51 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  435cf0:	e3500000 	cmp	r0, #0	; 0x0
  435cf4:	0afffe5c 	beq	43566c <_ZNK7MiniMap6draw2dEv+0x614>
  435cf8:	eafffdb9 	b	4353e4 <_ZNK7MiniMap6draw2dEv+0x38c>
  435cfc:	00000000 	.word	0x00000000
  435d00:	248d3132 	.word	0x248d3132
  435d04:	008f4028 	.word	0x008f4028
  435d08:	00901334 	.word	0x00901334
  435d0c:	008f405c 	.word	0x008f405c
  435d10:	008f3db8 	.word	0x008f3db8
  435d14:	00901118 	.word	0x00901118
  435d18:	008f3dec 	.word	0x008f3dec
  435d1c:	008f3d90 	.word	0x008f3d90
  435d20:	009010f0 	.word	0x009010f0
  435d24:	008f3dc4 	.word	0x008f3dc4
  435d28:	008f3e44 	.word	0x008f3e44
  435d2c:	e59a3084 	ldr	r3, [sl, #132]
  435d30:	e28d0054 	add	r0, sp, #84	; 0x54
  435d34:	e1a01003 	mov	r1, r3
  435d38:	e5933000 	ldr	r3, [r3]
  435d3c:	e1a0e00f 	mov	lr, pc
  435d40:	e593f078 	ldr	pc, [r3, #120]
  435d44:	eddd9a15 	flds	s19, [sp, #84]
  435d48:	ed9d8a16 	flds	s16, [sp, #88]
  435d4c:	eafffefd 	b	435948 <_ZNK7MiniMap6draw2dEv+0x8f0>
  435d50:	e1a00004 	mov	r0, r4
  435d54:	ebffee1b 	bl	4315c8 <_ZN10GPSManager7drawGPSEv>
  435d58:	eafffe43 	b	43566c <_ZNK7MiniMap6draw2dEv+0x614>
  435d5c:	e51f0060 	ldr	r0, [pc, #-96]	; 435d04 <_ZNK7MiniMap6draw2dEv+0xcac>
  435d60:	e3a010a6 	mov	r1, #166	; 0xa6
  435d64:	e51f2064 	ldr	r2, [pc, #-100]	; 435d08 <_ZNK7MiniMap6draw2dEv+0xcb0>
  435d68:	e51f3064 	ldr	r3, [pc, #-100]	; 435d0c <_ZNK7MiniMap6draw2dEv+0xcb4>
  435d6c:	e08f0000 	add	r0, pc, r0
  435d70:	e08f2002 	add	r2, pc, r2
  435d74:	e08f3003 	add	r3, pc, r3
  435d78:	ebfced80 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  435d7c:	e5943000 	ldr	r3, [r4]
  435d80:	eafffcee 	b	435140 <_ZNK7MiniMap6draw2dEv+0xe8>
  435d84:	e3a03001 	mov	r3, #1	; 0x1
  435d88:	e59d1034 	ldr	r1, [sp, #52]
  435d8c:	e3a02085 	mov	r2, #133	; 0x85
  435d90:	e3a00080 	mov	r0, #128	; 0x80
  435d94:	ebfd5944 	bl	38c2ac <_Z11CustomAllocjPKcii>
  435d98:	e1a06000 	mov	r6, r0
  435d9c:	eb006c3b 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  435da0:	e59dc030 	ldr	ip, [sp, #48]
  435da4:	e798300c 	ldr	r3, [r8, ip]
  435da8:	e5836000 	str	r6, [r3]
  435dac:	eaffff55 	b	435b08 <_ZNK7MiniMap6draw2dEv+0xab0>
  435db0:	ebfd6e04 	bl	3915c8 <_Z14GetVideoDriverv>
  435db4:	e59050b4 	ldr	r5, [r0, #180]
  435db8:	e5153004 	ldr	r3, [r5, #-4]
  435dbc:	e3530000 	cmp	r3, #0	; 0x0
  435dc0:	0a00008b 	beq	435ff4 <_ZNK7MiniMap6draw2dEv+0xf9c>
  435dc4:	e59d0018 	ldr	r0, [sp, #24]
  435dc8:	e59de028 	ldr	lr, [sp, #40]
  435dcc:	e5931018 	ldr	r1, [r3, #24]
  435dd0:	e08e2000 	add	r2, lr, r0
  435dd4:	e5930020 	ldr	r0, [r3, #32]
  435dd8:	e59d30d8 	ldr	r3, [sp, #216]
  435ddc:	e0611000 	rsb	r1, r1, r0
  435de0:	ee071a90 	fmsr	s15, r1
  435de4:	e0822003 	add	r2, r2, r3
  435de8:	e5963088 	ldr	r3, [r6, #136]
  435dec:	eef87ae7 	fsitos	s15, s15
  435df0:	e0633002 	rsb	r3, r3, r2
  435df4:	ee073a10 	fmsr	s14, r3
  435df8:	eeb87ac7 	fsitos	s14, s14
  435dfc:	ee477a49 	fnmacs	s15, s14, s18
  435e00:	eefd7ae7 	ftosizs	s15, s15
  435e04:	ee175a90 	fmrs	r5, s15
  435e08:	ebfd6dee 	bl	3915c8 <_Z14GetVideoDriverv>
  435e0c:	e59070b4 	ldr	r7, [r0, #180]
  435e10:	e5172004 	ldr	r2, [r7, #-4]
  435e14:	e3520000 	cmp	r2, #0	; 0x0
  435e18:	0a00006b 	beq	435fcc <_ZNK7MiniMap6draw2dEv+0xf74>
  435e1c:	e5963088 	ldr	r3, [r6, #136]
  435e20:	e59d00d8 	ldr	r0, [sp, #216]
  435e24:	e5921018 	ldr	r1, [r2, #24]
  435e28:	e59db028 	ldr	fp, [sp, #40]
  435e2c:	e0830000 	add	r0, r3, r0
  435e30:	e5922020 	ldr	r2, [r2, #32]
  435e34:	e080b00b 	add	fp, r0, fp
  435e38:	ee07ba10 	fmsr	s14, fp
  435e3c:	e0611002 	rsb	r1, r1, r2
  435e40:	eeb87ac7 	fsitos	s14, s14
  435e44:	ee071a90 	fmsr	s15, r1
  435e48:	eef87ae7 	fsitos	s15, s15
  435e4c:	ee477a49 	fnmacs	s15, s14, s18
  435e50:	eefd7ae7 	ftosizs	s15, s15
  435e54:	ee171a90 	fmrs	r1, s15
  435e58:	eafffdce 	b	435598 <_ZNK7MiniMap6draw2dEv+0x540>
  435e5c:	e59d1038 	ldr	r1, [sp, #56]
  435e60:	e3a02085 	mov	r2, #133	; 0x85
  435e64:	e3a03001 	mov	r3, #1	; 0x1
  435e68:	e3a00080 	mov	r0, #128	; 0x80
  435e6c:	e58dc008 	str	ip, [sp, #8]
  435e70:	ebfd590d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  435e74:	e1a06000 	mov	r6, r0
  435e78:	eb006c04 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  435e7c:	e59dc008 	ldr	ip, [sp, #8]
  435e80:	e58c6000 	str	r6, [ip]
  435e84:	eaffff46 	b	435ba4 <_ZNK7MiniMap6draw2dEv+0xb4c>
  435e88:	e58d300c 	str	r3, [sp, #12]
  435e8c:	eb007a82 	bl	45489c <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x570>
  435e90:	e59d300c 	ldr	r3, [sp, #12]
  435e94:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  435e98:	0a00006d 	beq	436054 <_ZNK7MiniMap6draw2dEv+0xffc>
  435e9c:	e3500000 	cmp	r0, #0	; 0x0
  435ea0:	03a02001 	moveq	r2, #1	; 0x1
  435ea4:	0a00005c 	beq	43601c <_ZNK7MiniMap6draw2dEv+0xfc4>
  435ea8:	e1a02080 	lsl	r2, r0, #1
  435eac:	e1500002 	cmp	r0, r2
  435eb0:	83e02103 	mvnhi	r2, #-1073741824	; 0xc0000000
  435eb4:	9a000058 	bls	43601c <_ZNK7MiniMap6draw2dEv+0xfc4>
  435eb8:	e59dc02c 	ldr	ip, [sp, #44]
  435ebc:	e3520000 	cmp	r2, #0	; 0x0
  435ec0:	058d203c 	streq	r2, [sp, #60]
  435ec4:	e798100c 	ldr	r1, [r8, ip]
  435ec8:	e591c000 	ldr	ip, [r1]
  435ecc:	e06cc006 	rsb	ip, ip, r6
  435ed0:	e1a0c14c 	asr	ip, ip, #2
  435ed4:	1a000054 	bne	43602c <_ZNK7MiniMap6draw2dEv+0xfd4>
  435ed8:	e082110c 	add	r1, r2, ip, lsl #2
  435edc:	e3510000 	cmp	r1, #0	; 0x0
  435ee0:	1782410c 	strne	r4, [r2, ip, lsl #2]
  435ee4:	e59de02c 	ldr	lr, [sp, #44]
  435ee8:	e798100e 	ldr	r1, [r8, lr]
  435eec:	e5910000 	ldr	r0, [r1]
  435ef0:	e1560000 	cmp	r6, r0
  435ef4:	01a01002 	moveq	r1, r2
  435ef8:	0a00000d 	beq	435f34 <_ZNK7MiniMap6draw2dEv+0xedc>
  435efc:	e280c004 	add	ip, r0, #4	; 0x4
  435f00:	e3a01000 	mov	r1, #0	; 0x0
  435f04:	e06cc003 	rsb	ip, ip, r3
  435f08:	e3ccc003 	bic	ip, ip, #3	; 0x3
  435f0c:	e28cc004 	add	ip, ip, #4	; 0x4
  435f10:	e0823001 	add	r3, r2, r1
  435f14:	e3530000 	cmp	r3, #0	; 0x0
  435f18:	17903001 	ldrne	r3, [r0, r1]
  435f1c:	17823001 	strne	r3, [r2, r1]
  435f20:	e2811004 	add	r1, r1, #4	; 0x4
  435f24:	e151000c 	cmp	r1, ip
  435f28:	1afffff8 	bne	435f10 <_ZNK7MiniMap6draw2dEv+0xeb8>
  435f2c:	e0806001 	add	r6, r0, r1
  435f30:	e0821001 	add	r1, r2, r1
  435f34:	e59d002c 	ldr	r0, [sp, #44]
  435f38:	e2814004 	add	r4, r1, #4	; 0x4
  435f3c:	e7983000 	ldr	r3, [r8, r0]
  435f40:	e5930004 	ldr	r0, [r3, #4]
  435f44:	e1560000 	cmp	r6, r0
  435f48:	0a00000d 	beq	435f84 <_ZNK7MiniMap6draw2dEv+0xf2c>
  435f4c:	e1a01006 	mov	r1, r6
  435f50:	e1a03004 	mov	r3, r4
  435f54:	e3530000 	cmp	r3, #0	; 0x0
  435f58:	1591c000 	ldrne	ip, [r1]
  435f5c:	e2811004 	add	r1, r1, #4	; 0x4
  435f60:	1583c000 	strne	ip, [r3]
  435f64:	e1500001 	cmp	r0, r1
  435f68:	e2833004 	add	r3, r3, #4	; 0x4
  435f6c:	1afffff8 	bne	435f54 <_ZNK7MiniMap6draw2dEv+0xefc>
  435f70:	e2866004 	add	r6, r6, #4	; 0x4
  435f74:	e0663000 	rsb	r3, r6, r0
  435f78:	e3c33003 	bic	r3, r3, #3	; 0x3
  435f7c:	e2833004 	add	r3, r3, #4	; 0x4
  435f80:	e0844003 	add	r4, r4, r3
  435f84:	e59d102c 	ldr	r1, [sp, #44]
  435f88:	e7983001 	ldr	r3, [r8, r1]
  435f8c:	e5930000 	ldr	r0, [r3]
  435f90:	e3500000 	cmp	r0, #0	; 0x0
  435f94:	0a000003 	beq	435fa8 <_ZNK7MiniMap6draw2dEv+0xf50>
  435f98:	e3a01000 	mov	r1, #0	; 0x0
  435f9c:	e58d200c 	str	r2, [sp, #12]
  435fa0:	ebfd58f6 	bl	38c380 <_Z10CustomFreePvi>
  435fa4:	e59d200c 	ldr	r2, [sp, #12]
  435fa8:	e59dc02c 	ldr	ip, [sp, #44]
  435fac:	e59de03c 	ldr	lr, [sp, #60]
  435fb0:	e798300c 	ldr	r3, [r8, ip]
  435fb4:	e082100e 	add	r1, r2, lr
  435fb8:	e5834004 	str	r4, [r3, #4]
  435fbc:	e5831008 	str	r1, [r3, #8]
  435fc0:	e5832000 	str	r2, [r3]
  435fc4:	e5955000 	ldr	r5, [r5]
  435fc8:	eafffe4e 	b	435908 <_ZNK7MiniMap6draw2dEv+0x8b0>
  435fcc:	e51f02c4 	ldr	r0, [pc, #-708]	; 435d10 <_ZNK7MiniMap6draw2dEv+0xcb8>
  435fd0:	e3a010a6 	mov	r1, #166	; 0xa6
  435fd4:	e51f22c8 	ldr	r2, [pc, #-712]	; 435d14 <_ZNK7MiniMap6draw2dEv+0xcbc>
  435fd8:	e51f32c8 	ldr	r3, [pc, #-712]	; 435d18 <_ZNK7MiniMap6draw2dEv+0xcc0>
  435fdc:	e08f0000 	add	r0, pc, r0
  435fe0:	e08f2002 	add	r2, pc, r2
  435fe4:	e08f3003 	add	r3, pc, r3
  435fe8:	ebfcece4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  435fec:	e5172004 	ldr	r2, [r7, #-4]
  435ff0:	eaffff89 	b	435e1c <_ZNK7MiniMap6draw2dEv+0xdc4>
  435ff4:	e51f02e0 	ldr	r0, [pc, #-736]	; 435d1c <_ZNK7MiniMap6draw2dEv+0xcc4>
  435ff8:	e3a010a6 	mov	r1, #166	; 0xa6
  435ffc:	e51f22e4 	ldr	r2, [pc, #-740]	; 435d20 <_ZNK7MiniMap6draw2dEv+0xcc8>
  436000:	e51f32e4 	ldr	r3, [pc, #-740]	; 435d24 <_ZNK7MiniMap6draw2dEv+0xccc>
  436004:	e08f0000 	add	r0, pc, r0
  436008:	e08f2002 	add	r2, pc, r2
  43600c:	e08f3003 	add	r3, pc, r3
  436010:	ebfcecda 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  436014:	e5153004 	ldr	r3, [r5, #-4]
  436018:	eaffff69 	b	435dc4 <_ZNK7MiniMap6draw2dEv+0xd6c>
  43601c:	e3e01103 	mvn	r1, #-1073741824	; 0xc0000000
  436020:	e1520001 	cmp	r2, r1
  436024:	21a02001 	movcs	r2, r1
  436028:	eaffffa2 	b	435eb8 <_ZNK7MiniMap6draw2dEv+0xe60>
  43602c:	e1a02102 	lsl	r2, r2, #2
  436030:	e58d300c 	str	r3, [sp, #12]
  436034:	e1a00002 	mov	r0, r2
  436038:	e58d203c 	str	r2, [sp, #60]
  43603c:	e58dc008 	str	ip, [sp, #8]
  436040:	ebfd58c8 	bl	38c368 <_Z11CustomAllocj>
  436044:	e59dc008 	ldr	ip, [sp, #8]
  436048:	e59d300c 	ldr	r3, [sp, #12]
  43604c:	e1a02000 	mov	r2, r0
  436050:	eaffffa0 	b	435ed8 <_ZNK7MiniMap6draw2dEv+0xe80>
  436054:	e51f0334 	ldr	r0, [pc, #-820]	; 435d28 <_ZNK7MiniMap6draw2dEv+0xcd0>
  436058:	e08f0000 	add	r0, pc, r0
  43605c:	eb200d33 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
