/* _ZN4Data13PlayerSetName4readEP11IStreamBase
 * Data::PlayerSetName::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9066
 * Address: 0x005f6054  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerSetName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9066
 * Status: analysis listing
 */

005f6054 <_ZN4Data13PlayerSetName4readEP11IStreamBase>:
  5f6054:	e92d4030 	push	{r4, r5, lr}
  5f6058:	e1a04001 	mov	r4, r1
  5f605c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f6060:	e2801004 	add	r1, r0, #4	; 0x4
  5f6064:	e3a03000 	mov	r3, #0	; 0x0
  5f6068:	e1a05000 	mov	r5, r0
  5f606c:	e594c000 	ldr	ip, [r4]
  5f6070:	e1a00004 	mov	r0, r4
  5f6074:	e3a02004 	mov	r2, #4	; 0x4
  5f6078:	e1a0e00f 	mov	lr, pc
  5f607c:	e59cf014 	ldr	pc, [ip, #20]
  5f6080:	e3a03001 	mov	r3, #1	; 0x1
  5f6084:	e3530000 	cmp	r3, #0	; 0x0
  5f6088:	e58d3004 	str	r3, [sp, #4]
  5f608c:	1a00000f 	bne	5f60d0 <_ZN4Data13PlayerSetName4readEP11IStreamBase+0x7c>
  5f6090:	e2853005 	add	r3, r5, #5	; 0x5
  5f6094:	e2852006 	add	r2, r5, #6	; 0x6
  5f6098:	e5d20001 	ldrb	r0, [r2, #1]
  5f609c:	e1530002 	cmp	r3, r2
  5f60a0:	e5531001 	ldrb	r1, [r3, #-1]
  5f60a4:	e0201001 	eor	r1, r0, r1
  5f60a8:	e5431001 	strb	r1, [r3, #-1]
  5f60ac:	e5d20001 	ldrb	r0, [r2, #1]
  5f60b0:	e0211000 	eor	r1, r1, r0
  5f60b4:	e5c21001 	strb	r1, [r2, #1]
  5f60b8:	e5530001 	ldrb	r0, [r3, #-1]
  5f60bc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f60c0:	e0211000 	eor	r1, r1, r0
  5f60c4:	e5431001 	strb	r1, [r3, #-1]
  5f60c8:	e2833001 	add	r3, r3, #1	; 0x1
  5f60cc:	3afffff1 	bcc	5f6098 <_ZN4Data13PlayerSetName4readEP11IStreamBase+0x44>
  5f60d0:	e2855008 	add	r5, r5, #8	; 0x8
  5f60d4:	e1a00004 	mov	r0, r4
  5f60d8:	e594c000 	ldr	ip, [r4]
  5f60dc:	e1a01005 	mov	r1, r5
  5f60e0:	e3a02004 	mov	r2, #4	; 0x4
  5f60e4:	e3a03000 	mov	r3, #0	; 0x0
  5f60e8:	e1a0e00f 	mov	lr, pc
  5f60ec:	e59cf014 	ldr	pc, [ip, #20]
  5f60f0:	e1a00005 	mov	r0, r5
  5f60f4:	ebfd47b3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f60f8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f60fc:	e8bd8030 	pop	{r4, r5, pc}
