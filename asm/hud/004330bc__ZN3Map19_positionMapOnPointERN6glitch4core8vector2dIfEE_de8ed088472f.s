/* _ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE
 * Map::_positionMapOnPoint(glitch::core::vector2d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10950
 * Address: 0x004330bc  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10950
 * Status: analysis listing
 */

004330bc <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE>:
  4330bc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4330c0:	ed2d8b02 	vstmdb	sp!, {d8}
  4330c4:	e59f4260 	ldr	r4, [pc, #608]	; 43332c <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x270>
  4330c8:	eddf7a94 	flds	s15, [pc, #592]
  4330cc:	e59f325c 	ldr	r3, [pc, #604]	; 433330 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x274>
  4330d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4330d4:	e08f4004 	add	r4, pc, r4
  4330d8:	e59f6254 	ldr	r6, [pc, #596]	; 433334 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x278>
  4330dc:	e1a05000 	mov	r5, r0
  4330e0:	e28d1004 	add	r1, sp, #4	; 0x4
  4330e4:	e7943003 	ldr	r3, [r4, r3]
  4330e8:	e1a0200d 	mov	r2, sp
  4330ec:	edcd7a00 	fsts	s15, [sp]
  4330f0:	edcd7a01 	fsts	s15, [sp, #4]
  4330f4:	eef78a00 	fconsts	s17, #112
  4330f8:	e5930000 	ldr	r0, [r3]
  4330fc:	ebfd964c 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  433100:	e7947006 	ldr	r7, [r4, r6]
  433104:	ed955a01 	flds	s10, [r5, #4]
  433108:	ed956a00 	flds	s12, [r5]
  43310c:	e5975000 	ldr	r5, [r7]
  433110:	ed957a0d 	flds	s14, [r5, #52]
  433114:	edd56a0f 	flds	s13, [r5, #60]
  433118:	edd57a0c 	flds	s15, [r5, #48]
  43311c:	edd55a0e 	flds	s11, [r5, #56]
  433120:	e5953000 	ldr	r3, [r5]
  433124:	ee766ac7 	fsubs	s13, s13, s14
  433128:	e3530000 	cmp	r3, #0	; 0x0
  43312c:	11a07005 	movne	r7, r5
  433130:	ee357a47 	fsubs	s14, s10, s14
  433134:	eec76a26 	fdivs	s13, s14, s13
  433138:	ee357ae7 	fsubs	s14, s11, s15
  43313c:	ee767a67 	fsubs	s15, s12, s15
  433140:	ee788ae6 	fsubs	s17, s17, s13
  433144:	ee878a87 	fdivs	s16, s15, s14
  433148:	0a000069 	beq	4332f4 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x238>
  43314c:	edd35a06 	flds	s11, [r3, #24]
  433150:	eef85ae5 	fsitos	s11, s11
  433154:	ed936a07 	flds	s12, [r3, #28]
  433158:	e59f31d8 	ldr	r3, [pc, #472]	; 433338 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x27c>
  43315c:	e305c556 	movw	ip, #21846	; 0x5556
  433160:	e345c555 	movt	ip, #21845	; 0x5555
  433164:	e7943003 	ldr	r3, [r4, r3]
  433168:	eeb86ac6 	fsitos	s12, s12
  43316c:	e5932000 	ldr	r2, [r3]
  433170:	ee042a10 	fmsr	s8, r2
  433174:	e5933004 	ldr	r3, [r3, #4]
  433178:	e0c5129c 	smull	r1, r5, ip, r2
  43317c:	e3530000 	cmp	r3, #0	; 0x0
  433180:	e283a007 	add	sl, r3, #7	; 0x7
  433184:	a1a0a003 	movge	sl, r3
  433188:	ee287a25 	fmuls	s14, s16, s11
  43318c:	e1a0a1ca 	asr	sl, sl, #3
  433190:	e0455fc2 	sub	r5, r5, r2, asr #31
  433194:	e2659000 	rsb	r9, r5, #0	; 0x0
  433198:	ee687a86 	fmuls	s15, s17, s12
  43319c:	eebd7ac7 	ftosizs	s14, s14
  4331a0:	eefd7ae7 	ftosizs	s15, s15
  4331a4:	eefe6a00 	fconsts	s13, #224
  4331a8:	eef84ac4 	fsitos	s9, s8
  4331ac:	ee043a10 	fmsr	s8, r3
  4331b0:	eeb87ac7 	fsitos	s14, s14
  4331b4:	eef87ae7 	fsitos	s15, s15
  4331b8:	eeb85ac4 	fsitos	s10, s8
  4331bc:	ee047aa6 	fmacs	s14, s9, s13
  4331c0:	ee457a26 	fmacs	s15, s10, s13
  4331c4:	eebd7ac7 	ftosizs	s14, s14
  4331c8:	eefd7ae7 	ftosizs	s15, s15
  4331cc:	ee170a10 	fmrs	r0, s14
  4331d0:	e1500009 	cmp	r0, r9
  4331d4:	b0898002 	addlt	r8, r9, r2
  4331d8:	b1a00009 	movlt	r0, r9
  4331dc:	ee171a90 	fmrs	r1, s15
  4331e0:	ba000013 	blt	433234 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x178>
  4331e4:	eeb77a00 	fconsts	s14, #112
  4331e8:	eddd6a01 	flds	s13, [sp, #4]
  4331ec:	e0cc859c 	smull	r8, ip, ip, r5
  4331f0:	e0808002 	add	r8, r0, r2
  4331f4:	ee048a10 	fmsr	s8, r8
  4331f8:	e04ccfc5 	sub	ip, ip, r5, asr #31
  4331fc:	ee07ca90 	fmsr	s15, ip
  433200:	ee766ac7 	fsubs	s13, s13, s14
  433204:	ed9f7a46 	flds	s14, [pc, #280]
  433208:	ee465a87 	fmacs	s11, s13, s14
  43320c:	eef87ae7 	fsitos	s15, s15
  433210:	ee357aa7 	fadds	s14, s11, s15
  433214:	eef86ac4 	fsitos	s13, s8
  433218:	eef46ac7 	fcmpes	s13, s14
  43321c:	eef1fa10 	fmstat
  433220:	ce755ae4 	fsubsgt	s11, s11, s9
  433224:	ce777aa5 	faddsgt	s15, s15, s11
  433228:	cefd7ae7 	ftosizsgt	s15, s15
  43322c:	ce170a90 	fmrsgt	r0, s15
  433230:	c0808002 	addgt	r8, r0, r2
  433234:	e26a2000 	rsb	r2, sl, #0	; 0x0
  433238:	e1510002 	cmp	r1, r2
  43323c:	b082c003 	addlt	ip, r2, r3
  433240:	b1a01002 	movlt	r1, r2
  433244:	ba000011 	blt	433290 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x1d4>
  433248:	eef77a00 	fconsts	s15, #112
  43324c:	ed9d7a00 	flds	s14, [sp]
  433250:	ee05aa90 	fmsr	s11, sl
  433254:	e081c003 	add	ip, r1, r3
  433258:	ee04ca10 	fmsr	s8, ip
  43325c:	ee377a67 	fsubs	s14, s14, s15
  433260:	eddf7a30 	flds	s15, [pc, #192]
  433264:	ee076a27 	fmacs	s12, s14, s15
  433268:	eef87ae5 	fsitos	s15, s11
  43326c:	ee367a27 	fadds	s14, s12, s15
  433270:	eef86ac4 	fsitos	s13, s8
  433274:	eef46ac7 	fcmpes	s13, s14
  433278:	eef1fa10 	fmstat
  43327c:	ce366a45 	fsubsgt	s12, s12, s10
  433280:	ce777a86 	faddsgt	s15, s15, s12
  433284:	cefd7ae7 	ftosizsgt	s15, s15
  433288:	ce171a90 	fmrsgt	r1, s15
  43328c:	c081c003 	addgt	ip, r1, r3
  433290:	eeb77a00 	fconsts	s14, #112
  433294:	e59f30a0 	ldr	r3, [pc, #160]	; 43333c <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x280>
  433298:	e7942006 	ldr	r2, [r4, r6]
  43329c:	eddf7a1f 	flds	s15, [pc, #124]
  4332a0:	e59f5098 	ldr	r5, [pc, #152]	; 433340 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x284>
  4332a4:	e7943003 	ldr	r3, [r4, r3]
  4332a8:	e7944005 	ldr	r4, [r4, r5]
  4332ac:	e8831103 	stm	r3, {r0, r1, r8, ip}
  4332b0:	ed847a00 	fsts	s14, [r4]
  4332b4:	ed877a02 	fsts	s14, [r7, #8]
  4332b8:	e5921000 	ldr	r1, [r2]
  4332bc:	edc17a05 	fsts	s15, [r1, #20]
  4332c0:	edc17a04 	fsts	s15, [r1, #16]
  4332c4:	e5931000 	ldr	r1, [r3]
  4332c8:	e5922000 	ldr	r2, [r2]
  4332cc:	e5821020 	str	r1, [r2, #32]
  4332d0:	e5931004 	ldr	r1, [r3, #4]
  4332d4:	e5821024 	str	r1, [r2, #36]
  4332d8:	e5931008 	ldr	r1, [r3, #8]
  4332dc:	e5821028 	str	r1, [r2, #40]
  4332e0:	e593300c 	ldr	r3, [r3, #12]
  4332e4:	e582302c 	str	r3, [r2, #44]
  4332e8:	e28dd008 	add	sp, sp, #8	; 0x8
  4332ec:	ecbd8b02 	vldmia	sp!, {d8}
  4332f0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4332f4:	e59f0048 	ldr	r0, [pc, #72]	; 433344 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x288>
  4332f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4332fc:	e59f2044 	ldr	r2, [pc, #68]	; 433348 <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x28c>
  433300:	e59f3044 	ldr	r3, [pc, #68]	; 43334c <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x290>
  433304:	e08f0000 	add	r0, pc, r0
  433308:	e08f2002 	add	r2, pc, r2
  43330c:	e08f3003 	add	r3, pc, r3
  433310:	ebfcf81a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433314:	e5977000 	ldr	r7, [r7]
  433318:	e5953000 	ldr	r3, [r5]
  43331c:	eaffff8a 	b	43314c <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x90>
  433320:	00000000 	.word	0x00000000
  433324:	43f00000 	.word	0x43f00000
  433328:	43a00000 	.word	0x43a00000
  43332c:	00a523d0 	.word	0x00a523d0
  433330:	000047e0 	.word	0x000047e0
  433334:	00003544 	.word	0x00003544
  433338:	00002228 	.word	0x00002228
  43333c:	00003378 	.word	0x00003378
  433340:	0000327c 	.word	0x0000327c
  433344:	008f6a90 	.word	0x008f6a90
  433348:	00903d9c 	.word	0x00903d9c
  43334c:	008f6ac4 	.word	0x008f6ac4
