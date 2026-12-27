/* _ZN10DataStream10ReadDoubleEv
 * DataStream::ReadDouble()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1319
 * Address: 0x005354c8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1319
 * Status: analysis listing
 */

005354c8 <_ZN10DataStream10ReadDoubleEv>:
  5354c8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5354cc:	ed9f7b0b 	vldr	d7, [pc, #44]	; 535500 <_ZN10DataStream10ReadDoubleEv+0x38>
  5354d0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5354d4:	e3a02008 	mov	r2, #8	; 0x8
  5354d8:	e28d1008 	add	r1, sp, #8	; 0x8
  5354dc:	ed217b02 	vstmdb	r1!, {d7}
  5354e0:	e1a0100d 	mov	r1, sp
  5354e4:	e5903000 	ldr	r3, [r0]
  5354e8:	e1a0e00f 	mov	lr, pc
  5354ec:	e593f00c 	ldr	pc, [r3, #12]
  5354f0:	e1cd00d0 	ldrd	r0, [sp]
  5354f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5354f8:	e8bd8000 	pop	{pc}
  5354fc:	e320f000 	nop	{0}
  535500:	00000000 	.word	0x00000000
  535504:	00000000 	.word	0x00000000
