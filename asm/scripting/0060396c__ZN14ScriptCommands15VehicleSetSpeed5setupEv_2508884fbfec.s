/* _ZN14ScriptCommands15VehicleSetSpeed5setupEv
 * ScriptCommands::VehicleSetSpeed::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33230
 * Address: 0x0060396c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33230
 * Status: analysis listing
 */

0060396c <_ZN14ScriptCommands15VehicleSetSpeed5setupEv>:
  60396c:	e92d4070 	push	{r4, r5, r6, lr}
  603970:	ed2d8b02 	vstmdb	sp!, {d8}
  603974:	e2801014 	add	r1, r0, #20	; 0x14
  603978:	e1a05000 	mov	r5, r0
  60397c:	e5900004 	ldr	r0, [r0, #4]
  603980:	ebf9fc3d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603984:	e2504000 	subs	r4, r0, #0	; 0x0
  603988:	0a00000f 	beq	6039cc <_ZN14ScriptCommands15VehicleSetSpeed5setupEv+0x60>
  60398c:	ed957a04 	flds	s14, [r5, #16]
  603990:	eeb87ac7 	fsitos	s14, s14
  603994:	eddf7a0e 	flds	s15, [pc, #56]
  603998:	e5943518 	ldr	r3, [r4, #1304]
  60399c:	e3a02000 	mov	r2, #0	; 0x0
  6039a0:	e3c33202 	bic	r3, r3, #536870912	; 0x20000000
  6039a4:	e5843518 	str	r3, [r4, #1304]
  6039a8:	ee277a27 	fmuls	s14, s14, s15
  6039ac:	eddf7a09 	flds	s15, [pc, #36]
  6039b0:	ee878a27 	fdivs	s16, s14, s15
  6039b4:	ee181a10 	fmrs	r1, s16
  6039b8:	eb00a617 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  6039bc:	e5943518 	ldr	r3, [r4, #1304]
  6039c0:	ed848a6e 	fsts	s16, [r4, #440]
  6039c4:	e3833202 	orr	r3, r3, #536870912	; 0x20000000
  6039c8:	e5843518 	str	r3, [r4, #1304]
  6039cc:	ecbd8b02 	vldmia	sp!, {d8}
  6039d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6039d4:	447a0000 	.word	0x447a0000
  6039d8:	45610000 	.word	0x45610000
