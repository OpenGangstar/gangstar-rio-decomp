/* _ZN13CubeMapValues4lerpERS_S0_S0_f
 * CubeMapValues::lerp(CubeMapValues&, CubeMapValues&, CubeMapValues&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28446
 * Address: 0x0050cc94  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28446
 * Status: analysis listing
 */

0050cc94 <_ZN13CubeMapValues4lerpERS_S0_S0_f>:
  50cc94:	e92d4070 	push	{r4, r5, r6, lr}
  50cc98:	ed2d8b02 	vstmdb	sp!, {d8}
  50cc9c:	e1a04000 	mov	r4, r0
  50cca0:	ee083a10 	fmsr	s16, r3
  50cca4:	e1a06001 	mov	r6, r1
  50cca8:	e1a05002 	mov	r5, r2
  50ccac:	e2800004 	add	r0, r0, #4	; 0x4
  50ccb0:	e2811004 	add	r1, r1, #4	; 0x4
  50ccb4:	e2822004 	add	r2, r2, #4	; 0x4
  50ccb8:	eb030a3b 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50ccbc:	e2840008 	add	r0, r4, #8	; 0x8
  50ccc0:	e2861008 	add	r1, r6, #8	; 0x8
  50ccc4:	e2852008 	add	r2, r5, #8	; 0x8
  50ccc8:	ee183a10 	fmrs	r3, s16
  50cccc:	eb030a36 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50ccd0:	edd67a03 	flds	s15, [r6, #12]
  50ccd4:	ed957a03 	flds	s14, [r5, #12]
  50ccd8:	ee377a67 	fsubs	s14, s14, s15
  50ccdc:	ee487a07 	fmacs	s15, s16, s14
  50cce0:	edc47a03 	fsts	s15, [r4, #12]
  50cce4:	edd67a04 	flds	s15, [r6, #16]
  50cce8:	ed957a04 	flds	s14, [r5, #16]
  50ccec:	ee377a67 	fsubs	s14, s14, s15
  50ccf0:	ee487a07 	fmacs	s15, s16, s14
  50ccf4:	edc47a04 	fsts	s15, [r4, #16]
  50ccf8:	ecbd8b02 	vldmia	sp!, {d8}
  50ccfc:	e8bd8070 	pop	{r4, r5, r6, pc}
