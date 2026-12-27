/* _ZN10DataStream11WriteDoubleEd
 * DataStream::WriteDouble(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3527
 * Address: 0x0053588c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3527
 * Status: analysis listing
 */

0053588c <_ZN10DataStream11WriteDoubleEd>:
  53588c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  535890:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535894:	e28d1008 	add	r1, sp, #8	; 0x8
  535898:	e16120f8 	strd	r2, [r1, #-8]!
  53589c:	e1a0100d 	mov	r1, sp
  5358a0:	e5903000 	ldr	r3, [r0]
  5358a4:	e3a02008 	mov	r2, #8	; 0x8
  5358a8:	e1a0e00f 	mov	lr, pc
  5358ac:	e593f010 	ldr	pc, [r3, #16]
  5358b0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5358b4:	e8bd8000 	pop	{pc}
