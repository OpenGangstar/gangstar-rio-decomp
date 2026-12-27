/* _ZN11CHudManagerC1Ev
 * CHudManager::CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28901
 * Address: 0x004202f8  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 28901
 * Status: analysis listing
 */

004202f8 <_ZN11CHudManagerC1Ev>:
  4202f8:	e59fc144 	ldr	ip, [pc, #324]	; 420444 <_ZN11CHudManagerC1Ev+0x14c>
  4202fc:	e3a02050 	mov	r2, #80	; 0x50
  420300:	e59f1140 	ldr	r1, [pc, #320]	; 420448 <_ZN11CHudManagerC1Ev+0x150>
  420304:	e3a03001 	mov	r3, #1	; 0x1
  420308:	e08fc00c 	add	ip, pc, ip
  42030c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  420310:	e59f5134 	ldr	r5, [pc, #308]	; 42044c <_ZN11CHudManagerC1Ev+0x154>
  420314:	e1a04000 	mov	r4, r0
  420318:	e79c1001 	ldr	r1, [ip, r1]
  42031c:	e08f5005 	add	r5, pc, r5
  420320:	e3a06000 	mov	r6, #0	; 0x0
  420324:	e2811008 	add	r1, r1, #8	; 0x8
  420328:	e5806004 	str	r6, [r0, #4]
  42032c:	e5841000 	str	r1, [r4]
  420330:	e3a00018 	mov	r0, #24	; 0x18
  420334:	e1a01005 	mov	r1, r5
  420338:	ebfdafdb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42033c:	e1a01004 	mov	r1, r4
  420340:	e1a07000 	mov	r7, r0
  420344:	eb0015d8 	bl	425aac <_ZN11CWalkingHudC1EP11CHudManager>
  420348:	e5847008 	str	r7, [r4, #8]
  42034c:	e3a02051 	mov	r2, #81	; 0x51
  420350:	e3a03001 	mov	r3, #1	; 0x1
  420354:	e1a01005 	mov	r1, r5
  420358:	e3a00018 	mov	r0, #24	; 0x18
  42035c:	ebfdafd2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420360:	e1a01004 	mov	r1, r4
  420364:	e1a07000 	mov	r7, r0
  420368:	ebff468e 	bl	3f1da8 <_ZN11CDrivingHudC1EP11CHudManager>
  42036c:	e584700c 	str	r7, [r4, #12]
  420370:	e3a02052 	mov	r2, #82	; 0x52
  420374:	e3a03001 	mov	r3, #1	; 0x1
  420378:	e1a01005 	mov	r1, r5
  42037c:	e3a00018 	mov	r0, #24	; 0x18
  420380:	ebfdafc9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420384:	e1a01004 	mov	r1, r4
  420388:	e1a07000 	mov	r7, r0
  42038c:	ebff4b2e 	bl	3f304c <_ZN10CFlyingHudC1EP11CHudManager>
  420390:	e5847010 	str	r7, [r4, #16]
  420394:	e3a02053 	mov	r2, #83	; 0x53
  420398:	e3a03001 	mov	r3, #1	; 0x1
  42039c:	e1a01005 	mov	r1, r5
  4203a0:	e3a00018 	mov	r0, #24	; 0x18
  4203a4:	ebfdafc0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4203a8:	e1a01004 	mov	r1, r4
  4203ac:	e1a07000 	mov	r7, r0
  4203b0:	eb0019db 	bl	426b24 <_ZN10CSniperHudC1EP11CHudManager>
  4203b4:	e5847014 	str	r7, [r4, #20]
  4203b8:	e3a02054 	mov	r2, #84	; 0x54
  4203bc:	e3a03001 	mov	r3, #1	; 0x1
  4203c0:	e1a01005 	mov	r1, r5
  4203c4:	e3a00018 	mov	r0, #24	; 0x18
  4203c8:	ebfdafb7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4203cc:	e1a01004 	mov	r1, r4
  4203d0:	e1a07000 	mov	r7, r0
  4203d4:	ebff44da 	bl	3f1744 <_ZN10CCameraHudC1EP11CHudManager>
  4203d8:	e1a01005 	mov	r1, r5
  4203dc:	e3a02055 	mov	r2, #85	; 0x55
  4203e0:	e3a03001 	mov	r3, #1	; 0x1
  4203e4:	e5847018 	str	r7, [r4, #24]
  4203e8:	e3a00018 	mov	r0, #24	; 0x18
  4203ec:	ebfdafae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4203f0:	e1a01004 	mov	r1, r4
  4203f4:	e1a05000 	mov	r5, r0
  4203f8:	eb0013e3 	bl	42538c <_ZN14CJetpackingHudC1EP11CHudManager>
  4203fc:	eef77a00 	fconsts	s15, #112
  420400:	e3003008 	movw	r3, #8	; 0x8
  420404:	e3403030 	movt	r3, #48	; 0x30
  420408:	e584501c 	str	r5, [r4, #28]
  42040c:	e5843024 	str	r3, [r4, #36]
  420410:	e1a00004 	mov	r0, r4
  420414:	e3a03502 	mov	r3, #8388608	; 0x800000
  420418:	e5c46114 	strb	r6, [r4, #276]
  42041c:	e5846100 	str	r6, [r4, #256]
  420420:	e5843020 	str	r3, [r4, #32]
  420424:	e5846104 	str	r6, [r4, #260]
  420428:	e5846108 	str	r6, [r4, #264]
  42042c:	e584610c 	str	r6, [r4, #268]
  420430:	e5846110 	str	r6, [r4, #272]
  420434:	edc47a0c 	fsts	s15, [r4, #48]
  420438:	edc47a0a 	fsts	s15, [r4, #40]
  42043c:	edc47a0b 	fsts	s15, [r4, #44]
  420440:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  420444:	00a6519c 	.word	0x00a6519c
  420448:	00001624 	.word	0x00001624
  42044c:	009161f4 	.word	0x009161f4
