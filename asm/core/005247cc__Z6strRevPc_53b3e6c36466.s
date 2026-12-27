/* _Z6strRevPc
 * strRev(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25324
 * Address: 0x005247cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:strRev
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25324
 * Status: analysis listing
 */

005247cc <_Z6strRevPc>:
  5247cc:	e92d4010 	push	{r4, lr}
  5247d0:	e1a04000 	mov	r4, r0
  5247d4:	ebf92f62 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5247d8:	e2403001 	sub	r3, r0, #1	; 0x1
  5247dc:	e0843003 	add	r3, r4, r3
  5247e0:	e1540003 	cmp	r4, r3
  5247e4:	28bd8010 	popcs	{r4, pc}
  5247e8:	e5d42000 	ldrb	r2, [r4]
  5247ec:	e5d31000 	ldrb	r1, [r3]
  5247f0:	e4c41001 	strb	r1, [r4], #1
  5247f4:	e4432001 	strb	r2, [r3], #-1
  5247f8:	e1540003 	cmp	r4, r3
  5247fc:	3afffff9 	bcc	5247e8 <_Z6strRevPc+0x1c>
  524800:	e8bd8010 	pop	{r4, pc}
