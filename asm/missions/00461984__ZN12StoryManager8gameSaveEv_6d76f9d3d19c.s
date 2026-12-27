/* _ZN12StoryManager8gameSaveEv
 * StoryManager::gameSave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17839
 * Address: 0x00461984  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 17839
 * Status: analysis listing
 */

00461984 <_ZN12StoryManager8gameSaveEv>:
  461984:	e92d4010 	push	{r4, lr}
  461988:	e24dd008 	sub	sp, sp, #8	; 0x8
  46198c:	e1a0000d 	mov	r0, sp
  461990:	e1a0400d 	mov	r4, sp
  461994:	ebffd6d9 	bl	457500 <_ZN8SaveGameC1Ev>
  461998:	ebffea8b 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  46199c:	e1a01000 	mov	r1, r0
  4619a0:	e1a0000d 	mov	r0, sp
  4619a4:	ebffd72f 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  4619a8:	e1a0000d 	mov	r0, sp
  4619ac:	ebffd6ee 	bl	45756c <_ZN8SaveGameD1Ev>
  4619b0:	e28dd008 	add	sp, sp, #8	; 0x8
  4619b4:	e8bd8010 	pop	{r4, pc}
