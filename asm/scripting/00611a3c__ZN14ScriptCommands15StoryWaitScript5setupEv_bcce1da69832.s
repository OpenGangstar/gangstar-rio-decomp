/* _ZN14ScriptCommands15StoryWaitScript5setupEv
 * ScriptCommands::StoryWaitScript::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21114
 * Address: 0x00611a3c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21114
 * Status: analysis listing
 */

00611a3c <_ZN14ScriptCommands15StoryWaitScript5setupEv>:
  611a3c:	e92d4010 	push	{r4, lr}
  611a40:	e1a04000 	mov	r4, r0
  611a44:	ebf5fc75 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  611a48:	e3a02000 	mov	r2, #0	; 0x0
  611a4c:	e5941010 	ldr	r1, [r4, #16]
  611a50:	ebfd132a 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  611a54:	e590300c 	ldr	r3, [r0, #12]
  611a58:	e5843014 	str	r3, [r4, #20]
  611a5c:	e8bd8010 	pop	{r4, pc}
