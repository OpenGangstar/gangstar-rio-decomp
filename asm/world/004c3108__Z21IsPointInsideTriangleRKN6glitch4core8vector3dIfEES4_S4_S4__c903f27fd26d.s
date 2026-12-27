/* _Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_
 * IsPointInsideTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12120
 * Address: 0x004c3108  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:IsPointInsideTriangle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12120
 * Status: analysis listing
 */

004c3108 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_>:
  4c3108:	ed912a01 	flds	s4, [r1, #4]
  4c310c:	edd35a01 	flds	s11, [r3, #4]
  4c3110:	edd26a01 	flds	s13, [r2, #4]
  4c3114:	ee755ac2 	fsubs	s11, s11, s4
  4c3118:	edd12a00 	flds	s5, [r1]
  4c311c:	ed934a00 	flds	s8, [r3]
  4c3120:	edd23a00 	flds	s7, [r2]
  4c3124:	ed913a02 	flds	s6, [r1, #8]
  4c3128:	ed935a02 	flds	s10, [r3, #8]
  4c312c:	edd24a02 	flds	s9, [r2, #8]
  4c3130:	edd00a01 	flds	s1, [r0, #4]
  4c3134:	ed901a00 	flds	s2, [r0]
  4c3138:	edd01a02 	flds	s3, [r0, #8]
  4c313c:	ee766ac2 	fsubs	s13, s13, s4
  4c3140:	ee657aa6 	fmuls	s15, s11, s13
  4c3144:	ee344a62 	fsubs	s8, s8, s5
  4c3148:	ee733ae2 	fsubs	s7, s7, s5
  4c314c:	ee256aa5 	fmuls	s12, s11, s11
  4c3150:	ee447a23 	fmacs	s15, s8, s7
  4c3154:	ee267aa6 	fmuls	s14, s13, s13
  4c3158:	ee355a43 	fsubs	s10, s10, s6
  4c315c:	ee744ac3 	fsubs	s9, s9, s6
  4c3160:	ee046a04 	fmacs	s12, s8, s8
  4c3164:	ee037aa3 	fmacs	s14, s7, s7
  4c3168:	ee302ac2 	fsubs	s4, s1, s4
  4c316c:	ee457a24 	fmacs	s15, s10, s9
  4c3170:	ee666a82 	fmuls	s13, s13, s4
  4c3174:	ee712a62 	fsubs	s5, s2, s5
  4c3178:	ee047aa4 	fmacs	s14, s9, s9
  4c317c:	ee056a05 	fmacs	s12, s10, s10
  4c3180:	ee436aa2 	fmacs	s13, s7, s5
  4c3184:	ee655a82 	fmuls	s11, s11, s4
  4c3188:	ee673aa7 	fmuls	s7, s15, s15
  4c318c:	ee313ac3 	fsubs	s6, s3, s6
  4c3190:	ee445a22 	fmacs	s11, s8, s5
  4c3194:	ee563a07 	fmscs	s7, s12, s14
  4c3198:	ee446a83 	fmacs	s13, s9, s6
  4c319c:	eeb74a00 	fconsts	s8, #112
  4c31a0:	ee455a03 	fmacs	s11, s10, s6
  4c31a4:	eec44a23 	fdivs	s9, s8, s7
  4c31a8:	ee275aa6 	fmuls	s10, s15, s13
  4c31ac:	ee155a87 	fmscs	s10, s11, s14
  4c31b0:	ee257a24 	fmuls	s14, s10, s9
  4c31b4:	eeb57ac0 	fcmpezs	s14
  4c31b8:	eef1fa10 	fmstat
  4c31bc:	da00000b 	ble	4c31f0 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0xe8>
  4c31c0:	ee677aa5 	fmuls	s15, s15, s11
  4c31c4:	ee567a26 	fmscs	s15, s12, s13
  4c31c8:	ee677aa4 	fmuls	s15, s15, s9
  4c31cc:	eef57ac0 	fcmpezs	s15
  4c31d0:	eef1fa10 	fmstat
  4c31d4:	da000005 	ble	4c31f0 <_Z21IsPointInsideTriangleRKN6glitch4core8vector3dIfEES4_S4_S4_+0xe8>
  4c31d8:	ee377a27 	fadds	s14, s14, s15
  4c31dc:	eeb47ac4 	fcmpes	s14, s8
  4c31e0:	eef1fa10 	fmstat
  4c31e4:	53a00000 	movpl	r0, #0	; 0x0
  4c31e8:	43a00001 	movmi	r0, #1	; 0x1
  4c31ec:	e12fff1e 	bx	lr
  4c31f0:	e3a00000 	mov	r0, #0	; 0x0
  4c31f4:	e12fff1e 	bx	lr
