/* _Z8_GetTimev
 * _GetTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2629
 * Address: 0x00910690  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:_GetTime
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2629
 * Status: analysis listing
 */

00910690 <_Z8_GetTimev>:
  910690:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  910694:	e24dd00c 	sub	sp, sp, #12	; 0xc
  910698:	e3a01000 	mov	r1, #0	; 0x0
  91069c:	e1a0000d 	mov	r0, sp
  9106a0:	ebe981ec 	bl	370e58 <_ZN3glf11GlobalsBaseD1Ev-0x6f0>
  9106a4:	ed9d7a00 	flds	s14, [sp]
  9106a8:	eeb87bc7 	fsitod	d7, s14
  9106ac:	ed9d5a01 	flds	s10, [sp, #4]
  9106b0:	ed9f6b06 	vldr	d6, [pc, #24]	; 9106d0 <_Z8_GetTimev+0x40>
  9106b4:	eeb85bc5 	fsitod	d5, s10
  9106b8:	eeb04b47 	fcpyd	d4, d7
  9106bc:	ee054b06 	fmacd	d4, d5, d6
  9106c0:	ec510b14 	vmov	r0, r1, d4
  9106c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  9106c8:	e8bd8000 	pop	{pc}
  9106cc:	e320f000 	nop	{0}
  9106d0:	a0b5ed8d 	.word	0xa0b5ed8d
  9106d4:	3eb0c6f7 	.word	0x3eb0c6f7
