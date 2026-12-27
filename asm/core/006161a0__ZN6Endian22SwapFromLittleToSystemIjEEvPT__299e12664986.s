/* _ZN6Endian22SwapFromLittleToSystemIjEEvPT_
 * void Endian::SwapFromLittleToSystem<unsigned int>(unsigned int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4939
 * Address: 0x006161a0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Endian
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4939
 * Status: analysis listing
 */

006161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>:
  6161a0:	e3a03001 	mov	r3, #1	; 0x1
  6161a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6161a8:	e3530000 	cmp	r3, #0	; 0x0
  6161ac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  6161b0:	e58d3004 	str	r3, [sp, #4]
  6161b4:	1a000010 	bne	6161fc <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_+0x5c>
  6161b8:	e2803002 	add	r3, r0, #2	; 0x2
  6161bc:	e2800001 	add	r0, r0, #1	; 0x1
  6161c0:	e5d31001 	ldrb	r1, [r3, #1]
  6161c4:	e1500003 	cmp	r0, r3
  6161c8:	e5502001 	ldrb	r2, [r0, #-1]
  6161cc:	e1a04000 	mov	r4, r0
  6161d0:	e0212002 	eor	r2, r1, r2
  6161d4:	e5402001 	strb	r2, [r0, #-1]
  6161d8:	e5d31001 	ldrb	r1, [r3, #1]
  6161dc:	e0222001 	eor	r2, r2, r1
  6161e0:	e5c32001 	strb	r2, [r3, #1]
  6161e4:	e5501001 	ldrb	r1, [r0, #-1]
  6161e8:	e2433001 	sub	r3, r3, #1	; 0x1
  6161ec:	e0222001 	eor	r2, r2, r1
  6161f0:	e5402001 	strb	r2, [r0, #-1]
  6161f4:	e2800001 	add	r0, r0, #1	; 0x1
  6161f8:	3afffff0 	bcc	6161c0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_+0x20>
  6161fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  616200:	e8bd0010 	pop	{r4}
  616204:	e12fff1e 	bx	lr
