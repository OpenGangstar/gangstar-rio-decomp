/* _ZN6Player7subCashEi
 * Player::subCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7239
 * Address: 0x004b5238  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7239
 * Status: analysis listing
 */

004b5238 <_ZN6Player7subCashEi>:
  4b5238:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b523c:	e5d03c0c 	ldrb	r3, [r0, #3084]
  4b5240:	e59f40d0 	ldr	r4, [pc, #208]	; 4b5318 <_ZN6Player7subCashEi+0xe0>
  4b5244:	e1a06000 	mov	r6, r0
  4b5248:	e3530000 	cmp	r3, #0	; 0x0
  4b524c:	e1a05001 	mov	r5, r1
  4b5250:	e08f4004 	add	r4, pc, r4
  4b5254:	0a000001 	beq	4b5260 <_ZN6Player7subCashEi+0x28>
  4b5258:	e3510000 	cmp	r1, #0	; 0x0
  4b525c:	a8bd81f0 	popge	{r4, r5, r6, r7, r8, pc}
  4b5260:	e1a00006 	mov	r0, r6
  4b5264:	eb00005a 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b5268:	e5963c10 	ldr	r3, [r6, #3088]
  4b526c:	e1a00006 	mov	r0, r6
  4b5270:	e1550003 	cmp	r5, r3
  4b5274:	a1a05003 	movge	r5, r3
  4b5278:	e0653003 	rsb	r3, r5, r3
  4b527c:	e5863c10 	str	r3, [r6, #3088]
  4b5280:	eb000030 	bl	4b5348 <_ZN6Player6encodeEv>
  4b5284:	e59f3090 	ldr	r3, [pc, #144]	; 4b531c <_ZN6Player7subCashEi+0xe4>
  4b5288:	e5961c10 	ldr	r1, [r6, #3088]
  4b528c:	e7947003 	ldr	r7, [r4, r3]
  4b5290:	e59f3088 	ldr	r3, [pc, #136]	; 4b5320 <_ZN6Player7subCashEi+0xe8>
  4b5294:	e7942003 	ldr	r2, [r4, r3]
  4b5298:	e5973000 	ldr	r3, [r7]
  4b529c:	e3130001 	tst	r3, #1	; 0x1
  4b52a0:	e5821000 	str	r1, [r2]
  4b52a4:	0a00000a 	beq	4b52d4 <_ZN6Player7subCashEi+0x9c>
  4b52a8:	e59f6074 	ldr	r6, [pc, #116]	; 4b5324 <_ZN6Player7subCashEi+0xec>
  4b52ac:	e7940006 	ldr	r0, [r4, r6]
  4b52b0:	ebfe9fe3 	bl	45d244 <_ZN8Tracking13sampleAndSaveEv>
  4b52b4:	e59f306c 	ldr	r3, [pc, #108]	; 4b5328 <_ZN6Player7subCashEi+0xf0>
  4b52b8:	e1a01005 	mov	r1, r5
  4b52bc:	e7940003 	ldr	r0, [r4, r3]
  4b52c0:	ebfeabca 	bl	4601f0 <_ZN18AchievementManager15recordCashSpentEi>
  4b52c4:	ebfb560b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b52c8:	e2651000 	rsb	r1, r5, #0	; 0x0
  4b52cc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b52d0:	eafdbd9a 	b	424940 <_ZN11CHudManager7setCashEi>
  4b52d4:	e1a00007 	mov	r0, r7
  4b52d8:	ebfaeef6 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4b52dc:	e3500000 	cmp	r0, #0	; 0x0
  4b52e0:	0afffff0 	beq	4b52a8 <_ZN6Player7subCashEi+0x70>
  4b52e4:	e59f6038 	ldr	r6, [pc, #56]	; 4b5324 <_ZN6Player7subCashEi+0xec>
  4b52e8:	e7948006 	ldr	r8, [r4, r6]
  4b52ec:	e1a00008 	mov	r0, r8
  4b52f0:	ebfe9fa5 	bl	45d18c <_ZN8TrackingC1Ev>
  4b52f4:	e1a00007 	mov	r0, r7
  4b52f8:	ebfaef9c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4b52fc:	e59f3028 	ldr	r3, [pc, #40]	; 4b532c <_ZN6Player7subCashEi+0xf4>
  4b5300:	e1a00008 	mov	r0, r8
  4b5304:	e7941003 	ldr	r1, [r4, r3]
  4b5308:	e59f3020 	ldr	r3, [pc, #32]	; 4b5330 <_ZN6Player7subCashEi+0xf8>
  4b530c:	e7942003 	ldr	r2, [r4, r3]
  4b5310:	ebfaedc2 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4b5314:	eaffffe4 	b	4b52ac <_ZN6Player7subCashEi+0x74>
  4b5318:	009d0254 	.word	0x009d0254
  4b531c:	00003bb8 	.word	0x00003bb8
  4b5320:	000036dc 	.word	0x000036dc
  4b5324:	000034a8 	.word	0x000034a8
  4b5328:	00001670 	.word	0x00001670
  4b532c:	00002870 	.word	0x00002870
  4b5330:	00001838 	.word	0x00001838
