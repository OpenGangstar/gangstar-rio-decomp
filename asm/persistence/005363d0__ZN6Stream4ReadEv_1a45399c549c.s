/* _ZN6Stream4ReadEv
 * Stream::Read()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33664
 * Address: 0x005363d0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33664
 * Status: analysis listing
 */

005363d0 <_ZN6Stream4ReadEv>:
  5363d0:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5363d4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5363d8:	e5903000 	ldr	r3, [r0]
  5363dc:	e28d1007 	add	r1, sp, #7	; 0x7
  5363e0:	e3a02001 	mov	r2, #1	; 0x1
  5363e4:	e1a0e00f 	mov	lr, pc
  5363e8:	e593f00c 	ldr	pc, [r3, #12]
  5363ec:	e1dd00d7 	ldrsb	r0, [sp, #7]
  5363f0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5363f4:	e8bd8000 	pop	{pc}
