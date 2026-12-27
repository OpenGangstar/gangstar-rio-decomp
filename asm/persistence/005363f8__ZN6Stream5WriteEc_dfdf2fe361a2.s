/* _ZN6Stream5WriteEc
 * Stream::Write(char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18258
 * Address: 0x005363f8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18258
 * Status: analysis listing
 */

005363f8 <_ZN6Stream5WriteEc>:
  5363f8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5363fc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  536400:	e28d3008 	add	r3, sp, #8	; 0x8
  536404:	e3a02001 	mov	r2, #1	; 0x1
  536408:	e5631001 	strb	r1, [r3, #-1]!
  53640c:	e1a01003 	mov	r1, r3
  536410:	e5903000 	ldr	r3, [r0]
  536414:	e1a0e00f 	mov	lr, pc
  536418:	e593f010 	ldr	pc, [r3, #16]
  53641c:	e28dd00c 	add	sp, sp, #12	; 0xc
  536420:	e8bd8000 	pop	{pc}
