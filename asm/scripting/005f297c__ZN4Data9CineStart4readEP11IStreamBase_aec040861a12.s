/* _ZN4Data9CineStart4readEP11IStreamBase
 * Data::CineStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10397
 * Address: 0x005f297c  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineStart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10397
 * Status: analysis listing
 */

005f297c <_ZN4Data9CineStart4readEP11IStreamBase>:
  5f297c:	e92d4030 	push	{r4, r5, lr}
  5f2980:	e1a04001 	mov	r4, r1
  5f2984:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2988:	e2801004 	add	r1, r0, #4	; 0x4
  5f298c:	e3a03000 	mov	r3, #0	; 0x0
  5f2990:	e1a05000 	mov	r5, r0
  5f2994:	e594c000 	ldr	ip, [r4]
  5f2998:	e1a00004 	mov	r0, r4
  5f299c:	e3a02004 	mov	r2, #4	; 0x4
  5f29a0:	e1a0e00f 	mov	lr, pc
  5f29a4:	e59cf014 	ldr	pc, [ip, #20]
  5f29a8:	e3a03001 	mov	r3, #1	; 0x1
  5f29ac:	e3530000 	cmp	r3, #0	; 0x0
  5f29b0:	e58d3004 	str	r3, [sp, #4]
  5f29b4:	1a00000f 	bne	5f29f8 <_ZN4Data9CineStart4readEP11IStreamBase+0x7c>
  5f29b8:	e2853005 	add	r3, r5, #5	; 0x5
  5f29bc:	e2852006 	add	r2, r5, #6	; 0x6
  5f29c0:	e5d20001 	ldrb	r0, [r2, #1]
  5f29c4:	e1520003 	cmp	r2, r3
  5f29c8:	e5531001 	ldrb	r1, [r3, #-1]
  5f29cc:	e0201001 	eor	r1, r0, r1
  5f29d0:	e5431001 	strb	r1, [r3, #-1]
  5f29d4:	e5d20001 	ldrb	r0, [r2, #1]
  5f29d8:	e0211000 	eor	r1, r1, r0
  5f29dc:	e5c21001 	strb	r1, [r2, #1]
  5f29e0:	e5530001 	ldrb	r0, [r3, #-1]
  5f29e4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f29e8:	e0211000 	eor	r1, r1, r0
  5f29ec:	e5431001 	strb	r1, [r3, #-1]
  5f29f0:	e2833001 	add	r3, r3, #1	; 0x1
  5f29f4:	8afffff1 	bhi	5f29c0 <_ZN4Data9CineStart4readEP11IStreamBase+0x44>
  5f29f8:	e1a00004 	mov	r0, r4
  5f29fc:	e2851008 	add	r1, r5, #8	; 0x8
  5f2a00:	e594c000 	ldr	ip, [r4]
  5f2a04:	e3a02001 	mov	r2, #1	; 0x1
  5f2a08:	e3a03000 	mov	r3, #0	; 0x0
  5f2a0c:	e1a0e00f 	mov	lr, pc
  5f2a10:	e59cf014 	ldr	pc, [ip, #20]
  5f2a14:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f2a18:	e8bd8030 	pop	{r4, r5, pc}
