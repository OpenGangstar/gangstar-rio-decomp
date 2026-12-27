/* _ZN7Mission4idleEv
 * Mission::idle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30765
 * Address: 0x005cc334  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 30765
 * Status: analysis listing
 */

005cc334 <_ZN7Mission4idleEv>:
  5cc334:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5cc338:	e59f40e4 	ldr	r4, [pc, #228]	; 5cc424 <_ZN7Mission4idleEv+0xf0>
  5cc33c:	e3e03000 	mvn	r3, #0	; 0x0
  5cc340:	e59f60e0 	ldr	r6, [pc, #224]	; 5cc428 <_ZN7Mission4idleEv+0xf4>
  5cc344:	e1a01003 	mov	r1, r3
  5cc348:	e1a05000 	mov	r5, r0
  5cc34c:	e08f4004 	add	r4, pc, r4
  5cc350:	e5803014 	str	r3, [r0, #20]
  5cc354:	e3a03000 	mov	r3, #0	; 0x0
  5cc358:	e580301c 	str	r3, [r0, #28]
  5cc35c:	e5803018 	str	r3, [r0, #24]
  5cc360:	ebfffb83 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5cc364:	e1a00005 	mov	r0, r5
  5cc368:	eb000074 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  5cc36c:	e7947006 	ldr	r7, [r4, r6]
  5cc370:	e5973000 	ldr	r3, [r7]
  5cc374:	e3130001 	tst	r3, #1	; 0x1
  5cc378:	0a000002 	beq	5cc388 <_ZN7Mission4idleEv+0x54>
  5cc37c:	e3a03000 	mov	r3, #0	; 0x0
  5cc380:	e585303c 	str	r3, [r5, #60]
  5cc384:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5cc388:	e1a00007 	mov	r0, r7
  5cc38c:	ebf692c9 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cc390:	e3500000 	cmp	r0, #0	; 0x0
  5cc394:	0a00000b 	beq	5cc3c8 <_ZN7Mission4idleEv+0x94>
  5cc398:	e59f308c 	ldr	r3, [pc, #140]	; 5cc42c <_ZN7Mission4idleEv+0xf8>
  5cc39c:	e7948003 	ldr	r8, [r4, r3]
  5cc3a0:	e1a00008 	mov	r0, r8
  5cc3a4:	ebf94fd3 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cc3a8:	e1a00007 	mov	r0, r7
  5cc3ac:	ebf6936f 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cc3b0:	e59f3078 	ldr	r3, [pc, #120]	; 5cc430 <_ZN7Mission4idleEv+0xfc>
  5cc3b4:	e1a00008 	mov	r0, r8
  5cc3b8:	e7941003 	ldr	r1, [r4, r3]
  5cc3bc:	e59f3070 	ldr	r3, [pc, #112]	; 5cc434 <_ZN7Mission4idleEv+0x100>
  5cc3c0:	e7942003 	ldr	r2, [r4, r3]
  5cc3c4:	ebf69195 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cc3c8:	e7946006 	ldr	r6, [r4, r6]
  5cc3cc:	e5963000 	ldr	r3, [r6]
  5cc3d0:	e3130001 	tst	r3, #1	; 0x1
  5cc3d4:	1affffe8 	bne	5cc37c <_ZN7Mission4idleEv+0x48>
  5cc3d8:	e1a00006 	mov	r0, r6
  5cc3dc:	ebf692b5 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cc3e0:	e3500000 	cmp	r0, #0	; 0x0
  5cc3e4:	0affffe4 	beq	5cc37c <_ZN7Mission4idleEv+0x48>
  5cc3e8:	e59f303c 	ldr	r3, [pc, #60]	; 5cc42c <_ZN7Mission4idleEv+0xf8>
  5cc3ec:	e7947003 	ldr	r7, [r4, r3]
  5cc3f0:	e1a00007 	mov	r0, r7
  5cc3f4:	ebf94fbf 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cc3f8:	e1a00006 	mov	r0, r6
  5cc3fc:	ebf6935b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cc400:	e59f3028 	ldr	r3, [pc, #40]	; 5cc430 <_ZN7Mission4idleEv+0xfc>
  5cc404:	e1a00007 	mov	r0, r7
  5cc408:	e7941003 	ldr	r1, [r4, r3]
  5cc40c:	e59f3020 	ldr	r3, [pc, #32]	; 5cc434 <_ZN7Mission4idleEv+0x100>
  5cc410:	e7942003 	ldr	r2, [r4, r3]
  5cc414:	ebf69181 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cc418:	e3a03000 	mov	r3, #0	; 0x0
  5cc41c:	e585303c 	str	r3, [r5, #60]
  5cc420:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5cc424:	008b9158 	.word	0x008b9158
  5cc428:	00002200 	.word	0x00002200
  5cc42c:	00002558 	.word	0x00002558
  5cc430:	00002714 	.word	0x00002714
  5cc434:	00001838 	.word	0x00001838
