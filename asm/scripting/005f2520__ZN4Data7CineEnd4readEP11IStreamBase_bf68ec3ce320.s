/* _ZN4Data7CineEnd4readEP11IStreamBase
 * Data::CineEnd::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25882
 * Address: 0x005f2520  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineEnd
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25882
 * Status: analysis listing
 */

005f2520 <_ZN4Data7CineEnd4readEP11IStreamBase>:
  5f2520:	e92d4030 	push	{r4, r5, lr}
  5f2524:	e1a04001 	mov	r4, r1
  5f2528:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f252c:	e2801004 	add	r1, r0, #4	; 0x4
  5f2530:	e3a03000 	mov	r3, #0	; 0x0
  5f2534:	e1a05000 	mov	r5, r0
  5f2538:	e594c000 	ldr	ip, [r4]
  5f253c:	e1a00004 	mov	r0, r4
  5f2540:	e3a02004 	mov	r2, #4	; 0x4
  5f2544:	e1a0e00f 	mov	lr, pc
  5f2548:	e59cf014 	ldr	pc, [ip, #20]
  5f254c:	e3a03001 	mov	r3, #1	; 0x1
  5f2550:	e3530000 	cmp	r3, #0	; 0x0
  5f2554:	e58d3004 	str	r3, [sp, #4]
  5f2558:	1a00000f 	bne	5f259c <_ZN4Data7CineEnd4readEP11IStreamBase+0x7c>
  5f255c:	e2853005 	add	r3, r5, #5	; 0x5
  5f2560:	e2852006 	add	r2, r5, #6	; 0x6
  5f2564:	e5d20001 	ldrb	r0, [r2, #1]
  5f2568:	e1530002 	cmp	r3, r2
  5f256c:	e5531001 	ldrb	r1, [r3, #-1]
  5f2570:	e0201001 	eor	r1, r0, r1
  5f2574:	e5431001 	strb	r1, [r3, #-1]
  5f2578:	e5d20001 	ldrb	r0, [r2, #1]
  5f257c:	e0211000 	eor	r1, r1, r0
  5f2580:	e5c21001 	strb	r1, [r2, #1]
  5f2584:	e5530001 	ldrb	r0, [r3, #-1]
  5f2588:	e2422001 	sub	r2, r2, #1	; 0x1
  5f258c:	e0211000 	eor	r1, r1, r0
  5f2590:	e5431001 	strb	r1, [r3, #-1]
  5f2594:	e2833001 	add	r3, r3, #1	; 0x1
  5f2598:	3afffff1 	bcc	5f2564 <_ZN4Data7CineEnd4readEP11IStreamBase+0x44>
  5f259c:	e2855008 	add	r5, r5, #8	; 0x8
  5f25a0:	e1a00004 	mov	r0, r4
  5f25a4:	e594c000 	ldr	ip, [r4]
  5f25a8:	e1a01005 	mov	r1, r5
  5f25ac:	e3a02004 	mov	r2, #4	; 0x4
  5f25b0:	e3a03000 	mov	r3, #0	; 0x0
  5f25b4:	e1a0e00f 	mov	lr, pc
  5f25b8:	e59cf014 	ldr	pc, [ip, #20]
  5f25bc:	e1a00005 	mov	r0, r5
  5f25c0:	ebfd5680 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f25c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f25c8:	e8bd8030 	pop	{r4, r5, pc}
