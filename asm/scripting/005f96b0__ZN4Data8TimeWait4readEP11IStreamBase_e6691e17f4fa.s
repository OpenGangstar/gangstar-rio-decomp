/* _ZN4Data8TimeWait4readEP11IStreamBase
 * Data::TimeWait::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29156
 * Address: 0x005f96b0  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TimeWait
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29156
 * Status: analysis listing
 */

005f96b0 <_ZN4Data8TimeWait4readEP11IStreamBase>:
  5f96b0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f96b4:	e1a04001 	mov	r4, r1
  5f96b8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f96bc:	e2801004 	add	r1, r0, #4	; 0x4
  5f96c0:	e3a03000 	mov	r3, #0	; 0x0
  5f96c4:	e1a05000 	mov	r5, r0
  5f96c8:	e594c000 	ldr	ip, [r4]
  5f96cc:	e1a00004 	mov	r0, r4
  5f96d0:	e3a02004 	mov	r2, #4	; 0x4
  5f96d4:	e1a0e00f 	mov	lr, pc
  5f96d8:	e59cf014 	ldr	pc, [ip, #20]
  5f96dc:	e3a03001 	mov	r3, #1	; 0x1
  5f96e0:	e3530000 	cmp	r3, #0	; 0x0
  5f96e4:	e58d3004 	str	r3, [sp, #4]
  5f96e8:	1a00000f 	bne	5f972c <_ZN4Data8TimeWait4readEP11IStreamBase+0x7c>
  5f96ec:	e2853005 	add	r3, r5, #5	; 0x5
  5f96f0:	e2852006 	add	r2, r5, #6	; 0x6
  5f96f4:	e5d20001 	ldrb	r0, [r2, #1]
  5f96f8:	e1520003 	cmp	r2, r3
  5f96fc:	e5531001 	ldrb	r1, [r3, #-1]
  5f9700:	e0201001 	eor	r1, r0, r1
  5f9704:	e5431001 	strb	r1, [r3, #-1]
  5f9708:	e5d20001 	ldrb	r0, [r2, #1]
  5f970c:	e0211000 	eor	r1, r1, r0
  5f9710:	e5c21001 	strb	r1, [r2, #1]
  5f9714:	e5530001 	ldrb	r0, [r3, #-1]
  5f9718:	e2422001 	sub	r2, r2, #1	; 0x1
  5f971c:	e0211000 	eor	r1, r1, r0
  5f9720:	e5431001 	strb	r1, [r3, #-1]
  5f9724:	e2833001 	add	r3, r3, #1	; 0x1
  5f9728:	8afffff1 	bhi	5f96f4 <_ZN4Data8TimeWait4readEP11IStreamBase+0x44>
  5f972c:	e2857008 	add	r7, r5, #8	; 0x8
  5f9730:	e594c000 	ldr	ip, [r4]
  5f9734:	e3a02004 	mov	r2, #4	; 0x4
  5f9738:	e3a03000 	mov	r3, #0	; 0x0
  5f973c:	e1a00004 	mov	r0, r4
  5f9740:	e1a01007 	mov	r1, r7
  5f9744:	e1a0e00f 	mov	lr, pc
  5f9748:	e59cf014 	ldr	pc, [ip, #20]
  5f974c:	e285600c 	add	r6, r5, #12	; 0xc
  5f9750:	e1a00007 	mov	r0, r7
  5f9754:	ebfd3a1b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9758:	e594c000 	ldr	ip, [r4]
  5f975c:	e3a02004 	mov	r2, #4	; 0x4
  5f9760:	e3a03000 	mov	r3, #0	; 0x0
  5f9764:	e1a00004 	mov	r0, r4
  5f9768:	e1a01006 	mov	r1, r6
  5f976c:	e1a0e00f 	mov	lr, pc
  5f9770:	e59cf014 	ldr	pc, [ip, #20]
  5f9774:	e1a00006 	mov	r0, r6
  5f9778:	ebfd3a12 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f977c:	e1a00004 	mov	r0, r4
  5f9780:	e2851010 	add	r1, r5, #16	; 0x10
  5f9784:	e594c000 	ldr	ip, [r4]
  5f9788:	e3a02001 	mov	r2, #1	; 0x1
  5f978c:	e3a03000 	mov	r3, #0	; 0x0
  5f9790:	e1a0e00f 	mov	lr, pc
  5f9794:	e59cf014 	ldr	pc, [ip, #20]
  5f9798:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f979c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
