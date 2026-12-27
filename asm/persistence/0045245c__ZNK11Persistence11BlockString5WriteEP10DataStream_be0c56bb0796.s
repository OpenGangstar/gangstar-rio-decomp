/* _ZNK11Persistence11BlockString5WriteEP10DataStream
 * Persistence::BlockString::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26484
 * Address: 0x0045245c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 26484
 * Status: analysis listing
 */

0045245c <_ZNK11Persistence11BlockString5WriteEP10DataStream>:
  45245c:	e92d4070 	push	{r4, r5, r6, lr}
  452460:	e1a05000 	mov	r5, r0
  452464:	e1a04001 	mov	r4, r1
  452468:	ebfffe87 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  45246c:	e595300c 	ldr	r3, [r5, #12]
  452470:	e1a00004 	mov	r0, r4
  452474:	e513100c 	ldr	r1, [r3, #-12]
  452478:	eb038ccc 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  45247c:	e595100c 	ldr	r1, [r5, #12]
  452480:	e511200c 	ldr	r2, [r1, #-12]
  452484:	e3520000 	cmp	r2, #0	; 0x0
  452488:	08bd8070 	popeq	{r4, r5, r6, pc}
  45248c:	e1a00004 	mov	r0, r4
  452490:	e5943000 	ldr	r3, [r4]
  452494:	e1a0e00f 	mov	lr, pc
  452498:	e593f010 	ldr	pc, [r3, #16]
  45249c:	e8bd8070 	pop	{r4, r5, r6, pc}
