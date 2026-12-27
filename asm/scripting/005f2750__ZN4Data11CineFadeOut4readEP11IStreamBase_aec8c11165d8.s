/* _ZN4Data11CineFadeOut4readEP11IStreamBase
 * Data::CineFadeOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35078
 * Address: 0x005f2750  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineFadeOut
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35078
 * Status: analysis listing
 */

005f2750 <_ZN4Data11CineFadeOut4readEP11IStreamBase>:
  5f2750:	e92d4030 	push	{r4, r5, lr}
  5f2754:	e1a04001 	mov	r4, r1
  5f2758:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f275c:	e2801004 	add	r1, r0, #4	; 0x4
  5f2760:	e3a03000 	mov	r3, #0	; 0x0
  5f2764:	e1a05000 	mov	r5, r0
  5f2768:	e594c000 	ldr	ip, [r4]
  5f276c:	e1a00004 	mov	r0, r4
  5f2770:	e3a02004 	mov	r2, #4	; 0x4
  5f2774:	e1a0e00f 	mov	lr, pc
  5f2778:	e59cf014 	ldr	pc, [ip, #20]
  5f277c:	e3a03001 	mov	r3, #1	; 0x1
  5f2780:	e3530000 	cmp	r3, #0	; 0x0
  5f2784:	e58d3004 	str	r3, [sp, #4]
  5f2788:	1a00000f 	bne	5f27cc <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x7c>
  5f278c:	e2853005 	add	r3, r5, #5	; 0x5
  5f2790:	e2852006 	add	r2, r5, #6	; 0x6
  5f2794:	e5d20001 	ldrb	r0, [r2, #1]
  5f2798:	e1530002 	cmp	r3, r2
  5f279c:	e5531001 	ldrb	r1, [r3, #-1]
  5f27a0:	e0201001 	eor	r1, r0, r1
  5f27a4:	e5431001 	strb	r1, [r3, #-1]
  5f27a8:	e5d20001 	ldrb	r0, [r2, #1]
  5f27ac:	e0211000 	eor	r1, r1, r0
  5f27b0:	e5c21001 	strb	r1, [r2, #1]
  5f27b4:	e5530001 	ldrb	r0, [r3, #-1]
  5f27b8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f27bc:	e0211000 	eor	r1, r1, r0
  5f27c0:	e5431001 	strb	r1, [r3, #-1]
  5f27c4:	e2833001 	add	r3, r3, #1	; 0x1
  5f27c8:	3afffff1 	bcc	5f2794 <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x44>
  5f27cc:	e2855008 	add	r5, r5, #8	; 0x8
  5f27d0:	e1a00004 	mov	r0, r4
  5f27d4:	e594c000 	ldr	ip, [r4]
  5f27d8:	e1a01005 	mov	r1, r5
  5f27dc:	e3a02004 	mov	r2, #4	; 0x4
  5f27e0:	e3a03000 	mov	r3, #0	; 0x0
  5f27e4:	e1a0e00f 	mov	lr, pc
  5f27e8:	e59cf014 	ldr	pc, [ip, #20]
  5f27ec:	e1a00005 	mov	r0, r5
  5f27f0:	ebfd55f4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f27f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f27f8:	e8bd8030 	pop	{r4, r5, pc}
