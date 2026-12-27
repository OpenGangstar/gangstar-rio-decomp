/* _ZN12SkyBoxColors4lerpERS_S0_S0_f
 * SkyBoxColors::lerp(SkyBoxColors&, SkyBoxColors&, SkyBoxColors&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19459
 * Address: 0x0050cf14  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SkyBoxColors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19459
 * Status: analysis listing
 */

0050cf14 <_ZN12SkyBoxColors4lerpERS_S0_S0_f>:
  50cf14:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  50cf18:	e1a04000 	mov	r4, r0
  50cf1c:	e1a06001 	mov	r6, r1
  50cf20:	e1a05002 	mov	r5, r2
  50cf24:	e1a07003 	mov	r7, r3
  50cf28:	e2800004 	add	r0, r0, #4	; 0x4
  50cf2c:	e2811004 	add	r1, r1, #4	; 0x4
  50cf30:	e2822004 	add	r2, r2, #4	; 0x4
  50cf34:	eb03099c 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf38:	e2840008 	add	r0, r4, #8	; 0x8
  50cf3c:	e2861008 	add	r1, r6, #8	; 0x8
  50cf40:	e2852008 	add	r2, r5, #8	; 0x8
  50cf44:	e1a03007 	mov	r3, r7
  50cf48:	eb030997 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf4c:	e284000c 	add	r0, r4, #12	; 0xc
  50cf50:	e286100c 	add	r1, r6, #12	; 0xc
  50cf54:	e285200c 	add	r2, r5, #12	; 0xc
  50cf58:	e1a03007 	mov	r3, r7
  50cf5c:	eb030992 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf60:	e2840010 	add	r0, r4, #16	; 0x10
  50cf64:	e2861010 	add	r1, r6, #16	; 0x10
  50cf68:	e2852010 	add	r2, r5, #16	; 0x10
  50cf6c:	e1a03007 	mov	r3, r7
  50cf70:	eb03098d 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf74:	e2840014 	add	r0, r4, #20	; 0x14
  50cf78:	e2861014 	add	r1, r6, #20	; 0x14
  50cf7c:	e2852014 	add	r2, r5, #20	; 0x14
  50cf80:	e1a03007 	mov	r3, r7
  50cf84:	eb030988 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf88:	e2840018 	add	r0, r4, #24	; 0x18
  50cf8c:	e2861018 	add	r1, r6, #24	; 0x18
  50cf90:	e2852018 	add	r2, r5, #24	; 0x18
  50cf94:	e1a03007 	mov	r3, r7
  50cf98:	eb030983 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cf9c:	e284001c 	add	r0, r4, #28	; 0x1c
  50cfa0:	e286101c 	add	r1, r6, #28	; 0x1c
  50cfa4:	e285201c 	add	r2, r5, #28	; 0x1c
  50cfa8:	e1a03007 	mov	r3, r7
  50cfac:	eb03097e 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cfb0:	e2840020 	add	r0, r4, #32	; 0x20
  50cfb4:	e2861020 	add	r1, r6, #32	; 0x20
  50cfb8:	e2852020 	add	r2, r5, #32	; 0x20
  50cfbc:	e1a03007 	mov	r3, r7
  50cfc0:	eb030979 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cfc4:	e2840024 	add	r0, r4, #36	; 0x24
  50cfc8:	e2861024 	add	r1, r6, #36	; 0x24
  50cfcc:	e2852024 	add	r2, r5, #36	; 0x24
  50cfd0:	e1a03007 	mov	r3, r7
  50cfd4:	eb030974 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cfd8:	e2840028 	add	r0, r4, #40	; 0x28
  50cfdc:	e2861028 	add	r1, r6, #40	; 0x28
  50cfe0:	e2852028 	add	r2, r5, #40	; 0x28
  50cfe4:	e1a03007 	mov	r3, r7
  50cfe8:	eb03096f 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50cfec:	e284002c 	add	r0, r4, #44	; 0x2c
  50cff0:	e286102c 	add	r1, r6, #44	; 0x2c
  50cff4:	e285202c 	add	r2, r5, #44	; 0x2c
  50cff8:	e1a03007 	mov	r3, r7
  50cffc:	eb03096a 	bl	5cf5ac <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  50d000:	edd67a0c 	flds	s15, [r6, #48]
  50d004:	ed957a0c 	flds	s14, [r5, #48]
  50d008:	ee377a67 	fsubs	s14, s14, s15
  50d00c:	ee067a90 	fmsr	s13, r7
  50d010:	ee467a87 	fmacs	s15, s13, s14
  50d014:	edc47a0c 	fsts	s15, [r4, #48]
  50d018:	edd67a0d 	flds	s15, [r6, #52]
  50d01c:	ed957a0d 	flds	s14, [r5, #52]
  50d020:	ee377a67 	fsubs	s14, s14, s15
  50d024:	ee467a87 	fmacs	s15, s13, s14
  50d028:	edc47a0d 	fsts	s15, [r4, #52]
  50d02c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
