/* _ZN14ScriptCommands27ObjectFindClosestCheckpoint10setClosestEP11LevelObject
 * ScriptCommands::ObjectFindClosestCheckpoint::setClosest(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28068
 * Address: 0x00608aa0  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28068
 * Status: analysis listing
 */

00608aa0 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint10setClosestEP11LevelObject>:
  608aa0:	e59f3088 	ldr	r3, [pc, #136]	; 608b30 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint10setClosestEP11LevelObject+0x90>
  608aa4:	e59f2088 	ldr	r2, [pc, #136]	; 608b34 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint10setClosestEP11LevelObject+0x94>
  608aa8:	e79f3003 	ldr	r3, [pc, r3]
  608aac:	e92d4010 	push	{r4, lr}
  608ab0:	e5933000 	ldr	r3, [r3]
  608ab4:	e79f2002 	ldr	r2, [pc, r2]
  608ab8:	e24dd018 	sub	sp, sp, #24	; 0x18
  608abc:	e1a04000 	mov	r4, r0
  608ac0:	e1a01003 	mov	r1, r3
  608ac4:	e5824000 	str	r4, [r2]
  608ac8:	e28d000c 	add	r0, sp, #12	; 0xc
  608acc:	e5933000 	ldr	r3, [r3]
  608ad0:	e1a0e00f 	mov	lr, pc
  608ad4:	e593f06c 	ldr	pc, [r3, #108]
  608ad8:	e5943000 	ldr	r3, [r4]
  608adc:	e1a01004 	mov	r1, r4
  608ae0:	e1a0000d 	mov	r0, sp
  608ae4:	e1a0e00f 	mov	lr, pc
  608ae8:	e593f06c 	ldr	pc, [r3, #108]
  608aec:	ed9d7a04 	flds	s14, [sp, #16]
  608af0:	eddd7a01 	flds	s15, [sp, #4]
  608af4:	ee777a67 	fsubs	s15, s14, s15
  608af8:	eddd6a03 	flds	s13, [sp, #12]
  608afc:	ed9d7a00 	flds	s14, [sp]
  608b00:	e59f3030 	ldr	r3, [pc, #48]	; 608b38 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint10setClosestEP11LevelObject+0x98>
  608b04:	e79f3003 	ldr	r3, [pc, r3]
  608b08:	ee677aa7 	fmuls	s15, s15, s15
  608b0c:	ee367ac7 	fsubs	s14, s13, s14
  608b10:	eddd6a05 	flds	s13, [sp, #20]
  608b14:	ee477a07 	fmacs	s15, s14, s14
  608b18:	ed9d7a02 	flds	s14, [sp, #8]
  608b1c:	ee367ac7 	fsubs	s14, s13, s14
  608b20:	ee477a07 	fmacs	s15, s14, s14
  608b24:	edc37a00 	fsts	s15, [r3]
  608b28:	e28dd018 	add	sp, sp, #24	; 0x18
  608b2c:	e8bd8010 	pop	{r4, pc}
  608b30:	0087f5f4 	.word	0x0087f5f4
  608b34:	0087fef0 	.word	0x0087fef0
  608b38:	0087d584 	.word	0x0087d584
