/* _ZN10DataStream10WriteInt64Ex
 * DataStream::WriteInt64(long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24976
 * Address: 0x00535860  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24976
 * Status: analysis listing
 */

00535860 <_ZN10DataStream10WriteInt64Ex>:
  535860:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  535864:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535868:	e28d1008 	add	r1, sp, #8	; 0x8
  53586c:	e16120f8 	strd	r2, [r1, #-8]!
  535870:	e1a0100d 	mov	r1, sp
  535874:	e5903000 	ldr	r3, [r0]
  535878:	e3a02008 	mov	r2, #8	; 0x8
  53587c:	e1a0e00f 	mov	lr, pc
  535880:	e593f010 	ldr	pc, [r3, #16]
  535884:	e28dd00c 	add	sp, sp, #12	; 0xc
  535888:	e8bd8000 	pop	{pc}
