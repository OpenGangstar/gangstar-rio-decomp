/* _ZN10SpecValues4lerpERS_S0_S0_f
 * SpecValues::lerp(SpecValues&, SpecValues&, SpecValues&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16987
 * Address: 0x0050cb50  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16987
 * Status: analysis listing
 */

0050cb50 <_ZN10SpecValues4lerpERS_S0_S0_f>:
  50cb50:	e92d4070 	push	{r4, r5, r6, lr}
  50cb54:	ed2d8b02 	vstmdb	sp!, {d8}
  50cb58:	e1a04000 	mov	r4, r0
  50cb5c:	ee083a10 	fmsr	s16, r3
  50cb60:	e1a06001 	mov	r6, r1
  50cb64:	e1a05002 	mov	r5, r2
  50cb68:	e2800008 	add	r0, r0, #8	; 0x8
  50cb6c:	e2811008 	add	r1, r1, #8	; 0x8
  50cb70:	e2822008 	add	r2, r2, #8	; 0x8
  50cb74:	eb030a8c 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cb78:	edd67a00 	flds	s15, [r6]
  50cb7c:	ed957a00 	flds	s14, [r5]
  50cb80:	ee377a67 	fsubs	s14, s14, s15
  50cb84:	ee487a07 	fmacs	s15, s16, s14
  50cb88:	edc47a00 	fsts	s15, [r4]
  50cb8c:	edd67a01 	flds	s15, [r6, #4]
  50cb90:	ed957a01 	flds	s14, [r5, #4]
  50cb94:	ee377a67 	fsubs	s14, s14, s15
  50cb98:	ee487a07 	fmacs	s15, s16, s14
  50cb9c:	edc47a01 	fsts	s15, [r4, #4]
  50cba0:	edd67a03 	flds	s15, [r6, #12]
  50cba4:	ed957a03 	flds	s14, [r5, #12]
  50cba8:	ee377a67 	fsubs	s14, s14, s15
  50cbac:	ee487a07 	fmacs	s15, s16, s14
  50cbb0:	edc47a03 	fsts	s15, [r4, #12]
  50cbb4:	edd67a04 	flds	s15, [r6, #16]
  50cbb8:	ed957a04 	flds	s14, [r5, #16]
  50cbbc:	ee377a67 	fsubs	s14, s14, s15
  50cbc0:	ee487a07 	fmacs	s15, s16, s14
  50cbc4:	edc47a04 	fsts	s15, [r4, #16]
  50cbc8:	edd67a05 	flds	s15, [r6, #20]
  50cbcc:	ed957a05 	flds	s14, [r5, #20]
  50cbd0:	ee377a67 	fsubs	s14, s14, s15
  50cbd4:	ee487a07 	fmacs	s15, s16, s14
  50cbd8:	edc47a05 	fsts	s15, [r4, #20]
  50cbdc:	edd67a06 	flds	s15, [r6, #24]
  50cbe0:	ed957a06 	flds	s14, [r5, #24]
  50cbe4:	ee377a67 	fsubs	s14, s14, s15
  50cbe8:	ee487a07 	fmacs	s15, s16, s14
  50cbec:	edc47a06 	fsts	s15, [r4, #24]
  50cbf0:	ecbd8b02 	vldmia	sp!, {d8}
  50cbf4:	e8bd8070 	pop	{r4, r5, r6, pc}
