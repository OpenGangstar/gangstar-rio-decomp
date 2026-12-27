/* _ZN11CByteStreamC1EPKvjb
 * CByteStream::CByteStream(void const*, unsigned int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31486
 * Address: 0x00532b28  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31486
 * Status: analysis listing
 */

00532b28 <_ZN11CByteStreamC1EPKvjb>:
  532b28:	e3530000 	cmp	r3, #0	; 0x0
  532b2c:	e5802008 	str	r2, [r0, #8]
  532b30:	11a03002 	movne	r3, r2
  532b34:	03a03000 	moveq	r3, #0	; 0x0
  532b38:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  532b3c:	e5803004 	str	r3, [r0, #4]
  532b40:	e3a04000 	mov	r4, #0	; 0x0
  532b44:	e3a03001 	mov	r3, #1	; 0x1
  532b48:	e5801000 	str	r1, [r0]
  532b4c:	e5c03035 	strb	r3, [r0, #53]
  532b50:	e5c04034 	strb	r4, [r0, #52]
  532b54:	e5804010 	str	r4, [r0, #16]
  532b58:	e5804014 	str	r4, [r0, #20]
  532b5c:	e5804018 	str	r4, [r0, #24]
  532b60:	e580401c 	str	r4, [r0, #28]
  532b64:	e5804020 	str	r4, [r0, #32]
  532b68:	e5804024 	str	r4, [r0, #36]
  532b6c:	e5804028 	str	r4, [r0, #40]
  532b70:	e580402c 	str	r4, [r0, #44]
  532b74:	e5804030 	str	r4, [r0, #48]
  532b78:	e580400c 	str	r4, [r0, #12]
  532b7c:	e8bd0010 	pop	{r4}
  532b80:	e12fff1e 	bx	lr
