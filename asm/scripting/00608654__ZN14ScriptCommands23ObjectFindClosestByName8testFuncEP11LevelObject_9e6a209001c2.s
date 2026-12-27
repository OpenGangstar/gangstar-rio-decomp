/* _ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject
 * ScriptCommands::ObjectFindClosestByName::testFunc(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1886
 * Address: 0x00608654  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1886
 * Status: analysis listing
 */

00608654 <_ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject>:
  608654:	e59f30a8 	ldr	r3, [pc, #168]	; 608704 <_ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject+0xb0>
  608658:	e92d4010 	push	{r4, lr}
  60865c:	e79f3003 	ldr	r3, [pc, r3]
  608660:	e24dd018 	sub	sp, sp, #24	; 0x18
  608664:	e1a04000 	mov	r4, r0
  608668:	e5931000 	ldr	r1, [r3]
  60866c:	e5900030 	ldr	r0, [r0, #48]
  608670:	ebf5a321 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  608674:	e3500000 	cmp	r0, #0	; 0x0
  608678:	0a00001f 	beq	6086fc <_ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject+0xa8>
  60867c:	e59f3084 	ldr	r3, [pc, #132]	; 608708 <_ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject+0xb4>
  608680:	e28d000c 	add	r0, sp, #12	; 0xc
  608684:	e79f3003 	ldr	r3, [pc, r3]
  608688:	e5933000 	ldr	r3, [r3]
  60868c:	e1a01003 	mov	r1, r3
  608690:	e5933000 	ldr	r3, [r3]
  608694:	e1a0e00f 	mov	lr, pc
  608698:	e593f06c 	ldr	pc, [r3, #108]
  60869c:	e5943000 	ldr	r3, [r4]
  6086a0:	e1a0000d 	mov	r0, sp
  6086a4:	e1a01004 	mov	r1, r4
  6086a8:	e1a0e00f 	mov	lr, pc
  6086ac:	e593f06c 	ldr	pc, [r3, #108]
  6086b0:	ed9d7a04 	flds	s14, [sp, #16]
  6086b4:	eddd7a01 	flds	s15, [sp, #4]
  6086b8:	ee777a67 	fsubs	s15, s14, s15
  6086bc:	ed9d6a03 	flds	s12, [sp, #12]
  6086c0:	ed9d7a00 	flds	s14, [sp]
  6086c4:	e59f3040 	ldr	r3, [pc, #64]	; 60870c <_ZN14ScriptCommands23ObjectFindClosestByName8testFuncEP11LevelObject+0xb8>
  6086c8:	e79f3003 	ldr	r3, [pc, r3]
  6086cc:	edd36a00 	flds	s13, [r3]
  6086d0:	ee677aa7 	fmuls	s15, s15, s15
  6086d4:	ee367a47 	fsubs	s14, s12, s14
  6086d8:	ed9d6a05 	flds	s12, [sp, #20]
  6086dc:	ee477a07 	fmacs	s15, s14, s14
  6086e0:	ed9d7a02 	flds	s14, [sp, #8]
  6086e4:	ee367a47 	fsubs	s14, s12, s14
  6086e8:	ee477a07 	fmacs	s15, s14, s14
  6086ec:	eef46ae7 	fcmpes	s13, s15
  6086f0:	eef1fa10 	fmstat
  6086f4:	d3a00000 	movle	r0, #0	; 0x0
  6086f8:	c3a00001 	movgt	r0, #1	; 0x1
  6086fc:	e28dd018 	add	sp, sp, #24	; 0x18
  608700:	e8bd8010 	pop	{r4, pc}
  608704:	0087e200 	.word	0x0087e200
  608708:	0087f054 	.word	0x0087f054
  60870c:	0087d784 	.word	0x0087d784
