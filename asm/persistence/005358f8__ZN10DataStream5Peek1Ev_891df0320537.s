/* _ZN10DataStream5Peek1Ev
 * DataStream::Peek1()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5749
 * Address: 0x005358f8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5749
 * Status: analysis listing
 */

005358f8 <_ZN10DataStream5Peek1Ev>:
  5358f8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5358fc:	e5903008 	ldr	r3, [r0, #8]
  535900:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535904:	e3a02001 	mov	r2, #1	; 0x1
  535908:	e28d1007 	add	r1, sp, #7	; 0x7
  53590c:	e1a00003 	mov	r0, r3
  535910:	e5933000 	ldr	r3, [r3]
  535914:	e1a0e00f 	mov	lr, pc
  535918:	e593f020 	ldr	pc, [r3, #32]
  53591c:	e5dd0007 	ldrb	r0, [sp, #7]
  535920:	e28dd00c 	add	sp, sp, #12	; 0xc
  535924:	e8bd8000 	pop	{pc}
