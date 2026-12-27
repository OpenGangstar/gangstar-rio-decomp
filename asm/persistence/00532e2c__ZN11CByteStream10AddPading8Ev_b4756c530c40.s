/* _ZN11CByteStream10AddPading8Ev
 * CByteStream::AddPading8()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9048
 * Address: 0x00532e2c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9048
 * Status: analysis listing
 */

00532e2c <_ZN11CByteStream10AddPading8Ev>:
  532e2c:	e92d4070 	push	{r4, r5, r6, lr}
  532e30:	e5903008 	ldr	r3, [r0, #8]
  532e34:	e1a05000 	mov	r5, r0
  532e38:	e3130007 	tst	r3, #7	; 0x7
  532e3c:	08bd8070 	popeq	{r4, r5, r6, pc}
  532e40:	e3530000 	cmp	r3, #0	; 0x0
  532e44:	e2836007 	add	r6, r3, #7	; 0x7
  532e48:	a1a06003 	movge	r6, r3
  532e4c:	e3c66007 	bic	r6, r6, #7	; 0x7
  532e50:	e2866008 	add	r6, r6, #8	; 0x8
  532e54:	e5806008 	str	r6, [r0, #8]
  532e58:	e0636006 	rsb	r6, r3, r6
  532e5c:	e3560000 	cmp	r6, #0	; 0x0
  532e60:	d8bd8070 	pople	{r4, r5, r6, pc}
  532e64:	e3a04000 	mov	r4, #0	; 0x0
  532e68:	e2844001 	add	r4, r4, #1	; 0x1
  532e6c:	e1a00005 	mov	r0, r5
  532e70:	e3a01000 	mov	r1, #0	; 0x0
  532e74:	eb000034 	bl	532f4c <_ZN11CByteStream9WriteCharEc>
  532e78:	e1540006 	cmp	r4, r6
  532e7c:	1afffff9 	bne	532e68 <_ZN11CByteStream10AddPading8Ev+0x3c>
  532e80:	e8bd8070 	pop	{r4, r5, r6, pc}
