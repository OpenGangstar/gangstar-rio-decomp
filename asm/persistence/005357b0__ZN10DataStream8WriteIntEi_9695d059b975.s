/* _ZN10DataStream8WriteIntEi
 * DataStream::WriteInt(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7269
 * Address: 0x005357b0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7269
 * Status: analysis listing
 */

005357b0 <_ZN10DataStream8WriteIntEi>:
  5357b0:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5357b4:	e5d0200c 	ldrb	r2, [r0, #12]
  5357b8:	e1a03000 	mov	r3, r0
  5357bc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5357c0:	e3520000 	cmp	r2, #0	; 0x0
  5357c4:	120128ff 	andne	r2, r1, #16711680	; 0xff0000
  5357c8:	11a00c21 	lsrne	r0, r1, #24
  5357cc:	1201ccff 	andne	ip, r1, #65280	; 0xff00
  5357d0:	11801c01 	orrne	r1, r0, r1, lsl #24
  5357d4:	11811422 	orrne	r1, r1, r2, lsr #8
  5357d8:	01a0c001 	moveq	ip, r1
  5357dc:	1181c40c 	orrne	ip, r1, ip, lsl #8
  5357e0:	e28d1008 	add	r1, sp, #8	; 0x8
  5357e4:	e1a00003 	mov	r0, r3
  5357e8:	e3a02004 	mov	r2, #4	; 0x4
  5357ec:	e5933000 	ldr	r3, [r3]
  5357f0:	e521c004 	str	ip, [r1, #-4]!
  5357f4:	e1a0e00f 	mov	lr, pc
  5357f8:	e593f010 	ldr	pc, [r3, #16]
  5357fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  535800:	e8bd8000 	pop	{pc}
