/* _ZN12GSInGameMenu6updateEP12StateMachine
 * GSInGameMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9535
 * Address: 0x003c20c0  Size: 0x358
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9535
 * Status: analysis listing
 */

003c20c0 <_ZN12GSInGameMenu6updateEP12StateMachine>:
  3c20c0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3c20c4:	e59f431c 	ldr	r4, [pc, #796]	; 3c23e8 <_ZN12GSInGameMenu6updateEP12StateMachine+0x328>
  3c20c8:	e59f531c 	ldr	r5, [pc, #796]	; 3c23ec <_ZN12GSInGameMenu6updateEP12StateMachine+0x32c>
  3c20cc:	e24dd028 	sub	sp, sp, #40	; 0x28
  3c20d0:	e08f4004 	add	r4, pc, r4
  3c20d4:	e59f7314 	ldr	r7, [pc, #788]	; 3c23f0 <_ZN12GSInGameMenu6updateEP12StateMachine+0x330>
  3c20d8:	e1a06000 	mov	r6, r0
  3c20dc:	e7943005 	ldr	r3, [r4, r5]
  3c20e0:	e7942007 	ldr	r2, [r4, r7]
  3c20e4:	e5933000 	ldr	r3, [r3]
  3c20e8:	e5929000 	ldr	r9, [r2]
  3c20ec:	e58d3024 	str	r3, [sp, #36]
  3c20f0:	ebff3a45 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c20f4:	e5903004 	ldr	r3, [r0, #4]
  3c20f8:	e3530000 	cmp	r3, #0	; 0x0
  3c20fc:	0a00000a 	beq	3c212c <_ZN12GSInGameMenu6updateEP12StateMachine+0x6c>
  3c2100:	ebff3a41 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c2104:	e5908004 	ldr	r8, [r0, #4]
  3c2108:	e5983000 	ldr	r3, [r8]
  3c210c:	e593a008 	ldr	sl, [r3, #8]
  3c2110:	ebff3b71 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c2114:	ebff90dd 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c2118:	ec410b16 	vmov	d6, r0, r1
  3c211c:	eefd7bc6 	ftosizd	s15, d6
  3c2120:	e1a00008 	mov	r0, r8
  3c2124:	ee171a90 	fmrs	r1, s15
  3c2128:	e12fff3a 	blx	sl
  3c212c:	e5968030 	ldr	r8, [r6, #48]
  3c2130:	e3580001 	cmp	r8, #1	; 0x1
  3c2134:	0a00005e 	beq	3c22b4 <_ZN12GSInGameMenu6updateEP12StateMachine+0x1f4>
  3c2138:	e3580002 	cmp	r8, #2	; 0x2
  3c213c:	0a000027 	beq	3c21e0 <_ZN12GSInGameMenu6updateEP12StateMachine+0x120>
  3c2140:	e3580000 	cmp	r8, #0	; 0x0
  3c2144:	0a000006 	beq	3c2164 <_ZN12GSInGameMenu6updateEP12StateMachine+0xa4>
  3c2148:	e7943005 	ldr	r3, [r4, r5]
  3c214c:	e59d2024 	ldr	r2, [sp, #36]
  3c2150:	e5933000 	ldr	r3, [r3]
  3c2154:	e1520003 	cmp	r2, r3
  3c2158:	1a0000a1 	bne	3c23e4 <_ZN12GSInGameMenu6updateEP12StateMachine+0x324>
  3c215c:	e28dd028 	add	sp, sp, #40	; 0x28
  3c2160:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c2164:	e1a01008 	mov	r1, r8
  3c2168:	e3a03001 	mov	r3, #1	; 0x1
  3c216c:	e1a00009 	mov	r0, r9
  3c2170:	e5863030 	str	r3, [r6, #48]
  3c2174:	ebff5b77 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c2178:	ebff225e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c217c:	eb018315 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c2180:	e59f326c 	ldr	r3, [pc, #620]	; 3c23f4 <_ZN12GSInGameMenu6updateEP12StateMachine+0x334>
  3c2184:	e7943003 	ldr	r3, [r4, r3]
  3c2188:	e5930000 	ldr	r0, [r3]
  3c218c:	eb05b501 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c2190:	ebff3a1d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c2194:	e5903004 	ldr	r3, [r0, #4]
  3c2198:	e3530000 	cmp	r3, #0	; 0x0
  3c219c:	0affffe9 	beq	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c21a0:	e59f0250 	ldr	r0, [pc, #592]	; 3c23f8 <_ZN12GSInGameMenu6updateEP12StateMachine+0x338>
  3c21a4:	e1a0600d 	mov	r6, sp
  3c21a8:	e08f0000 	add	r0, pc, r0
  3c21ac:	eb150b55 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3c21b0:	ebff3a15 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c21b4:	e1a01008 	mov	r1, r8
  3c21b8:	e5903018 	ldr	r3, [r0, #24]
  3c21bc:	e1a0000d 	mov	r0, sp
  3c21c0:	e5937004 	ldr	r7, [r3, #4]
  3c21c4:	eb175ddf 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  3c21c8:	e1a0100d 	mov	r1, sp
  3c21cc:	e1a00007 	mov	r0, r7
  3c21d0:	eb197180 	bl	a1e7d8 <_ZN7gameswf8RenderFX13preloadGlyphsENS_15CharacterHandleE>
  3c21d4:	e1a0000d 	mov	r0, sp
  3c21d8:	eb175e02 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  3c21dc:	eaffffd9 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c21e0:	e5d63084 	ldrb	r3, [r6, #132]
  3c21e4:	e3530000 	cmp	r3, #0	; 0x0
  3c21e8:	1a000052 	bne	3c2338 <_ZN12GSInGameMenu6updateEP12StateMachine+0x278>
  3c21ec:	ebff3a8b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c21f0:	e59f1204 	ldr	r1, [pc, #516]	; 3c23fc <_ZN12GSInGameMenu6updateEP12StateMachine+0x33c>
  3c21f4:	e3a02000 	mov	r2, #0	; 0x0
  3c21f8:	e59f8200 	ldr	r8, [pc, #512]	; 3c2400 <_ZN12GSInGameMenu6updateEP12StateMachine+0x340>
  3c21fc:	e08f1001 	add	r1, pc, r1
  3c2200:	eb06514b 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c2204:	e1a0a000 	mov	sl, r0
  3c2208:	eb03051f 	bl	48368c <_ZN6Script3runEv>
  3c220c:	e1a0000a 	mov	r0, sl
  3c2210:	e3a01000 	mov	r1, #0	; 0x0
  3c2214:	eb030406 	bl	483234 <_ZN6Script6updateEi>
  3c2218:	e7943008 	ldr	r3, [r4, r8]
  3c221c:	e5933000 	ldr	r3, [r3]
  3c2220:	e1a00003 	mov	r0, r3
  3c2224:	e5933000 	ldr	r3, [r3]
  3c2228:	e1a0e00f 	mov	lr, pc
  3c222c:	e593f184 	ldr	pc, [r3, #388]
  3c2230:	e3500000 	cmp	r0, #0	; 0x0
  3c2234:	0a00000b 	beq	3c2268 <_ZN12GSInGameMenu6updateEP12StateMachine+0x1a8>
  3c2238:	e59f31c4 	ldr	r3, [pc, #452]	; 3c2404 <_ZN12GSInGameMenu6updateEP12StateMachine+0x344>
  3c223c:	e7943003 	ldr	r3, [r4, r3]
  3c2240:	e5d33000 	ldrb	r3, [r3]
  3c2244:	e3530000 	cmp	r3, #0	; 0x0
  3c2248:	0a000006 	beq	3c2268 <_ZN12GSInGameMenu6updateEP12StateMachine+0x1a8>
  3c224c:	e7942007 	ldr	r2, [r4, r7]
  3c2250:	e3073af4 	movw	r3, #31476	; 0x7af4
  3c2254:	e3403001 	movt	r3, #1	; 0x1
  3c2258:	e3a01001 	mov	r1, #1	; 0x1
  3c225c:	e5922000 	ldr	r2, [r2]
  3c2260:	e7920003 	ldr	r0, [r2, r3]
  3c2264:	eb01efed 	bl	43e220 <_ZN15CControlManager12enterSnipingEb>
  3c2268:	e5d61081 	ldrb	r1, [r6, #129]
  3c226c:	e3510000 	cmp	r1, #0	; 0x0
  3c2270:	1a00001d 	bne	3c22ec <_ZN12GSInGameMenu6updateEP12StateMachine+0x22c>
  3c2274:	e7943008 	ldr	r3, [r4, r8]
  3c2278:	e5933000 	ldr	r3, [r3]
  3c227c:	e1a00003 	mov	r0, r3
  3c2280:	e5933000 	ldr	r3, [r3]
  3c2284:	e1a0e00f 	mov	lr, pc
  3c2288:	e593f0e0 	ldr	pc, [r3, #224]
  3c228c:	e59f3174 	ldr	r3, [pc, #372]	; 3c2408 <_ZN12GSInGameMenu6updateEP12StateMachine+0x348>
  3c2290:	e3a06001 	mov	r6, #1	; 0x1
  3c2294:	e7943003 	ldr	r3, [r4, r3]
  3c2298:	e5c36000 	strb	r6, [r3]
  3c229c:	ebff3b0e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c22a0:	ebff9056 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  3c22a4:	ebff3a5d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c22a8:	e1a01006 	mov	r1, r6
  3c22ac:	eb06594f 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  3c22b0:	eaffffa4 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c22b4:	e59fa150 	ldr	sl, [pc, #336]	; 3c240c <_ZN12GSInGameMenu6updateEP12StateMachine+0x34c>
  3c22b8:	e08fa00a 	add	sl, pc, sl
  3c22bc:	e59a3000 	ldr	r3, [sl]
  3c22c0:	e3530000 	cmp	r3, #0	; 0x0
  3c22c4:	ba000013 	blt	3c2318 <_ZN12GSInGameMenu6updateEP12StateMachine+0x258>
  3c22c8:	e1a00006 	mov	r0, r6
  3c22cc:	ebfffd64 	bl	3c1864 <_ZN12GSInGameMenu23stopGameAndGoToMainMenuEv>
  3c22d0:	e59a3000 	ldr	r3, [sl]
  3c22d4:	e2833001 	add	r3, r3, #1	; 0x1
  3c22d8:	e58a3000 	str	r3, [sl]
  3c22dc:	e3530013 	cmp	r3, #19	; 0x13
  3c22e0:	c3e03000 	mvngt	r3, #0	; 0x0
  3c22e4:	c58a3000 	strgt	r3, [sl]
  3c22e8:	eaffff96 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c22ec:	ebff3a4b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c22f0:	e59f1118 	ldr	r1, [pc, #280]	; 3c2410 <_ZN12GSInGameMenu6updateEP12StateMachine+0x350>
  3c22f4:	e3a02000 	mov	r2, #0	; 0x0
  3c22f8:	e08f1001 	add	r1, pc, r1
  3c22fc:	eb06510c 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  3c2300:	e1a06000 	mov	r6, r0
  3c2304:	eb0304e0 	bl	48368c <_ZN6Script3runEv>
  3c2308:	e1a00006 	mov	r0, r6
  3c230c:	e3a01000 	mov	r1, #0	; 0x0
  3c2310:	eb0303c7 	bl	483234 <_ZN6Script6updateEi>
  3c2314:	eaffffdc 	b	3c228c <_ZN12GSInGameMenu6updateEP12StateMachine+0x1cc>
  3c2318:	e5d62080 	ldrb	r2, [r6, #128]
  3c231c:	e3520000 	cmp	r2, #0	; 0x0
  3c2320:	0a00000a 	beq	3c2350 <_ZN12GSInGameMenu6updateEP12StateMachine+0x290>
  3c2324:	e59f20e8 	ldr	r2, [pc, #232]	; 3c2414 <_ZN12GSInGameMenu6updateEP12StateMachine+0x354>
  3c2328:	e2833001 	add	r3, r3, #1	; 0x1
  3c232c:	e08f2002 	add	r2, pc, r2
  3c2330:	e5823000 	str	r3, [r2]
  3c2334:	eaffff83 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c2338:	e1a00009 	mov	r0, r9
  3c233c:	e3a01001 	mov	r1, #1	; 0x1
  3c2340:	ebff5b04 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c2344:	e3a03000 	mov	r3, #0	; 0x0
  3c2348:	e5c63084 	strb	r3, [r6, #132]
  3c234c:	eaffffa6 	b	3c21ec <_ZN12GSInGameMenu6updateEP12StateMachine+0x12c>
  3c2350:	eb03f958 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  3c2354:	e30e9121 	movw	r9, #57633	; 0xe121
  3c2358:	e7d07009 	ldrb	r7, [r0, r9]
  3c235c:	e3570000 	cmp	r7, #0	; 0x0
  3c2360:	1a000012 	bne	3c23b0 <_ZN12GSInGameMenu6updateEP12StateMachine+0x2f0>
  3c2364:	ebff39a8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c2368:	e5908018 	ldr	r8, [r0, #24]
  3c236c:	e5983000 	ldr	r3, [r8]
  3c2370:	e593a008 	ldr	sl, [r3, #8]
  3c2374:	ebff3ad8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c2378:	ebff9044 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c237c:	ec410b16 	vmov	d6, r0, r1
  3c2380:	eefd7bc6 	ftosizd	s15, d6
  3c2384:	e1a00008 	mov	r0, r8
  3c2388:	ee171a90 	fmrs	r1, s15
  3c238c:	e12fff3a 	blx	sl
  3c2390:	e1a00006 	mov	r0, r6
  3c2394:	eb00001f 	bl	3c2418 <_ZN12GSInGameMenu9UpdateMapEv>
  3c2398:	e5d63085 	ldrb	r3, [r6, #133]
  3c239c:	e3530000 	cmp	r3, #0	; 0x0
  3c23a0:	0affff68 	beq	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c23a4:	ebfebfed 	bl	372360 <_ZN3glf25AndroidLaunchCustomerCareEv>
  3c23a8:	e5c67085 	strb	r7, [r6, #133]
  3c23ac:	eaffff65 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c23b0:	e5d63080 	ldrb	r3, [r6, #128]
  3c23b4:	e3530000 	cmp	r3, #0	; 0x0
  3c23b8:	1a000007 	bne	3c23dc <_ZN12GSInGameMenu6updateEP12StateMachine+0x31c>
  3c23bc:	eb03f93d 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  3c23c0:	e7d03009 	ldrb	r3, [r0, r9]
  3c23c4:	e3530000 	cmp	r3, #0	; 0x0
  3c23c8:	0a000003 	beq	3c23dc <_ZN12GSInGameMenu6updateEP12StateMachine+0x31c>
  3c23cc:	eb03f939 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  3c23d0:	e1a01008 	mov	r1, r8
  3c23d4:	eb03f363 	bl	4bf168 <_ZN8SpawnMgr6UpdateEi>
  3c23d8:	eaffff5a 	b	3c2148 <_ZN12GSInGameMenu6updateEP12StateMachine+0x88>
  3c23dc:	e59a3000 	ldr	r3, [sl]
  3c23e0:	eaffffcf 	b	3c2324 <_ZN12GSInGameMenu6updateEP12StateMachine+0x264>
  3c23e4:	ebfeb990 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c23e8:	00ac33d4 	.word	0x00ac33d4
  3c23ec:	00004038 	.word	0x00004038
  3c23f0:	000047e0 	.word	0x000047e0
  3c23f4:	00000654 	.word	0x00000654
  3c23f8:	0096b58c 	.word	0x0096b58c
  3c23fc:	00968504 	.word	0x00968504
  3c2400:	00003748 	.word	0x00003748
  3c2404:	000005c4 	.word	0x000005c4
  3c2408:	00002d78 	.word	0x00002d78
  3c240c:	00ac8088 	.word	0x00ac8088
  3c2410:	0096b46c 	.word	0x0096b46c
  3c2414:	00ac8014 	.word	0x00ac8014
