/* _ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject
 * ScriptCommands::ObjectFindClosestCheckpoint::testFunc(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26736
 * Address: 0x006089e4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26736
 * Status: analysis listing
 */

006089e4 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject>:
  6089e4:	e59f30a8 	ldr	r3, [pc, #168]	; 608a94 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject+0xb0>
  6089e8:	e92d4010 	push	{r4, lr}
  6089ec:	e79f3003 	ldr	r3, [pc, r3]
  6089f0:	e24dd018 	sub	sp, sp, #24	; 0x18
  6089f4:	e1a04000 	mov	r4, r0
  6089f8:	e5931000 	ldr	r1, [r3]
  6089fc:	e5900030 	ldr	r0, [r0, #48]
  608a00:	ebf5a23d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  608a04:	e3500000 	cmp	r0, #0	; 0x0
  608a08:	0a00001f 	beq	608a8c <_ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject+0xa8>
  608a0c:	e59f3084 	ldr	r3, [pc, #132]	; 608a98 <_ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject+0xb4>
  608a10:	e28d000c 	add	r0, sp, #12	; 0xc
  608a14:	e79f3003 	ldr	r3, [pc, r3]
  608a18:	e5933000 	ldr	r3, [r3]
  608a1c:	e1a01003 	mov	r1, r3
  608a20:	e5933000 	ldr	r3, [r3]
  608a24:	e1a0e00f 	mov	lr, pc
  608a28:	e593f06c 	ldr	pc, [r3, #108]
  608a2c:	e5943000 	ldr	r3, [r4]
  608a30:	e1a0000d 	mov	r0, sp
  608a34:	e1a01004 	mov	r1, r4
  608a38:	e1a0e00f 	mov	lr, pc
  608a3c:	e593f06c 	ldr	pc, [r3, #108]
  608a40:	ed9d7a04 	flds	s14, [sp, #16]
  608a44:	eddd7a01 	flds	s15, [sp, #4]
  608a48:	ee777a67 	fsubs	s15, s14, s15
  608a4c:	ed9d6a03 	flds	s12, [sp, #12]
  608a50:	ed9d7a00 	flds	s14, [sp]
  608a54:	e59f3040 	ldr	r3, [pc, #64]	; 608a9c <_ZN14ScriptCommands27ObjectFindClosestCheckpoint8testFuncEP11LevelObject+0xb8>
  608a58:	e79f3003 	ldr	r3, [pc, r3]
  608a5c:	edd36a00 	flds	s13, [r3]
  608a60:	ee677aa7 	fmuls	s15, s15, s15
  608a64:	ee367a47 	fsubs	s14, s12, s14
  608a68:	ed9d6a05 	flds	s12, [sp, #20]
  608a6c:	ee477a07 	fmacs	s15, s14, s14
  608a70:	ed9d7a02 	flds	s14, [sp, #8]
  608a74:	ee367a47 	fsubs	s14, s12, s14
  608a78:	ee477a07 	fmacs	s15, s14, s14
  608a7c:	eef46ae7 	fcmpes	s13, s15
  608a80:	eef1fa10 	fmstat
  608a84:	d3a00000 	movle	r0, #0	; 0x0
  608a88:	c3a00001 	movgt	r0, #1	; 0x1
  608a8c:	e28dd018 	add	sp, sp, #24	; 0x18
  608a90:	e8bd8010 	pop	{r4, pc}
  608a94:	0087e114 	.word	0x0087e114
  608a98:	0087f688 	.word	0x0087f688
  608a9c:	0087d630 	.word	0x0087d630
