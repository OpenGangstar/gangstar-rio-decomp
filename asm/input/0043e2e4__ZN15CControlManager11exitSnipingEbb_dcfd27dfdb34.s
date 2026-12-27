/* _ZN15CControlManager11exitSnipingEbb
 * CControlManager::exitSniping(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24422
 * Address: 0x0043e2e4  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 24422
 * Status: analysis listing
 */

0043e2e4 <_ZN15CControlManager11exitSnipingEbb>:
  43e2e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43e2e8:	e59f4130 	ldr	r4, [pc, #304]	; 43e420 <_ZN15CControlManager11exitSnipingEbb+0x13c>
  43e2ec:	e59f3130 	ldr	r3, [pc, #304]	; 43e424 <_ZN15CControlManager11exitSnipingEbb+0x140>
  43e2f0:	e3520000 	cmp	r2, #0	; 0x0
  43e2f4:	e08f4004 	add	r4, pc, r4
  43e2f8:	e3a06000 	mov	r6, #0	; 0x0
  43e2fc:	e5c01022 	strb	r1, [r0, #34]
  43e300:	e1a05000 	mov	r5, r0
  43e304:	e7943003 	ldr	r3, [r4, r3]
  43e308:	e5c36000 	strb	r6, [r3]
  43e30c:	0a00002f 	beq	43e3d0 <_ZN15CControlManager11exitSnipingEbb+0xec>
  43e310:	e5903000 	ldr	r3, [r0]
  43e314:	e1a00003 	mov	r0, r3
  43e318:	e5933000 	ldr	r3, [r3]
  43e31c:	e1a0e00f 	mov	lr, pc
  43e320:	e593f020 	ldr	pc, [r3, #32]
  43e324:	e5953000 	ldr	r3, [r5]
  43e328:	e1a00003 	mov	r0, r3
  43e32c:	e5933000 	ldr	r3, [r3]
  43e330:	e1a0e00f 	mov	lr, pc
  43e334:	e593f010 	ldr	pc, [r3, #16]
  43e338:	e5953004 	ldr	r3, [r5, #4]
  43e33c:	e309199a 	movw	r1, #39322	; 0x999a
  43e340:	e3431e99 	movt	r1, #16025	; 0x3e99
  43e344:	e1a00003 	mov	r0, r3
  43e348:	e5853000 	str	r3, [r5]
  43e34c:	e5933000 	ldr	r3, [r3]
  43e350:	e1a0e00f 	mov	lr, pc
  43e354:	e593f00c 	ldr	pc, [r3, #12]
  43e358:	e5953000 	ldr	r3, [r5]
  43e35c:	e1a00003 	mov	r0, r3
  43e360:	e5933000 	ldr	r3, [r3]
  43e364:	e1a0e00f 	mov	lr, pc
  43e368:	e593f01c 	ldr	pc, [r3, #28]
  43e36c:	e59f30b4 	ldr	r3, [pc, #180]	; 43e428 <_ZN15CControlManager11exitSnipingEbb+0x144>
  43e370:	e5856028 	str	r6, [r5, #40]
  43e374:	e1a01006 	mov	r1, r6
  43e378:	e7943003 	ldr	r3, [r4, r3]
  43e37c:	e5933000 	ldr	r3, [r3]
  43e380:	e1a00003 	mov	r0, r3
  43e384:	e5933000 	ldr	r3, [r3]
  43e388:	e1a0e00f 	mov	lr, pc
  43e38c:	e593f0e0 	ldr	pc, [r3, #224]
  43e390:	e59f3094 	ldr	r3, [pc, #148]	; 43e42c <_ZN15CControlManager11exitSnipingEbb+0x148>
  43e394:	e7943003 	ldr	r3, [r4, r3]
  43e398:	e5d32000 	ldrb	r2, [r3]
  43e39c:	e3520000 	cmp	r2, #0	; 0x0
  43e3a0:	13a02000 	movne	r2, #0	; 0x0
  43e3a4:	15c32000 	strbne	r2, [r3]
  43e3a8:	e59f3080 	ldr	r3, [pc, #128]	; 43e430 <_ZN15CControlManager11exitSnipingEbb+0x14c>
  43e3ac:	e7946003 	ldr	r6, [r4, r3]
  43e3b0:	e5963000 	ldr	r3, [r6]
  43e3b4:	e3130001 	tst	r3, #1	; 0x1
  43e3b8:	0a000007 	beq	43e3dc <_ZN15CControlManager11exitSnipingEbb+0xf8>
  43e3bc:	e59f5070 	ldr	r5, [pc, #112]	; 43e434 <_ZN15CControlManager11exitSnipingEbb+0x150>
  43e3c0:	e7940005 	ldr	r0, [r4, r5]
  43e3c4:	e3a01000 	mov	r1, #0	; 0x0
  43e3c8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43e3cc:	eaff93cd 	b	423308 <_ZN11CHudManager18lockWeaponSelectorEb>
  43e3d0:	e1a01002 	mov	r1, r2
  43e3d4:	eb000019 	bl	43e440 <_ZN15CControlManager5enterEi>
  43e3d8:	eaffffec 	b	43e390 <_ZN15CControlManager11exitSnipingEbb+0xac>
  43e3dc:	e1a00006 	mov	r0, r6
  43e3e0:	ebfccab4 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43e3e4:	e3500000 	cmp	r0, #0	; 0x0
  43e3e8:	0afffff3 	beq	43e3bc <_ZN15CControlManager11exitSnipingEbb+0xd8>
  43e3ec:	e59f5040 	ldr	r5, [pc, #64]	; 43e434 <_ZN15CControlManager11exitSnipingEbb+0x150>
  43e3f0:	e7947005 	ldr	r7, [r4, r5]
  43e3f4:	e1a00007 	mov	r0, r7
  43e3f8:	ebff87be 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  43e3fc:	e1a00006 	mov	r0, r6
  43e400:	ebfccb5a 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43e404:	e59f302c 	ldr	r3, [pc, #44]	; 43e438 <_ZN15CControlManager11exitSnipingEbb+0x154>
  43e408:	e1a00007 	mov	r0, r7
  43e40c:	e7941003 	ldr	r1, [r4, r3]
  43e410:	e59f3024 	ldr	r3, [pc, #36]	; 43e43c <_ZN15CControlManager11exitSnipingEbb+0x158>
  43e414:	e7942003 	ldr	r2, [r4, r3]
  43e418:	ebfcc980 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43e41c:	eaffffe7 	b	43e3c0 <_ZN15CControlManager11exitSnipingEbb+0xdc>
  43e420:	00a471b0 	.word	0x00a471b0
  43e424:	000005c4 	.word	0x000005c4
  43e428:	00003748 	.word	0x00003748
  43e42c:	000028e0 	.word	0x000028e0
  43e430:	00002200 	.word	0x00002200
  43e434:	00002558 	.word	0x00002558
  43e438:	00002714 	.word	0x00002714
  43e43c:	00001838 	.word	0x00001838
