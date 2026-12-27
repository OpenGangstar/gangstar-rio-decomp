/* _ZN18CSUpdateParametersC1Ev
 * CSUpdateParameters::CSUpdateParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32701
 * Address: 0x00536550  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CSUpdateParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32701
 * Status: analysis listing
 */

00536550 <_ZN18CSUpdateParametersC1Ev>:
  536550:	eddf7a06 	flds	s15, [pc, #24]
  536554:	edc07a07 	fsts	s15, [r0, #28]
  536558:	eef77a00 	fconsts	s15, #112
  53655c:	e3a02000 	mov	r2, #0	; 0x0
  536560:	e5c02004 	strb	r2, [r0, #4]
  536564:	e5802000 	str	r2, [r0]
  536568:	edc07a04 	fsts	s15, [r0, #16]
  53656c:	e12fff1e 	bx	lr
  536570:	00000000 	.word	0x00000000
