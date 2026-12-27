/* _ZN10DataStream10WriteShortEi
 * DataStream::WriteShort(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23922
 * Address: 0x0053576c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23922
 * Status: analysis listing
 */

0053576c <_ZN10DataStream10WriteShortEi>:
  53576c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  535770:	e5d0200c 	ldrb	r2, [r0, #12]
  535774:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535778:	e1a03000 	mov	r3, r0
  53577c:	e3520000 	cmp	r2, #0	; 0x0
  535780:	e3a02002 	mov	r2, #2	; 0x2
  535784:	16ff1071 	uxthne	r1, r1
  535788:	e5933000 	ldr	r3, [r3]
  53578c:	11a0c401 	lslne	ip, r1, #8
  535790:	118c1421 	orrne	r1, ip, r1, lsr #8
  535794:	e6ffc071 	uxth	ip, r1
  535798:	e28d1008 	add	r1, sp, #8	; 0x8
  53579c:	e161c0b2 	strh	ip, [r1, #-2]!
  5357a0:	e1a0e00f 	mov	lr, pc
  5357a4:	e593f010 	ldr	pc, [r3, #16]
  5357a8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5357ac:	e8bd8000 	pop	{pc}
