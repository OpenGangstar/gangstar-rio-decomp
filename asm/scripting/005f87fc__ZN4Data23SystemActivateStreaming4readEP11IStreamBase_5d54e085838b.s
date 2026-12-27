/* _ZN4Data23SystemActivateStreaming4readEP11IStreamBase
 * Data::SystemActivateStreaming::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12510
 * Address: 0x005f87fc  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemActivateStreaming
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12510
 * Status: analysis listing
 */

005f87fc <_ZN4Data23SystemActivateStreaming4readEP11IStreamBase>:
  5f87fc:	e92d4030 	push	{r4, r5, lr}
  5f8800:	e1a04001 	mov	r4, r1
  5f8804:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8808:	e2801004 	add	r1, r0, #4	; 0x4
  5f880c:	e3a03000 	mov	r3, #0	; 0x0
  5f8810:	e1a05000 	mov	r5, r0
  5f8814:	e594c000 	ldr	ip, [r4]
  5f8818:	e1a00004 	mov	r0, r4
  5f881c:	e3a02004 	mov	r2, #4	; 0x4
  5f8820:	e1a0e00f 	mov	lr, pc
  5f8824:	e59cf014 	ldr	pc, [ip, #20]
  5f8828:	e3a03001 	mov	r3, #1	; 0x1
  5f882c:	e3530000 	cmp	r3, #0	; 0x0
  5f8830:	e58d3004 	str	r3, [sp, #4]
  5f8834:	1a00000f 	bne	5f8878 <_ZN4Data23SystemActivateStreaming4readEP11IStreamBase+0x7c>
  5f8838:	e2853005 	add	r3, r5, #5	; 0x5
  5f883c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8840:	e5d20001 	ldrb	r0, [r2, #1]
  5f8844:	e1520003 	cmp	r2, r3
  5f8848:	e5531001 	ldrb	r1, [r3, #-1]
  5f884c:	e0201001 	eor	r1, r0, r1
  5f8850:	e5431001 	strb	r1, [r3, #-1]
  5f8854:	e5d20001 	ldrb	r0, [r2, #1]
  5f8858:	e0211000 	eor	r1, r1, r0
  5f885c:	e5c21001 	strb	r1, [r2, #1]
  5f8860:	e5530001 	ldrb	r0, [r3, #-1]
  5f8864:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8868:	e0211000 	eor	r1, r1, r0
  5f886c:	e5431001 	strb	r1, [r3, #-1]
  5f8870:	e2833001 	add	r3, r3, #1	; 0x1
  5f8874:	8afffff1 	bhi	5f8840 <_ZN4Data23SystemActivateStreaming4readEP11IStreamBase+0x44>
  5f8878:	e1a00004 	mov	r0, r4
  5f887c:	e2851008 	add	r1, r5, #8	; 0x8
  5f8880:	e594c000 	ldr	ip, [r4]
  5f8884:	e3a02001 	mov	r2, #1	; 0x1
  5f8888:	e3a03000 	mov	r3, #0	; 0x0
  5f888c:	e1a0e00f 	mov	lr, pc
  5f8890:	e59cf014 	ldr	pc, [ip, #20]
  5f8894:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f8898:	e8bd8030 	pop	{r4, r5, pc}
