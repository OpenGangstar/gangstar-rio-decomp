/* _ZN11CByteStreamC2EPKvjb
 * CByteStream::CByteStream(void const*, unsigned int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12974
 * Address: 0x00532acc  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12974
 * Status: analysis listing
 */

00532acc <_ZN11CByteStreamC2EPKvjb>:
  532acc:	e3530000 	cmp	r3, #0	; 0x0
  532ad0:	e5802008 	str	r2, [r0, #8]
  532ad4:	11a03002 	movne	r3, r2
  532ad8:	03a03000 	moveq	r3, #0	; 0x0
  532adc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  532ae0:	e5803004 	str	r3, [r0, #4]
  532ae4:	e3a04000 	mov	r4, #0	; 0x0
  532ae8:	e3a03001 	mov	r3, #1	; 0x1
  532aec:	e5801000 	str	r1, [r0]
  532af0:	e5c03035 	strb	r3, [r0, #53]
  532af4:	e5c04034 	strb	r4, [r0, #52]
  532af8:	e5804010 	str	r4, [r0, #16]
  532afc:	e5804014 	str	r4, [r0, #20]
  532b00:	e5804018 	str	r4, [r0, #24]
  532b04:	e580401c 	str	r4, [r0, #28]
  532b08:	e5804020 	str	r4, [r0, #32]
  532b0c:	e5804024 	str	r4, [r0, #36]
  532b10:	e5804028 	str	r4, [r0, #40]
  532b14:	e580402c 	str	r4, [r0, #44]
  532b18:	e5804030 	str	r4, [r0, #48]
  532b1c:	e580400c 	str	r4, [r0, #12]
  532b20:	e8bd0010 	pop	{r4}
  532b24:	e12fff1e 	bx	lr
