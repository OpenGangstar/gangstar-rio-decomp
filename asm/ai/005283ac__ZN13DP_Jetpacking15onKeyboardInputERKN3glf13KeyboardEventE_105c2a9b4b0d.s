/* _ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE
 * DP_Jetpacking::onKeyboardInput(glf::KeyboardEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17937
 * Address: 0x005283ac  Size: 0x978
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Jetpacking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17937
 * Status: analysis listing
 */

005283ac <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE>:
  5283ac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5283b0:	e1a05000 	mov	r5, r0
  5283b4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5283b8:	e1a06001 	mov	r6, r1
  5283bc:	eb000484 	bl	5295d4 <_ZN12DebugProfile15onKeyboardInputERKN3glf13KeyboardEventE>
  5283c0:	e595000c 	ldr	r0, [r5, #12]
  5283c4:	e59f4480 	ldr	r4, [pc, #1152]	; 52884c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4a0>
  5283c8:	e3500000 	cmp	r0, #0	; 0x0
  5283cc:	e08f4004 	add	r4, pc, r4
  5283d0:	0a000090 	beq	528618 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x26c>
  5283d4:	e5963014 	ldr	r3, [r6, #20]
  5283d8:	e2433001 	sub	r3, r3, #1	; 0x1
  5283dc:	e3530055 	cmp	r3, #85	; 0x55
  5283e0:	908ff103 	addls	pc, pc, r3, lsl #2
  5283e4:	ea000072 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5283e8:	ea0000a2 	b	528678 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x2cc>
  5283ec:	ea0000b4 	b	5286c4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x318>
  5283f0:	ea0000a4 	b	528688 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x2dc>
  5283f4:	ea000104 	b	52880c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x460>
  5283f8:	ea00015b 	b	52896c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x5c0>
  5283fc:	ea00006c 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528400:	ea00006b 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528404:	ea00006a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528408:	ea000069 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52840c:	ea000068 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528410:	ea000067 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528414:	ea00006d 	b	5285d0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x224>
  528418:	ea000065 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52841c:	ea00017b 	b	528a10 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x664>
  528420:	ea000063 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528424:	ea000062 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528428:	ea000061 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52842c:	ea000157 	b	528990 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x5e4>
  528430:	ea00005f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528434:	ea00005e 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528438:	ea00005d 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52843c:	ea00005c 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528440:	ea00005b 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528444:	ea00005a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528448:	ea000059 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52844c:	ea00005a 	b	5285bc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x210>
  528450:	ea000057 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528454:	ea000056 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528458:	ea0000cc 	b	528790 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x3e4>
  52845c:	ea000054 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528460:	ea000053 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528464:	ea000035 	b	528540 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x194>
  528468:	ea00006f 	b	52862c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x280>
  52846c:	ea000050 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528470:	ea00004f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528474:	ea000055 	b	5285d0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x224>
  528478:	ea000171 	b	528a44 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x698>
  52847c:	ea00006a 	b	52862c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x280>
  528480:	ea00011d 	b	5288fc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x550>
  528484:	ea00004a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528488:	ea000049 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52848c:	ea000048 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528490:	ea000047 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528494:	ea000046 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528498:	ea000045 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52849c:	ea000044 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284a0:	ea000043 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284a4:	ea000042 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284a8:	ea000041 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284ac:	ea000040 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284b0:	ea00003f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284b4:	ea00003e 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284b8:	ea00003d 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284bc:	ea00003c 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284c0:	ea00003b 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284c4:	ea00003a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284c8:	ea000039 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284cc:	ea000101 	b	5288d8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x52c>
  5284d0:	ea000037 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284d4:	ea000036 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284d8:	ea00016c 	b	528a90 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x6e4>
  5284dc:	ea000034 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284e0:	ea000033 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284e4:	ea00001b 	b	528558 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x1ac>
  5284e8:	ea000031 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284ec:	ea000030 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284f0:	ea00002f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  5284f4:	ea00008d 	b	528730 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x384>
  5284f8:	ea00007a 	b	5286e8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x33c>
  5284fc:	ea00002c 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528500:	ea0000a7 	b	5287a4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x3f8>
  528504:	ea00002a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528508:	ea000029 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52850c:	ea000096 	b	52876c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x3c0>
  528510:	ea00010c 	b	528948 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x59c>
  528514:	ea000026 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528518:	ea000025 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52851c:	ea000024 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528520:	ea000023 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528524:	ea000022 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528528:	ea000021 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52852c:	ea000020 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528530:	ea00001f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528534:	ea00001e 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528538:	ea00001d 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52853c:	ea00003a 	b	52862c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x280>
  528540:	e5902050 	ldr	r2, [r0, #80]
  528544:	e300311d 	movw	r3, #285	; 0x11d
  528548:	e1520003 	cmp	r2, r3
  52854c:	1a000001 	bne	528558 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x1ac>
  528550:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  528554:	ebff1328 	bl	4ed1fc <_ZN7Jetpack5boostEf>
  528558:	e59f331c 	ldr	r3, [pc, #796]	; 52887c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d0>
  52855c:	eddf7ab9 	flds	s15, [pc, #740]
  528560:	eeb77a00 	fconsts	s14, #112
  528564:	e7943003 	ldr	r3, [r4, r3]
  528568:	e5932000 	ldr	r2, [r3]
  52856c:	e2821e61 	add	r1, r2, #1552	; 0x610
  528570:	edd16a00 	flds	s13, [r1]
  528574:	ee767aa7 	fadds	s15, s13, s15
  528578:	ee171a90 	fmrs	r1, s15
  52857c:	e5821610 	str	r1, [r2, #1552]
  528580:	e5933000 	ldr	r3, [r3]
  528584:	e2832e61 	add	r2, r3, #1552	; 0x610
  528588:	edd27a00 	flds	s15, [r2]
  52858c:	eef47ac7 	fcmpes	s15, s14
  528590:	eef1fa10 	fmstat
  528594:	cef07a47 	fcpysgt	s15, s14
  528598:	ca000003 	bgt	5285ac <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x200>
  52859c:	eebf7a00 	fconsts	s14, #240
  5285a0:	eef47a47 	fcmps	s15, s14
  5285a4:	eef1fa10 	fmstat
  5285a8:	4ef07a47 	fcpysmi	s15, s14
  5285ac:	ee171a90 	fmrs	r1, s15
  5285b0:	e5831610 	str	r1, [r3, #1552]
  5285b4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5285b8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5285bc:	e1d630b0 	ldrh	r3, [r6]
  5285c0:	e35300cc 	cmp	r3, #204	; 0xcc
  5285c4:	1ddf7ac2 	fldsne	s15, [pc, #776]
  5285c8:	0eff7a00 	fconstseq	s15, #240
  5285cc:	edc07a23 	fsts	s15, [r0, #140]
  5285d0:	e59f3294 	ldr	r3, [pc, #660]	; 52886c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c0>
  5285d4:	e1a00005 	mov	r0, r5
  5285d8:	e1d610b0 	ldrh	r1, [r6]
  5285dc:	e794c003 	ldr	ip, [r4, r3]
  5285e0:	e35100cc 	cmp	r1, #204	; 0xcc
  5285e4:	13a01000 	movne	r1, #0	; 0x0
  5285e8:	03a01001 	moveq	r1, #1	; 0x1
  5285ec:	e59f3284 	ldr	r3, [pc, #644]	; 528878 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4cc>
  5285f0:	e5dce000 	ldrb	lr, [ip]
  5285f4:	e7942003 	ldr	r2, [r4, r3]
  5285f8:	e59f3270 	ldr	r3, [pc, #624]	; 528870 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c4>
  5285fc:	e5d2c000 	ldrb	ip, [r2]
  528600:	e3a02000 	mov	r2, #0	; 0x0
  528604:	e7943003 	ldr	r3, [r4, r3]
  528608:	e58de000 	str	lr, [sp]
  52860c:	e58dc004 	str	ip, [sp, #4]
  528610:	ebffff3e 	bl	528310 <_ZN13DP_Jetpacking5steerEbfRbbb>
  528614:	eaffffe6 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528618:	e5902050 	ldr	r2, [r0, #80]
  52861c:	e300311d 	movw	r3, #285	; 0x11d
  528620:	e1520003 	cmp	r2, r3
  528624:	1affffe2 	bne	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528628:	eaffff69 	b	5283d4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x28>
  52862c:	e59f3244 	ldr	r3, [pc, #580]	; 528878 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4cc>
  528630:	e1a00005 	mov	r0, r5
  528634:	e1d610b0 	ldrh	r1, [r6]
  528638:	e794c003 	ldr	ip, [r4, r3]
  52863c:	e35100cc 	cmp	r1, #204	; 0xcc
  528640:	13a01000 	movne	r1, #0	; 0x0
  528644:	03a01001 	moveq	r1, #1	; 0x1
  528648:	e59f321c 	ldr	r3, [pc, #540]	; 52886c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c0>
  52864c:	e5dce000 	ldrb	lr, [ip]
  528650:	e7942003 	ldr	r2, [r4, r3]
  528654:	e59f3218 	ldr	r3, [pc, #536]	; 528874 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c8>
  528658:	e5d2c000 	ldrb	ip, [r2]
  52865c:	e3002fdb 	movw	r2, #4059	; 0xfdb
  528660:	e7943003 	ldr	r3, [r4, r3]
  528664:	e3442049 	movt	r2, #16457	; 0x4049
  528668:	e58de000 	str	lr, [sp]
  52866c:	e58dc004 	str	ip, [sp, #4]
  528670:	ebffff26 	bl	528310 <_ZN13DP_Jetpacking5steerEbfRbbb>
  528674:	eaffffce 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528678:	e3a01000 	mov	r1, #0	; 0x0
  52867c:	e28dd00c 	add	sp, sp, #12	; 0xc
  528680:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528684:	ea040453 	b	6297d8 <_ZN7Vehicle6repairEb>
  528688:	ed957a05 	flds	s14, [r5, #20]
  52868c:	eddf7a8f 	flds	s15, [pc, #572]
  528690:	ee777a27 	fadds	s15, s14, s15
  528694:	eeb77a00 	fconsts	s14, #112
  528698:	edc57a05 	fsts	s15, [r5, #20]
  52869c:	eef47ac7 	fcmpes	s15, s14
  5286a0:	eef1fa10 	fmstat
  5286a4:	da000001 	ble	5286b0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x304>
  5286a8:	eef07a47 	fcpys	s15, s14
  5286ac:	ed857a05 	fsts	s14, [r5, #20]
  5286b0:	e59005cc 	ldr	r0, [r0, #1484]
  5286b4:	ee171a90 	fmrs	r1, s15
  5286b8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5286bc:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  5286c0:	eafd12c0 	b	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>
  5286c4:	ed957a05 	flds	s14, [r5, #20]
  5286c8:	eddf7a80 	flds	s15, [pc, #512]
  5286cc:	ee777a67 	fsubs	s15, s14, s15
  5286d0:	ed9f7a7f 	flds	s14, [pc, #508]
  5286d4:	eef47ac7 	fcmpes	s15, s14
  5286d8:	edc57a05 	fsts	s15, [r5, #20]
  5286dc:	eef1fa10 	fmstat
  5286e0:	4afffff0 	bmi	5286a8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x2fc>
  5286e4:	eafffff1 	b	5286b0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x304>
  5286e8:	e5953010 	ldr	r3, [r5, #16]
  5286ec:	e2833001 	add	r3, r3, #1	; 0x1
  5286f0:	e5853010 	str	r3, [r5, #16]
  5286f4:	e3530004 	cmp	r3, #4	; 0x4
  5286f8:	c3a03000 	movgt	r3, #0	; 0x0
  5286fc:	c5853010 	strgt	r3, [r5, #16]
  528700:	da000169 	ble	528cac <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x900>
  528704:	e5901698 	ldr	r1, [r0, #1688]
  528708:	e59f0140 	ldr	r0, [pc, #320]	; 528850 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4a4>
  52870c:	e08f0000 	add	r0, pc, r0
  528710:	eb0f71fc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528714:	ebff63a2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  528718:	e595300c 	ldr	r3, [r5, #12]
  52871c:	e5931698 	ldr	r1, [r3, #1688]
  528720:	e5900010 	ldr	r0, [r0, #16]
  528724:	e28dd00c 	add	sp, sp, #12	; 0xc
  528728:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  52872c:	eaff882b 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  528730:	e5953010 	ldr	r3, [r5, #16]
  528734:	e2433001 	sub	r3, r3, #1	; 0x1
  528738:	e5853010 	str	r3, [r5, #16]
  52873c:	e3530000 	cmp	r3, #0	; 0x0
  528740:	b3a03004 	movlt	r3, #4	; 0x4
  528744:	b5853010 	strlt	r3, [r5, #16]
  528748:	ba000151 	blt	528c94 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x8e8>
  52874c:	e3530004 	cmp	r3, #4	; 0x4
  528750:	908ff103 	addls	pc, pc, r3, lsl #2
  528754:	eaffff96 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528758:	ea000149 	b	528c84 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x8d8>
  52875c:	ea00013d 	b	528c58 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x8ac>
  528760:	ea000136 	b	528c40 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x894>
  528764:	ea00012f 	b	528c28 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x87c>
  528768:	ea000149 	b	528c94 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x8e8>
  52876c:	e5953010 	ldr	r3, [r5, #16]
  528770:	e3530004 	cmp	r3, #4	; 0x4
  528774:	908ff103 	addls	pc, pc, r3, lsl #2
  528778:	eaffff8d 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  52877c:	ea0000ea 	b	528b2c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x780>
  528780:	ea0000db 	b	528af4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x748>
  528784:	ea0000d1 	b	528ad0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x724>
  528788:	ea0000c7 	b	528aac <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x700>
  52878c:	ea0000ef 	b	528b50 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x7a4>
  528790:	e59f00bc 	ldr	r0, [pc, #188]	; 528854 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4a8>
  528794:	e08f0000 	add	r0, pc, r0
  528798:	e28dd00c 	add	sp, sp, #12	; 0xc
  52879c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  5287a0:	ea0f71d8 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5287a4:	e5901698 	ldr	r1, [r0, #1688]
  5287a8:	e59f00a8 	ldr	r0, [pc, #168]	; 528858 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4ac>
  5287ac:	e08f0000 	add	r0, pc, r0
  5287b0:	eb0f71d4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5287b4:	e595300c 	ldr	r3, [r5, #12]
  5287b8:	e59f009c 	ldr	r0, [pc, #156]	; 52885c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4b0>
  5287bc:	e593169c 	ldr	r1, [r3, #1692]
  5287c0:	e08f0000 	add	r0, pc, r0
  5287c4:	eb0f71cf 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5287c8:	e595300c 	ldr	r3, [r5, #12]
  5287cc:	e59f008c 	ldr	r0, [pc, #140]	; 528860 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4b4>
  5287d0:	e59316a0 	ldr	r1, [r3, #1696]
  5287d4:	e08f0000 	add	r0, pc, r0
  5287d8:	eb0f71ca 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5287dc:	e595300c 	ldr	r3, [r5, #12]
  5287e0:	e59f007c 	ldr	r0, [pc, #124]	; 528864 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4b8>
  5287e4:	e59316a4 	ldr	r1, [r3, #1700]
  5287e8:	e08f0000 	add	r0, pc, r0
  5287ec:	eb0f71c5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5287f0:	e595300c 	ldr	r3, [r5, #12]
  5287f4:	e59f006c 	ldr	r0, [pc, #108]	; 528868 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4bc>
  5287f8:	e59316a8 	ldr	r1, [r3, #1704]
  5287fc:	e08f0000 	add	r0, pc, r0
  528800:	e28dd00c 	add	sp, sp, #12	; 0xc
  528804:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528808:	ea0f71be 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52880c:	ed957a06 	flds	s14, [r5, #24]
  528810:	eddf7a2e 	flds	s15, [pc, #184]
  528814:	ee777a67 	fsubs	s15, s14, s15
  528818:	ed9f7a2d 	flds	s14, [pc, #180]
  52881c:	eef47ac7 	fcmpes	s15, s14
  528820:	edc57a06 	fsts	s15, [r5, #24]
  528824:	eef1fa10 	fmstat
  528828:	5a000001 	bpl	528834 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x488>
  52882c:	eef07a47 	fcpys	s15, s14
  528830:	ed857a06 	fsts	s14, [r5, #24]
  528834:	e59005cc 	ldr	r0, [r0, #1484]
  528838:	ee171a90 	fmrs	r1, s15
  52883c:	e28dd00c 	add	sp, sp, #12	; 0xc
  528840:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528844:	eafd126f 	b	46d208 <_ZN16CCarMorphingMesh13setBackWeightEf>
  528848:	3dcccccd 	.word	0x3dcccccd
  52884c:	0095d0d8 	.word	0x0095d0d8
  528850:	0081d5f4 	.word	0x0081d5f4
  528854:	0081d658 	.word	0x0081d658
  528858:	0081d5e0 	.word	0x0081d5e0
  52885c:	0081d5e0 	.word	0x0081d5e0
  528860:	0081d5e0 	.word	0x0081d5e0
  528864:	0081d5dc 	.word	0x0081d5dc
  528868:	0081d5dc 	.word	0x0081d5dc
  52886c:	00000c1c 	.word	0x00000c1c
  528870:	00000a60 	.word	0x00000a60
  528874:	00003b70 	.word	0x00003b70
  528878:	00002c04 	.word	0x00002c04
  52887c:	00003748 	.word	0x00003748
  528880:	0081d220 	.word	0x0081d220
  528884:	0081d1ec 	.word	0x0081d1ec
  528888:	0081d1b4 	.word	0x0081d1b4
  52888c:	0081d168 	.word	0x0081d168
  528890:	0081d190 	.word	0x0081d190
  528894:	0081d16c 	.word	0x0081d16c
  528898:	0081d134 	.word	0x0081d134
  52889c:	0081d100 	.word	0x0081d100
  5288a0:	0081d0c8 	.word	0x0081d0c8
  5288a4:	0081d090 	.word	0x0081d090
  5288a8:	0081d124 	.word	0x0081d124
  5288ac:	0081d0f0 	.word	0x0081d0f0
  5288b0:	0081d0bc 	.word	0x0081d0bc
  5288b4:	0081d074 	.word	0x0081d074
  5288b8:	0081d0d4 	.word	0x0081d0d4
  5288bc:	0081d09c 	.word	0x0081d09c
  5288c0:	0081d068 	.word	0x0081d068
  5288c4:	0081d034 	.word	0x0081d034
  5288c8:	0081d000 	.word	0x0081d000
  5288cc:	3dcccccd 	.word	0x3dcccccd
  5288d0:	3d4ccccd 	.word	0x3d4ccccd
  5288d4:	00000000 	.word	0x00000000
  5288d8:	e51f3064 	ldr	r3, [pc, #-100]	; 52887c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d0>
  5288dc:	ed5f7a06 	flds	s15, [pc, #-24]
  5288e0:	eeb77a00 	fconsts	s14, #112
  5288e4:	e7943003 	ldr	r3, [r4, r3]
  5288e8:	e5932000 	ldr	r2, [r3]
  5288ec:	e2821e61 	add	r1, r2, #1552	; 0x610
  5288f0:	edd16a00 	flds	s13, [r1]
  5288f4:	ee767ae7 	fsubs	s15, s13, s15
  5288f8:	eaffff1e 	b	528578 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x1cc>
  5288fc:	e51f3090 	ldr	r3, [pc, #-144]	; 528874 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c8>
  528900:	e1a00005 	mov	r0, r5
  528904:	e1d610b0 	ldrh	r1, [r6]
  528908:	e794c003 	ldr	ip, [r4, r3]
  52890c:	e35100cc 	cmp	r1, #204	; 0xcc
  528910:	13a01000 	movne	r1, #0	; 0x0
  528914:	03a01001 	moveq	r1, #1	; 0x1
  528918:	e51f30b0 	ldr	r3, [pc, #-176]	; 528870 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c4>
  52891c:	e5dce000 	ldrb	lr, [ip]
  528920:	e7942003 	ldr	r2, [r4, r3]
  528924:	e51f30c0 	ldr	r3, [pc, #-192]	; 52886c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c0>
  528928:	e5d2c000 	ldrb	ip, [r2]
  52892c:	e3002fdb 	movw	r2, #4059	; 0xfdb
  528930:	e7943003 	ldr	r3, [r4, r3]
  528934:	e3432fc9 	movt	r2, #16329	; 0x3fc9
  528938:	e58de000 	str	lr, [sp]
  52893c:	e58dc004 	str	ip, [sp, #4]
  528940:	ebfffe72 	bl	528310 <_ZN13DP_Jetpacking5steerEbfRbbb>
  528944:	eaffff1a 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528948:	e5953010 	ldr	r3, [r5, #16]
  52894c:	e3530004 	cmp	r3, #4	; 0x4
  528950:	908ff103 	addls	pc, pc, r3, lsl #2
  528954:	eaffff16 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528958:	ea0000a9 	b	528c04 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x858>
  52895c:	ea00009f 	b	528be0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x834>
  528960:	ea000095 	b	528bbc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x810>
  528964:	ea00008b 	b	528b98 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x7ec>
  528968:	ea000081 	b	528b74 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x7c8>
  52896c:	ed957a06 	flds	s14, [r5, #24]
  528970:	ed5f7a2a 	flds	s15, [pc, #-168]
  528974:	ee777a27 	fadds	s15, s14, s15
  528978:	eeb77a00 	fconsts	s14, #112
  52897c:	edc57a06 	fsts	s15, [r5, #24]
  528980:	eef47ac7 	fcmpes	s15, s14
  528984:	eef1fa10 	fmstat
  528988:	caffffa7 	bgt	52882c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x480>
  52898c:	eaffffa8 	b	528834 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x488>
  528990:	eb03c951 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  528994:	e1a07000 	mov	r7, r0
  528998:	e595000c 	ldr	r0, [r5, #12]
  52899c:	e5973000 	ldr	r3, [r7]
  5289a0:	e5936054 	ldr	r6, [r3, #84]
  5289a4:	eb03c94c 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  5289a8:	e59010f8 	ldr	r1, [r0, #248]
  5289ac:	e1a00007 	mov	r0, r7
  5289b0:	e2011018 	and	r1, r1, #24	; 0x18
  5289b4:	e2511018 	subs	r1, r1, #24	; 0x18
  5289b8:	13a01001 	movne	r1, #1	; 0x1
  5289bc:	e12fff36 	blx	r6
  5289c0:	e595500c 	ldr	r5, [r5, #12]
  5289c4:	e1a00005 	mov	r0, r5
  5289c8:	eb03c943 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  5289cc:	e3a01001 	mov	r1, #1	; 0x1
  5289d0:	e59030f8 	ldr	r3, [r0, #248]
  5289d4:	e2033018 	and	r3, r3, #24	; 0x18
  5289d8:	e3530018 	cmp	r3, #24	; 0x18
  5289dc:	e5953008 	ldr	r3, [r5, #8]
  5289e0:	03833002 	orreq	r3, r3, #2	; 0x2
  5289e4:	13c33002 	bicne	r3, r3, #2	; 0x2
  5289e8:	e5853008 	str	r3, [r5, #8]
  5289ec:	e51f3178 	ldr	r3, [pc, #-376]	; 52887c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d0>
  5289f0:	e7943003 	ldr	r3, [r4, r3]
  5289f4:	e5933000 	ldr	r3, [r3]
  5289f8:	e5933024 	ldr	r3, [r3, #36]
  5289fc:	e1a00003 	mov	r0, r3
  528a00:	e5933000 	ldr	r3, [r3]
  528a04:	e1a0e00f 	mov	lr, pc
  528a08:	e593f054 	ldr	pc, [r3, #84]
  528a0c:	eafffee8 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528a10:	e1d630b0 	ldrh	r3, [r6]
  528a14:	e35300cd 	cmp	r3, #205	; 0xcd
  528a18:	1afffee5 	bne	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528a1c:	e51f31a8 	ldr	r3, [pc, #-424]	; 52887c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d0>
  528a20:	e3a01001 	mov	r1, #1	; 0x1
  528a24:	e3a02000 	mov	r2, #0	; 0x0
  528a28:	e7943003 	ldr	r3, [r4, r3]
  528a2c:	e5933000 	ldr	r3, [r3]
  528a30:	e1a00003 	mov	r0, r3
  528a34:	e5933000 	ldr	r3, [r3]
  528a38:	e1a0e00f 	mov	lr, pc
  528a3c:	e593f1e8 	ldr	pc, [r3, #488]
  528a40:	eafffedb 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528a44:	e51f31dc 	ldr	r3, [pc, #-476]	; 528870 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c4>
  528a48:	e1a00005 	mov	r0, r5
  528a4c:	e1d610b0 	ldrh	r1, [r6]
  528a50:	e794c003 	ldr	ip, [r4, r3]
  528a54:	e35100cc 	cmp	r1, #204	; 0xcc
  528a58:	13a01000 	movne	r1, #0	; 0x0
  528a5c:	03a01001 	moveq	r1, #1	; 0x1
  528a60:	e51f31f4 	ldr	r3, [pc, #-500]	; 528874 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4c8>
  528a64:	e5dce000 	ldrb	lr, [ip]
  528a68:	e7942003 	ldr	r2, [r4, r3]
  528a6c:	e51f31fc 	ldr	r3, [pc, #-508]	; 528878 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4cc>
  528a70:	e5d2c000 	ldrb	ip, [r2]
  528a74:	e3002fdb 	movw	r2, #4059	; 0xfdb
  528a78:	e7943003 	ldr	r3, [r4, r3]
  528a7c:	e34b2fc9 	movt	r2, #49097	; 0xbfc9
  528a80:	e58de000 	str	lr, [sp]
  528a84:	e58dc004 	str	ip, [sp, #4]
  528a88:	ebfffe20 	bl	528310 <_ZN13DP_Jetpacking5steerEbfRbbb>
  528a8c:	eafffec8 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528a90:	e51f321c 	ldr	r3, [pc, #-540]	; 52887c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d0>
  528a94:	ed5f7a72 	flds	s15, [pc, #-456]
  528a98:	ee172a90 	fmrs	r2, s15
  528a9c:	e7943003 	ldr	r3, [r4, r3]
  528aa0:	e5933000 	ldr	r3, [r3]
  528aa4:	e5832610 	str	r2, [r3, #1552]
  528aa8:	eafffec1 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528aac:	e59046a4 	ldr	r4, [r0, #1700]
  528ab0:	e51f0238 	ldr	r0, [pc, #-568]	; 528880 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d4>
  528ab4:	e2844001 	add	r4, r4, #1	; 0x1
  528ab8:	e08f0000 	add	r0, pc, r0
  528abc:	e1a01004 	mov	r1, r4
  528ac0:	eb0f7110 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528ac4:	e595300c 	ldr	r3, [r5, #12]
  528ac8:	e58346a4 	str	r4, [r3, #1700]
  528acc:	eafffeb8 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528ad0:	e59046a0 	ldr	r4, [r0, #1696]
  528ad4:	e51f0258 	ldr	r0, [pc, #-600]	; 528884 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4d8>
  528ad8:	e2844001 	add	r4, r4, #1	; 0x1
  528adc:	e08f0000 	add	r0, pc, r0
  528ae0:	e1a01004 	mov	r1, r4
  528ae4:	eb0f7107 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528ae8:	e595300c 	ldr	r3, [r5, #12]
  528aec:	e58346a0 	str	r4, [r3, #1696]
  528af0:	eafffeaf 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528af4:	e590469c 	ldr	r4, [r0, #1692]
  528af8:	e51f0278 	ldr	r0, [pc, #-632]	; 528888 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4dc>
  528afc:	e2844001 	add	r4, r4, #1	; 0x1
  528b00:	e08f0000 	add	r0, pc, r0
  528b04:	e1a01004 	mov	r1, r4
  528b08:	eb0f70fe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528b0c:	e595300c 	ldr	r3, [r5, #12]
  528b10:	e583469c 	str	r4, [r3, #1692]
  528b14:	ebff62a2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  528b18:	e1a01004 	mov	r1, r4
  528b1c:	e5900010 	ldr	r0, [r0, #16]
  528b20:	e28dd00c 	add	sp, sp, #12	; 0xc
  528b24:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528b28:	eaff872c 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  528b2c:	e5904698 	ldr	r4, [r0, #1688]
  528b30:	e51f02ac 	ldr	r0, [pc, #-684]	; 52888c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4e0>
  528b34:	e2844001 	add	r4, r4, #1	; 0x1
  528b38:	e08f0000 	add	r0, pc, r0
  528b3c:	e1a01004 	mov	r1, r4
  528b40:	eb0f70f0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528b44:	e595300c 	ldr	r3, [r5, #12]
  528b48:	e5834698 	str	r4, [r3, #1688]
  528b4c:	eafffff0 	b	528b14 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x768>
  528b50:	e59046a8 	ldr	r4, [r0, #1704]
  528b54:	e51f02cc 	ldr	r0, [pc, #-716]	; 528890 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4e4>
  528b58:	e2844001 	add	r4, r4, #1	; 0x1
  528b5c:	e08f0000 	add	r0, pc, r0
  528b60:	e1a01004 	mov	r1, r4
  528b64:	eb0f70e7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528b68:	e595300c 	ldr	r3, [r5, #12]
  528b6c:	e58346a8 	str	r4, [r3, #1704]
  528b70:	eafffe8f 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528b74:	e59046a8 	ldr	r4, [r0, #1704]
  528b78:	e51f02ec 	ldr	r0, [pc, #-748]	; 528894 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4e8>
  528b7c:	e2444001 	sub	r4, r4, #1	; 0x1
  528b80:	e08f0000 	add	r0, pc, r0
  528b84:	e1a01004 	mov	r1, r4
  528b88:	eb0f70de 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528b8c:	e595300c 	ldr	r3, [r5, #12]
  528b90:	e58346a8 	str	r4, [r3, #1704]
  528b94:	eafffe86 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528b98:	e59046a4 	ldr	r4, [r0, #1700]
  528b9c:	e51f030c 	ldr	r0, [pc, #-780]	; 528898 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4ec>
  528ba0:	e2444001 	sub	r4, r4, #1	; 0x1
  528ba4:	e08f0000 	add	r0, pc, r0
  528ba8:	e1a01004 	mov	r1, r4
  528bac:	eb0f70d5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528bb0:	e595300c 	ldr	r3, [r5, #12]
  528bb4:	e58346a4 	str	r4, [r3, #1700]
  528bb8:	eafffe7d 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528bbc:	e59046a0 	ldr	r4, [r0, #1696]
  528bc0:	e51f032c 	ldr	r0, [pc, #-812]	; 52889c <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4f0>
  528bc4:	e2444001 	sub	r4, r4, #1	; 0x1
  528bc8:	e08f0000 	add	r0, pc, r0
  528bcc:	e1a01004 	mov	r1, r4
  528bd0:	eb0f70cc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528bd4:	e595300c 	ldr	r3, [r5, #12]
  528bd8:	e58346a0 	str	r4, [r3, #1696]
  528bdc:	eafffe74 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528be0:	e590469c 	ldr	r4, [r0, #1692]
  528be4:	e51f034c 	ldr	r0, [pc, #-844]	; 5288a0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4f4>
  528be8:	e2444001 	sub	r4, r4, #1	; 0x1
  528bec:	e08f0000 	add	r0, pc, r0
  528bf0:	e1a01004 	mov	r1, r4
  528bf4:	eb0f70c3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528bf8:	e595300c 	ldr	r3, [r5, #12]
  528bfc:	e583469c 	str	r4, [r3, #1692]
  528c00:	eaffffc3 	b	528b14 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x768>
  528c04:	e5904698 	ldr	r4, [r0, #1688]
  528c08:	e51f036c 	ldr	r0, [pc, #-876]	; 5288a4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4f8>
  528c0c:	e2444001 	sub	r4, r4, #1	; 0x1
  528c10:	e08f0000 	add	r0, pc, r0
  528c14:	e1a01004 	mov	r1, r4
  528c18:	eb0f70ba 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528c1c:	e595300c 	ldr	r3, [r5, #12]
  528c20:	e5834698 	str	r4, [r3, #1688]
  528c24:	eaffffba 	b	528b14 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x768>
  528c28:	e59016a4 	ldr	r1, [r0, #1700]
  528c2c:	e51f038c 	ldr	r0, [pc, #-908]	; 5288a8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x4fc>
  528c30:	e08f0000 	add	r0, pc, r0
  528c34:	e28dd00c 	add	sp, sp, #12	; 0xc
  528c38:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528c3c:	ea0f70b1 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528c40:	e59016a0 	ldr	r1, [r0, #1696]
  528c44:	e51f03a0 	ldr	r0, [pc, #-928]	; 5288ac <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x500>
  528c48:	e08f0000 	add	r0, pc, r0
  528c4c:	e28dd00c 	add	sp, sp, #12	; 0xc
  528c50:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528c54:	ea0f70ab 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528c58:	e590169c 	ldr	r1, [r0, #1692]
  528c5c:	e51f03b4 	ldr	r0, [pc, #-948]	; 5288b0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x504>
  528c60:	e08f0000 	add	r0, pc, r0
  528c64:	eb0f70a7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528c68:	ebff624d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  528c6c:	e595300c 	ldr	r3, [r5, #12]
  528c70:	e593169c 	ldr	r1, [r3, #1692]
  528c74:	e5900010 	ldr	r0, [r0, #16]
  528c78:	e28dd00c 	add	sp, sp, #12	; 0xc
  528c7c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528c80:	eaff86d6 	b	50a7e0 <_ZN13VehicleCamera11setDistanceEi>
  528c84:	e5901698 	ldr	r1, [r0, #1688]
  528c88:	e51f03dc 	ldr	r0, [pc, #-988]	; 5288b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x508>
  528c8c:	e08f0000 	add	r0, pc, r0
  528c90:	eafffe9e 	b	528710 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x364>
  528c94:	e59016a8 	ldr	r1, [r0, #1704]
  528c98:	e51f03e8 	ldr	r0, [pc, #-1000]	; 5288b8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x50c>
  528c9c:	e08f0000 	add	r0, pc, r0
  528ca0:	e28dd00c 	add	sp, sp, #12	; 0xc
  528ca4:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528ca8:	ea0f7096 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528cac:	e3530004 	cmp	r3, #4	; 0x4
  528cb0:	908ff103 	addls	pc, pc, r3, lsl #2
  528cb4:	eafffe3e 	b	5285b4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x208>
  528cb8:	eafffe91 	b	528704 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x358>
  528cbc:	ea000014 	b	528d14 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x968>
  528cc0:	ea00000d 	b	528cfc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x950>
  528cc4:	ea000006 	b	528ce4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x938>
  528cc8:	eaffffff 	b	528ccc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x920>
  528ccc:	e59016a8 	ldr	r1, [r0, #1704]
  528cd0:	e51f041c 	ldr	r0, [pc, #-1052]	; 5288bc <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x510>
  528cd4:	e08f0000 	add	r0, pc, r0
  528cd8:	e28dd00c 	add	sp, sp, #12	; 0xc
  528cdc:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528ce0:	ea0f7088 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528ce4:	e59016a4 	ldr	r1, [r0, #1700]
  528ce8:	e51f0430 	ldr	r0, [pc, #-1072]	; 5288c0 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x514>
  528cec:	e08f0000 	add	r0, pc, r0
  528cf0:	e28dd00c 	add	sp, sp, #12	; 0xc
  528cf4:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528cf8:	ea0f7082 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528cfc:	e59016a0 	ldr	r1, [r0, #1696]
  528d00:	e51f0444 	ldr	r0, [pc, #-1092]	; 5288c4 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x518>
  528d04:	e08f0000 	add	r0, pc, r0
  528d08:	e28dd00c 	add	sp, sp, #12	; 0xc
  528d0c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  528d10:	ea0f707c 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  528d14:	e590169c 	ldr	r1, [r0, #1692]
  528d18:	e51f0458 	ldr	r0, [pc, #-1112]	; 5288c8 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x51c>
  528d1c:	e08f0000 	add	r0, pc, r0
  528d20:	eaffffcf 	b	528c64 <_ZN13DP_Jetpacking15onKeyboardInputERKN3glf13KeyboardEventE+0x8b8>
