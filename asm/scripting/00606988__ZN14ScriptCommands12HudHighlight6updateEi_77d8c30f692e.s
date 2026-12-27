/* _ZN14ScriptCommands12HudHighlight6updateEi
 * ScriptCommands::HudHighlight::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16380
 * Address: 0x00606988  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16380
 * Status: analysis listing
 */

00606988 <_ZN14ScriptCommands12HudHighlight6updateEi>:
  606988:	e92d4010 	push	{r4, lr}
  60698c:	e1a04000 	mov	r4, r0
  606990:	ebf96941 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  606994:	e5903000 	ldr	r3, [r0]
  606998:	e3130001 	tst	r3, #1	; 0x1
  60699c:	0a000002 	beq	6069ac <_ZN14ScriptCommands12HudHighlight6updateEi+0x24>
  6069a0:	ebf61054 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6069a4:	e5941010 	ldr	r1, [r4, #16]
  6069a8:	ebf87672 	bl	424378 <_ZN11CHudManager5blinkEi>
  6069ac:	e3a00001 	mov	r0, #1	; 0x1
  6069b0:	e8bd8010 	pop	{r4, pc}
