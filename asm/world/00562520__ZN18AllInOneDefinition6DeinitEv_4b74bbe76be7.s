/* _ZN18AllInOneDefinition6DeinitEv
 * AllInOneDefinition::Deinit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27284
 * Address: 0x00562520  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneDefinition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27284
 * Status: analysis listing
 */

00562520 <_ZN18AllInOneDefinition6DeinitEv>:
  562520:	e92d4010 	push	{r4, lr}
  562524:	e5903038 	ldr	r3, [r0, #56]
  562528:	e5901034 	ldr	r1, [r0, #52]
  56252c:	e24dd028 	sub	sp, sp, #40	; 0x28
  562530:	e1a04000 	mov	r4, r0
  562534:	e1510003 	cmp	r1, r3
  562538:	0a00000b 	beq	56256c <_ZN18AllInOneDefinition6DeinitEv+0x4c>
  56253c:	e5332004 	ldr	r2, [r3, #-4]!
  562540:	e2520000 	subs	r0, r2, #0	; 0x0
  562544:	0a000005 	beq	562560 <_ZN18AllInOneDefinition6DeinitEv+0x40>
  562548:	e5923000 	ldr	r3, [r2]
  56254c:	e1a0e00f 	mov	lr, pc
  562550:	e593f004 	ldr	pc, [r3, #4]
  562554:	e5943038 	ldr	r3, [r4, #56]
  562558:	e5941034 	ldr	r1, [r4, #52]
  56255c:	e2433004 	sub	r3, r3, #4	; 0x4
  562560:	e1510003 	cmp	r1, r3
  562564:	e5843038 	str	r3, [r4, #56]
  562568:	1afffff3 	bne	56253c <_ZN18AllInOneDefinition6DeinitEv+0x1c>
  56256c:	e5943014 	ldr	r3, [r4, #20]
  562570:	e3530000 	cmp	r3, #0	; 0x0
  562574:	0a000012 	beq	5625c4 <_ZN18AllInOneDefinition6DeinitEv+0xa4>
  562578:	e594c018 	ldr	ip, [r4, #24]
  56257c:	e3a02000 	mov	r2, #0	; 0x0
  562580:	e59f1044 	ldr	r1, [pc, #68]	; 5625cc <_ZN18AllInOneDefinition6DeinitEv+0xac>
  562584:	e1a0000d 	mov	r0, sp
  562588:	e5842014 	str	r2, [r4, #20]
  56258c:	e79f1001 	ldr	r1, [pc, r1]
  562590:	e5841018 	str	r1, [r4, #24]
  562594:	e88d1008 	stm	sp, {r3, ip}
  562598:	e58d2014 	str	r2, [sp, #20]
  56259c:	e58d1018 	str	r1, [sp, #24]
  5625a0:	e58d201c 	str	r2, [sp, #28]
  5625a4:	e58d2020 	str	r2, [sp, #32]
  5625a8:	e58d2024 	str	r2, [sp, #36]
  5625ac:	e58d2008 	str	r2, [sp, #8]
  5625b0:	e58d200c 	str	r2, [sp, #12]
  5625b4:	e58d2010 	str	r2, [sp, #16]
  5625b8:	eb093be7 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5625bc:	e28d0014 	add	r0, sp, #20	; 0x14
  5625c0:	eb093be5 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5625c4:	e28dd028 	add	sp, sp, #40	; 0x28
  5625c8:	e8bd8010 	pop	{r4, pc}
  5625cc:	0092757c 	.word	0x0092757c
