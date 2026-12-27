/* _ZN14ScriptCommands8GameSave5setupEv
 * ScriptCommands::GameSave::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25266
 * Address: 0x00606648  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25266
 * Status: analysis listing
 */

00606648 <_ZN14ScriptCommands8GameSave5setupEv>:
  606648:	e92d4030 	push	{r4, r5, lr}
  60664c:	e1a05000 	mov	r5, r0
  606650:	e24dd00c 	sub	sp, sp, #12	; 0xc
  606654:	e1a0000d 	mov	r0, sp
  606658:	e1a0400d 	mov	r4, sp
  60665c:	ebf943a7 	bl	457500 <_ZN8SaveGameC1Ev>
  606660:	e5955004 	ldr	r5, [r5, #4]
  606664:	ebf96a0c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  606668:	e1a01005 	mov	r1, r5
  60666c:	e5902004 	ldr	r2, [r0, #4]
  606670:	e1a0000d 	mov	r0, sp
  606674:	ebf95872 	bl	45c844 <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission>
  606678:	e1a0000d 	mov	r0, sp
  60667c:	ebf943ba 	bl	45756c <_ZN8SaveGameD1Ev>
  606680:	e28dd00c 	add	sp, sp, #12	; 0xc
  606684:	e8bd8030 	pop	{r4, r5, pc}
