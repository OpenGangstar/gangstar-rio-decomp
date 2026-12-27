/* _Z26GetRandomPosInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_
 * GetRandomPosInsideTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26969
 * Address: 0x004c31f8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRandomPosInsideTriangle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26969
 * Status: analysis listing
 */

004c31f8 <_Z26GetRandomPosInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_>:
  4c31f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4c31fc:	ed2d8b02 	vstmdb	sp!, {d8}
  4c3200:	e1a04000 	mov	r4, r0
  4c3204:	eddf8a26 	flds	s17, [pc, #152]
  4c3208:	e1a05001 	mov	r5, r1
  4c320c:	e1a06002 	mov	r6, r2
  4c3210:	e1a07003 	mov	r7, r3
  4c3214:	ebfab8b3 	bl	3714e8 <lrand48@plt>
  4c3218:	ee020a10 	fmsr	s4, r0
  4c321c:	eef87ac2 	fsitos	s15, s4
  4c3220:	ee278aa8 	fmuls	s16, s15, s17
  4c3224:	ebfab8af 	bl	3714e8 <lrand48@plt>
  4c3228:	edd66a02 	flds	s13, [r6, #8]
  4c322c:	ed967a00 	flds	s14, [r6]
  4c3230:	edd67a01 	flds	s15, [r6, #4]
  4c3234:	edd52a02 	flds	s5, [r5, #8]
  4c3238:	ed953a00 	flds	s6, [r5]
  4c323c:	edd53a01 	flds	s7, [r5, #4]
  4c3240:	ed974a02 	flds	s8, [r7, #8]
  4c3244:	edd74a00 	flds	s9, [r7]
  4c3248:	ed975a01 	flds	s10, [r7, #4]
  4c324c:	eef75a00 	fconsts	s11, #112
  4c3250:	ee755ac8 	fsubs	s11, s11, s16
  4c3254:	ee020a10 	fmsr	s4, r0
  4c3258:	eeb86ac2 	fsitos	s12, s4
  4c325c:	e1a00004 	mov	r0, r4
  4c3260:	ee266a28 	fmuls	s12, s12, s17
  4c3264:	ee256a86 	fmuls	s12, s11, s12
  4c3268:	ee666a26 	fmuls	s13, s12, s13
  4c326c:	ee267a07 	fmuls	s14, s12, s14
  4c3270:	ee667a27 	fmuls	s15, s12, s15
  4c3274:	ee486a22 	fmacs	s13, s16, s5
  4c3278:	ee087a03 	fmacs	s14, s16, s6
  4c327c:	ee487a23 	fmacs	s15, s16, s7
  4c3280:	ee356ac6 	fsubs	s12, s11, s12
  4c3284:	ee466a04 	fmacs	s13, s12, s8
  4c3288:	ee067a24 	fmacs	s14, s12, s9
  4c328c:	edc46a02 	fsts	s13, [r4, #8]
  4c3290:	ee467a05 	fmacs	s15, s12, s10
  4c3294:	ed847a00 	fsts	s14, [r4]
  4c3298:	edc47a01 	fsts	s15, [r4, #4]
  4c329c:	ecbd8b02 	vldmia	sp!, {d8}
  4c32a0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4c32a4:	30000000 	.word	0x30000000
