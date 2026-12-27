/* _ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE
 * DP_Driving::onKeyboardInput(glf::KeyboardEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6431
 * Address: 0x005272f0  Size: 0xec0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Driving
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6431
 * Status: analysis listing
 */

005272f0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE>:
  5272f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5272f4:	e1a05000 	mov	r5, r0
  5272f8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5272fc:	e1a06001 	mov	r6, r1
  527300:	eb0008b3 	bl	5295d4 <_ZN12DebugProfile15onKeyboardInputERKN3glf13KeyboardEventE>
  527304:	e595300c 	ldr	r3, [r5, #12]
  527308:	e59f45e8 	ldr	r4, [pc, #1512]	; 5278f8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x608>
  52730c:	e3530000 	cmp	r3, #0	; 0x0
  527310:	e08f4004 	add	r4, pc, r4
  527314:	0a0000a3 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527318:	e59f25dc 	ldr	r2, [pc, #1500]	; 5278fc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x60c>
  52731c:	e5933050 	ldr	r3, [r3, #80]
  527320:	e7947002 	ldr	r7, [r4, r2]
  527324:	e1a00003 	mov	r0, r3
  527328:	e1a01303 	lsl	r1, r3, #6
  52732c:	e5972010 	ldr	r2, [r7, #16]
  527330:	e0413183 	sub	r3, r1, r3, lsl #3
  527334:	e0823003 	add	r3, r2, r3
  527338:	e5938010 	ldr	r8, [r3, #16]
  52733c:	eb02cda4 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  527340:	e595300c 	ldr	r3, [r5, #12]
  527344:	e5972010 	ldr	r2, [r7, #16]
  527348:	e3580007 	cmp	r8, #7	; 0x7
  52734c:	13a08000 	movne	r8, #0	; 0x0
  527350:	03a08001 	moveq	r8, #1	; 0x1
  527354:	e593a050 	ldr	sl, [r3, #80]
  527358:	e1a0330a 	lsl	r3, sl, #6
  52735c:	e043318a 	sub	r3, r3, sl, lsl #3
  527360:	e0823003 	add	r3, r2, r3
  527364:	e593b010 	ldr	fp, [r3, #16]
  527368:	e35b0005 	cmp	fp, #5	; 0x5
  52736c:	03a0a001 	moveq	sl, #1	; 0x1
  527370:	e1a09000 	mov	r9, r0
  527374:	0a000002 	beq	527384 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x94>
  527378:	e35a0005 	cmp	sl, #5	; 0x5
  52737c:	13a0a000 	movne	sl, #0	; 0x0
  527380:	03a0a001 	moveq	sl, #1	; 0x1
  527384:	e59f7574 	ldr	r7, [pc, #1396]	; 527900 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x610>
  527388:	e35b0006 	cmp	fp, #6	; 0x6
  52738c:	13a00000 	movne	r0, #0	; 0x0
  527390:	03a00001 	moveq	r0, #1	; 0x1
  527394:	e58d0000 	str	r0, [sp]
  527398:	e35b0004 	cmp	fp, #4	; 0x4
  52739c:	13a0b000 	movne	fp, #0	; 0x0
  5273a0:	03a0b001 	moveq	fp, #1	; 0x1
  5273a4:	e7943007 	ldr	r3, [r4, r7]
  5273a8:	e5930000 	ldr	r0, [r3]
  5273ac:	ebf937e9 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  5273b0:	e3a01000 	mov	r1, #0	; 0x0
  5273b4:	eb0f824c 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  5273b8:	e5963014 	ldr	r3, [r6, #20]
  5273bc:	e2433001 	sub	r3, r3, #1	; 0x1
  5273c0:	e3530055 	cmp	r3, #85	; 0x55
  5273c4:	908ff103 	addls	pc, pc, r3, lsl #2
  5273c8:	ea000076 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273cc:	ea00022b 	b	527c80 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x990>
  5273d0:	ea000221 	b	527c5c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x96c>
  5273d4:	ea000170 	b	52799c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x6ac>
  5273d8:	ea000166 	b	527978 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x688>
  5273dc:	ea000124 	b	527874 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x584>
  5273e0:	ea000070 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273e4:	ea00006f 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273e8:	ea00006e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273ec:	ea00006d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273f0:	ea000119 	b	52785c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x56c>
  5273f4:	ea00006b 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5273f8:	ea00012d 	b	5278b4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x5c4>
  5273fc:	ea00010f 	b	527840 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x550>
  527400:	ea000068 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527404:	ea000067 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527408:	ea000066 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52740c:	ea000065 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527410:	ea0001f0 	b	527bd8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x8e8>
  527414:	ea000063 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527418:	ea000062 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52741c:	ea000061 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527420:	ea000060 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527424:	ea00005f 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527428:	ea00005e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52742c:	ea00005d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527430:	ea00005c 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527434:	ea00005b 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527438:	ea00005a 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52743c:	ea000059 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527440:	ea000058 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527444:	ea000057 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527448:	ea0001c2 	b	527b58 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x868>
  52744c:	ea000171 	b	527a18 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x728>
  527450:	ea000054 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527454:	ea000053 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527458:	ea00015f 	b	5279dc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x6ec>
  52745c:	ea000198 	b	527ac4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x7d4>
  527460:	ea00018f 	b	527aa4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x7b4>
  527464:	ea00002e 	b	527524 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x234>
  527468:	ea00004e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52746c:	ea00004d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527470:	ea00004c 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527474:	ea00004b 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527478:	ea00004a 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52747c:	ea000049 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527480:	ea000048 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527484:	ea000047 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527488:	ea000046 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52748c:	ea000045 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527490:	ea000044 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527494:	ea000043 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527498:	ea000042 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52749c:	ea000041 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274a0:	ea000040 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274a4:	ea00003f 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274a8:	ea00003e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274ac:	ea00003d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274b0:	ea00009b 	b	527724 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x434>
  5274b4:	ea00003b 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274b8:	ea00003a 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274bc:	ea0000da 	b	52782c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x53c>
  5274c0:	ea000038 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274c4:	ea000037 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274c8:	ea00007d 	b	5276c4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x3d4>
  5274cc:	ea000035 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274d0:	ea000034 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274d4:	ea000033 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274d8:	ea0000c4 	b	5277f0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x500>
  5274dc:	ea000065 	b	527678 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x388>
  5274e0:	ea000030 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274e4:	ea0000a6 	b	527784 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x494>
  5274e8:	ea00002e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274ec:	ea00002d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274f0:	ea000057 	b	527654 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x364>
  5274f4:	ea00004d 	b	527630 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x340>
  5274f8:	ea00002a 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5274fc:	ea000029 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527500:	ea000028 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527504:	ea000027 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527508:	ea000026 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52750c:	ea000025 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527510:	ea000024 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527514:	ea000023 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527518:	ea000022 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52751c:	ea000021 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527520:	ea000022 	b	5275b0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2c0>
  527524:	e59f33f0 	ldr	r3, [pc, #1008]	; 52791c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x62c>
  527528:	e7943003 	ldr	r3, [r4, r3]
  52752c:	e5d33000 	ldrb	r3, [r3]
  527530:	e3530000 	cmp	r3, #0	; 0x0
  527534:	1a00028d 	bne	527f70 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xc80>
  527538:	e59f33e0 	ldr	r3, [pc, #992]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  52753c:	e7943003 	ldr	r3, [r4, r3]
  527540:	e5931000 	ldr	r1, [r3]
  527544:	e30038b8 	movw	r3, #2232	; 0x8b8
  527548:	e181a0d3 	ldrd	sl, [r1, r3]
  52754c:	e1cda0f0 	strd	sl, [sp]
  527550:	e3a0ac01 	mov	sl, #256	; 0x100
  527554:	e1cd20d0 	ldrd	r2, [sp]
  527558:	e3a0b000 	mov	fp, #0	; 0x0
  52755c:	e002200a 	and	r2, r2, sl
  527560:	e003300b 	and	r3, r3, fp
  527564:	e3520c01 	cmp	r2, #256	; 0x100
  527568:	1a00000e 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52756c:	e3530000 	cmp	r3, #0	; 0x0
  527570:	1a00000c 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527574:	e5913708 	ldr	r3, [r1, #1800]
  527578:	e3530000 	cmp	r3, #0	; 0x0
  52757c:	1a000009 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527580:	e1d630b0 	ldrh	r3, [r6]
  527584:	e35300cc 	cmp	r3, #204	; 0xcc
  527588:	0a0002f6 	beq	528168 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe78>
  52758c:	e3580000 	cmp	r8, #0	; 0x0
  527590:	1a000001 	bne	52759c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2ac>
  527594:	e3590000 	cmp	r9, #0	; 0x0
  527598:	0a0000ab 	beq	52784c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x55c>
  52759c:	e595300c 	ldr	r3, [r5, #12]
  5275a0:	eddf7ad2 	flds	s15, [pc, #840]
  5275a4:	edc37a24 	fsts	s15, [r3, #144]
  5275a8:	e28dd014 	add	sp, sp, #20	; 0x14
  5275ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5275b0:	e59f3364 	ldr	r3, [pc, #868]	; 52791c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x62c>
  5275b4:	e7943003 	ldr	r3, [r4, r3]
  5275b8:	e5d33000 	ldrb	r3, [r3]
  5275bc:	e3530000 	cmp	r3, #0	; 0x0
  5275c0:	1a000274 	bne	527f98 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xca8>
  5275c4:	e59f3354 	ldr	r3, [pc, #852]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  5275c8:	e7943003 	ldr	r3, [r4, r3]
  5275cc:	e5931000 	ldr	r1, [r3]
  5275d0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5275d4:	e181a0d3 	ldrd	sl, [r1, r3]
  5275d8:	e1cda0f0 	strd	sl, [sp]
  5275dc:	e3a0ac01 	mov	sl, #256	; 0x100
  5275e0:	e1cd20d0 	ldrd	r2, [sp]
  5275e4:	e3a0b000 	mov	fp, #0	; 0x0
  5275e8:	e002200a 	and	r2, r2, sl
  5275ec:	e003300b 	and	r3, r3, fp
  5275f0:	e3520c01 	cmp	r2, #256	; 0x100
  5275f4:	1affffeb 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5275f8:	e3530000 	cmp	r3, #0	; 0x0
  5275fc:	1affffe9 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527600:	e5913708 	ldr	r3, [r1, #1800]
  527604:	e3530000 	cmp	r3, #0	; 0x0
  527608:	1affffe6 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52760c:	e1d630b0 	ldrh	r3, [r6]
  527610:	e35300cc 	cmp	r3, #204	; 0xcc
  527614:	0a0002de 	beq	528194 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xea4>
  527618:	e3580000 	cmp	r8, #0	; 0x0
  52761c:	0a000118 	beq	527a84 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  527620:	e595300c 	ldr	r3, [r5, #12]
  527624:	eddf7ab1 	flds	s15, [pc, #708]
  527628:	edc37a22 	fsts	s15, [r3, #136]
  52762c:	eaffffdd 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527630:	e5953010 	ldr	r3, [r5, #16]
  527634:	e3530004 	cmp	r3, #4	; 0x4
  527638:	908ff103 	addls	pc, pc, r3, lsl #2
  52763c:	eaffffd9 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527640:	ea0001de 	b	527dc0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xad0>
  527644:	ea0001d3 	b	527d98 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xaa8>
  527648:	ea0001c8 	b	527d70 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa80>
  52764c:	ea0001bd 	b	527d48 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa58>
  527650:	ea0001e4 	b	527de8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xaf8>
  527654:	e5953010 	ldr	r3, [r5, #16]
  527658:	e3530004 	cmp	r3, #4	; 0x4
  52765c:	908ff103 	addls	pc, pc, r3, lsl #2
  527660:	eaffffd0 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527664:	ea0001ad 	b	527d20 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa30>
  527668:	ea00019d 	b	527ce4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x9f4>
  52766c:	ea000192 	b	527cbc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x9cc>
  527670:	ea000187 	b	527c94 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x9a4>
  527674:	ea0001e5 	b	527e10 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xb20>
  527678:	e5953010 	ldr	r3, [r5, #16]
  52767c:	e2833001 	add	r3, r3, #1	; 0x1
  527680:	e5853010 	str	r3, [r5, #16]
  527684:	e3530004 	cmp	r3, #4	; 0x4
  527688:	c3a03000 	movgt	r3, #0	; 0x0
  52768c:	c5853010 	strgt	r3, [r5, #16]
  527690:	da000214 	ble	527ee8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbf8>
  527694:	e595300c 	ldr	r3, [r5, #12]
  527698:	e59f0264 	ldr	r0, [pc, #612]	; 527904 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x614>
  52769c:	e5931698 	ldr	r1, [r3, #1688]
  5276a0:	e08f0000 	add	r0, pc, r0
  5276a4:	eb0f7617 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5276a8:	ebff67bd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5276ac:	e595300c 	ldr	r3, [r5, #12]
  5276b0:	e5931698 	ldr	r1, [r3, #1688]
  5276b4:	e5900010 	ldr	r0, [r0, #16]
  5276b8:	e28dd014 	add	sp, sp, #20	; 0x14
  5276bc:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5276c0:	eaff8c46 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  5276c4:	e59f3254 	ldr	r3, [pc, #596]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  5276c8:	eddf7a89 	flds	s15, [pc, #548]
  5276cc:	eeb77a00 	fconsts	s14, #112
  5276d0:	e7943003 	ldr	r3, [r4, r3]
  5276d4:	e5932000 	ldr	r2, [r3]
  5276d8:	e282be61 	add	fp, r2, #1552	; 0x610
  5276dc:	eddb6a00 	flds	s13, [fp]
  5276e0:	ee767aa7 	fadds	s15, s13, s15
  5276e4:	ee170a90 	fmrs	r0, s15
  5276e8:	e5820610 	str	r0, [r2, #1552]
  5276ec:	e5933000 	ldr	r3, [r3]
  5276f0:	e2831e61 	add	r1, r3, #1552	; 0x610
  5276f4:	edd17a00 	flds	s15, [r1]
  5276f8:	eef47ac7 	fcmpes	s15, s14
  5276fc:	eef1fa10 	fmstat
  527700:	cef07a47 	fcpysgt	s15, s14
  527704:	ca000003 	bgt	527718 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x428>
  527708:	eebf7a00 	fconsts	s14, #240
  52770c:	eef47a47 	fcmps	s15, s14
  527710:	eef1fa10 	fmstat
  527714:	4ef07a47 	fcpysmi	s15, s14
  527718:	ee172a90 	fmrs	r2, s15
  52771c:	e5832610 	str	r2, [r3, #1552]
  527720:	eaffffa0 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527724:	e59f31f4 	ldr	r3, [pc, #500]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527728:	eddf7a71 	flds	s15, [pc, #452]
  52772c:	eeb77a00 	fconsts	s14, #112
  527730:	e7943003 	ldr	r3, [r4, r3]
  527734:	e5932000 	ldr	r2, [r3]
  527738:	e282ae61 	add	sl, r2, #1552	; 0x610
  52773c:	edda6a00 	flds	s13, [sl]
  527740:	ee767ae7 	fsubs	s15, s13, s15
  527744:	ee17ba90 	fmrs	fp, s15
  527748:	e582b610 	str	fp, [r2, #1552]
  52774c:	e5933000 	ldr	r3, [r3]
  527750:	e2830e61 	add	r0, r3, #1552	; 0x610
  527754:	edd07a00 	flds	s15, [r0]
  527758:	eef47ac7 	fcmpes	s15, s14
  52775c:	eef1fa10 	fmstat
  527760:	cef07a47 	fcpysgt	s15, s14
  527764:	ca000003 	bgt	527778 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x488>
  527768:	eebf7a00 	fconsts	s14, #240
  52776c:	eef47a47 	fcmps	s15, s14
  527770:	eef1fa10 	fmstat
  527774:	4ef07a47 	fcpysmi	s15, s14
  527778:	ee171a90 	fmrs	r1, s15
  52777c:	e5831610 	str	r1, [r3, #1552]
  527780:	eaffff88 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527784:	e595300c 	ldr	r3, [r5, #12]
  527788:	e59f0178 	ldr	r0, [pc, #376]	; 527908 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x618>
  52778c:	e5931698 	ldr	r1, [r3, #1688]
  527790:	e08f0000 	add	r0, pc, r0
  527794:	eb0f75db 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527798:	e595300c 	ldr	r3, [r5, #12]
  52779c:	e59f0168 	ldr	r0, [pc, #360]	; 52790c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x61c>
  5277a0:	e593169c 	ldr	r1, [r3, #1692]
  5277a4:	e08f0000 	add	r0, pc, r0
  5277a8:	eb0f75d6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5277ac:	e595300c 	ldr	r3, [r5, #12]
  5277b0:	e59f0158 	ldr	r0, [pc, #344]	; 527910 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x620>
  5277b4:	e59316a0 	ldr	r1, [r3, #1696]
  5277b8:	e08f0000 	add	r0, pc, r0
  5277bc:	eb0f75d1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5277c0:	e595300c 	ldr	r3, [r5, #12]
  5277c4:	e59f0148 	ldr	r0, [pc, #328]	; 527914 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x624>
  5277c8:	e59316a4 	ldr	r1, [r3, #1700]
  5277cc:	e08f0000 	add	r0, pc, r0
  5277d0:	eb0f75cc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5277d4:	e595300c 	ldr	r3, [r5, #12]
  5277d8:	e59f0138 	ldr	r0, [pc, #312]	; 527918 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x628>
  5277dc:	e59316a8 	ldr	r1, [r3, #1704]
  5277e0:	e08f0000 	add	r0, pc, r0
  5277e4:	e28dd014 	add	sp, sp, #20	; 0x14
  5277e8:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5277ec:	ea0f75c5 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5277f0:	e5953010 	ldr	r3, [r5, #16]
  5277f4:	e2433001 	sub	r3, r3, #1	; 0x1
  5277f8:	e5853010 	str	r3, [r5, #16]
  5277fc:	e3530000 	cmp	r3, #0	; 0x0
  527800:	b3a03004 	movlt	r3, #4	; 0x4
  527804:	b5853010 	strlt	r3, [r5, #16]
  527808:	ba0001a9 	blt	527eb4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbc4>
  52780c:	e3530004 	cmp	r3, #4	; 0x4
  527810:	908ff103 	addls	pc, pc, r3, lsl #2
  527814:	eaffff63 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527818:	ea0001a0 	b	527ea0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbb0>
  52781c:	ea000193 	b	527e70 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xb80>
  527820:	ea00018b 	b	527e54 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xb64>
  527824:	ea000183 	b	527e38 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xb48>
  527828:	ea0001a1 	b	527eb4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbc4>
  52782c:	e59f30ec 	ldr	r3, [pc, #236]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527830:	eddf7a2e 	flds	s15, [pc, #184]
  527834:	e7943003 	ldr	r3, [r4, r3]
  527838:	e5933000 	ldr	r3, [r3]
  52783c:	eaffffb5 	b	527718 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x428>
  527840:	e1d630b0 	ldrh	r3, [r6]
  527844:	e35300cc 	cmp	r3, #204	; 0xcc
  527848:	0a000207 	beq	52806c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd7c>
  52784c:	e595300c 	ldr	r3, [r5, #12]
  527850:	eddf7a26 	flds	s15, [pc, #152]
  527854:	edc37a23 	fsts	s15, [r3, #140]
  527858:	eaffff52 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52785c:	e1d630b0 	ldrh	r3, [r6]
  527860:	e35300cc 	cmp	r3, #204	; 0xcc
  527864:	0a000208 	beq	52808c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd9c>
  527868:	e3580000 	cmp	r8, #0	; 0x0
  52786c:	1afffff6 	bne	52784c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x55c>
  527870:	eaffff47 	b	527594 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2a4>
  527874:	ed957a06 	flds	s14, [r5, #24]
  527878:	eddf7a3c 	flds	s15, [pc, #240]
  52787c:	ee777a27 	fadds	s15, s14, s15
  527880:	eeb77a00 	fconsts	s14, #112
  527884:	edc57a06 	fsts	s15, [r5, #24]
  527888:	eef47ac7 	fcmpes	s15, s14
  52788c:	eef1fa10 	fmstat
  527890:	da000001 	ble	52789c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x5ac>
  527894:	eef07a47 	fcpys	s15, s14
  527898:	ed857a06 	fsts	s14, [r5, #24]
  52789c:	e595300c 	ldr	r3, [r5, #12]
  5278a0:	ee171a90 	fmrs	r1, s15
  5278a4:	e59305cc 	ldr	r0, [r3, #1484]
  5278a8:	e28dd014 	add	sp, sp, #20	; 0x14
  5278ac:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5278b0:	eafd1654 	b	46d208 <_ZN16CCarMorphingMesh13setBackWeightEf>
  5278b4:	e1d630b0 	ldrh	r3, [r6]
  5278b8:	e35300cc 	cmp	r3, #204	; 0xcc
  5278bc:	0a0001d3 	beq	528010 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd20>
  5278c0:	e35a0000 	cmp	sl, #0	; 0x0
  5278c4:	1a000181 	bne	527ed0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbe0>
  5278c8:	e35b0000 	cmp	fp, #0	; 0x0
  5278cc:	1a00017f 	bne	527ed0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbe0>
  5278d0:	e59da000 	ldr	sl, [sp]
  5278d4:	e35a0000 	cmp	sl, #0	; 0x0
  5278d8:	1a00017c 	bne	527ed0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xbe0>
  5278dc:	e3580000 	cmp	r8, #0	; 0x0
  5278e0:	1affffd9 	bne	52784c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x55c>
  5278e4:	e3590000 	cmp	r9, #0	; 0x0
  5278e8:	1affff2b 	bne	52759c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2ac>
  5278ec:	eaffff2d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5278f0:	00000000 	.word	0x00000000
  5278f4:	3dcccccd 	.word	0x3dcccccd
  5278f8:	0095e194 	.word	0x0095e194
  5278fc:	00003600 	.word	0x00003600
  527900:	000047e0 	.word	0x000047e0
  527904:	0081e660 	.word	0x0081e660
  527908:	0081e5fc 	.word	0x0081e5fc
  52790c:	0081e5fc 	.word	0x0081e5fc
  527910:	0081e5fc 	.word	0x0081e5fc
  527914:	0081e5f8 	.word	0x0081e5f8
  527918:	0081e5f8 	.word	0x0081e5f8
  52791c:	00000700 	.word	0x00000700
  527920:	00003748 	.word	0x00003748
  527924:	0081e038 	.word	0x0081e038
  527928:	0081e000 	.word	0x0081e000
  52792c:	0081dfc4 	.word	0x0081dfc4
  527930:	0081df74 	.word	0x0081df74
  527934:	0081df84 	.word	0x0081df84
  527938:	0081df4c 	.word	0x0081df4c
  52793c:	0081df10 	.word	0x0081df10
  527940:	0081ded4 	.word	0x0081ded4
  527944:	0081def8 	.word	0x0081def8
  527948:	0081ded0 	.word	0x0081ded0
  52794c:	0081df10 	.word	0x0081df10
  527950:	0081ded8 	.word	0x0081ded8
  527954:	0081dea0 	.word	0x0081dea0
  527958:	0081de54 	.word	0x0081de54
  52795c:	0081deb0 	.word	0x0081deb0
  527960:	0081de5c 	.word	0x0081de5c
  527964:	0081de24 	.word	0x0081de24
  527968:	0081ddec 	.word	0x0081ddec
  52796c:	0081ddb4 	.word	0x0081ddb4
  527970:	3d4ccccd 	.word	0x3d4ccccd
  527974:	00000000 	.word	0x00000000
  527978:	ed957a06 	flds	s14, [r5, #24]
  52797c:	ed5f7a05 	flds	s15, [pc, #-20]
  527980:	ee777a67 	fsubs	s15, s14, s15
  527984:	ed1f7a06 	flds	s14, [pc, #-24]
  527988:	eef47ac7 	fcmpes	s15, s14
  52798c:	edc57a06 	fsts	s15, [r5, #24]
  527990:	eef1fa10 	fmstat
  527994:	4affffbe 	bmi	527894 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x5a4>
  527998:	eaffffbf 	b	52789c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x5ac>
  52799c:	ed957a05 	flds	s14, [r5, #20]
  5279a0:	ed5f7a0e 	flds	s15, [pc, #-56]
  5279a4:	ee777a27 	fadds	s15, s14, s15
  5279a8:	eeb77a00 	fconsts	s14, #112
  5279ac:	edc57a05 	fsts	s15, [r5, #20]
  5279b0:	eef47ac7 	fcmpes	s15, s14
  5279b4:	eef1fa10 	fmstat
  5279b8:	da000001 	ble	5279c4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x6d4>
  5279bc:	eef07a47 	fcpys	s15, s14
  5279c0:	ed857a05 	fsts	s14, [r5, #20]
  5279c4:	e595300c 	ldr	r3, [r5, #12]
  5279c8:	ee171a90 	fmrs	r1, s15
  5279cc:	e59305cc 	ldr	r0, [r3, #1484]
  5279d0:	e28dd014 	add	sp, sp, #20	; 0x14
  5279d4:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5279d8:	eafd15fa 	b	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>
  5279dc:	e35a0000 	cmp	sl, #0	; 0x0
  5279e0:	1afffef0 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5279e4:	e35b0000 	cmp	fp, #0	; 0x0
  5279e8:	1afffeee 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5279ec:	e1d630b0 	ldrh	r3, [r6]
  5279f0:	e35300cc 	cmp	r3, #204	; 0xcc
  5279f4:	0a0001cb 	beq	528128 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe38>
  5279f8:	e3580000 	cmp	r8, #0	; 0x0
  5279fc:	1a000001 	bne	527a08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x718>
  527a00:	e3590000 	cmp	r9, #0	; 0x0
  527a04:	0affff05 	beq	527620 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x330>
  527a08:	e595300c 	ldr	r3, [r5, #12]
  527a0c:	ed5f7a28 	flds	s15, [pc, #-160]
  527a10:	edc37a25 	fsts	s15, [r3, #148]
  527a14:	eafffee3 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527a18:	e51f3100 	ldr	r3, [pc, #-256]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527a1c:	e30018b8 	movw	r1, #2232	; 0x8b8
  527a20:	e3a00c01 	mov	r0, #256	; 0x100
  527a24:	e7943003 	ldr	r3, [r4, r3]
  527a28:	e593c000 	ldr	ip, [r3]
  527a2c:	e18c20d1 	ldrd	r2, [ip, r1]
  527a30:	e3a01000 	mov	r1, #0	; 0x0
  527a34:	e1cd20f8 	strd	r2, [sp, #8]
  527a38:	e0022000 	and	r2, r2, r0
  527a3c:	e3520c01 	cmp	r2, #256	; 0x100
  527a40:	e0033001 	and	r3, r3, r1
  527a44:	1afffed7 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527a48:	e3530000 	cmp	r3, #0	; 0x0
  527a4c:	1afffed5 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527a50:	e59c3708 	ldr	r3, [ip, #1800]
  527a54:	e3530000 	cmp	r3, #0	; 0x0
  527a58:	1afffed2 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527a5c:	e1d630b0 	ldrh	r3, [r6]
  527a60:	e35300cc 	cmp	r3, #204	; 0xcc
  527a64:	0a0001a3 	beq	5280f8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe08>
  527a68:	e35a0000 	cmp	sl, #0	; 0x0
  527a6c:	1a000004 	bne	527a84 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  527a70:	e35b0000 	cmp	fp, #0	; 0x0
  527a74:	1a000002 	bne	527a84 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  527a78:	e59d2000 	ldr	r2, [sp]
  527a7c:	e3520000 	cmp	r2, #0	; 0x0
  527a80:	0affff95 	beq	5278dc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x5ec>
  527a84:	e595300c 	ldr	r3, [r5, #12]
  527a88:	ed5f7a47 	flds	s15, [pc, #-284]
  527a8c:	edc37a22 	fsts	s15, [r3, #136]
  527a90:	ebf98c18 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  527a94:	e3a01002 	mov	r1, #2	; 0x2
  527a98:	e28dd014 	add	sp, sp, #20	; 0x14
  527a9c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527aa0:	eafbec2a 	b	422b50 <_ZN11CHudManager12blink_XPERIAEi>
  527aa4:	e1d630b0 	ldrh	r3, [r6]
  527aa8:	e35300cc 	cmp	r3, #204	; 0xcc
  527aac:	0a000166 	beq	52804c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd5c>
  527ab0:	e3580000 	cmp	r8, #0	; 0x0
  527ab4:	1affffd3 	bne	527a08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x718>
  527ab8:	e3590000 	cmp	r9, #0	; 0x0
  527abc:	0afffeb9 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ac0:	eaffffd0 	b	527a08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x718>
  527ac4:	e51f31b0 	ldr	r3, [pc, #-432]	; 52791c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x62c>
  527ac8:	e7943003 	ldr	r3, [r4, r3]
  527acc:	e5d33000 	ldrb	r3, [r3]
  527ad0:	e3530000 	cmp	r3, #0	; 0x0
  527ad4:	1a000139 	bne	527fc0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xcd0>
  527ad8:	e51f31c0 	ldr	r3, [pc, #-448]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527adc:	e7943003 	ldr	r3, [r4, r3]
  527ae0:	e5931000 	ldr	r1, [r3]
  527ae4:	e30038b8 	movw	r3, #2232	; 0x8b8
  527ae8:	e181a0d3 	ldrd	sl, [r1, r3]
  527aec:	e1cda0f0 	strd	sl, [sp]
  527af0:	e3a0ac01 	mov	sl, #256	; 0x100
  527af4:	e1cd20d0 	ldrd	r2, [sp]
  527af8:	e3a0b000 	mov	fp, #0	; 0x0
  527afc:	e002200a 	and	r2, r2, sl
  527b00:	e003300b 	and	r3, r3, fp
  527b04:	e3520c01 	cmp	r2, #256	; 0x100
  527b08:	1afffea6 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527b0c:	e3530000 	cmp	r3, #0	; 0x0
  527b10:	1afffea4 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527b14:	e5913708 	ldr	r3, [r1, #1800]
  527b18:	e3530000 	cmp	r3, #0	; 0x0
  527b1c:	1afffea1 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527b20:	e3580000 	cmp	r8, #0	; 0x0
  527b24:	1a000160 	bne	5280ac <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdbc>
  527b28:	e3590000 	cmp	r9, #0	; 0x0
  527b2c:	1a00015e 	bne	5280ac <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdbc>
  527b30:	e1d630b0 	ldrh	r3, [r6]
  527b34:	e35300cc 	cmp	r3, #204	; 0xcc
  527b38:	1affff43 	bne	52784c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x55c>
  527b3c:	e595300c 	ldr	r3, [r5, #12]
  527b40:	ed5f7a75 	flds	s15, [pc, #-468]
  527b44:	edc37a24 	fsts	s15, [r3, #144]
  527b48:	eef77a00 	fconsts	s15, #112
  527b4c:	e595300c 	ldr	r3, [r5, #12]
  527b50:	edc37a23 	fsts	s15, [r3, #140]
  527b54:	eafffe93 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527b58:	e51f3244 	ldr	r3, [pc, #-580]	; 52791c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x62c>
  527b5c:	e7943003 	ldr	r3, [r4, r3]
  527b60:	e5d33000 	ldrb	r3, [r3]
  527b64:	e3530000 	cmp	r3, #0	; 0x0
  527b68:	1a00011e 	bne	527fe8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xcf8>
  527b6c:	e51f3254 	ldr	r3, [pc, #-596]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527b70:	e7943003 	ldr	r3, [r4, r3]
  527b74:	e5931000 	ldr	r1, [r3]
  527b78:	e30038b8 	movw	r3, #2232	; 0x8b8
  527b7c:	e181a0d3 	ldrd	sl, [r1, r3]
  527b80:	e1cda0f0 	strd	sl, [sp]
  527b84:	e3a0ac01 	mov	sl, #256	; 0x100
  527b88:	e1cd20d0 	ldrd	r2, [sp]
  527b8c:	e3a0b000 	mov	fp, #0	; 0x0
  527b90:	e002200a 	and	r2, r2, sl
  527b94:	e003300b 	and	r3, r3, fp
  527b98:	e3520c01 	cmp	r2, #256	; 0x100
  527b9c:	1afffe81 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ba0:	e3530000 	cmp	r3, #0	; 0x0
  527ba4:	1afffe7f 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ba8:	e5913708 	ldr	r3, [r1, #1800]
  527bac:	e3530000 	cmp	r3, #0	; 0x0
  527bb0:	1afffe7c 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527bb4:	e1d630b0 	ldrh	r3, [r6]
  527bb8:	e35300cc 	cmp	r3, #204	; 0xcc
  527bbc:	1afffe95 	bne	527618 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x328>
  527bc0:	e3580000 	cmp	r8, #0	; 0x0
  527bc4:	0a000141 	beq	5280d0 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xde0>
  527bc8:	eef77a00 	fconsts	s15, #112
  527bcc:	e595300c 	ldr	r3, [r5, #12]
  527bd0:	edc37a22 	fsts	s15, [r3, #136]
  527bd4:	eafffe73 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527bd8:	e595000c 	ldr	r0, [r5, #12]
  527bdc:	eb03ccbe 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  527be0:	e1a07000 	mov	r7, r0
  527be4:	e595000c 	ldr	r0, [r5, #12]
  527be8:	e5973000 	ldr	r3, [r7]
  527bec:	e5936054 	ldr	r6, [r3, #84]
  527bf0:	eb03ccb9 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  527bf4:	e59010f8 	ldr	r1, [r0, #248]
  527bf8:	e1a00007 	mov	r0, r7
  527bfc:	e2011018 	and	r1, r1, #24	; 0x18
  527c00:	e2511018 	subs	r1, r1, #24	; 0x18
  527c04:	13a01001 	movne	r1, #1	; 0x1
  527c08:	e12fff36 	blx	r6
  527c0c:	e595500c 	ldr	r5, [r5, #12]
  527c10:	e1a00005 	mov	r0, r5
  527c14:	eb03ccb0 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  527c18:	e3a01001 	mov	r1, #1	; 0x1
  527c1c:	e59030f8 	ldr	r3, [r0, #248]
  527c20:	e2033018 	and	r3, r3, #24	; 0x18
  527c24:	e3530018 	cmp	r3, #24	; 0x18
  527c28:	e5953008 	ldr	r3, [r5, #8]
  527c2c:	03833002 	orreq	r3, r3, #2	; 0x2
  527c30:	13c33002 	bicne	r3, r3, #2	; 0x2
  527c34:	e5853008 	str	r3, [r5, #8]
  527c38:	e51f3320 	ldr	r3, [pc, #-800]	; 527920 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x630>
  527c3c:	e7943003 	ldr	r3, [r4, r3]
  527c40:	e5933000 	ldr	r3, [r3]
  527c44:	e5933024 	ldr	r3, [r3, #36]
  527c48:	e1a00003 	mov	r0, r3
  527c4c:	e5933000 	ldr	r3, [r3]
  527c50:	e1a0e00f 	mov	lr, pc
  527c54:	e593f054 	ldr	pc, [r3, #84]
  527c58:	eafffe52 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527c5c:	ed957a05 	flds	s14, [r5, #20]
  527c60:	ed5f7abe 	flds	s15, [pc, #-760]
  527c64:	ee777a67 	fsubs	s15, s14, s15
  527c68:	ed1f7abf 	flds	s14, [pc, #-764]
  527c6c:	eef47ac7 	fcmpes	s15, s14
  527c70:	edc57a05 	fsts	s15, [r5, #20]
  527c74:	eef1fa10 	fmstat
  527c78:	4affff4f 	bmi	5279bc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x6cc>
  527c7c:	eaffff50 	b	5279c4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x6d4>
  527c80:	e595000c 	ldr	r0, [r5, #12]
  527c84:	e3a01000 	mov	r1, #0	; 0x0
  527c88:	e28dd014 	add	sp, sp, #20	; 0x14
  527c8c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527c90:	ea0406d0 	b	6297d8 <_ZN7Vehicle6repairEb>
  527c94:	e595300c 	ldr	r3, [r5, #12]
  527c98:	e51f037c 	ldr	r0, [pc, #-892]	; 527924 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x634>
  527c9c:	e59346a4 	ldr	r4, [r3, #1700]
  527ca0:	e08f0000 	add	r0, pc, r0
  527ca4:	e2844001 	add	r4, r4, #1	; 0x1
  527ca8:	e1a01004 	mov	r1, r4
  527cac:	eb0f7495 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527cb0:	e595300c 	ldr	r3, [r5, #12]
  527cb4:	e58346a4 	str	r4, [r3, #1700]
  527cb8:	eafffe3a 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527cbc:	e595300c 	ldr	r3, [r5, #12]
  527cc0:	e51f03a0 	ldr	r0, [pc, #-928]	; 527928 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x638>
  527cc4:	e59346a0 	ldr	r4, [r3, #1696]
  527cc8:	e08f0000 	add	r0, pc, r0
  527ccc:	e2844001 	add	r4, r4, #1	; 0x1
  527cd0:	e1a01004 	mov	r1, r4
  527cd4:	eb0f748b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527cd8:	e595300c 	ldr	r3, [r5, #12]
  527cdc:	e58346a0 	str	r4, [r3, #1696]
  527ce0:	eafffe30 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ce4:	e595300c 	ldr	r3, [r5, #12]
  527ce8:	e51f03c4 	ldr	r0, [pc, #-964]	; 52792c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x63c>
  527cec:	e593469c 	ldr	r4, [r3, #1692]
  527cf0:	e08f0000 	add	r0, pc, r0
  527cf4:	e2844001 	add	r4, r4, #1	; 0x1
  527cf8:	e1a01004 	mov	r1, r4
  527cfc:	eb0f7481 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527d00:	e595300c 	ldr	r3, [r5, #12]
  527d04:	e583469c 	str	r4, [r3, #1692]
  527d08:	ebff6625 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  527d0c:	e1a01004 	mov	r1, r4
  527d10:	e5900010 	ldr	r0, [r0, #16]
  527d14:	e28dd014 	add	sp, sp, #20	; 0x14
  527d18:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527d1c:	eaff8aaf 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  527d20:	e595300c 	ldr	r3, [r5, #12]
  527d24:	e51f03fc 	ldr	r0, [pc, #-1020]	; 527930 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x640>
  527d28:	e5934698 	ldr	r4, [r3, #1688]
  527d2c:	e08f0000 	add	r0, pc, r0
  527d30:	e2844001 	add	r4, r4, #1	; 0x1
  527d34:	e1a01004 	mov	r1, r4
  527d38:	eb0f7472 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527d3c:	e595300c 	ldr	r3, [r5, #12]
  527d40:	e5834698 	str	r4, [r3, #1688]
  527d44:	eaffffef 	b	527d08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa18>
  527d48:	e595300c 	ldr	r3, [r5, #12]
  527d4c:	e51f0420 	ldr	r0, [pc, #-1056]	; 527934 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x644>
  527d50:	e59346a4 	ldr	r4, [r3, #1700]
  527d54:	e08f0000 	add	r0, pc, r0
  527d58:	e2444001 	sub	r4, r4, #1	; 0x1
  527d5c:	e1a01004 	mov	r1, r4
  527d60:	eb0f7468 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527d64:	e595300c 	ldr	r3, [r5, #12]
  527d68:	e58346a4 	str	r4, [r3, #1700]
  527d6c:	eafffe0d 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527d70:	e595300c 	ldr	r3, [r5, #12]
  527d74:	e51f0444 	ldr	r0, [pc, #-1092]	; 527938 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x648>
  527d78:	e59346a0 	ldr	r4, [r3, #1696]
  527d7c:	e08f0000 	add	r0, pc, r0
  527d80:	e2444001 	sub	r4, r4, #1	; 0x1
  527d84:	e1a01004 	mov	r1, r4
  527d88:	eb0f745e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527d8c:	e595300c 	ldr	r3, [r5, #12]
  527d90:	e58346a0 	str	r4, [r3, #1696]
  527d94:	eafffe03 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527d98:	e595300c 	ldr	r3, [r5, #12]
  527d9c:	e51f0468 	ldr	r0, [pc, #-1128]	; 52793c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x64c>
  527da0:	e593469c 	ldr	r4, [r3, #1692]
  527da4:	e08f0000 	add	r0, pc, r0
  527da8:	e2444001 	sub	r4, r4, #1	; 0x1
  527dac:	e1a01004 	mov	r1, r4
  527db0:	eb0f7454 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527db4:	e595300c 	ldr	r3, [r5, #12]
  527db8:	e583469c 	str	r4, [r3, #1692]
  527dbc:	eaffffd1 	b	527d08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa18>
  527dc0:	e595300c 	ldr	r3, [r5, #12]
  527dc4:	e51f048c 	ldr	r0, [pc, #-1164]	; 527940 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x650>
  527dc8:	e5934698 	ldr	r4, [r3, #1688]
  527dcc:	e08f0000 	add	r0, pc, r0
  527dd0:	e2444001 	sub	r4, r4, #1	; 0x1
  527dd4:	e1a01004 	mov	r1, r4
  527dd8:	eb0f744a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527ddc:	e595300c 	ldr	r3, [r5, #12]
  527de0:	e5834698 	str	r4, [r3, #1688]
  527de4:	eaffffc7 	b	527d08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xa18>
  527de8:	e595300c 	ldr	r3, [r5, #12]
  527dec:	e51f04b0 	ldr	r0, [pc, #-1200]	; 527944 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x654>
  527df0:	e59346a8 	ldr	r4, [r3, #1704]
  527df4:	e08f0000 	add	r0, pc, r0
  527df8:	e2444001 	sub	r4, r4, #1	; 0x1
  527dfc:	e1a01004 	mov	r1, r4
  527e00:	eb0f7440 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527e04:	e595300c 	ldr	r3, [r5, #12]
  527e08:	e58346a8 	str	r4, [r3, #1704]
  527e0c:	eafffde5 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527e10:	e595300c 	ldr	r3, [r5, #12]
  527e14:	e51f04d4 	ldr	r0, [pc, #-1236]	; 527948 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x658>
  527e18:	e59346a8 	ldr	r4, [r3, #1704]
  527e1c:	e08f0000 	add	r0, pc, r0
  527e20:	e2844001 	add	r4, r4, #1	; 0x1
  527e24:	e1a01004 	mov	r1, r4
  527e28:	eb0f7436 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527e2c:	e595300c 	ldr	r3, [r5, #12]
  527e30:	e58346a8 	str	r4, [r3, #1704]
  527e34:	eafffddb 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527e38:	e595300c 	ldr	r3, [r5, #12]
  527e3c:	e51f04f8 	ldr	r0, [pc, #-1272]	; 52794c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x65c>
  527e40:	e59316a4 	ldr	r1, [r3, #1700]
  527e44:	e08f0000 	add	r0, pc, r0
  527e48:	e28dd014 	add	sp, sp, #20	; 0x14
  527e4c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527e50:	ea0f742c 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527e54:	e595300c 	ldr	r3, [r5, #12]
  527e58:	e51f0510 	ldr	r0, [pc, #-1296]	; 527950 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x660>
  527e5c:	e59316a0 	ldr	r1, [r3, #1696]
  527e60:	e08f0000 	add	r0, pc, r0
  527e64:	e28dd014 	add	sp, sp, #20	; 0x14
  527e68:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527e6c:	ea0f7425 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527e70:	e595300c 	ldr	r3, [r5, #12]
  527e74:	e51f0528 	ldr	r0, [pc, #-1320]	; 527954 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x664>
  527e78:	e593169c 	ldr	r1, [r3, #1692]
  527e7c:	e08f0000 	add	r0, pc, r0
  527e80:	eb0f7420 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527e84:	ebff65c6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  527e88:	e595300c 	ldr	r3, [r5, #12]
  527e8c:	e593169c 	ldr	r1, [r3, #1692]
  527e90:	e5900010 	ldr	r0, [r0, #16]
  527e94:	e28dd014 	add	sp, sp, #20	; 0x14
  527e98:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527e9c:	eaff8a4f 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  527ea0:	e595300c 	ldr	r3, [r5, #12]
  527ea4:	e51f0554 	ldr	r0, [pc, #-1364]	; 527958 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x668>
  527ea8:	e5931698 	ldr	r1, [r3, #1688]
  527eac:	e08f0000 	add	r0, pc, r0
  527eb0:	eafffdfb 	b	5276a4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x3b4>
  527eb4:	e595300c 	ldr	r3, [r5, #12]
  527eb8:	e51f0564 	ldr	r0, [pc, #-1380]	; 52795c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x66c>
  527ebc:	e59316a8 	ldr	r1, [r3, #1704]
  527ec0:	e08f0000 	add	r0, pc, r0
  527ec4:	e28dd014 	add	sp, sp, #20	; 0x14
  527ec8:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527ecc:	ea0f740d 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527ed0:	e7943007 	ldr	r3, [r4, r7]
  527ed4:	e5930000 	ldr	r0, [r3]
  527ed8:	ebf9a694 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  527edc:	e3500000 	cmp	r0, #0	; 0x0
  527ee0:	0afffdb0 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ee4:	eafffee6 	b	527a84 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x794>
  527ee8:	e3530004 	cmp	r3, #4	; 0x4
  527eec:	908ff103 	addls	pc, pc, r3, lsl #2
  527ef0:	eafffdac 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527ef4:	eafffde6 	b	527694 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x3a4>
  527ef8:	ea000017 	b	527f5c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xc6c>
  527efc:	ea00000f 	b	527f40 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xc50>
  527f00:	ea000007 	b	527f24 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xc34>
  527f04:	eaffffff 	b	527f08 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xc18>
  527f08:	e595300c 	ldr	r3, [r5, #12]
  527f0c:	e51f05b4 	ldr	r0, [pc, #-1460]	; 527960 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x670>
  527f10:	e59316a8 	ldr	r1, [r3, #1704]
  527f14:	e08f0000 	add	r0, pc, r0
  527f18:	e28dd014 	add	sp, sp, #20	; 0x14
  527f1c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527f20:	ea0f73f8 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527f24:	e595300c 	ldr	r3, [r5, #12]
  527f28:	e51f05cc 	ldr	r0, [pc, #-1484]	; 527964 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x674>
  527f2c:	e59316a4 	ldr	r1, [r3, #1700]
  527f30:	e08f0000 	add	r0, pc, r0
  527f34:	e28dd014 	add	sp, sp, #20	; 0x14
  527f38:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527f3c:	ea0f73f1 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527f40:	e595300c 	ldr	r3, [r5, #12]
  527f44:	e51f05e4 	ldr	r0, [pc, #-1508]	; 527968 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x678>
  527f48:	e59316a0 	ldr	r1, [r3, #1696]
  527f4c:	e08f0000 	add	r0, pc, r0
  527f50:	e28dd014 	add	sp, sp, #20	; 0x14
  527f54:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  527f58:	ea0f73ea 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  527f5c:	e595300c 	ldr	r3, [r5, #12]
  527f60:	e51f05fc 	ldr	r0, [pc, #-1532]	; 52796c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x67c>
  527f64:	e593169c 	ldr	r1, [r3, #1692]
  527f68:	e08f0000 	add	r0, pc, r0
  527f6c:	eaffffc3 	b	527e80 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xb90>
  527f70:	ebfce3c9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527f74:	e5903008 	ldr	r3, [r0, #8]
  527f78:	e3530000 	cmp	r3, #0	; 0x0
  527f7c:	0afffd6d 	beq	527538 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x248>
  527f80:	ebfce3c5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527f84:	e5900008 	ldr	r0, [r0, #8]
  527f88:	ebfd6270 	bl	480950 <_ZNK4Race8getStateEv>
  527f8c:	e3500002 	cmp	r0, #2	; 0x2
  527f90:	1afffd84 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527f94:	eafffd67 	b	527538 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x248>
  527f98:	ebfce3bf 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527f9c:	e5903008 	ldr	r3, [r0, #8]
  527fa0:	e3530000 	cmp	r3, #0	; 0x0
  527fa4:	0afffd86 	beq	5275c4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2d4>
  527fa8:	ebfce3bb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527fac:	e5900008 	ldr	r0, [r0, #8]
  527fb0:	ebfd6266 	bl	480950 <_ZNK4Race8getStateEv>
  527fb4:	e3500002 	cmp	r0, #2	; 0x2
  527fb8:	1afffd7a 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527fbc:	eafffd80 	b	5275c4 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2d4>
  527fc0:	ebfce3b5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527fc4:	e5903008 	ldr	r3, [r0, #8]
  527fc8:	e3530000 	cmp	r3, #0	; 0x0
  527fcc:	0afffec1 	beq	527ad8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x7e8>
  527fd0:	ebfce3b1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527fd4:	e5900008 	ldr	r0, [r0, #8]
  527fd8:	ebfd625c 	bl	480950 <_ZNK4Race8getStateEv>
  527fdc:	e3500002 	cmp	r0, #2	; 0x2
  527fe0:	1afffd70 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  527fe4:	eafffebb 	b	527ad8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x7e8>
  527fe8:	ebfce3ab 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527fec:	e5903008 	ldr	r3, [r0, #8]
  527ff0:	e3530000 	cmp	r3, #0	; 0x0
  527ff4:	0afffedc 	beq	527b6c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x87c>
  527ff8:	ebfce3a7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  527ffc:	e5900008 	ldr	r0, [r0, #8]
  528000:	ebfd6252 	bl	480950 <_ZNK4Race8getStateEv>
  528004:	e3500002 	cmp	r0, #2	; 0x2
  528008:	1afffd66 	bne	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52800c:	eafffed6 	b	527b6c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x87c>
  528010:	e35a0000 	cmp	sl, #0	; 0x0
  528014:	1a000028 	bne	5280bc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdcc>
  528018:	e35b0000 	cmp	fp, #0	; 0x0
  52801c:	1a000026 	bne	5280bc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdcc>
  528020:	e59d3000 	ldr	r3, [sp]
  528024:	e3530000 	cmp	r3, #0	; 0x0
  528028:	1a000023 	bne	5280bc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdcc>
  52802c:	e3580000 	cmp	r8, #0	; 0x0
  528030:	1a000011 	bne	52807c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd8c>
  528034:	e3590000 	cmp	r9, #0	; 0x0
  528038:	0afffd5a 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52803c:	eef77a00 	fconsts	s15, #112
  528040:	e595300c 	ldr	r3, [r5, #12]
  528044:	edc37a24 	fsts	s15, [r3, #144]
  528048:	eafffd56 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52804c:	e3580000 	cmp	r8, #0	; 0x0
  528050:	1a000038 	bne	528138 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe48>
  528054:	e3590000 	cmp	r9, #0	; 0x0
  528058:	0afffd52 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52805c:	eef77a00 	fconsts	s15, #112
  528060:	e595300c 	ldr	r3, [r5, #12]
  528064:	edc37a25 	fsts	s15, [r3, #148]
  528068:	eafffd4e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52806c:	e3580000 	cmp	r8, #0	; 0x0
  528070:	0ddf7a4d 	fldseq	s15, [pc, #308]
  528074:	0595300c 	ldreq	r3, [r5, #12]
  528078:	0dc37a24 	fstseq	s15, [r3, #144]
  52807c:	eef77a00 	fconsts	s15, #112
  528080:	e595300c 	ldr	r3, [r5, #12]
  528084:	edc37a23 	fsts	s15, [r3, #140]
  528088:	eafffd46 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52808c:	e3580000 	cmp	r8, #0	; 0x0
  528090:	1a000014 	bne	5280e8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdf8>
  528094:	e3590000 	cmp	r9, #0	; 0x0
  528098:	0a00000f 	beq	5280dc <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdec>
  52809c:	eeff7a00 	fconsts	s15, #240
  5280a0:	e595300c 	ldr	r3, [r5, #12]
  5280a4:	edc37a24 	fsts	s15, [r3, #144]
  5280a8:	eafffd3e 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5280ac:	e1d630b0 	ldrh	r3, [r6]
  5280b0:	e35300cc 	cmp	r3, #204	; 0xcc
  5280b4:	1afffd38 	bne	52759c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2ac>
  5280b8:	eaffffdf 	b	52803c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd4c>
  5280bc:	e7943007 	ldr	r3, [r4, r7]
  5280c0:	e5930000 	ldr	r0, [r3]
  5280c4:	ebf9a619 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  5280c8:	e3500000 	cmp	r0, #0	; 0x0
  5280cc:	0afffd35 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5280d0:	e595300c 	ldr	r3, [r5, #12]
  5280d4:	eef77a00 	fconsts	s15, #112
  5280d8:	eafffe6b 	b	527a8c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x79c>
  5280dc:	e595300c 	ldr	r3, [r5, #12]
  5280e0:	eddf7a31 	flds	s15, [pc, #196]
  5280e4:	edc37a24 	fsts	s15, [r3, #144]
  5280e8:	eeff7a00 	fconsts	s15, #240
  5280ec:	e595300c 	ldr	r3, [r5, #12]
  5280f0:	edc37a23 	fsts	s15, [r3, #140]
  5280f4:	eafffd2b 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5280f8:	e35a0000 	cmp	sl, #0	; 0x0
  5280fc:	1a000011 	bne	528148 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe58>
  528100:	e35b0000 	cmp	fp, #0	; 0x0
  528104:	1a00000f 	bne	528148 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe58>
  528108:	e59d1000 	ldr	r1, [sp]
  52810c:	e3510000 	cmp	r1, #0	; 0x0
  528110:	1a00000c 	bne	528148 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe58>
  528114:	e3580000 	cmp	r8, #0	; 0x0
  528118:	1afffff2 	bne	5280e8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdf8>
  52811c:	e3590000 	cmp	r9, #0	; 0x0
  528120:	1affffdd 	bne	52809c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdac>
  528124:	eafffd1f 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  528128:	e3580000 	cmp	r8, #0	; 0x0
  52812c:	1affffca 	bne	52805c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xd6c>
  528130:	e3590000 	cmp	r9, #0	; 0x0
  528134:	0afffd39 	beq	527620 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x330>
  528138:	eeff7a00 	fconsts	s15, #240
  52813c:	e595300c 	ldr	r3, [r5, #12]
  528140:	edc37a25 	fsts	s15, [r3, #148]
  528144:	eafffd17 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  528148:	e7943007 	ldr	r3, [r4, r7]
  52814c:	e5930000 	ldr	r0, [r3]
  528150:	ebf9a5f6 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  528154:	e3500000 	cmp	r0, #0	; 0x0
  528158:	0afffd12 	beq	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  52815c:	e595300c 	ldr	r3, [r5, #12]
  528160:	eeff7a00 	fconsts	s15, #240
  528164:	eafffe48 	b	527a8c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x79c>
  528168:	e3580000 	cmp	r8, #0	; 0x0
  52816c:	1affffca 	bne	52809c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdac>
  528170:	e3590000 	cmp	r9, #0	; 0x0
  528174:	1affffc8 	bne	52809c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xdac>
  528178:	e595300c 	ldr	r3, [r5, #12]
  52817c:	eddf7a0a 	flds	s15, [pc, #40]
  528180:	edc37a24 	fsts	s15, [r3, #144]
  528184:	eeff7a00 	fconsts	s15, #240
  528188:	e595300c 	ldr	r3, [r5, #12]
  52818c:	edc37a23 	fsts	s15, [r3, #140]
  528190:	eafffd04 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  528194:	e3580000 	cmp	r8, #0	; 0x0
  528198:	0affffef 	beq	52815c <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0xe6c>
  52819c:	eeff7a00 	fconsts	s15, #240
  5281a0:	e595300c 	ldr	r3, [r5, #12]
  5281a4:	edc37a22 	fsts	s15, [r3, #136]
  5281a8:	eafffcfe 	b	5275a8 <_ZN10DP_Driving15onKeyboardInputERKN3glf13KeyboardEventE+0x2b8>
  5281ac:	00000000 	.word	0x00000000
