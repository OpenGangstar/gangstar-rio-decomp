/* _ZN14ScriptCommands23ObjectFindClosestByName10setClosestEP11LevelObject
 * ScriptCommands::ObjectFindClosestByName::setClosest(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5323
 * Address: 0x00608710  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5323
 * Status: analysis listing
 */

00608710 <_ZN14ScriptCommands23ObjectFindClosestByName10setClosestEP11LevelObject>:
  608710:	e59f3088 	ldr	r3, [pc, #136]	; 6087a0 <_ZN14ScriptCommands23ObjectFindClosestByName10setClosestEP11LevelObject+0x90>
  608714:	e59f2088 	ldr	r2, [pc, #136]	; 6087a4 <_ZN14ScriptCommands23ObjectFindClosestByName10setClosestEP11LevelObject+0x94>
  608718:	e79f3003 	ldr	r3, [pc, r3]
  60871c:	e92d4010 	push	{r4, lr}
  608720:	e5933000 	ldr	r3, [r3]
  608724:	e79f2002 	ldr	r2, [pc, r2]
  608728:	e24dd018 	sub	sp, sp, #24	; 0x18
  60872c:	e1a04000 	mov	r4, r0
  608730:	e1a01003 	mov	r1, r3
  608734:	e5824000 	str	r4, [r2]
  608738:	e28d000c 	add	r0, sp, #12	; 0xc
  60873c:	e5933000 	ldr	r3, [r3]
  608740:	e1a0e00f 	mov	lr, pc
  608744:	e593f06c 	ldr	pc, [r3, #108]
  608748:	e5943000 	ldr	r3, [r4]
  60874c:	e1a01004 	mov	r1, r4
  608750:	e1a0000d 	mov	r0, sp
  608754:	e1a0e00f 	mov	lr, pc
  608758:	e593f06c 	ldr	pc, [r3, #108]
  60875c:	ed9d7a04 	flds	s14, [sp, #16]
  608760:	eddd7a01 	flds	s15, [sp, #4]
  608764:	ee777a67 	fsubs	s15, s14, s15
  608768:	eddd6a03 	flds	s13, [sp, #12]
  60876c:	ed9d7a00 	flds	s14, [sp]
  608770:	e59f3030 	ldr	r3, [pc, #48]	; 6087a8 <_ZN14ScriptCommands23ObjectFindClosestByName10setClosestEP11LevelObject+0x98>
  608774:	e79f3003 	ldr	r3, [pc, r3]
  608778:	ee677aa7 	fmuls	s15, s15, s15
  60877c:	ee367ac7 	fsubs	s14, s13, s14
  608780:	eddd6a05 	flds	s13, [sp, #20]
  608784:	ee477a07 	fmacs	s15, s14, s14
  608788:	ed9d7a02 	flds	s14, [sp, #8]
  60878c:	ee367ac7 	fsubs	s14, s13, s14
  608790:	ee477a07 	fmacs	s15, s14, s14
  608794:	edc37a00 	fsts	s15, [r3]
  608798:	e28dd018 	add	sp, sp, #24	; 0x18
  60879c:	e8bd8010 	pop	{r4, pc}
  6087a0:	0087efc0 	.word	0x0087efc0
  6087a4:	0087ebc4 	.word	0x0087ebc4
  6087a8:	0087d6d8 	.word	0x0087d6d8
