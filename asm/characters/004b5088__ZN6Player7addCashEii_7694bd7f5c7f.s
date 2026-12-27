/* _ZN6Player7addCashEii
 * Player::addCash(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17499
 * Address: 0x004b5088  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 17499
 * Status: analysis listing
 */

004b5088 <_ZN6Player7addCashEii>:
  4b5088:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b508c:	e5d03c0c 	ldrb	r3, [r0, #3084]
  4b5090:	e59f40b8 	ldr	r4, [pc, #184]	; 4b5150 <_ZN6Player7addCashEii+0xc8>
  4b5094:	e1a05000 	mov	r5, r0
  4b5098:	e3530000 	cmp	r3, #0	; 0x0
  4b509c:	e1a06001 	mov	r6, r1
  4b50a0:	e08f4004 	add	r4, pc, r4
  4b50a4:	0a000001 	beq	4b50b0 <_ZN6Player7addCashEii+0x28>
  4b50a8:	e3510000 	cmp	r1, #0	; 0x0
  4b50ac:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  4b50b0:	e1a00005 	mov	r0, r5
  4b50b4:	eb0000c6 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b50b8:	e5953c10 	ldr	r3, [r5, #3088]
  4b50bc:	e1a00005 	mov	r0, r5
  4b50c0:	e0833006 	add	r3, r3, r6
  4b50c4:	e5853c10 	str	r3, [r5, #3088]
  4b50c8:	eb00009e 	bl	4b5348 <_ZN6Player6encodeEv>
  4b50cc:	ebfb5689 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b50d0:	e1a01006 	mov	r1, r6
  4b50d4:	ebfdbe19 	bl	424940 <_ZN11CHudManager7setCashEi>
  4b50d8:	e59f3074 	ldr	r3, [pc, #116]	; 4b5154 <_ZN6Player7addCashEii+0xcc>
  4b50dc:	e5951c10 	ldr	r1, [r5, #3088]
  4b50e0:	e7946003 	ldr	r6, [r4, r3]
  4b50e4:	e59f306c 	ldr	r3, [pc, #108]	; 4b5158 <_ZN6Player7addCashEii+0xd0>
  4b50e8:	e7942003 	ldr	r2, [r4, r3]
  4b50ec:	e5963000 	ldr	r3, [r6]
  4b50f0:	e3130001 	tst	r3, #1	; 0x1
  4b50f4:	e5821000 	str	r1, [r2]
  4b50f8:	0a000003 	beq	4b510c <_ZN6Player7addCashEii+0x84>
  4b50fc:	e59f5058 	ldr	r5, [pc, #88]	; 4b515c <_ZN6Player7addCashEii+0xd4>
  4b5100:	e7940005 	ldr	r0, [r4, r5]
  4b5104:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b5108:	eafea04d 	b	45d244 <_ZN8Tracking13sampleAndSaveEv>
  4b510c:	e1a00006 	mov	r0, r6
  4b5110:	ebfaef68 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4b5114:	e3500000 	cmp	r0, #0	; 0x0
  4b5118:	0afffff7 	beq	4b50fc <_ZN6Player7addCashEii+0x74>
  4b511c:	e59f5038 	ldr	r5, [pc, #56]	; 4b515c <_ZN6Player7addCashEii+0xd4>
  4b5120:	e7947005 	ldr	r7, [r4, r5]
  4b5124:	e1a00007 	mov	r0, r7
  4b5128:	ebfea017 	bl	45d18c <_ZN8TrackingC1Ev>
  4b512c:	e1a00006 	mov	r0, r6
  4b5130:	ebfaf00e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4b5134:	e59f3024 	ldr	r3, [pc, #36]	; 4b5160 <_ZN6Player7addCashEii+0xd8>
  4b5138:	e1a00007 	mov	r0, r7
  4b513c:	e7941003 	ldr	r1, [r4, r3]
  4b5140:	e59f301c 	ldr	r3, [pc, #28]	; 4b5164 <_ZN6Player7addCashEii+0xdc>
  4b5144:	e7942003 	ldr	r2, [r4, r3]
  4b5148:	ebfaee34 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4b514c:	eaffffeb 	b	4b5100 <_ZN6Player7addCashEii+0x78>
  4b5150:	009d0404 	.word	0x009d0404
  4b5154:	00003bb8 	.word	0x00003bb8
  4b5158:	000036dc 	.word	0x000036dc
  4b515c:	000034a8 	.word	0x000034a8
  4b5160:	00002870 	.word	0x00002870
  4b5164:	00001838 	.word	0x00001838
