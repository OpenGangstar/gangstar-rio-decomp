/* _ZN11CoverObject4LoadERKN7Structs11CoverObjectE
 * CoverObject::Load(Structs::CoverObject const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2507
 * Address: 0x00487100  Size: 0x62c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 2507
 * Status: analysis listing
 */

00487100 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE>:
  487100:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  487104:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  487108:	eef7ba00 	fconsts	s23, #112
  48710c:	eddf8af1 	flds	s17, [pc, #964]
  487110:	e1a04000 	mov	r4, r0
  487114:	e24ddf62 	sub	sp, sp, #392	; 0x188
  487118:	e3a02000 	mov	r2, #0	; 0x0
  48711c:	e3a05000 	mov	r5, #0	; 0x0
  487120:	ebfd0efc 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  487124:	e5943024 	ldr	r3, [r4, #36]
  487128:	e3a06001 	mov	r6, #1	; 0x1
  48712c:	edcd8a1f 	fsts	s17, [sp, #124]
  487130:	edcd8a20 	fsts	s17, [sp, #128]
  487134:	edcd8a21 	fsts	s17, [sp, #132]
  487138:	edcd8a22 	fsts	s17, [sp, #136]
  48713c:	edcd8a23 	fsts	s17, [sp, #140]
  487140:	edcd8a24 	fsts	s17, [sp, #144]
  487144:	edcd8a25 	fsts	s17, [sp, #148]
  487148:	edcd8a26 	fsts	s17, [sp, #152]
  48714c:	edcd8a2b 	fsts	s17, [sp, #172]
  487150:	edcd8a2c 	fsts	s17, [sp, #176]
  487154:	e1a00003 	mov	r0, r3
  487158:	e58d50a4 	str	r5, [sp, #164]
  48715c:	edcdba2a 	fsts	s23, [sp, #168]
  487160:	e5cd609c 	strb	r6, [sp, #156]
  487164:	ed9f9adc 	flds	s18, [pc, #880]
  487168:	e5cd609d 	strb	r6, [sp, #157]
  48716c:	e1a0800d 	mov	r8, sp
  487170:	e5cd509e 	strb	r5, [sp, #158]
  487174:	e5cd509f 	strb	r5, [sp, #159]
  487178:	e58d5078 	str	r5, [sp, #120]
  48717c:	e5cd60a0 	strb	r6, [sp, #160]
  487180:	e5933000 	ldr	r3, [r3]
  487184:	e1a0e00f 	mov	lr, pc
  487188:	e593f044 	ldr	pc, [r3, #68]
  48718c:	e1a01004 	mov	r1, r4
  487190:	e5943000 	ldr	r3, [r4]
  487194:	e59f734c 	ldr	r7, [pc, #844]	; 4874e8 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3e8>
  487198:	e08f7007 	add	r7, pc, r7
  48719c:	e1a02000 	mov	r2, r0
  4871a0:	e28d0f5b 	add	r0, sp, #364	; 0x16c
  4871a4:	edd29a05 	flds	s19, [r2, #20]
  4871a8:	ed92aa02 	flds	s20, [r2, #8]
  4871ac:	ed92fa00 	flds	s30, [r2]
  4871b0:	edd2fa01 	flds	s31, [r2, #4]
  4871b4:	ed92ea03 	flds	s28, [r2, #12]
  4871b8:	edd2ea04 	flds	s29, [r2, #16]
  4871bc:	e1a0e00f 	mov	lr, pc
  4871c0:	e593f06c 	ldr	pc, [r3, #108]
  4871c4:	e28d0e16 	add	r0, sp, #352	; 0x160
  4871c8:	e1a01004 	mov	r1, r4
  4871cc:	e5943000 	ldr	r3, [r4]
  4871d0:	edddaa5d 	flds	s21, [sp, #372]
  4871d4:	e1a0e00f 	mov	lr, pc
  4871d8:	e593f06c 	ldr	pc, [r3, #108]
  4871dc:	e59f1308 	ldr	r1, [pc, #776]	; 4874ec <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3ec>
  4871e0:	e3a0202c 	mov	r2, #44	; 0x2c
  4871e4:	e1a03006 	mov	r3, r6
  4871e8:	e3a00014 	mov	r0, #20	; 0x14
  4871ec:	e08f1001 	add	r1, pc, r1
  4871f0:	ed9d8a5a 	flds	s16, [sp, #360]
  4871f4:	ebfc142c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4871f8:	ee7aaa2a 	fadds	s21, s20, s21
  4871fc:	e59f22ec 	ldr	r2, [pc, #748]	; 4874f0 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3f0>
  487200:	e28d1078 	add	r1, sp, #120	; 0x78
  487204:	e7972002 	ldr	r2, [r7, r2]
  487208:	ee398a88 	fadds	s16, s19, s16
  48720c:	e1a03000 	mov	r3, r0
  487210:	edc0aa01 	fsts	s21, [r0, #4]
  487214:	ed808a02 	fsts	s16, [r0, #8]
  487218:	e5804000 	str	r4, [r0]
  48721c:	e580500c 	str	r5, [r0, #12]
  487220:	e5805010 	str	r5, [r0, #16]
  487224:	e5920000 	ldr	r0, [r2]
  487228:	e58d30a4 	str	r3, [sp, #164]
  48722c:	eb1392b2 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  487230:	e3e03000 	mvn	r3, #0	; 0x0
  487234:	e59f22b8 	ldr	r2, [pc, #696]	; 4874f4 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3f4>
  487238:	e1cd3db0 	strh	r3, [sp, #208]
  48723c:	edcd8a31 	fsts	s17, [sp, #196]
  487240:	e59f32b0 	ldr	r3, [pc, #688]	; 4874f8 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3f8>
  487244:	edcd8a32 	fsts	s17, [sp, #200]
  487248:	e7972002 	ldr	r2, [r7, r2]
  48724c:	edcd8a03 	fsts	s17, [sp, #12]
  487250:	edcd8a04 	fsts	s17, [sp, #16]
  487254:	e58d5074 	str	r5, [sp, #116]
  487258:	e7973003 	ldr	r3, [r7, r3]
  48725c:	e2822008 	add	r2, r2, #8	; 0x8
  487260:	e58d50b8 	str	r5, [sp, #184]
  487264:	e1a01004 	mov	r1, r4
  487268:	e58d20b4 	str	r2, [sp, #180]
  48726c:	eddf7a9b 	flds	s15, [pc, #620]
  487270:	e58d50bc 	str	r5, [sp, #188]
  487274:	edcd7a30 	fsts	s15, [sp, #192]
  487278:	e1cd6cbe 	strh	r6, [sp, #206]
  48727c:	eddf7a98 	flds	s15, [pc, #608]
  487280:	e1cd5db2 	strh	r5, [sp, #210]
  487284:	edcd7a02 	fsts	s15, [sp, #8]
  487288:	e5cd50cc 	strb	r5, [sp, #204]
  48728c:	e2833008 	add	r3, r3, #8	; 0x8
  487290:	e88d0048 	stm	sp, {r3, r6}
  487294:	e5943000 	ldr	r3, [r4]
  487298:	e584006c 	str	r0, [r4, #108]
  48729c:	e28d0f55 	add	r0, sp, #340	; 0x154
  4872a0:	e1a0e00f 	mov	lr, pc
  4872a4:	e593f06c 	ldr	pc, [r3, #108]
  4872a8:	eddd7a57 	flds	s15, [sp, #348]
  4872ac:	ee797aa7 	fadds	s15, s19, s15
  4872b0:	e5943000 	ldr	r3, [r4]
  4872b4:	e28d0f52 	add	r0, sp, #328	; 0x148
  4872b8:	e1a01004 	mov	r1, r4
  4872bc:	eec77a89 	fdivs	s15, s15, s18
  4872c0:	edcd7a35 	fsts	s15, [sp, #212]
  4872c4:	e1a0e00f 	mov	lr, pc
  4872c8:	e593f06c 	ldr	pc, [r3, #108]
  4872cc:	eddd7a54 	flds	s15, [sp, #336]
  4872d0:	ee799aa7 	fadds	s19, s19, s15
  4872d4:	e5943000 	ldr	r3, [r4]
  4872d8:	e28d0f4f 	add	r0, sp, #316	; 0x13c
  4872dc:	e1a01004 	mov	r1, r4
  4872e0:	eec97a89 	fdivs	s15, s19, s18
  4872e4:	edcd7a36 	fsts	s15, [sp, #216]
  4872e8:	e1a0e00f 	mov	lr, pc
  4872ec:	e593f06c 	ldr	pc, [r3, #108]
  4872f0:	eddd7a51 	flds	s15, [sp, #324]
  4872f4:	ee7a7a27 	fadds	s15, s20, s15
  4872f8:	e5943000 	ldr	r3, [r4]
  4872fc:	e28d0e13 	add	r0, sp, #304	; 0x130
  487300:	e1a01004 	mov	r1, r4
  487304:	eec77a89 	fdivs	s15, s15, s18
  487308:	edcd7a37 	fsts	s15, [sp, #220]
  48730c:	e1a0e00f 	mov	lr, pc
  487310:	e593f06c 	ldr	pc, [r3, #108]
  487314:	eddd7a4e 	flds	s15, [sp, #312]
  487318:	ee3aaa27 	fadds	s20, s20, s15
  48731c:	edcd8a31 	fsts	s17, [sp, #196]
  487320:	e3e03000 	mvn	r3, #0	; 0x0
  487324:	e1cd6cbe 	strh	r6, [sp, #206]
  487328:	e1cd3db0 	strh	r3, [sp, #208]
  48732c:	edcdba32 	fsts	s23, [sp, #200]
  487330:	e58dd0b8 	str	sp, [sp, #184]
  487334:	e1a00004 	mov	r0, r4
  487338:	e5943000 	ldr	r3, [r4]
  48733c:	eeca7a09 	fdivs	s15, s20, s18
  487340:	edcd7a38 	fsts	s15, [sp, #224]
  487344:	e1a0e00f 	mov	lr, pc
  487348:	e593f070 	ldr	pc, [r3, #112]
  48734c:	ed90ba01 	flds	s22, [r0, #4]
  487350:	ee7bca0b 	fadds	s25, s22, s22
  487354:	ed90ca03 	flds	s24, [r0, #12]
  487358:	ed907a00 	flds	s14, [r0]
  48735c:	ed908a02 	flds	s16, [r0, #8]
  487360:	ee6c7a8c 	fmuls	s15, s25, s24
  487364:	ee77aa07 	fadds	s21, s14, s14
  487368:	ee5a7a88 	fmscs	s15, s21, s16
  48736c:	ee786a08 	fadds	s13, s16, s16
  487370:	eef47aeb 	fcmpes	s15, s23
  487374:	ee678a2a 	fmuls	s17, s14, s21
  487378:	eef1fa10 	fmstat
  48737c:	ce1b0a90 	fmrsgt	r0, s23
  487380:	ee26aa8c 	fmuls	s20, s13, s24
  487384:	ee289a26 	fmuls	s18, s16, s13
  487388:	ee6a9a8b 	fmuls	s19, s21, s22
  48738c:	ca000004 	bgt	4873a4 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x2a4>
  487390:	eebf7a00 	fconsts	s14, #240
  487394:	eef47ac7 	fcmpes	s15, s14
  487398:	eef1fa10 	fmstat
  48739c:	4e170a10 	fmrsmi	r0, s14
  4873a0:	5a0000bd 	bpl	48769c <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x59c>
  4873a4:	ebfba438 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  4873a8:	ee050a90 	fmsr	s11, r0
  4873ac:	eef17a65 	fnegs	s15, s11
  4873b0:	eeb76ae7 	fcvtds	d6, s15
  4873b4:	ec510b16 	vmov	r0, r1, d6
  4873b8:	ebfba523 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4873bc:	ec410b17 	vmov	d7, r0, r1
  4873c0:	eeb76b00 	fconstd	d6, #112
  4873c4:	ee86db07 	fdivd	d13, d6, d7
  4873c8:	eef7ba00 	fconsts	s23, #112
  4873cc:	ee6c7a88 	fmuls	s15, s25, s16
  4873d0:	ee4bba6c 	fnmacs	s23, s22, s25
  4873d4:	ee4a7a8c 	fmacs	s15, s21, s24
  4873d8:	ee7b8ae8 	fsubs	s17, s23, s17
  4873dc:	eeb76ae7 	fcvtds	d6, s15
  4873e0:	eeb77ae8 	fcvtds	d7, s17
  4873e4:	ee2d5b06 	fmuld	d5, d13, d6
  4873e8:	ee2d6b07 	fmuld	d6, d13, d7
  4873ec:	ec510b15 	vmov	r0, r1, d5
  4873f0:	ee39aa8a 	fadds	s20, s19, s20
  4873f4:	ec532b16 	vmov	r2, r3, d6
  4873f8:	ebfba489 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4873fc:	ee3b9ac9 	fsubs	s18, s23, s18
  487400:	eeb7aaca 	fcvtds	d10, s20
  487404:	eeb79ac9 	fcvtds	d9, s18
  487408:	ee2d5b0a 	fmuld	d5, d13, d10
  48740c:	ee2d7b09 	fmuld	d7, d13, d9
  487410:	ec532b17 	vmov	r2, r3, d7
  487414:	ec510b15 	vmov	r0, r1, d5
  487418:	ebfba481 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  48741c:	ed9f7b29 	vldr	d7, [pc, #164]	; 4874c8 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3c8>
  487420:	ec410b16 	vmov	d6, r0, r1
  487424:	ee267b07 	fmuld	d7, d6, d7
  487428:	eeb57bc0 	fcmpezd	d7
  48742c:	eef1fa10 	fmstat
  487430:	4d9f6b26 	vldrmi	d6, [pc, #152]	; 4874d0 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3d0>
  487434:	4e377b06 	fadddmi	d7, d7, d6
  487438:	eef76a00 	fconsts	s13, #112
  48743c:	e3a03000 	mov	r3, #0	; 0x0
  487440:	e594006c 	ldr	r0, [r4, #108]
  487444:	e28d2f49 	add	r2, sp, #292	; 0x124
  487448:	e1a01003 	mov	r1, r3
  48744c:	e58d3124 	str	r3, [sp, #292]
  487450:	e58d3128 	str	r3, [sp, #296]
  487454:	ed9f8a20 	flds	s16, [pc, #128]
  487458:	e28d50d4 	add	r5, sp, #212	; 0xd4
  48745c:	e28d60e4 	add	r6, sp, #228	; 0xe4
  487460:	e28da0b4 	add	sl, sp, #180	; 0xb4
  487464:	eef7abc7 	fcvtsd	s21, d7
  487468:	edcd6a4b 	fsts	s13, [sp, #300]
  48746c:	eb138a9d 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  487470:	e28d0f46 	add	r0, sp, #280	; 0x118
  487474:	e1a01004 	mov	r1, r4
  487478:	e5943000 	ldr	r3, [r4]
  48747c:	e594906c 	ldr	r9, [r4, #108]
  487480:	e1a0e00f 	mov	lr, pc
  487484:	e593f06c 	ldr	pc, [r3, #108]
  487488:	eddd7a46 	flds	s15, [sp, #280]
  48748c:	e5943000 	ldr	r3, [r4]
  487490:	e28d0f43 	add	r0, sp, #268	; 0x10c
  487494:	e1a01004 	mov	r1, r4
  487498:	eec78a88 	fdivs	s17, s15, s16
  48749c:	e1a0e00f 	mov	lr, pc
  4874a0:	e593f06c 	ldr	pc, [r3, #108]
  4874a4:	eddd7a44 	flds	s15, [sp, #272]
  4874a8:	e1a00009 	mov	r0, r9
  4874ac:	e28d1d06 	add	r1, sp, #384	; 0x180
  4874b0:	eec77a88 	fdivs	s15, s15, s16
  4874b4:	edcd8a60 	fsts	s17, [sp, #384]
  4874b8:	ee8eaa08 	fdivs	s20, s28, s16
  4874bc:	edcd7a61 	fsts	s15, [sp, #388]
  4874c0:	ea000010 	b	487508 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x408>
  4874c4:	e320f000 	nop	{0}
  4874c8:	1a63c1f8 	.word	0x1a63c1f8
  4874cc:	404ca5dc 	.word	0x404ca5dc
  4874d0:	00000000 	.word	0x00000000
  4874d4:	40768000 	.word	0x40768000
  4874d8:	00000000 	.word	0x00000000
  4874dc:	42c80000 	.word	0x42c80000
  4874e0:	3e4ccccd 	.word	0x3e4ccccd
  4874e4:	3c23d70a 	.word	0x3c23d70a
  4874e8:	009fe30c 	.word	0x009fe30c
  4874ec:	008b1cc4 	.word	0x008b1cc4
  4874f0:	0000192c 	.word	0x0000192c
  4874f4:	000026a0 	.word	0x000026a0
  4874f8:	00001828 	.word	0x00001828
  4874fc:	000008a8 	.word	0x000008a8
  487500:	bc8efa35 	.word	0xbc8efa35
  487504:	3c8efa35 	.word	0x3c8efa35
  487508:	ed5f7a04 	flds	s15, [pc, #-16]
  48750c:	eecf8a08 	fdivs	s17, s30, s16
  487510:	eece9a88 	fdivs	s19, s29, s16
  487514:	ee8f9a88 	fdivs	s18, s31, s16
  487518:	ee6a6aa7 	fmuls	s13, s21, s15
  48751c:	ee162a90 	fmrs	r2, s13
  487520:	eb138ace 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  487524:	e1a03005 	mov	r3, r5
  487528:	e3a02002 	mov	r2, #2	; 0x2
  48752c:	e1a0000d 	mov	r0, sp
  487530:	e1a01006 	mov	r1, r6
  487534:	edcd8a3b 	fsts	s17, [sp, #236]
  487538:	ed8daa39 	fsts	s20, [sp, #228]
  48753c:	edcd9a3a 	fsts	s19, [sp, #232]
  487540:	edcd9a3c 	fsts	s19, [sp, #240]
  487544:	eb1383a5 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  487548:	e1a0100a 	mov	r1, sl
  48754c:	e594006c 	ldr	r0, [r4, #108]
  487550:	eb1388e3 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  487554:	e1a03005 	mov	r3, r5
  487558:	e3a02002 	mov	r2, #2	; 0x2
  48755c:	e1a0000d 	mov	r0, sp
  487560:	e1a01006 	mov	r1, r6
  487564:	edcd8a39 	fsts	s17, [sp, #228]
  487568:	edcd8a3b 	fsts	s17, [sp, #236]
  48756c:	edcd9a3a 	fsts	s19, [sp, #232]
  487570:	ed8d9a3c 	fsts	s18, [sp, #240]
  487574:	eb138399 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  487578:	e1a0100a 	mov	r1, sl
  48757c:	e594006c 	ldr	r0, [r4, #108]
  487580:	eb1388d7 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  487584:	e1a03005 	mov	r3, r5
  487588:	e3a02002 	mov	r2, #2	; 0x2
  48758c:	e1a0000d 	mov	r0, sp
  487590:	e1a01006 	mov	r1, r6
  487594:	edcd8a39 	fsts	s17, [sp, #228]
  487598:	ed8d9a3a 	fsts	s18, [sp, #232]
  48759c:	ed8daa3b 	fsts	s20, [sp, #236]
  4875a0:	ed8d9a3c 	fsts	s18, [sp, #240]
  4875a4:	eb13838d 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4875a8:	e1a0100a 	mov	r1, sl
  4875ac:	e594006c 	ldr	r0, [r4, #108]
  4875b0:	eb1388cb 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4875b4:	e3a02002 	mov	r2, #2	; 0x2
  4875b8:	e1a03005 	mov	r3, r5
  4875bc:	e1a0000d 	mov	r0, sp
  4875c0:	e1a01006 	mov	r1, r6
  4875c4:	ed8d9a3a 	fsts	s18, [sp, #232]
  4875c8:	ed8daa3b 	fsts	s20, [sp, #236]
  4875cc:	edcd9a3c 	fsts	s19, [sp, #240]
  4875d0:	ed8daa39 	fsts	s20, [sp, #228]
  4875d4:	eb138381 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4875d8:	e1a0100a 	mov	r1, sl
  4875dc:	e594006c 	ldr	r0, [r4, #108]
  4875e0:	eb1388bf 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4875e4:	e28d0c01 	add	r0, sp, #256	; 0x100
  4875e8:	e1a01004 	mov	r1, r4
  4875ec:	e5943000 	ldr	r3, [r4]
  4875f0:	e594506c 	ldr	r5, [r4, #108]
  4875f4:	e1a0e00f 	mov	lr, pc
  4875f8:	e593f06c 	ldr	pc, [r3, #108]
  4875fc:	e5943000 	ldr	r3, [r4]
  487600:	e28d00f4 	add	r0, sp, #244	; 0xf4
  487604:	e1a01004 	mov	r1, r4
  487608:	eddd7a40 	flds	s15, [sp, #256]
  48760c:	eec78a88 	fdivs	s17, s15, s16
  487610:	e1a0e00f 	mov	lr, pc
  487614:	e593f06c 	ldr	pc, [r3, #108]
  487618:	eddd7a3e 	flds	s15, [sp, #248]
  48761c:	ed1f7a48 	flds	s14, [pc, #-288]
  487620:	e1a00005 	mov	r0, r5
  487624:	e28d1f5e 	add	r1, sp, #376	; 0x178
  487628:	eec77a88 	fdivs	s15, s15, s16
  48762c:	edcd8a5e 	fsts	s17, [sp, #376]
  487630:	ee2a5a87 	fmuls	s10, s21, s14
  487634:	edcd7a5f 	fsts	s15, [sp, #380]
  487638:	ee152a10 	fmrs	r2, s10
  48763c:	eb138a87 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  487640:	e5943024 	ldr	r3, [r4, #36]
  487644:	e3530000 	cmp	r3, #0	; 0x0
  487648:	0a000010 	beq	487690 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x590>
  48764c:	e51f2158 	ldr	r2, [pc, #-344]	; 4874fc <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x3fc>
  487650:	e7972002 	ldr	r2, [r7, r2]
  487654:	e5d22000 	ldrb	r2, [r2]
  487658:	e3520000 	cmp	r2, #0	; 0x0
  48765c:	0a00000b 	beq	487690 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x590>
  487660:	e1a00003 	mov	r0, r3
  487664:	e5933000 	ldr	r3, [r3]
  487668:	e1a0e00f 	mov	lr, pc
  48766c:	e593f07c 	ldr	pc, [r3, #124]
  487670:	e5943024 	ldr	r3, [r4, #36]
  487674:	e3530000 	cmp	r3, #0	; 0x0
  487678:	0a00001c 	beq	4876f0 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x5f0>
  48767c:	e1a00003 	mov	r0, r3
  487680:	e3a01001 	mov	r1, #1	; 0x1
  487684:	e5933000 	ldr	r3, [r3]
  487688:	e1a0e00f 	mov	lr, pc
  48768c:	e593f054 	ldr	pc, [r3, #84]
  487690:	e28ddf62 	add	sp, sp, #392	; 0x188
  487694:	ecbd8b10 	vldmia	sp!, {d8-d15}
  487698:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  48769c:	ee170a90 	fmrs	r0, s15
  4876a0:	ebfba379 	bl	37048c <_ZN3glf11GlobalsBaseD1Ev-0x10bc>
  4876a4:	ee050a10 	fmsr	s10, r0
  4876a8:	eef17a45 	fnegs	s15, s10
  4876ac:	eeb76ae7 	fcvtds	d6, s15
  4876b0:	ec510b16 	vmov	r0, r1, d6
  4876b4:	ebfba464 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4876b8:	ed9f6b16 	vldr	d6, [pc, #88]	; 487718 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x618>
  4876bc:	ec410b17 	vmov	d7, r0, r1
  4876c0:	eeb05bc7 	fabsd	d5, d7
  4876c4:	eeb45bc6 	fcmped	d5, d6
  4876c8:	eef1fa10 	fmstat
  4876cc:	caffff3b 	bgt	4873c0 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x2c0>
  4876d0:	ee7b8ae8 	fsubs	s17, s23, s17
  4876d4:	ee389ac9 	fsubs	s18, s17, s18
  4876d8:	ee799aca 	fsubs	s19, s19, s20
  4876dc:	eeb77ac9 	fcvtds	d7, s18
  4876e0:	eef19a69 	fnegs	s19, s19
  4876e4:	ec532b17 	vmov	r2, r3, d7
  4876e8:	eeb75ae9 	fcvtds	d5, s19
  4876ec:	eaffff48 	b	487414 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x314>
  4876f0:	e59f0028 	ldr	r0, [pc, #40]	; 487720 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x620>
  4876f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4876f8:	e59f2024 	ldr	r2, [pc, #36]	; 487724 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x624>
  4876fc:	e59f3024 	ldr	r3, [pc, #36]	; 487728 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x628>
  487700:	e08f0000 	add	r0, pc, r0
  487704:	e08f2002 	add	r2, pc, r2
  487708:	e08f3003 	add	r3, pc, r3
  48770c:	ebfba71b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  487710:	e5943024 	ldr	r3, [r4, #36]
  487714:	eaffffd8 	b	48767c <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x57c>
  487718:	e2308c3a 	.word	0xe2308c3a
  48771c:	3e45798e 	.word	0x3e45798e
  487720:	008a2694 	.word	0x008a2694
  487724:	008b1dfc 	.word	0x008b1dfc
  487728:	008a26c8 	.word	0x008a26c8
