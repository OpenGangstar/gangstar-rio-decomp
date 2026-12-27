/* _ZN4Data10CineFadeIn4readEP11IStreamBase
 * Data::CineFadeIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34880
 * Address: 0x005f26a4  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineFadeIn
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34880
 * Status: analysis listing
 */

005f26a4 <_ZN4Data10CineFadeIn4readEP11IStreamBase>:
  5f26a4:	e92d4030 	push	{r4, r5, lr}
  5f26a8:	e1a04001 	mov	r4, r1
  5f26ac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f26b0:	e2801004 	add	r1, r0, #4	; 0x4
  5f26b4:	e3a03000 	mov	r3, #0	; 0x0
  5f26b8:	e1a05000 	mov	r5, r0
  5f26bc:	e594c000 	ldr	ip, [r4]
  5f26c0:	e1a00004 	mov	r0, r4
  5f26c4:	e3a02004 	mov	r2, #4	; 0x4
  5f26c8:	e1a0e00f 	mov	lr, pc
  5f26cc:	e59cf014 	ldr	pc, [ip, #20]
  5f26d0:	e3a03001 	mov	r3, #1	; 0x1
  5f26d4:	e3530000 	cmp	r3, #0	; 0x0
  5f26d8:	e58d3004 	str	r3, [sp, #4]
  5f26dc:	1a00000f 	bne	5f2720 <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x7c>
  5f26e0:	e2853005 	add	r3, r5, #5	; 0x5
  5f26e4:	e2852006 	add	r2, r5, #6	; 0x6
  5f26e8:	e5d20001 	ldrb	r0, [r2, #1]
  5f26ec:	e1530002 	cmp	r3, r2
  5f26f0:	e5531001 	ldrb	r1, [r3, #-1]
  5f26f4:	e0201001 	eor	r1, r0, r1
  5f26f8:	e5431001 	strb	r1, [r3, #-1]
  5f26fc:	e5d20001 	ldrb	r0, [r2, #1]
  5f2700:	e0211000 	eor	r1, r1, r0
  5f2704:	e5c21001 	strb	r1, [r2, #1]
  5f2708:	e5530001 	ldrb	r0, [r3, #-1]
  5f270c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2710:	e0211000 	eor	r1, r1, r0
  5f2714:	e5431001 	strb	r1, [r3, #-1]
  5f2718:	e2833001 	add	r3, r3, #1	; 0x1
  5f271c:	3afffff1 	bcc	5f26e8 <_ZN4Data10CineFadeIn4readEP11IStreamBase+0x44>
  5f2720:	e2855008 	add	r5, r5, #8	; 0x8
  5f2724:	e1a00004 	mov	r0, r4
  5f2728:	e594c000 	ldr	ip, [r4]
  5f272c:	e1a01005 	mov	r1, r5
  5f2730:	e3a02004 	mov	r2, #4	; 0x4
  5f2734:	e3a03000 	mov	r3, #0	; 0x0
  5f2738:	e1a0e00f 	mov	lr, pc
  5f273c:	e59cf014 	ldr	pc, [ip, #20]
  5f2740:	e1a00005 	mov	r0, r5
  5f2744:	ebfd561f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2748:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f274c:	e8bd8030 	pop	{r4, r5, pc}
