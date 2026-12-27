/* _ZN7Vehicle15_adjustTractionEP6b2Bodyf
 * Vehicle::_adjustTraction(b2Body*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10848
 * Address: 0x006215ac  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10848
 * Status: analysis listing
 */

006215ac <_ZN7Vehicle15_adjustTractionEP6b2Bodyf>:
  6215ac:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  6215b0:	ed2d8b02 	vstmdb	sp!, {d8}
  6215b4:	e5913000 	ldr	r3, [r1]
  6215b8:	ee062a10 	fmsr	s12, r2
  6215bc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  6215c0:	edd18a16 	flds	s17, [r1, #88]
  6215c4:	e3530000 	cmp	r3, #0	; 0x0
  6215c8:	ed918a15 	flds	s16, [r1, #84]
  6215cc:	edd16a06 	flds	s13, [r1, #24]
  6215d0:	ed917a05 	flds	s14, [r1, #20]
  6215d4:	0a00000b 	beq	621608 <_ZN7Vehicle15_adjustTractionEP6b2Bodyf+0x5c>
  6215d8:	ee667aa8 	fmuls	s15, s13, s17
  6215dc:	ee477a08 	fmacs	s15, s14, s16
  6215e0:	ee667a27 	fmuls	s15, s12, s15
  6215e4:	ee468ae7 	fnmacs	s17, s13, s15
  6215e8:	ee078ac7 	fnmacs	s16, s15, s14
  6215ec:	ee687aa8 	fmuls	s15, s17, s17
  6215f0:	ee487a08 	fmacs	s15, s16, s16
  6215f4:	eef57ac0 	fcmpezs	s15
  6215f8:	eef1fa10 	fmstat
  6215fc:	ca000004 	bgt	621614 <_ZN7Vehicle15_adjustTractionEP6b2Bodyf+0x68>
  621600:	ed818a15 	fsts	s16, [r1, #84]
  621604:	edc18a16 	fsts	s17, [r1, #88]
  621608:	e28dd00c 	add	sp, sp, #12	; 0xc
  62160c:	ecbd8b02 	vldmia	sp!, {d8}
  621610:	e8bd8000 	pop	{pc}
  621614:	e1a00001 	mov	r0, r1
  621618:	e58d1004 	str	r1, [sp, #4]
  62161c:	eb003687 	bl	62f040 <_ZN10VehicleTabD0Ev+0xc70>
  621620:	e59d1004 	ldr	r1, [sp, #4]
  621624:	eafffff5 	b	621600 <_ZN7Vehicle15_adjustTractionEP6b2Bodyf+0x54>
