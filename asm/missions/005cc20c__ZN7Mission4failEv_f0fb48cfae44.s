/* _ZN7Mission4failEv
 * Mission::fail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2387
 * Address: 0x005cc20c  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 2387
 * Status: analysis listing
 */

005cc20c <_ZN7Mission4failEv>:
  5cc20c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5cc210:	e5903014 	ldr	r3, [r0, #20]
  5cc214:	e59f40f8 	ldr	r4, [pc, #248]	; 5cc314 <_ZN7Mission4failEv+0x108>
  5cc218:	e1a05000 	mov	r5, r0
  5cc21c:	e3530000 	cmp	r3, #0	; 0x0
  5cc220:	e08f4004 	add	r4, pc, r4
  5cc224:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  5cc228:	e590203c 	ldr	r2, [r0, #60]
  5cc22c:	e3520005 	cmp	r2, #5	; 0x5
  5cc230:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5cc234:	e5902070 	ldr	r2, [r0, #112]
  5cc238:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  5cc23c:	e592201c 	ldr	r2, [r2, #28]
  5cc240:	e3520004 	cmp	r2, #4	; 0x4
  5cc244:	0a000001 	beq	5cc250 <_ZN7Mission4failEv+0x44>
  5cc248:	ebf7cffc 	bl	3c0240 <_ZN14GSFailSkipMenu21addMissionFailedCountEv>
  5cc24c:	e5953014 	ldr	r3, [r5, #20]
  5cc250:	e59f20c0 	ldr	r2, [pc, #192]	; 5cc318 <_ZN7Mission4failEv+0x10c>
  5cc254:	e7947002 	ldr	r7, [r4, r2]
  5cc258:	e59f20bc 	ldr	r2, [pc, #188]	; 5cc31c <_ZN7Mission4failEv+0x110>
  5cc25c:	e7941002 	ldr	r1, [r4, r2]
  5cc260:	e5972000 	ldr	r2, [r7]
  5cc264:	e3120001 	tst	r2, #1	; 0x1
  5cc268:	e5813000 	str	r3, [r1]
  5cc26c:	0a000017 	beq	5cc2d0 <_ZN7Mission4failEv+0xc4>
  5cc270:	e59f60a8 	ldr	r6, [pc, #168]	; 5cc320 <_ZN7Mission4failEv+0x114>
  5cc274:	e7942006 	ldr	r2, [r4, r6]
  5cc278:	e3a03000 	mov	r3, #0	; 0x0
  5cc27c:	e3e01000 	mvn	r1, #0	; 0x0
  5cc280:	e1a00005 	mov	r0, r5
  5cc284:	e592c014 	ldr	ip, [r2, #20]
  5cc288:	e59f2094 	ldr	r2, [pc, #148]	; 5cc324 <_ZN7Mission4failEv+0x118>
  5cc28c:	e7942002 	ldr	r2, [r4, r2]
  5cc290:	e582c000 	str	ip, [r2]
  5cc294:	e3a0c007 	mov	ip, #7	; 0x7
  5cc298:	e59520ac 	ldr	r2, [r5, #172]
  5cc29c:	e585301c 	str	r3, [r5, #28]
  5cc2a0:	e2822001 	add	r2, r2, #1	; 0x1
  5cc2a4:	e5853018 	str	r3, [r5, #24]
  5cc2a8:	e585c03c 	str	ip, [r5, #60]
  5cc2ac:	e58520ac 	str	r2, [r5, #172]
  5cc2b0:	ebfffbaf 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5cc2b4:	e1a00005 	mov	r0, r5
  5cc2b8:	eb0000a0 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  5cc2bc:	e59f3064 	ldr	r3, [pc, #100]	; 5cc328 <_ZN7Mission4failEv+0x11c>
  5cc2c0:	e7943003 	ldr	r3, [r4, r3]
  5cc2c4:	e5930000 	ldr	r0, [r3]
  5cc2c8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5cc2cc:	eafba62f 	b	4b5b90 <_ZN6Player17clearPhotoTargetsEv>
  5cc2d0:	e1a00007 	mov	r0, r7
  5cc2d4:	ebf692f7 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cc2d8:	e3500000 	cmp	r0, #0	; 0x0
  5cc2dc:	0affffe3 	beq	5cc270 <_ZN7Mission4failEv+0x64>
  5cc2e0:	e59f6038 	ldr	r6, [pc, #56]	; 5cc320 <_ZN7Mission4failEv+0x114>
  5cc2e4:	e7948006 	ldr	r8, [r4, r6]
  5cc2e8:	e1a00008 	mov	r0, r8
  5cc2ec:	ebfe13bb 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5cc2f0:	e1a00007 	mov	r0, r7
  5cc2f4:	ebf6939d 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cc2f8:	e59f302c 	ldr	r3, [pc, #44]	; 5cc32c <_ZN7Mission4failEv+0x120>
  5cc2fc:	e1a00008 	mov	r0, r8
  5cc300:	e7941003 	ldr	r1, [r4, r3]
  5cc304:	e59f3024 	ldr	r3, [pc, #36]	; 5cc330 <_ZN7Mission4failEv+0x124>
  5cc308:	e7942003 	ldr	r2, [r4, r3]
  5cc30c:	ebf691c3 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cc310:	eaffffd7 	b	5cc274 <_ZN7Mission4failEv+0x68>
  5cc314:	008b9284 	.word	0x008b9284
  5cc318:	00001684 	.word	0x00001684
  5cc31c:	0000465c 	.word	0x0000465c
  5cc320:	00000e9c 	.word	0x00000e9c
  5cc324:	00003424 	.word	0x00003424
  5cc328:	00003748 	.word	0x00003748
  5cc32c:	00004830 	.word	0x00004830
  5cc330:	00001838 	.word	0x00001838
