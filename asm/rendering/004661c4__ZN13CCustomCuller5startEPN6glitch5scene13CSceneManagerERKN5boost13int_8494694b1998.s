/* _ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE
 * CCustomCuller::start(glitch::scene::CSceneManager*, boost::intrusive_ptr<glitch::scene::ISceneNode> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8261
 * Address: 0x004661c4  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 8261
 * Status: analysis listing
 */

004661c4 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE>:
  4661c4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4661c8:	e3a03000 	mov	r3, #0	; 0x0
  4661cc:	e580302c 	str	r3, [r0, #44]
  4661d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4661d4:	e5803008 	str	r3, [r0, #8]
  4661d8:	e1a04000 	mov	r4, r0
  4661dc:	e580300c 	str	r3, [r0, #12]
  4661e0:	e1a05001 	mov	r5, r1
  4661e4:	e5803010 	str	r3, [r0, #16]
  4661e8:	e1a06002 	mov	r6, r2
  4661ec:	e5913004 	ldr	r3, [r1, #4]
  4661f0:	e3530000 	cmp	r3, #0	; 0x0
  4661f4:	0a000072 	beq	4663c4 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x200>
  4661f8:	e5948014 	ldr	r8, [r4, #20]
  4661fc:	e3580000 	cmp	r8, #0	; 0x0
  466200:	0a00007a 	beq	4663f0 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x22c>
  466204:	e5963000 	ldr	r3, [r6]
  466208:	e5982000 	ldr	r2, [r8]
  46620c:	e3530000 	cmp	r3, #0	; 0x0
  466210:	e5927010 	ldr	r7, [r2, #16]
  466214:	0a000034 	beq	4662ec <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x128>
  466218:	e58d3004 	str	r3, [sp, #4]
  46621c:	e3a01001 	mov	r1, #1	; 0x1
  466220:	e5932000 	ldr	r2, [r3]
  466224:	e512000c 	ldr	r0, [r2, #-12]
  466228:	e2800004 	add	r0, r0, #4	; 0x4
  46622c:	e0830000 	add	r0, r3, r0
  466230:	ebfc8282 	bl	386c40 <__aeabi_uwrite8+0x610>
  466234:	e1a00008 	mov	r0, r8
  466238:	e1a01005 	mov	r1, r5
  46623c:	e28d2004 	add	r2, sp, #4	; 0x4
  466240:	e12fff37 	blx	r7
  466244:	e59d3004 	ldr	r3, [sp, #4]
  466248:	e3530000 	cmp	r3, #0	; 0x0
  46624c:	0a000003 	beq	466260 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x9c>
  466250:	e5932000 	ldr	r2, [r3]
  466254:	e512000c 	ldr	r0, [r2, #-12]
  466258:	e0830000 	add	r0, r3, r0
  46625c:	ebfc8cde 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  466260:	e5943014 	ldr	r3, [r4, #20]
  466264:	e5947008 	ldr	r7, [r4, #8]
  466268:	e3530000 	cmp	r3, #0	; 0x0
  46626c:	0a000040 	beq	466374 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x1b0>
  466270:	e1a00003 	mov	r0, r3
  466274:	e5933000 	ldr	r3, [r3]
  466278:	e1a0e00f 	mov	lr, pc
  46627c:	e593f028 	ldr	pc, [r3, #40]
  466280:	e5943014 	ldr	r3, [r4, #20]
  466284:	e594800c 	ldr	r8, [r4, #12]
  466288:	e3530000 	cmp	r3, #0	; 0x0
  46628c:	e0800007 	add	r0, r0, r7
  466290:	e5840008 	str	r0, [r4, #8]
  466294:	0a000040 	beq	46639c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x1d8>
  466298:	e1a00003 	mov	r0, r3
  46629c:	e5933000 	ldr	r3, [r3]
  4662a0:	e1a0e00f 	mov	lr, pc
  4662a4:	e593f02c 	ldr	pc, [r3, #44]
  4662a8:	e5943014 	ldr	r3, [r4, #20]
  4662ac:	e5947010 	ldr	r7, [r4, #16]
  4662b0:	e3530000 	cmp	r3, #0	; 0x0
  4662b4:	e0800008 	add	r0, r0, r8
  4662b8:	e584000c 	str	r0, [r4, #12]
  4662bc:	0a000022 	beq	46634c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x188>
  4662c0:	e1a00003 	mov	r0, r3
  4662c4:	e5933000 	ldr	r3, [r3]
  4662c8:	e1a0e00f 	mov	lr, pc
  4662cc:	e593f030 	ldr	pc, [r3, #48]
  4662d0:	e0800007 	add	r0, r0, r7
  4662d4:	e5840010 	str	r0, [r4, #16]
  4662d8:	e5963000 	ldr	r3, [r6]
  4662dc:	e3530000 	cmp	r3, #0	; 0x0
  4662e0:	0a00000e 	beq	466320 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x15c>
  4662e4:	e28dd008 	add	sp, sp, #8	; 0x8
  4662e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4662ec:	e59f3124 	ldr	r3, [pc, #292]	; 466418 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x254>
  4662f0:	e79f0003 	ldr	r0, [pc, r3]
  4662f4:	ebfe1fbf 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4662f8:	e3500000 	cmp	r0, #0	; 0x0
  4662fc:	e58d0004 	str	r0, [sp, #4]
  466300:	0affffcb 	beq	466234 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x70>
  466304:	e5903000 	ldr	r3, [r0]
  466308:	e3a01001 	mov	r1, #1	; 0x1
  46630c:	e513300c 	ldr	r3, [r3, #-12]
  466310:	e2833004 	add	r3, r3, #4	; 0x4
  466314:	e0800003 	add	r0, r0, r3
  466318:	ebfc8248 	bl	386c40 <__aeabi_uwrite8+0x610>
  46631c:	eaffffc4 	b	466234 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x70>
  466320:	ebfe1f19 	bl	3edf8c <_Z32getCurrentStreamedBatchSceneNodev>
  466324:	e3500000 	cmp	r0, #0	; 0x0
  466328:	e5840024 	str	r0, [r4, #36]
  46632c:	0affffec 	beq	4662e4 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x120>
  466330:	e59030d8 	ldr	r3, [r0, #216]
  466334:	e3530000 	cmp	r3, #0	; 0x0
  466338:	0affffe9 	beq	4662e4 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x120>
  46633c:	e1a00004 	mov	r0, r4
  466340:	e1a01005 	mov	r1, r5
  466344:	eb000044 	bl	46645c <_ZN13CCustomCuller9cullStartEPN6glitch5scene13CSceneManagerE>
  466348:	eaffffe5 	b	4662e4 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x120>
  46634c:	e59f00c8 	ldr	r0, [pc, #200]	; 46641c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x258>
  466350:	e3a010a6 	mov	r1, #166	; 0xa6
  466354:	e59f20c4 	ldr	r2, [pc, #196]	; 466420 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x25c>
  466358:	e59f30c4 	ldr	r3, [pc, #196]	; 466424 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x260>
  46635c:	e08f0000 	add	r0, pc, r0
  466360:	e08f2002 	add	r2, pc, r2
  466364:	e08f3003 	add	r3, pc, r3
  466368:	ebfc2c04 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46636c:	e5943014 	ldr	r3, [r4, #20]
  466370:	eaffffd2 	b	4662c0 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0xfc>
  466374:	e59f00ac 	ldr	r0, [pc, #172]	; 466428 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x264>
  466378:	e3a010a6 	mov	r1, #166	; 0xa6
  46637c:	e59f20a8 	ldr	r2, [pc, #168]	; 46642c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x268>
  466380:	e59f30a8 	ldr	r3, [pc, #168]	; 466430 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x26c>
  466384:	e08f0000 	add	r0, pc, r0
  466388:	e08f2002 	add	r2, pc, r2
  46638c:	e08f3003 	add	r3, pc, r3
  466390:	ebfc2bfa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466394:	e5943014 	ldr	r3, [r4, #20]
  466398:	eaffffb4 	b	466270 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0xac>
  46639c:	e59f0090 	ldr	r0, [pc, #144]	; 466434 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x270>
  4663a0:	e3a010a6 	mov	r1, #166	; 0xa6
  4663a4:	e59f208c 	ldr	r2, [pc, #140]	; 466438 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x274>
  4663a8:	e59f308c 	ldr	r3, [pc, #140]	; 46643c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x278>
  4663ac:	e08f0000 	add	r0, pc, r0
  4663b0:	e08f2002 	add	r2, pc, r2
  4663b4:	e08f3003 	add	r3, pc, r3
  4663b8:	ebfc2bf0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4663bc:	e5943014 	ldr	r3, [r4, #20]
  4663c0:	eaffffb4 	b	466298 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0xd4>
  4663c4:	e59f0074 	ldr	r0, [pc, #116]	; 466440 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x27c>
  4663c8:	e3a010a6 	mov	r1, #166	; 0xa6
  4663cc:	e59f2070 	ldr	r2, [pc, #112]	; 466444 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x280>
  4663d0:	e59f3070 	ldr	r3, [pc, #112]	; 466448 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x284>
  4663d4:	e08f0000 	add	r0, pc, r0
  4663d8:	e08f2002 	add	r2, pc, r2
  4663dc:	e08f3003 	add	r3, pc, r3
  4663e0:	ebfc2be6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4663e4:	e5948014 	ldr	r8, [r4, #20]
  4663e8:	e3580000 	cmp	r8, #0	; 0x0
  4663ec:	1affff84 	bne	466204 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x40>
  4663f0:	e59f0054 	ldr	r0, [pc, #84]	; 46644c <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x288>
  4663f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4663f8:	e59f2050 	ldr	r2, [pc, #80]	; 466450 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x28c>
  4663fc:	e59f3050 	ldr	r3, [pc, #80]	; 466454 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x290>
  466400:	e08f0000 	add	r0, pc, r0
  466404:	e08f2002 	add	r2, pc, r2
  466408:	e08f3003 	add	r3, pc, r3
  46640c:	ebfc2bdb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  466410:	e5948014 	ldr	r8, [r4, #20]
  466414:	eaffff7a 	b	466204 <_ZN13CCustomCuller5startEPN6glitch5scene13CSceneManagerERKN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x40>
  466418:	00a21768 	.word	0x00a21768
  46641c:	008c3a38 	.word	0x008c3a38
  466420:	008d3de4 	.word	0x008d3de4
  466424:	008c3a6c 	.word	0x008c3a6c
  466428:	008c3a10 	.word	0x008c3a10
  46642c:	008d3dbc 	.word	0x008d3dbc
  466430:	008c3a44 	.word	0x008c3a44
  466434:	008c39e8 	.word	0x008c39e8
  466438:	008d3d94 	.word	0x008d3d94
  46643c:	008c3a1c 	.word	0x008c3a1c
  466440:	008c39c0 	.word	0x008c39c0
  466444:	008d3128 	.word	0x008d3128
  466448:	008c39f4 	.word	0x008c39f4
  46644c:	008c3994 	.word	0x008c3994
  466450:	008d3d40 	.word	0x008d3d40
  466454:	008c39c8 	.word	0x008c39c8
