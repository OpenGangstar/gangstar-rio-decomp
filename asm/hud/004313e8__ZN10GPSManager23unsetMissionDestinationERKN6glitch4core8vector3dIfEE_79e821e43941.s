/* _ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE
 * GPSManager::unsetMissionDestination(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4980
 * Address: 0x004313e8  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4980
 * Status: analysis listing
 */

004313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>:
  4313e8:	e92d0030 	push	{r4, r5}
  4313ec:	ed9f5a3e 	flds	s10, [pc, #248]
  4313f0:	e590c044 	ldr	ip, [r0, #68]
  4313f4:	e5902048 	ldr	r2, [r0, #72]
  4313f8:	e1a0300c 	mov	r3, ip
  4313fc:	ea00000f 	b	431440 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0x58>
  431400:	edd37a01 	flds	s15, [r3, #4]
  431404:	ed917a01 	flds	s14, [r1, #4]
  431408:	ee777a67 	fsubs	s15, s14, s15
  43140c:	edd36a00 	flds	s13, [r3]
  431410:	edd15a00 	flds	s11, [r1]
  431414:	ed937a02 	flds	s14, [r3, #8]
  431418:	ed916a02 	flds	s12, [r1, #8]
  43141c:	e283300c 	add	r3, r3, #12	; 0xc
  431420:	ee677aa7 	fmuls	s15, s15, s15
  431424:	ee756ae6 	fsubs	s13, s11, s13
  431428:	ee467aa6 	fmacs	s15, s13, s13
  43142c:	ee367a47 	fsubs	s14, s12, s14
  431430:	ee477a07 	fmacs	s15, s14, s14
  431434:	eef47ac5 	fcmpes	s15, s10
  431438:	eef1fa10 	fmstat
  43143c:	4a00000c 	bmi	431474 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0x8c>
  431440:	e1520003 	cmp	r2, r3
  431444:	1affffed 	bne	431400 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0x18>
  431448:	e06c2002 	rsb	r2, ip, r2
  43144c:	e1a02142 	asr	r2, r2, #2
  431450:	e0823102 	add	r3, r2, r2, lsl #2
  431454:	e0833203 	add	r3, r3, r3, lsl #4
  431458:	e0833403 	add	r3, r3, r3, lsl #8
  43145c:	e0833803 	add	r3, r3, r3, lsl #16
  431460:	e0822083 	add	r2, r2, r3, lsl #1
  431464:	e3520000 	cmp	r2, #0	; 0x0
  431468:	0a00001c 	beq	4314e0 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0xf8>
  43146c:	e8bd0030 	pop	{r4, r5}
  431470:	e12fff1e 	bx	lr
  431474:	e1530002 	cmp	r3, r2
  431478:	e243500c 	sub	r5, r3, #12	; 0xc
  43147c:	0a000014 	beq	4314d4 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0xec>
  431480:	e0633002 	rsb	r3, r3, r2
  431484:	e1a04143 	asr	r4, r3, #2
  431488:	e0841104 	add	r1, r4, r4, lsl #2
  43148c:	e0811201 	add	r1, r1, r1, lsl #4
  431490:	e0811401 	add	r1, r1, r1, lsl #8
  431494:	e0811801 	add	r1, r1, r1, lsl #16
  431498:	e0841081 	add	r1, r4, r1, lsl #1
  43149c:	e3510000 	cmp	r1, #0	; 0x0
  4314a0:	da00000b 	ble	4314d4 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0xec>
  4314a4:	e1a03005 	mov	r3, r5
  4314a8:	e2511001 	subs	r1, r1, #1	; 0x1
  4314ac:	edd37a03 	flds	s15, [r3, #12]
  4314b0:	edc37a00 	fsts	s15, [r3]
  4314b4:	edd37a04 	flds	s15, [r3, #16]
  4314b8:	edc37a01 	fsts	s15, [r3, #4]
  4314bc:	edd37a05 	flds	s15, [r3, #20]
  4314c0:	edc37a02 	fsts	s15, [r3, #8]
  4314c4:	e283300c 	add	r3, r3, #12	; 0xc
  4314c8:	1afffff6 	bne	4314a8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0xc0>
  4314cc:	e5902048 	ldr	r2, [r0, #72]
  4314d0:	e590c044 	ldr	ip, [r0, #68]
  4314d4:	e242200c 	sub	r2, r2, #12	; 0xc
  4314d8:	e5802048 	str	r2, [r0, #72]
  4314dc:	eaffffd9 	b	431448 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE+0x60>
  4314e0:	e5900000 	ldr	r0, [r0]
  4314e4:	e8bd0030 	pop	{r4, r5}
  4314e8:	eafffc10 	b	430530 <_ZN3GPS10disableGPSEv>
  4314ec:	461c4000 	.word	0x461c4000
