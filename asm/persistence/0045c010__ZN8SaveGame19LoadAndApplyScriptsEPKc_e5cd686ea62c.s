/* _ZN8SaveGame19LoadAndApplyScriptsEPKc
 * SaveGame::LoadAndApplyScripts(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36387
 * Address: 0x0045c010  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36387
 * Status: analysis listing
 */

0045c010 <_ZN8SaveGame19LoadAndApplyScriptsEPKc>:
  45c010:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45c014:	e59f2380 	ldr	r2, [pc, #896]	; 45c39c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x38c>
  45c018:	e24dde61 	sub	sp, sp, #1552	; 0x610
  45c01c:	e59f437c 	ldr	r4, [pc, #892]	; 45c3a0 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x390>
  45c020:	e24dd004 	sub	sp, sp, #4	; 0x4
  45c024:	e1a05000 	mov	r5, r0
  45c028:	e08f4004 	add	r4, pc, r4
  45c02c:	e28d7060 	add	r7, sp, #96	; 0x60
  45c030:	e58d2004 	str	r2, [sp, #4]
  45c034:	e2477004 	sub	r7, r7, #4	; 0x4
  45c038:	e59dc004 	ldr	ip, [sp, #4]
  45c03c:	e3a02081 	mov	r2, #129	; 0x81
  45c040:	e1a00007 	mov	r0, r7
  45c044:	e794300c 	ldr	r3, [r4, ip]
  45c048:	e5933000 	ldr	r3, [r3]
  45c04c:	e58d360c 	str	r3, [sp, #1548]
  45c050:	eb0366ba 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45c054:	e1a00007 	mov	r0, r7
  45c058:	eb036791 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  45c05c:	e2506000 	subs	r6, r0, #0	; 0x0
  45c060:	1a00000b 	bne	45c094 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x84>
  45c064:	e1a00007 	mov	r0, r7
  45c068:	eb0366de 	bl	535be8 <_ZN10FileStreamD1Ev>
  45c06c:	e59d2004 	ldr	r2, [sp, #4]
  45c070:	e1a00006 	mov	r0, r6
  45c074:	e7943002 	ldr	r3, [r4, r2]
  45c078:	e59d260c 	ldr	r2, [sp, #1548]
  45c07c:	e5933000 	ldr	r3, [r3]
  45c080:	e1520003 	cmp	r2, r3
  45c084:	1a0000c3 	bne	45c398 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x388>
  45c088:	e28ddf85 	add	sp, sp, #532	; 0x214
  45c08c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45c090:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45c094:	e28d6040 	add	r6, sp, #64	; 0x40
  45c098:	e3a02000 	mov	r2, #0	; 0x0
  45c09c:	e1a00006 	mov	r0, r6
  45c0a0:	e1a01007 	mov	r1, r7
  45c0a4:	eb036470 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45c0a8:	e1a01006 	mov	r1, r6
  45c0ac:	e1a00005 	mov	r0, r5
  45c0b0:	ebffd902 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45c0b4:	e59f02e8 	ldr	r0, [pc, #744]	; 45c3a4 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x394>
  45c0b8:	e08f0000 	add	r0, pc, r0
  45c0bc:	eb12a391 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45c0c0:	e1a00007 	mov	r0, r7
  45c0c4:	eb0367c1 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45c0c8:	e3500000 	cmp	r0, #0	; 0x0
  45c0cc:	d3a06000 	movle	r6, #0	; 0x0
  45c0d0:	da000042 	ble	45c1e0 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x1d0>
  45c0d4:	e59fa2cc 	ldr	sl, [pc, #716]	; 45c3a8 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x398>
  45c0d8:	ebfcd542 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45c0dc:	e28d2e61 	add	r2, sp, #1552	; 0x610
  45c0e0:	e58d2008 	str	r2, [sp, #8]
  45c0e4:	e59d2008 	ldr	r2, [sp, #8]
  45c0e8:	e3a06001 	mov	r6, #1	; 0x1
  45c0ec:	e794300a 	ldr	r3, [r4, sl]
  45c0f0:	e304ce54 	movw	ip, #20052	; 0x4e54
  45c0f4:	e28d9030 	add	r9, sp, #48	; 0x30
  45c0f8:	e59fb2ac 	ldr	fp, [pc, #684]	; 45c3ac <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x39c>
  45c0fc:	e2833008 	add	r3, r3, #8	; 0x8
  45c100:	e52235c0 	str	r3, [r2, #-1472]!
  45c104:	e305334b 	movw	r3, #21323	; 0x534b
  45c108:	e58d2008 	str	r2, [sp, #8]
  45c10c:	e3443d4d 	movt	r3, #19789	; 0x4d4d
  45c110:	e3a02000 	mov	r2, #0	; 0x0
  45c114:	e58d3020 	str	r3, [sp, #32]
  45c118:	e344cd49 	movt	ip, #19785	; 0x4d49
  45c11c:	e58d201c 	str	r2, [sp, #28]
  45c120:	e2499004 	sub	r9, r9, #4	; 0x4
  45c124:	e59f3284 	ldr	r3, [pc, #644]	; 45c3b0 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3a0>
  45c128:	e1a08006 	mov	r8, r6
  45c12c:	e59f2280 	ldr	r2, [pc, #640]	; 45c3b4 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3a4>
  45c130:	e58dc018 	str	ip, [sp, #24]
  45c134:	e305c343 	movw	ip, #21315	; 0x5343
  45c138:	e345c255 	movt	ip, #21077	; 0x5255
  45c13c:	e58dc024 	str	ip, [sp, #36]
  45c140:	e28dce5d 	add	ip, sp, #1488	; 0x5d0
  45c144:	e58d300c 	str	r3, [sp, #12]
  45c148:	e28cc008 	add	ip, ip, #8	; 0x8
  45c14c:	e58d2014 	str	r2, [sp, #20]
  45c150:	e58dc010 	str	ip, [sp, #16]
  45c154:	e1a00005 	mov	r0, r5
  45c158:	e59d1008 	ldr	r1, [sp, #8]
  45c15c:	ebffd8fd 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  45c160:	e3500000 	cmp	r0, #0	; 0x0
  45c164:	0a000030 	beq	45c22c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x21c>
  45c168:	e59d3054 	ldr	r3, [sp, #84]
  45c16c:	e59dc018 	ldr	ip, [sp, #24]
  45c170:	e153000c 	cmp	r3, ip
  45c174:	0a00003b 	beq	45c268 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x258>
  45c178:	ca000056 	bgt	45c2d8 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x2c8>
  45c17c:	e3730003 	cmn	r3, #3	; 0x3
  45c180:	0a00001b 	beq	45c1f4 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x1e4>
  45c184:	e3042458 	movw	r2, #17496	; 0x4458
  45c188:	e344254e 	movt	r2, #17742	; 0x454e
  45c18c:	e1530002 	cmp	r3, r2
  45c190:	0a000025 	beq	45c22c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x21c>
  45c194:	e1a00005 	mov	r0, r5
  45c198:	e3a01000 	mov	r1, #0	; 0x0
  45c19c:	ebffd8c7 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45c1a0:	e1a00007 	mov	r0, r7
  45c1a4:	eb0366fb 	bl	535d98 <_ZN10FileStream5CloseEv>
  45c1a8:	e3780001 	cmn	r8, #1	; 0x1
  45c1ac:	e3a06000 	mov	r6, #0	; 0x0
  45c1b0:	1a000024 	bne	45c248 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x238>
  45c1b4:	e59f01fc 	ldr	r0, [pc, #508]	; 45c3b8 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3a8>
  45c1b8:	e08f0000 	add	r0, pc, r0
  45c1bc:	eb12a351 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45c1c0:	e3560000 	cmp	r6, #0	; 0x0
  45c1c4:	1a000024 	bne	45c25c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x24c>
  45c1c8:	e59f01ec 	ldr	r0, [pc, #492]	; 45c3bc <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3ac>
  45c1cc:	e08f0000 	add	r0, pc, r0
  45c1d0:	eb12a34c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45c1d4:	e794300a 	ldr	r3, [r4, sl]
  45c1d8:	e2833008 	add	r3, r3, #8	; 0x8
  45c1dc:	e58d3050 	str	r3, [sp, #80]
  45c1e0:	e59f31d8 	ldr	r3, [pc, #472]	; 45c3c0 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3b0>
  45c1e4:	e7943003 	ldr	r3, [r4, r3]
  45c1e8:	e2833008 	add	r3, r3, #8	; 0x8
  45c1ec:	e58d3040 	str	r3, [sp, #64]
  45c1f0:	eaffff9b 	b	45c064 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x54>
  45c1f4:	e59dc00c 	ldr	ip, [sp, #12]
  45c1f8:	e1a00005 	mov	r0, r5
  45c1fc:	e59d1010 	ldr	r1, [sp, #16]
  45c200:	e794300c 	ldr	r3, [r4, ip]
  45c204:	e2833008 	add	r3, r3, #8	; 0x8
  45c208:	e58d35d8 	str	r3, [sp, #1496]
  45c20c:	ebffd8fc 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45c210:	e2506000 	subs	r6, r0, #0	; 0x0
  45c214:	1a000020 	bne	45c29c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x28c>
  45c218:	e794300a 	ldr	r3, [r4, sl]
  45c21c:	e2833008 	add	r3, r3, #8	; 0x8
  45c220:	e58d35d8 	str	r3, [sp, #1496]
  45c224:	e3560000 	cmp	r6, #0	; 0x0
  45c228:	1affffc9 	bne	45c154 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x144>
  45c22c:	e1a00005 	mov	r0, r5
  45c230:	e3a01000 	mov	r1, #0	; 0x0
  45c234:	ebffd8a1 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45c238:	e1a00007 	mov	r0, r7
  45c23c:	eb0366d5 	bl	535d98 <_ZN10FileStream5CloseEv>
  45c240:	e3780001 	cmn	r8, #1	; 0x1
  45c244:	0affffda 	beq	45c1b4 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x1a4>
  45c248:	e59f0174 	ldr	r0, [pc, #372]	; 45c3c4 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3b4>
  45c24c:	e08f0000 	add	r0, pc, r0
  45c250:	eb12a32c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45c254:	e3560000 	cmp	r6, #0	; 0x0
  45c258:	0affffda 	beq	45c1c8 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x1b8>
  45c25c:	e59f0164 	ldr	r0, [pc, #356]	; 45c3c8 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x3b8>
  45c260:	e08f0000 	add	r0, pc, r0
  45c264:	eaffffd9 	b	45c1d0 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x1c0>
  45c268:	e59d2014 	ldr	r2, [sp, #20]
  45c26c:	e1a00005 	mov	r0, r5
  45c270:	e1a01009 	mov	r1, r9
  45c274:	e7943002 	ldr	r3, [r4, r2]
  45c278:	e2833008 	add	r3, r3, #8	; 0x8
  45c27c:	e58d302c 	str	r3, [sp, #44]
  45c280:	ebffd8df 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45c284:	e2506000 	subs	r6, r0, #0	; 0x0
  45c288:	1a000007 	bne	45c2ac <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x29c>
  45c28c:	e794300a 	ldr	r3, [r4, sl]
  45c290:	e2833008 	add	r3, r3, #8	; 0x8
  45c294:	e58d302c 	str	r3, [sp, #44]
  45c298:	eaffffe1 	b	45c224 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x214>
  45c29c:	ebfcd4d1 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45c2a0:	e3500000 	cmp	r0, #0	; 0x0
  45c2a4:	159d85e8 	ldrne	r8, [sp, #1512]
  45c2a8:	eaffffda 	b	45c218 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x208>
  45c2ac:	ebfcd4cd 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45c2b0:	e3500000 	cmp	r0, #0	; 0x0
  45c2b4:	0afffff4 	beq	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c2b8:	ebfcd258 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  45c2bc:	e59d301c 	ldr	r3, [sp, #28]
  45c2c0:	e0800103 	add	r0, r0, r3, lsl #2
  45c2c4:	e2833001 	add	r3, r3, #1	; 0x1
  45c2c8:	e58d301c 	str	r3, [sp, #28]
  45c2cc:	e59d3038 	ldr	r3, [sp, #56]
  45c2d0:	e58035ac 	str	r3, [r0, #1452]
  45c2d4:	eaffffec 	b	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c2d8:	e59d2020 	ldr	r2, [sp, #32]
  45c2dc:	e1530002 	cmp	r3, r2
  45c2e0:	0a000017 	beq	45c344 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x334>
  45c2e4:	e59dc024 	ldr	ip, [sp, #36]
  45c2e8:	e153000c 	cmp	r3, ip
  45c2ec:	1affffa8 	bne	45c194 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x184>
  45c2f0:	e794300b 	ldr	r3, [r4, fp]
  45c2f4:	e1a00005 	mov	r0, r5
  45c2f8:	e1a01009 	mov	r1, r9
  45c2fc:	e2833008 	add	r3, r3, #8	; 0x8
  45c300:	e58d302c 	str	r3, [sp, #44]
  45c304:	ebffd8be 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45c308:	e2506000 	subs	r6, r0, #0	; 0x0
  45c30c:	0affffde 	beq	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c310:	ebfcd4b4 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45c314:	e3500000 	cmp	r0, #0	; 0x0
  45c318:	0affffdb 	beq	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c31c:	ebfcd23f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  45c320:	e59d1038 	ldr	r1, [sp, #56]
  45c324:	e1a02008 	mov	r2, r8
  45c328:	eb03f080 	bl	558530 <_ZNK13ScriptManager19getScriptFromSaveIDEii>
  45c32c:	e3500000 	cmp	r0, #0	; 0x0
  45c330:	0affffd5 	beq	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c334:	e3a01002 	mov	r1, #2	; 0x2
  45c338:	e59d203c 	ldr	r2, [sp, #60]
  45c33c:	eb009c6b 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  45c340:	eaffffd1 	b	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c344:	e794300b 	ldr	r3, [r4, fp]
  45c348:	e1a01009 	mov	r1, r9
  45c34c:	e1a00005 	mov	r0, r5
  45c350:	e2833008 	add	r3, r3, #8	; 0x8
  45c354:	e58d302c 	str	r3, [sp, #44]
  45c358:	ebffd8a9 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45c35c:	e1a06000 	mov	r6, r0
  45c360:	eb0012cd 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45c364:	e5903004 	ldr	r3, [r0, #4]
  45c368:	e3530000 	cmp	r3, #0	; 0x0
  45c36c:	0a000007 	beq	45c390 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x380>
  45c370:	eb0012c9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  45c374:	e5900004 	ldr	r0, [r0, #4]
  45c378:	eb05c2d4 	bl	5cced0 <_ZN7Mission15getMissionMasksEv>
  45c37c:	e59d3038 	ldr	r3, [sp, #56]
  45c380:	e3530007 	cmp	r3, #7	; 0x7
  45c384:	d59d203c 	ldrle	r2, [sp, #60]
  45c388:	d7802103 	strle	r2, [r0, r3, lsl #2]
  45c38c:	eaffffbe 	b	45c28c <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x27c>
  45c390:	eb0012c6 	bl	460eb0 <_ZN12StoryManager5setupEv>
  45c394:	eafffff5 	b	45c370 <_ZN8SaveGame19LoadAndApplyScriptsEPKc+0x360>
  45c398:	ebfc51a3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45c39c:	00004038 	.word	0x00004038
  45c3a0:	00a2947c 	.word	0x00a2947c
  45c3a4:	008db878 	.word	0x008db878
  45c3a8:	00003e40 	.word	0x00003e40
  45c3ac:	00004aa8 	.word	0x00004aa8
  45c3b0:	00002f78 	.word	0x00002f78
  45c3b4:	000009d8 	.word	0x000009d8
  45c3b8:	008db764 	.word	0x008db764
  45c3bc:	008db698 	.word	0x008db698
  45c3c0:	00003058 	.word	0x00003058
  45c3c4:	00918298 	.word	0x00918298
  45c3c8:	008db60c 	.word	0x008db60c
