/* _ZN6Endian22SwapFromLittleToSystemIiEEvPT_
 * void Endian::SwapFromLittleToSystem<int>(int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33377
 * Address: 0x00547fc8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Endian
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33377
 * Status: analysis listing
 */

00547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>:
  547fc8:	e3a03001 	mov	r3, #1	; 0x1
  547fcc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  547fd0:	e3530000 	cmp	r3, #0	; 0x0
  547fd4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  547fd8:	e58d3004 	str	r3, [sp, #4]
  547fdc:	1a000010 	bne	548024 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_+0x5c>
  547fe0:	e2803002 	add	r3, r0, #2	; 0x2
  547fe4:	e2800001 	add	r0, r0, #1	; 0x1
  547fe8:	e5d31001 	ldrb	r1, [r3, #1]
  547fec:	e1500003 	cmp	r0, r3
  547ff0:	e5502001 	ldrb	r2, [r0, #-1]
  547ff4:	e1a04000 	mov	r4, r0
  547ff8:	e0212002 	eor	r2, r1, r2
  547ffc:	e5402001 	strb	r2, [r0, #-1]
  548000:	e5d31001 	ldrb	r1, [r3, #1]
  548004:	e0222001 	eor	r2, r2, r1
  548008:	e5c32001 	strb	r2, [r3, #1]
  54800c:	e5501001 	ldrb	r1, [r0, #-1]
  548010:	e2433001 	sub	r3, r3, #1	; 0x1
  548014:	e0222001 	eor	r2, r2, r1
  548018:	e5402001 	strb	r2, [r0, #-1]
  54801c:	e2800001 	add	r0, r0, #1	; 0x1
  548020:	3afffff0 	bcc	547fe8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_+0x20>
  548024:	e28dd00c 	add	sp, sp, #12	; 0xc
  548028:	e8bd0010 	pop	{r4}
  54802c:	e12fff1e 	bx	lr
