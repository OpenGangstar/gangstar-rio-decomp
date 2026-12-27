/* _ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE
 * Transformation::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17731
 * Address: 0x004c88f8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17731
 * Status: analysis listing
 */

004c88f8 <_ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE>:
  4c88f8:	e92d4010 	push	{r4, lr}
  4c88fc:	eddf7a16 	flds	s15, [pc, #88]
  4c8900:	ed917a02 	flds	s14, [r1, #8]
  4c8904:	ee276a27 	fmuls	s12, s14, s15
  4c8908:	edd16a00 	flds	s13, [r1]
  4c890c:	ed917a01 	flds	s14, [r1, #4]
  4c8910:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c8914:	e1a04000 	mov	r4, r0
  4c8918:	e1a0000d 	mov	r0, sp
  4c891c:	ee163a10 	fmrs	r3, s12
  4c8920:	ee266aa7 	fmuls	s12, s13, s15
  4c8924:	ee676a27 	fmuls	s13, s14, s15
  4c8928:	ee161a10 	fmrs	r1, s12
  4c892c:	ee162a90 	fmrs	r2, s13
  4c8930:	ebff68e6 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4c8934:	eddd7a00 	flds	s15, [sp]
  4c8938:	edc47a1e 	fsts	s15, [r4, #120]
  4c893c:	eddd7a01 	flds	s15, [sp, #4]
  4c8940:	edc47a1f 	fsts	s15, [r4, #124]
  4c8944:	eddd7a02 	flds	s15, [sp, #8]
  4c8948:	edc47a20 	fsts	s15, [r4, #128]
  4c894c:	eddd7a03 	flds	s15, [sp, #12]
  4c8950:	edc47a21 	fsts	s15, [r4, #132]
  4c8954:	e28dd010 	add	sp, sp, #16	; 0x10
  4c8958:	e8bd8010 	pop	{r4, pc}
  4c895c:	3c8efa35 	.word	0x3c8efa35
