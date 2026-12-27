/* _ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti
 * ScriptCommands::StoryWaitEscape::hasEscapedFrom(LevelObject const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20857
 * Address: 0x0060f3b8  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20857
 * Status: analysis listing
 */

0060f3b8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti>:
  60f3b8:	e59f30d8 	ldr	r3, [pc, #216]	; 60f498 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xe0>
  60f3bc:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  60f3c0:	e79f3003 	ldr	r3, [pc, r3]
  60f3c4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  60f3c8:	e1a04001 	mov	r4, r1
  60f3cc:	e5933000 	ldr	r3, [r3]
  60f3d0:	e28d000c 	add	r0, sp, #12	; 0xc
  60f3d4:	e1a05002 	mov	r5, r2
  60f3d8:	e1a01003 	mov	r1, r3
  60f3dc:	e5933000 	ldr	r3, [r3]
  60f3e0:	e1a0e00f 	mov	lr, pc
  60f3e4:	e593f06c 	ldr	pc, [r3, #108]
  60f3e8:	e1a0000d 	mov	r0, sp
  60f3ec:	e5943000 	ldr	r3, [r4]
  60f3f0:	e1a01004 	mov	r1, r4
  60f3f4:	e1a0e00f 	mov	lr, pc
  60f3f8:	e593f06c 	ldr	pc, [r3, #108]
  60f3fc:	ed9d7a04 	flds	s14, [sp, #16]
  60f400:	eddd7a01 	flds	s15, [sp, #4]
  60f404:	ee777a67 	fsubs	s15, s14, s15
  60f408:	ed9d6a03 	flds	s12, [sp, #12]
  60f40c:	ed9d7a00 	flds	s14, [sp]
  60f410:	e0050595 	mul	r5, r5, r5
  60f414:	ee065a90 	fmsr	s13, r5
  60f418:	ee677aa7 	fmuls	s15, s15, s15
  60f41c:	ee367a47 	fsubs	s14, s12, s14
  60f420:	ed9d6a05 	flds	s12, [sp, #20]
  60f424:	ee477a07 	fmacs	s15, s14, s14
  60f428:	ed9d7a02 	flds	s14, [sp, #8]
  60f42c:	ee367a47 	fsubs	s14, s12, s14
  60f430:	ee477a07 	fmacs	s15, s14, s14
  60f434:	eeb87ae6 	fsitos	s14, s13
  60f438:	eeb47ae7 	fcmpes	s14, s15
  60f43c:	eef1fa10 	fmstat
  60f440:	53a00000 	movpl	r0, #0	; 0x0
  60f444:	43a00001 	movmi	r0, #1	; 0x1
  60f448:	4a00000b 	bmi	60f47c <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xc4>
  60f44c:	e594304c 	ldr	r3, [r4, #76]
  60f450:	e5d32020 	ldrb	r2, [r3, #32]
  60f454:	e3520000 	cmp	r2, #0	; 0x0
  60f458:	15d40791 	ldrbne	r0, [r4, #1937]
  60f45c:	1a000006 	bne	60f47c <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xc4>
  60f460:	e1c381d8 	ldrd	r8, [r3, #24]
  60f464:	e3a06002 	mov	r6, #2	; 0x2
  60f468:	e3a07000 	mov	r7, #0	; 0x0
  60f46c:	e0082006 	and	r2, r8, r6
  60f470:	e0093007 	and	r3, r9, r7
  60f474:	e1921003 	orrs	r1, r2, r3
  60f478:	1a000001 	bne	60f484 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xcc>
  60f47c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  60f480:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  60f484:	e1a00004 	mov	r0, r4
  60f488:	e5943000 	ldr	r3, [r4]
  60f48c:	e1a0e00f 	mov	lr, pc
  60f490:	e593f098 	ldr	pc, [r3, #152]
  60f494:	eafffff8 	b	60f47c <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xc4>
  60f498:	0087982c 	.word	0x0087982c
