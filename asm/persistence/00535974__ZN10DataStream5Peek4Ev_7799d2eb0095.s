/* _ZN10DataStream5Peek4Ev
 * DataStream::Peek4()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16822
 * Address: 0x00535974  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16822
 * Status: analysis listing
 */

00535974 <_ZN10DataStream5Peek4Ev>:
  535974:	e92d4010 	push	{r4, lr}
  535978:	e5903008 	ldr	r3, [r0, #8]
  53597c:	e24dd008 	sub	sp, sp, #8	; 0x8
  535980:	e3a02004 	mov	r2, #4	; 0x4
  535984:	e28d1004 	add	r1, sp, #4	; 0x4
  535988:	e1a04000 	mov	r4, r0
  53598c:	e1a00003 	mov	r0, r3
  535990:	e5933000 	ldr	r3, [r3]
  535994:	e1a0e00f 	mov	lr, pc
  535998:	e593f020 	ldr	pc, [r3, #32]
  53599c:	e5d4300c 	ldrb	r3, [r4, #12]
  5359a0:	e3530000 	cmp	r3, #0	; 0x0
  5359a4:	159d3004 	ldrne	r3, [sp, #4]
  5359a8:	059d0004 	ldreq	r0, [sp, #4]
  5359ac:	120328ff 	andne	r2, r3, #16711680	; 0xff0000
  5359b0:	12030cff 	andne	r0, r3, #65280	; 0xff00
  5359b4:	11a01c23 	lsrne	r1, r3, #24
  5359b8:	11813c03 	orrne	r3, r1, r3, lsl #24
  5359bc:	11833422 	orrne	r3, r3, r2, lsr #8
  5359c0:	11830400 	orrne	r0, r3, r0, lsl #8
  5359c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5359c8:	e8bd8010 	pop	{r4, pc}
