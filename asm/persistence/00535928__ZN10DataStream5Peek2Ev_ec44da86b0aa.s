/* _ZN10DataStream5Peek2Ev
 * DataStream::Peek2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11566
 * Address: 0x00535928  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11566
 * Status: analysis listing
 */

00535928 <_ZN10DataStream5Peek2Ev>:
  535928:	e92d4010 	push	{r4, lr}
  53592c:	e5903008 	ldr	r3, [r0, #8]
  535930:	e24dd008 	sub	sp, sp, #8	; 0x8
  535934:	e1a04000 	mov	r4, r0
  535938:	e28d1006 	add	r1, sp, #6	; 0x6
  53593c:	e3a02002 	mov	r2, #2	; 0x2
  535940:	e1a00003 	mov	r0, r3
  535944:	e5933000 	ldr	r3, [r3]
  535948:	e1a0e00f 	mov	lr, pc
  53594c:	e593f020 	ldr	pc, [r3, #32]
  535950:	e5d4300c 	ldrb	r3, [r4, #12]
  535954:	e3530000 	cmp	r3, #0	; 0x0
  535958:	11dd30b6 	ldrhne	r3, [sp, #6]
  53595c:	01dd00b6 	ldrheq	r0, [sp, #6]
  535960:	11a00403 	lslne	r0, r3, #8
  535964:	11800423 	orrne	r0, r0, r3, lsr #8
  535968:	16ff0070 	uxthne	r0, r0
  53596c:	e28dd008 	add	sp, sp, #8	; 0x8
  535970:	e8bd8010 	pop	{r4, pc}
