/* _ZN4Data20CamToggleSniperScope4readEP11IStreamBase
 * Data::CamToggleSniperScope::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17844
 * Address: 0x005f2480  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CamToggleSniperScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17844
 * Status: analysis listing
 */

005f2480 <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase>:
  5f2480:	e92d4030 	push	{r4, r5, lr}
  5f2484:	e1a04001 	mov	r4, r1
  5f2488:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f248c:	e2801004 	add	r1, r0, #4	; 0x4
  5f2490:	e3a03000 	mov	r3, #0	; 0x0
  5f2494:	e1a05000 	mov	r5, r0
  5f2498:	e594c000 	ldr	ip, [r4]
  5f249c:	e1a00004 	mov	r0, r4
  5f24a0:	e3a02004 	mov	r2, #4	; 0x4
  5f24a4:	e1a0e00f 	mov	lr, pc
  5f24a8:	e59cf014 	ldr	pc, [ip, #20]
  5f24ac:	e3a03001 	mov	r3, #1	; 0x1
  5f24b0:	e3530000 	cmp	r3, #0	; 0x0
  5f24b4:	e58d3004 	str	r3, [sp, #4]
  5f24b8:	1a00000f 	bne	5f24fc <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase+0x7c>
  5f24bc:	e2853005 	add	r3, r5, #5	; 0x5
  5f24c0:	e2852006 	add	r2, r5, #6	; 0x6
  5f24c4:	e5d20001 	ldrb	r0, [r2, #1]
  5f24c8:	e1520003 	cmp	r2, r3
  5f24cc:	e5531001 	ldrb	r1, [r3, #-1]
  5f24d0:	e0201001 	eor	r1, r0, r1
  5f24d4:	e5431001 	strb	r1, [r3, #-1]
  5f24d8:	e5d20001 	ldrb	r0, [r2, #1]
  5f24dc:	e0211000 	eor	r1, r1, r0
  5f24e0:	e5c21001 	strb	r1, [r2, #1]
  5f24e4:	e5530001 	ldrb	r0, [r3, #-1]
  5f24e8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f24ec:	e0211000 	eor	r1, r1, r0
  5f24f0:	e5431001 	strb	r1, [r3, #-1]
  5f24f4:	e2833001 	add	r3, r3, #1	; 0x1
  5f24f8:	8afffff1 	bhi	5f24c4 <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase+0x44>
  5f24fc:	e1a00004 	mov	r0, r4
  5f2500:	e2851008 	add	r1, r5, #8	; 0x8
  5f2504:	e594c000 	ldr	ip, [r4]
  5f2508:	e3a02001 	mov	r2, #1	; 0x1
  5f250c:	e3a03000 	mov	r3, #0	; 0x0
  5f2510:	e1a0e00f 	mov	lr, pc
  5f2514:	e59cf014 	ldr	pc, [ip, #20]
  5f2518:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f251c:	e8bd8030 	pop	{r4, r5, pc}
