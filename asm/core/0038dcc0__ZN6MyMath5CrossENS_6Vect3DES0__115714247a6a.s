/* _ZN6MyMath5CrossENS_6Vect3DES0_
 * MyMath::Cross(MyMath::Vect3D, MyMath::Vect3D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27773
 * Address: 0x0038dcc0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27773
 * Status: analysis listing
 */

0038dcc0 <_ZN6MyMath5CrossENS_6Vect3DES0_>:
  38dcc0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  38dcc4:	e24dd014 	sub	sp, sp, #20	; 0x14
  38dcc8:	ed9d6a08 	flds	s12, [sp, #32]
  38dccc:	e28d4004 	add	r4, sp, #4	; 0x4
  38dcd0:	eddd3a07 	flds	s7, [sp, #28]
  38dcd4:	e884000e 	stm	r4, {r1, r2, r3}
  38dcd8:	ed9d5a06 	flds	s10, [sp, #24]
  38dcdc:	eddd5a02 	flds	s11, [sp, #8]
  38dce0:	eddd4a03 	flds	s9, [sp, #12]
  38dce4:	ed9d4a01 	flds	s8, [sp, #4]
  38dce8:	ee656a85 	fmuls	s13, s11, s10
  38dcec:	ee267a04 	fmuls	s14, s12, s8
  38dcf0:	ee647aa3 	fmuls	s15, s9, s7
  38dcf4:	ee536a84 	fmscs	s13, s7, s8
  38dcf8:	ee147a85 	fmscs	s14, s9, s10
  38dcfc:	edc06a02 	fsts	s13, [r0, #8]
  38dd00:	ee557a86 	fmscs	s15, s11, s12
  38dd04:	ed807a01 	fsts	s14, [r0, #4]
  38dd08:	edc07a00 	fsts	s15, [r0]
  38dd0c:	e28dd014 	add	sp, sp, #20	; 0x14
  38dd10:	e8bd0010 	pop	{r4}
  38dd14:	e12fff1e 	bx	lr
