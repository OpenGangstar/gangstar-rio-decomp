/* _ZN6MyMath5CrossENS_6Vect4DES0_
 * MyMath::Cross(MyMath::Vect4D, MyMath::Vect4D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23485
 * Address: 0x0038dd18  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23485
 * Status: analysis listing
 */

0038dd18 <_ZN6MyMath5CrossENS_6Vect4DES0_>:
  38dd18:	e24dd010 	sub	sp, sp, #16	; 0x10
  38dd1c:	eddf7a15 	flds	s15, [pc, #84]
  38dd20:	edc07a03 	fsts	s15, [r0, #12]
  38dd24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  38dd28:	e28d4008 	add	r4, sp, #8	; 0x8
  38dd2c:	ed9d6a08 	flds	s12, [sp, #32]
  38dd30:	eddd3a07 	flds	s7, [sp, #28]
  38dd34:	ed9d5a06 	flds	s10, [sp, #24]
  38dd38:	e884000e 	stm	r4, {r1, r2, r3}
  38dd3c:	eddd5a03 	flds	s11, [sp, #12]
  38dd40:	eddd4a04 	flds	s9, [sp, #16]
  38dd44:	ed9d4a02 	flds	s8, [sp, #8]
  38dd48:	ee647aa3 	fmuls	s15, s9, s7
  38dd4c:	ee656a85 	fmuls	s13, s11, s10
  38dd50:	ee267a04 	fmuls	s14, s12, s8
  38dd54:	ee536a84 	fmscs	s13, s7, s8
  38dd58:	ee147a85 	fmscs	s14, s9, s10
  38dd5c:	edc06a02 	fsts	s13, [r0, #8]
  38dd60:	ee557a86 	fmscs	s15, s11, s12
  38dd64:	ed807a01 	fsts	s14, [r0, #4]
  38dd68:	edc07a00 	fsts	s15, [r0]
  38dd6c:	e8bd0010 	pop	{r4}
  38dd70:	e28dd010 	add	sp, sp, #16	; 0x10
  38dd74:	e12fff1e 	bx	lr
  38dd78:	00000000 	.word	0x00000000
