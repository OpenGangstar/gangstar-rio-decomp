/* _ZN4Data9TimeSleep4readEP11IStreamBase
 * Data::TimeSleep::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4035
 * Address: 0x005f958c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TimeSleep
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4035
 * Status: analysis listing
 */

005f958c <_ZN4Data9TimeSleep4readEP11IStreamBase>:
  5f958c:	e1a03001 	mov	r3, r1
  5f9590:	e3a02004 	mov	r2, #4	; 0x4
  5f9594:	e92d4010 	push	{r4, lr}
  5f9598:	e1a04000 	mov	r4, r0
  5f959c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f95a0:	e1a00001 	mov	r0, r1
  5f95a4:	e593c000 	ldr	ip, [r3]
  5f95a8:	e2841004 	add	r1, r4, #4	; 0x4
  5f95ac:	e3a03000 	mov	r3, #0	; 0x0
  5f95b0:	e1a0e00f 	mov	lr, pc
  5f95b4:	e59cf014 	ldr	pc, [ip, #20]
  5f95b8:	e3a03001 	mov	r3, #1	; 0x1
  5f95bc:	e3530000 	cmp	r3, #0	; 0x0
  5f95c0:	e58d3004 	str	r3, [sp, #4]
  5f95c4:	1a00000f 	bne	5f9608 <_ZN4Data9TimeSleep4readEP11IStreamBase+0x7c>
  5f95c8:	e2843006 	add	r3, r4, #6	; 0x6
  5f95cc:	e2844005 	add	r4, r4, #5	; 0x5
  5f95d0:	e5d31001 	ldrb	r1, [r3, #1]
  5f95d4:	e1540003 	cmp	r4, r3
  5f95d8:	e5542001 	ldrb	r2, [r4, #-1]
  5f95dc:	e0212002 	eor	r2, r1, r2
  5f95e0:	e5442001 	strb	r2, [r4, #-1]
  5f95e4:	e5d31001 	ldrb	r1, [r3, #1]
  5f95e8:	e0222001 	eor	r2, r2, r1
  5f95ec:	e5c32001 	strb	r2, [r3, #1]
  5f95f0:	e5541001 	ldrb	r1, [r4, #-1]
  5f95f4:	e2433001 	sub	r3, r3, #1	; 0x1
  5f95f8:	e0222001 	eor	r2, r2, r1
  5f95fc:	e5442001 	strb	r2, [r4, #-1]
  5f9600:	e2844001 	add	r4, r4, #1	; 0x1
  5f9604:	3afffff1 	bcc	5f95d0 <_ZN4Data9TimeSleep4readEP11IStreamBase+0x44>
  5f9608:	e28dd008 	add	sp, sp, #8	; 0x8
  5f960c:	e8bd8010 	pop	{r4, pc}
