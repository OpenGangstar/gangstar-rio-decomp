/* _ZN13ScriptManager23loadInterruptConditionsEv
 * ScriptManager::loadInterruptConditions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19062
 * Address: 0x005585d8  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 19062
 * Status: analysis listing
 */

005585d8 <_ZN13ScriptManager23loadInterruptConditionsEv>:
  5585d8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5585dc:	e59f918c 	ldr	r9, [pc, #396]	; 558770 <_ZN13ScriptManager23loadInterruptConditionsEv+0x198>
  5585e0:	e59f118c 	ldr	r1, [pc, #396]	; 558774 <_ZN13ScriptManager23loadInterruptConditionsEv+0x19c>
  5585e4:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  5585e8:	e08f9009 	add	r9, pc, r9
  5585ec:	e24dd004 	sub	sp, sp, #4	; 0x4
  5585f0:	e28db020 	add	fp, sp, #32	; 0x20
  5585f4:	e28d6010 	add	r6, sp, #16	; 0x10
  5585f8:	e7993001 	ldr	r3, [r9, r1]
  5585fc:	e24bb004 	sub	fp, fp, #4	; 0x4
  558600:	e58d1004 	str	r1, [sp, #4]
  558604:	e1a04000 	mov	r4, r0
  558608:	e59f1168 	ldr	r1, [pc, #360]	; 558778 <_ZN13ScriptManager23loadInterruptConditionsEv+0x1a0>
  55860c:	e3a02001 	mov	r2, #1	; 0x1
  558610:	e5933000 	ldr	r3, [r3]
  558614:	e2466004 	sub	r6, r6, #4	; 0x4
  558618:	e08f1001 	add	r1, pc, r1
  55861c:	e1a0000b 	mov	r0, fp
  558620:	e59fa154 	ldr	sl, [pc, #340]	; 55877c <_ZN13ScriptManager23loadInterruptConditionsEv+0x1a4>
  558624:	e58d343c 	str	r3, [sp, #1084]
  558628:	ebff7702 	bl	536238 <_ZN9ResStreamC1EPKci>
  55862c:	e1a0100b 	mov	r1, fp
  558630:	e3a02000 	mov	r2, #0	; 0x0
  558634:	e1a00006 	mov	r0, r6
  558638:	e08fa00a 	add	sl, pc, sl
  55863c:	ebff730a 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  558640:	e1a00006 	mov	r0, r6
  558644:	ebff7367 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  558648:	e1a0100a 	mov	r1, sl
  55864c:	e3002a6d 	movw	r2, #2669	; 0xa6d
  558650:	e3a03002 	mov	r3, #2	; 0x2
  558654:	e5840578 	str	r0, [r4, #1400]
  558658:	e1a00100 	lsl	r0, r0, #2
  55865c:	ebf8cf12 	bl	38c2ac <_Z11CustomAllocjPKcii>
  558660:	e594c578 	ldr	ip, [r4, #1400]
  558664:	e3a03002 	mov	r3, #2	; 0x2
  558668:	e1a0100a 	mov	r1, sl
  55866c:	e3002a6e 	movw	r2, #2670	; 0xa6e
  558670:	e584057c 	str	r0, [r4, #1404]
  558674:	e1a0031c 	lsl	r0, ip, r3
  558678:	ebf8cf0b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  55867c:	e5943578 	ldr	r3, [r4, #1400]
  558680:	e3530000 	cmp	r3, #0	; 0x0
  558684:	e1a08000 	mov	r8, r0
  558688:	e5840580 	str	r0, [r4, #1408]
  55868c:	da000023 	ble	558720 <_ZN13ScriptManager23loadInterruptConditionsEv+0x148>
  558690:	e3a07000 	mov	r7, #0	; 0x0
  558694:	e1a00006 	mov	r0, r6
  558698:	e1a05107 	lsl	r5, r7, #2
  55869c:	ebff7351 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5586a0:	e3a03002 	mov	r3, #2	; 0x2
  5586a4:	e3002a72 	movw	r2, #2674	; 0xa72
  5586a8:	e1a0100a 	mov	r1, sl
  5586ac:	e7880107 	str	r0, [r8, r7, lsl #2]
  5586b0:	e5940580 	ldr	r0, [r4, #1408]
  5586b4:	e594857c 	ldr	r8, [r4, #1404]
  5586b8:	e7900107 	ldr	r0, [r0, r7, lsl #2]
  5586bc:	e1a00310 	lsl	r0, r0, r3
  5586c0:	ebf8cef9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5586c4:	e7880107 	str	r0, [r8, r7, lsl #2]
  5586c8:	e5943580 	ldr	r3, [r4, #1408]
  5586cc:	e7932107 	ldr	r2, [r3, r7, lsl #2]
  5586d0:	e3520000 	cmp	r2, #0	; 0x0
  5586d4:	da00000c 	ble	55870c <_ZN13ScriptManager23loadInterruptConditionsEv+0x134>
  5586d8:	e3a08000 	mov	r8, #0	; 0x0
  5586dc:	e594357c 	ldr	r3, [r4, #1404]
  5586e0:	e1a00006 	mov	r0, r6
  5586e4:	e7933005 	ldr	r3, [r3, r5]
  5586e8:	e58d3000 	str	r3, [sp]
  5586ec:	ebff733d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5586f0:	e59d3000 	ldr	r3, [sp]
  5586f4:	e7830108 	str	r0, [r3, r8, lsl #2]
  5586f8:	e2888001 	add	r8, r8, #1	; 0x1
  5586fc:	e5943580 	ldr	r3, [r4, #1408]
  558700:	e7932005 	ldr	r2, [r3, r5]
  558704:	e1520008 	cmp	r2, r8
  558708:	cafffff3 	bgt	5586dc <_ZN13ScriptManager23loadInterruptConditionsEv+0x104>
  55870c:	e5942578 	ldr	r2, [r4, #1400]
  558710:	e2877001 	add	r7, r7, #1	; 0x1
  558714:	e1520007 	cmp	r2, r7
  558718:	c1a08003 	movgt	r8, r3
  55871c:	caffffdc 	bgt	558694 <_ZN13ScriptManager23loadInterruptConditionsEv+0xbc>
  558720:	e1a00006 	mov	r0, r6
  558724:	ebff7726 	bl	5363c4 <_ZN6Stream5CloseEv>
  558728:	e1a0000b 	mov	r0, fp
  55872c:	ebff6802 	bl	53273c <_ZN12BufferStream5CloseEv>
  558730:	e59f3048 	ldr	r3, [pc, #72]	; 558780 <_ZN13ScriptManager23loadInterruptConditionsEv+0x1a8>
  558734:	e1a0000b 	mov	r0, fp
  558738:	e7993003 	ldr	r3, [r9, r3]
  55873c:	e2833008 	add	r3, r3, #8	; 0x8
  558740:	e58d300c 	str	r3, [sp, #12]
  558744:	ebff76ee 	bl	536304 <_ZN9ResStreamD1Ev>
  558748:	e59d2004 	ldr	r2, [sp, #4]
  55874c:	e7993002 	ldr	r3, [r9, r2]
  558750:	e59d243c 	ldr	r2, [sp, #1084]
  558754:	e5933000 	ldr	r3, [r3]
  558758:	e1520003 	cmp	r2, r3
  55875c:	1a000002 	bne	55876c <_ZN13ScriptManager23loadInterruptConditionsEv+0x194>
  558760:	e28dd044 	add	sp, sp, #68	; 0x44
  558764:	e28ddb01 	add	sp, sp, #1024	; 0x400
  558768:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55876c:	ebf860ae 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  558770:	0092cebc 	.word	0x0092cebc
  558774:	00004038 	.word	0x00004038
  558778:	007f3864 	.word	0x007f3864
  55877c:	007f3564 	.word	0x007f3564
  558780:	00003058 	.word	0x00003058
